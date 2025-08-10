-- RANKING ALAYSIS

-- top 5 pages by duration

SELECT url, SUM(pageview_duration) as total_duration 
FROM pageview 
GROUP BY url 
ORDER BY total_duration DESC LIMIT 5

-- top 5 landing pages

SELECT landing_page, COUNT(session_id) 
FROM sessions 
GROUP BY landing_page 
ORDER BY COUNT(session_id) DESC LIMIT 5

-- top 5 exit pages

SELECT exit_page, COUNT(session_id) 
FROM sessions 
GROUP BY exit_page 
ORDER BY COUNT(session_id) DESC LIMIT 5