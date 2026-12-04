use [Flight Ticket Price Analysis];

-- SECTION C: ROUTE ANALYSIS
-- Business objective: Identify routes with the highest and lowest ticket prices.
-- Question 10: Which flight routes have the highest average ticket prices?
SELECT
    source_city,
    destination_city,
    COUNT(*) AS Total_Flights,
    AVG(price) AS Average_Price
FROM dbo.FlightTicket
GROUP BY
    source_city,
    destination_city
ORDER BY Average_Price DESC;

--Business interpretation: Identifies relatively expensive routes that may require further pricing analysis.

-- Question 11: Which routes have the lowest average ticket prices?
SELECT
    source_city,
    destination_city,
    COUNT(*) AS Total_Flights,
    AVG(price) AS Average_Price
FROM dbo.FlightTicket
GROUP BY
    source_city,
    destination_city
ORDER BY Average_Price ASC;

-- Question 12: Which routes have the highest number of flight records?
SELECT
    source_city,
    destination_city,
    COUNT(*) AS Total_Flights
FROM dbo.FlightTicket
GROUP BY
    source_city,
    destination_city
ORDER BY Total_Flights DESC;

-- Question 13: What is the average ticket price between each source city and destination city?
SELECT
    source_city,
    destination_city,
    AVG(price) AS Average_Price,
    MIN(price) AS Minimum_Price,
    MAX(price) AS Maximum_Price
FROM dbo.FlightTicket
GROUP BY
    source_city,
    destination_city
ORDER BY source_city, destination_city;

-- Business interpretation: Provides a route-level pricing comparison that can be used in a Power BI matrix.


/* CONCLUSION 

The three most expensive routes based on average ticket prices were:

| Source City | Destination City | Average Ticket Price |
|---|---|---:|
| Chennai | Bangalore | 25,081.85 |
| Kolkata | Chennai | 23,660.36 |
| Bangalore | Kolkata | 23,500.06 |

**Key insight:**

Chennai to Bangalore recorded the highest average ticket price among the three leading routes.

**Business implication:** These routes can be investigated further to understand differences in airline representation, 
travel class distribution, flight duration, and stop categories.*/