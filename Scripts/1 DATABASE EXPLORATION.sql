-- DATABASE EXPLORATION

-- retrieve the tables of the DB

SELECT tablename 
FROM pg_tables 
WHERE schemaname NOT IN ('pg_catalog', 'information_schema');

-- retrieve the columns of the sessions table

SELECT  
    column_name,  
    data_type,  
    is_nullable,  
    character_maximum_length 
FROM information_schema.columns 
WHERE table_name = 'sessions';

-- retrieve the columns of the pageview table

SELECT  
    column_name,  
    data_type,  
    is_nullable,  
    character_maximum_length 
FROM information_schema.columns 
WHERE table_name = 'pageview';