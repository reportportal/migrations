-- log_ti_idx (item_id) is a prefix of log_item_level_idx (item_id, log_level).
-- CONCURRENTLY must stay the only statement of the file: several statements run as one transaction.
DROP INDEX CONCURRENTLY IF EXISTS log_ti_idx;
