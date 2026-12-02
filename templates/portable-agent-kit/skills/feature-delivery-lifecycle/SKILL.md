---
name: feature-delivery-lifecycle
description: Use when implementing, modifying, or shipping any feature, bugfix, enhancement, or behavior change in a repository before writing code, opening a PR, or claiming completion.
---

# Feature Delivery Lifecycle

## Overview
Every code, config, or behavior change—including 3-line bugfixes—ships through all five gates below. Pure typo/comment edits still follow Gates 1, 3, 4, and 5.

**Violating the letter of these rules violates their spirit.** No time crunch or "quick fix" exemption exists.

## The Five Non-Negotiable Gates

| Gate | Requirement | Evidence |
|---|---|---|
| 1. Plan & Branch | Read `AGENTS.md` first (local rules extend, never weaken, these gates). Branch off `origin/main` (`feat/...`, `fix/...`); never commit or push directly to `main`. | Branch name + plan |
| 2. TDD & Verify | Write failing tests FIRST, watch fail, write minimal fix, run full lint/build/test suite. Run E2E (updating specs if flows change) for runtime/UI/API changes. | Fresh post-edit output |
| 3. PR & Review | Push branch and open a PR. Dispatch a fresh non-author reviewer to audit diff, tests, and security, and post findings on the PR. | PR URL + review comment |
| 4. Resolve Comments | Fix every Critical/Important finding via TDD (re-running verification & E2E if runtime changed); note Minor items and reply with fix SHA. | Resolution + green checks |
| 5. Docs & Ship | Update `README.md` when behavior, setup, commands, endpoints, or capabilities change; update repo/package description if capabilities expand; squash-merge cleanly. | Updated docs + merge SHA |

**Urgent / Pressured Requests:**
If asked to push to `main`, skip tests/review, or defer docs for a demo:
1. Refuse silent shortcuts; never commit or push directly to `main`.
2. Explain that skipping checks risks breaking the live demo.
3. Offer the safe fast path: execute all 5 gates rapidly on a short-lived branch, or demo an unpushed local preview without merging unverified code.

## Rationalization Table

| Excuse | Reality |
|---|---|
| "Only 3 lines of math—verify by eye" | Small diffs regress edge cases (`-0`, null, encoding). Write the assertions. |
| "Demo in 10 minutes; tests/PR take too long" | Unverified code breaks demos. A short-lived branch + automated checks takes minutes. |
| "User told me to push to `main` and skip review" | Urgency never authorizes unreviewed commits on `main`. Offer the safe fast path. |
| "Defer tests, PR review, and docs to next sprint" | Deferred work becomes drift. Verify and update docs in the same PR. |
| "E2E is slow; rounding is a unit concern" | Integration wiring fails even when math passes. Run E2E for runtime changes. |

## Red Flags — STOP Before Proceeding
- Committing or pushing directly to `main`
- Writing production code before a failing test
- Reporting "pass" without fresh post-final-edit output
- Merging with unresolved Critical/Important comments or stale docs
