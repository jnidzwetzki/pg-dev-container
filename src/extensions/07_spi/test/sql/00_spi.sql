-- The result depends on the catalog content, so check only well-known relations
SELECT relname, nspname FROM spi_join_catalog_data()
    WHERE relname IN ('pg_class', 'pg_type', 'pg_namespace')
    ORDER BY relname;

-- The function returns one row per relation in pg_class
SELECT (SELECT count(*) FROM spi_join_catalog_data()) =
       (SELECT count(*) FROM pg_class) AS all_relations_returned;

-- A newly created table shows up in its schema
CREATE TABLE spi_test (id INTEGER);

SELECT relname, nspname FROM spi_join_catalog_data() WHERE relname = 'spi_test';

DROP TABLE spi_test;
