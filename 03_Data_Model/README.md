# Data Model

The dimensional model is a **Star Schema** with the fact table at the center and six dimension tables connected directly to it.

- **Fact:** `dw.fact_orders`
- **Dimensions:** `dw.dim_customer`, `dw.dim_product`, `dw.dim_date`, `dw.dim_sales_channel`, `dw.dim_payment_method`, and `dw.dim_order_status`.

Each dimension primary key is referenced by the corresponding foreign key in `dw.fact_orders`. The relationships are one-to-many from each dimension to the fact table.

## Diagram

The diagram is in [`Star_Schema.md`](Star_Schema.md).
