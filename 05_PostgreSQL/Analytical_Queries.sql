-- Analytical queries for the E-Commerce Orders & Customer Data Warehouse
-- Run after the staging, dimension, and fact tables have been loaded.

-- Query 1: Monthly sales performance
SELECT
    d.year,
    d.month,
    d.month_name,
    COUNT(*) AS order_count,
    SUM(f.quantity) AS units_sold,
    ROUND(SUM(f.net_sales), 2) AS total_net_sales,
    ROUND(SUM(f.profit), 2) AS total_profit
FROM dw.fact_orders f
JOIN dw.dim_date d
    ON d.date_key = f.date_key
GROUP BY d.year, d.month, d.month_name
ORDER BY d.year, d.month;


-- Query 2: Sales and profit by product
SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.brand,
    SUM(f.quantity) AS units_sold,
    ROUND(SUM(f.net_sales), 2) AS total_net_sales,
    ROUND(SUM(f.profit), 2) AS total_profit
FROM dw.fact_orders f
JOIN dw.dim_product p
    ON p.product_key = f.product_key
GROUP BY p.product_id, p.product_name, p.category, p.brand
ORDER BY total_net_sales DESC;


-- Query 3: Customer segment performance
SELECT
    c.customer_segment,
    COUNT(DISTINCT f.order_id) AS order_count,
    COUNT(DISTINCT c.customer_key) AS customer_count,
    ROUND(SUM(f.net_sales), 2) AS total_net_sales,
    ROUND(SUM(f.profit), 2) AS total_profit
FROM dw.fact_orders f
JOIN dw.dim_customer c
    ON c.customer_key = f.customer_key
GROUP BY c.customer_segment
ORDER BY total_net_sales DESC;


-- Query 4: Sales performance by sales channel
SELECT
    sc.sales_channel,
    COUNT(*) AS order_count,
    SUM(f.quantity) AS units_sold,
    ROUND(SUM(f.net_sales), 2) AS total_net_sales,
    ROUND(SUM(f.profit), 2) AS total_profit
FROM dw.fact_orders f
JOIN dw.dim_sales_channel sc
    ON sc.channel_key = f.channel_key
GROUP BY sc.sales_channel
ORDER BY total_net_sales DESC;


-- Query 5: Payment method analysis
SELECT
    pm.payment_method,
    COUNT(*) AS order_count,
    ROUND(SUM(f.net_sales), 2) AS total_net_sales,
    ROUND(AVG(f.net_sales), 2) AS average_order_value
FROM dw.fact_orders f
JOIN dw.dim_payment_method pm
    ON pm.payment_key = f.payment_key
GROUP BY pm.payment_method
ORDER BY total_net_sales DESC;


-- Query 6: Order status analysis
SELECT
    os.order_status,
    COUNT(*) AS order_count,
    ROUND(SUM(f.net_sales), 2) AS total_net_sales,
    ROUND(SUM(f.profit), 2) AS total_profit
FROM dw.fact_orders f
JOIN dw.dim_order_status os
    ON os.status_key = f.status_key
GROUP BY os.order_status
ORDER BY order_count DESC;


-- Query 7: Overall warehouse KPIs
SELECT
    COUNT(*) AS total_order_records,
    COUNT(DISTINCT order_id) AS distinct_orders,
    SUM(quantity) AS total_units_sold,
    ROUND(SUM(gross_amount), 2) AS total_gross_sales,
    ROUND(SUM(discount_amount), 2) AS total_discounts,
    ROUND(SUM(net_sales), 2) AS total_net_sales,
    ROUND(SUM(total_cost), 2) AS total_cost,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(AVG(net_sales), 2) AS average_record_net_sales
FROM dw.fact_orders;

