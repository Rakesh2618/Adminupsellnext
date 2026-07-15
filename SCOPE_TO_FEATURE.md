# Scope-to-feature mapping

| Scope | Feature/API operation | Why it is required | Unavailable behavior |
| --- | --- | --- | --- |
| `read_products` | Catalog sync, product picker, campaign validation; Admin GraphQL `products`/`collections` | Bundles require product/variant identity and status | Product selection and publishing are disabled with an actionable sync message |
| `read_inventory` | Variant availability checks before publishing and cart validation | Prevents promoting unavailable components | Offers with unavailable variants are not published or rendered |
| `read_orders` | Order attribution, `orders/create`, and `refunds/create` reconciliation | Metrics must use real completed/refunded orders | Order-based analytics is disabled; no fake metrics are shown |
| `write_discounts` | `discountAutomaticAppCreate` with `bundleboost-discount-engine` | Shopify Functions need a Shopify discount owner | Campaigns remain drafts until an approved discount can be created |

No theme-write scope is requested; storefront integration uses Theme App Extensions. No write-product or write-order scope is requested because this app does not mutate catalog or order data.
