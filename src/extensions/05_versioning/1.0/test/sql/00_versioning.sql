SELECT extversion FROM pg_extension WHERE extname = 'versioning';

SELECT hello_function();

-- Not available before version 1.1
SELECT further_function();
