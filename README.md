# E-Commerce Orders & Customer Data Warehouse

A data warehouse project for e-commerce order and customer analytics using PostgreSQL, Pentaho Data Integration (PDI), SQL, and Power BI.

## Architecture
- The supplied e-commerce orders CSV is loaded into PostgreSQL staging.
- Pentaho loads six dimensions and then the fact table.
- The Main Job orchestrates the staging, dimension, and fact transformations in order.
- Power BI imports the warehouse tables and presents interactive sales and customer analysis.

## Star schema
**Fact:** `dw.fact_orders`

**Dimensions:** `dw.dim_customer`, `dw.dim_product`, `dw.dim_date`, `dw.dim_sales_channel`, `dw.dim_payment_method`, `dw.dim_order_status`.

## Repository layout
```text
01_Documentation/       Project description and report
02_Data_Sources/        Supplied source data and source notes
03_Data_Model/          Star schema documentation
04_Pentaho_ETL/
  Transformations/      .ktr files for staging, dimensions, and fact
  Jobs/                 Main orchestration .kjb
05_PostgreSQL/          Schema and analytical SQL
06_PowerBI/             Power BI report
07_Presentation/        Presentation materials
```

## Verified execution snapshot
The Main Job was executed successfully on 2026-12-26. The PostgreSQL row counts after the successful run were:
- `staging.stg_ecommerce_orders`: 60
- `dw.dim_customer`: 15
- `dw.dim_product`: 10
- `dw.dim_date`: 26
- `dw.dim_sales_channel`: 2
- `dw.dim_payment_method`: 3
- `dw.dim_order_status`: 4
- `dw.fact_orders`: 60

Power BI totals were checked against PostgreSQL: net sales 15,421.55, profit 4,432.55, 60 orders, and 123 units.

## Data-source scope
This repository uses the supplied e-commerce orders data. The CSV and the Excel workbook contain the same 60 orders, so they count as one data source in two formats. The ETL loads the CSV; the workbook is kept for reference.

## Tools
PostgreSQL, pgAdmin 4, Pentaho Data Integration, Power BI Desktop, and GitHub.
