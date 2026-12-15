-- Un curseur de reprise par connecteur (URL de page, numéro de page, watermark...).
CREATE TABLE checkpoints (
    connector     VARCHAR2(100) PRIMARY KEY,
    cursor_value  VARCHAR2(1000),
    updated_at    TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL
);

COMMENT ON TABLE  checkpoints              IS 'Point de reprise de chaque connecteur';
COMMENT ON COLUMN checkpoints.connector    IS 'Nom du connecteur (ex. github_issues, pg_commandes)';
COMMENT ON COLUMN checkpoints.cursor_value IS 'URL ou numéro de la prochaine page, ou watermark ; NULL = repartir de zéro';
COMMENT ON COLUMN checkpoints.updated_at   IS 'Dernière écriture du checkpoint';