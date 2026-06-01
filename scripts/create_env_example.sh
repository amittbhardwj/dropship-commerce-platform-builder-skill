#!/usr/bin/env bash
set -euo pipefail

target="${1:-.env.example}"

if [[ -e "$target" ]]; then
  echo "Refusing to overwrite existing $target" >&2
  exit 1
fi

cat > "$target" <<'ENV'
# App
APP_URL="http://localhost:3000"
APP_ENV="development"
SESSION_SECRET="replace_me_with_long_random_value"

# Database
DATABASE_URL="postgresql://postgres:postgres@localhost:5432/dropship_platform?schema=public"

# Redis / Jobs
REDIS_URL="redis://localhost:6379"

# Stripe Connect
STRIPE_SECRET_KEY="replace_me"
STRIPE_CONNECT_CLIENT_ID="replace_me"
STRIPE_CONNECT_WEBHOOK_SECRET="replace_me"

# Stripe Billing
STRIPE_BILLING_WEBHOOK_SECRET="replace_me"
STRIPE_BILLING_PORTAL_RETURN_URL="http://localhost:3000/admin/billing"
STRIPE_PRICE_STARTER_MONTHLY="price_replace_me"
STRIPE_PRICE_PRO_MONTHLY="price_replace_me"
STRIPE_PRICE_USAGE_ORDER="meter_or_price_replace_me"
STRIPE_PRICE_USAGE_LABEL="meter_or_price_replace_me"

# Shipping Providers
SHIPPO_API_TOKEN="replace_me"
EASYPOST_API_KEY="replace_me"

# Supplier Providers
ALIEXPRESS_API_KEY="replace_me"
CJDROPSHIPPING_API_KEY="replace_me"
PRINTFUL_API_KEY="replace_me"
PRINTIFY_API_KEY="replace_me"
ZENDROP_API_KEY="replace_me_if_partner_access_exists"
SPOCKET_API_KEY="replace_me_if_partner_access_exists"

# Accounting Providers
QUICKBOOKS_CLIENT_ID="replace_me"
QUICKBOOKS_CLIENT_SECRET="replace_me"
XERO_CLIENT_ID="replace_me"
XERO_CLIENT_SECRET="replace_me"

# S3-Compatible Storage
S3_ENDPOINT="http://localhost:9000"
S3_REGION="us-east-1"
S3_BUCKET="dropship-platform-dev"
S3_ACCESS_KEY_ID="replace_me"
S3_SECRET_ACCESS_KEY="replace_me"
ENV

echo "Created $target with placeholder values only."
