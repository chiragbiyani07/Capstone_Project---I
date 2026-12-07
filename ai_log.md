# AI-Assisted Workflow Log

## 1. Exact prompt used for drafting

**Task:** Draft a one-page decision report from the verified figures below. Do writing only; do not calculate or recompute any number.

**Context:** This is a simulated four-week Blinkit delivery SLA diagnostic for a regional operations director. The official KPI counts delivered orders with `delivery_minutes <= 10`; cancelled orders are excluded. The target is at least 80% in every cluster and hour band.

**Verified numbers supplied:** 6,000 total orders; 5,616 delivered; 384 cancelled; overall compliance 79.01%; first 7 days 80.97%; last 7 days 76.14%; Whitefield–Lunch 42.63%; Andheri–Evening 48.49%; Koramangala–Evening 59.54%; Fruits & Vegetables 62.40%; next-lowest category Snacks & Beverages 83.56%; 3 cells below 60%; 8 cells below 80%; lowest daily value 72.86% on 2026-10-31; approximately 200 delivered orders per day.

**Constraints:** Use only supplied figures. Do not invent causes. Write "cause unknown" where causality is unavailable. Compare each cell with the 80% target and category with the next-lowest category. Mention daily noise. Keep the report under 350 words and use the required labelled sections. Recommendations must start with action verbs and name a specific cell, cluster or category.

**Format:** Markdown with Headline, Audience and timeline, Data source and period, Decision required, What we found, Evidence, Recommendation, Next steps and Limitations.

## 2. First-draft problems and prompt changes

1. **Unsupported causal explanation:** A draft that attributes weak Whitefield–Lunch performance to traffic would go beyond the fields available. **Prompt change:** Added "Do not invent causes; write 'cause unknown' wherever the dataset cannot establish causality" and listed the explanatory fields that are absent.
2. **Vague comparison:** A phrase such as "performance is dramatically worse" does not identify a benchmark. **Prompt change:** Required neutral wording and an explicit comparator (the 80% target, first 7 days, or next-lowest category) for every comparison.
3. **Wrong summary statistic:** A mean alone can be misleading for a skewed delivery-time distribution. **Prompt change:** Required median and empirical compliance proportions from the verified spreadsheet statistics when describing the focus-cell distributions.

## 3. Validation note

- **Title:** Blinkit Delivery SLA Diagnostic — AI-assisted report drafting and validation
- **Sources:** `cluster_band_cells.csv`, `daily_compliance.csv`, `category_compliance.csv`, `kpi_summary.csv`, `focus_delivery_minutes.csv`, and `blinkit_sla.db`.
- **AI usage:** Used a free AI chat assistant to draft and refine report wording from an already-verified table; no AI recomputation was requested.
- **Manual checks actually performed:** Re-ran SQL aggregate queries against SQLite; checked CSV headers and row counts; compared overall, weekly, cluster-hour and category values with the assignment checkpoints; reviewed spreadsheet formula and reconciliation logic.
- **Changes made:** Removed unsupported causal language, replaced vague comparisons with explicit benchmarks, and retained the distinction between mean and median in the workbook.
- **Analysis limits:** Simulated data only; four-week period; no traffic, weather, distance, rider availability or store workload fields; daily results are noisy at roughly 200 delivered orders per day.

**Before submission:** Edit this log if your own drafting/review process differs from the steps described here.
