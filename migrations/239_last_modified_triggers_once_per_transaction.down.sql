-- ============================================================================
-- REVERT STAMP test_item.last_modified ONCE PER TRANSACTION
-- ============================================================================

-- TEST_ITEM_RESULTS
CREATE OR REPLACE FUNCTION update_last_modified_from_results()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE test_item
    SET last_modified = CURRENT_TIMESTAMP
    WHERE item_id = NEW.result_id OR item_id = OLD.result_id;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;


-- ISSUE, ISSUE_TICKET
CREATE OR REPLACE FUNCTION update_last_modified_from_issue()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE test_item
    SET last_modified = CURRENT_TIMESTAMP
    WHERE item_id = OLD.issue_id OR item_id = NEW.issue_id;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;


-- PATTERN_TEMPLATE_TEST_ITEM
CREATE OR REPLACE FUNCTION update_last_modified_from_pattern_template_test_item()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE test_item
    SET last_modified = CURRENT_TIMESTAMP
    WHERE item_id = OLD.item_id OR item_id = NEW.item_id;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;


-- PATTERN_TEMPLATE
CREATE OR REPLACE FUNCTION update_last_modified_from_pattern_template()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE test_item
    SET last_modified = CURRENT_TIMESTAMP
    WHERE item_id IN (
        SELECT item_id
        FROM pattern_template_test_item
        WHERE pattern_id = OLD.id
    );

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;


-- ITEM_ATTRIBUTE
CREATE OR REPLACE FUNCTION update_last_modified_from_item_attribute()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.item_id IS NOT NULL OR OLD.item_id IS NOT NULL THEN
        UPDATE test_item
        SET last_modified = CURRENT_TIMESTAMP
        WHERE item_id = COALESCE(NEW.item_id, OLD.item_id);
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;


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
