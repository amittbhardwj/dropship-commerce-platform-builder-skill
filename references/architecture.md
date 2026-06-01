# Architecture Reference

## Modes

Single-store mode:

- one merchant organization.
- one active store by default.
- still keep `tenantId` and `storeId` in models so the app can migrate to SaaS later.
- simplify billing, RBAC, and admin navigation.

Multi-tenant SaaS mode:

- `Tenant` owns billing, users, provider credentials, and stores.
- `Store` owns storefront settings, themes, catalog visibility, domains, carts, and orders.
- users access tenants through memberships and roles.
- all merchant/admin reads and writes must be scoped by tenant membership.

## Service Boundaries

- Merchant admin: authenticated tenant/store management.
- Public storefront: public product, collection, cart, checkout, and tracking reads.
- Checkout: server-owned price calculation, Stripe session/payment intent setup, Connect account routing.
- Fulfillment: order routing, supplier submission, shipping labels, tracking sync.
- Jobs: bulk orders, bulk labels, webhook retries, provider syncs, accounting exports.
- Integrations: supplier, shipping, accounting, storage, email, payments.
- Theme builder: versioned JSON theme documents and deterministic renderers.

## API Boundaries

Use explicit route groups or service modules:

- `/admin/*`: authenticated merchant/admin UI.
- `/api/admin/*`: tenant-scoped mutations and queries.
- `/api/storefront/*`: public storefront APIs with store/domain resolution.
- `/api/webhooks/*`: provider webhooks with signature checks and idempotency.
- `/api/jobs/*` or worker entrypoints: internal only.

## Tenant Isolation

- Resolve active tenant and store server-side.
- Never trust `tenantId` or `storeId` from client input without checking membership.
- Include `tenantId` on every merchant-owned record.
- Include `storeId` on storefront/catalog/order records.
- Add compound unique constraints such as `(tenantId, slug)` or `(storeId, handle)`.
- Add tests that prove tenant A cannot read or mutate tenant B resources.
