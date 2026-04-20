USE SQLBook

/* Selects zipcode and create new column by extracting the first 3 char of zipcode*/
SELECT zc.zcta5, LEFT(zc.zcta5, 3) as scf
FROM ZipCensus zc
ORDER BY zc.zcta5

/* filter the table ZipCensus with State code 'MN' , 
selects zipcode and create new column by extracting the first 3 char of zipcode, then order the table by column 1 */
SELECT zc.zcta5, LEFT(zc.zcta5, 3) as scf
FROM ZipCensus zc
WHERE stab = 'MN'
ORDER BY 1

/* Creates summary for entire table - returns count of all Zipcode and
save the value in column numzip(returns just 1 value)*/
SELECT COUNT(*) as numzip		
FROM ZipCensus zc		

/* Creates summary for entire table by state  - returns a column stab and new column 'numzip' that provides the number of zipcodes 
in every state and  and order by  'numzip' in descending order */
SELECT stab, COUNT(*) as numzip		
FROM ZipCensus zc		
GROUP BY stab		
ORDER BY numzip DESC

/*Extract only first 3 char for the zip code 
and append numscf that gives the count of distinct first3 char by state code 
and result will be ordered by state code*/

SELECT zc.stab, COUNT(DISTINCT LEFT(zc.zcta5, 3)) as numscf		
FROM ZipCensus zc		
GROUP BY zc.stab		
ORDER BY zc.stab

/*Extract only first 3 char for the zip code and how many zipcodes have same/identical first 3 char*/

WITH ZipCensusCTE AS (
    SELECT zc.stab, LEFT(zc.zcta5, 3) as scf
    FROM ZipCensus zc
)

SELECT stab, scf, COUNT(*) as identical_numscf_count
FROM ZipCensusCTE
GROUP BY stab, scf
ORDER BY identical_numscf_count;

WITH ZipCensusextract AS (
    SELECT zc.stab, LEFT(zc.zcta5, 3) as scf
    FROM ZipCensus zc
)

SELECT stab, scf
FROM ZipCensusextract
WHERE stab = 'CA' AND scf ='918';

SELECT stab,zcta5
FROM ZipCensus
WHERE zcta5 like '918%'

-- Having to extract the data from the table filtered on grouping 

/*Extract only first 3 char for the zip code and append numscf that gives the count of distinct first3 char by state code 
and filters with numscf new summary column created on grouping */

SELECT zc.stab, COUNT(DISTINCT LEFT(zc.zcta5, 3)) as numscf
FROM ZipCensus zc
GROUP BY zc.stab
HAVING COUNT(DISTINCT LEFT(zc.zcta5, 3)) > 25;



