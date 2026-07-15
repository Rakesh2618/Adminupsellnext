# Testing

Run `npm run typecheck`, `npm run lint`, `npm run test:unit`, and `npm run build` on every change. Unit tests cover money rounding/caps, eligibility/scheduling/priority, plan limits, token encryption/signatures, and an accessible FAQ disclosure.

`npm run test:integration` is deliberately skipped unless `TEST_DATABASE_URL` exists. It must target a disposable PostgreSQL database and add real shop-isolation, webhook-deduplication, publish-transaction, and event-deduplication cases.

`npm run test:e2e` is deliberately skipped unless `E2E_BASE_URL` points to a dedicated Shopify development-store environment. It should cover installation, onboarding, campaign creation/publishing, theme activation, cart add, Discount Function output, pause, uninstall, and reinstall.

Run Function schema/type generation and builds in `../upsell-bundle` before each extension deployment.
