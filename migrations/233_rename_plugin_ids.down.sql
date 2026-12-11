-- Restore 6.0.0 plugin ids

CREATE TEMP TABLE plugin_id_mapping AS
SELECT *
FROM (VALUES ('plugin-bts-jira', 'jira'),
             ('plugin-bts-jira-cloud', 'JIRA Cloud'),
             ('plugin-bts-azure', 'Azure DevOps'),
             ('plugin-bts-gitlab', 'GitLab'),
             ('plugin-bts-monday', 'Monday'),
             ('plugin-bts-rally', 'rally'),
             ('plugin-notification-slack', 'slack'),
             ('plugin-notification-telegram', 'telegram'),
             ('plugin-notification-teams', 'teams'),
             ('plugin-other-mobitru', 'mobitru'),
             ('plugin-other-saucelabs', 'saucelabs'),
             ('plugin-other-llm', 'llm'),
             ('plugin-other-testexecution', 'test-execution'),
             ('plugin-other-qualitygates', 'quality gate'),
             ('plugin-import-robot', 'RobotFramework'),
             ('plugin-import-junit', 'junit'),
             ('plugin-other-billing', 'billing'),
             ('plugin-other-organization', 'organization'),
             ('plugin-other-orgdashboards', 'organization-dashboards'),
             ('plugin-auth-ldap', 'ldap'),
             ('plugin-auth-saml', 'saml'),
             ('plugin-auth-github', 'github'),
             ('plugin-auth-epam', 'epam')) AS v(old_name, new_name);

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
