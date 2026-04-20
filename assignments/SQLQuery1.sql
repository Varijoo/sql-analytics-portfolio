Use SQLBook

/*Q1: Write a query to display the customer’s name, gender, corresponding zip code, longitude, and latitude
and sort by customer’s name. (5 Marks)
Make sure your query removes all the rows that have blank in the first name column. Copy and paste the
results in Excel and draw a scatter plot for the customers locations. This map is for continental United
States. (Hint: Limit the latitude & longitude to continental US)*/
SELECT 
    c.FirstName AS CustomerName,
    c.Gender,
    z.zcta5 AS ZipCode,
    z.Longitude,
    z.Latitude
FROM 
    Customers c
JOIN 
    Orders o ON c.CustomerId = o.CustomerId
JOIN 
    ZipCensus z ON o.ZipCode = z.zcta5
where c.FirstName<>''
ORDER BY 
    c.FirstName;



/*Q2:Write a query to display the yearly distribution of number of orders (year>2010). With the results
create a corresponding line chart in Excel. (4 Marks)*/

SELECT 
    YEAR(OrderDate) AS OrderYear,
    COUNT(*) AS NumOrders
FROM 
    Orders
WHERE 
    YEAR(OrderDate) > 2010
GROUP BY 
    YEAR(OrderDate)
ORDER BY 
    OrderYear;



/* Q3. Write a query to display the yearly distribution of number of orders (year>2010) and sum of number of units. With the results create a clustered column chart in Excel. */ 

SELECT 
    YEAR(o.OrderDate) AS OrderYear,
    COUNT(*) AS NumOrders,
    SUM(o.NumUnits) AS TotalUnits
FROM 
    Orders o
WHERE 
    YEAR(o.OrderDate) > 2010
GROUP BY 
    YEAR(o.OrderDate)
ORDER BY 
    OrderYear;


/*Q4. Write a query to display the distribution of gender (female and male) by years in Order (year>2010). With the results create a line chart and a stacked column in Excel.*/ 

SELECT 
    YEAR(o.OrderDate) AS OrderYear,
    SUM(CASE WHEN c.Gender = 'F' THEN 1 ELSE 0 END) AS FemaleCount,
    SUM(CASE WHEN c.Gender = 'M' THEN 1 ELSE 0 END) AS MaleCount
FROM 
    Orders o
JOIN 
    Customers c ON o.CustomerId = c.CustomerId
WHERE 
    YEAR(o.OrderDate) > 2010
GROUP BY 
    YEAR(o.OrderDate)
ORDER BY 
    OrderYear;


/*Q5. Write a query for displaying the longitude, latitude, total populations of 20 zipcode areas that has the highest total population (totpop). With the results, create a bubble chart in Excel. This map is for continental United States.*/

SELECT TOP 20
    z.Longitude,
    z.Latitude,
    z.TotPop AS TotalPopulation
FROM 
    ZipCensus z
ORDER BY 
    z.TotPop DESC;


/*Q6. Write a query for showing the zipcodes that in the Orders table but not in the Zipcensus table and count of its occurrence */

SELECT 
    o.ZipCode,
    COUNT(*) AS Occurrences
FROM 
    Orders o
LEFT JOIN 
    Zipcensus z ON o.ZipCode = z.zcta5
GROUP BY 
    o.ZipCode;