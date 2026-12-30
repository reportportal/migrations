-- attachment_id is NULL for most logs. attachment_id = ? implies IS NOT NULL, so queries and foreign key checks
-- can use the partial index. It replaces log_attach_id_idx, dropped in 249.
-- CONCURRENTLY must stay the only statement of the file: several statements run as one transaction.
-- No IF NOT EXISTS: it would silently keep an INVALID index of an interrupted build.
CREATE INDEX CONCURRENTLY log_attach_id_part_idx ON log (attachment_id) WHERE attachment_id IS NOT NULL;
