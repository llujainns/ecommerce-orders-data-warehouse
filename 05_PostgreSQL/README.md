# PostgreSQL

- `Create_Tables.sql`: creates the schemas, the staging table, the six dimensions and the fact table.
- `Dimension_Load.sql`: SQL alternative to the Pentaho load. It fills the six dimensions and then `dw.fact_orders`, and skips orders that are already loaded.
- `Validation_Queries.sql`: checks row counts, missing keys, unmatched dimension members and duplicate orders.
- `Analytical_Queries.sql`: the seven analytical queries whose results are shown in the final report.
- `OLAP_Queries.sql`: five OLAP examples from the final report: roll-up, drill-down, slice, dice and pivot.
