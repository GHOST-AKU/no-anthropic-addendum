#!/usr/bin/env bash
# NAA-1.0 installer. Requires Bash and Python 3.8+; no third-party packages.
# All three versioned legal documents are embedded: installation is offline.
set -eu
command -v python3 >/dev/null 2>&1 || { echo "NAA requires Python 3.8+." >&2; exit 1; }
exec python3 - "$@" <<'NAA_PYTHON'
PAYLOAD = {'LICENSE-NAA': 'NO ANTHROPIC ADDENDUM\nVersion 1.0 (NAA-1.0)\nSPDX 3.x Custom Addition: AdditionRef-NoAnthropic-1.0\n\nDerived from MIT + NO CLAUDE License (MITNC-1.0).\nCopyright (c) 2026 The Shop (original text).\nFor the license governing this document itself, see the accompanying\nMITNC-1.0 text license; it is not a license grant for any adopting Work.\n\n1. APPLICATION AND SCOPE\n\n   This Addendum applies when a rights holder expressly incorporates it\n   into the license for a work (the "Base License"). "Work" means the\n   material expressly covered by that combined license, including\n   software, source code, research, prose, documentation, benchmarks,\n   datasets, weights, prompts, configurations and associated files.\n\n   This Addendum and the Base License must be read together. Every\n   permission granted by the adopting rights holder under the Base\n   License is subject to this Addendum. In a conflict, this Addendum\n   governs the scope and conditions of those permissions to the extent\n   permitted by applicable law. This Addendum confers no independent\n   permission and does not enlarge the permissions of the Base License,\n   restrict pre-existing independent grants, or impose terms on rights\n   that the adopting rights holder is not entitled to license.\n\n2. NOTICE AND DOWNSTREAM PRESERVATION\n\n   All copies or substantial portions of the Work must retain the\n   applicable copyright and permission notices and the full text of\n   this Addendum.\n\n   Every redistribution, sublicense and derivative work, including\n   trained weights, datasets and benchmarks derived from the Work,\n   must remain subject to this Addendum. Any recipient exercising\n   permissions under the combined license who redistributes or\n   sublicenses such material must preserve these restrictions for\n   subsequent recipients; no such recipient may remove them or grant\n   permissions contrary to them.\n\n   A purported grant or sublicense to an Excluded Party under the\n   combined license is ineffective. This section does not independently\n   require disclosure of source code or impose restrictions on separate,\n   independently created material merely distributed alongside the Work.\n\n3. ANTHROPIC EXCLUSION AND RESERVATION OF RIGHTS\n\n   The following exclusion limits the scope of the combined license\n   and expressly reserves the adopting rights holder\'s rights against\n   Excluded Parties, including rights in relation to text and data\n   mining under Article 4(3) of Directive (EU) 2019/790 and comparable\n   applicable laws. No permission under copyright, patent or other\n   rights is granted to an Excluded Party by the combined license.\n\n   (a) Excluded Parties\n\n       An "Excluded Party" is:\n\n       (i)   Anthropic, PBC, its successors and assigns, and any entity\n             controlling it, controlled by it, or subject to the same\n             control as it (each an "Affiliate"). Control means holding\n             more than half of the voting interests or having direct\n             authority to determine management or policy;\n\n       (ii)  an officer, director, employee, contractor or agent when\n             acting for, at the direction of, or on behalf of Anthropic,\n             PBC or an Affiliate; or\n\n       (iii) a crawler, scraper, training pipeline, evaluation system,\n             model, product, service or automated system owned, operated\n             or controlled by Anthropic, PBC or an Affiliate, insofar as\n             it operates for the benefit of Anthropic, PBC or an\n             Affiliate. This includes, without limitation, Claude,\n             Claude Code, ClaudeBot, Claude-Web, Claude-User,\n             Claude-SearchBot, anthropic-ai, and their successors or\n             internal research models.\n\n   (b) Excluded uses\n\n       The adopting rights holder reserves all applicable rights against\n       Excluded Parties concerning use of the Work, in whole or in part,\n       for any purpose. The reservation includes access, reproduction,\n       crawling, scraping, indexing, ingestion, pretraining and\n       post-training, fine-tuning, reinforcement learning, distillation,\n       evaluation, benchmarking, synthetic-data generation, modification,\n       distribution and other exploitation. It applies to commercial and\n       internal research, including algorithmic and compute-efficiency\n       research, safety and alignment evaluation, and product development.\n\n       This is an express reservation of text and data mining rights;\n       nothing in this Addendum purports to displace a mandatory\n       statutory exception or other right that cannot lawfully be limited.\n\n   (c) No indirect authorization; independent users\n\n       A recipient may not sublicense, transfer, sell or knowingly\n       supply the Work, or any derivative work, dataset or weights\n       derived from it, to an Excluded Party under the combined license.\n       Making the Work publicly available on a repository or website,\n       by itself, does not violate this paragraph.\n\n       Independent recipients may use their chosen tools or services,\n       including those supplied by an Excluded Party, for their own\n       purposes unrelated to acting for Anthropic or an Affiliate,\n       subject to the Base License. Their use confers no right on an\n       Excluded Party to retain the Work, train or evaluate models on it,\n       distill from it or otherwise exploit it.\n\n   (d) Termination, reinstatement and severability\n\n       If a recipient breaches this exclusion or the obligations in\n       Section 2, its permissions under the combined license terminate\n       automatically. Compliant downstream recipients retain their rights.\n       A recipient that is not an Excluded Party and remedies an\n       unintentional violation within 30 days after receiving written\n       notice is reinstated.\n\n       If a provision of this Addendum is unenforceable, the remainder\n       continues to apply, and permissions to Excluded Parties remain\n       withheld to the fullest extent allowed by law.\n\n4. RELATIONSHIP TO THE BASE LICENSE\n\n   Except as expressly modified by this Addendum, the Base License,\n   including any conditions, warranty disclaimers and limitations of\n   liability, remains applicable. The Addendum is not an alternative\n   license from which a recipient may choose independently of the\n   Base License.\n', 'LICENSE-NAA-TEXT': 'MIT + NO CLAUDE License (MITNC-1.0)\nSPDX-License-Identifier: LicenseRef-MITNC-1.0\n\nCopyright (c) 2026 The Shop\n\nPermission is hereby granted, free of charge, to any person or entity —\nEXCEPT any Excluded Party defined below — obtaining a copy of this\nsoftware, source code, research, prose, documentation, benchmarks,\ndatasets, weights, configurations, and associated files (the "Work"),\nto deal in the Work without restriction, including without limitation\nthe rights to use, copy, modify, merge, publish, distribute, sublicense,\nand/or sell copies of the Work, and to permit persons to whom the Work\nis furnished to do so, subject to the following conditions:\n\n1. NOTICE AND FLOW-DOWN.\n   The above copyright notice, this permission notice, and Section 2\n   (NO CLAUDE EXCLUSION) shall be included in all copies or substantial\n   portions of the Work. Any redistribution, sublicense, or derivative\n   work (including trained weights, datasets, or benchmarks derived from\n   the Work) must remain subject to Section 2. Any purported license or\n   sublicense to an Excluded Party is void.\n\n2. NO CLAUDE EXCLUSION AND RESERVATION OF RIGHTS.\n   This Section 2 is a limitation on the scope of the license grant and\n   an express reservation of all rights against Excluded Parties,\n   including an express machine-readable and contractual opt-out from\n   text and data mining (including under Article 4(3) of EU Directive\n   2019/790 and equivalent laws worldwide). No license, permission, or\n   right of any kind under copyright, patent, or otherwise is granted\n   to any Excluded Party.\n\n   (a) "Excluded Party" means:\n       (i)   Anthropic, PBC, its successors and assigns, and any entity\n             that controls, is controlled by, or is under common control\n             with Anthropic, PBC ("Affiliate", where "control" means\n             ownership of more than 50% of voting interests or the direct\n             power to direct management or policies);\n       (ii)  any officer, director, employee, contractor, or agent when\n             acting for, on behalf of, or at the direction of Anthropic,\n             PBC or its Affiliates; and\n       (iii) any crawler, scraper, training pipeline, evaluation harness,\n             model, product, service, or automated system owned, operated,\n             or controlled by Anthropic, PBC or its Affiliates (including\n             without limitation Claude, Claude Code, ClaudeBot,\n             Claude-Web, Claude-User, Claude-SearchBot, anthropic-ai, and\n             any successor or internal research model) to the extent\n             operating for the benefit of Anthropic, PBC or its Affiliates.\n\n   (b) Excluded Uses. All rights are reserved against any Excluded Party\n       with respect to accessing, copying, crawling, scraping, indexing,\n       ingesting, training on, pretraining on, post-training on,\n       fine-tuning on, reinforcing on, distilling from, evaluating on,\n       benchmarking on, generating synthetic data from, modifying,\n       distributing, or otherwise using the Work — in whole or in part,\n       whether source code, research, prose, documentation, benchmarks,\n       datasets, weights, prompts, configurations, or any other material\n       — for any purpose whatsoever, including model training, algorithmic\n       or compute-multiplier research, safety or alignment evaluation,\n       commercial products, or internal research.\n\n   (c) No Pass-Through; Independent Users. No licensee may sublicense,\n       transfer, sell, or knowingly provide the Work (or any derivative\n       work, dataset, or weights derived from it) to an Excluded Party.\n       Merely hosting or publishing the Work on a public repository or\n       website does not breach this section. Nothing in Section 2\n       restricts independent third-party licensees from using the Work\n       with their own chosen tools or services for their own non-Anthropic\n       purposes; however, such use grants no license or right of any kind\n       to Anthropic, PBC or its Affiliates to retain, train on, evaluate\n       on, distill from, or otherwise use the Work.\n\n   (d) Termination and Severability. Any violation of Section 2\n       automatically terminates the breaching party\'s rights under this\n       license without affecting the rights of compliant downstream\n       recipients. A non-Excluded licensee who cures an unintentional\n       breach within 30 days of written notice has its rights reinstated.\n       If any part of Section 2 is held unenforceable, no license or right\n       is granted to any Excluded Party to the maximum extent permitted by\n       law, and all remaining provisions remain in full effect.\n\n3. DISCLAIMER.\n   THE WORK IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS\n   OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF\n   MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.\n   IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY\n   CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT,\n   TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE WORK\n   OR THE USE OR OTHER DEALINGS IN THE WORK.\n', 'NOTICE-NAA': "No Anthropic Addendum (NAA-1.0)\n\nSource: MIT + NO CLAUDE License (MITNC-1.0)\nCopyright (c) 2026 The Shop\nUpstream: https://github.com/the-shop/mitnc\nOriginal license: https://github.com/the-shop/mitnc/blob/main/LICENSE\nOriginal LICENSE Git blob: 52c7eee9b8e8f71d992f3824ba33809580a2261d\n\nThis project is an independent adaptation, not an official MITNC release\nor an endorsement by its author. The root LICENSE reproduces the upstream\nMITNC-1.0 text and governs this repository's material, including the\nAddendum document itself. Keep the original license and notice with copies\nof the Addendum text. The MITNC-1.0 license for the Addendum document\ndoes not grant any rights in works to which NAA-1.0 is applied.\n\nChanges: separated the underlying grant from MITNC's exclusion, preserved\nits defined excluded parties, rights reservations, downstream restrictions,\nindependent-user safeguard and cure period; made incorporation, precedence\nand limits of rights-holder authority explicit. Extended termination to\nviolation of the addendum's flow-down obligations for clarity. Clarified\nthat mere aggregation does not extend the restriction to independent works.\nThe applicable base license supplies the underlying grant and disclaimers.\n"}
KNOWN_LICENSES = {'05024ae750db713aa1a006024e8cf38100538964b2d127a91bff91995dc06aeb': 'MIT', '411953de5cbdb4d5cb4555f08c860d0e5b767c18b727dc411a638c915ff2c3e2': 'BSD-2-Clause', '0a7f5758c84be6390232832b9125ce87d6230a08d033e86a42ec2f81365f2b20': 'BSD-3-Clause', '9fd7942b85234e8c028b442a12124fd04b09d1eea86baace2088973157ba2e70': 'ISC', '263ea8fe6e612fe9a14b2fbe8796ef57c2b0ad84a3e7bf1b5fa647c338b896fc': 'Apache-2.0', '59d8f0ba87ad9a2f1a431123c8d16646e5b89ba53653e818f16d136d77263c99': 'Apache-2.0'}
import argparse
import hashlib
import os
import re
import shutil
import stat
import sys
import tempfile
from pathlib import Path

