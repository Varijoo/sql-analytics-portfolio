
/* Name : Vaibhav Arora
Student ID:  W0851960 */


use SQLBook

/*Question1
a) Write a SQL Query to filter the top 100 highly populated zipcodes of state “CA”. Get the
Latitude, longitude, zipcode and state in result and order the result by population.
b) Copy the results of above to excel in same order. Convert the latitude and longitude of
the above in DMS format using Excel. 
c) Plot the coordinates with 3d maps. 
*/ 

 select top 100 
 latitude, longitude,zcta5 , stab
from ZipCensus
where Stab = 'CA'
order by TotPop desc



/*Question 2
a) Write a query to create a naming variable column to identify the latitude and longitude
having more senior population. (Senior population age: > 60 Yrs.) (6 Mark)
b) Copy the required columns to excel. Plot the zipcodes using scatter and differentiate the
zip codes with higher senior population. (4 Mark)
Note:
o Write an inner query to get the sum population below 60 and above 60.
o Then create the naming variable columns to get latitudes of POP>60 and POP<60
using case when. */

SELECT zcta5, Longitude,
    CASE WHEN age_above_60 > age_below_60 THEN 'Senior-Population' ELSE 'Non-Senior-Population' 
    END AS PopulationCategory,
    CASE WHEN age_above_60 > age_below_60 THEN Latitude end as SENIORLatitude,
    CASE WHEN age_above_60 < age_below_60 THEN Latitude end as NONSENIORLatitude
FROM (
    SELECT zcta5, Latitude, Longitude,
        SUM(Age0_4 + Age5_9 + Age10_14 + Age15_19 + Age20_24 + Age25_34 + Age35_44 + Age45_54 + Age55_59) AS age_below_60,
        SUM(Age60_64 + Age65_74 + Age75_84 + Over85) AS age_above_60 FROM zipCensus
    GROUP BY zcta5, Latitude, Longitude
) AS populationSummary;




