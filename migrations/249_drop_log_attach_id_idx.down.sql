-- CONCURRENTLY must stay the only statement of the file: several statements run as one transaction.
-- No IF NOT EXISTS: it would silently keep an INVALID index of an interrupted build.
CREATE INDEX CONCURRENTLY log_attach_id_idx ON log (attachment_id);
