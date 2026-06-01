# dropship-commerce-platform-builder-skill

Open-source Codex skill for scaffolding a custom Shopify-like dropshipping commerce platform without using Shopify.

This repository provides the `$dropship-commerce-platform-builder` skill. It guides Codex through auditing a repo, choosing a single-store or multi-tenant SaaS shape, planning a phased MVP, and scaffolding commerce, SaaS merchant billing, fulfillment, supplier, shipping, accounting, storefront, and security foundations.

## What This Skill Does

- Builds a custom dropshipping platform or SaaS, not a Shopify app.
- Supports single-store and multi-tenant SaaS modes.
- Defaults to Next.js App Router, TypeScript, React, Tailwind CSS, shadcn/ui, PostgreSQL, Prisma, Redis, BullMQ, Stripe Connect, Stripe Billing, Shippo or EasyPost, QuickBooks or Xero scaffolds, S3-compatible storage, and Docker Compose.
- Allows a Python-heavy alternate stack with Next.js frontend, FastAPI backend, PostgreSQL, SQLModel or SQLAlchemy, Alembic, Redis, and Celery or RQ.
- Produces tenant-aware architecture, database models, API boundaries, onboarding, storefront, cart, checkout, merchant SaaS billing, fulfillment, shipping, finance, accounting, RBAC, audit logs, webhook idempotency, and tests.
- Includes an agentic no-code theme builder concept based on schema-validated JSON theme documents.

## What This Skill Does Not Do

- It does not create a Shopify app, Shopify theme, or Shopify Admin integration.
- It does not include real provider credentials or API keys.
- It does not claim production readiness for provider APIs without live credentials, sandbox testing, and legal/compliance review.
- It does not execute merchant JavaScript or allow unsafe storefront HTML injection.

## Install Repo-Level

From the target project repository:

```bash
mkdir -p .agents/skills
cp -R /path/to/dropship-commerce-platform-builder-skill .agents/skills/dropship-commerce-platform-builder
```

Then invoke the skill in Codex from that repo.

## Install User-Level

```bash
mkdir -p "$HOME/.agents/skills"
cp -R /path/to/dropship-commerce-platform-builder-skill "$HOME/.agents/skills/dropship-commerce-platform-builder"
```

This makes the skill available across projects that load user-level skills.

## Recommended Codex Prompt

```text
Use $dropship-commerce-platform-builder to audit this repo and scaffold a custom dropshipping commerce platform MVP. Use multi-tenant SaaS mode unless the repo clearly targets one store. Create .env.example only and do not overwrite existing files without checking.
```

## Default Stack

- Next.js App Router
- TypeScript
- React
- Tailwind CSS
- shadcn/ui
- PostgreSQL
- Prisma
- Redis + BullMQ
- Stripe Connect
- Stripe Billing
- Shippo or EasyPost
- QuickBooks Online and Xero adapter scaffolds
- S3-compatible storage
- Docker Compose for local development

Python-heavy alternate:

- Next.js frontend
- FastAPI backend
- PostgreSQL
- SQLModel or SQLAlchemy
- Alembic
- Redis + Celery or RQ

## Supplier Strategy

Start with stable adapter contracts before provider-specific automation. Treat AliExpress-compatible, CJdropshipping, Printful, and Printify as explicit adapter targets. Treat Zendrop and Spocket as limited, manual, or partner-gated adapters unless live API access is confirmed. Always include manual supplier, CSV supplier, and generic HTTP supplier fallbacks.

## MVP Boundaries

MVP includes merchant onboarding, plan selection, trial/subscription scaffolding, store setup, catalog, variants, supplier mappings, storefront, cart, Stripe Connect checkout shape, order dashboard, manual fulfillment, provider adapter interfaces, bulk order jobs, bulk label jobs, branded tracking, finance dashboard, CSV exports, RBAC, audit logs, webhook idempotency, and tests.

Production hardening requires live provider sandbox tests, tax strategy, returns workflow, fraud checks, observability, data retention policy, tenant-scale load testing, reconciliation, dispute handling, billing dunning policy, revenue recognition review, support tooling, and compliance review.

## Security Posture

The skill requires no committed secrets, `.env.example` only, server-side authorization, tenant isolation by `tenantId` and `storeId`, RBAC, audit logs, webhook signature verification, webhook idempotency, rate limiting, input validation, upload validation, CSV validation, storefront content sanitization, and safe provider credential handling.

## Contributing

Contributions should keep the skill focused and implementation-ready. Prefer small changes, clear acceptance criteria, deterministic scripts, and references that reduce repeated work. Do not add real API keys, vendor secrets, or vague marketing copy.

## License

MIT License. See [LICENSE](LICENSE).
