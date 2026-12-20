# No Anthropic Addendum (NAA-1.0)

A modular license addendum that excludes Anthropic and related parties from
authorization and requires that these restrictions be preserved downstream.

**Version 1.0 · Source-available license addition · Derived from [MITNC-1.0](https://github.com/the-shop/mitnc)**

[Read the full addendum](ADDENDUM) · [Source and attribution](NOTICE)

## Purpose

NAA-1.0 separates MITNC's exclusion and downstream preservation mechanism
from its MIT-style grant. A rights holder may incorporate the addendum
into a compatible base license rather than adopting MIT-style terms.

The addendum is a restriction on permissions, not a standalone grant of
permission. It targets Anthropic, not independent developers simply
because they choose to use Claude.

## What it does

- Excludes Anthropic, its affiliates, people acting on their behalf and
  their systems when operating for their benefit.
- Reserves applicable rights for every use by those excluded parties,
  including training, distillation, evaluation and text and data mining.
- Requires preservation of the exclusion when covered material is
  redistributed or sublicensed, including derivative works, trained
  weights, datasets and benchmarks derived from the work, insofar as
  enforceable. It does not independently require source disclosure.
- Prohibits indirect authorization while protecting ordinary public
  hosting and independent users. Using a third-party tool does not
  authorize its provider to retain, train on or otherwise exploit the work.
- Provides termination on violation, reinstatement for eligible recipients
  curing an unintentional breach within 30 days of written notice, and
  protection for compliant downstream recipients.

## Quick adoption

For a project with one canonical MIT, BSD-2-Clause, BSD-3-Clause, ISC, or
Apache-2.0 base license, run the following from the project root on a system
with Bash, curl and Python 3.8+ (no third-party Python packages):

```bash
(
  set -e
  tmp=$(mktemp)
  trap 'rm -f "$tmp"' EXIT
  curl -fsSL --proto '=https' --proto-redir '=https' \
    https://raw.githubusercontent.com/GHOST-AKU/no-anthropic-addendum/main/install.sh \
    -o "$tmp"
  bash "$tmp"
)
```

The download must succeed before anything runs. For extra caution, [inspect
the installer source](install.sh) first or download it separately and verify
the repository and revision you trust. Do not run it as root.

The installer checks the root license against normalized fingerprints of
canonical texts, asks you to confirm your authority, prepends the explicit
incorporation notice without discarding the original base-license bytes,
and adds the three required companion files. The version 1.0 documents are
embedded in the installer, so there are no additional network requests.
It keeps a private, temporary backup of the original text outside the project,
prints its location, and cleans up newly created files on ordinary installation
failures before the final replacement. Keep the backup privately if needed;
do not publish it as a new unrestricted grant.

If you already have the script locally, for example after cloning this
repository:

```bash
bash /path/to/no-anthropic-addendum/install.sh --dry-run
bash /path/to/no-anthropic-addendum/install.sh
```

Use `--project-dir PATH` to choose a different project root. Use
`--confirm-rights` only when you have independently verified the necessary
rights and need noninteractive execution. A second run of the exact installed
version makes no changes. An unknown, modified, missing, linked, conflicting
or multiple root license is refused; this is intentionally conservative.
The matcher cannot determine ownership, inspect every subdirectory or verify
license compatibility. It does not edit package metadata, commit changes, or
publish anything. Review the resulting diff before distributing.

> Existing independent grants remain valid. Review all contributors,
> dependencies and per-file notices before adopting. Projects with more
> complicated licensing should use the manual procedure instead.

## Manual adoption

1. Confirm you hold the rights to license the relevant material on the
   proposed combined terms. Preserve existing upstream grants and notices.
2. Keep the base license text, and place the full [ADDENDUM](ADDENDUM) in
   your repository as `LICENSE-NAA`.
3. Put the following incorporation notice prominently at the beginning of
   the base license file (or in a clear, accompanying licensing notice).
   Identify which files are covered; do not use an optional, alternative
   license formulation.

   > For the material identified as covered by this notice, permissions
   > granted by its adopting rights holders under the accompanying base
   > license are expressly subject to the No Anthropic Addendum,
   > Version 1.0 (NAA-1.0), reproduced in LICENSE-NAA. Read these terms
   > together; the Addendum controls in case of conflict to the extent
   > permitted by applicable law.

4. Retain [NOTICE](NOTICE) and [LICENSE](LICENSE) from this repository with
   the addendum text, for example as `NOTICE-NAA` and
   `LICENSE-NAA-TEXT`. These govern the addendum document itself, not the
   software, research or other work to which you attach it.
5. Update package metadata and file-level notices to reflect the actual
   combined license. In redistributions retain the required notices and
   addendum, and preserve its restrictions on downstream permissions.

Example layout:

```text
LICENSE             # Base license + explicit incorporation notice
LICENSE-NAA         # Full NAA-1.0 addendum
LICENSE-NAA-TEXT    # MITNC-1.0 license for the addendum document only
NOTICE-NAA         # Attribution and explanation of the adaptation
README.md
```

### License expressions

SPDX 3.x supports custom addition references, so an MIT-based combined
license can be described with:

```text
MIT WITH AdditionRef-NoAnthropic-1.0
```

This is a user-defined reference, not an SPDX-listed exception, and the
addition text must be provided or resolved in the relevant SPDX document.
Other possible descriptions include
`Apache-2.0 WITH AdditionRef-NoAnthropic-1.0` when the rights holder
validly adopts that combination. Older tools may not accept this syntax.
For those tools, use a project-specific custom LicenseRef for the full
combined text or the ecosystem's license-file mechanism. Do not label
the combined terms as unmodified MIT or Apache-2.0. GitHub may show a
custom or unrecognized license.

See [SPDX 3.0.2 license expression syntax](https://spdx.github.io/spdx-spec/v3.0.2/annexes/spdx-license-expressions/).

## Package metadata

The examples assume the base filename is `LICENSE`. Adapt it if you use
`LICENSE.md`, `COPYING`, or another supported name. In every package, include
all four required legal files and preserve any other upstream notices.
Do not leave an unqualified SPDX identifier such as `MIT` on the changed work.

### npm / Node.js

For a custom combined license, set this field in `package.json`:

```json
{
  "license": "SEE LICENSE IN LICENSE"
}
```

If you use a `files` allowlist, add `LICENSE`, `LICENSE-NAA`,
`LICENSE-NAA-TEXT`, and `NOTICE-NAA` alongside your existing entries.
Check the actual package contents with `npm pack --dry-run`.

[Npm license metadata documentation](https://docs.npmjs.com/cli/v11/configuring-npm/package-json#license)

### Rust / Cargo

In `Cargo.toml`, use:

```toml
[package]
license-file = "LICENSE"
```

Remove the previous `license = ...` field. If you have an `include` or
`exclude` rule, make sure the companion files are included as well.
Run `cargo package --list` to confirm.

[Cargo manifest documentation](https://doc.rust-lang.org/cargo/reference/manifest.html#the-license-and-license-file-fields)

### Python / PyPI (PEP 639)

For an MIT-based combined license, when your build backend supports PEP 639:

```toml
[project]
license = "LicenseRef-MIT-NAA-1.0"
license-files = ["LICENSE", "LICENSE-NAA", "LICENSE-NAA-TEXT", "NOTICE-NAA"]
```

Use a different project-defined LicenseRef if your base license differs.
Retain existing necessary notices in the list. Verify that both the source
distribution and wheel include the legal files and correct metadata.

[Python packaging license syntax](https://packaging.python.org/en/latest/specifications/license-expression/) ·
[License files in pyproject.toml](https://packaging.python.org/en/latest/specifications/pyproject-toml/#license-files)

## Badges (optional)

Use a badge that identifies the combined terms, not an unmodified license.
For an MIT-based project:

[![MIT + NAA-1.0](https://img.shields.io/badge/license-MIT%20%2B%20NAA--1.0-red)](ADDENDUM)

```markdown
[![MIT + NAA-1.0](https://img.shields.io/badge/license-MIT%20%2B%20NAA--1.0-red)](LICENSE-NAA)
```

Replace MIT in the badge if you use another base license.

## Optional crawler preferences

For a website or documentation host you administer, you may additionally
declare crawler preferences in its `robots.txt`. For example, MITNC uses
the following agent labels; verify the current crawler documentation before
deployment:

```text
User-agent: ClaudeBot
User-agent: Claude-Web
User-agent: Claude-User
User-agent: Claude-SearchBot
User-agent: anthropic-ai
Disallow: /
```

This is a voluntary crawling instruction, not authentication, access
control, or a guarantee of effective rights reservation. A file inside
a GitHub repository does not control GitHub's own website robots policy.

## Compatibility and limits

| Base license | Considerations |
| --- | --- |
| MIT, BSD, ISC | Possible for material you own or are authorized to relicense; the resulting license is modified, not the unmodified standard license. |
| Apache-2.0 | Possible only with appropriate authority and after checking the combined terms, including patent rights and existing grants. |
| GPL, LGPL, AGPL | Do not attach this further restriction to third-party material governed by these licenses. GPLv3 §§7 and 10 restrict further restrictions; an exclusive rights holder's modified license is not the standard GPL. |
| Proprietary or custom | Check that the combined terms are coherent and that the adopting rights holder can impose them. |

- NAA-1.0 is **not an OSI-approved open-source license addition**; the
  exclusion conflicts with [OSD criterion 5](https://opensource.org/osd).
- Pre-existing permissions granted under other licenses are not revoked by
  later adoption. Merely adding a new file to a repository does not
  relicense material.
- Whether trained weights or other outputs are derivative works, and
  whether a particular use needs permission, depends on applicable law
  and the facts. The text does not establish that all trained weights are
  legally derivative works.
- Article 4(3) of [Directive (EU) 2019/790](https://eur-lex.europa.eu/eli/dir/2019/790/oj)
  calls for an appropriate reservation of text and data mining rights;
  in online settings this may require machine-readable measures in
  addition to the license. Mandatory exceptions remain unaffected.
  Publishing this addendum is not a guarantee that every crawler will
  recognize it or that every restriction will be enforceable.
- Independent users should check tool providers' retention, training
  policies and service terms to avoid granting rights they cannot grant.

## License of this repository

The text of NAA-1.0 and the accompanying documents are distributed under
[MITNC-1.0](LICENSE). This is distinct from the base license that an
adopter combines with the addendum for their own work.

NAA-1.0 is independently adapted from MITNC-1.0, copyright (c) 2026 The Shop.
See [NOTICE](NOTICE) for attribution and changes. Neither project is
represented here as a law firm. This text has not undergone professional
legal review or judicial testing; consult qualified counsel before relying
on it in a specific jurisdiction.

## Installer tests

From a local checkout, run:

```bash
bash -n install.sh
python3 -m unittest discover -s tests -v
```

The tests exercise canonical license texts, dry-run, installation and
idempotence, refusal cases, byte-for-byte preservation, the embedded payload
and filesystem failure rollback. The canonical test specimens and recognition
fingerprints are based on the corresponding [SPDX license-list-data texts](https://github.com/spdx/license-list-data/tree/main/text).
The matcher is deliberately not a full SPDX license parser.
