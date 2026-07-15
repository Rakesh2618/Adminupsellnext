# Authentication

Embedded requests use the current App Bridge script and `@shopify/app-bridge-react` 4. App Bridge provides a session ID token, which the backend verifies for audience and destination shop before accepting a request. `/api/auth/token-exchange` exchanges that token for an offline token and stores it AES-256-GCM encrypted.

Shopify managed installation and token exchange are the primary embedded flow. `/api/auth` and `/api/auth/callback` are retained as a safe authorization-code fallback for entry points that require it: request HMAC, nonce cookie, callback HMAC, state comparison, approved redirect URI, and encrypted token storage are all enforced.

Authentication failures return a structured response and an actionable embedded UI message. Redirect targets are limited to internal paths; the app does not issue an iframe OAuth redirect loop.
