# Architecture

`bundle-app` is the only merchant-facing application server. It uses Next.js App Router with server-rendered pages, App Bridge 4, Route Handlers, strict TypeScript, PostgreSQL through Prisma, and a BullMQ worker backed by Redis.

```text
Admin → App Bridge session token → /api/auth/token-exchange → encrypted offline token
Admin → authenticated APIs → Prisma repositories that always require shopId
Storefront → App Proxy signature → /api/storefront/* → public campaign DTO
Webhook → raw HMAC verification → WebhookEvent + queue → worker → cache/sync/privacy action
```

The Theme App Extension has no Admin token and no database credentials. It receives minimal public campaign data only after Shopify signs an App Proxy request. The Discount Function consumes a versioned app-owned metafield; it never calls the network or trusts browser prices. The Cart Transform is generated but intentionally no-op until a merchant has a supported bundle representation.