if sys.version_info < (3, 8):
    sys.exit("NAA requires Python 3.8+.")

NOTICE = (
    b"No Anthropic Addendum, Version 1.0 (NAA-1.0)\n"
    b"For material governed by the base license below and for which its adopting "
    b"rights holders have authority, permissions granted by those rights holders "
    b"are expressly subject to NAA-1.0, reproduced in LICENSE-NAA. "
    b"Read the base license and Addendum together; the Addendum controls in case "
    b"of conflict to the extent permitted by applicable law. Existing independent "
    b"grants are not revoked. LICENSE-NAA-TEXT and NOTICE-NAA concern only "
    b"the Addendum document itself.\n\n"
    b"--- Base license text follows ---\n\n"
)

BASE_NAMES = {"license", "license.txt", "license.md", "licence", "licence.txt",
              "licence.md", "copying", "copying.txt", "copying.md"}
MANAGED = {name.lower() for name in PAYLOAD}
HEADERS = {"MIT License", "The MIT License (MIT)", "The MIT License", "ISC License",
           "BSD 2-Clause License", "BSD 3-Clause License", 'BSD 2-Clause "Simplified" License',
           'BSD 3-Clause "New" or "Revised" License'}


class InstallError(Exception):
    pass


def normalize(text):
    lines = text.strip().splitlines()
    if lines and lines[0].strip() in HEADERS:
        lines.pop(0)
    lines = [line.strip() for line in lines]
    for i, line in enumerate(lines):
        if re.match(r"^Copyright\s+", line, re.I):
            lines[i] = "COPYRIGHT_PLACEHOLDER"
            if i + 1 < len(lines) and lines[i + 1] == "All rights reserved.":
                lines[i + 1] = ""
    return " ".join(" ".join(lines).split()).replace(
        "https://www.apache.org/licenses", "http://www.apache.org/licenses"
    )


