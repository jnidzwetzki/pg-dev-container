CREATE TABLE scantable (
    id SERIAL PRIMARY KEY,
    name TEXT
);

INSERT INTO scantable (name) VALUES ('Alice');
INSERT INTO scantable (name) VALUES ('Bob');
INSERT INTO scantable (name) VALUES (NULL);

SELECT full_table_scan('scantable');

SELECT table_scan_with_scankeys('scantable');

CREATE INDEX scantable_id_name_idx ON scantable(id, name);
SELECT table_scan_with_index('scantable', 'scantable_id_name_idx');

-- The index scan has to use the collation of the index column
CREATE TABLE scantable_collation (
    id INTEGER,
    name TEXT COLLATE "en-x-icu"
);
INSERT INTO scantable_collation VALUES (1, 'Alice'), (2, 'Bob'), (2, 'BOB'), (2, 'BZ'), (2, 'Bz');
CREATE INDEX scantable_collation_idx ON scantable_collation(id, name);
SELECT table_scan_with_index('scantable_collation', 'scantable_collation_idx');

SELECT table_scan_and_sort_attribute('scantable', 'id');
SELECT table_scan_and_sort_attribute('scantable', 'name');
