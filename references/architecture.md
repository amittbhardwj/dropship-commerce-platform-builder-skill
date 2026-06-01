# Architecture Reference

## Modes

Single-store mode:

- one merchant organization.
- one active store by default.
- still keep `tenantId` and `storeId` in models so the app can migrate to SaaS later.
- simplify billing, RBAC, and admin navigation, but keep billing status fields available.

Multi-tenant SaaS mode:

- `Tenant` owns billing, users, provider credentials, and stores.
- `Store` owns storefront settings, themes, catalog visibility, domains, carts, and orders.
- users access tenants through memberships and roles.
- all merchant/admin reads and writes must be scoped by tenant membership.

## Service Boundaries

- Merchant admin: authenticated tenant/store management.
- Public storefront: public product, collection, cart, checkout, and tracking reads.
- SaaS billing engine: Stripe Billing for merchant plans, trials, subscriptions, invoices, customer portal sessions, metered usage, and subscription status gates.
- Checkout: server-owned storefront price calculation, Stripe session/payment intent setup, Connect account routing, application fees, refunds, and disputes.
- Fulfillment: order routing, supplier submission, shipping labels, tracking sync.
- Jobs: bulk orders, bulk labels, webhook retries, provider syncs, accounting exports.
- Integrations: supplier, shipping, tax, accounting, storage, email, payments, and billing.
- Theme builder: versioned JSON theme documents and deterministic renderers.

## API Boundaries

Use explicit route groups or service modules:

- `/admin/*`: authenticated merchant/admin UI.
- `/api/admin/*`: tenant-scoped mutations and queries.
- `/api/billing/*`: tenant-scoped plan selection, checkout portal/session creation, and billing status reads.
- `/api/storefront/*`: public storefront APIs with store/domain resolution.
- `/api/webhooks/*`: provider webhooks with signature checks and idempotency.
- `/api/jobs/*` or worker entrypoints: internal only.

## Billing vs Payments

Keep these separate:

- Stripe Billing charges the merchant tenant for the platform subscription.
- Stripe Connect processes storefront customer payments for merchant orders.

Do not use the merchant's Connect account as proof that the SaaS bill is paid. Gate admin writes, checkout creation, fulfillment submission, provider syncs, and bulk jobs by tenant subscription state where the chosen product policy requires payment.

Billing states should include at least `trialing`, `active`, `past_due`, `paused`, `canceled`, and `incomplete`. Decide which actions remain available in each state.

## Tenant Isolation

- Resolve active tenant and store server-side.
- Never trust `tenantId` or `storeId` from client input without checking membership.
- Include `tenantId` on every merchant-owned record.
- Include `storeId` on storefront/catalog/order records.
- Add compound unique constraints such as `(tenantId, slug)` or `(storeId, handle)`.
- Add tests that prove tenant A cannot read or mutate tenant B resources.
- Add tests that prove an inactive tenant cannot create checkout sessions, submit fulfillment, or run billing-gated jobs.
