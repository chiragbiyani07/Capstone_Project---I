# Part A — Requirements & KPI Definition

## 1. Stakeholder grid

| Stakeholder | Interest | Influence | Quadrant | Action |
|---|---|---|---|---|
| Regional operations director | Cares a lot | Can change, approve or block | Manage Closely | Agree KPI, review weekly findings and approve resource decisions |
| Dark-store cluster managers | Cares a lot | Can change, approve or block | Manage Closely | Validate local context and implement cluster/hour actions |
| Rider-fleet lead | Cares a lot | Can change, approve or block | Manage Closely | Assess rider allocation and capacity by cluster and hour |
| Data/analytics team | Cares a lot | Can change, approve or block | Manage Closely | Maintain KPI definitions, SQL, exports and dashboard logic |
| Category team | Cares a lot | Can change, approve or block | Manage Closely | Review category patterns and promotion implications |
| Finance team | Cares less | Can change, approve or block | Keep Satisfied | Review cost implications of additional riders or staffing |
| Customer support team | Cares a lot | Cannot change the work | Keep Informed | Share complaint themes and communicate findings |
| Customers | Cares a lot | Cannot change the work | Keep Informed | Benefit from reliable delivery promises; no direct project approval role |

**Official-number owners:** The regional operations director owns the operational compliance target and decision. The data/analytics team owns the calculated reporting number in this exercise. Operations/store teams should validate delivery-time data meaning and completeness. The KPI must match the fixed `orders` table definition and `<= 10` rule.

## 2. Questions and playback

| Poor original question | Better open-ended question | Why the original was poor |
|---|---|---|
| Do you want a bar chart or a line chart? | How do you compare clusters and hours today, and what patterns would help you decide where to intervene? | It prescribes a visual before understanding the decision. |
| Should it be real-time? | How quickly do you need to see a change for it to affect a staffing or promotion decision? | It assumes refresh frequency instead of exploring decision timing. |
| Do you need every late order listed? | What level of detail helps you identify and act on recurring delivery bottlenecks? | It jumps to a transaction list rather than the useful diagnostic level. |

**Playback:** You initially asked for a real-time dashboard listing every late order across all stores. What you need for the weekly regional review is a reliable way to identify the specific cluster and hour band missing the 10-minute promise, so you can decide whether to adjust riders or staff or hold back promotions. I will build a weekly diagnostic using delivered-order compliance by cluster, hour band and category, supported by daily trend context and drill-down evidence. Exactly 10 minutes counts as on time and cancelled orders are excluded.

## 3. Ask → Need → Build

| Ask | Need | Build |
|---|---|---|
| Real-time dashboard of every late order | Identify underperforming areas in time for the weekly review | Weekly dashboard with cluster-hour compliance and trend |
| Every late order across all stores | See which cluster and hour combination needs attention | Ranked 24-cell cluster × hour-band view |
| Add riders everywhere / understand what is wrong | Target resources where performance is weak | Bottleneck ranking plus focus-order distribution and category view |

**Need statement:** The regional operations director needs to identify underperforming dark-store clusters and hour bands weekly so that rider and staff capacity and promotion decisions can be targeted.

## 4. KPI definition

| Field | Definition |
|---|---|
| Name | Sub-10-Minute Compliance |
| Definition | Percentage of delivered orders completed within 10 minutes, including exactly 10 minutes |
| Question answered | What share of delivered orders met the 10-minute promise? |
| Formula | `SUM(within_sla) * 100.0 / COUNT(delivery_minutes)`, where `within_sla = 1` when `delivery_minutes <= 10`; delivered orders only. Cancelled orders are excluded because delivery time is NULL. |
| Counted on | Delivered orders |
| Date used | `order_date` |
| Cut by | City, cluster, hour band and product category |
| Target | At least 80% in every cluster and every hour band |
| Deadline | End of the next quarter |
| Starting point | **79.01%** |
| Owner | Regional operations director |
| Source | `orders` table in `blinkit_sla.db` |

**Boundary note:** The official rule is `delivery_minutes <= 10`, so the overall starting point is **79.01%**. If the rule were strictly `< 10`, the result would be **57.75%**. The 21.26 percentage-point difference demonstrates why the treatment of orders taking exactly 10 minutes must be explicit and consistent; the inclusive rule is fixed for this project.

## 5. Decision log

| Date | Decision | Roles agreeing | Why it matters |
|---|---|---|---|
| 2026-12-07 | Define on-time as `delivery_minutes <= 10`; exclude cancelled orders from the denominator | Regional operations director, data analyst | Prevents ambiguity at the 10-minute boundary and makes the KPI reproducible |
| 2026-12-07 | Use weekly cluster × hour-band diagnostics rather than a real-time list of all late orders | Regional operations director, cluster managers, rider-fleet lead | Aligns analysis with the actual weekly decision cadence |

## 6. Out of scope

- **Real-time streaming and alerts:** the director stated that a weekly review is sufficient and daily action is not possible.
- **A complete live list of every late order:** transaction-level monitoring does not answer the immediate resource-allocation question; the focus-order extract is used for statistical diagnosis.
- **Causal attribution to traffic, weather or rider availability:** those explanatory fields are not present in the simulated dataset, so causes cannot be established.
