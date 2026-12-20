"""Offline integration tests. Run: python3 -m unittest discover -s tests -v."""
import json
import os
import re
import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
FIXTURES = json.loads((ROOT / "tests/license-fixtures.json").read_text())
PAYLOAD = {"LICENSE-NAA": "ADDENDUM", "LICENSE-NAA-TEXT": "LICENSE", "NOTICE-NAA": "NOTICE"}


def sample(kind):
    return (FIXTURES[kind].replace("<year>", "2026")
            .replace("<copyright holders>", "Example Author")
            .replace("<owner>", "Example Author")
            .replace("[yyyy]", "2026").replace("[name of copyright owner]", "Example Author")).encode()


class InstallTests(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.addCleanup(self.tmp.cleanup)
        self.root = Path(self.tmp.name) / "project with spaces"
        self.root.mkdir()
        self.backups = Path(self.tmp.name) / "backups"
        self.backups.mkdir()
        self.env = dict(os.environ, TMPDIR=str(self.backups))
        self.base = self.root / "LICENSE"

    def run_installer(self, *args, ok=True, env=None):
        result = subprocess.run(
            ["bash", str(ROOT / "install.sh"), "--project-dir", str(self.root), *args],
            capture_output=True, text=True, start_new_session=True,
            env=env or self.env,
        )
        self.assertEqual(result.returncode == 0, ok, result.stdout + result.stderr)
        return result

    def snapshot(self):
        return {p.name: p.read_bytes() for p in self.root.iterdir() if p.is_file() and not p.is_symlink()}

    def test_supported_templates(self):
        for kind in FIXTURES:
            with self.subTest(kind=kind):
                self.base.write_bytes(sample(kind))
                initial = self.snapshot()
                self.assertIn(kind, self.run_installer("--dry-run").stdout)
                self.assertEqual(self.snapshot(), initial)
                result = self.run_installer("--confirm-rights")
                self.assertIn("Installed NAA-1.0", result.stdout)
                self.assertTrue(self.base.read_bytes().endswith(initial["LICENSE"]))
                backup = Path(re.search(r"Original file backup: (.*)", result.stdout).group(1))
                self.assertEqual(backup.read_bytes(), initial["LICENSE"])
                self.assertNotIn(self.root, backup.parents)
                for name, source in PAYLOAD.items():
                    self.assertEqual((self.root / name).read_bytes(), (ROOT / source).read_bytes())
                snapshot = self.snapshot()
                self.assertIn("already installed", self.run_installer("--confirm-rights").stdout)
                self.assertEqual(self.snapshot(), snapshot)
                for p in self.root.iterdir():
                    p.unlink()

    def test_apache_without_appendix(self):
        self.base.write_bytes(sample("Apache-2.0").split(b"APPENDIX:")[0])
        self.assertIn("Apache-2.0", self.run_installer("--dry-run").stdout)

    def test_crlf_and_filename(self):
        self.base = self.root / "LICENSE.md"
        original = sample("MIT").replace(b"\n", b"\r\n")
        self.base.write_bytes(original)
        self.run_installer("--confirm-rights")
        self.assertTrue(self.base.read_bytes().endswith(original))

    def test_unknown_and_gpl_refused(self):
        for text in (b"GNU GENERAL PUBLIC LICENSE\nVersion 3\n", b"Custom terms", sample("MIT") + b"Additional terms."):
            self.base.write_bytes(text)
            before = self.snapshot()
            self.run_installer("--confirm-rights", ok=False)
            self.assertEqual(self.snapshot(), before)

    def test_multiple_licenses_refused(self):
        self.base.write_bytes(sample("MIT"))
        (self.root / "LICENSE-APACHE").write_bytes(sample("Apache-2.0"))
        before = self.snapshot()
        self.run_installer("--confirm-rights", ok=False)
        self.assertEqual(self.snapshot(), before)

    def test_existing_companion_refused(self):
        self.base.write_bytes(sample("MIT"))
        (self.root / "LICENSE-NAA").write_text("existing")
        before = self.snapshot()
        self.run_installer("--confirm-rights", ok=False)
        self.assertEqual(self.snapshot(), before)

    def test_missing_or_symlink_base_refused(self):
        self.run_installer("--confirm-rights", ok=False)
        outside = Path(self.tmp.name) / "outside"
        outside.write_bytes(sample("MIT"))
        self.base.symlink_to(outside)
        self.run_installer("--confirm-rights", ok=False)
        self.assertEqual(outside.read_bytes(), sample("MIT"))
        self.assertTrue(self.base.is_symlink())

    def test_no_tty_requires_explicit_authority(self):
        self.base.write_bytes(sample("MIT"))
        self.run_installer(ok=False)
        self.assertEqual(self.snapshot(), {"LICENSE": sample("MIT")})

    def test_modified_installed_payload_refused(self):
        self.base.write_bytes(sample("MIT"))
        self.run_installer("--confirm-rights")
        (self.root / "NOTICE-NAA").write_text("altered")
        before = self.snapshot()
        self.run_installer("--confirm-rights", ok=False)
        self.assertEqual(self.snapshot(), before)

    def test_rollback_after_partial_publication(self):
        self.base.write_bytes(sample("MIT"))
        # Fault injection: a filesystem failure on the second publication.
        injection = Path(self.tmp.name) / "inject"
        injection.mkdir()
        (injection / "sitecustomize.py").write_text(
            "import os\n"
            "original = os.link\n"
            "def failing(src, dst, *a, **kw):\n"
            "    if str(dst).endswith('LICENSE-NAA-TEXT'):\n"
            "        raise OSError('simulated write failure')\n"
            "    return original(src, dst, *a, **kw)\n"
            "os.link = failing\n"
        )
        result = self.run_installer("--confirm-rights", ok=False, env={**self.env, "PYTHONPATH": str(injection)})
        self.assertIn("simulated write failure", result.stderr)
        self.assertEqual(self.snapshot(), {"LICENSE": sample("MIT")})
        self.assertEqual(list(self.backups.iterdir()), [])

    def test_installer_requires_no_network(self):
        self.base.write_bytes(sample("MIT"))
        # The payload is embedded; even unusable network proxies are irrelevant.
        env = {**self.env, "HTTPS_PROXY": "http://127.0.0.1:1", "HTTP_PROXY": "http://127.0.0.1:1"}
        self.run_installer("--confirm-rights", env=env)


if __name__ == "__main__":
    unittest.main()
