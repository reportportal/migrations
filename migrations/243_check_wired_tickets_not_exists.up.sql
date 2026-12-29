-- A ticket is deleted with its last link. NOT EXISTS stops at the first link found, count() read all of them.
CREATE OR REPLACE FUNCTION check_wired_tickets()
    RETURNS TRIGGER AS
$BODY$
BEGIN
    DELETE
    FROM ticket
    WHERE ticket.id = old.ticket_id
      AND NOT EXISTS (SELECT 1 FROM issue_ticket WHERE issue_ticket.ticket_id = old.ticket_id);
    RETURN NULL;
END;
$BODY$
    LANGUAGE plpgsql;
