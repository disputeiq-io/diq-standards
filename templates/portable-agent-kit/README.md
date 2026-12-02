# Portable Engineering & Feature Delivery Agent Kit

A project-agnostic starter kit of agent skills and a repository `AGENTS.md` contract you can drop into any software project.

## Contents

- `AGENTS.md` — Template repository contract covering architecture boundaries, security/zero-PII rules, testing expectations, and commit/PR conventions.
- `skills/feature-delivery-lifecycle/SKILL.md` — Five-gate delivery discipline enforcing TDD, E2E verification, PR + independent code review, comment resolution, and docs sync.
- `skills/engineering-standards/SKILL.md` — Core software craftsmanship rules covering modular boundaries, safe test data, deterministic verification, and atomic commits.

## Option A: Install Globally (All Projects on This Machine)

Copy both skill folders into your AI coding tool's global skills directory:

- **Google Antigravity / Gemini**: `C:\Users\<USER>\.gemini\config\skills\` (Windows) or `~/.gemini/config/skills/` (macOS/Linux)
- **OpenAI Codex / Cross-Tool `.agents`**: `~/.agents/skills/`
- **Claude Code**: `~/.claude/skills/`

Example (PowerShell):

```powershell
$dest = "$HOME\.gemini\config\skills"
New-Item -ItemType Directory -Force -Path $dest | Out-Null
Copy-Item -Recurse -Force .\skills\* $dest
```

Example (bash/zsh):

```bash
mkdir -p ~/.gemini/config/skills
cp -R ./skills/* ~/.gemini/config/skills/
```

## Option B: Install Inside a Specific Repository

1. Copy `AGENTS.md` to `<repo>/AGENTS.md` and replace every `<PLACEHOLDER>` (`<PROJECT_NAME>`, `<ORG>`, `<VERIFY_CMD>`, `<E2E_CMD>`).
2. Copy `skills/*` to `<repo>/.agents/skills/`:

```powershell
New-Item -ItemType Directory -Force -Path "<repo>\.agents\skills" | Out-Null
Copy-Item -Force .\AGENTS.md "<repo>\AGENTS.md"
Copy-Item -Recurse -Force .\skills\* "<repo>\.agents\skills\"
```

Commit `AGENTS.md` and `.agents/skills/` so every human contributor and agent shares the exact same workflow and quality gates.
