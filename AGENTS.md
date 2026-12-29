# Working in `fwdi-ai/homebrew-tap`

Official public Homebrew tap for the **Forward Intelligence** native CLI (`brew install fwdi-ai/tap/fwdi`), mounted at **`sdks/homebrew-tap`** (`L4-sdks-distribution`, public, `branch = main`) inside **`fwdi-ai/workspace`**.

## Repository Topology & Formula Contract

- **Formula (`Formula/fwdi.rb`):** Rendered deterministically by `scripts/render_formula.py` from signed release `SHA256SUMS` published by `fwdi-ai/fwdi-rs`.
- **Canonical URLs:** Homepage points to `https://fwdi.ai/docs`; release tarballs resolve strictly from `https://github.com/fwdi-ai/fwdi-rs/releases/download/v<version>/`.
- **Public OSS hygiene:** Never commit internal issue IDs, customer identifiers, private infrastructure hostnames, or credentials.

## Branch & Promotion Policy

- Single default branch **`main`** (`branch_policy.test = "main"` in `fwdi-ai/workspace`).
- Open all formula or script updates via Pull Request against **`--base main`** (including automated formula updates from `fwdi-ai/fwdi-rs` releases). Start manual edits from `fwdi-ai/workspace` with `make branch MODULE=homebrew-tap BRANCH=chore/<topic>` and publish via `uv run python scripts/dev/submodule_pull_request.py --submodule homebrew-tap --title "<conventional title>" --ready`.
- Never push directly to `main` or bypass branch rulesets.

## Planning & Estimation

- Anchor all plans and sequencing to **milestones** and their hierarchy (Initiative → Project → Milestone → Parent issue → Sub-issue) — never calendar days or weeks.

## Local Quality Gate

```bash
ruby -c Formula/fwdi.rb
brew tap fwdi-ai/tap "$PWD"
brew install fwdi-ai/tap/fwdi
brew test fwdi-ai/tap/fwdi
fwdi version
fwdi doctor --offline
```

CI verifies Ruby syntax, all 4 platform binary URLs and SHA-256 checksums, plus Homebrew install smoke tests on both `ubuntu-latest` and `macos-latest`.
