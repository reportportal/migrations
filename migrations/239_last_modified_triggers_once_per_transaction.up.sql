-- ============================================================================
-- STAMP test_item.last_modified ONCE PER TRANSACTION
-- ============================================================================
-- The triggers of 108, 116 and 238 update test_item for each changed result, issue, ticket, attribute,
-- pattern match and TMS execution, although the transaction usually has just written and stamped the item.
-- Each of these updates adds a dead row version and repeats the foreign key checks of test_item.
--
-- The update is now skipped when both are true:
--  * xmin = current transaction: the visible row version was written by this transaction;
--  * last_modified >= CURRENT_TIMESTAMP (transaction start): that version already has a stamp of this
--    transaction. A statement that changes the item without last_modified (merge_launch, native updates of
--    description, unique_id and launch_id) leaves an older value, so the item is still stamped.
--
-- About the comparison of xmin:
--  * pg_current_xact_id() is a 64-bit number with an epoch, xmin has only its lower 32 bits. The cast to xid
--    drops the epoch. An old frozen row can have the same 32 bits after a wraparound, but its last_modified
--    is older than the transaction start, so it is still updated.
--  * pg_current_xact_id() is the id of the top-level transaction. A row written in a savepoint or in
--    a plpgsql block with EXCEPTION has the id of the subtransaction, so it is updated once more. Nothing is
--    skipped by mistake, also after ROLLBACK TO SAVEPOINT: the version visible then is the one checked.

-- TEST_ITEM_RESULTS
CREATE OR REPLACE FUNCTION update_last_modified_from_results()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE test_item
    SET last_modified = CURRENT_TIMESTAMP
    WHERE item_id IN (NEW.result_id, OLD.result_id)
      AND (xmin <> pg_current_xact_id()::xid OR last_modified < CURRENT_TIMESTAMP);

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;


-- ISSUE, ISSUE_TICKET
CREATE OR REPLACE FUNCTION update_last_modified_from_issue()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE test_item
    SET last_modified = CURRENT_TIMESTAMP
    WHERE item_id IN (OLD.issue_id, NEW.issue_id)
      AND (xmin <> pg_current_xact_id()::xid OR last_modified < CURRENT_TIMESTAMP);

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;


-- PATTERN_TEMPLATE_TEST_ITEM
CREATE OR REPLACE FUNCTION update_last_modified_from_pattern_template_test_item()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE test_item
    SET last_modified = CURRENT_TIMESTAMP
    WHERE item_id IN (OLD.item_id, NEW.item_id)
      AND (xmin <> pg_current_xact_id()::xid OR last_modified < CURRENT_TIMESTAMP);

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
    )
      AND (xmin <> pg_current_xact_id()::xid OR last_modified < CURRENT_TIMESTAMP);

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
        WHERE item_id = COALESCE(NEW.item_id, OLD.item_id)
          AND (xmin <> pg_current_xact_id()::xid OR last_modified < CURRENT_TIMESTAMP);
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
        WHERE item_id = NEW.test_item_id
          AND (xmin <> pg_current_xact_id()::xid OR last_modified < CURRENT_TIMESTAMP);
    END IF;

    IF (TG_OP = 'DELETE' OR (TG_OP = 'UPDATE' AND OLD.test_item_id IS DISTINCT FROM NEW.test_item_id))
       AND OLD.test_item_id IS NOT NULL THEN
        UPDATE test_item
        SET last_modified = CURRENT_TIMESTAMP
        WHERE item_id = OLD.test_item_id
          AND (xmin <> pg_current_xact_id()::xid OR last_modified < CURRENT_TIMESTAMP);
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
        )
          AND (xmin <> pg_current_xact_id()::xid OR last_modified < CURRENT_TIMESTAMP);
    END IF;

    IF TG_OP = 'DELETE' OR (TG_OP = 'UPDATE' AND OLD.execution_id IS DISTINCT FROM NEW.execution_id) THEN
        UPDATE test_item
        SET last_modified = CURRENT_TIMESTAMP
        WHERE item_id = (
            SELECT test_item_id
            FROM tms_test_case_execution
            WHERE id = OLD.execution_id
        )
          AND (xmin <> pg_current_xact_id()::xid OR last_modified < CURRENT_TIMESTAMP);
    END IF;

    RETURN COALESCE(NEW, OLD);
END;
$$ LANGUAGE plpgsql;
