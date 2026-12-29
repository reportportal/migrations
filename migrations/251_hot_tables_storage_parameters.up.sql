-- ============================================================================
-- STORAGE PARAMETERS OF THE TABLES WRITTEN BY REPORTING
-- ============================================================================
-- fillfactor: the finish of an item or a launch updates a row created shortly before. With free space on the
-- page the new version stays there (HOT) and no index is written. It affects new pages only, nothing is
-- rewritten. Not set for test_item (last_modified is indexed, its updates cannot be HOT) and for statistics
-- (leaf counters are never updated, the updated ones are HOT already).
--
-- autovacuum: by default a table is vacuumed after changes of 20% and analyzed after changes of 10% of its
-- rows, which is too rare for tables with hundreds of millions of rows.
--
-- The lock (SHARE UPDATE EXCLUSIVE) does not block reads and writes, but waits for a running vacuum.
-- After a timeout nothing of this file is applied.
SET LOCAL lock_timeout = '1min';

ALTER TABLE test_item_results SET (fillfactor = 85, autovacuum_vacuum_scale_factor = 0.02, autovacuum_analyze_scale_factor = 0.02);
ALTER TABLE launch_statistics SET (fillfactor = 70, autovacuum_vacuum_scale_factor = 0.05);
ALTER TABLE launch SET (fillfactor = 85);
ALTER TABLE test_item SET (autovacuum_vacuum_scale_factor = 0.02, autovacuum_analyze_scale_factor = 0.02);
ALTER TABLE statistics SET (autovacuum_vacuum_scale_factor = 0.02, autovacuum_analyze_scale_factor = 0.02);
ALTER TABLE log SET (autovacuum_vacuum_scale_factor = 0.02, autovacuum_vacuum_insert_scale_factor = 0.05, autovacuum_analyze_scale_factor = 0.02);
