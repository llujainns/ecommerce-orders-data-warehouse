# E-Commerce Orders & Customer Data Warehouse
## Data Warehousing Project Report — Draft for Team Review

**Course:** Data Warehousing — 0902431  
**Institution:** Al al-Bayt University  
**Stack:** PostgreSQL, Pentaho Data Integration, SQL, Power BI

> **Submission status:** This is a draft. The independent third source, successful latest ETL run, and final Power BI verification are not yet evidenced. Do not submit it as a completed final report until those items are closed.

## 1. Executive Summary
This project designs a dimensional data warehouse for e-commerce order analysis. The intended pipeline loads source orders into PostgreSQL staging, populates dimensions with surrogate keys, loads a central fact table, and exposes analytical measures through Power BI.

The source CSV contains 60 records and 23 columns. Earlier successful local validation produced total net sales of **15,421.55**, total profit of **4,432.55**, and **123 units sold**. These are historical figures and must be reconfirmed after the latest ETL repair.

## 2. Objectives
- Centralize order, customer, product, date, channel, payment, and status information.
- Analyze revenue, profitability, order volume, units, and customer/product performance.
- Use a star schema and repeatable ETL for auditable reporting.

## 3. Data Sources and Profiling
The repository contains an e-commerce CSV and an Excel workbook with substantially overlapping order data. They are two representations of the same underlying dataset and must not be counted as two independent source systems.

**Outstanding:** Add a genuinely independent third source, document its publisher, license, date, fields, profile its quality, and demonstrate a real join/enrichment into the warehouse. This report does not claim the three-source requirement is complete.

Profile nulls, duplicates, data types, date range, category cardinalities, numeric ranges, and consistency of gross_amount, discount_amount, net_sales, total_cost, and profit.

## 4. Dimensional Model
Star schema: `dw.fact_orders` at the center; dimensions are `dw.dim_customer`, `dw.dim_product`, `dw.dim_date`, `dw.dim_sales_channel`, `dw.dim_payment_method`, and `dw.dim_order_status`.

**Grain:** one source order record/order line as represented by the supplied dataset. Confirm this against the business definition and order_id uniqueness before final submission.

Fact measures: quantity, unit_price, discount_rate, gross_amount, discount_amount, net_sales, unit_cost, total_cost, and profit. Dimension surrogate keys are referenced by foreign keys in the fact.

## 5. ETL Architecture
1. Extract CSV into `staging.stg_ecommerce_orders`.
2. Transform values and derive date_key; select distinct dimension business keys.
3. Load customer, product, date, channel, payment, and status dimensions.
4. Join staging rows to dimensions to obtain surrogate keys, then load `dw.fact_orders`.
5. Create a Pentaho `.kjb` job to execute staging → dimensions → fact in dependency order.

The repository contains staging, dimension, and fact transformations. No main `.kjb` job was present. The latest dimension-load attempt reported null `product_id` and `date_key` reaching Insert/Update, so the latest ETL run is not verified.

## 6. Validation Snapshot
| Check | Earlier observed | Required action |
|---|---:|---|
| Staging rows | 60 | Recheck |
| Customers / Products | 15 / 10 | Recheck |
| Dates | 26 | Recheck |
| Channels / Payments / Statuses | 2 / 3 / 4 | Recheck |
| Fact rows | 60 in earlier successful run | Reload and verify |
| Net sales / Profit | 15,421.55 / 4,432.55 | Recalculate |

Integrity checks: staging/fact counts; distinct orders; null foreign keys; unmatched business keys; duplicate fact rows at declared grain; and staging-vs-fact sales/profit totals.

## 7. Analytical Questions
- Monthly net sales and profit trends.
- Top products by sales, profit, and units.
- Sales by customer segment.
- Sales-channel comparison.
- Payment-method performance.
- Order-status distribution.

## 8. Power BI Plan
- KPI cards: Total Net Sales, Total Profit, Unique Orders (optionally Units Sold).
- Visuals: monthly trend, product ranking, channel mix, customer segments, order status.
- Slicers: Order Date and Sales Channel.
- Add five findings based on refreshed verified data; do not reuse historical figures as current findings without revalidation.

## 9. Remaining Work
- Integrate and profile a genuinely independent third source.
- Repair dimension key mapping and rerun ETL.
- Run the fact load after dimensions are populated.
- Create and test the main Pentaho `.kjb` job.
- Refresh PBIX and verify 4+ visual types, 3 KPI cards, 2 slicers, and 5 findings.
- Add team names, screenshots, instructor details, and final execution evidence.

## 10. Conclusion
The dimensional design, PostgreSQL scripts, Pentaho transformations, and analytical SQL are present. Final completion depends on a verified end-to-end ETL run, an independent third source, and a refreshed Power BI dashboard. This is a team-review draft and must be updated with actual evidence before submission.
