# Data Model Reference

## Core Models

- `Tenant`: business account, billing owner, billing status, trial end, default currency, platform plan.
- `Store`: storefront identity, domain, currency, locale, status.
- `User`: login identity.
- `Membership`: user to tenant with role.
- `Role` or enum: owner, admin, manager, fulfillment, finance, support, viewer.
- `AuditLog`: actor, action, target, tenant, store, metadata, IP, user agent.
- `ProviderCredential`: encrypted credential metadata for supplier, shipping, accounting, payment, storage.

## SaaS Billing Models

- `Plan`: slug, name, Stripe product ID, Stripe price IDs, billing interval, included limits, feature entitlements, active flag.
- `Subscription`: tenant, plan, Stripe customer ID, Stripe subscription ID, status, trial start/end, current period start/end, cancel-at-period-end flag.
- `Invoice`: tenant, Stripe invoice ID, number, amount due/paid, currency, status, hosted invoice URL, PDF URL, due date.
- `UsageRecord`: tenant, event type, quantity, occurred timestamp, idempotency key, Stripe meter event ID or usage record ID.
- `BillingEvent`: tenant, provider event ID, event type, processed timestamp, status, error message.
- `EntitlementOverride`: tenant, feature key, limit value, expiry, reason.

Common entitlement keys: product count, staff seats, stores, monthly orders, supplier syncs, theme versions, storage GB, API calls, and bulk jobs.

## Catalog Models

- `Product`: tenant, store, title, handle, status, SEO, media.
- `ProductVariant`: SKU, price, compare price, options, inventory policy.
- `ProductOption`: option names and values.
- `SupplierProductMapping`: product/variant to supplier SKU, supplier type, cost, fulfillment rules.
- `Collection`: optional grouping for storefront navigation.

## Commerce Models

- `Cart`: store, anonymous/session/user reference, currency, status.
- `CartItem`: variant, quantity, price snapshot.
- `Order`: tenant, store, customer, status, totals, payment status, fulfillment status, refund/dispute flags.
- `OrderItem`: product/variant snapshot, supplier mapping snapshot, tax/shipping fields.
- `PaymentRecord`: Stripe object IDs, Connect account, status, amount, idempotency key.
- `Refund`: order, payment, amount, currency, reason, status, external refund ID.
- `Dispute`: order, payment, amount, currency, status, evidence due date, external dispute ID.
- `TaxTransaction`: cart/order, provider, status, quoted amount, committed amount, external transaction ID.
- `WebhookEvent`: provider, event ID, signature status, processed timestamp, idempotency key.

## Fulfillment and Shipping

- `Fulfillment`: order, supplier, status, external order ID, retry state.
- `Shipment`: carrier, tracking number, label URL, tracking URL, status.
- `BulkJob`: type, tenant, store, status, counts, errors, worker metadata.
- `TrackingEvent`: shipment status timeline.

## Theme and Content

- `ThemeDocument`: tenant, store, version, status, JSON document, schema version.
- `ThemeAsset`: tenant, store, storage key, content type, size, validation status.
- `Page`: handle, SEO, theme references.

## Finance and Accounting

- `Payout`: Stripe payout/payment balance references.
- `AccountingExport`: provider, period, status, file reference, external batch ID.
- `LedgerEntry`: order revenue, tax, supplier cost, shipping cost, platform fees, Stripe fees, refunds, disputes, fee reversals, adjustments.

## State Machines

Subscription status:

- `incomplete`.
- `trialing`.
- `active`.
- `past_due`.
- `paused`.
- `canceled`.

Order payment status:

- `unpaid`.
- `paid`.
- `partially_refunded`.
- `refunded`.
- `disputed`.
- `chargeback_lost`.

Webhook status:

- `received`.
- `verified`.
- `processing`.
- `processed`.
- `ignored`.
- `failed`.

## Required Constraints

- Use `tenantId` on every merchant-owned model.
- Use `storeId` on every storefront, catalog, cart, order, theme, and tracking model.
- Add compound indexes for common tenant/store queries.
- Add unique constraints for provider webhook event IDs.
- Add unique constraints for Stripe Billing subscription, invoice, and webhook IDs.
- Add unique idempotency keys for usage records, checkout sessions, fulfillment jobs, and billing events.
- Add optimistic or explicit status transitions for orders, fulfillments, jobs, and webhooks.
