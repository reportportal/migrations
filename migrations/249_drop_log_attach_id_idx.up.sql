-- Replaced by log_attach_id_part_idx (246).
-- CONCURRENTLY must stay the only statement of the file: several statements run as one transaction.
DROP INDEX CONCURRENTLY IF EXISTS log_attach_id_idx;
