USE SQLBook

SELECT * FROM SUBSCRIBERS


--Basic Case Statements with GroupBy
SELECT Market, 
SUM(CASE WHEN RatePlan = 'Top' THEN 1 ELSE 0 END) AS 'Top Plan'  ,
SUM(CASE WHEN RatePlan = 'Bottom' THEN 1 ELSE 0 END) AS 'Bottom Plan',
SUM(CASE WHEN RatePlan = 'Middle' THEN 1 ELSE 0 END) AS 'Middle Plan',
COUNT (*) AS 'Count'
FROM Subscribers
GROUP BY Market
Order BY Market


SELECT Channel, 
SUM(CASE WHEN RatePlan = 'Top' THEN 1 ELSE 0 END) AS 'Top Plan'  ,
SUM(CASE WHEN RatePlan = 'Bottom' THEN 1 ELSE 0 END) AS 'Bottom Plan',
SUM(CASE WHEN RatePlan = 'Middle' THEN 1 ELSE 0 END) AS 'Middle Plan',
COUNT (*) AS 'Count'
FROM Subscribers
GROUP BY Channel
ORDER BY Channel


--Group By Clause
SELECT Market,  SUM(MonthlyFee) AS 'Total Monthly Fee'
FROM Subscribers
GROUP BY Market

--Window Function

SELECT Market,MonthlyFee,
       SUM(MonthlyFee) OVER (PARTITION BY  Market) AS 'Total Monthly Fee'
FROM Subscribers
ORDER BY Market

--Use of CTE
WITH MarketAndMonthlyFee AS (
    SELECT Market, MonthlyFee
    FROM Subscribers)
SELECT
    AVG(MonthlyFee) AS "Average Monthly Fee"
FROM MarketAndMonthlyFee;

WITH MarketAndMonthlyFee AS (
    SELECT Market, MonthlyFee
    FROM Subscribers)
SELECT
    SUM(MonthlyFee) AS "SUM Monthly Fee"
FROM MarketAndMonthlyFee;

--Use of Subquery and CTE
--Subquery
SELECT zc.stab,
SUM(is_pop_more_10000) as num_more_10000,
SUM(is_pop_less_10000) as num_less_10000,
SUM(is_pop_more_10000*totpop) as pop_more_10000,
SUM(is_pop_less_10000*totpop) as pop_less_10000,
SUM(totpop) AS 'Total Population'
FROM (SELECT zc.*,
(CASE WHEN totpop >= 10000 THEN 1 ELSE 0 END) as is_pop_more_10000,
(CASE WHEN totpop < 10000 THEN 1 ELSE 0 END) as is_pop_less_10000
FROM zipcensus zc
) zc
GROUP BY zc.stab

--CTE
WITH zc as 
( SELECT zc.*, (CASE WHEN totpop >= 10000 THEN 1 ELSE 0 END) as is_pop_more_10000, 
(CASE WHEN totpop < 10000 THEN 1 ELSE 0 END) as is_pop_less_10000 
FROM ZipCensus zc )
 SELECT zc.stab, 
 SUM(is_pop_more_10000) as num_more_10000, 
 SUM(is_pop_less_10000) as num_less_10000, 
 SUM(is_pop_more_10000 * totpop) as pop_more_10000, 
 SUM(is_pop_less_10000 * totpop) as pop_less_10000,
 sum(totpop) as 'Total Population'
 FROM zc 
 GROUP BY zc.stab

 --What is the length of values in the CITY column in the Orders table?

SELECT LEN(City) as length, COUNT(*) as numorders, MIN(City), MAX(City)
FROM Orders o
GROUP BY LEN(City)
ORDER BY length

--How many times do the values in the column have spaces at the beginning or end of the value?
SELECT COUNT(*) as numorders
FROM orders
WHERE city IS NOT NULL AND LEN(city) <> LEN(LTRIM(RTRIM(city)))

--Handling upper and lower case in strings
SELECT 
SUM(CASE WHEN city = UPPER(city) THEN 1 ELSE 0 END) as uppers,
SUM(CASE WHEN city = LOWER(city) THEN 1 ELSE 0 END) as lowers,
SUM(CASE WHEN city NOT IN (LOWER(city), UPPER(city))
THEN 1 ELSE 0 END) as mixed
FROM ORDERS

--What characters are in the first position of the string?

SELECT left(city, 1) as onechar,
ASCII(left(city, 1)) as asciival,
COUNT(*) as numorders
FROM orders
GROUP BY left(city, 1)
ORDER BY onechar

SELECT city,substring(city, 1,3) as substringchar
FROM orders
GROUP BY city
ORDER BY city DESC

--What are average sales by state and count of orders by state?
SELECT State, AVG(TotalPrice) as avgtotalprice , COUNT(*) as ordercount
FROM Orders 
GROUP BY State 
ORDER BY avgtotalprice DESC


--Which State Has the Most payment done by American Express?
SELECT TOP 1 STATE, COUNT(*) as 'Number of AE Card Holders' FROM Orders WHERE PaymentType='AE'
GROUP BY STATE 
ORDER BY 'Number of AE Card Holders' DESC

--Percentage of payment by AE in each state?

SELECT State,  COUNT(*) as numorders, 
SUM(CASE WHEN PaymentType = 'AE' THEN 1 ELSE 0 END) as numae,
100*AVG(CASE WHEN PaymentType = 'AE' THEN 1.0 ELSE 0 END) as avgae
FROM Orders o 
GROUP BY State 
ORDER BY numae DESC


SELECT DISTINCT GroupName
FROM Products

--Count of product categories (Ex:The number of distinct values in the column use)

SELECT COUNT(DISTINCT GroupName) AS distinct_values_count
FROM Products

-- Minimum and maximum price od products Full Price

SELECT  MIN(FullPrice) AS min_value, MAX(FullPrice) AS max_value
FROM Products

-- Minimum and maximum price by product category Minimum and maximum values

SELECT Groupname, MIN(FullPrice) AS min_value, MAX(FullPrice) AS max_value
FROM Products
GROUP BY Groupname

-- Most common  product category (Ex:An example of the most common value)
SELECT Groupname, COUNT(*) as frequency_productcategory 
FROM Products
GROUP BY Groupname
ORDER BY frequency_productcategory 

SELECT TOP 1 Groupname, COUNT(*) as frequency_productcategory 
FROM Products
GROUP BY Groupname
ORDER BY frequency_productcategory DESC

-- product category with least num of products (Ex for antimode)
SELECT TOP 1 Groupname, COUNT(*) as frequency_productcategory 
FROM Products
GROUP BY Groupname
ORDER BY frequency_productcategory ASC






