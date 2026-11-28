# Flight-Ticket-Pricing-Analysis
A SQL Server business intelligence project analyzing 300,153 flight records to investigate airline pricing strategies, route performance, travel class differences, booking windows, and flight characteristics. The project uses advanced SQL queries to extract business insights and establishes a foundation for an interactive Power BI dashboard.

# Flight Ticket Pricing and Market Analysis Using SQL Server

**An End-to-End SQL Business Intelligence Project | Aviation Industry**

![SQL Server](https://img.shields.io/badge/SQL%20Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![Data Analytics](https://img.shields.io/badge/Data%20Analytics-0A66C2?style=for-the-badge)
![Project Status](https://img.shields.io/badge/Status-SQL%20Analysis%20Completed-brightgreen?style=for-the-badge)

## 1. Project Overview

This project focuses on analyzing flight ticket pricing patterns and airline market performance using **300,153 flight records** stored in Microsoft SQL Server.

The objective is to investigate how different flight characteristics, including airline, travel class, route, number of stops, departure time, arrival time, flight duration, and days remaining before departure, relate to ticket pricing.

Using SQL Server Management Studio (SSMS), I conducted exploratory data analysis, data quality checks, KPI calculations, and business-driven SQL analysis to identify pricing patterns, compare airline performance, and uncover insights that can support business decision-making.

The project demonstrates how SQL can be applied to solve real-world business problems by transforming raw flight data into meaningful business insights.

**Project Details**

| Category | Description |
|---|---|
| Project Name | Flight Ticket Pricing and Market Analysis |
| Industry | Aviation / Airline Industry |
| Dataset | FlightTicket |
| Total Records | 300,153 |
| Total Columns | 12 |
| Database | Microsoft SQL Server |
| Query Environment | SQL Server Management Studio (SSMS) |
| Visualization Tool | Microsoft Power BI |
| Project Type | Business Intelligence / Data Analytics |

## 2. Business Problem

The aviation industry operates in a competitive market where ticket prices vary across airlines, routes, travel classes, and flight characteristics.

Airlines and travel agencies need to understand these pricing variations to evaluate their competitive positioning, identify pricing opportunities, and make informed business decisions.

However, without proper data analysis, it may be difficult to determine:

- Which airlines have the highest and lowest average ticket prices?
- Which flight routes are the most expensive and affordable?
- How does travel class influence ticket pricing?
- Does the number of stops relate to differences in ticket prices?
- How does the number of days remaining before departure relate to ticket prices?
- Which departure and arrival periods have higher average ticket prices?
- What is the relationship between flight duration and ticket prices?

This project addresses these questions through SQL-based analysis, with the intention of presenting the findings through an interactive Power BI dashboard.

## 3. Business Objectives

The primary objective is to analyze flight ticket pricing patterns and evaluate the factors associated with price variations across airlines and flight characteristics.

Specific objectives include:

1. Evaluate overall flight market performance using key performance indicators.
2. Compare average ticket prices across airlines.
3. Identify the most expensive and affordable flight routes.
4. Analyze ticket pricing differences between Economy and Business classes.
5. Examine pricing patterns across different stop categories.
6. Investigate the relationship between booking windows and ticket prices.
7. Analyze ticket prices across departure and arrival time categories.
8. Evaluate the relationship between flight duration and ticket pricing.
9. Identify airlines with average prices above or below the overall market average.
10. Generate actionable insights and recommendations to support pricing and competitive analysis.

## 4. Dataset Description

The dataset contains 300,153 flight records and 12 columns.

| Column | Description |
|---|---|
| ID | Unique identifier for each record |
| airline | Airline operating the flight |
| flight | Flight number or identifier |
| source_city | Flight origin |
| departure_time | Departure time category |
| stops | Number of stops |
| arrival_time | Arrival time category |
| destination_city | Flight destination |
| class | Travel class (Economy/Business) |
| duration | Flight duration in hours |
| days_left | Number of days remaining before departure |
| price | Listed flight ticket price |

The dataset provides the necessary attributes to investigate airline pricing, route characteristics, travel class differences, and flight scheduling patterns.

## 5. Key Performance Indicators (KPIs)

The following KPIs were established to measure overall market performance and support the analysis.

| KPI | Business Purpose |
|---|---|
| Total Flight Records | Measures the total number of flight records |
| Total Airlines | Measures the number of airlines represented |
| Total Routes | Measures unique source-destination combinations |
| Average Ticket Price | Establishes the overall average listed ticket price |
| Minimum Ticket Price | Identifies the lowest listed ticket price |
| Maximum Ticket Price | Identifies the highest listed ticket price |
| Average Flight Duration | Measures average flight duration |
| Average Days Left | Measures the average number of days remaining before departure |
| Economy Average Price | Measures average Economy ticket pricing |
| Business Average Price | Measures average Business ticket pricing |
| Nonstop Flight Percentage | Measures the proportion of nonstop flight records |
| Business Class Price Premium | Measures the average price difference between Business and Economy classes |

## 6. Key Business Questions

The analysis was organized into the following business categories.

**A. Overall Market Analysis**
- How many flight records are available?
- How many airlines operate within the dataset?
- How many unique flight routes are available?
- What are the overall minimum, maximum, and average ticket prices?

**B. Airline Performance and Pricing**
- Which airlines have the highest average ticket prices?
- Which airlines offer the lowest average ticket prices?
- Which airline has the highest number of flight records?
- What are the minimum and maximum ticket prices for each airline?
- Which airlines have the highest average prices within each travel class?

**C. Route Analysis**
- Which routes have the highest average ticket prices?
- Which routes have the lowest average ticket prices?
- Which routes have the highest number of flight records?
- What is the average ticket price across each source-destination combination?
- What are the three most expensive routes?

**D. Travel Class Analysis**
- What is the average ticket price for Economy and Business classes?
- What is the percentage distribution of flight records by travel class?
- What is the average price difference between the two classes?

**E. Stops and Flight Pricing**
- How does the number of stops relate to average ticket prices?
- Which stop category has the highest number of flight records?
- What percentage of flight records represent nonstop flights?

**F. Booking Window Analysis**
- How does the number of days remaining before departure relate to ticket prices?
- Which booking window has the highest average ticket price?
- Which booking window has the lowest average ticket price?

**G. Departure and Arrival Analysis**
- Which departure time category has the highest average ticket price?
- Which departure time category has the lowest average ticket price?
- Which arrival time category has the highest average ticket price?
- How are flight records distributed across departure periods?

**H. Flight Duration Analysis**
- How does flight duration relate to average ticket prices?
- Which flight records have the longest duration?
- What is the average flight duration for each airline?

## 7. Tools and Technologies

| Tool | Application |
|---|---|
| Microsoft SQL Server | Database management and SQL analysis |
| SQL Server Management Studio (SSMS) | Query execution and data exploration |
| SQL | Data extraction, transformation, aggregation, and analysis |
| Microsoft Power BI | Interactive data visualization and dashboard development |
| GitHub | Project documentation and version control |

## 8. Data Cleaning and Preparation

Before conducting the analysis, I performed data exploration and validation to understand the dataset structure and identify potential data quality issues.

The preparation process included:

**1. Data Inspection**
- Reviewed the dataset structure and all 12 columns.
- Checked the total number of records.
- Examined column data types using `INFORMATION_SCHEMA.COLUMNS`.

**2. Missing Value Assessment**
- Checked for NULL values across all columns.
- Evaluated data completeness before proceeding with the analysis.

**3. Duplicate Assessment**
- Checked for duplicate records using the ID column.
- Used `GROUP BY` and `HAVING` to identify repeated IDs.

**4. Data Type Validation**

Reviewed numerical columns to ensure they were suitable for calculations and aggregation.

**5. Price Column Correction**

During the initial analysis, an arithmetic overflow error occurred when working with the `price` column because it was stored as an `INT`.

To resolve this issue, I changed the column data type to `DECIMAL(18,2)`.

```sql
ALTER TABLE FlightTicket
ALTER COLUMN price DECIMAL(18,2);
```

This allowed the price column to accommodate the required decimal precision and supported subsequent price calculations.

**6. Categorical Data Exploration**

Examined distinct values in:
- Airline
- Departure time
- Arrival time
- Stops
- Travel class

**7. Feature Categorization**

Created analytical categories using SQL `CASE` statements to support more meaningful comparisons.

Examples included:

- Booking Window: 1–7 days, 8–15 days, 16–30 days, 31–45 days, and 46+ days.
- Flight Duration: Below 2 hours, 2–4 hours, 4–6 hours, 6–8 hours, and above 8 hours.

These categories supported the investigation of pricing patterns across different flight characteristics.

## 9. Key Findings and Analytical Insights

The SQL analysis produced the following findings from the executed queries.

### A. Airline Pricing Analysis

The overall market average ticket price was approximately **20,889.66** price units.

| Airline | Average Ticket Price | Difference from Market Average |
|---|---:|---:|
| Vistara | 30,396.54 | +9,506.88 |
| Air India | 23,507.02 | +2,617.36 |
| SpiceJet | 6,179.28 | -14,710.38 |
| GO_FIRST | 5,652.01 | -15,237.65 |
| IndiGo | 5,324.22 | -15,565.44 |
| AirAsia | 4,091.07 | -16,798.59 |

**Key insight:**

- Vistara recorded the highest average ticket price among the six airlines.
- Air India also recorded an average ticket price above the overall market average.
- AirAsia recorded the lowest average ticket price.
- Four airlines had average prices below the overall market average.

**Business implication:** These differences provide an opportunity to evaluate airline pricing positions and investigate the factors contributing to differences in average ticket prices.

### B. Route Pricing Analysis

The three most expensive routes based on average ticket prices were:

| Source City | Destination City | Average Ticket Price |
|---|---|---:|
| Chennai | Bangalore | 25,081.85 |
| Kolkata | Chennai | 23,660.36 |
| Bangalore | Kolkata | 23,500.06 |

**Key insight:**

Chennai to Bangalore recorded the highest average ticket price among the three leading routes.

**Business implication:** These routes can be investigated further to understand differences in airline representation, travel class distribution, flight duration, and stop categories.

### C. Departure Time Analysis

The average ticket prices across departure categories showed the following pattern:

| Departure Category | Average Ticket Price |
|---|---:|
| Night | 23,062.15 |
| Morning | 21,630.76 |
| Evening | 21,232.36 |
| Early Morning | 20,370.68 |
| Afternoon | 18,179.20 |
| Late Night | 9,295.30 |

**Key insight:**

- Night departures recorded the highest average ticket price.
- Afternoon departures had a lower average ticket price than most other categories.
- Late Night departures recorded the lowest average price, but represented only 1,306 flight records.

**Business implication:** Departure time may be an important pricing dimension. However, the relatively small Late Night sample should be considered when interpreting its average price.

### D. Arrival Time Analysis

The analysis showed the following average ticket prices:

| Arrival Category | Average Ticket Price |
|---|---:|
| Evening | 23,044.37 |
| Morning | 22,231.08 |
| Night | 21,586.76 |
| Afternoon | 18,494.59 |
| Early Morning | 14,993.14 |
| Late Night | 11,284.91 |

**Key insight:**

Evening arrivals recorded the highest average ticket price, while Late Night arrivals recorded the lowest.

**Business implication:** Arrival time can be incorporated into pricing comparisons to identify categories associated with higher or lower listed fares.

### E. Flight Duration Analysis

The average ticket prices increased across the analyzed duration categories.

| Flight Duration | Average Ticket Price | Flight Records |
|---|---:|---:|
| Below 2 Hours | 5,555.49 | 9,463 |
| 2–4 Hours | 10,515.48 | 28,277 |
| 4–6 Hours | 13,813.33 | 23,437 |
| 6–8 Hours | 16,944.92 | 35,397 |
| Above 8 Hours | 24,543.96 | 203,579 |

**Key insight:**

- Flights above 8 hours recorded the highest average ticket price.
- Flights below 2 hours recorded the lowest average ticket price.
- The above-8-hour category accounted for the largest number of flight records.

**Business implication:** Flight duration is an important dimension for further pricing investigation. The relationship should also be evaluated alongside route, airline, and travel class to avoid attributing all price differences to duration alone.

### F. Average Flight Duration by Airline

The analysis identified the following average flight durations:

| Airline | Average Duration (Hours) |
|---|---:|
| Air India | 15.50 |
| Vistara | 13.33 |
| SpiceJet | 12.58 |
| AirAsia | 8.94 |
| GO_FIRST | 8.76 |
| IndiGo | 5.80 |

**Key insight:**

Air India recorded the highest average flight duration, while IndiGo recorded the lowest.

This provides an additional dimension for comparing airline operations and pricing patterns.

### Important Analytical Considerations

The findings describe associations and differences within the available dataset. They do not establish that a particular flight characteristic directly causes a price change.

The dataset contains flight records and listed prices, not actual booking transactions or passenger revenue.

## 10. Business Recommendations

Based on the analytical findings, the following recommendations are proposed:

**1. Review Airline Pricing Positioning**

Airlines can benchmark their average ticket prices against the overall market average and investigate factors contributing to pricing differences.

**2. Investigate High-Priced Routes**

Routes with relatively high average ticket prices should be examined further to understand the influence of airline availability, travel class, duration, and stop categories.

**3. Evaluate Departure and Arrival Pricing Patterns**

Pricing teams can investigate whether certain departure and arrival periods consistently attract higher listed fares and use these patterns in pricing analysis.

**4. Review Booking Window Patterns**

Airlines and travel agencies can use booking-window analysis to understand how ticket prices vary with the number of days remaining before departure.

**5. Examine Travel Class Price Differences**

Comparing Economy and Business class prices can help identify class-level pricing premiums and differences across airlines.

**6. Improve Route-Level Pricing Intelligence**

Route-level analysis can support competitive benchmarking and help identify opportunities for further market investigation.

**7. Strengthen Data-Driven Decision-Making**

An interactive Power BI dashboard can make the findings accessible to business stakeholders and support continuous exploration of pricing patterns.

## 11. Advanced SQL Concepts Demonstrated

This project demonstrates the practical application of the following SQL concepts:

| SQL Concept | Application |
|---|---|
| SELECT and WHERE | Data extraction and filtering |
| DISTINCT | Identifying unique categories |
| GROUP BY | Aggregating airline, route, and pricing data |
| ORDER BY | Sorting analytical results |
| COUNT, SUM, AVG, MIN, MAX | KPI calculations and descriptive analysis |
| CASE WHEN | Creating analytical categories |
| CAST and DECIMAL | Data type conversion and numerical precision |
| Subqueries | Comparing airline averages with market averages |
| Common Table Expressions (CTEs) | Structuring multi-step analytical queries |
| Window Functions | Percentage calculations and ranking |
| RANK() | Ranking airlines by average ticket price |
| DENSE_RANK() | Identifying top-ranked expensive routes |
| Conditional Aggregation | Comparing Economy and Business prices |

## 12. Power BI Dashboard Preview

The next phase of this project is to integrate the SQL findings into an interactive Power BI dashboard.

The proposed dashboard will contain four analytical pages:

**Page 1: Executive Overview**
- Total Flight Records
- Total Airlines
- Total Routes
- Average Ticket Price
- Minimum Ticket Price
- Maximum Ticket Price
- Average Price by Airline
- Flight Distribution by Travel Class

**Page 2: Airline and Route Analysis**
- Airline Pricing Comparison
- Top 10 Most Expensive Routes
- Top 10 Cheapest Routes
- Flight Distribution by Airline
- Average Ticket Price by Source and Destination

**Page 3: Flight Characteristics Analysis**
- Average Price by Number of Stops
- Average Price by Departure Time
- Average Price by Arrival Time
- Average Price by Duration Band
- Flight Distribution by Stops

**Page 4: Booking and Pricing Analysis**
- Average Ticket Price by Days Left
- Average Price by Booking Window
- Economy vs Business Price Comparison
- Airline Pricing by Travel Class

Interactive slicers will allow users to filter the analysis by airline, source city, destination city, travel class, stops, departure time, and arrival time.

*Dashboard screenshots will be added here once the Power BI dashboard is completed.*

<!-- Replace the placeholders below with your actual dashboard screenshots.

![Executive Overview](Images/Executive_Overview.png)

![Airline and Route Analysis](Images/Airline_Analysis.png)

![Flight Characteristics](Images/Flight_Characteristics.png)

![Booking and Pricing Analysis](Images/Booking_Analysis.png)

-->

## 14. Project Limitations

The following limitations should be considered when interpreting the results:

- The dataset contains listed flight ticket prices, not confirmed booking prices or actual revenue.
- The data does not include passenger counts, airline operating costs, or booking conversion rates.
- The analysis identifies pricing associations but does not establish causal relationships.
- Flight records may not be evenly distributed across airlines, routes, or flight categories.
- Average prices can be influenced by differences in travel class and route composition.
- Further statistical analysis would be required to isolate the independent effect of each pricing factor.

These limitations provide opportunities for further analysis and more advanced business intelligence work.

## 15. Conclusion

The Flight Ticket Pricing and Market Analysis project demonstrates the use of SQL Server to transform a large flight dataset into meaningful business insights.

By analyzing 300,153 flight records, I investigated airline pricing differences, route performance, travel class variations, departure and arrival patterns, and the relationship between flight duration and ticket prices.

The project also demonstrates practical SQL skills, including data validation, data type correction, aggregations, conditional logic, subqueries, CTEs, and window functions.

The next phase is to integrate the analytical outputs into Power BI to create an interactive reporting solution that enables stakeholders to explore airline pricing patterns and make more informed business decisions.

**This project highlights my ability to approach data analysis from both technical and business perspectives, moving beyond writing SQL queries to answering business questions and communicating actionable insights.**

---

**Author:** Ruth Yakubu  
**Focus:** Data Analytics | SQL | Business Intelligence | Power BI

