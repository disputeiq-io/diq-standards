---
name: disputeiq-feature-delivery
description: >-
  Use when implementing, modifying, or shipping any feature, enhancement, or behavior change in a
  DisputeIQ repository before writing code, opening a PR, or claiming completion.
---

# DisputeIQ Mandatory Feature Delivery Lifecycle

## Overview

Every feature, enhancement, or bugfix across `disputeiq-io` MUST clear **all 5 delivery gates** in order. Unit tests alone or pushing straight to `main` are never considered done.

**Core Iron Law:**

```text
NO MERGE OR COMPLETION CLAIM WITHOUT:
1. Superpowers checks  ->  2. Playwright E2E (diq-e2e)  ->  3. Reviewed PR  ->  4. Solved PR comments  ->  5. Updated README & repo description
```

---

## Gate 1 — Superpowers Plugin Checks (No Unplanned or Untested Edits)

Before editing code in any `diq-*` repository, activate and follow the `superpowers` plugin skills:

1. **`superpowers:brainstorming`**: Confirm scope, requirements, tenancy/contract impact, and UX/architecture tradeoffs before designing changes.
2. **`superpowers:writing-plans`**: Write an explicit step-by-step plan covering affected repos (`diq-web` / Java service + `diq-e2e`).
3. **`superpowers:test-driven-development`**: Follow strict **RED -> GREEN -> REFACTOR** (`No production code without a failing test first`).
4. **`superpowers:executing-plans`** (or `subagent-driven-development` + `systematic-debugging` on failures): Execute in small atomic commits on a feature branch (`feat/DIQ-<id>-<slug>` or `fix/DIQ-<id>-<slug>`).
5. **`superpowers:verification-before-completion`**: Re-run every repo verification command AFTER the final edit and observe exit `0`:
   - `diq-web`: `npm run format:check`, `npm run lint` (`--max-warnings=0`), `npm run typecheck`, `npm run test`, `npm run build`.
   - Java services: `.\gradlew.bat check --no-daemon` (Spotless, Checkstyle, JUnit, JaCoCo).

---

## Gate 2 — Playwright End-to-End Verification (`diq-e2e` & Playwright MCP)

Even when changing only a backend endpoint or a small UI control, **verify end-to-end in `D:\Projects\disputeiq\diq-e2e`**:

1. **Deploy Updated Artifacts to Kubernetes** (when Rancher Desktop / cluster is running):
   - Rebuild only the changed service/UI image (`docker compose -f D:\Projects\disputeiq\diq-infra\docker\docker-compose.stack.yml build <svc>`) and run `kubectl --context rancher-desktop -n disputeiq rollout restart deployment/<svc>` + wait for `rollout status`.
2. **Update & Run Playwright E2E Specs (`diq-e2e`)**:
   - Add or update Page Objects (`playwright/pages/`) and specs (`playwright/tests/`) covering the new behavior and viewports (`09-responsive-viewports.spec.ts` when layout/UI changes).
   - Run `npx tsc --noEmit` and `npx playwright test` against live `http://localhost:5173` (strict zero `console.error`, zero `pageerror`, and zero unexpected `/api/` 404/5xx). Only use `E2E_OFFLINE_SEED=1` (`-OfflinePreview`) when Kubernetes is offline, and report that scope explicitly.
3. **Interactive Playwright MCP Check (UI Changes)**:
   - Use the `playwright` MCP tools (`browser_navigate`, `browser_resize`, `browser_snapshot`, `browser_close`) to inspect rendered layout, accessibility, and browser console health.
   - *(Note: Cross-repo updates to `diq-e2e` and `diq-standards` happen in their own dedicated branches/PRs following contract/code -> E2E sequence.)*

---

## Gate 3 — Pull Request with Independent Code Review

**Never commit or push feature work directly to `main`.**

1. Push your feature branch:
   ```powershell
   git push -u origin feat/DIQ-<id>-<slug>
   ```
2. Open a Pull Request using the repository PR template (`What`, `Why`, `How Tested`, `Risk`, `Rollback`):
   ```powershell
   gh pr create -R disputeiq-io/<repo> --base main --head feat/DIQ-<id>-<slug> --title "<type>(<scope>): <summary>" --body "..."
   ```
3. Run **`superpowers:requesting-code-review`**: Dispatch a fresh reviewer subagent against `git diff origin/main...HEAD` verifying correctness, tenancy/security isolation, test coverage, accessibility, and adherence to `disputeiq-engineering`.
4. Post the review summary onto the PR (`gh pr comment <pr-num> -R disputeiq-io/<repo> --body "..."`) and fetch any GitHub reviewer comments:
   ```powershell
   gh pr view <pr-num> -R disputeiq-io/<repo> --comments
   gh api repos/disputeiq-io/<repo>/pulls/<pr-num>/comments
   ```

---

## Gate 4 — Solve Every PR Review Comment Before Merging

Follow **`superpowers:receiving-code-review`** before resolving or merging any PR:

1. Verify every reviewer comment/finding technically (never dismiss without checking code/tests).
2. Fix all Critical, Important, and valid reviewer items on the PR branch using TDD, re-run Gate 1 (`diq-web` / Gradle `check`) + Gate 2 (`diq-e2e` Playwright), and push follow-up commits to the PR branch.
3. Reply to each PR comment / thread with the exact commit SHA and verification command result, ensure all GitHub review threads are resolved and CI checks pass, then finish cleanly via **`superpowers:finishing-a-development-branch`** (`gh pr merge --rebase --delete-branch` or `--squash --delete-branch`, followed by updating local `main`).

---

## Gate 5 — Update Repository Description & `README.md`

Before considering the feature shipped:

1. **Update `<repo>/README.md`**: Ensure documented features, UI workspace sections, endpoints, ports, scripts, and E2E test lists accurately reflect the merged change.
2. **Update `package.json` `"description"`** (for Node repos like `diq-web`, `diq-e2e`, `diq-template-web`) if capabilities changed.
3. **Sync GitHub Repository Description**: Verify `gh repo view disputeiq-io/<repo> --json description` and update via `gh repo edit disputeiq-io/<repo> --description "..."` whenever repo scope, stack, or capabilities change.

---

## Anti-Rationalization Guardrails

| Rationalization | Why It Is Invalid | Required Action |
|---|---|---|
| "It's a tiny UI/CSS tweak — push straight to `main`" | Bypasses code review, `protect-main`, and PR audit history | Create `feat/` or `fix/` branch, open PR, run review |
| "Vitest/JUnit passed, so skip Playwright E2E" | Unit mocks do not catch nginx routing, Postgres state races, or viewport clipping | Rebuild K8s container (or preview) and run `diq-e2e` Playwright |
| "`One repo per change set` means I skip `diq-e2e`" | Feature delivery spans implementation repo PR + `diq-e2e` PR cleanly in sequence | Ship feature PR cleanly, then add/run `diq-e2e` coverage |
| "Review comments are minor — fix later" | Unresolved PR comments degrade quality and remain open on the PR | Fix via TDD, push to PR branch, reply with SHA & resolve |
| "`README.md` already mentions filtering / endpoints" | Stale docs omit new options, routes, specs, and repo descriptions | Inspect and update `README.md`, `package.json`, and `gh repo edit` |
