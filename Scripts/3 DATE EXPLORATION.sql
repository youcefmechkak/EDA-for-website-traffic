-- DATE EXPLORATION

-- determine the first and last session date and the total duration in months

SELECT 
    MIN(date) AS first_order_date,
    MAX(date) AS last_order_date,
	EXTRACT(MONTH FROM AGE(MAX(date), MIN(date))) AS order_range_months
FROM sessions;
