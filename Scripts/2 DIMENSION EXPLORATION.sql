-- DIMENSION EXPLORATION

-- Retrieve a list of unique countries from which traffic originate
SELECT DISTINCT 
    country 
FROM sessions
ORDER BY country;

-- retreive a list of unique source of traffic

SELECT DISTINCT 
    source_medium 
FROM sessions;

-- retreive unique device, os , browser
SELECT DISTINCT 
    device, os, browser 
FROM sessions
ORDER BY 1,2,3;

-- retreieve unique landing pages

SELECT DISTINCT 
    landing_page 
FROM sessions;

-- retreive unique exit pages

SELECT DISTINCT 
    exit_page 
FROM sessions;