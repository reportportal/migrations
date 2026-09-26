-- ---- undo of the former 245_tms_test_case_made_ready_by ----
ALTER TABLE tms_test_case DROP COLUMN IF EXISTS ready_at;
ALTER TABLE tms_test_case DROP COLUMN IF EXISTS ready_by_user_id;
ALTER TABLE tms_test_case DROP COLUMN IF EXISTS ready_by_type;

-- ---- undo of the former 244_tms_automation_runs ----
DROP TABLE IF EXISTS tms_test_case_automation_run;

-- ---- undo of the former 243_pipeline_stage_trace_event_unit_key ----
-- Removes the unit key of the stage trace events.
ALTER TABLE pipeline_stage_trace_event DROP COLUMN IF EXISTS unit_key;

-- ---- undo of the former 242_pipeline_stage_trace ----
-- Removes the stage trace (US-AI-FCTRY-021).
DROP TABLE IF EXISTS pipeline_stage_trace_event;
DROP TABLE IF EXISTS pipeline_stage_trace;

-- ---- undo of the former 241_pipeline_iteration_summary ----
ALTER TABLE pipeline_iteration
    DROP COLUMN IF EXISTS details,
    DROP COLUMN IF EXISTS description,
    DROP COLUMN IF EXISTS summary;

-- ---- undo of the former 240_tms_fix_rounds ----
ALTER TABLE tms_test_case
    DROP COLUMN IF EXISTS modified_by_agent;

ALTER TABLE tms_test_case_version
    DROP COLUMN IF EXISTS pipeline_iteration_id;

DROP TABLE IF EXISTS tms_test_case_review_comment;
DROP TABLE IF EXISTS tms_test_case_fix_round;

-- ---- undo of the former 239_pipeline_and_tms_quality ----
DROP TABLE IF EXISTS tms_test_case_generation_metadata;
DROP TABLE IF EXISTS tms_test_case_quality_score;

DROP TABLE IF EXISTS tms_quality_standard_criterion;
DROP TABLE IF EXISTS tms_quality_standard;

ALTER TABLE tms_test_case_version
    DROP COLUMN IF EXISTS updated_at;

ALTER TABLE tms_test_case
    DROP COLUMN IF EXISTS status,
    DROP COLUMN IF EXISTS origin;

DELETE FROM integration_type WHERE name IN ('github-actions', 'gitlab-ci');

DROP TABLE IF EXISTS pipeline_stage_test_case;
DROP TABLE IF EXISTS pipeline_stage_attempt;
DROP TABLE IF EXISTS pipeline_stage;
DROP TABLE IF EXISTS pipeline_iteration;
DROP TABLE IF EXISTS pipeline;
