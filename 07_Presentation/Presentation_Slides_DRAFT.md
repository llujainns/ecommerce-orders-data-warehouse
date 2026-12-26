# E-Commerce Orders & Customer Data Warehouse
## Presentation draft — add team names and evidence before presenting

### Slide 1 — Title
E-Commerce Orders & Customer Data Warehouse  
Data Warehousing Project | 0902431 | Al al-Bayt University

### Slide 2 — Objectives
- Consolidate e-commerce order data.
- Analyze sales, profit, customers, products, channels, payment, and status.
- Build repeatable ETL with Pentaho and PostgreSQL.
- Deliver Power BI reporting.

### Slide 3 — Technology Stack
PostgreSQL + pgAdmin 4 · Pentaho Data Integration · SQL · Power BI Desktop · GitHub.

### Slide 4 — Data Sources & Profiling
- Current order file: 60 records and 23 columns.
- CSV and Excel substantially overlap; they are not independent sources.
- A genuinely independent third source must still be added, profiled, and integrated.

### Slide 5 — Star Schema
- Fact: `dw.fact_orders`
- Dimensions: customer, product, date, sales channel, payment method, order status.
- Measures: quantity, price, discount, gross/net sales, cost, profit.
- Grain: one source order record/order line — confirm with source definition.

### Slide 6 — ETL Workflow
1. CSV → `staging.stg_ecommerce_orders`
2. Load six dimensions.
3. Join staging to dimensions for surrogate keys.
4. Load `dw.fact_orders`.
5. Validate counts, keys, duplicates, and totals.
6. Orchestrate with a Pentaho `.kjb` job.

### Slide 7 — Historical Validation Snapshot
Earlier successful local run:
- 60 fact rows / 60 distinct orders
- Net sales: 15,421.55
- Profit: 4,432.55
- Units sold: 123

Reconfirm after current ETL repair.

### Slide 8 — Analytical Questions
Monthly sales/profit trends; top products; customer segment contribution; channel comparison; payment method performance; order status distribution.

### Slide 9 — Power BI Dashboard Plan
- KPI cards: Net Sales, Profit, Unique Orders.
- Visuals: monthly trend, product ranking, channel mix, segments, status.
- Slicers: Order Date and Sales Channel.
- Add five findings from refreshed data.

### Slide 10 — Outstanding Work
Integrate independent third source; fix null product_id/date_key mapping and rerun dimension ETL; run and validate fact load; create/test main .kjb job; refresh PBIX and verify 4+ visual types, 3 KPIs, 2 slicers, 5 findings; add team names, screenshots, and evidence.

### Slide 11 — Conclusion
Design, SQL, and transformation files are in place. Completion requires verified end-to-end ETL, an independent third source, and a refreshed Power BI dashboard.