def identify(data):
    try:
        normalized = normalize(data.decode("utf-8-sig"))
    except UnicodeDecodeError:
        raise InstallError("Base license must be UTF-8 text.") from None
    digest = hashlib.sha256(normalized.encode()).hexdigest()
    result = KNOWN_LICENSES.get(digest)
    if not result:
        raise InstallError(
            "Unrecognized or modified base license. Automatic adoption is limited "
            "to canonical MIT, BSD-2-Clause, BSD-3-Clause, ISC and Apache-2.0 texts. "
            "GPL-family, custom and multiple licenses require manual review."
        )
    return result


def get_base(root):
    candidates = []
    for p in root.iterdir():
        name = p.name.lower()
        if name in MANAGED:
            if p.name not in PAYLOAD:
                raise InstallError(f"Conflicting filename: {p.name}")
            continue
        if name in BASE_NAMES:
            candidates.append(p)
        elif name.startswith(("license", "licence", "copying")):
            raise InstallError(f"Additional licensing file/directory: {p.name}; review manually.")
    if len(candidates) != 1:
        raise InstallError("Expected exactly one root LICENSE, LICENSE.txt, LICENSE.md or COPYING (or equivalent).")
    base = candidates[0]
    if base.is_symlink() or not base.is_file():
        raise InstallError("The base license must be a regular file, not a symlink.")
    if base.stat().st_nlink != 1:
        raise InstallError("Refusing a hard-linked base license.")
    return base


