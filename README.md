# diq-standards

Central engineering standards, skills, and developer-experience tooling for the **DisputeIQ** polyrepo platform (`disputeiq-io`).

## Contents

- **Agent Skills**:
  - [disputeiq-engineering](.agents/skills/disputeiq-engineering/SKILL.md) — Core repository rules, golden invariants, virtual threads, idempotency, RAG/AI gates, and Definition of Done.
  - [disputeiq-feature-delivery](.agents/skills/disputeiq-feature-delivery/SKILL.md) — Mandatory 5-gate delivery workflow (Superpowers plugin checks, Playwright E2E in `diq-e2e`, PR creation & independent code review, solving all PR comments, and updating `README.md` + GitHub repo descriptions).
  - [portable-agent-kit](templates/portable-agent-kit/README.md) — Project-agnostic export kit (`AGENTS.md` template + `feature-delivery-lifecycle` and `engineering-standards` skills) ready to copy into other repositories or global agent folders.
- **Checkstyle**: [checkstyle.xml](config/checkstyle/checkstyle.xml)
- **Commitlint & Lefthook**: [commitlint.config.mjs](config/commitlint/commitlint.config.mjs), [lefthook-java.yml](config/lefthook/lefthook-java.yml), [lefthook-web.yml](config/lefthook/lefthook-web.yml)
- **Git & Editor Hygiene**: [.gitignore](config/git/.gitignore) (ignores build outputs including IDE-generated `bin/` directories), [.gitattributes](config/git/.gitattributes), [.editorconfig](config/git/.editorconfig)
- **GitHub Governance**: [pull_request_template.md](config/github/pull_request_template.md), [CODEOWNERS](config/github/CODEOWNERS), [main-branch-ruleset.json](config/rulesets/main-branch-ruleset.json), [Renovate preset](config/renovate/default.json)
- **Toolchain & Repo Scripts**: [ensure-toolchain.ps1](scripts/ensure-toolchain.ps1) (portable JDK 21 & Gradle installer), [bootstrap-org.ps1](scripts/bootstrap-org.ps1), [push-all-repos.ps1](scripts/push-all-repos.ps1)

## Quick Start

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\ensure-toolchain.ps1
powershell -ExecutionPolicy Bypass -File .\scripts\bootstrap-org.ps1 -LocalOnly
```

### Toolchain Script Parameters (`ensure-toolchain.ps1`)

`scripts/ensure-toolchain.ps1` uses no machine-specific paths and accepts optional parameters:

- `-UserHome` (default: `$env:USERPROFILE`) — Base directory where `.jdks\temurin-21` and `.gradle\gradle-<GradleVersion>` are resolved.
- `-GradleVersion` (default: `"8.10.2"`) — Gradle distribution version to install or verify.
- `-SeedGradleDir` (default: `""`) — Optional local Gradle directory to copy from when Gradle is missing. If omitted or unavailable, the script falls back to downloading `https://services.gradle.org/distributions/gradle-<GradleVersion>-bin.zip` over TLS 1.2 into `$env:TEMP`, extracting it into `.gradle\gradle-<GradleVersion>`, and cleaning up temporary files.
