#!/usr/bin/env python3
from pathlib import Path


DOCS = {
    "docs/platform-spec.md": """# Platform Spec

## Mode

- [ ] Single-store
- [ ] Multi-tenant SaaS

## Users and Roles

- Owner:
- Admin:
- Fulfillment:
- Finance:
- Viewer:

## MVP Features

- Merchant onboarding:
- Plan selection and trial:
- Subscription billing:
- Store setup wizard:
- Product catalog:
- Variants:
- Supplier mappings:
- Storefront:
- Cart and checkout:
- Order dashboard:
- Fulfillment:
- Shipping and tracking:
- Finance and accounting:
- Theme builder:

## Acceptance Criteria

- Tenant isolation:
- Billing status gates:
- RBAC:
- Stripe Billing webhook idempotency:
- Stripe Connect webhook idempotency:
- Audit logs:
- Tests:
""",
    "docs/integration-plan.md": """# Integration Plan

## Supplier Providers

| Provider | Status | Credential Source | MVP Behavior | Production Requirement |
| --- | --- | --- | --- | --- |
| Manual supplier | planned | none | manual fulfillment | n/a |
| CSV supplier | planned | uploaded CSV | import/export | validation and limits |
| Generic HTTP | planned | tenant credential | adapter stub | sandbox tests |
| AliExpress-compatible | planned | tenant credential | adapter stub | API access |
| CJdropshipping | planned | tenant credential | adapter stub | sandbox tests |
| Printful | planned | tenant credential | adapter stub | sandbox tests |
| Printify | planned | tenant credential | adapter stub | sandbox tests |

## SaaS Billing

| Area | Status | MVP Behavior | Production Requirement |
| --- | --- | --- | --- |
| Plans | planned | starter/pro plan config | Stripe product/price sync |
| Trials | planned | trialing subscription status | dunning and conversion policy |
| Invoices | planned | invoice metadata sync | hosted invoice and PDF access |
| Metered usage | planned | idempotent usage records | Stripe meter events or usage records |
| Billing portal | planned | tenant-scoped session | access and return URL validation |

## Shipping Providers

| Provider | Status | MVP Behavior | Production Requirement |
| --- | --- | --- | --- |
| Shippo | planned | adapter stub | sandbox label test |
| EasyPost | planned | adapter stub | sandbox label test |
| Manual tracking | planned | manual entry | n/a |

## Accounting Providers

| Provider | Status | MVP Behavior | Production Requirement |
| --- | --- | --- | --- |
| CSV export | planned | export file | reconciliation checks |
| QuickBooks Online | planned | adapter stub | OAuth and sandbox sync |
| Xero | planned | adapter stub | OAuth and sandbox sync |
""",
}


def main() -> int:
    created = []
    for relative_path, content in DOCS.items():
        path = Path(relative_path)
        if path.exists():
            print(f"exists: {path}")
            continue
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(content, encoding="utf-8")
        created.append(str(path))
        print(f"created: {path}")
    if not created:
        print("No docs created; all starter docs already exist.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
