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

- Verify provider signatures.
- Store webhook event IDs.
- Process each provider event idempotently.
- Return safe responses without leaking internals.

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
