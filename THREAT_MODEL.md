# Threat model

| Threat | Control |
| --- | --- |
| Cross-shop campaign access | Every repository/API lookup scopes by the authenticated or signed shop ID/domain |
| Forged webhook | Raw body HMAC and webhook ID deduplication before persistence/queueing |
| Forged storefront request | Shopify App Proxy signature validation; no direct token-bearing endpoint |
| Token leakage/replay | App Bridge JWT verification, encrypted offline tokens, no token logs, short-lived session tokens |
| Price manipulation | Integer server calculation, cart revalidation, Discount Function configuration |
| Billing bypass | Server-side centralized entitlement methods |
| Analytics spam | Signature/session boundaries, schema validation, dedupe keys, request caps |
| XSS/custom code injection | Escaped Liquid rendering, no arbitrary merchant JavaScript, scoped assets |
| Queue/database outage | Readiness endpoint, retrying worker, retryable responses, no silent webhook acceptance |
