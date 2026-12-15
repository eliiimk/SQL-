-- À EXÉCUTER depuis la connexion oracle-free-integration.
-- Une ligne = une issue GitHub (clé métier : issue_id, l'id donné par l'API).
CREATE TABLE github_issues (
    issue_id         NUMBER NOT NULL,
    issue_number     NUMBER,
    title            VARCHAR2(1000),
    state            VARCHAR2(10) NOT NULL,
    is_pull_request  NUMBER(1) NOT NULL,
    author           VARCHAR2(200),
    comments_count   NUMBER,
    created_at       TIMESTAMP WITH TIME ZONE NOT NULL,
    updated_at       TIMESTAMP WITH TIME ZONE,
    closed_at        TIMESTAMP WITH TIME ZONE,
    payload_hash     VARCHAR2(64) NOT NULL,
    loaded_at        TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    CONSTRAINT uq_github_issues_issue_id UNIQUE (issue_id)
);

COMMENT ON TABLE  github_issues                 IS 'Une ligne par issue ou pull request GitHub, dernière version connue';
COMMENT ON COLUMN github_issues.issue_id        IS 'Clé métier : id de l''objet dans l''API GitHub';
COMMENT ON COLUMN github_issues.is_pull_request IS '1 si l''objet est une pull request (clé pull_request présente)';
COMMENT ON COLUMN github_issues.payload_hash    IS 'Hash de la version de staging utilisée : sert à détecter un changement';
COMMENT ON COLUMN github_issues.loaded_at       IS 'Dernière écriture de la ligne par la transformation';