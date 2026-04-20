/*.Question 1:
Here is a query for OrderDate and BillDate from Orders and OrderLines tables.
SELECT DATEDIFF(day, o.OrderDate, ol.billDate) as days, COUNT(*) as numol
FROM Orders o JOIN OrderLines ol
ON o.OrderId = ol.OrderId
GROUP BY DATEDIFF(day, o.OrderDate, ol.billDate)
ORDER BY days
Run the query and copy and paste the results in Excel. In Excel, create a cumulative column and a cumulative
percentage column. Create a Scatter with straight lines combo chart for days, numol (on primary vertical axis),
and cumulative percentage (on secondary vertical axis). Horizontal axis should be from 1 to 60 with intervals
of 10. Color both the vertical axis with different colors. Add at least one data label to the chart. Show
percentage on the secondary vertical axis properly. (3 Marks)   */ 

SELECT DATEDIFF(day, o.OrderDate, ol.billDate) as days, COUNT(*) as numol
FROM Orders o JOIN OrderLines ol
ON o.OrderId = ol.OrderId
GROUP BY DATEDIFF(day, o.OrderDate, ol.billDate)
ORDER BY days/*Q2. Write a SQL query to get the weekly distribution for the year 2011 for number of orders, number of
customers (Distinct) and sum of TotalPrice. Use the Orders table to get the distribution. Make sure you group
and order by week. Copy and paste the results in Excel and create an appropriate line chart for sum of
TotalPrice and weeks. I want to see all the weeks in the chart. Format the chart appropriately by adding the
axis titles. Comment on the distribution. (6 Marks)  */
SELECT 
    DATEPART(week, OrderDate) AS WeekNumber,
    COUNT(*) AS NumberOfOrders,
    COUNT(DISTINCT CustomerId) AS NumberOfCustomers,
    SUM(TotalPrice) AS TotalPrice
FROM 
    Orders
WHERE 
    YEAR(OrderDate) = 2011
GROUP BY 
    DATEPART(week, OrderDate)
ORDER BY 
    DATEPART(week, OrderDate);

/*Q3. Write a SQL query to get the daily (day of the year) distribution for the first six months of the year 2012
for number of orders, number of customers (Distinct) and sum of TotalPrice. Use the Orders table to get the
distribution. Make sure you group and order by day of the year. Copy and paste the results in Excel and create
an appropriate line chart for sum of TotalPrice and day of the year. Format the chart appropriately by adding
the axis titles. Comment on the distribution. (6 Marks)   */ 

SELECT 
    DATEPART(dayofyear, OrderDate) AS DayOfYear,
    COUNT(*) AS NumberOfOrders,
    COUNT(DISTINCT CustomerId) AS NumberOfCustomers,
    SUM(TotalPrice) AS TotalPrice
FROM 
    Orders
WHERE 
    YEAR(OrderDate) = 2012
    AND MONTH(OrderDate) <= 6
GROUP BY 
    DATEPART(dayofyear, OrderDate)
ORDER BY 
    DATEPART(dayofyear, OrderDate);

/*Q4. Write a SQL query to give weekly distribution of how many customers started the service in each week for
the years 2004, 2005, and 2006. Use the Subscribers table. (Hint: Use StartDate and Case statements for
grouping). Make sure to use group by and order by week. Copy and paste the results in Excel and create
appropriate line chart which includes lines for all the three years. Format the chart appropriately by adding
the axis titles. Comment on the distribution. (6 Marks)  */

SELECT 
  YEAR(StartDate) AS Year,
  DATEPART(week, StartDate) AS Week,
  COUNT(*) AS NewSubscribers
FROM Subscribers
WHERE YEAR(StartDate) IN (2004, 2005, 2006)
GROUP BY YEAR(StartDate), DATEPART(week, StartDate)
ORDER BY Year, Week;

/*Q5. Write a SQL query to give quarterly distribution of sum of TotalPrice with respect to BillDate. Use the
OrderLines table. Make sure to use group by and order by quarter. Copy and paste the results in Excel and
create clustered column chart and format the chart appropriately. (4 Marks)*/ 

SELECT 
  DATEPART(quarter, BillDate) AS Quarter,
  SUM(TotalPrice) AS TotalSales
FROM OrderLines
GROUP BY DATEPART(quarter, BillDate)
ORDER BY Quarter;
