
-- sessions by month, year

SELECT EXTRACT(YEAR FROM date) AS session_year, EXTRACT(MONTH FROM date) AS session_month, SUM(session_id)
FROM sessions
GROUP BY session_year, session_month
ORDER BY session_year, session_month
