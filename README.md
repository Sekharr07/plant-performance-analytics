# Plant Performance & On-Time Delivery Optimization

![dashboard](dashboard.png)

**Business case study** identifying the root cause of delivery delays across a 5-plant manufacturing network, using SQL for analysis and a Power BI-ready dataset for visualization.

## Problem
A 5-plant manufacturer had on-time delivery ranging from 56.5%–65.6% across plants, well below the ~85% industry benchmark, with no clear link established between shop-floor downtime and missed delivery dates. Estimated ₹5.2 crore in order value was tied up in delayed shipments over a 6-month window.

## Approach
1. **Data modeling** — consolidated production orders, machine-level downtime logs, and plant master data (895 orders, 258 downtime events, 16 machines across 5 plants) into a relational structure.
2. **SQL analysis** (`analysis_queries.sql`) — on-time delivery rate by plant, downtime attribution by root cause, defect rate, and revenue-at-risk, using joins, CTEs, and conditional aggregation.
3. **KPI workbook** (`Plant_Performance_Dataset.xlsx`) — a `KPI_Summary` sheet driven entirely by live Excel formulas (`SUMIFS`, `COUNTIFS`, `AVERAGEIF`) referencing the raw data sheets, so it recalculates automatically as new data is added — built to plug directly into Power BI.
4. **Dashboard** — on-time delivery by plant and downtime-by-root-cause visuals (`dashboard_preview.png`); rebuild as an interactive Power BI report using the workbook as the data source.

## Key finding
**Mechanical failure accounts for 48.4% of all downtime** across the network — nearly 2.4x the next largest cause — and is concentrated at the two lowest-performing plants (Gurugram, Jamshedpur). This reframed the problem from "demand variability" to a specific, fixable maintenance gap.

## Recommendation
A targeted IoT-enabled predictive maintenance pilot at the 2 worst-performing plants, projected to recover ~₹110–140 lakh in at-risk order value annually — see [`Business_Case_Writeup.docx`](Business_Case_Writeup.docx) for the full write-up.

## Files
| File | Description |
|---|---|
| `plants.csv`, `machines.csv`, `downtime_log.csv`, `production_orders.csv` | Raw dataset |
| `analysis_queries.sql` | SQL queries used for the analysis |
| `Plant_Performance_Dataset.xlsx` | Power BI-ready dataset with formula-driven KPI summary |
| `Business_Case_Writeup.docx` | 2-page business case (situation → recommendation → impact) |
| `dashboard_preview.png` | Summary visual of key KPIs |

## Tools
SQL (SQLite), Python (pandas, for data generation), Excel (openpyxl, formula-driven KPI model), Power BI (dashboard build from provided dataset)

## Note on data
Dataset is synthetically generated (not real company data) to model a realistic manufacturing supply-chain scenario, with controlled relationships between downtime and delivery performance so the analysis reflects genuine root-cause patterns.
