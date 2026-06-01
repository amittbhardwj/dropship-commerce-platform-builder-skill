# Integration Plan

## Provider

- Name:
- Category: supplier | shipping | accounting | payment | billing | tax | storage
- MVP status: manual | stub | sandbox | production
- Owner:

## Credentials

- Required credentials:
- Storage location:
- Rotation plan:
- Browser exposure: never
- Logging redaction:

## Supported Operations

- [ ] validate credentials
- [ ] import/search resources
- [ ] submit transaction
- [ ] fetch status
- [ ] cancel/void where supported
- [ ] webhook handling
- [ ] idempotency
- [ ] retry behavior
- [ ] billing or entitlement gates where relevant

## Data Mapping

- Local model:
- Provider object:
- Required external IDs:
- Tenant/store scope:
- Entitlement or billing impact:

## Webhooks

- Events:
- Signature verification:
- Idempotency key:
- Replay handling:

## Tests

- Unit:
- Integration:
- Sandbox:
- Failure cases:

## TODOs

- TODO: add live credentials or sandbox account details outside source control.
