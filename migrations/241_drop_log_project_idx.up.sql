-- log_project_idx (project_id) is a prefix of log_project_id_log_time_idx (project_id, log_time).
-- CONCURRENTLY must stay the only statement of the file: several statements run as one transaction.
DROP INDEX CONCURRENTLY IF EXISTS log_project_idx;
