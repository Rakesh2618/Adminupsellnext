# API

| Route | Authentication | Purpose |
| --- | --- | --- |
| `/api/auth`, `/api/auth/callback` | Shopify query HMAC + nonce | Fallback authorization-code flow |
| `/api/auth/token-exchange` | App Bridge session token | Store encrypted offline installation token |
| `/api/shopify/session`, `/api/shopify/graphql` | App Bridge session token | Safe session and Admin GraphQL access |
| `/api/campaigns`, `/api/campaigns/:id/publish` | App Bridge session token | Paginated drafts and transactional publish |
| `/api/onboarding`, `/api/settings`, `/api/support` | App Bridge session token | Merchant-owned state and support request storage |
| `/api/storefront/campaigns`, `validate`, `events` | Shopify App Proxy signature | Minimal public configuration, cart revalidation, analytics |
| `/api/analytics/events` | App Bridge session token | Authenticated event recording |
| `/api/webhooks/*` | Shopify HMAC | Queue verified lifecycle/privacy events |
| `/api/health`, `/live`, `/ready` | None | Service and dependency health |

Errors use `{ code, message, userMessage, fieldErrors?, requestId, retryable }`. Client-visible messages never include an internal stack trace or secret.
