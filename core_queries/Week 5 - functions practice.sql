USE HRDB

--String
--Remove space from leading and ending parts of Postal_code and find the length of Postal_code from locations table
SELECT Postal_code, LEN(TRIM(Postal_code)) AS PostalCodeLength
FROM locations;

--Remove scape from Postal_code and find the length of Postal_code from locations table

SELECT Postal_code, LEN(REPLACE(Postal_code, ' ', '')) AS PostalCodeLength
FROM locations;

--Concatenate First_name  and Last_name in dependents table to create Name column
SELECT employee_id,first_name,last_name,CONCAT(First_name, ' ', Last_name) AS Name
FROM Dependents;

--Get the ASCII code of Country_id
SELECT country_id, 
	   ASCII(country_id) AS ASCII_Code
FROM locations

--Numeric
--Round off the Min, Max salary to integer in jobs table 
SELECT job_id,
       CEILING(Min_salary) AS RoundedMinSalary,
       CEILING(Max_salary) AS RoundedMaxSalary
FROM jobs;

--Date/Time
--Extract the year from hire_date and create a hire_year column
SELECT employee_id,YEAR(hire_date) AS HireYear
FROM employees

--Create query to  get current date 
SELECT GETDATE() AS CurrentDate;

--Determine the employee's experience with the company to date.

SELECT employee_id, hire_date,
       (DATEDIFF(year, hire_date, GETDATE())) AS YearsOfExperience
FROM employees;

SELECT employee_id, hire_date,
       (DATEDIFF(DAY, hire_date, GETDATE())/365) AS YearsOfExperience
FROM employees;

--Aggregate function
--Get the distribution of average of employees by job id 
SELECT Job_id, CEILING(AVG(Salary)) AS AverageSalary
FROM Employees
GROUP BY Job_id
ORDER BY AverageSalary DESC;

--How many countries does the company operate several locations in?
SELECT COUNT(*) AS 'Num Of countries with multiple operating Locations'
FROM (
    SELECT Country_id
    FROM Locations
    GROUP BY Country_id
    HAVING COUNT(Location_id) > 1
) AS locationCount;

--Find the Job_id , job lowest salary  earning employee
SELECT TOP 1 j.Job_title, MIN(e.Salary) AS MinSalary
FROM Employees e
JOIN Jobs j ON e.Job_id = j.Job_id
GROUP BY j.Job_title
ORDER BY MinSalary ASC;


