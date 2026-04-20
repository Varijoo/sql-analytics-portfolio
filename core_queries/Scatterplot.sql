--solar and non solar households
SELECT zcta5, longitude,
       (CASE WHEN hhfsolar = 0 THEN latitude END) as nosolarlat,
       (CASE WHEN hhfsolar > 0 THEN latitude END) as solarlat
FROM ZipCensus
WHERE latitude BETWEEN 20 and 50 AND
Longitude Between -135 and -65

SELECT TOP 10 stab, COUNT(*) as numzips, SUM(tothhs) as NumHHs,
       SUM(CASE WHEN hhfsolar > 0 THEN 1.0 END)/COUNT(*) as propzips,
       SUM(hhfsolar * 1.0) / SUM(tothhs)as prophhu
FROM ZipCensus zc
GROUP BY stab
ORDER BY prophhu DESC

