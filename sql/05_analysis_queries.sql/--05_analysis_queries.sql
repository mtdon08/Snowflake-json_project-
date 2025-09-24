USE DATABASE CUSTOMER_DATA;
USE SCHEMA RAW_DATA;

------------------------------------------------------------
-- Load data from RAW_DATA into FLATTEN_DATA
------------------------------------------------------------
INSERT INTO CUSTOMER_DATA.FLATTEN_DATA.CUSTOMER_FLATTEN (
    CUSTOMERID, NAME, EMAIL, REGION, COUNTRY,
    PRODUCTNAME, PRODUCTBRAND, CATEGORY, QUANTITY,
    PRICEPERUNIT, TOTALSALES, PURCHASEMODE, MODEOFPAYMENT, PURCHASEDATE
)
SELECT
    DATA:customerid::INT,
    DATA:name::STRING,
    DATA:email::STRING,
    DATA:region::STRING,
    DATA:country::STRING,
    DATA:productname::STRING,
    DATA:productbrand::STRING,
    DATA:category::STRING,
    DATA:quantity::INT,
    DATA:priceperunit::FLOAT,
    DATA:totalsales::FLOAT,
    DATA:purchasemode::STRING,
    DATA:modeofpayment::STRING,
    DATA:purchasedate::DATE
FROM CUSTOMER_DATA.RAW_DATA.CUSTOMER_RAW;

------------------------------------------------------------
-- 1. Calculate the total sales for each region
------------------------------------------------------------
SELECT REGION, SUM(TOTALSALES) AS TOTAL_SALES
FROM CUSTOMER_DATA.FLATTEN_DATA.CUSTOMER_FLATTEN
WHERE TOTALSALES IS NOT NULL
GROUP BY REGION
ORDER BY TOTAL_SALES DESC;

------------------------------------------------------------
-- 2. Identify the region with the highest total sales
------------------------------------------------------------
SELECT REGION, SUM(TOTALSALES) AS TOTAL_SALES
FROM CUSTOMER_DATA.FLATTEN_DATA.CUSTOMER_FLATTEN
WHERE TOTALSALES IS NOT NULL
GROUP BY REGION
ORDER BY TOTAL_SALES DESC
LIMIT 1;

------------------------------------------------------------
-- 3. Determine the total quantity sold for each product brand
------------------------------------------------------------
SELECT PRODUCTBRAND, SUM(QUANTITY) AS QUANTITY_SOLD
FROM CUSTOMER_DATA.FLATTEN_DATA.CUSTOMER_FLATTEN
WHERE QUANTITY IS NOT NULL
GROUP BY PRODUCTBRAND
ORDER BY QUANTITY_SOLD DESC;

------------------------------------------------------------
-- 4. Find the product with the least quantity sold
------------------------------------------------------------
SELECT PRODUCTNAME, PRODUCTBRAND, SUM(QUANTITY) AS TOTAL_QUANTITY
FROM CUSTOMER_DATA.FLATTEN_DATA.CUSTOMER_FLATTEN
WHERE QUANTITY IS NOT NULL
GROUP BY PRODUCTNAME, PRODUCTBRAND
ORDER BY TOTAL_QUANTITY ASC
LIMIT 1;

------------------------------------------------------------
-- 5. Identify the customer who made the highest purchase
------------------------------------------------------------
SELECT CUSTOMERID, NAME, SUM(TOTALSALES) AS TOTAL_PURCHASE_AMOUNT
FROM CUSTOMER_DATA.FLATTEN_DATA.CUSTOMER_FLATTEN
WHERE TOTALSALES IS NOT NULL
GROUP BY CUSTOMERID, NAME
ORDER BY TOTAL_PURCHASE_AMOUNT DESC
LIMIT 1;

------------------------------------------------------------
-- 6. Locate the product name and brand with the lowest unit price
------------------------------------------------------------
SELECT PRODUCTNAME, PRODUCTBRAND, MIN(PRICEPERUNIT) AS LOWEST_UNIT_PRICE
FROM CUSTOMER_DATA.FLATTEN_DATA.CUSTOMER_FLATTEN
WHERE PRICEPERUNIT IS NOT NULL
GROUP BY PRODUCTNAME, PRODUCTBRAND
ORDER BY LOWEST_UNIT_PRICE ASC
LIMIT 1;

------------------------------------------------------------
-- 7. List the top 5 best-selling products
------------------------------------------------------------
SELECT PRODUCTNAME, PRODUCTBRAND, SUM(TOTALSALES) AS TOTAL_SALES
FROM CUSTOMER_DATA.FLATTEN_DATA.CUSTOMER_FLATTEN
WHERE TOTALSALES IS NOT NULL
GROUP BY PRODUCTNAME, PRODUCTBRAND
ORDER BY TOTAL_SALES DESC
LIMIT 5;

------------------------------------------------------------
-- 8. Identify the 5 countries with the lowest sales
------------------------------------------------------------
SELECT COUNTRY, SUM(TOTALSALES) AS TOTAL_SALES
FROM CUSTOMER_DATA.FLATTEN_DATA.CUSTOMER_FLATTEN
WHERE TOTALSALES IS NOT NULL
GROUP BY COUNTRY
ORDER BY TOTAL_SALES ASC
LIMIT 5;
