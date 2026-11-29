-- PROJECT: Superstore Sales Analysis
-- FILE: 03_customer_analysis.sql
-- TOOL: MySQL Workbench
-- OBJECTIVE: Analyse customer purchasing behaviour

-- Find total unique customers
USE superstore_sales;
DESCRIBE Superstore_Data;
USE superstore_sales;

SELECT
    COUNT(DISTINCT `Customer ID`) AS Total_Unique_Customers
FROM Superstore_Data;

-- FINDING: The dataset contains 793 unique customers.

-- QUERY 2: Customer-wise Total Sales

SELECT
    `Customer ID`,
    `Customer Name`,
    SUM(Sales) AS Total_Sales
FROM Superstore_Data
GROUP BY
    `Customer ID`,
    `Customer Name`
ORDER BY
    Total_Sales DESC;
-- FINDING: Add your observation after
-- checking the query results.


-- QUERY 3: Top 10 Customers by Sales
-- Business Question: Who are the top 10 revenue-generating customers?

SELECT
    `Customer ID`,
    `Customer Name`,
    SUM(Sales) AS Total_Sales
FROM Superstore_Data
GROUP BY
    `Customer ID`,
    `Customer Name`
ORDER BY
    Total_Sales DESC
LIMIT 10;
-- FINDING:
-- Identified the top 10 customers based on total sales.

-- QUERY 4: Customer-wise Total Orders
-- Business Question: How many orders has each customer placed?

SELECT
    `Customer ID`,
    `Customer Name`,
    COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM Superstore_Data
GROUP BY
    `Customer ID`,
    `Customer Name`
ORDER BY
    Total_Orders DESC;
    
    -- FINDING:
-- Customers are ranked according to their total number of orders.
-- This helps identify frequent purchasing customers.

-- QUERY 5: Sales by Customer Segment
-- Business Question: Which customer segment generates the highest sales?

SELECT
    Segment,
    COUNT(DISTINCT `Customer ID`) AS Total_Customers,
    SUM(Sales) AS Total_Sales
FROM Superstore_Data
GROUP BY
    Segment
ORDER BY
    Total_Sales DESC;
    
    
    -- QUERY 6: Average Sales per Customer
-- Business Question: What is the average sales revenue generated per customer?

SELECT
    COUNT(DISTINCT `Customer ID`) AS Total_Customers,
    SUM(Sales) AS Total_Sales,
    ROUND(
        SUM(Sales) / COUNT(DISTINCT `Customer ID`), 2
    ) AS Average_Sales_Per_Customer
FROM Superstore_Data;
-- FINDING:
-- Calculated average sales revenue per unique customer.

-- QUERY 7: Top 10 Customers by Number of Orders
-- Business Question: Which customers place orders most frequently?

SELECT
    `Customer ID`,
    `Customer Name`,
    COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM Superstore_Data
GROUP BY
    `Customer ID`,
    `Customer Name`
ORDER BY
    Total_Orders DESC
LIMIT 10;
-- FINDING:
-- Identified the 10 most frequent customers
-- based on their number of unique orders.

-- QUERY 8: Top 10 Customers by Profit
-- Business Question: Which customers generate the highest profit?

SELECT
    `Customer ID`,
    `Customer Name`,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM Superstore_Data
GROUP BY
    `Customer ID`,
    `Customer Name`
ORDER BY
    Total_Profit DESC
LIMIT 10;
-- FINDING:
-- Identified the top 10 customers based on total profit.
-- This analysis helps identify the most profitable customers.

-- QUERY 9: Customer-wise Profit Margin
-- Business Question: What percentage of sales is retained as profit for each customer?

SELECT
    `Customer ID`,
    `Customer Name`,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(
        (SUM(Profit) / NULLIF(SUM(Sales), 0)) * 100, 2
    ) AS Profit_Margin_Percentage
FROM Superstore_Data
GROUP BY
    `Customer ID`,
    `Customer Name`
ORDER BY
    Profit_Margin_Percentage DESC;
    -- FINDING:
-- Calculated profit margin for each customer.
-- Customers are ranked according to their profit margin.

