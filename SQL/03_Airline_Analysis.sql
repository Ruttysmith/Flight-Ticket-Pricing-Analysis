USE [Flight Ticket Price Analysis];

-- SECTION B: AIRLINE PERFORMANCE AND PRICING ANALYSIS
-- Business objective: Compare airlines based on their ticket pricing and flight availability within the dataset.
-- Question 5: Which airlines have the highest average ticket prices?
SELECT
    airline,
    COUNT(*) AS Total_Flights,
    AVG(price) AS Average_Ticket_Price
FROM dbo.FlightTicket
GROUP BY airline
ORDER BY Average_Ticket_Price DESC;

-- Business interpretation: Identifies airlines with the highest average listed ticket prices.
-- Question 6: Which airlines offer the lowest average ticket prices?
SELECT
    airline,
    COUNT(*) AS Total_Flights,
    AVG(price) AS Average_Ticket_Price
FROM dbo.FlightTicket
GROUP BY airline
ORDER BY Average_Ticket_Price ASC;

-- Business interpretation: Identifies airlines with relatively affordable ticket prices.
-- Question 7: Which airline has the highest number of flight records?
SELECT
    airline,
    COUNT(*) AS Total_Flights
FROM dbo.FlightTicket
GROUP BY airline
ORDER BY Total_Flights DESC;

-- Business interpretation: Shows which airlines have the largest representation in the dataset.


-- Question 8: What are the minimum and maximum ticket prices for each airline?
SELECT
    airline,
    MIN(price) AS Minimum_Price,
    MAX(price) AS Maximum_Price,
    AVG(price) AS Average_Price
FROM dbo.FlightTicket
GROUP BY airline
ORDER BY Average_Price DESC;

-- Business interpretation: Helps compare the pricing ranges of different airlines.

-- Question 9: Which airlines have the highest average prices in Economy and Business classes?
SELECT
    airline,
    class,
    AVG(price) AS Average_Price
FROM dbo.FlightTicket
GROUP BY
    airline,
    class
ORDER BY
    class,
    Average_Price DESC;
-- Business interpretation: Helps identify differences in airline pricing across travel classes.


/* CONCLUSION

The overall market average ticket price was approximately 20,889.66 price units.

**Key insight:**

- Vistara recorded the highest average ticket price among the six airlines.
- Air India also recorded an average ticket price above the overall market average.
- AirAsia recorded the lowest average ticket price.
- Four airlines had average prices below the overall market average.

**Business implication:** These differences provide an opportunity to evaluate airline pricing positions 
and investigate the factors contributing to differences in average ticket prices.*/