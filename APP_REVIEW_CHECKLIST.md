# Shopify App Store reviewer checklist

## Reviewer path

1. Install BundleBoost on a development store and approve only the requested scopes.
2. Open the app from Shopify Admin; confirm the embedded Overview renders rather than a blank iframe.
3. Create a campaign draft with synced active variants, then publish it after configuring the automatic app discount.
4. In Theme Editor, enable **BundleBoost runtime** and add a product or cart app block.
5. Visit the storefront, add an eligible offer, verify real variants are added and Shopify calculates the discount.
6. Pause the campaign and confirm the offer no longer renders.
7. Uninstall and verify campaigns are disabled; send a compliance webhook test and check queued processing.

## Before submission

- [ ] Replace the development tunnel in application/App Proxy URLs with the real production HTTPS URL.
- [ ] Publish operator-owned privacy policy, terms, support email/hours, and billing products.
- [ ] Complete development-store verification of auth, app embed, blocks, cart drawer compatibility, Discount Function, billing, uninstall, reinstall, and privacy webhooks.
- [ ] Confirm no customer/payment data or secrets appear in logs/source control.
- [ ] Confirm all navigation, error, empty, loading, and core keyboard paths work.
