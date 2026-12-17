-- À EXÉCUTER depuis la connexion oracle-free-mart.
-- Question : pour chaque semaine de création, combien d'issues (hors pull requests)
-- sont encore ouvertes, sur combien d'issues au total ?
CREATE TABLE issues_ouvertes_par_semaine (
    semaine_debut       DATE NOT NULL,
    nb_issues_ouvertes  NUMBER NOT NULL,
    nb_lignes_source    NUMBER NOT NULL,
    calcule_le          TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    CONSTRAINT uq_issues_ouvertes_semaine UNIQUE (semaine_debut)
);

COMMENT ON TABLE  issues_ouvertes_par_semaine                    IS 'Une ligne par semaine de création (lundi) : issues encore ouvertes';
COMMENT ON COLUMN issues_ouvertes_par_semaine.semaine_debut      IS 'Lundi de la semaine ISO de created_at (UTC)';
COMMENT ON COLUMN issues_ouvertes_par_semaine.nb_issues_ouvertes IS 'Issues de cette semaine dont state = open (pull requests exclues)';
COMMENT ON COLUMN issues_ouvertes_par_semaine.nb_lignes_source   IS 'Nombre de lignes de integration.github_issues sur lesquelles la réponse est calculée';
COMMENT ON COLUMN issues_ouvertes_par_semaine.calcule_le         IS 'Dernière écriture de la ligne';