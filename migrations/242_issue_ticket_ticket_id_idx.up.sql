-- Used by check_wired_tickets() for each deleted link and by the foreign key check when a ticket is deleted.
-- CONCURRENTLY must stay the only statement of the file: several statements run as one transaction.
-- No IF NOT EXISTS: it would silently keep an INVALID index of an interrupted build.
CREATE INDEX CONCURRENTLY issue_ticket_ticket_id_idx ON issue_ticket (ticket_id);
