-- The primary key is (user_id, project_id): members of a project were found by a full scan.
-- CONCURRENTLY must stay the only statement of the file: several statements run as one transaction.
-- No IF NOT EXISTS: it would silently keep an INVALID index of an interrupted build.
CREATE INDEX CONCURRENTLY project_user_project_id_idx ON project_user (project_id);
