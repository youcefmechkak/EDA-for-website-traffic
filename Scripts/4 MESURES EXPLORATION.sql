-- MESURES EXPLORATION

-- count the number of sessions
SELECT COUNT(session_id) FROM sessions

-- calculate the average number of pages visited in a session

SELECT AVG(num_pages) FROM(
SELECT session_id, COUNT(pageview_id) 
AS num_pages 
FROM pageview 
GROUP BY session_id
)

-- calculate the average duration for every session

SELECT AVG(total_duration) FROM (
SELECT session_id, SUM(pageview_duration) AS total_duration
FROM pageview
GROUP BY session_id
)

-- calculate the total average duration

SELECT avg(pageview_duration) FROM pageview