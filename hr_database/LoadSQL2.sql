--This script will guide you how to bulk Insert data from CSV file

USE Leaders
--CREATE TABLE CEOs
--(
--    company varchar(30) NOT NULL,
--	continent varchar(30) NOT NULL,
--	ceo varchar(30) NOT NULL
	
--)
--GO
--BULK INSERT CEOs
--FROM 'C:\Users\Happy\Downloads\LeadersData\LeadersData\ceos.csv' --Change this location as  appropriate for you
--WITH
--(
--    FIRSTROW = 2,
--	FIELDTERMINATOR = ',',
--    ROWTERMINATOR = '\n'

--)
--GO

--SELECT * FROM CEOs
----drop table CEOs

--CREATE TABLE CTOs
--(
--    company varchar(30) NOT NULL,
--	continent varchar(30) NOT NULL,
--	cto varchar(30) NOT NULL
	
--)
--GO
--BULK INSERT CTOs
--FROM 'C:\Users\Happy\Downloads\LeadersData\LeadersData\ctos.csv' --Change this location as  appropriate for you
--WITH
--(
--    FIRSTROW = 2,
--	FIELDTERMINATOR = ',',
--    ROWTERMINATOR = '\n'

--)
--GO
--SELECT * FROM CTOs
----drop table CTOs

--CREATE TABLE Presidents
--(
--    company varchar(30) NOT NULL,
--	continent varchar(30) NOT NULL,
--	president varchar(30) NOT NULL
	
--)
--GO
--BULK INSERT Presidents
--FROM 'C:\Users\Happy\Downloads\LeadersData\LeadersData\presidents.csv' --Change this location as  appropriate for you
--WITH
--(
--    FIRSTROW = 2,
--	FIELDTERMINATOR = ',',
--    ROWTERMINATOR = '\n'

--)
--GO
--SELECT * FROM Presidents
----drop table Presidents

--CREATE TABLE Companies
--(
--    company varchar(30) NOT NULL,
--	continent varchar(30) NOT NULL, 
--	est_year int,
		
--)
--GO
--BULK INSERT Companies
--FROM 'C:\Users\Happy\Downloads\LeadersData\LeadersData\companies.csv' --Change this location as  appropriate for you
--WITH
--(
--    FIRSTROW = 2,
--	FIELDTERMINATOR = ',',
--    ROWTERMINATOR = '\n'

--)
--GO
--SELECT * FROM Companies
----drop table Companies




--1-----
select c.company , c.continent from Companies c
where est_year<1900

--2----
select * from Presidents
where continent = 'South America' 

--3------
select continent  from Companies
where continent like 'A%'

--4------
select continent, count(*) as count_of_comapny from Companies
where est_year > 1950
Group by continent

---5-------
WITH CTE AS (
  SELECT Continent, MIN(est_year) AS Est_Year FROM Companies
  GROUP BY Continent
)
SELECT c.Company, c.Continent, c.est_year FROM Companies c
JOIN CTE ON (CTE.Continent = c.Continent AND est_year = c.est_year);


---6--------
select sum (case when est_year <1800 then 1 else 0 end) as before_1800,
       sum(case when est_year >1800 then 1 else 0 end) as after_1800
	   from Companies;


