use [Flight Ticket Price Analysis];

-- SECTION E: STOPS AND FLIGHT PRICING ANALYSIS
-- Business objective: Determine whether the number of stops is associated with differences in ticket prices.
-- Question 17: How does the number of stops affect average ticket prices?
SELECT
    stops,
    COUNT(*) AS Total_Flights,
    AVG(price) AS Average_Price
FROM dbo.FlightTicket
GROUP BY stops
ORDER BY Average_Price DESC;

-- Question 18: Which category of flights has the highest number of records?
SELECT
    stops,
    COUNT(*) AS Total_Flights
FROM dbo.FlightTicket
GROUP BY stops
ORDER BY Total_Flights DESC;

-- Question 19: What percentage of flights are nonstop?
-- In this dataset, the zero-stop category is represented by the text value 'zero'.
SELECT
    COUNT(*) AS Total_Flights,

    SUM(CASE
        WHEN stops = 'zero' THEN 1
        ELSE 0
    END) AS Nonstop_Flights,

    CAST(
        SUM(CASE
            WHEN stops = 'zero' THEN 1.0
            ELSE 0
        END) * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS Nonstop_Percentage

FROM dbo.FlightTicket;

-- Business interpretation: Shows the proportion of flight records offering nonstop travel.