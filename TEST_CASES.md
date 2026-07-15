# Test case matrix

| ID | Module | Scenario | Expected result | Priority | Type | Automation |
| --- | --- | --- | --- | --- | --- | --- |
| BB-MNY-01 | Money | 0%, 100%, and fixed discount above subtotal | Integer result, never negative | P0 | Unit | Automated |
| BB-MNY-02 | Quantity | 0, 1, and very large quantities | Invalid zero rejected; safe bounds | P0 | Unit | Automated |
| BB-CMP-01 | Campaign | Draft, scheduled-now, expired, paused | Only eligible active/preview campaign renders | P0 | Unit | Automated |
| BB-CMP-02 | Inventory | Deleted, archived, missing, out-of-stock variants | Offer blocked with actionable reason | P0 | Unit/Integration | Partial |
| BB-ISO-01 | Tenancy | Store A requests Store B campaign | Request rejected/no data returned | P0 | Integration | Requires TEST_DATABASE_URL |
| BB-WHK-01 | Webhook | Invalid HMAC, duplicate, delayed delivery | Reject invalid; process duplicate once | P0 | Integration | Requires TEST_DATABASE_URL/Redis |
| BB-STO-01 | Storefront | Invalid proxy signature | No campaign/event data exposed | P0 | Unit/Integration | Partial |
| BB-CART-01 | Cart | Double add click/two browser tabs | One validated bundle instance per click | P0 | E2E | Requires development store |
| BB-RES-01 | Resilience | Redis, database, Shopify throttle/timeout | Readiness fails safely; retryable result | P1 | Integration | Requires services |
| BB-PRV-01 | Privacy | data request, customer redact, shop redact | Verified, queued, erased per policy | P0 | Integration | Requires services |
| BB-BIL-01 | Billing | Upgrade, downgrade, cancel, error | Shopify approval and server entitlements agree | P1 | E2E | Requires billing setup |
