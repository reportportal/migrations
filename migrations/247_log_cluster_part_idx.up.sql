-- cluster_id is NULL for most logs. cluster_id = ? implies IS NOT NULL, so queries and foreign key checks
-- can use the partial index. It replaces log_cluster_idx, dropped in 250.
-- CONCURRENTLY must stay the only statement of the file: several statements run as one transaction.
-- No IF NOT EXISTS: it would silently keep an INVALID index of an interrupted build.
CREATE INDEX CONCURRENTLY log_cluster_part_idx ON log (cluster_id) WHERE cluster_id IS NOT NULL;
