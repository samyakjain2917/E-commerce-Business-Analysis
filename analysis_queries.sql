-- E-Commerce Business Performance Analysis (SQLite-compatible)
-- 1. Monthly revenue, profit and orders
SELECT strftime('%Y-%m', order_date) AS month,
       ROUND(SUM(revenue),2) AS revenue,
       ROUND(SUM(profit),2) AS profit,
       COUNT(DISTINCT order_id) AS orders
FROM ecommerce_orders
GROUP BY month ORDER BY month;

-- 2. Category performance
SELECT category, SUM(revenue) AS revenue, SUM(profit) AS profit,
       SUM(quantity) AS units_sold
FROM ecommerce_orders
GROUP BY category ORDER BY revenue DESC;

-- 3. Regional performance
SELECT region, ROUND(SUM(revenue),2) AS revenue,
       ROUND(AVG(profit),2) AS avg_profit_per_order
FROM ecommerce_orders GROUP BY region ORDER BY revenue DESC;

-- 4. Sales channel contribution
SELECT sales_channel, COUNT(*) AS orders, SUM(revenue) AS revenue
FROM ecommerce_orders GROUP BY sales_channel ORDER BY revenue DESC;

-- 5. Discount impact
SELECT discount_pct, COUNT(*) AS orders, ROUND(AVG(profit),2) AS avg_profit
FROM ecommerce_orders GROUP BY discount_pct ORDER BY discount_pct;