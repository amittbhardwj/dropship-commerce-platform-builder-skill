# Security Checklist

## Secrets

- Commit `.env.example` only.
- Never commit `.env`, provider tokens, Stripe keys, database passwords, or webhook secrets.
- Use placeholders such as `replace_me`.

## Authorization

- Enforce server-side authorization for every merchant/admin request.
- Check tenant membership before tenant resource access.
- Check store ownership before store resource access.
- Do not rely on client-supplied tenant or store IDs alone.

## Tenant Isolation

- Scope queries by `tenantId` and `storeId`.
- Test cross-tenant read and write denial.
- Keep background jobs tenant-scoped.
- Keep provider credentials tenant-scoped.

## Webhooks

- Verify provider signatures for supplier, shipping, accounting, tax, Stripe Connect, and Stripe Billing webhooks.
- Store webhook event IDs.
- Process each provider event idempotently.
- Separate Stripe Connect webhook handling from Stripe Billing webhook handling.
- Treat invoice and subscription webhooks as billing-authoritative, then sync local subscription state.
- Return safe responses without leaking internals.

## Billing Gates

- Check tenant subscription status server-side before checkout creation, fulfillment submission, provider sync, bulk jobs, and paid-feature admin actions.
- Do not trust browser-provided plan, subscription, or entitlement values.
- Allow read-only/admin recovery access for past-due tenants only if product policy requires it.
- Audit plan changes, billing portal sessions, subscription updates, invoice syncs, and entitlement overrides.

## Validation

- Validate inputs on server boundaries.
- Validate CSV headers, row limits, file size, and data types.
- Validate file uploads by content type, extension, size, and scanner if available.
- Sanitize storefront content before rendering.

## Abuse Controls

- Add rate limiting to auth, checkout, storefront cart mutations, webhooks where practical, and import endpoints.
- Add audit logs for admin mutations, credential changes, fulfillment actions, exports, and theme publishes.
- Avoid logging PII, secrets, card data, or provider credentials.

## Provider Credentials

- Encrypt at rest.
- Never send to browser clients.
- Redact in logs and admin UIs.
- Rotate and revoke safely.
