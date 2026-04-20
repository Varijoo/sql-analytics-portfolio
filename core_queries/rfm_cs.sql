USE SQLBook

-- create table CustomerSegmentation
CREATE TABLE rfm (
    CustomerID nvarchar(50) PRIMARY KEY,
    qtt_order INT,
    total_spent numeric(18, 0),
	last_order date

);

--import data from csv


BULK INSERT rfm
FROM 'C:\SQL2022\data\RFM_Customer_Segmentation.csv' --Change this location as  appropriate for you
WITH
(
    FIRSTROW = 2,
	FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n'

)
GO