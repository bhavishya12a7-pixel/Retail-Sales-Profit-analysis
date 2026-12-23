SELECT 
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND((SUM(profit) / SUM(sales))* 100, 2) AS overall_profit_margin_pct
FROM superstore;

-- top 5 most profitable sub-categories
SELECT 
    sub_category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore

GROUP BY sub_category
ORDER BY total_profit DESC
LIMIT 5;

-- bottom 5 loss-making sub-categories
SELECT
    sub_category,
    ROUND(SUM(sales), 2)AS total_sales,
    ROUND(SUM(profit), 2)AS total_profit
FROM superstore
WHERE sub_category IS NOT NULL
GROUP BY sub_category
ORDER BY total_profit ASC
LIMIT 5;

-- Regional performance & Average shipping time
SELECT 
    region,
    COUNT(DISTINCT order_id)AS total_orders,
    ROUND(SUM(sales), 2)AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(AVG(shipping_days), 1)AS avg_shipping_days
FROM superstore
WHERE region IS NOT NULL 
GROUP BY region 
ORDER BY total_profit DESC;

-- Discount impact analysis
SELECT 
    CASE 
      WHEN discount = 0 THEN 'No Discount (0%)'
      WHEN discount <= 0.20 THEN 'Low Discount (1-20%)'
      ELSE 'High discount (>20%)'
    END AS  discount_bracket,
    COUNT(*) AS order_items,
    ROUND(SUM(sales), 2)AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS profit_margin_pct
FROM superstore
WHERE discount IS NOT NULL 
GROUP BY discount_bracket
ORDER BY profit_margin_pct DESC;

-- Month-over-month sales trend
-- note: Extracts yyyy-mm from dd-mm-yyyy data strings in SQLite
-- (In MySQL, use: DATA_FORMAT(STR_TO_DATE(order_date, '%d-%m-%y'), '%y-%m'))
SELECT 
    SUBSTR(order_date, 7, 4)|| '-' || SUBSTR(order_date, 4, 2)AS order_month,
    ROUND(SUM(sales), 2) AS monthly_sales,
    ROUND(SUM(profit), 2) AS monthly_profit
FROM superstore
WHERE order_date IS NOT NULL 
GROUP BY order_month
ORDER BY order_month ASC;