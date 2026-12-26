-- Analytical queries for the E-Commerce Orders & Customer Data Warehouse
-- Run after the staging, dimension, and fact tables have been loaded.

-- 1. Overall warehouse KPIs
SELECT
    COUNT(*) AS fact_rows,
    COUNT(DISTINCT order_id) AS unique_orders,
    SUM(quantity) AS units_sold,
    ROUND(SUM(net_sales)::numeric, 2) AS total_net_sales,
    ROUND(SUM(profit)::numeric, 2) AS total_profit
FROM dw.fact_orders;

-- 2. Monthly sales performance
SELECT d.year, d.month, d.month_name,
       ROUND(SUM(f.net_sales)::numeric, 2) AS net_sales,
       ROUND(SUM(f.profit)::numeric, 2) AS profit
FROM dw.fact_orders f
JOIN dw.dim_date d ON f.date_key = d.date_key
GROUP BY d.year, d.month, d.month_name
ORDER BY d.year, d.month;

-- 3. Sales and profit by product
SELECT p.product_name,
       ROUND(SUM(f.net_sales)::numeric, 2) AS net_sales,
       ROUND(SUM(f.profit)::numeric, 2) AS profit,
       SUM(f.quantity) AS units_sold
FROM dw.fact_orders f
JOIN dw.dim_product p ON f.product_key = p.product_key
GROUP BY p.product_name
ORDER BY net_sales DESC;

-- 4. Sales by customer segment
SELECT c.customer_segment,
       COUNT(DISTINCT f.order_id) AS unique_orders,
       ROUND(SUM(f.net_sales)::numeric, 2) AS net_sales,
       ROUND(SUM(f.profit)::numeric, 2) AS profit
FROM dw.fact_orders f
JOIN dw.dim_customer c ON f.customer_key = c.customer_key
GROUP BY c.customer_segment
ORDER BY net_sales DESC;

-- 5. Sales by sales channel
SELECT s.sales_channel,
       COUNT(DISTINCT f.order_id) AS unique_orders,
       ROUND(SUM(f.net_sales)::numeric, 2) AS net_sales
FROM dw.fact_orders f
JOIN dw.dim_sales_channel s ON f.channel_key = s.channel_key
GROUP BY s.sales_channel
ORDER BY net_sales DESC;

-- 6. Sales by payment method
SELECT p.payment_method,
       COUNT(DISTINCT f.order_id) AS unique_orders,
       ROUND(SUM(f.net_sales)::numeric, 2) AS net_sales
FROM dw.fact_orders f
JOIN dw.dim_payment_method p ON f.payment_key = p.payment_key
GROUP BY p.payment_method
ORDER BY net_sales DESC;

-- 7. Orders by status
SELECT s.order_status,
       COUNT(DISTINCT f.order_id) AS unique_orders,
       ROUND(SUM(f.net_sales)::numeric, 2) AS net_sales
FROM dw.fact_orders f
JOIN dw.dim_order_status s ON f.status_key = s.status_key
GROUP BY s.order_status
ORDER BY unique_orders DESC;
