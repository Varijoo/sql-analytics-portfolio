

--RFM - Demo

SELECT Max(last_order) FROM rfm; -- Max last_order - earliest date


--Identify R,F,M from given data
SELECT CustomerID, DATEDIFF(day,last_order,'2023-01-07' )  as r,							
                   qtt_order as f,							
                    total_spent as m							
FROM rfm


--RFM Value Calculation 

SELECT CustomerID, (CASE WHEN r <=  119 THEN 1 WHEN r <= 183 THEN 2							
                   WHEN r <= 250 THEN 3 WHEN r <= 304 THEN 4							
                   ELSE 5 END) as recbin,							
             (CASE WHEN f <= 20 THEN 1 WHEN f <= 41 THEN 2							
                   WHEN f <= 72 THEN 3 WHEN f <= 147 THEN 4							
                   ELSE 5 END) as freqbin,							
             (CASE WHEN m >= 348813 THEN 1 WHEN m >= 181569 THEN 2							
                   WHEN m >= 105961 THEN 3 WHEN m >= 50013 THEN 4							
                   ELSE 5 END) as monbin							
      FROM (SELECT CustomerID, 
				   DATEDIFF(day,last_order,'2023-01-07' )  as r,							
                   qtt_order as f,							
                   total_spent as m							
			FROM rfm) a 

-- RFM Score Calculation 

Select   recbin * 100 + freqbin * 10 + monbin as rfm, count(*) as numcusts from
(SELECT (CASE WHEN r <=  119 THEN 1 WHEN r <= 183 THEN 2							
                   WHEN r <= 250 THEN 3 WHEN r <= 304 THEN 4							
                   ELSE 5 END) as recbin,							
             (CASE WHEN f <= 20 THEN 1 WHEN f <= 41 THEN 2							
                   WHEN f <= 72 THEN 3 WHEN f <= 147 THEN 4							
                   ELSE 5 END) as freqbin,							
             (CASE WHEN m >= 348813 THEN 1 WHEN m >= 181569 THEN 2							
                   WHEN m >= 105961 THEN 3 WHEN m >= 50013 THEN 4							
                   ELSE 5 END) as monbin							
      FROM (SELECT CustomerID, 
				   DATEDIFF(day,last_order,'2023-01-07' )  as r,							
                   qtt_order as f,							
                   total_spent as m							
			FROM rfm) a ) b							
GROUP BY recbin * 100 + freqbin * 10 + monbin							
ORDER BY rfm 