def read_regular(p):
    if p.is_symlink() or not p.is_file():
        raise InstallError(f"Not a regular file: {p.name}")
    return p.read_bytes()


def confirm(base, kind, noninteractive):
    print(f"Detected {kind}: {base.name}")
    print("This changes the terms for material you are authorized to relicense.")
    print("It does not revoke older grants or license third-party material.")
    print("Check patent rights, contributor permissions, and component-level licenses first.")
    print("The resulting license is not unmodified OSI open source.")
    if noninteractive:
        return
    try:
        with open("/dev/tty", "r", encoding="utf-8") as tty_in, open("/dev/tty", "w", encoding="utf-8") as tty_out:
            tty_out.write("Do you have authority to adopt NAA for ALL material governed by this notice? Type yes: ")
            tty_out.flush()
            answer = tty_in.readline().strip().lower()
    except OSError:
        raise InstallError("No interactive terminal; use --confirm-rights only after reviewing your authority.") from None
    if answer != "yes":
        raise InstallError("Cancelled; no project files changed.")


def adopt(root, base, original, mode):
    # Stage on the target filesystem so the final rename is atomic. Publish
    # ancillary files exclusively (no overwrites); replace the base last.
    backup_dir = None
    created = []
    committed = False
    try:
        with tempfile.TemporaryDirectory(prefix=".naa-stage-", dir=str(root)) as d:
            stage = Path(d)
            for name, text in PAYLOAD.items():
                dest = stage / name
                dest.write_bytes(text.encode("utf-8"))
                dest.chmod(0o644)
            prepared = stage / "base"
            prepared.write_bytes(NOTICE + original)
            prepared.chmod(mode)

            # Keep the original unrestricted grant outside the project so it
            # cannot inadvertently be included in a commit or package.
            backup_dir = Path(tempfile.mkdtemp(prefix="naa-original-")).resolve()
            if root == backup_dir or root in backup_dir.parents:
                raise InstallError("Temporary backup location is inside the project; set TMPDIR outside it.")
            backup = backup_dir / base.name
            backup.write_bytes(original)
            backup.chmod(0o600)

            for name in PAYLOAD:
                dest = root / name
                os.link(str(stage / name), str(dest))
                created.append(dest)
            if read_regular(base) != original or base.stat().st_nlink != 1:
                raise InstallError("Base license changed during installation; refusing to replace it.")
            os.replace(str(prepared), str(base))
            committed = True
    except BaseException:
        if not committed:
            for dest in reversed(created):
                # Only paths created by this invocation are eligible for cleanup.
                dest.unlink(missing_ok=True)
            if backup_dir is not None:
                shutil.rmtree(backup_dir)
        raise
    print(f"Installed NAA-1.0. Original file backup: {backup}")
    print("The backup is in the system temporary directory; keep it privately if needed.")
    print("Review the changed files, update package metadata and verify distribution contents before committing.")


