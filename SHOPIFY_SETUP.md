# Shopify setup

1. Create a public app in Shopify Dev Dashboard and keep its real client ID in `../upsell-bundle/shopify.app.toml`.
2. Set the one HTTPS tunnel/deployment URL as `application_url`, App Proxy URL, `APP_URL`, and `NEXT_PUBLIC_APP_URL`.
3. Run `shopify app dev` from `../upsell-bundle`; the CLI updates the development configuration. Deploy configuration changes with `shopify app deploy`.
4. Install on a development store, approve the four documented scopes, and open the app from Shopify Admin.
5. Enable **BundleBoost runtime** under Theme Settings → App embeds, then add the appropriate product/cart app blocks from the Apps section.
6. Configure a Shopify automatic app discount using function handle `bundleboost-discount-engine`. The app stores only versioned configuration in the function metafield.

The application configuration uses Shopify API version `2026-07`. The CLI enforces its own schema: it currently requires `[auth].redirect_urls`, even though some newer Dev Dashboard documentation calls these redirect URIs.
