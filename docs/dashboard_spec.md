# Dashboard Specification

**Sources:** Part B CSV exports only. Percentages are percentage points; no data is re-generated.

## Worksheets

### W1 — Daily Trend
- **Source:** `daily_compliance.csv`
- **Columns:** `order_date` (continuous date).
- **Rows:** `compliance_pct`.
- **Marks:** Line; colour neutral dark blue; circle markers; labels off except annotated low.
- **Filter/sort:** All 28 dates; ascending `order_date`.
- **Annotations:** Point annotation on 2026-10-31: “Lowest daily compliance: 72.86% (2026-10-31).” Area annotation spanning 2026-10-26–2026-11-01: “Final 7 days: 76.14% compliance, versus 80.97% in the first 7 days.”
- **Displayed values:** First day 76.50%; last day 73.91%; lowest day 2026-10-31 at 72.86%.

### W2 — Cluster-Band Cells
- **Source:** `cluster_band_cells.csv`
- **Columns:** `cell_label`; **Rows:** `compliance_pct` (horizontal bars).
- **Marks:** Bar; bottleneck cells (rank_overall 1–3) highlighted in orange; all others grey; mark labels on, 2 decimals.
- **Filter/sort:** Sort ascending by `compliance_pct`; city quick filter shown, applied to W2 only.
- **Annotation:** Label the three worst bars “Priority bottleneck — review staffing and demand mix.”
- **Displayed highlighted values:** Whitefield - Lunch 42.63%; Andheri - Evening 48.49%; Koramangala - Evening 59.54%.

### W3 — Worst N
- **Source:** `cluster_band_cells.csv` (same source as W2).
- **Columns:** `cell_label`; **Rows:** `compliance_pct`.
- **Marks:** Horizontal bar; labels on; top three bottleneck colours may be orange, remaining grey.
- **Filter/sort:** Parameter `N` is Integer, current value 3, allowable range 3–7. Use a Top-and-Bottom filter on `cell_label`, Bottom `N` by `compliance_pct` (lowest values); sort ascending. Exclude W3 from dashboard city-filter scope.
- **Annotation:** “Lowest N cells across both cities; city filter intentionally does not alter this ranking.”
- **Displayed at N=3:** Whitefield - Lunch (42.63%), Andheri - Evening (48.49%), Koramangala - Evening (59.54%).
- **Displayed at N=5:** Whitefield - Lunch (42.63%), Andheri - Evening (48.49%), Koramangala - Evening (59.54%), Powai - Evening (74.26%), Powai - Lunch (77.87%).
- **After clicking Whitefield - Lunch in W2:** W3 shows Whitefield - Lunch only (42.63%), using dashboard **Use as Filter** action from W2 to W3. Keep the city quick filter scoped to W2 only; the click action is a separate W2→W3 filter action.

### W4 — Category
- **Source:** `category_compliance.csv`
- **Columns:** `category`; **Rows:** `compliance_pct`.
- **Marks:** Bar; Fruits & Vegetables highlighted orange; other four grey; labels on.
- **Filter/sort:** Ascending by `compliance_pct`; no dashboard city filter.
- **Annotation:** “Fruits & Vegetables is the lowest category; category mix is not a proven cause.”
- **Displayed values:** Fruits & Vegetables 62.40%, Household 81.63%, Snacks & Beverages 83.56%, Personal Care 84.57%, Dairy & Bread 84.74%.

### W5 — Big Numbers
- **Source:** `kpi_summary.csv`
- **Columns/Rows:** No dimensions; use three separate text-mark sheets with one measure each.
- **Marks:** Text; enlarged (36–48 pt), bold; percent suffix.
- **Filter/sort:** None.
- **Annotation:** “Delivered orders only; on time means 10 minutes or less.”
- **Displayed values:** Overall 79.01%; first 7 days 80.97%; last 7 days 76.14%.

## Dashboard assembly and interactivity

- **Size:** Fixed 1200 × 768.
- **Title text box:** “10-Minute Delivery SLA — Mumbai & Bengaluru | 5 Oct–1 Nov 2026”.
- **Layout order:** W5 big numbers across the top; W1 daily trend below; W2 cluster-band cells left; W3 worst N right; W4 category along the bottom.
- **City filter:** Show city filter on dashboard and apply to W2 only. W1, W3, W4 and W5 are excluded: W1/W4/W5 have different source files and should remain overall context; W3 must retain the global lowest N across both cities rather than return fewer or different bars after a city restriction.
- **Click-to-filter:** On W2, enable dashboard “Use as Filter” (or a Filter action with W2 as source and W3 as target). Clicking Whitefield - Lunch filters W3 to that single cell; clear selection to restore the lowest-N list.

## Five-point story

1. **“Overall compliance is 79.01% — below the 80% target.”** View: W5. Annotation: “Target: 80% for every cluster and hour band.”
2. **“The final week fell to 76.14% from 80.97% in week one.”** View: W1. Annotation: “Seven-day comparison; daily values are noisy.”
3. **“Whitefield - Lunch is the worst cell at 42.63%.”** View: W2. Annotation: “Rank 1 overall; inspect lunch capacity.”
4. **“Andheri - Evening is second-worst at 48.49%.”** View: W2. Annotation: “Rank 1 in Mumbai; inspect evening coverage.”
5. **“Fruits & Vegetables is lowest by category at 62.40%.”** View: W4. Annotation: “Category association only; cause unknown.”
