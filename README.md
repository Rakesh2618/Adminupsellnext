# BundleBoost

BundleBoost is the Next.js embedded Shopify Admin application in this workspace. It creates original bundles, quantity offers, product/cart upsells, and privacy-aware performance reporting. `../upsell-bundle` contains the Shopify CLI configuration, Theme App Extension, and Shopify Functions that integrate the app with a store.

```text
Shopify Admin iframe → Next.js /app → authenticated route handlers → PostgreSQL + Redis
Storefront app blocks → Shopify App Proxy → signed public configuration → Cart API + Discount Function
```

## Prerequisites

- Node.js 24, npm, Shopify CLI 4, and Corepack/pnpm for the extension workspace
- A Shopify Partner account and development store
- PostgreSQL 16 and Redis 7

## Local setup

1. Copy `.env.example` to your own untracked `.env`; never replace an existing real `.env`.
2. Supply an HTTPS public `APP_URL`, Shopify client credentials, PostgreSQL URL, Redis URL, and high-entropy secrets.
3. Run `npm install`, `npm run prisma:generate`, and migrate the database with `npm run prisma:migrate`.
4. Start the web app with `npm run dev`.
5. In `../upsell-bundle`, run `shopify app dev`. It owns the public tunnel; set that same tunnel URL as `APP_URL` and in `shopify.app.toml`.

Do not run separate public tunnels for the Next.js app and Shopify CLI. The Theme App Extension calls the Next.js app through `/apps/bundleboost`, the configured App Proxy, rather than a token-bearing direct API URL.

## Commands

| Command | Purpose |
| --- | --- |
| `npm run typecheck` | Strict TypeScript validation |
| `npm run lint` | Next.js ESLint validation |
| `npm run test:unit` | Money, eligibility, security, entitlement, and component tests |
| `npm run test:integration` | Uses an isolated `TEST_DATABASE_URL` when supplied |
| `npm run test:e2e` | Uses a dedicated `E2E_BASE_URL`/development store when supplied |
| `npm run build` | Production Next.js build |
| `npm run worker` | Redis-backed webhook and sync worker |

Read [SHOPIFY_SETUP.md](SHOPIFY_SETUP.md), [AUTHENTICATION.md](AUTHENTICATION.md), [DEPLOYMENT.md](DEPLOYMENT.md), and [TESTING.md](TESTING.md) before a store installation or deployment.
