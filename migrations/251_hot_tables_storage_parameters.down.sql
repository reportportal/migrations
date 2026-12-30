SET LOCAL lock_timeout = '1min';

ALTER TABLE test_item_results RESET (fillfactor, autovacuum_vacuum_scale_factor, autovacuum_analyze_scale_factor);
ALTER TABLE launch_statistics RESET (fillfactor, autovacuum_vacuum_scale_factor);
ALTER TABLE launch RESET (fillfactor);
ALTER TABLE test_item RESET (autovacuum_vacuum_scale_factor, autovacuum_analyze_scale_factor);
ALTER TABLE statistics RESET (autovacuum_vacuum_scale_factor, autovacuum_analyze_scale_factor);
ALTER TABLE log RESET (autovacuum_vacuum_scale_factor, autovacuum_vacuum_insert_scale_factor, autovacuum_analyze_scale_factor);
