/*==============================================================================
                    SALES DATA ANALYSIS USING SQL
                     Superstore Dataset - Kaggle
==============================================================================*/

CREATE DATABASE sales_analysis;
USE sales_analysis;

CREATE TABLE superstore (
    `Row ID` INT,
    `Order ID` VARCHAR(20),
    `Order Date` VARCHAR(20),
    `Ship Date` VARCHAR(20),
    `Ship Mode` VARCHAR(50),
    `Customer ID` VARCHAR(20),
    `Customer Name` VARCHAR(100),
    Segment VARCHAR(50),
    Country VARCHAR(50),
    City VARCHAR(50),
    State VARCHAR(50),
    `Postal Code` VARCHAR(20),
    Region VARCHAR(50),
    `Product ID` VARCHAR(30),
    Category VARCHAR(50),
    `Sub-Category` VARCHAR(50),
    `Product Name` VARCHAR(255),
    Sales DECIMAL(10,2),
    Quantity INT,
    Discount DECIMAL(5,2),
    Profit DECIMAL(10,4)
);

SELECT * FROM superstore
LIMIT 5;

/*=======================================================================
                         SECTION 1: BASIC SQL QUERIES
=======================================================================*/

 -- 1. View all records
SELECT * FROM superstore;

-- 2. Count total records
SELECT COUNT(*) AS Total_Records FROM superstore;

-- 3. Unique Categories
SELECT DISTINCT Category FROM superstore;

-- 4. Unique Regions
SELECT DISTINCT Region FROM superstore;

-- 5. Unique Segments
SELECT DISTINCT Segment FROM superstore;

-- 6. Unique Ship Modes
SELECT DISTINCT `Ship Mode` FROM superstore;

-- 7. Unique States
SELECT DISTINCT State FROM superstore;

-- 8. Table Structure
DESCRIBE superstore;

/*=======================================================================
                         SECTION 2: FILTERING (WHERE)
=======================================================================*/
 -- 9. Technology orders
SELECT * FROM superstore
WHERE Category='Technology';

-- 10. West Region Orders
SELECT * FROM superstore
WHERE Region='West';

-- 11. Sales >1000
SELECT * FROM superstore
WHERE Sales>1000;

-- 12. Loss Making Orders
SELECT * FROM superstore
WHERE Profit<0;

-- 13. Discount >20%
SELECT * FROM superstore
WHERE Discount>0.20;

-- 14. Consumer Segment
SELECT * FROM superstore
WHERE Segment='Consumer';

-- 15. California Orders
SELECT * FROM superstore
WHERE State='California';

-- 16. Quantity >=5
SELECT * FROM superstore
WHERE Quantity>=5;

/*=======================================================================
                     SECTION 3: AGGREGATE FUNCTIONS
=======================================================================*/
-- 17. Total Sales
SELECT SUM(Sales) AS Total_Sales FROM superstore;

-- 18. Total Profit
SELECT SUM(Profit) AS Total_Profit FROM superstore;

-- 19. Total Quantity
SELECT SUM(Quantity) AS Total_Quantity FROM superstore;

-- 20. Average Sales
SELECT AVG(Sales) AS Average_Sales FROM superstore;

-- 21. Average Profit
SELECT AVG(Profit) AS Average_Profit FROM superstore;

-- 22. Maximum Sales
SELECT MAX(Sales) AS Maximum_Sales FROM superstore;

-- 23. Minimum Profit
SELECT MIN(Profit) AS Biggest_Loss FROM superstore;

/*=======================================================================
                          SECTION 4: GROUP BY
=======================================================================*/
-- 24. Sales by Region
SELECT Region,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Region
ORDER BY Total_Sales DESC;

-- 25. Profit by Region
SELECT Region,
SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Region
ORDER BY Total_Profit DESC;

-- 26. Sales by Category
SELECT Category,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Category
ORDER BY Total_Sales DESC;

-- 27. Profit by Category
SELECT Category,
SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Category
ORDER BY Total_Profit DESC;

