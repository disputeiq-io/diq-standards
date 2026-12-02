---
name: engineering-standards
description: Use when writing application code, reviewing diffs, designing module boundaries, handling sensitive data, or authoring commits and pull requests in any software repository.
---

# Engineering Standards

## Overview
Produce clean, secure, verifiable software through small atomic changes, strict boundary separation, deterministic tests, and honest verification.

## Clean Architecture & Boundaries
- **Separate domain from infrastructure:** Keep domain models and pure rules free of web, ORM, serialization, and cloud SDK imports (`api -> application -> domain <- infrastructure`).
- **One responsibility per module:** Extract shared helpers instead of duplicating validation, parsing, or mapping logic across handlers.
- **Explicit error contracts:** Map domain and validation failures to structured API errors (e.g., RFC 9457 `ProblemDetail`) without leaking stack traces or cross-tenant IDs.
- **Keep quality gates intact:** Never silence linters, lower coverage thresholds, disable security checks, or hardcode test bypasses in production code.

## Security & Data Hygiene
- **Derive identity from verified auth context:** Read user, role, and tenant IDs exclusively from verified tokens/sessions—never trust caller-supplied headers or body fields.
- **Zero real sensitive data:** Never commit secrets, real cardholder/payment numbers (`PAN`), personal emails, phones, or production data. Redact PII before storage, logging, indexing, or AI prompts, and test with synthetic fixtures (`4111-1111-1111-1111`, `@example.com`).
- **Bound untrusted inputs:** Validate payload size, file types, encoding, and pagination limits before heavy parsing.

## Testing & Verification Discipline
- **Deterministic test pyramid:** Pair unit tests (edge cases, invalid transitions) with boundary/integration tests (authz, isolation, idempotency) and E2E flows where UX/wiring matters. Inject clocks and fake external dependencies; avoid arbitrary sleeps and live external calls.
- **Evidence before assertions:** Report builds, linters, or tests as passing **only after running them following your final edit** and observing all cases pass. State exact scope and counts; never extrapolate or hide skipped checks.

## Atomic Commits & Pull Requests
- **Conventional Commits:** `<type>(<scope>): <imperative summary <= 72 chars>` (e.g., `feat(auth): enforce role check on settlements`). Require a scope, explain *why* in the body, include issue refs and AI assistance trailers where applicable.
- **One logical change per commit:** Keep behavior code, its tests, and impacted docs together; split unrelated refactors or dependency bumps into separate commits.
- **Clean PR hygiene:** Remove scratch files before committing, document *what*, *why*, and exact verification runs in the PR description, and keep `README.md` plus repo/package metadata aligned with capabilities.

## Rationalization Table

| Excuse | Reality |
|---|---|
| "Tests passed earlier before my cleanup edit" | Edits invalidate earlier runs. Re-run verification after your final edit. |
| "I'll add `@SuppressWarnings` / `eslint-disable` this once" | Silencing gates hides real defects. Fix the root design or type issue. |
| "Real sample emails in tests won't hurt" | Fixture leaks violate compliance and trip scanners. Always use `.example` and test ranges. |
| "Bundle unrelated cleanup into the bugfix commit" | Mixed commits complicate review and rollback. Split refactors cleanly. |