-- QUERY 10: Loss-Making Customers
-- Business Question: Which customers generate negative profit?

SELECT
    `Customer ID`,
    `Customer Name`,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM Superstore_Data
GROUP BY
    `Customer ID`,
    `Customer Name`
HAVING
    SUM(Profit) < 0
ORDER BY
    Total_Profit ASC;
    -- FINDING:
-- Identified customers generating negative total profit.
-- These customers may require further investigation
-- into discounts, product mix and pricing.

-- QUERY 11: Customer Performance Summary
-- Business Question: How do customers perform in terms of sales, orders and profit?

SELECT
    `Customer ID`,
    `Customer Name`,
    COUNT(DISTINCT `Order ID`) AS Total_Orders,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(AVG(Sales), 2) AS Average_Row_Sales
FROM Superstore_Data
GROUP BY
    `Customer ID`,
    `Customer Name`
ORDER BY
    Total_Sales DESC;
    -- FINDING:
-- Created a combined customer performance summary.
-- Compared customers based on orders, sales and profit.

	-- QUERY 12: Average Order Value (AOV)
-- Business Question: What is the average revenue generated per order?

SELECT
    ROUND(SUM(Sales), 2) AS Total_Sales,
    COUNT(DISTINCT `Order ID`) AS Total_Orders,
    ROUND(
        SUM(Sales) / COUNT(DISTINCT `Order ID`), 2
    ) AS Average_Order_Value
FROM Superstore_Data;
-- FINDING:
-- Calculated the average order value using total sales
-- divided by the number of unique orders.

-- QUERY 13: Customer Purchase Frequency
-- Business Question: How frequently do customers purchase from the store?

SELECT
    Customer_Order_Summary.`Customer ID`,
    Customer_Order_Summary.`Customer Name`,
    Customer_Order_Summary.Total_Orders,
    CASE
        WHEN Customer_Order_Summary.Total_Orders >= 10
            THEN 'Frequent Customer'
        WHEN Customer_Order_Summary.Total_Orders >= 5
            THEN 'Regular Customer'
        ELSE 'Occasional Customer'
    END AS Customer_Category
FROM
(
    SELECT
        `Customer ID`,
        `Customer Name`,
        COUNT(DISTINCT `Order ID`) AS Total_Orders
    FROM Superstore_Data
    GROUP BY
        `Customer ID`,
        `Customer Name`
) AS Customer_Order_Summary
ORDER BY
    Total_Orders DESC;
    -- FINDING:
-- Classified customers based on their purchasing frequency.
-- Identified frequent, regular and occasional customers.

-- QUERY 14: Customer Segment Performance
-- Business Question: Which customer segment contributes most to business performance?

SELECT
    Segment,
    COUNT(DISTINCT `Customer ID`) AS Total_Customers,
    COUNT(DISTINCT `Order ID`) AS Total_Orders,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(
        (SUM(Profit) / NULLIF(SUM(Sales), 0)) * 100, 2
    ) AS Profit_Margin_Percentage
FROM Superstore_Data
GROUP BY
    Segment
ORDER BY
    Total_Sales DESC;
    -- FINDING:
-- Compared Consumer, Corporate and Home Office segments.
-- Evaluated their performance based on customers, orders,
-- sales, profit and profit margin.

-- Query 15: Average Order Value by Customer Segment

SELECT
    Segment,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    COUNT(DISTINCT `Order ID`) AS Total_Orders,
    ROUND(SUM(Sales) / COUNT(DISTINCT `Order ID`), 2)
        AS Average_Order_Value
FROM Superstore_Data
GROUP BY Segment
ORDER BY Average_Order_Value DESC;

-- Query 16: Customers with Highest Average Order Value

SELECT
    `Customer ID`,
    `Customer Name`,
    COUNT(DISTINCT `Order ID`) AS Total_Orders,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(
        SUM(Sales) / COUNT(DISTINCT `Order ID`),
        2
    ) AS Average_Order_Value
FROM Superstore_Data
GROUP BY `Customer ID`, `Customer Name`
ORDER BY Average_Order_Value DESC
LIMIT 10;
-- Findings
-- found the customers with highest average order values from the dataset

