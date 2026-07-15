# Security

- Session JWTs are verified before protected routes and destinations are normalized to `*.myshopify.com`.
- Offline tokens are encrypted at rest and are never logged or returned to clients.
- Webhook raw bodies are HMAC-verified before parsing; `X-Shopify-Webhook-Id` is unique for deduplication.
- App Proxy calls are signature-verified before campaign configuration, cart validation, or analytics ingestion.
- Zod validates request bodies; Prisma parameterization prevents SQL injection.
- Price, inventory, plan, and publishing decisions happen server-side; browser values cannot set discounts.
- Internal redirect allowlisting, request caps, scoped CSS, and escaped storefront output reduce redirect, spam, and XSS exposure.

Production must terminate TLS, set secure cookies, use a shared Redis rate limiter, redact secrets from structured logs, and rotate application/token-encryption secrets through a managed secret store.
