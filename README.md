# diq-standards

Central engineering standards, skills, and developer-experience tooling for the **DisputeIQ** polyrepo platform (`disputeiq-io`).

## Contents

- **Agent Skills**:
  - [disputeiq-engineering](.agents/skills/disputeiq-engineering/SKILL.md) — Core repository rules, golden invariants, virtual threads, idempotency, RAG/AI gates, and Definition of Done.
  - [disputeiq-feature-delivery](.agents/skills/disputeiq-feature-delivery/SKILL.md) — Mandatory 5-gate delivery workflow (Superpowers plugin checks, Playwright E2E in `diq-e2e`, PR creation & independent code review, solving all PR comments, and updating `README.md` + GitHub repo descriptions).
  - [portable-agent-kit](templates/portable-agent-kit/README.md) — Project-agnostic export kit (`AGENTS.md` template + `feature-delivery-lifecycle` and `engineering-standards` skills) ready to copy into other repositories or global agent folders.
- **Checkstyle**: [checkstyle.xml](config/checkstyle/checkstyle.xml)
- **Commitlint & Lefthook**: [commitlint.config.mjs](config/commitlint/commitlint.config.mjs), [lefthook-java.yml](config/lefthook/lefthook-java.yml), [lefthook-web.yml](config/lefthook/lefthook-web.yml)
- **Git & Editor Hygiene**: [.gitignore](config/git/.gitignore), [.gitattributes](config/git/.gitattributes), [.editorconfig](config/git/.editorconfig)
- **GitHub Governance**: [pull_request_template.md](config/github/pull_request_template.md), [CODEOWNERS](config/github/CODEOWNERS), [main-branch-ruleset.json](config/rulesets/main-branch-ruleset.json), [Renovate preset](config/renovate/default.json)
- **Toolchain & Repo Scripts**: [ensure-toolchain.ps1](scripts/ensure-toolchain.ps1), [bootstrap-org.ps1](scripts/bootstrap-org.ps1), [push-all-repos.ps1](scripts/push-all-repos.ps1)

## Quick Start

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\ensure-toolchain.ps1
powershell -ExecutionPolicy Bypass -File .\scripts\bootstrap-org.ps1 -LocalOnly
```
