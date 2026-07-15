# Database

The Prisma schema uses UUID internal IDs, opaque public IDs, timestamps, and shop-bound records. Every merchant query must include `shopId`; repository helpers intentionally accept `(shopId, campaignId)` instead of a bare campaign ID.

Important indexes cover shop/status/schedule, product and variant Shopify IDs, campaign metric dates, analytics timestamps, and webhook deduplication. `CampaignVersion.snapshot` and `OrderAttribution.configurationSnapshot` preserve the published historical configuration. Campaign publishing runs in a Prisma transaction.

Run migrations only against the intended environment:

```bash
npm run prisma:generate
npm run prisma:migrate
```

Use a separate, disposable `TEST_DATABASE_URL` for integration tests. Never point tests at a merchant database.
