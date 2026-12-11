-- FreshCart Project 1 | SQLite SQL analysis
-- Database: FreshCart_Project01.sqlite
-- The supplied 12-column orders schema is preserved.
-- Additional calculated fields are kept in a separate order_analysis table.

-- 1. Total orders by delivery status
SELECT delivery_status, COUNT(*) AS total_orders
FROM orders
GROUP BY delivery_status
ORDER BY total_orders DESC;

-- 2. Monthly delivered revenue and profit
SELECT a.month,
       ROUND(SUM(a.revenue), 2) AS delivered_revenue,
       ROUND(SUM(a.profit), 2) AS delivered_profit
FROM orders o
JOIN order_analysis a USING (order_id)
GROUP BY a.month
ORDER BY a.month;

-- 3. Revenue and profit by category
SELECT o.category,
       ROUND(SUM(a.revenue), 2) AS revenue,
       ROUND(SUM(a.profit), 2) AS profit
FROM orders o
JOIN order_analysis a USING (order_id)
GROUP BY o.category
ORDER BY revenue DESC;

-- 4. Cancellation rate by city (cancelled / all orders)
SELECT city,
       COUNT(*) AS total_orders,
       SUM(CASE WHEN delivery_status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_orders,
       ROUND(100.0 * SUM(CASE WHEN delivery_status = 'Cancelled' THEN 1 ELSE 0 END) / COUNT(*), 2) AS cancellation_rate_pct
FROM orders
GROUP BY city
ORDER BY cancellation_rate_pct DESC;

-- 5. Top 10 products by delivered revenue
SELECT o.product_name, ROUND(SUM(a.revenue), 2) AS delivered_revenue
FROM orders o
JOIN order_analysis a USING (order_id)
GROUP BY o.product_name
ORDER BY delivered_revenue DESC
LIMIT 10;

-- 6. Payment-mode distribution
SELECT payment_mode, COUNT(*) AS orders,
       ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM orders), 2) AS share_pct
FROM orders
GROUP BY payment_mode
ORDER BY orders DESC;

-- Reconciliation checks
SELECT COUNT(*) AS cleaned_order_rows FROM orders;
SELECT ROUND(SUM(revenue), 2) AS total_revenue, ROUND(SUM(profit), 2) AS total_profit
FROM order_analysis;
