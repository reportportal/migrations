-- Replaced by log_cluster_part_idx (247).
-- CONCURRENTLY must stay the only statement of the file: several statements run as one transaction.
DROP INDEX CONCURRENTLY IF EXISTS log_cluster_idx;
