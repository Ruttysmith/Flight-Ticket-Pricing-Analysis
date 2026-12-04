use [Flight Ticket Price Analysis];

-- ADVANCED SQL QUESTIONS
-- Question 30: Rank airlines based on their average ticket prices.
SELECT
    airline,
    AVG(price) AS Average_Price,

    RANK() OVER (
        ORDER BY AVG(price) DESC
    ) AS Airline_Rank

FROM dbo.FlightTicket
GROUP BY airline;

-- Question 31: Identify the top three most expensive routes.
WITH RoutePricing AS
(
    SELECT
        source_city,
        destination_city,
        AVG(price) AS Average_Price
    FROM dbo.FlightTicket
    GROUP BY
        source_city,
        destination_city
),

RankedRoutes AS
(
    SELECT
        source_city,
        destination_city,
        Average_Price,

        DENSE_RANK() OVER (
            ORDER BY Average_Price DESC
        ) AS Route_Rank

    FROM RoutePricing
)

SELECT *
FROM RankedRoutes
WHERE Route_Rank <= 3;

-- Question 32: Compare airline prices against the overall market average.
SELECT
    airline,

    AVG(price) AS Airline_Average_Price,

    (SELECT AVG(price)
     FROM dbo.FlightTicket) AS Market_Average_Price,

    AVG(price) -
    (SELECT AVG(price)
     FROM dbo.FlightTicket) AS Price_Difference

FROM dbo.FlightTicket
GROUP BY airline
ORDER BY Price_Difference DESC;

-- This identifies airlines whose average ticket prices are above or below the overall market average.


-- Question 33: Which airlines have the highest average ticket prices within each travel class?
WITH AirlineClassPricing AS
(
    SELECT
        airline,
        class,
        AVG(price) AS Average_Price
    FROM dbo.FlightTicket
    GROUP BY
        airline,
        class
),

RankedAirlines AS
(
    SELECT
        airline,
        class,
        Average_Price,

        RANK() OVER (
            PARTITION BY class
            ORDER BY Average_Price DESC
        ) AS Price_Rank

    FROM AirlineClassPricing
)

SELECT *
FROM RankedAirlines
WHERE Price_Rank = 1;