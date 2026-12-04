/* Flight-Ticket-Pricing-Analysis

A SQL Server business intelligence project analyzing 300,153 flight records to investigate airline pricing strategies,
route performance, travel class differences, booking windows, and flight characteristics. 
The project uses advanced SQL queries to extract business insights and 
establishes a foundation for an interactive Power BI dashboard.*/


use [Flight Ticket Price Analysis];

-- SQL DATA PREPARATION AND EXPLORATION

-- Before answering Business questions, we need to understand the structure and quality of the data
-- check the table
SELECT * 
FROM dbo.FlightTicket;

-- check total records
SELECT COUNT(*) AS Total_Records
FROM dbo.FlightTicket;

-- check column data types
SELECT COLUMN_NAME, DATA_TYPE, IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'FlightTicket';

-- Check for missing values
SELECT 
	COUNT(*) AS Total_Records,
	SUM(CASE WHEN airline IS NULL THEN 1 ELSE 0 END)
		AS Missing_Airline,
	SUM(CASE WHEN flight IS NULL THEN 1 ELSE 0 END)
		AS Missing_Flight,
	SUM(CASE WHEN source_city IS NULL THEN 1 ELSE 0 END)
		AS Missing_Source_City,
	SUM(CASE WHEN departure_time IS NULL THEN 1 ELSE 0 END)
		AS Missing_Departure_Time,
	SUM(CASE WHEN stops IS NULL THEN 1 ELSE 0 END)
		AS Missing_Stops,
	SUM(CASE WHEN arrival_time IS NULL THEN 1 ELSE 0 END)
		AS Missing_Arrival_Time,
	SUM(CASE WHEN destination_city IS NULL THEN 1 ELSE 0 END)
		AS Missing_Destination_City,
	SUM(CASE WHEN class IS NULL THEN 1 ELSE 0 END)
		AS Missing_Class,
	SUM(CASE WHEN duration IS NULL THEN 1 ELSE 0 END)
		AS Missing_Duration,
	SUM(CASE WHEN days_left IS NULL THEN 1 ELSE 0 END)
		AS Missing_Days_Left,
	SUM(CASE WHEN price IS NULL THEN 1 ELSE 0 END)
		AS Missing_Price
FROM dbo.FlightTicket;

-- check for duplicate IDs
SELECT ID, COUNT(*) AS Duplicate_Count
FROM dbo.FlightTicket
GROUP BY ID
HAVING COUNT(*) > 1;

-- CHECK distinct values(This helps us understand the categories available in the dataset.
SELECT DISTINCT airline
FROM dbo.FlightTicket
ORDER BY airline;

SELECT DISTINCT departure_time
FROM dbo.FlightTicket;

SELECT DISTINCT arrival_time
FROM dbo.FlightTicket;

SELECT DISTINCT stops
FROM dbo.FlightTicket;

SELECT DISTINCT class
FROM dbo.FlightTicket;

-- check the data type of your Price column
SELECT 
    COLUMN_NAME,
    DATA_TYPE,
    NUMERIC_PRECISION,
    NUMERIC_SCALE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'FlightTicket'
AND COLUMN_NAME = 'price';

-- Check the maximum price
SELECT 
    MAX(price) AS Maximum_Price,
    MIN(price) AS Minimum_Price,
    AVG(CAST(price AS DECIMAL(18,2))) AS Average_Price
FROM FlightTicket;

-- Due to the error message on the price column(Arithmetic overflow error converting expression to data type int.)
-- price column is currently INT, I changed it to DECIMAL:
ALTER TABLE FlightTicket
ALTER COLUMN price DECIMAL(18,2);



