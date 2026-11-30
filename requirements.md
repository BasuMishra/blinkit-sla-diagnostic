# Blinkit Delivery SLA Diagnostic — Requirements

## Stakeholder grid

| Stakeholder | Interest | Influence | Quadrant | Action |
|---|---|---|---|---|
| Regional operations director | Cares a lot | Can change/approve/block | Manage Closely | Agree KPI, review weekly, approve resource decisions. |
| Dark-store managers | Cares a lot | Can change/approve/block local execution | Manage Closely | Validate cluster/hour findings and implement staffing changes. |
| Rider-fleet lead | Cares a lot | Can change/approve/block rider allocation | Manage Closely | Assess rider capacity by cluster and hour. |
| Finance team | Cares less | Can change/approve/block budgets | Keep Satisfied | Provide cost guardrails and approve incremental spend. |
| Data/BI team | Cares a lot | Can change/approve/block metric implementation | Manage Closely | Own SQL logic, data quality and reproducible extracts. |
| Category team | Cares a lot | Cannot change the work | Keep Informed | Review category mix and promotion implications. |
| Customer support lead | Cares less | Cannot change the work | Monitor | Share complaint themes as contextual evidence only. |

**Official-number owners:** Data/BI owns the official order-time and compliance calculation; operations owns the operationally accepted delivery-time definition. The KPI must reconcile to the delivered-order timestamps/derived minutes in `orders`.

## Questions and playback

1. **Open-ended:** “What decisions do you make today when a cluster misses the delivery promise, and what evidence would change that decision?”  
   *Why the original was poor:* It prescribes a chart before understanding the decision.
2. **Open-ended:** “How quickly do you need to see a performance change to take an operational action, and what review cadence can you act on?”  
   *Why the original was poor:* It assumes real-time is useful despite the stated weekly decision cadence.
3. **Open-ended:** “When a late-order pattern appears, what level of detail helps you identify and fix the operational constraint?”  
   *Why the original was poor:* It assumes a row-level late-order list is the answer rather than a diagnostic segment.

**Playback:** You initially asked for a real-time list of every late order across all stores. The decision you need to make is where and when to add riders or staff, or pause promotions, because a city average hides the cluster/hour combinations that need attention. I will build a weekly diagnostic using delivered orders only, segmented by city, cluster, hour band and category, with a fixed 10-minute definition and an 80% target. It will highlight actionable bottlenecks rather than promise real-time intervention.

## Ask → Need → Build

| What was asked | What is needed | What will be built |
|---|---|---|
| Real-time dashboard | Identify weak clusters and hours in time for weekly action | Weekly cluster × hour-band compliance view |
| Every late order listed | Prioritise recurring operational bottlenecks | Ranked lowest-performing cells plus category context |
| One city-wide number | Compare performance with the 80% threshold at useful levels | City, cluster, hour-band and category cuts |

**Need statement:** The regional operations director needs to identify and prioritise underperforming cluster-hour segments weekly so that rider/staff capacity and promotions can be targeted before the next review.

## KPI definition

| Field | Definition |
|---|---|
| Name | Sub-10-Minute Compliance |
| Definition | Percentage of delivered orders completed in 10 minutes or less. |
| Question answered | What share of delivered orders met the 10-minute promise? |
| Formula | `SUM(within_sla) * 100.0 / COUNT(delivery_minutes)` where `within_sla = 1` when `delivery_minutes <= 10`; delivered orders only. Cancelled orders are excluded because delivery time is NULL. |
| Counted on | Delivered orders (`delivery_minutes` non-NULL). |
| Date used | `order_date`. |
| Cut by | City, cluster, hour band, product category; weekly trend. |
| Target | At least 80% in every cluster and every hour band. |
| Deadline | End of next quarter. |
| Starting point | **79.01%** overall compliance for the four-week simulated period. |
| Owner | Regional operations director. |
| Source | `orders` table in `blinkit_sla.db`. |

**Boundary note:** The inclusive rule is intentional: an order taking exactly 10 minutes meets the promise. With `delivery_minutes <= 10`, overall compliance is **79.01%**; with strict `< 10`, it is **57.75%**. The 21.26-point difference demonstrates why the boundary must be explicit and consistently applied.

## Decision log

| Date | Decision | Roles agreeing | Why it matters |
|---|---|---|---|
| 2026-11-30 | Define on-time as `delivery_minutes <= 10`; exclude cancelled orders. | Regional operations director, Data/BI lead | Prevents ambiguity at exactly 10 minutes and fixes denominator. |
| 2026-11-30 | Review weekly; use cluster × hour band as the primary action unit. | Regional operations director, dark-store managers, rider-fleet lead | Matches the decision cadence and exposes local bottlenecks. |

## Out of scope

- **Real-time refresh:** The director said weekly is sufficient and cannot act daily; real-time adds cost without supporting the decision.
- **Individual customer/order investigation:** The request is resource allocation by segment; row-level case management is not needed for this diagnostic.
- **Causal attribution:** The simulated data has no rider staffing, traffic, distance or weather fields, so causes cannot be established.
