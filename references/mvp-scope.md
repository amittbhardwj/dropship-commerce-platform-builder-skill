# MVP Scope Reference

## Phase 1: Foundation

Deliver:

- mode decision: single-store or multi-tenant SaaS.
- database schema and migrations.
- auth, tenant membership, RBAC, audit logs.
- plan, subscription, and billing status models.
- `.env.example`, Docker Compose, Redis, PostgreSQL.
- base layout and admin shell.

Acceptance:

- app boots locally.
- migrations run.
- tenant-scoped test passes.
- no real secrets are present.

## Phase 2: Merchant Onboarding

Deliver:

- merchant signup/onboarding.
- plan selection.
- trial activation.
- billing status screen.
- Stripe Billing checkout or customer portal session scaffold.
- store setup wizard.
- provider credential placeholders.
- S3-compatible storage scaffold.

Acceptance:

- merchant can create tenant/store.
- tenant receives `trialing`, `active`, or explicitly manual billing status.
- billing portal/session creation is tenant-scoped.
- setup status is persisted.
- credentials are placeholders until real provider access exists.

## Phase 3: Commerce Core

Deliver:

- product catalog.
- variants.
- supplier mappings.
- storefront product pages.
- cart.
- checkout handoff.
- Stripe Connect account model.
- subscription-status gate before creating storefront checkout sessions where the product policy requires a paid tenant.

Acceptance:

- merchant can create products and variants.
- public storefront reads only published products.
- cart totals are calculated server-side.
- inactive or past-due tenants cannot create new storefront checkouts unless explicitly allowed by policy.

## Phase 4: Fulfillment

Deliver:

- order dashboard.
- manual fulfillment.
- supplier adapter interface.
- manual, CSV, generic HTTP adapters.
- provider stubs for AliExpress-compatible, CJdropshipping, Printful, Printify, Zendrop, and Spocket.
- bulk order jobs.

Acceptance:

- order can move through manual fulfillment.
- adapter tests cover success, retryable failure, and permanent failure.
- TODOs are limited to provider credentials or API access.

## Phase 5: Shipping and Tracking

Deliver:

- Shippo and EasyPost scaffolds.
- manual tracking fallback.
- bulk label jobs.
- branded tracking page.

Acceptance:

- tracking page works from a public token or order lookup policy.
- label generation is isolated behind shipping adapter contracts.

## Phase 6: Finance and Accounting

Deliver:

- finance dashboard.
- SaaS billing dashboard for plan, subscription state, trial dates, invoices, and payment failures.
- payout and fees model.
- refund and dispute state placeholders.
- QuickBooks Online scaffold.
- Xero scaffold.
- CSV export fallback.

Acceptance:

- admin can view order revenue, shipping cost, estimated supplier cost, fees, and payout status.
- merchant can view plan, subscription state, current period, and invoices.
- accounting exports are tenant-scoped.

## Phase 7: Theme Builder

Deliver:

- schema-validated JSON theme documents.
- draft, preview, publish, and version history.
- deterministic storefront sections.
- content sanitization.

Acceptance:

- unsafe HTML is rejected or sanitized.
- merchant JavaScript is not executed.
- published theme is immutable by version.

## MVP vs Production

MVP may use limited provider stubs, manual fulfillment, CSV import/export, sandbox payment setup, and single-region deployment.

MVP may use Stripe Billing sandbox or manual/internal plan assignment, but the data model and webhooks should remain Stripe Billing-ready.

Production requires tax handling, returns, disputes, fraud review, observability, provider sandbox certification, rate-limit tuning, backups, data retention, compliance review, custom domains, email deliverability, support tooling, billing dunning policy, revenue recognition review, and load tests.
