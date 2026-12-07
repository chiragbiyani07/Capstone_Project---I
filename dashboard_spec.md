# Part D — Tableau Public Dashboard Specification

All data is simulated. Values are based on Part B's exact CSV exports.

## W1 — Daily Trend
- **Data source:** `daily_compliance.csv`
- **Columns:** `order_date` (continuous Day).
- **Rows:** `compliance_pct`.
- **Marks:** Line with circle markers; neutral blue line; tooltip includes date, delivered_orders and compliance_pct.
- **Filters / sort:** No filter; chronological ascending date.
- **Point annotation:** On 2026-10-31 (72.86%): "Lowest daily compliance: 72.86% on 31 Oct 2026. Daily order counts are about 200; treat one-day movement as noisy."
- **Area annotation:** Shade 2026-10-26 through 2026-11-01: "Final 7 days: 76.14% compliance, below the first 7 days (80.97%)."
- **Displayed values:** First day 2026-10-05 = 76.50%; last day 2026-11-01 = 73.91%; lowest day 2026-10-31 = 72.86%.

## W2 — Cluster-Band Cells
- **Data source:** `cluster_band_cells.csv`
- **Columns:** `compliance_pct`.
- **Rows:** `cell_label`.
- **Marks:** Horizontal bar; labels show compliance_pct to 2 decimals; three lowest cells in accent colour, all others grey.
- **Filters / sort:** Dashboard `city` filter; ascending compliance_pct.
- **Annotation:** "Priority bottlenecks: Whitefield – Lunch, Andheri – Evening and Koramangala – Evening."
- **Displayed highlights:** Whitefield – Lunch 42.63%; Andheri – Evening 48.49%; Koramangala – Evening 59.54%.

## W3 — Worst N
- **Data source:** `cluster_band_cells.csv`.
- **Parameter:** `Worst N`, Integer, current value 3, allowed range 3–7, step 1.
- **Columns:** `compliance_pct`; **Rows:** `cell_label`.
- **Marks:** Bar; labels show compliance_pct to 2 decimals.
- **Filters / sort:** Bottom `[Worst N]` by compliance_pct; ascending sort. Exclude W3 from the dashboard city filter.
- **N = 3:** Whitefield – Lunch 42.63%; Andheri – Evening 48.49%; Koramangala – Evening 59.54%.
- **N = 5:** Powai - Evening 74.26%; Powai - Lunch 77.87% are the two additional cells.
- **Click action:** Dashboard Filter Action, source W2, target W3, run on Select; clearing selection restores all bars. Clicking Whitefield – Lunch in W2 leaves W3 showing Whitefield – Lunch 42.63%.

## W4 — Category
- **Data source:** `category_compliance.csv`.
- **Columns:** `compliance_pct`; **Rows:** `category`.
- **Marks:** Horizontal bar; labels to 2 decimals; Fruits & Vegetables highlighted, other categories grey.
- **Filters / sort:** No filter; ascending compliance_pct.
- **Annotation:** "Fruits & Vegetables is the lowest category at 62.40%; cause unknown from the available fields."
- **Displayed values:** Fruits & Vegetables 62.40%, Household 81.63%, Snacks & Beverages 83.56%, Personal Care 84.57%, Dairy & Bread 84.74%.

## W5 — Big Numbers
- **Data source:** `kpi_summary.csv`.
- **Worksheets:** Overall Compliance, First 7 Days, Last 7 Days (three separate views).
- **Columns / Rows:** Empty shelves.
- **Marks:** Text; measure on Text, large font (32 pt), title and percentage suffix.
- **Filters / sort:** No filters.
- **Displayed values:** Overall 79.01%; first 7 days 80.97%; last 7 days 76.14%.

## Dashboard assembly and interactivity
- **Fixed size:** 1200 × 768 pixels.
- **Title:** "Blinkit 10-Minute Delivery SLA — Regional Weekly Diagnostic | 05 Oct–01 Nov 2026".
- **Layout:** Top: three W5 KPI tiles. Middle-left: W1 Daily Trend. Middle-right: W2 Cluster-Band Cells. Bottom-left: W3 Worst N. Bottom-right: W4 Category.
- **City filter:** Show `city` dropdown and apply to W2 only. It cannot reach W1 (overall daily trend), W3 (must remain overall lowest N), W4 (category-level), or W5 (overall KPI tiles).
- **W3 exclusion:** Deliberately exclude W3 from the city filter's target sheets; otherwise city filtering can change the global lowest-N list and its count.
- **Click-to-filter:** W2-to-W3 dashboard Filter Action, Run on Select. A click on Whitefield – Lunch leaves W3 with only that cell, 42.63%.

## Five-point story
1. **"Overall compliance is 79.01%, below the 80% target."** Show W5. Annotation: "Target: at least 80% in every cluster and hour band."
2. **"The final 7 days were 76.14%, versus 80.97% in the first 7 days."** Show W1. Annotation: "Final week: 26 Oct–01 Nov; first-week comparator: 05–11 Oct."
3. **"Whitefield – Lunch is the weakest cell at 42.63%."** Show W2. Annotation: "Lowest of 24 cluster-hour cells."
4. **"Fruits & Vegetables compliance is 62.40%, the lowest category."** Show W4. Annotation: "Category association only; cause unknown."
5. **"The three weakest cells are below 60%: 42.63%, 48.49% and 59.54%."** Show W3 at N=3. Annotation: "Prioritise diagnosis and targeted capacity review; do not assume cause."
