# E-Commerce Orders Data Warehouse — Star Schema

```mermaid
flowchart TB
    subgraph TOP["Dimension Tables"]
        direction LR
        D1["dw.dim_customer<br/>PK customer_key<br/>customer_id"]
        D2["dw.dim_product<br/>PK product_key<br/>product_id"]
        D3["dw.dim_date<br/>PK date_key<br/>full_date"]
    end

    F["dw.fact_orders<br/>PK order_line_key<br/>order_id<br/>FK date_key<br/>FK customer_key<br/>FK product_key<br/>FK channel_key<br/>FK payment_key<br/>FK status_key<br/>quantity · net_sales · profit · costs"]

    subgraph BOTTOM["Dimension Tables"]
        direction LR
        D4["dw.dim_sales_channel<br/>PK channel_key<br/>sales_channel"]
        D5["dw.dim_payment_method<br/>PK payment_key<br/>payment_method"]
        D6["dw.dim_order_status<br/>PK status_key<br/>order_status"]
    end

    D1 --> F
    D2 --> F
    D3 --> F
    F ~~~ D4
    D4 --> F
    F ~~~ D5
    D5 --> F
    F ~~~ D6
    D6 --> F

    classDef fact fill:#FCE8D5,stroke:#C2410C,stroke-width:3px,color:#7C2D12;
    classDef dimension fill:#DBEAFE,stroke:#2563EB,stroke-width:1.5px,color:#1E3A8A;
    class F fact;
    class D1,D2,D3,D4,D5,D6 dimension;
```

The fact table is the center of the model. Each of the six dimensions connects directly to it; there are no dimension-to-dimension relationships.
