--Calculate counts of orders, customers, and households
SELECT COUNT(*) as numorders, COUNT(DISTINCT c.CustomerId) as numcusts,
COUNT(DISTINCT c.HouseholdId) as numhh
FROM Orders o LEFT OUTER JOIN
Customers c
ON o.CustomerId = c.CustomerId



-- How Many Customers are in a Household?
SELECT numinhousehold, COUNT(*) as numhh
FROM (SELECT HouseholdId, COUNT(*) as numinhousehold
FROM Customers c
GROUP BY HouseholdId) h
GROUP BY numinhousehold
ORDER BY numinhousehold;

-- Average Size of households ( number of customer per hh)

SELECT COUNT(*) * 1.0 / COUNT(DISTINCT HouseholdId)
FROM Customers c

-- How Many Genders in a Household?
SELECT Gender, COUNT(*) as numcusts, MIN(CustomerId) as, MAX(CustomerId)
FROM Customers
GROUP BY Gender
ORDER BY numcusts DESC

-- Understanding Genders in a Household - alternative method
SELECT numcustomers, COUNT(*) as numhh,
SUM(CASE WHEN numgenders = 1 THEN 1 ELSE 0 END) as gen1,
SUM(CASE WHEN numgenders = 2 THEN 1 ELSE 0 END) as gen2,
SUM(CASE WHEN numgenders = 3 THEN 1 ELSE 0 END) as gen3
FROM
(SELECT HouseholdId, COUNT(*) as numcustomers,
COUNT(DISTINCT Gender) as numgenders
FROM Customers c
GROUP BY HouseholdId) hh
GROUP BY numcustomers
ORDER BY numcustomers

select * from Customers;

-- Investigate the FirstName Instead of the Count
SELECT HouseholdId, MIN(Firstname) as MIN_FN, MAX(Firstname) as Max_FN
FROM Customers c
GROUP BY HouseholdId
HAVING MIN(Firstname) <> MAX(Firstname) AND MIN(Gender) = MAX(Gender)
ORDER BY MIN_FN DESC;



