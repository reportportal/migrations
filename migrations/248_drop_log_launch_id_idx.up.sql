-- Replaced by log_launch_id_part_idx (245).
-- CONCURRENTLY must stay the only statement of the file: several statements run as one transaction.
DROP INDEX CONCURRENTLY IF EXISTS log_launch_id_idx;
