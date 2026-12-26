-- Run after staging, dimensions, and fact tables have been loaded.
-- 1. Table row counts
SELECT 'staging.stg_ecommerce_orders' AS table_name, COUNT(*) AS row_count FROM staging.stg_ecommerce_orders
UNION ALL SELECT 'dw.dim_customer', COUNT(*) FROM dw.dim_customer
UNION ALL SELECT 'dw.dim_product', COUNT(*) FROM dw.dim_product
UNION ALL SELECT 'dw.dim_date', COUNT(*) FROM dw.dim_date
UNION ALL SELECT 'dw.dim_sales_channel', COUNT(*) FROM dw.dim_sales_channel
UNION ALL SELECT 'dw.dim_payment_method', COUNT(*) FROM dw.dim_payment_method
UNION ALL SELECT 'dw.dim_order_status', COUNT(*) FROM dw.dim_order_status
UNION ALL SELECT 'dw.fact_orders', COUNT(*) FROM dw.fact_orders;

-- 2. Fact KPIs
SELECT COUNT(*) AS fact_rows, COUNT(DISTINCT order_id) AS unique_orders,
       SUM(quantity) AS units_sold,
       ROUND(SUM(net_sales)::numeric,2) AS total_net_sales,
       ROUND(SUM(profit)::numeric,2) AS total_profit
FROM dw.fact_orders;

-- 3. Null foreign keys
SELECT
  COUNT(*) FILTER (WHERE date_key IS NULL) AS null_date_keys,
  COUNT(*) FILTER (WHERE customer_key IS NULL) AS null_customer_keys,
  COUNT(*) FILTER (WHERE product_key IS NULL) AS null_product_keys,
  COUNT(*) FILTER (WHERE channel_key IS NULL) AS null_channel_keys,
  COUNT(*) FILTER (WHERE payment_key IS NULL) AS null_payment_keys,
  COUNT(*) FILTER (WHERE status_key IS NULL) AS null_status_keys
FROM dw.fact_orders;

-- 4. Missing dimension matches in staging (must all be zero)
SELECT
  COUNT(*) FILTER (WHERE c.customer_key IS NULL) AS unmatched_customers,
  COUNT(*) FILTER (WHERE p.product_key IS NULL) AS unmatched_products,
  COUNT(*) FILTER (WHERE d.date_key IS NULL) AS unmatched_dates,
  COUNT(*) FILTER (WHERE ch.channel_key IS NULL) AS unmatched_channels,
  COUNT(*) FILTER (WHERE pm.payment_key IS NULL) AS unmatched_payments,
  COUNT(*) FILTER (WHERE os.status_key IS NULL) AS unmatched_statuses
FROM staging.stg_ecommerce_orders s
LEFT JOIN dw.dim_customer c ON c.customer_id=s.customer_id
LEFT JOIN dw.dim_product p ON p.product_id=s.product_id
LEFT JOIN dw.dim_date d ON d.full_date=s.order_date
LEFT JOIN dw.dim_sales_channel ch ON ch.sales_channel=s.sales_channel
LEFT JOIN dw.dim_payment_method pm ON pm.payment_method=s.payment_method
LEFT JOIN dw.dim_order_status os ON os.order_status=s.order_status;

-- 5. Duplicate order IDs: interpret against the declared fact grain.
SELECT order_id, COUNT(*) AS row_count
FROM dw.fact_orders
GROUP BY order_id
HAVING COUNT(*) > 1
ORDER BY row_count DESC, order_id;

-- 6. Compare staging and fact totals. Differences should be zero after successful load.
SELECT
  (SELECT COUNT(*) FROM staging.stg_ecommerce_orders) AS staging_rows,
  (SELECT COUNT(*) FROM dw.fact_orders) AS fact_rows,
  (SELECT ROUND(SUM(net_sales)::numeric,2) FROM staging.stg_ecommerce_orders) AS staging_net_sales,
  (SELECT ROUND(SUM(net_sales)::numeric,2) FROM dw.fact_orders) AS fact_net_sales,
  (SELECT ROUND(SUM(profit)::numeric,2) FROM staging.stg_ecommerce_orders) AS staging_profit,
  (SELECT ROUND(SUM(profit)::numeric,2) FROM dw.fact_orders) AS fact_profit;
