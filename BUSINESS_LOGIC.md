# Business logic

`src/lib/money.ts` represents money as non-negative integer minor units. It applies deterministic half-up percentage rounding, caps fixed discounts at the eligible subtotal, never returns a negative total, and rejects invalid percentages.

`src/lib/campaigns/eligibility.ts` is pure and unit tested. It blocks drafts outside preview, paused/archived/expired campaigns, invalid schedules, unavailable variants, exclusions, and unmet condition groups. It resolves simultaneous offers by priority. Server validation is authoritative; browser calculations are display-only.

For a published campaign, immutable configuration is captured in `CampaignVersion`. Order attribution uses that snapshot, so editing a later campaign cannot rewrite historical reports.
