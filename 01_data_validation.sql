-- =====================================================
-- PROJECT: Retail Sales Analysis
-- FILE: 01_data_validation.sql
-- PURPOSE: Validate the quality and consistency of data
-- =====================================================


-- 1. Select the project database
USE superstore_sales;


-- 2. Check the total number of records in the dataset
SELECT
    COUNT(*) AS total_records
FROM `Superstore_Data`;


-- 3. Review the column names and data types
DESCRIBE `Superstore_Data`;


-- 4. Check for missing values in important columns
SELECT
    SUM(CASE WHEN `Row ID` IS NULL THEN 1 ELSE 0 END)
        AS missing_row_id,
    SUM(CASE WHEN `Order ID` IS NULL THEN 1 ELSE 0 END)
        AS missing_order_id,
    SUM(CASE WHEN `Order Date` IS NULL THEN 1 ELSE 0 END)
        AS missing_order_date,
    SUM(CASE WHEN `Customer ID` IS NULL THEN 1 ELSE 0 END)
        AS missing_customer_id,
    SUM(CASE WHEN Sales IS NULL THEN 1 ELSE 0 END)
        AS missing_sales,
    SUM(CASE WHEN Profit IS NULL THEN 1 ELSE 0 END)
        AS missing_profit
FROM `Superstore_Data`;


-- 5. Check whether Row ID values are duplicated
SELECT
    `Row ID`,
    COUNT(*) AS occurrences
FROM `Superstore_Data`
GROUP BY `Row ID`
HAVING COUNT(*) > 1;


-- 6. Check for duplicate complete rows
SELECT
    `Order ID`,
    `Product ID`,
    `Order Date`,
    `Customer ID`,
    COUNT(*) AS occurrences
FROM `Superstore_Data`
GROUP BY
    `Order ID`,
    `Product ID`,
    `Order Date`,
    `Customer ID`
HAVING COUNT(*) > 1;


-- 7. Check for invalid or non-positive sales values
SELECT *
FROM `Superstore_Data`
WHERE Sales IS NULL
   OR Sales <= 0;


-- 8. Check for invalid quantities
SELECT *
FROM `Superstore_Data`
WHERE Quantity IS NULL
   OR Quantity <= 0;


-- 9. Check for discounts outside the expected range
SELECT *
FROM `Superstore_Data`
WHERE Discount IS NULL
   OR Discount < 0
   OR Discount > 1;


-- 10. Check for missing category and region information
SELECT
    SUM(CASE
        WHEN Category IS NULL OR TRIM(Category) = ''
        THEN 1 ELSE 0
    END) AS missing_category,
    SUM(CASE
        WHEN Region IS NULL OR TRIM(Region) = ''
        THEN 1 ELSE 0
    END) AS missing_region
FROM `Superstore_Data`;


-- 11. Check the minimum and maximum order dates
SELECT
    MIN(`Order Date`) AS earliest_order_date,
    MAX(`Order Date`) AS latest_order_date
FROM `Superstore_Data`;


-- 12. Check the range of sales and profit values
SELECT
    MIN(Sales) AS minimum_sales,
    MAX(Sales) AS maximum_sales,
    MIN(Profit) AS minimum_profit,
    MAX(Profit) AS maximum_profit
FROM `Superstore_Data`;
