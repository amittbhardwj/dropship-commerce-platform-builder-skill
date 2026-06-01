# Data Model Reference

## Core Models

- `Tenant`: business account, billing owner, platform plan.
- `Store`: storefront identity, domain, currency, locale, status.
- `User`: login identity.
- `Membership`: user to tenant with role.
- `Role` or enum: owner, admin, manager, fulfillment, finance, support, viewer.
- `AuditLog`: actor, action, target, tenant, store, metadata, IP, user agent.
- `ProviderCredential`: encrypted credential metadata for supplier, shipping, accounting, payment, storage.

## Catalog Models

- `Product`: tenant, store, title, handle, status, SEO, media.
- `ProductVariant`: SKU, price, compare price, options, inventory policy.
- `ProductOption`: option names and values.
- `SupplierProductMapping`: product/variant to supplier SKU, supplier type, cost, fulfillment rules.
- `Collection`: optional grouping for storefront navigation.

## Commerce Models

- `Cart`: store, anonymous/session/user reference, currency, status.
- `CartItem`: variant, quantity, price snapshot.
- `Order`: tenant, store, customer, status, totals, payment status, fulfillment status.
- `OrderItem`: product/variant snapshot, supplier mapping snapshot, tax/shipping fields.
- `PaymentRecord`: Stripe object IDs, Connect account, status, amount, idempotency key.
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
- `LedgerEntry`: order revenue, supplier cost, shipping cost, fees, adjustments.

## Required Constraints

- Use `tenantId` on every merchant-owned model.
- Use `storeId` on every storefront, catalog, cart, order, theme, and tracking model.
- Add compound indexes for common tenant/store queries.
- Add unique constraints for provider webhook event IDs.
- Add optimistic or explicit status transitions for orders, fulfillments, jobs, and webhooks.
