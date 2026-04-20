/*Q1. Write a query to show the total number of customers where gender is M or F, and first name is not an
initial, i.e., have more than 2 letters. (5)*/

SELECT COUNT(*) AS total_customers
FROM customers
WHERE (gender = 'M' OR gender = 'F') AND len (firstName) > 2;

/* Q2. Write a query to perform Recency calculation for the state of NY. And plot the corresponding chart in Excel.
We are interested in dates before January 01, 2016. Make sure you have the four breakpoints indicated on the
spreadsheet and also on the chart */ 

SELECT
  CustomerID,
  MAX(OrderDate) AS LastOrderDate,
  CASE	
	WHEN DATEDIFF(DAY, MAX(OrderDate), '2016-01-01') < 100 THEN 1
	WHEN DATEDIFF(DAY, MAX(OrderDate), '2016-01-01') < 500 THEN 2
	WHEN DATEDIFF(DAY, MAX(OrderDate), '2016-01-01') < 1000 THEN 3
	ELSE 4
	END AS RECENCY_Rating,
  DATEDIFF(DAY, MAX(OrderDate), '2016-01-01') AS recency
FROM
  orders
WHERE
  state = 'NY'
AND CustomerId <> 0
AND OrderDate < '2016-01-01'
GROUP BY
  CustomerID;



/* Q3. Write a query to perform Frequency calculation for the state of NY. And plot the corresponding charts in
Excel. We are interested in dates before January 01, 2016. Make sure you have the four breakpoints indicated
on the spreadsheet and also on the chart.  */ 

SELECT 
    CustomerID,
    DATEDIFF(day, MIN(OrderDate), '2016-01-01') / COUNT(OrderID) AS Frequency,
    CASE
        WHEN DATEDIFF(day, MIN(OrderDate), '2016-01-01') / COUNT(OrderID) <= 500 THEN '1'
        WHEN DATEDIFF(day, MIN(OrderDate), '2016-01-01') / COUNT(OrderID) > 500 AND DATEDIFF(day, MIN(OrderDate), '2016-01-01') / COUNT(OrderID) <= 1000 THEN '2'
        WHEN DATEDIFF(day, MIN(OrderDate), '2016-01-01') / COUNT(OrderID) > 1000 THEN '3'
        ELSE '4'
    END AS FrequencyBand
FROM Orders
WHERE State = 'NY' AND OrderDate < '2016-01-01'
GROUP BY CustomerID;



/* Q4. Write a query to perform Monetary calculation for the state of NY. And plot the corresponding charts in
Excel. We are interested in dates before January 01, 2016. Make sure you have the four breakpoints indicated
on the spreadsheet and also on the chart */ 

SELECT
 CustomerID,
 SUM(TotalPrice) AS Monetary,
 CASE
 WHEN SUM(TotalPrice) < 500 THEN 1
 WHEN SUM(TotalPrice) < 1000 THEN 2
 WHEN SUM(TotalPrice) < 1500 THEN 3
 ELSE 4
 END AS mbin
FROM
 Orders
WHERE
 State = 'NY'
 AND OrderDate < '2016-01-01'
GROUP BY
 CustomerID;


/* Q5. Write a query to get RFM Score for each customer. Get the number of customers that belong to each RFM
score after creating an RFM score. Determine your potential customer segment and get the count of potential
customers describe the selection criteria you applied and add visualization to represent the distribution of
customer by RFM Score */  

Select recbin * 100 + freqbin * 10 + monbin as rfm, count(*) as numcusts from
(SELECT CustomerID, (CASE WHEN r <= 402 THEN 1 WHEN r <= 746 THEN 2
 WHEN r <= 1400 THEN 3 WHEN r <= 1821 THEN 4
 ELSE 5 END) as recbin,
 (CASE WHEN f <= 402 THEN 1 WHEN f <= 746 THEN 2
 WHEN f <= 1400 THEN 3 WHEN f <= 1821 THEN 4
 ELSE 5 END) as freqbin,
 (CASE WHEN m >= 55 THEN 1 WHEN m >= 28 THEN 2
 WHEN m >= 20 THEN 3 WHEN m >= 13 THEN 4
 ELSE 5 END) as monbin
 FROM (SELECT CustomerID,
 DATEDIFF(day, MAX(o.OrderDate), '2016-01-01') AS r,
 DATEDIFF(day, MIN(o.OrderDate), '2016-01-01') / COUNT(DISTINCT
o.OrderId) AS f,
 SUM(o.TotalPrice) AS m
FROM orders o
GROUP BY o.CustomerId) a ) b
GROUP BY recbin * 100 + freqbin * 10 + monbin
ORDER BY rfm


