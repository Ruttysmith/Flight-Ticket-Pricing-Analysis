use [Flight Ticket Price Analysis];

-- SECTION F: BOOKING WINDOW ANALYSIS
-- Business objective: Understand how the number of days remaining before departure relates to ticket prices.

-- This is particularly important because airline pricing often changes as departure dates approach.
-- Question 20: What is the average ticket price based on the number of days left before departure?
SELECT
    days_left,
    COUNT(*) AS Total_Flights,
    AVG(price) AS Average_Price
FROM dbo.FlightTicket
GROUP BY days_left
ORDER BY days_left;

-- Question 21: Which booking window has the highest average ticket price?
-- We will create booking categories.
SELECT
    CASE
        WHEN days_left BETWEEN 1 AND 7
            THEN '1-7 Days'

        WHEN days_left BETWEEN 8 AND 15
            THEN '8-15 Days'

        WHEN days_left BETWEEN 16 AND 30
            THEN '16-30 Days'

        WHEN days_left BETWEEN 31 AND 45
            THEN '31-45 Days'

        ELSE '46+ Days'
    END AS Booking_Window,

    COUNT(*) AS Total_Flights,
    AVG(price) AS Average_Price

FROM dbo.FlightTicket

GROUP BY
    CASE
        WHEN days_left BETWEEN 1 AND 7
            THEN '1-7 Days'

        WHEN days_left BETWEEN 8 AND 15
            THEN '8-15 Days'

        WHEN days_left BETWEEN 16 AND 30
            THEN '16-30 Days'

        WHEN days_left BETWEEN 31 AND 45
            THEN '31-45 Days'

        ELSE '46+ Days'
    END

ORDER BY MIN(days_left);


-- Question 22: Which booking window offers the lowest average ticket price?

SELECT
    CASE
        WHEN days_left BETWEEN 1 AND 7
            THEN '1-7 Days'

        WHEN days_left BETWEEN 8 AND 15
            THEN '8-15 Days'

        WHEN days_left BETWEEN 16 AND 30
            THEN '16-30 Days'

        WHEN days_left BETWEEN 31 AND 45
            THEN '31-45 Days'

        ELSE '46+ Days'
    END AS Booking_Window,

    COUNT(*) AS Total_Flights,
    AVG(price) AS Average_Price

FROM dbo.FlightTicket

GROUP BY
    CASE
        WHEN days_left BETWEEN 1 AND 7
            THEN '1-7 Days'

        WHEN days_left BETWEEN 8 AND 15
            THEN '8-15 Days'

        WHEN days_left BETWEEN 16 AND 30
            THEN '16-30 Days'

        WHEN days_left BETWEEN 31 AND 45
            THEN '31-45 Days'

        ELSE '46+ Days'
    END

ORDER BY Average_Price ASC;

-- Business interpretation: Helps identify booking windows associated with lower or higher listed ticket prices.