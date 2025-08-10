-- THE PERCENTAGE OF EACH SOURCE

SELECT 
    source_medium,
    COUNT(*) AS session_count,
    ROUND((COUNT(*) * 100.0 / (SELECT COUNT(*) FROM sessions)), 2) AS source_percentage
FROM 
    sessions
GROUP BY 
    source_medium;
