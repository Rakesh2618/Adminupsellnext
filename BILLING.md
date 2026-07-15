# Billing

Plan checks live in `src/lib/plans.ts` (`canPublishCampaign`, `canUseBuildABox`, and related methods). APIs, not UI conditionals, enforce these entitlements.

Shopify billing product IDs and approval URLs depend on the app operator’s Partner Dashboard configuration, which is not present in this workspace. Therefore the Plans page displays the entitlement matrix but does not initiate a charge or claim that billing is enabled. Before release, implement the approved Shopify billing mutation with production plan IDs, use its confirmation URL through App Bridge, persist subscription status, and test upgrade, downgrade, cancellation, and failed approval paths in a development store.
