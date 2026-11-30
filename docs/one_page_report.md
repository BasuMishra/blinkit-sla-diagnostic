# Three segments are below the 80% delivery promise; Whitefield lunch is worst at 42.63%

**Audience and timeline:** Mumbai and Bengaluru regional operations review; weekly action, with the target due by the end of next quarter.

**Data source and period:** Simulated `blinkit_sla.db` exports; 6,000 orders from 5 October–1 November 2026. Compliance counts delivered orders only and treats delivery time ≤10 minutes as on time.

## Decision required
The regional operations director must decide whether to shift rider/staff capacity or constrain promotions in the specific cluster-hour segments below.

## What we found
- Overall compliance is **79.01%**, versus the **80% target**; the first 7 days were 80.97% and the last 7 days 76.14%.
- **Whitefield - Lunch: 42.63%**, 37.37 points below the 80% target; 251 delivered orders.
- **Andheri - Evening: 48.49%**, 31.51 points below target; 332 delivered orders.
- **Koramangala - Evening: 59.54%**, 20.46 points below target.
- **Fruits & Vegetables: 62.40%**, versus Dairy & Bread at 84.74%; category mix association does not establish cause.

## Evidence
- `kpi_summary.csv` — overall and first/last seven-day compliance.
- `cluster_band_cells.csv` — 24 cluster-hour cells and ranks.
- `category_compliance.csv` — five category rates.
- `focus_delivery_minutes.csv` and `blinkit_sla_analysis.xlsx` — focus-cell distributions and reconciliation.
- `daily_compliance.csv` — 28 daily observations.

## Recommendation
- **Review** lunch rider and picker coverage in **Whitefield - Lunch** first; validate demand and capacity before reallocating.
- **Pilot** additional evening capacity in **Andheri - Evening**, then compare the next weekly delivered-order compliance with the 80% target.
- **Assess** evening capacity in **Koramangala - Evening** as the third priority.
- **Review** Fruits & Vegetables order handling and demand mix; do not assume category is the cause.

## Next steps
- Dark-store managers: validate shift-level capacity and demand for the three cells by **2026-12-07**.
- Rider-fleet lead: propose a targeted pilot by **2026-12-10**.
- Category lead: review Fruits & Vegetables workflow by **2026-12-10**.
- Regional operations director: approve or reject the pilot at the next weekly review, **2026-12-14**.

## Limitations
The data is simulated and covers four weeks only. Daily figures are noisy (about 200 delivered orders per day), so do not infer a sustained change from one day. No rider counts, staffing, traffic, distance, weather, promotion exposure or store-level capacity drivers are present; **cause unknown**. Segment differences may reflect demand mix or random variation. The 80% target is assessed by cluster and hour band, not as a guarantee for every day.
