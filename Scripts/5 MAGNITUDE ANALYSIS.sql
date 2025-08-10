-- MAGNITUDE ANALYSIS

-- count the number of sessions by country
SELECT country, COUNT(session_id) 
FROM sessions 
GROUP BY country

-- count the number of sessions by city
SELECT city, COUNT(session_id) 
FROM sessions 
GROUP BY city

-- count the number of sessions by device
SELECT device, COUNT(session_id) 
FROM sessions 
GROUP BY device

-- count number of sessions by source_medium
SELECT source_medium, COUNT(session_id) 
FROM sessions 
GROUP BY source_medium