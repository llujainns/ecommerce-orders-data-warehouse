# E-Commerce Orders & Customer Data Warehouse

A data warehouse project for e-commerce order and customer analytics using PostgreSQL, Pentaho Data Integration (PDI), SQL, and Power BI.

## Architecture
- Source data is loaded into PostgreSQL staging.
- Pentaho transformations populate six dimensions.
- A fact-load transformation populates `dw.fact_orders`.
- Power BI imports the warehouse tables and presents KPIs and sales analysis.

## Star schema
**Fact:** `dw.fact_orders`

**Dimensions:** `dw.dim_customer`, `dw.dim_product`, `dw.dim_date`, `dw.dim_sales_channel`, `dw.dim_payment_method`, `dw.dim_order_status`.

## Repository layout
```text
01_Documentation/       Project description and final report
02_Data_Sources/        Source datasets
03_Data_Model/          Star schema documentation
04_Pentaho_ETL/
  Transformations/      .ktr files
  Jobs/                 .kjb files
05_PostgreSQL/          Schema and analytical SQL
06_PowerBI/             Power BI report and preview
07_Presentation/        Final presentation
```

## Validation snapshot
The project was validated locally with 60 fact rows and 60 distinct orders, no missing customer/product dimension matches, net sales of 15,421.55, and profit of 4,432.55. Dimension row counts at the successful load were: 15 customers, 10 products, 26 dates, 2 sales channels, 3 payment methods, and 4 order statuses.

## Important data-source note
The current CSV and Excel workbook contain substantially overlapping order data; they must not be represented as two independent source systems. Add a genuinely independent third source before claiming the three-source requirement is satisfied.

## Tools
PostgreSQL, pgAdmin 4, Pentaho Data Integration 9.4, Power BI Desktop, and GitHub.
