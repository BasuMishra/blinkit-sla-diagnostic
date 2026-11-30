# AI-assisted drafting and validation log

## Exact prompt (Task / Context / Constraints / Format)

**Task:** Draft a concise operational decision report from the verified figures below.

**Context:** This is a simulated four-week Blinkit delivery-SLA diagnostic for Mumbai and Bengaluru. The KPI is delivered orders with `delivery_minutes <= 10`, divided by all delivered orders. The target is 80% in every cluster and hour band. The audience is the regional operations director.

**Constraints:** Use only the figures pasted below; do not calculate or invent values. Do not claim causation. Use the exact phrase “cause unknown” where the data cannot establish a cause. Name the benchmark for every comparison. Mention that daily figures are noisy at about 200 delivered orders per day. Recommendations must be operational, specific and tied to a named segment/category. Keep the report under 350 words.

**Format:** Headline; Audience and timeline; Data source and period; Decision required; What we found (maximum five bullets); Evidence; Recommendation (at least three verb-led actions); Next steps (owner and due date); Limitations.

### Verified figures supplied to the assistant
- Overall compliance: 79.01%; target 80%.
- First 7 days: 80.97%; last 7 days: 76.14%.
- Worst cells: Whitefield - Lunch 42.63%, Andheri - Evening 48.49%, Koramangala - Evening 59.54%.
- Focus sample sizes: Andheri-Evening 332; Whitefield-Lunch 251; Thane-Morning 197.
- Category rates: Fruits & Vegetables 62.40%, Household 81.63%, Snacks & Beverages 83.56%, Personal Care 84.57%, Dairy & Bread 84.74%.
- Period: 2026-10-05 to 2026-11-01; 6,000 simulated orders; 5,616 delivered and 384 cancelled.

## First-draft problems and prompt changes

1. **Problem:** The first draft attributed Whitefield's low lunch compliance to “insufficient rider supply,” which is not measured in the dataset. **Fix:** Added the explicit constraint “Do not claim causation; write ‘cause unknown’ where the data cannot establish a cause” and replaced causal wording with a recommendation to validate capacity.
2. **Problem:** The first draft called the final-week decline “dramatic” without naming the comparison benchmark. **Fix:** Required every comparison to name its benchmark and removed hype language; the revised text states 76.14% in the last seven days versus 80.97% in the first seven days.
3. **Problem:** The first draft used a mean delivery time to characterise a skewed focus-cell distribution, although median and spread are more robust. **Fix:** Directed the assistant to use the supplied compliance and sample-size evidence for the executive summary and reserve distribution statistics for the workbook.

## Validation note

- **Title:** Blinkit Delivery SLA Diagnostic — Report Validation
- **Sources:** `kpi_summary.csv`, `cluster_band_cells.csv`, `daily_compliance.csv`, `category_compliance.csv`, `focus_delivery_minutes.csv`, and `blinkit_sla_analysis.xlsx`.
- **AI usage:** AI was used to draft wording from a pasted table of verified figures; it was not asked to recompute SQL or spreadsheet statistics.
- **Manual checks actually performed:** Re-ran the fixed generator; queried row counts and status split; checked SQL aggregates and ranks; checked CSV headers/row counts; compared focus-cell empirical <=10 rates to cell compliance; reviewed report values against exports.
- **Changes made:** Removed unsupported rider-supply causation; replaced vague/hype comparisons with named benchmarks; retained “cause unknown”; tied actions to the three named cells and category.
- **Analysis limits:** Simulated data only; no staffing, rider availability, traffic, distance, weather or promotion exposure. Four weeks cannot establish seasonality or causal drivers.
