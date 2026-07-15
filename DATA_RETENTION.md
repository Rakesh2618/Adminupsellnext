# Data retention

- Active installation, campaign, catalog cache, and settings data are retained while the merchant uses the app.
- Webhook delivery records, audit logs, and anonymous analytics are retained only for the configured operational/attribution period and then deleted or aggregated.
- Support records are retained only as long as needed to resolve the request and meet legal obligations.
- On uninstall, campaigns are paused, jobs cancelled, cache invalidated, and the installation token marked unavailable. `shop/redact` completes final erasure.

Retention durations and deletion jobs must be configured to the operator’s legal requirements before production. The privacy webhooks are not optional for an App Store app.
