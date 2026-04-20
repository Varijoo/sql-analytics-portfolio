use SQLBook


/*Q1:Q1. Create a query for daily distribution (Day of the week) of sum of TotalPrice on BillDate. Create the
appropriate chart in Excel. */ 


SELECT DATENAME(dw, BillDate) AS DayOfWeek, 
       SUM(TotalPrice) AS TotalPriceSum
FROM  OrderLines
GROUP BY DATENAME(dw, BillDate)
ORDER BY TotalPriceSum DESC;

/* Q2. Create a query to show yearly distribution of number of subscribers by the start date for each of the four
channels for the years 2004 and later. Your SQL query result should be in the following format.
Create the appropriate chart in Excel */ 

SELECT YEAR(StartDate) AS Year,
       SUM(CASE WHEN Channel = 'Chain' THEN 1 ELSE 0 END) AS Chain,
       SUM(CASE WHEN Channel = 'Dealer' THEN 1 ELSE 0 END) AS Dealer,
       SUM(CASE WHEN Channel = 'Mail' THEN 1 ELSE 0 END) AS Mail,
       SUM(CASE WHEN Channel = 'Store' THEN 1 ELSE 0 END) AS Store
FROM Subscribers
WHERE StartDate >= '2004-01-01'
	AND StopDate IS NULL 
	AND StopType IS Null
GROUP BY YEAR(StartDate)
ORDER BY Year;

/* Q3 : Create a query to show yearly distribution of number of subscribers by stop date for each of the four
channels. Combine the result with the result of Q2. in Excel and clean up data so that the final output looks like
this. Create the appropriate chart in Excel. */

SELECT YEAR(StopDate) AS Year,
       SUM(CASE WHEN Channel = 'Chain'  THEN 1 ELSE 0 END) AS Start_Chain,
       SUM(CASE WHEN Channel = 'Dealer'  THEN 1 ELSE 0 END) AS Start_Dealer,
	   SUM(CASE WHEN Channel = 'Mail'  THEN 1 ELSE 0 END) AS Start_Mail,
       SUM(CASE WHEN Channel = 'Store'  THEN 1 ELSE 0 END) AS Start_Store,
	   SUM(CASE WHEN Channel = 'Chain'  THEN 1 ELSE 0 END) AS Stop_Chain,
       SUM(CASE WHEN Channel = 'Dealer'  THEN 1 ELSE 0 END) AS Stop_Dealer,
	   SUM(CASE WHEN Channel = 'Mail'  THEN 1 ELSE 0 END) AS Stop_Mail,
       SUM(CASE WHEN Channel = 'Store' THEN 1 ELSE 0 END) AS Stop_Store
FROM Subscribers
WHERE StartDate >= '2004-01-01' AND StopDate IS NOT NULL 
GROUP BY YEAR(StopDate)
ORDER BY year(StopDate)

/*Q4. Create a query for the monthly rate plan to show the number of subscribers in each plan. Make sure you only count the active subscribers.*/ 

SELECT DATENAME(MONTH,StartDate) AS Month,
       SUM(CASE WHEN RatePlan = 'Top' THEN 1 ELSE 0 END) AS Topmost,
       SUM(CASE WHEN RatePlan = 'Middle' THEN 1 ELSE 0 END) AS Middle,
       SUM(CASE WHEN RatePlan = 'Bottom' THEN 1 ELSE 0 END) AS Bottom
FROM Subscribers
WHERE StartDate >= '2004-01-01'
    AND StopDate IS NULL
GROUP BY DATENAME(MONTH,StartDate)

/* Q5 Write a query to show the tenure (in terms of years) and total monthly fee for subscribers who have
stopped subscription. Create the appropriate chart in Excel.  */ 

SELECT 
    DATEDIFF(MONTH, StartDate, StopDate) / 12 AS TenureYears,
    SUM(MonthlyFee) AS TotalMonthlyFee
FROM 
    Subscribers
WHERE 
    StartDate >= '2004-01-01'  
    AND StopDate IS NOT NULL 
GROUP BY 
    DATEDIFF(MONTH, StartDate, StopDate) / 12;
	