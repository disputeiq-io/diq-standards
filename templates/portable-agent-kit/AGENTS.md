# <PROJECT_NAME> — Repository Agent Contract

> Replace every `<PLACEHOLDER>` when adopting this file in `<ORG>/<PROJECT_NAME>`.

## Project Overview
- **Repository:** `<ORG>/<PROJECT_NAME>`
- **Primary Stack:** `<LANGUAGE_AND_FRAMEWORK>`
- **Domain Responsibility:** `<ONE_SENTENCE_SERVICE_OR_APP_SCOPE>`

## Architecture Boundaries
- Keep domain logic independent from web frameworks, transport DTOs, and persistence adapters (`api -> application -> domain <- infrastructure`).
- Prefer constructor injection, small single-purpose modules, and explicit boundary validation returning structured errors (such as RFC 9457 `ProblemDetail` for HTTP APIs).
- Enforce multi-tenant or user-authorization scoping from verified auth context—never trust caller-supplied tenant or role headers/fields.

## Security & Test Data
- Never commit secrets, API keys, credentials, or real personal/financial data (`PAN`, emails, phone numbers, government IDs).
- Use clearly synthetic test fixtures only (e.g., `4111-1111-1111-1111`, `@example.com` emails, reserved test phone ranges).
- Never bypass authentication, authorization, TLS, CORS, lint, coverage, or security gates to make a build green.

## Verification Commands
- **Format / Lint / Static Checks:** `<LINT_CMD>`
- **Unit & Integration Tests + Build:** `<VERIFY_CMD>`
- **End-to-End Tests (when UI/API/runtime behavior changes):** `<E2E_CMD>`

## Git & Delivery Workflow
1. Create a branch off `origin/main` (`feat/<TICKET>-short-slug` or `fix/<TICKET>-short-slug`). Never commit or push directly to `main`.
2. Follow Conventional Commits with required scope (`<type>(<scope>): <imperative summary <= 72 chars>`).
3. Update `README.md` (and package/repository metadata when capabilities expand), open a PR, resolve every review finding with exact commit SHAs, and re-verify before merging.
