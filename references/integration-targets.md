# Integration Targets Reference

## Supplier Adapters

Build adapter contracts before concrete providers.

Targets:

- AliExpress-compatible adapter.
- CJdropshipping.
- Printful.
- Printify.
- Zendrop as limited/manual/partner-gated unless live API access exists.
- Spocket as limited/manual/partner-gated unless live API access exists.
- Manual supplier.
- CSV supplier.
- Generic HTTP supplier.

Required operations:

- validate credentials.
- search/import supplier products where APIs allow.
- map supplier SKU to local variant.
- estimate cost and availability.
- submit fulfillment order.
- fetch fulfillment status.
- fetch tracking details.
- cancel when provider supports cancellation.

## Shipping Adapters

Targets:

- Shippo.
- EasyPost.
- manual tracking fallback.

Required operations:

- validate credentials.
- quote rates.
- buy label.
- void label where supported.
- normalize tracking.

## Accounting Adapters

Targets:

- QuickBooks Online.
- Xero.
- CSV export fallback.

Required operations:

- validate credentials.
- map accounts and tax codes.
- export order summary.
- export fees, refunds, supplier costs, shipping costs.
- store external IDs and sync status.

## SaaS Billing Integration

Use Stripe Billing for platform subscriptions paid by merchants. Keep it separate from Stripe Connect.

Required operations:

- create or find Stripe customer for tenant.
- create subscription checkout session.
- create billing portal session.
- sync subscription state from webhooks.
- sync invoice state from webhooks.
- record metered usage with idempotency keys.
- gate platform actions by subscription status and entitlements.

Required webhook events:

- `checkout.session.completed`.
- `customer.subscription.created`.
- `customer.subscription.updated`.
- `customer.subscription.deleted`.
- `invoice.payment_succeeded`.
- `invoice.payment_failed`.

## Tax Provider Adapter

Tax can be a production boundary, but the interface should exist early.

Targets:

- Stripe Tax.
- TaxJar or Avalara when the product needs them.
- manual/no-tax fallback for early MVP jurisdictions only.

Required operations:

- calculate tax for cart.
- commit tax transaction for paid order.
- reverse or adjust tax transaction for refund.
- expose provider reference IDs for reconciliation.

## Credential Handling

- Store provider credential metadata by tenant.
- Encrypt secrets at rest using the app's secret manager or KMS.
- Never log raw credentials.
- Never expose provider credentials to the browser.
- Keep `.env.example` placeholders only.
- Add TODO comments only for live credentials, sandbox accounts, or provider-specific API access.
