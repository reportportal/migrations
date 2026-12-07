-- Plugin id (integration_type.name) now follows the repository name.

CREATE TEMP TABLE plugin_id_mapping AS
SELECT *
FROM (VALUES ('jira', 'plugin-bts-jira'),
             ('JIRA Cloud', 'plugin-bts-jira-cloud'),
             ('jira-cloud', 'plugin-bts-jira-cloud'),
             ('Azure DevOps', 'plugin-bts-azure'),
             ('azure-devops', 'plugin-bts-azure'),
             ('GitLab', 'plugin-bts-gitlab'),
             ('gitlab', 'plugin-bts-gitlab'),
             ('Monday', 'plugin-bts-monday'),
             ('monday', 'plugin-bts-monday'),
             ('rally', 'plugin-bts-rally'),
             ('slack', 'plugin-notification-slack'),
             ('telegram', 'plugin-notification-telegram'),
             ('teams', 'plugin-notification-teams'),
             ('mobitru', 'plugin-other-mobitru'),
             ('saucelabs', 'plugin-other-saucelabs'),
             ('llm', 'plugin-other-llm'),
             ('test-execution', 'plugin-other-testexecution'),
             ('quality gate', 'plugin-other-qualitygates'),
             ('quality-gate', 'plugin-other-qualitygates'),
             ('RobotFramework', 'plugin-import-robot'),
             ('robot-framework', 'plugin-import-robot'),
             ('junit', 'plugin-import-junit'),
             ('billing', 'plugin-other-billing'),
             ('organization', 'plugin-other-organization'),
             ('organization-dashboards', 'plugin-other-orgdashboards'),
             ('ldap', 'plugin-auth-ldap'),
             ('saml', 'plugin-auth-saml'),
             ('github', 'plugin-auth-github'),
             ('epam', 'plugin-auth-epam')) AS v(old_name, new_name);

-- Rename in place, integrations stay attached
UPDATE integration_type it
SET name = pm.new_name
FROM plugin_id_mapping pm
WHERE it.name = pm.old_name
  AND it.plugin_type = 'EXTENSION';

-- Tickets store the plugin id
UPDATE ticket t
SET plugin_name = pm.new_name
FROM plugin_id_mapping pm
WHERE t.plugin_name = pm.old_name;

DROP TABLE plugin_id_mapping;
