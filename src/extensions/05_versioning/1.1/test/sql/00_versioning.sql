SELECT extversion FROM pg_extension WHERE extname = 'versioning';

SELECT hello_function();

SELECT further_function();

-- Update paths known to PostgreSQL based on the installed scripts
SELECT source, target, path FROM pg_extension_update_paths('versioning')
    WHERE path IS NOT NULL ORDER BY source, target;
