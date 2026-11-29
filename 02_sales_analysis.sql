
-- 9. Analyze sales by shipping mode
SELECT
    `Ship Mode`,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    COUNT(DISTINCT `Order ID`) AS total_orders
FROM `Superstore_Data`
GROUP BY `Ship Mode`
ORDER BY total_sales DESC;


-- 10. Investigate profitability at different discount levels
SELECT
    Discount,
    COUNT(*) AS number_of_records,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(AVG(Profit), 2) AS average_profit
FROM `Superstore_Data`
GROUP BY Discount
ORDER BY Discount;
