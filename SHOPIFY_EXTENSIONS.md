# Shopify extensions

`../upsell-bundle/extensions/theme-extension` keeps its generated UID and contains:

- an app embed that initializes one lightweight runtime;
- product blocks for fixed bundles, quantity breaks, FBT, product upsells, mix-and-match, and build-a-box launchers;
- cart blocks for cart upsells, progress, and gift selection;
- scoped CSS and event-driven JavaScript without React, theme mutation, polling, or unbounded observers.

The runtime fetches `/apps/bundleboost/campaigns` through the App Proxy, validates a selection through `/apps/bundleboost/validate`, then calls Shopify’s supported `/cart/add.js`. It adds only non-secret line-item properties for campaign identity and idempotency.

The Discount Function is the pricing authority for configured line discounts. The Cart Transform Function is deliberately no-op until a supported merge/expand configuration is available; it must not invent unrelated cart lines or disconnect inventory from real variants.
