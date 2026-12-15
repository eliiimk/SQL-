-- Copie brute des lignes de la table commandes de PostgreSQL.
-- Une ligne par version d'une commande : la commande 42 payée puis expédiée = 2 lignes.
CREATE TABLE commandes_raw (
    id            NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    source        VARCHAR2(100) NOT NULL,
    external_id   VARCHAR2(200) NOT NULL,
    updated_at_src TIMESTAMP WITH TIME ZONE,
    ingested_at   TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    run_id        VARCHAR2(100) NOT NULL,
    payload       JSON NOT NULL,
    payload_hash  VARCHAR2(64) NOT NULL,
    CONSTRAINT uq_commandes_raw UNIQUE (source, external_id, payload_hash)
);

COMMENT ON COLUMN commandes_raw.source         IS 'Origine des données (ex. postgres.shop.commandes)';
COMMENT ON COLUMN commandes_raw.external_id    IS 'Clé primaire de la commande dans PostgreSQL (id)';
COMMENT ON COLUMN commandes_raw.updated_at_src IS 'Valeur de updated_at dans PostgreSQL : sert de watermark';
COMMENT ON COLUMN commandes_raw.ingested_at    IS 'Date d''arrivée de la ligne, remplie par la base';
COMMENT ON COLUMN commandes_raw.run_id         IS 'Identifiant de l''exécution du script';
COMMENT ON COLUMN commandes_raw.payload        IS 'Ligne de commandes en JSON, sans transformation';
COMMENT ON COLUMN commandes_raw.payload_hash   IS 'SHA-256 du payload : une version = un hash';