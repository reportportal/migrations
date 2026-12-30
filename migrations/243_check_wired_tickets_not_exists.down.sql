CREATE OR REPLACE FUNCTION check_wired_tickets()
    RETURNS TRIGGER AS
$BODY$
BEGIN
    DELETE
    FROM ticket
    WHERE (SELECT count(issue_ticket.ticket_id) FROM issue_ticket WHERE issue_ticket.ticket_id = old.ticket_id) = 0
      AND ticket.id = old.ticket_id;
    RETURN NULL;
END;
$BODY$
    LANGUAGE plpgsql;
