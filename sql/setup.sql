\set ON_ERROR_STOP on
-- run in an empty project database; all setup changes succeed or roll back together
BEGIN;
\ir part_c_schema.sql
\ir part_d_sample_data.sql
\ir indexes.sql
COMMIT;
ANALYZE;
