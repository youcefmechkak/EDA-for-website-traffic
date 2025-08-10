-- Calculate monthly session counts, average session count, and the difference from the average for each month

SELECT 
    month_d, 
    session_count, 
    AVG(session_count) OVER () AS avg_session_count, 
    session_count - AVG(session_count) OVER () AS difference_from_avg
FROM 
( 
    SELECT EXTRACT(MONTH FROM date) AS month_d, COUNT(session_id) AS session_count 
    FROM sessions 
    GROUP BY EXTRACT(MONTH FROM date)
) AS subquery
ORDER BY month_d;
