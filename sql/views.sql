CREATE VIEW IF NOT EXISTS v_article_roadmap AS
SELECT
    a.priority,
    a.status,
    d.domain_name,
    a.title,
    a.slug,
    a.source_focus
FROM articles a
JOIN domains d ON a.domain_key = d.domain_key
ORDER BY a.priority ASC, d.priority ASC, a.title ASC;

CREATE VIEW IF NOT EXISTS v_concept_map AS
SELECT concept_family, concept_name, definition_note
FROM concepts
ORDER BY concept_family ASC, concept_name ASC;

CREATE VIEW IF NOT EXISTS v_framework_map AS
SELECT framework_type, framework_name, primary_relevance, url
FROM frameworks
ORDER BY framework_type ASC, framework_name ASC;

CREATE VIEW IF NOT EXISTS v_source_register AS
SELECT source_type, institution_or_author, title, year, url
FROM sources
ORDER BY source_type ASC, institution_or_author ASC;
