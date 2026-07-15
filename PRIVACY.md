# Privacy

BundleBoost stores the minimum merchant, campaign, product cache, anonymous analytics, support, and webhook-processing data needed to provide the service. It does not store card data, payment credentials, unnecessary customer addresses, phone numbers, raw tokens in logs, or full secret headers.

The app subscribes to `customers/data_request`, `customers/redact`, and `shop/redact`. Privacy deliveries are verified, recorded, and queued. Customer data requests are answered from the minimal data inventory; redaction requests delete any applicable personal data; shop redaction removes remaining shop data after the prescribed Shopify retention period.

This technical policy must be replaced with the operator’s published URL, legal entity, contact address, and final retention durations before App Store submission.
