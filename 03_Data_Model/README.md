# Data Model

The dimensional model is a **Star Schema** with the fact table at the center and six dimension tables connected directly to it.

- **Fact:** `dw.fact_orders`
- **Dimensions:** `dw.dim_customer`, `dw.dim_product`, `dw.dim_date`, `dw.dim_sales_channel`, `dw.dim_payment_method`, and `dw.dim_order_status`.

Each dimension primary key is referenced by the corresponding foreign key in `dw.fact_orders`. The relationships are one-to-many from each dimension to the fact table.

## Diagram

The editable Mermaid diagram is stored in `Star_Schema.mmd`. GitHub can render Mermaid diagrams in Markdown files that embed the diagram, and the source can be previewed in a Mermaid-compatible editor.
