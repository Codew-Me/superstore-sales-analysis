-- 02_analysis.sql
-- Sales and profit analysis of the Superstore Sales data (Canada, 2009-2012).


-- Q1. Overall sales, profit and profit margin
SELECT
    COUNT(DISTINCT order_id)                    AS orders,
    ROUND(SUM(sales), 0)                        AS total_sales,
    ROUND(SUM(profit), 0)                       AS total_profit,
    ROUND(100 * SUM(profit) / SUM(sales), 1)    AS profit_margin_pct
FROM superstore_orders;


-- Q2. Sales and profit by year
SELECT
    EXTRACT(YEAR FROM order_date)::INT          AS year,
    ROUND(SUM(sales), 0)                        AS sales,
    ROUND(SUM(profit), 0)                       AS profit,
    ROUND(100 * SUM(profit) / SUM(sales), 1)    AS profit_margin_pct
FROM superstore_orders
GROUP BY 1
ORDER BY 1;


-- Q3. Sales and profit by product category
SELECT
    product_category,
    ROUND(SUM(sales), 0)                        AS sales,
    ROUND(SUM(profit), 0)                       AS profit,
    ROUND(100 * SUM(profit) / SUM(sales), 1)    AS profit_margin_pct
FROM superstore_orders
GROUP BY product_category
ORDER BY sales DESC;


-- Q4. Which sub-categories make the most and least profit?
SELECT
    product_category,
    product_sub_category,
    ROUND(SUM(sales), 0)                        AS sales,
    ROUND(SUM(profit), 0)                       AS profit,
    ROUND(100 * SUM(profit) / SUM(sales), 1)    AS profit_margin_pct
FROM superstore_orders
GROUP BY product_category, product_sub_category
ORDER BY profit DESC;


-- Q5. Sales and profit by region
SELECT
    region,
    ROUND(SUM(sales), 0)                        AS sales,
    ROUND(SUM(profit), 0)                       AS profit,
    ROUND(100 * SUM(profit) / SUM(sales), 1)    AS profit_margin_pct
FROM superstore_orders
GROUP BY region
ORDER BY sales DESC;


-- Q6. Sales and profit by customer segment
SELECT
    customer_segment,
    COUNT(DISTINCT customer_name)               AS customers,
    ROUND(SUM(sales), 0)                        AS sales,
    ROUND(SUM(profit), 0)                       AS profit,
    ROUND(100 * SUM(profit) / SUM(sales), 1)    AS profit_margin_pct
FROM superstore_orders
GROUP BY customer_segment
ORDER BY sales DESC;


-- Q7. Do bigger discounts hurt profit?
-- (Only 5 order lines have a discount above 10%, so they are grouped with 6-10%.)
SELECT
    CASE
        WHEN discount = 0     THEN '0%'
        WHEN discount <= 0.05 THEN '1-5%'
        ELSE '6% or more'
    END                                         AS discount_band,
    COUNT(*)                                    AS order_lines,
    ROUND(SUM(sales), 0)                        AS sales,
    ROUND(SUM(profit), 0)                       AS profit,
    ROUND(100 * SUM(profit) / SUM(sales), 1)    AS profit_margin_pct,
    ROUND(100.0 * SUM(CASE WHEN profit < 0 THEN 1 ELSE 0 END) / COUNT(*), 1) AS pct_loss_making_lines
FROM superstore_orders
GROUP BY 1
ORDER BY MIN(discount);


-- Q8. Top 10 products by sales, with their profit
SELECT
    product_name,
    product_sub_category,
    ROUND(SUM(sales), 0)                        AS sales,
    ROUND(SUM(profit), 0)                       AS profit
FROM superstore_orders
GROUP BY product_name, product_sub_category
ORDER BY sales DESC
LIMIT 10;


-- Q9. The 10 products that lost the most money
SELECT
    product_name,
    product_sub_category,
    ROUND(SUM(sales), 0)                        AS sales,
    ROUND(SUM(profit), 0)                       AS profit
FROM superstore_orders
GROUP BY product_name, product_sub_category
ORDER BY profit ASC
LIMIT 10;
