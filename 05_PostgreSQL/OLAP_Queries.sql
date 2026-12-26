-- OLAP queries for the E-Commerce Orders & Customer Data Warehouse
-- Run after the staging, dimension, and fact tables have been loaded.

-- [OLAP] Roll-up: month -> quarter -> year
SELECT d.year, d.quarter,
       COUNT(*)         AS orders,
       SUM(f.net_sales) AS net_sales,
       SUM(f.profit)    AS profit
FROM dw.fact_orders f
JOIN dw.dim_date d ON d.date_key = f.date_key
GROUP BY ROLLUP (d.year, d.quarter)
ORDER BY d.year, d.quarter;

-- [OLAP] Drill-down: category -> product
SELECT p.category, p.product_name,
       SUM(f.quantity)  AS units_sold,
       SUM(f.net_sales) AS net_sales
FROM dw.fact_orders f
JOIN dw.dim_product p ON p.product_key = f.product_key
WHERE p.category = 'Electronics'
GROUP BY p.category, p.product_name
ORDER BY net_sales DESC;

-- [OLAP] Slice: one dimension fixed (channel = Mobile App)
SELECT d.month, TRIM(d.month_name) AS month_name,
       COUNT(*) AS orders, SUM(f.net_sales) AS net_sales
FROM dw.fact_orders f
JOIN dw.dim_date d           ON d.date_key = f.date_key
JOIN dw.dim_sales_channel sc ON sc.channel_key = f.channel_key
WHERE sc.sales_channel = 'Mobile App'
GROUP BY d.month, d.month_name
ORDER BY d.month;

-- [OLAP] Dice: several dimensions restricted together
SELECT c.customer_segment, p.category,
       COUNT(*) AS orders, SUM(f.net_sales) AS net_sales
FROM dw.fact_orders f
JOIN dw.dim_customer c     ON c.customer_key = f.customer_key
JOIN dw.dim_product p      ON p.product_key = f.product_key
JOIN dw.dim_date d         ON d.date_key = f.date_key
JOIN dw.dim_order_status s ON s.status_key = f.status_key
WHERE c.customer_segment IN ('Regular', 'VIP')
  AND p.category IN ('Electronics', 'Storage')
  AND d.quarter = 1
  AND s.order_status = 'Delivered'
GROUP BY c.customer_segment, p.category
ORDER BY c.customer_segment, p.category;

-- [OLAP] Pivot: segments as rows, channels as columns
SELECT c.customer_segment,
       SUM(f.net_sales) FILTER (WHERE sc.sales_channel = 'Web Store')  AS web_store,
       SUM(f.net_sales) FILTER (WHERE sc.sales_channel = 'Mobile App') AS mobile_app,
       SUM(f.net_sales) AS total
FROM dw.fact_orders f
JOIN dw.dim_customer c       ON c.customer_key = f.customer_key
JOIN dw.dim_sales_channel sc ON sc.channel_key = f.channel_key
GROUP BY c.customer_segment
ORDER BY total DESC;
