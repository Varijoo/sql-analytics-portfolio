USE SQLBook
--Find distance between 

SELECT zc.*, latitude - 39.8 as difflat, longitude - (-98.6) as difflong,latitude*PI()/180 as latrad, 39.8*PI()/180 as centerlatrad
	FROM zipcensus zc

--Top 10 Nearest Zipcodes of (39.8, -98.96)

SELECT TOP 10 zcta5, stab, totpop, latitude, longitude, disteuc
	FROM (SELECT zc.*,
			(CASE WHEN latitude > 39.8
				THEN SQRT(SQUARE(difflat*69) + SQUARE(difflong*COS(latrad)*69))
				ELSE SQRT(SQUARE(difflat*69) + SQUARE(difflong*COS(centerlatrad)*69))
			END) as disteuc
			FROM (SELECT zc.*, latitude - 39.8 as difflat, longitude - (-98.6) as difflong,RADIANS(latitude) as latrad, RADIANS(39.8) as centerlatrad
                  FROM zipcensus zc)zc)zc
ORDER BY disteuc


-- Accurate method using  arc cosine calculation - Haversine formula for calculating the great-circle distance between two points on the Earth's surface

SELECT TOP 10 zcta5, stab, totpop, latitude, longitude, disteuc, distcirc
	FROM (SELECT zc.*,
			(CASE WHEN latitude > 39.8
				THEN SQRT(SQUARE(difflat*69) + SQUARE(difflong*COS(latrad)*69))
				ELSE SQRT(SQUARE(difflat*69) + SQUARE(difflong*COS(centerlatrad)*69))
			END) as disteuc,
	       ACOS(COS(centerlatrad)*COS(latrad)*COS(centerlongrad - longrad) +
                SIN(centerlatrad)*SIN(latrad))*radius as distcirc --Haversine formula
		   FROM (SELECT zc.*, latitude - 39.8 as difflat, longitude - (-98.6) as difflong,RADIANS(latitude) as latrad, RADIANS(39.8) as centerlatrad, 
					RADIANS(longitude) as longrad,RADIANS(-98.6) as centerlongrad,3949.9 as radius
					FROM zipcensus zc)zc)zc
ORDER BY disteuc