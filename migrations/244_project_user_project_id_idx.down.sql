-- CONCURRENTLY must stay the only statement of the file: several statements run as one transaction.
DROP INDEX CONCURRENTLY IF EXISTS project_user_project_id_idx;
