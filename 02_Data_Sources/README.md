# Data Sources

- `ecommerce_orders_source.csv`: 60 orders and 23 columns, from 5 January to 28 June 2025. Pentaho loads this file into `staging.stg_ecommerce_orders`.
- `ecommerce_warehouse_model_and_analysis.xlsx`: the same orders in the `Orders_Data` sheet, with a model blueprint and a summary sheet. It is kept for reference and is not loaded.

The two files hold identical order data, so the project has one data source in two formats, not two independent sources. Adding a second independent source is listed as future work in the final report.
