# Blinkit Delivery SLA Diagnostic (simulated)

All source data is simulated for this exercise. Run `python3 generate_data.py` to reproduce the deterministic SQLite database (Python 3.9+). SQL scripts are numbered in execution order. CSV exports are fixed downstream inputs. The workbook imports the two focus exports and contains formula-driven cell statistics and a conditional-formatting heat table.

## Contents
- `docs/requirements.md` — stakeholder, scope and KPI contract
- `generate_data.py`, `blinkit_sla.db`, `verify.sql`, `01_*.sql`–`04_*.sql`
- Five CSV exports
- `blinkit_sla_analysis.xlsx`
- `docs/dashboard_spec.md`, `docs/one_page_report.md`, `ai_log.md`

## KPI
On-time means `delivery_minutes <= 10`; denominator is delivered orders only. Cancelled orders are excluded.


## Interactive Tableau Dashboard

[View Blinkit SLA Diagnostic Dashboard](https://public.tableau.com/app/profile/vasu.mishra5267/viz/W1DAILYTREND/W6-ExecutiveDashboard?publish=yes&showOnboarding=true)


## Dashboard Preview

![Blinkit SLA Dashboard](blinkit_dashboard.png)
