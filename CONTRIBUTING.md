# Contributing

Keep changes tenant-safe, strict-TypeScript-safe, and compatible with the current Shopify API version. Do not add scopes without updating `SCOPE_TO_FEATURE.md`, do not mutate merchant themes, and do not add real credentials to the repository.

Before opening a change, run typecheck, lint, relevant unit tests, and a production build. Add coverage for money/eligibility/security logic. For extension changes, refresh schema/type generation and build the affected function. Use the supplied app configuration and design primitives instead of copying another app’s interface or assets.
