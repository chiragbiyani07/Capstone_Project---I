# One-Page Decision Report

## Headline
Sub-10-minute compliance is **79.01%**, below the 80% target, with Whitefield–Lunch at 42.63% the weakest of 24 cluster-hour cells.

## Audience and timeline
Regional operations director and city/cluster operations leads; weekly review, with the KPI target due by the end of the next quarter.

## Data source and period
Simulated `orders` table in `blinkit_sla.db`; 6,000 orders from 05 Oct to 01 Nov 2026, including 5,616 delivered orders. Compliance counts delivered orders with `delivery_minutes <= 10`; cancelled orders are excluded.

## Decision required
The regional operations director must decide where to prioritise rider/staff capacity review and whether to hold back new-customer promotions in specific weak areas.

## What we found
- Overall compliance is **79.01%**, against the 80% target (0.99 percentage points below).
- First 7 days were **80.97%** versus **76.14%** in the last 7 days, a decline of 4.83 percentage points.
- Whitefield–Lunch is **42.63%**, against the 80% target; Andheri–Evening is **48.49%**, against 80%; Koramangala–Evening is **59.54%**, against 80%.
- Fruits & Vegetables is **62.40%**, compared with Snacks & Beverages at **83.56%**; cause unknown.
- Three cells are below 60% and eight below 80%; daily figures are noisy (about 200 delivered orders per day), so do not overreact to one day.

## Evidence
- `kpi_summary.csv` — overall and first/last 7-day figures.
- `cluster_band_cells.csv` — all 24 cluster-hour cells and rankings.
- `category_compliance.csv` — category comparison.
- `daily_compliance.csv` — daily trend and daily delivered-order counts.
- `focus_delivery_minutes.csv` and `blinkit_analysis_google_sheets_import.xlsx` — focus-cell distributions and statistical checks.

## Recommendation
- **Start** a focused capacity and process review for Whitefield during Lunch; its 42.63% compliance is 37.37 points below the 80% target.
- **Review** rider and store staffing for Andheri during Evening; compliance is 48.49%, 31.51 points below target.
- **Review** Koramangala during Evening; compliance is 59.54%, 20.46 points below target.
- **Investigate** the Fruits & Vegetables order journey; its 62.40% is 21.16 points below the next-lowest category (83.56%); cause unknown.

## Next steps
- Regional operations director: approve focus areas by 14 Dec 2026.
- Rider-fleet lead and cluster managers: complete Whitefield Lunch and Andheri Evening capacity reviews by 21 Dec 2026.
- Category lead: review Fruits & Vegetables handling and report evidence by 21 Dec 2026.

## Limitations
The dataset is simulated and covers four weeks only. It has no traffic, weather, rider availability, distance, store workload or promotion fields; cause unknown. Daily figures have about 200 delivered orders and are noisy. The 80% benchmark is a target, not an observed peer benchmark.