-- 28. Sales by Segment
SELECT Segment,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Segment
ORDER BY Total_Sales DESC;

-- 29. Orders by Ship Mode
SELECT `Ship Mode`,
COUNT(*) AS Total_Orders
FROM superstore
GROUP BY `Ship Mode`;

-- 30. Quantity by Category
SELECT Category,
SUM(Quantity) AS Total_Quantity
FROM superstore
GROUP BY Category;

-- 31. Average Discount by Category
SELECT Category,
AVG(Discount) AS Avg_Discount
FROM superstore
GROUP BY Category;

/*=======================================================================
                          SECTION 5: HAVING
=======================================================================*/
-- 32. Categories with Sales >500000
SELECT Category,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Category
HAVING Total_Sales>500000;

-- 33. Regions with Profit >50000
SELECT Region,
SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Region
HAVING Total_Profit>50000;

-- 34. Customers with Sales >5000
SELECT `Customer Name`,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY `Customer Name`
HAVING Total_Sales>5000
ORDER BY Total_Sales DESC;

/*=======================================================================
                    SECTION 6: BUSINESS ANALYSIS
=======================================================================*/
-- 35. Top 10 Products by Sales
SELECT `Product Name`,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY `Product Name`
ORDER BY Total_Sales DESC
LIMIT 10;

-- 36. Top 10 Customers
SELECT `Customer Name`,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY `Customer Name`
ORDER BY Total_Sales DESC
LIMIT 10;

-- 37. Top 10 States
SELECT State,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY State
ORDER BY Total_Sales DESC
LIMIT 10;

-- 38. Most Profitable Sub-Category
SELECT `Sub-Category`,
SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY `Sub-Category`
ORDER BY Total_Profit DESC;

-- 39. Loss Making Products
SELECT `Product Name`,
SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY `Product Name`
HAVING Total_Profit<0
ORDER BY Total_Profit;

/*=======================================================================
                      SECTION 7: DATE FUNCTIONS
=======================================================================*/
ALTER TABLE superstore
ADD COLUMN Order_Date_New DATE;

SET SQL_SAFE_UPDATES = 0;

UPDATE superstore
SET Order_Date_New =
CASE
    WHEN `Order Date` LIKE '%/%'
        THEN STR_TO_DATE(`Order Date`, '%m/%d/%Y')
    WHEN `Order Date` LIKE '%-%'
        THEN STR_TO_DATE(`Order Date`, '%m-%d-%Y')
END;

SET SQL_SAFE_UPDATES = 1;

-- 40. Monthly Sales
SELECT MONTHNAME(Order_Date_New) AS Month,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY MONTH(Order_Date_New), MONTHNAME(Order_Date_New)
ORDER BY MONTH(Order_Date_New);

-- 41. Yearly Sales
SELECT YEAR(Order_Date_New) AS Year,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY YEAR(Order_Date_New);

-- 42. Monthly Orders
SELECT MONTHNAME(Order_Date_New) AS Month,
COUNT(*) AS Orders
FROM superstore
GROUP BY MONTH(Order_Date_New), MONTHNAME(Order_Date_New)
ORDER BY MONTH(Order_Date_New);

/*=======================================================================
                       SECTION 8: CASE STATEMENTS
=======================================================================*/
-- 43. Sales Category
SELECT `Order ID`,
Sales,
CASE
WHEN Sales>=1000 THEN 'High Sales'
WHEN Sales>=500 THEN 'Medium Sales'
ELSE 'Low Sales'
END AS Sales_Category
FROM superstore;

-- 44. Profit Status
SELECT `Order ID`,
Profit,
CASE
WHEN Profit>0 THEN 'Profit'
ELSE 'Loss'
END AS Profit_Status
FROM superstore;

-- 45. Top 5 Most Profitable Products
SELECT `Product Name`,
SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY `Product Name`
ORDER BY Total_Profit DESC
LIMIT 5;