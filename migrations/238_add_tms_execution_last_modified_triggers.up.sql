-- TMS_TEST_CASE_EXECUTION
CREATE OR REPLACE FUNCTION update_last_modified_from_tms_test_case_execution()
RETURNS TRIGGER AS $$
BEGIN
    IF (TG_OP = 'INSERT' OR TG_OP = 'UPDATE') AND NEW.test_item_id IS NOT NULL THEN
        UPDATE test_item
        SET last_modified = CURRENT_TIMESTAMP
        WHERE item_id = NEW.test_item_id;
    END IF;

    IF (TG_OP = 'DELETE' OR (TG_OP = 'UPDATE' AND OLD.test_item_id IS DISTINCT FROM NEW.test_item_id))
       AND OLD.test_item_id IS NOT NULL THEN
        UPDATE test_item
        SET last_modified = CURRENT_TIMESTAMP
        WHERE item_id = OLD.test_item_id;
    END IF;

    RETURN COALESCE(NEW, OLD);
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_update_test_item_last_modified_on_tms_test_case_execution
AFTER INSERT OR UPDATE OR DELETE ON tms_test_case_execution
FOR EACH ROW
EXECUTE FUNCTION update_last_modified_from_tms_test_case_execution();


-- TMS_TEST_CASE_EXECUTION_COMMENT
CREATE OR REPLACE FUNCTION update_last_modified_from_tms_test_case_execution_comment()
RETURNS TRIGGER AS $$
BEGIN
    IF TG_OP = 'INSERT' OR TG_OP = 'UPDATE' THEN
        UPDATE test_item
        SET last_modified = CURRENT_TIMESTAMP
        WHERE item_id = (
            SELECT test_item_id
            FROM tms_test_case_execution
            WHERE id = NEW.execution_id
        );
    END IF;

    IF TG_OP = 'DELETE' OR (TG_OP = 'UPDATE' AND OLD.execution_id IS DISTINCT FROM NEW.execution_id) THEN
        UPDATE test_item
        SET last_modified = CURRENT_TIMESTAMP
        WHERE item_id = (
            SELECT test_item_id
            FROM tms_test_case_execution
            WHERE id = OLD.execution_id
        );
    END IF;

    RETURN COALESCE(NEW, OLD);
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_update_test_item_last_modified_on_tms_test_case_execution_comment
AFTER INSERT OR UPDATE OR DELETE ON tms_test_case_execution_comment
FOR EACH ROW
EXECUTE FUNCTION update_last_modified_from_tms_test_case_execution_comment();
