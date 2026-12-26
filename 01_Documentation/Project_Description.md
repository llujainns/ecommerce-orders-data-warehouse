# Project Description

## Project title
E-Commerce Orders & Customer Data Warehouse

## Objective
Build a dimensional data warehouse to consolidate e-commerce order information and support analysis of sales, profit, customers, products, channels, payment methods, and order status.

## Technology stack
- PostgreSQL and pgAdmin 4
- Pentaho Data Integration (PDI) 9.4
- SQL
- Power BI Desktop

## Data warehouse design
The warehouse uses a star schema with `dw.fact_orders` at the center and six dimensions: customer, product, date, sales channel, payment method, and order status. The fact grain is one source order record/order line as represented by the supplied dataset.

## ETL overview
1. Extract source order data into `staging.stg_ecommerce_orders`.
2. Transform and load the six dimension tables.
3. Resolve dimension surrogate keys and load `dw.fact_orders`.
4. Validate row counts, key coverage, and analytical totals.

## Current validation
The successful local validation reported 60 fact rows, 60 distinct orders, zero missing customer keys, zero missing product keys, total net sales 15,421.55, and total profit 4,432.55.

## Data-source limitation
The CSV and Excel workbook currently available in the repository overlap substantially. They should not be counted as independent source systems. A distinct third source and its integration evidence are still required if the course rubric requires three independent sources.
