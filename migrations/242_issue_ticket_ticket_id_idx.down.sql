-- CONCURRENTLY must stay the only statement of the file: several statements run as one transaction.
DROP INDEX CONCURRENTLY IF EXISTS issue_ticket_ticket_id_idx;
