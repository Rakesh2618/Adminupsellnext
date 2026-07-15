# Analytics

Events include impressions, clicks, selections, add-to-cart attempts/results, bundle completion, checkout/order/refund milestones, and campaign conversions. They contain a shop public context, campaign public ID/version, placement, anonymous session ID, product/variant IDs, currency, minor-unit value, timestamp, device, and experiment context when used.

`AnalyticsEvent.dedupeKey` is unique per shop, so re-renders and retrying clients do not inflate results. Bundle revenue is revenue from marked bundle lines; direct upsell revenue is revenue from accepted add-ons; assisted revenue is a later attributed order within the selected window. The default is same-session; merchants may select 1, 7, 14, or 30 days.

No payment information, customer address, phone, or unnecessary identity data is collected.