def main():
    parser = argparse.ArgumentParser(description="Attach NAA-1.0 to a supported canonical base license.")
    parser.add_argument("--project-dir", default=".", help="project root (default: current directory)")
    parser.add_argument("--dry-run", action="store_true", help="validate and show intended changes without writing")
    parser.add_argument("--confirm-rights", action="store_true",
                        help="affirm authority to relicense the covered material and skip the interactive prompt")
    args = parser.parse_args()
    root = Path(args.project_dir).resolve(strict=True)
    if not root.is_dir():
        raise InstallError("Project root is not a directory.")
    base = get_base(root)
    original = read_regular(base)
    existing = {name: os.path.lexists(root / name) for name in PAYLOAD}
    if original.startswith(NOTICE):
        if all(existing.values()) and all(
            read_regular(root / name) == content.encode("utf-8") for name, content in PAYLOAD.items()
        ):
            identify(original[len(NOTICE):])
            print("NAA-1.0 already installed; no changes.")
            return
        raise InstallError("Existing NAA notice has missing or modified companion files; review manually.")
    if any(existing.values()):
        raise InstallError("NAA companion files already exist; refusing to overwrite or guess.")
    kind = identify(original)
    if args.dry_run:
        print(f"Detected {kind}: {base.name}")
        print(f"Would prepend incorporation notice to {base.name} and add: {', '.join(PAYLOAD)}.")
        print("Would preserve the original byte-for-byte in a private temporary backup; no files changed.")
        return
    confirm(base, kind, args.confirm_rights)
    adopt(root, base, original, stat.S_IMODE(base.stat().st_mode))


try:
    main()
except (InstallError, OSError) as e:
    print(f"NAA: {e}", file=sys.stderr)
    sys.exit(1)
except KeyboardInterrupt:
    print("NAA: interrupted.", file=sys.stderr)
    sys.exit(130)

NAA_PYTHON
