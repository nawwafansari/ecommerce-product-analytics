– E-commerce Product Analytics & Customer Retention
– SQL Analysis Queries
– Dataset: Retail Sales Dataset

– 1. View all records
SELECT *
FROM retail_sales;

– 2. Count total transactions
SELECT COUNT(*) AS total_transactions
FROM retail_sales;

– 3. Count unique customers
SELECT COUNT(DISTINCT customer_id) AS unique_customers
FROM retail_sales;

– 4. Calculate total revenue
SELECT SUM(total_amount) AS total_revenue
FROM retail_sales;

– 5. Analyse sales by product category
SELECT
product_category,
SUM(total_amount) AS category_revenue
FROM retail_sales
GROUP BY product_category
ORDER BY category_revenue DESC;

– 6. Identify customers with multiple transactions
SELECT
customer_id,
COUNT(DISTINCT transaction_id) AS transaction_count
FROM retail_sales
GROUP BY customer_id
HAVING COUNT(DISTINCT transaction_id) > 1;

– 7. Calculate customer purchase frequency
SELECT
customer_id,
COUNT(DISTINCT transaction_id) AS purchase_frequency
FROM retail_sales
GROUP BY customer_id
ORDER BY purchase_frequency DESC;

– Note:
– Queries will be validated and executed after importing
– the dataset and confirming the actual column names.
