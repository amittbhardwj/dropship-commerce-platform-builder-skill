---
name: dropship-commerce-platform-builder
description: Build or extend a custom Shopify-like dropshipping commerce platform without Shopify. Use for scaffolding single-store or multi-tenant SaaS commerce platforms with storefront, catalog, supplier adapters, shipping, Stripe Connect, accounting, theme builder, tenant isolation, RBAC, audit logs, webhooks, jobs, tests, and safe .env.example-only configuration.
---

# Dropship Commerce Platform Builder

Use this skill to help developers scaffold a custom Shopify-like dropshipping commerce platform. This is not a Shopify app setup skill.

## First Moves

1. Audit the current repo before creating files:
   - detect framework, package manager, backend shape, database layer, auth, test runner, existing env files, Docker files, and deployment conventions.
   - classify the project as `greenfield`, `existing compatible`, or `existing incompatible`.
   - detect target mode: `single-store` or `multi-tenant SaaS`; default to multi-tenant when unclear.
2. State the chosen mode, stack, and assumptions briefly.
3. Do not overwrite existing files without checking. Prefer additive files, narrow patches, and existing local patterns.
4. Create `.env.example` only. Never create `.env` or real secrets.
5. Generate a phased MVP plan before scaffolding broad surfaces.

## Reference Loading

Load only the references needed for the current task:

- `references/mvp-scope.md`: MVP phases, acceptance criteria, production boundaries.
- `references/architecture.md`: tenant-aware architecture and API boundaries.
- `references/data-model.md`: database model checklist and tenant isolation fields.
- `references/integration-targets.md`: supplier, shipping, accounting, and credential handling targets.
- `references/agentic-theme-builder.md`: no-code theme builder design.
- `references/security-checklist.md`: required security gates.

Use assets as starter templates:

- `assets/adapter-interface-template.ts`
- `assets/integration-plan-template.md`
- `assets/platform-spec-template.md`

Use scripts when useful:

- `scripts/create_env_example.sh`
- `scripts/sanity_check_repo.sh`
- `scripts/create_mvp_docs.py`

## Stack Selection

Default stack:

- Next.js App Router, TypeScript, React, Tailwind CSS, shadcn/ui.
- PostgreSQL, Prisma.
- Redis and BullMQ.
- Stripe Connect.
- Shippo or EasyPost.
- QuickBooks Online and Xero scaffolds.
- S3-compatible storage.
- Docker Compose for local development.

Python-heavy alternate:

- Next.js frontend.
- FastAPI backend.
- PostgreSQL.
- SQLModel or SQLAlchemy.
- Alembic.
- Redis and Celery or RQ.

Choose the alternate only when the repo is already Python-heavy or the user asks for it.

## Required Build Workflow

1. Repo audit:
   - list existing architecture and likely insertion points.
   - identify files that need confirmation before overwrite.
   - identify missing prerequisites.
2. MVP plan:
   - split into phases: foundation, merchant onboarding, commerce core, fulfillment, finance, theme builder, hardening.
   - include acceptance criteria per phase.
   - mark production boundaries explicitly.
3. Architecture:
   - model tenant-aware ownership through `tenantId` and usually `storeId`.
   - create server-side authorization checks for every tenant resource.
   - keep storefront public reads separate from merchant/admin writes.
4. Data model:
   - create tenants, stores, users, memberships, roles, audit logs, products, variants, supplier mappings, carts, orders, fulfillments, shipments, provider accounts, webhooks, files, theme versions, payouts, and accounting exports.
   - add indexes for tenant-scoped queries and webhook idempotency.
5. API boundaries:
   - define merchant/admin APIs, public storefront APIs, webhook endpoints, background job handlers, provider adapter ports, and internal services.
6. Scaffold features:
   - merchant onboarding.
   - store setup wizard.
   - product catalog and product variants.
   - supplier mappings.
   - storefront.
   - cart and checkout.
   - Stripe Connect account model.
   - order dashboard.
   - manual fulfillment.
   - automated supplier fulfillment adapters.
   - bulk order jobs.
   - bulk shipping label jobs.
   - branded tracking page.
   - finance dashboard.
   - accounting provider adapters.
7. Tests:
   - add unit tests for adapters and validation.
   - add integration tests for tenant isolation, RBAC, webhooks, checkout boundaries, jobs, and CSV imports.
   - add smoke tests for onboarding, catalog, storefront, cart, checkout handoff, and order fulfillment.
8. Verification:
   - run the smallest meaningful lint/type/test/build gates available.
   - report commands and blockers.

## Supplier Adapter Targets

Implement adapter contracts first, then provider-specific adapters:

- AliExpress-compatible adapter.
- CJdropshipping.
- Printful.
- Printify.
- Zendrop and Spocket as limited/manual/partner adapters unless live API access is confirmed.
- Manual supplier.
- CSV supplier.
- Generic HTTP supplier.

Use TODOs only where external credentials, sandbox accounts, or provider API access are required.

## Shipping Targets

- Shippo.
- EasyPost.
- Manual tracking fallback.

## Accounting Targets

- QuickBooks Online.
- Xero.
- CSV export fallback.

## Theme Builder Requirements

Create an agentic no-code theme builder concept that:

- stores schema-validated JSON theme documents.
- previews before publish.
- versions every change.
- sanitizes merchant content.
- never executes arbitrary merchant JavaScript.
- rejects unsafe HTML injection.
- generates deterministic storefront sections.

## Security Requirements

Require these before calling work complete:

- no committed secrets.
- `.env.example` only.
- server-side authorization.
- tenant isolation by `tenantId` and `storeId`.
- RBAC.
- webhook signature verification.
- webhook idempotency.
- audit logs.
- rate limiting.
- input validation.
- file upload validation.
- CSV import validation.
- storefront content sanitization.
- safe handling of provider credentials.

## Acceptance Criteria

A successful run produces:

- repo audit and chosen stack/mode.
- phased MVP plan with MVP vs production boundaries.
- tenant-aware architecture and database model changes or docs.
- scaffolded merchant, storefront, fulfillment, finance, integration, and theme-builder surfaces appropriate to the repo.
- adapter interfaces and at least manual/CSV fallbacks when provider credentials are unavailable.
- tests for tenant isolation, RBAC, idempotent webhooks, validation, and core commerce flows.
- safe `.env.example` placeholders only.
- verification results with commands run.
