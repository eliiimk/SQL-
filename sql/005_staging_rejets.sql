-- Lignes refusées par les règles de validation : on ne jette rien.
CREATE TABLE github_issues_rejets (
    id           NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    source       VARCHAR2(100) NOT NULL,
    external_id  VARCHAR2(200),
    run_id       VARCHAR2(100) NOT NULL,
    rejected_at  TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    reason       VARCHAR2(500) NOT NULL,
    payload      CLOB
);

COMMENT ON TABLE  github_issues_rejets             IS 'Objets refusés avant le staging, avec la raison';
COMMENT ON COLUMN github_issues_rejets.external_id IS 'id reçu (NULL s''il manquait)';
COMMENT ON COLUMN github_issues_rejets.reason      IS 'Règle(s) non respectée(s)';
COMMENT ON COLUMN github_issues_rejets.payload     IS 'Objet reçu tel quel, même s''il est incomplet';