SELECT hello_world_sql('PostgreSQL');

SELECT hello_world_sql('');

-- NULL input propagates through the string concatenation
SELECT hello_world_sql(NULL);
