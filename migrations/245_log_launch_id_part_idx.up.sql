-- launch_id is NULL for most logs. launch_id = ? implies IS NOT NULL, so queries and foreign key checks
-- can use the partial index. It replaces log_launch_id_idx, dropped in 248.
-- CONCURRENTLY must stay the only statement of the file: several statements run as one transaction.
-- No IF NOT EXISTS: it would silently keep an INVALID index of an interrupted build.
CREATE INDEX CONCURRENTLY log_launch_id_part_idx ON log (launch_id) WHERE launch_id IS NOT NULL;
