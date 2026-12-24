
INSERT INTO dw.dim_customer
    (customer_id, customer_name, customer_segment, city, country)
SELECT DISTINCT
    customer_id, customer_name, customer_segment, city, country
FROM staging.stg_ecommerce_orders
WHERE customer_id IS NOT NULL
ON CONFLICT (customer_id) DO NOTHING;


INSERT INTO dw.dim_product
    (product_id, product_name, category, brand)
SELECT DISTINCT
    product_id, product_name, category, brand
FROM staging.stg_ecommerce_orders
WHERE product_id IS NOT NULL
ON CONFLICT (product_id) DO NOTHING;


INSERT INTO dw.dim_date
    (date_key, full_date, day, month, month_name, quarter, year)
SELECT DISTINCT
    TO_CHAR(order_date, 'YYYYMMDD')::INT,
    order_date,
    EXTRACT(DAY FROM order_date)::INT,
    EXTRACT(MONTH FROM order_date)::INT,
    TO_CHAR(order_date, 'Month'),
    EXTRACT(QUARTER FROM order_date)::INT,
    EXTRACT(YEAR FROM order_date)::INT
FROM staging.stg_ecommerce_orders
WHERE order_date IS NOT NULL
ON CONFLICT (date_key) DO NOTHING;


INSERT INTO dw.dim_sales_channel (sales_channel)
SELECT DISTINCT sales_channel
FROM staging.stg_ecommerce_orders
WHERE sales_channel IS NOT NULL
ON CONFLICT (sales_channel) DO NOTHING;

INSERT INTO dw.dim_payment_method (payment_method)
SELECT DISTINCT payment_method
FROM staging.stg_ecommerce_orders
WHERE payment_method IS NOT NULL
ON CONFLICT (payment_method) DO NOTHING;

INSERT INTO dw.dim_order_status (order_status)
SELECT DISTINCT order_status
FROM staging.stg_ecommerce_orders
WHERE order_status IS NOT NULL
ON CONFLICT (order_status) DO NOTHING;

INSERT INTO dw.fact_orders
    (order_id, date_key, customer_key, product_key,
     channel_key, payment_key, status_key,
     quantity, unit_price, discount_rate, gross_amount,
     discount_amount, net_sales, unit_cost, total_cost, profit)
SELECT
    s.order_id,
    TO_CHAR(s.order_date, 'YYYYMMDD')::INT,
    c.customer_key,
    p.product_key,
    sc.channel_key,
    pm.payment_key,
    os.status_key,
    s.quantity,
    s.unit_price,
    s.discount_rate,
    s.gross_amount,
    s.discount_amount,
    s.net_sales,
    s.unit_cost,
    s.total_cost,
    s.profit
FROM staging.stg_ecommerce_orders s
JOIN dw.dim_customer c
    ON c.customer_id = s.customer_id
JOIN dw.dim_product p
    ON p.product_id = s.product_id
JOIN dw.dim_sales_channel sc
    ON sc.sales_channel = s.sales_channel
JOIN dw.dim_payment_method pm
    ON pm.payment_method = s.payment_method
JOIN dw.dim_order_status os
    ON os.order_status = s.order_status
WHERE s.order_date IS NOT NULL
  AND NOT EXISTS (
      SELECT 1
      FROM dw.fact_orders f
      WHERE f.order_id = s.order_id
  );

SELECT 'dim_customer' AS table_name, COUNT(*) AS row_count FROM dw.dim_customer
UNION ALL
SELECT 'dim_product', COUNT(*) FROM dw.dim_product
UNION ALL
SELECT 'dim_date', COUNT(*) FROM dw.dim_date
UNION ALL
SELECT 'dim_sales_channel', COUNT(*) FROM dw.dim_sales_channel
UNION ALL
SELECT 'dim_payment_method', COUNT(*) FROM dw.dim_payment_method
UNION ALL
SELECT 'dim_order_status', COUNT(*) FROM dw.dim_order_status
UNION ALL
SELECT 'fact_orders', COUNT(*) FROM dw.fact_orders
ORDER BY table_name;
