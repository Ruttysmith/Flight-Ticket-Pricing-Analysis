use [Flight Ticket Price Analysis];

-- SECTION G: DEPARTURE AND ARRIVAL TIME ANALYSIS
-- Business objective: Examine how departure and arrival time categories relate to ticket pricing.
-- Question 23: Which departure time category has the highest average ticket price?
SELECT
    departure_time,
    COUNT(*) AS Total_Flights,
    AVG(price) AS Average_Price
FROM dbo.FlightTicket
GROUP BY departure_time
ORDER BY Average_Price DESC;

-- Question 24: Which departure time category has the lowest average ticket price?

SELECT
    departure_time,
    COUNT(*) AS Total_Flights,
    AVG(price) AS Average_Price
FROM dbo.FlightTicket
GROUP BY departure_time
ORDER BY Average_Price DESC;


-- Question 25: Which arrival time category has the highest average ticket price?
SELECT
    arrival_time,
    COUNT(*) AS Total_Flights,
    AVG(price) AS Average_Price
FROM dbo.FlightTicket
GROUP BY arrival_time
ORDER BY Average_Price ASC;

-- Question 26: What is the distribution of flight records across departure times?
SELECT
    departure_time,
    COUNT(*) AS Total_Flights,

    CAST(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER()
        AS DECIMAL(10,2)
    ) AS Flight_Percentage

FROM dbo.FlightTicket
GROUP BY departure_time
ORDER BY Total_Flights DESC;



-- SECTION H: FLIGHT DURATION ANALYSIS
-- Business objective: Understand the relationship between flight duration and ticket prices.
-- Question 27: What is the average ticket price based on flight duration?
-- First, categorize flight duration.
SELECT
    CASE
        WHEN duration < 2 THEN 'Below 2 Hours'
        WHEN duration BETWEEN 2 AND 4 THEN '2-4 Hours'
        WHEN duration BETWEEN 4 AND 6 THEN '4-6 Hours'
        WHEN duration BETWEEN 6 AND 8 THEN '6-8 Hours'
        ELSE 'Above 8 Hours'
    END AS Duration_Band,

    COUNT(*) AS Total_Flights,
    AVG(price) AS Average_Price

FROM dbo.FlightTicket

GROUP BY
    CASE
        WHEN duration < 2 THEN 'Below 2 Hours'
        WHEN duration BETWEEN 2 AND 4 THEN '2-4 Hours'
        WHEN duration BETWEEN 4 AND 6 THEN '4-6 Hours'
        WHEN duration BETWEEN 6 AND 8 THEN '6-8 Hours'
        ELSE 'Above 8 Hours'
    END

ORDER BY MIN(duration);

-- Question 28: Which flight records have the longest duration?
SELECT TOP 10
    airline,
    flight,
    source_city,
    destination_city,
    duration,
    price
FROM dbo.FlightTicket
ORDER BY duration DESC;

-- Question 29: What is the average flight duration for each airline?
SELECT
    airline,
    AVG(duration) AS Average_Duration,
    COUNT(*) AS Total_Flights
FROM dbo.FlightTicket
GROUP BY airline
ORDER BY Average_Duration DESC;