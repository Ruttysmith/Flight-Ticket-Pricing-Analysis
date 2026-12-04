-- KPI Analysis
-- OVERALL MARKET ANALYSIS

-- Business Objective: Understanding the overall flight market and establish baseline perfromance metrics.
-- WHta is the total number of flight records available?
SELECT COUNT(*) AS Total_Records
FROM dbo.FlightTicket;
-- Business interpretation: Establishes the size of the dataset and the number of flight records available for analysis.

-- Question 2: How many airlines operate within the dataset?
SELECT
    COUNT(DISTINCT airline) AS Total_Airlines
FROM dbo.FlightTicket;
-- Business interpretation: Identifies the number of airlines represented in the dataset.

-- Question 3: How many unique flight routes are available?
SELECT
    COUNT(*) AS Total_Routes
FROM
(
    SELECT DISTINCT
        source_city,
        destination_city
    FROM dbo.FlightTicket
) AS Routes;
-- Business interpretation: Shows the number of unique origin-destination combinations covered by the dataset.

-- Question4 : Check numerical ranges
SELECT
    MIN(price) AS Minimum_Price,
    MAX(price) AS Maximum_Price,
    AVG(price) AS Average_Price,

    MIN(duration) AS Minimum_Duration,
    MAX(duration) AS Maximum_Duration,
    AVG(duration) AS Average_Duration,

    MIN(days_left) AS Minimum_Days_Left,
    MAX(days_left) AS Maximum_Days_Left

FROM dbo.FlightTicket;