-- INDIAN AIRLINES ANALYSIS
-- SQL Analysis Queries
-- Table: flight_data
-- Dataset: 40,000 flight records

-- QUERY 1: TOTAL NUMBER OF FLIGHT RECORDS
SELECT COUNT(*) AS total_flights
FROM flight_data;


-- QUERY 2: LIST OF ALL AIRLINES
SELECT DISTINCT airline
FROM flight_data;


-- QUERY 3: TOTAL FLIGHTS OPERATED BY EACH AIRLINE
SELECT airline, COUNT(*) AS total_flights
FROM flight_data
GROUP BY airline
ORDER BY total_flights DESC;


-- QUERY 4: AVERAGE REVENUE BY AIRLINE
SELECT
    Airline,
    AVG(revenue_inr) AS average_revenue
FROM flight_data
GROUP BY Airline
ORDER BY average_revenue DESC;


-- QUERY 5: TOTAL REVENUE BY AIRLINE
SELECT
    Airline,
    SUM(revenue_inr) AS total_revenue
FROM flight_data
GROUP BY Airline
ORDER BY total_revenue DESC;


-- QUERY 6: TOTAL PROFIT BY AIRLINE
SELECT
    Airline,
    SUM(estimated_profit_inr) AS total_profit
FROM flight_data
GROUP BY Airline
ORDER BY total_profit DESC;


-- QUERY 7: AVERAGE CUSTOMER RATING BY AIRLINE
SELECT
    Airline,
    AVG(Customer_Rating) AS average_rating
FROM flight_data
GROUP BY Airline
ORDER BY average_rating DESC;


-- QUERY 8: TOTAL PASSENGERS BY AIRLINE
SELECT
    Airline,
    SUM(Passengers) AS total_passengers
FROM flight_data
GROUP BY Airline
ORDER BY total_passengers DESC;


-- QUERY 9: TOTAL FLIGHTS BY ORIGIN CITY
SELECT
    origin_city,
    COUNT(*) AS total_flights
FROM flight_data
GROUP BY origin_city
ORDER BY total_flights DESC;


-- QUERY 10: AVERAGE DEPARTURE DELAY BY AIRLINE
SELECT
    Airline,
    AVG(departure_delay_min) AS average_departure_delay
FROM flight_data
GROUP BY Airline
ORDER BY average_departure_delay DESC;


-- QUERY 11: RANK AIRLINES BY TOTAL REVENUE
SELECT
    Airline,
    SUM(revenue_inr) AS total_revenue,
    DENSE_RANK() OVER (ORDER BY SUM(revenue_inr) DESC) AS revenue_rank
FROM flight_data
GROUP BY Airline;


-- QUERY 12: RANK AIRLINES BY TOTAL PROFIT
SELECT
    Airline,
    SUM(estimated_profit_inr) AS total_profit,
    ROW_NUMBER() OVER (
        ORDER BY SUM(estimated_profit_inr) DESC
    ) AS profit_rank
FROM flight_data
GROUP BY Airline;


-- QUERY 13: RUNNING TOTAL OF REVENUE BY FLIGHT DATE
SELECT
    Date,
    Flight_ID,
    revenue_inr,
    SUM(revenue_inr) OVER (
        ORDER BY Date, Flight_ID
    ) AS running_total_revenue
FROM flight_data;


-- QUERY 14: TOP 5 FLIGHTS WITH ABOVE-AVERAGE REVENUE
SELECT *
FROM flight_data
WHERE revenue_inr > (
    SELECT AVG(revenue_inr)
    FROM flight_data
)
LIMIT 5;


-- QUERY 15: TOP 5 FLIGHTS BY PASSENGER COUNT
SELECT *
FROM flight_data
WHERE Passengers = (
    SELECT MAX(Passengers)
    FROM flight_data
)
LIMIT 5;


-- QUERY 16: REVENUE CATEGORY USING CASE
SELECT
    Flight_ID,
    Airline,
    revenue_inr,
    CASE
        WHEN revenue_inr >= 100000 THEN 'High Revenue'
        WHEN revenue_inr >= 50000 THEN 'Medium Revenue'
        ELSE 'Low Revenue'
    END AS revenue_category
FROM flight_data
LIMIT 5;


-- QUERY 17: CUSTOMER RATING CATEGORY USING CASE
SELECT
    Flight_ID,
    Airline,
    Customer_Rating,
    CASE
        WHEN Customer_Rating >= 4 THEN 'Excellent'
        WHEN Customer_Rating >= 3 THEN 'Good'
        ELSE 'Needs Improvement'
    END AS rating_category
FROM flight_data
LIMIT 5;


-- QUERY 18: FILTER AIRLINES USING HAVING
SELECT
    Airline,
    COUNT(*) AS total_flights
FROM flight_data
GROUP BY Airline
HAVING COUNT(*) > 2000
ORDER BY total_flights DESC;


-- QUERY 19: FLIGHTS BY AIRCRAFT TYPE
SELECT
    Aircraft_Type,
    COUNT(*) AS total_flights
FROM flight_data
GROUP BY Aircraft_Type;


-- QUERY 20: FLIGHT COUNT BY AIRCRAFT MODEL
SELECT
    Aircraft_Model,
    COUNT(*) AS total_flights
FROM flight_data
GROUP BY Aircraft_Model
ORDER BY total_flights DESC;
