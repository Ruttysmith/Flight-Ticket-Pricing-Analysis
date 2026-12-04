use [Flight Ticket Price Analysis];

-- SECTION D: TRAVEL CLASS ANALYSIS
-- Business objective: Understand the pricing differences between Economy and Business travel classes.
-- Question 14: What is the average ticket price for each travel class?
SELECT
    class,
    COUNT(*) AS Total_Flights,
    AVG(price) AS Average_Price
FROM dbo.FlightTicket
GROUP BY class
ORDER BY Average_Price DESC;

-- Question 15: What is the percentage distribution of flight records by travel class?
SELECT
    class,
    COUNT(*) AS Total_Flights,

    CAST(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER()
        AS DECIMAL(10,2)
    ) AS Percentage_Distribution

FROM dbo.FlightTicket
GROUP BY class;

-- Question 16: What is the price difference between Economy and Business classes?
SELECT
    class,
    AVG(price) AS Average_Price
FROM dbo.FlightTicket
GROUP BY class;

-- I also calculated the difference directly:
SELECT
    Economy_Price,
    Business_Price,

    Business_Price - Economy_Price
        AS Price_Difference

FROM
(
    SELECT
        AVG(CASE
            WHEN class = 'Economy'
            THEN price
        END) AS Economy_Price,

        AVG(CASE
            WHEN class = 'Business'
            THEN price
        END) AS Business_Price

    FROM dbo.FlightTicket
) AS Price_Comparison;

-- Business interpretation: Measures the average pricing premium associated with Business class.