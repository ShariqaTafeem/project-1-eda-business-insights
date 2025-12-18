-- Total Revenue
SELECT SUM(quantity * price) AS total_revenue
FROM sales;

-- Top 5 Products
SELECT product_name, SUM(quantity) AS total_sold
FROM sales
GROUP BY product_name
ORDER BY total_sold DESC
LIMIT 5;

-- Monthly Revenue Trend
SELECT strftime('%Y-%m', order_date) AS month,
       SUM(quantity * price) AS revenue
FROM sales
GROUP BY month
ORDER BY month;
