DROP VIEW IF EXISTS etude_scientifique_fille, bousier, taux_fille, taux_secondaire, taux_boursier;

--SELECT code_dept FROM departement WHERE region IN ('Centre','Pays-de-la-Loire' );
--SELECT filiere FROM formation JOIN offre using(code_formation) JOIN etablissement using(code_uai) JOIN commune using (code_uai) JOIN departement using (code_dept) WHERE region IN('Centre','Pays-de-la-Loire');
--SELECT code_uai FROM commune WHERE code_dept IN (SELECT code_dept FROM departement WHERE region IN ('Centre','Pays-de-la-Loire' ));
/*
CREATE VIEW etude_scientifique_fille AS SELECT  f.filiere, SUM(sc.nb_candidats) AS candidatsAll, SUM(sc.nb_cand_femmes) AS candidat_femme, SUM(sc.nb_candidats - sc.nb_cand_femmes) AS candidat_homme, ROUND(SUM(sc.nb_cand_femmes) * 100.0/SUM(sc.nb_candidats), 1) AS pourcentage_femme,  ROUND(SUM(sc.nb_candidats - sc.nb_cand_femmes) * 100.0/SUM(sc.nb_candidats), 1) AS pourcentage_homme
FROM stats_candidats sc  JOIN offre o ON sc.code_formation = o.code_formation AND sc.code_uai = o.code_uai JOIN formation f ON f.code_formation = o.code_formation 
JOIN commune c ON c.code_uai = o.code_uai 
JOIN departement d ON d.code_dept = c.code_dept 
WHERE d.region IN ('Centre','Pays-de-la-Loire') AND f.filiere LIKE '%Scien%'
GROUP BY f.filiere;
*/


/*SELECT  ROUND(SUM(sa.nb_admis_bg) * 100.0/SUM(sc.nb_bg_ph1), 1) AS pourcentage_bac_generaux,  ROUND(SUM(sa.nb_admis_bt) * 100.0/SUM(sc.nb_bt_ph1), 1) AS pourcentage_bac_techno
FROM stats_admis sa  JOIN offre o ON sa.code_formation = o.code_formation AND sa.code_uai = o.code_uai JOIN stats_candidats sc ON sa.code_formation = sc.code_formation AND sa.code_uai = sc.code_uai JOIN formation f ON f.code_formation = o.code_formation 
JOIN commune c ON c.code_uai = o.code_uai 
JOIN departement d ON d.code_dept = c.code_dept 
WHERE d.region IN ('Centre','Pays-de-la-Loire') AND f.selectivite ='formation sélective';*/

/*
SELECT 
  f.filiere,
  SUM(sa.nb_admis)            AS total_admis,
  SUM(sa.nb_admis_boursiers)  AS nb_boursiers,
  ROUND(SUM(sa.nb_admis_boursiers) * 100.0 /SUM(sa.nb_admis), 1) AS pct_boursiers
FROM stats_admis sa JOIN offre o  ON sa.code_uai = o.code_uai AND sa.code_formation = o.code_formation JOIN formation f  ON o.code_formation = f.code_formation JOIN commune com  ON o.code_uai = com.code_uai JOIN departement d ON com.code_dept = d.code_dept 
WHERE d.region IN ('Centre','Pays-de-la-Loire') AND sa.nb_admis <> 0
GROUP BY f.filiere
ORDER BY f.filiere ASC;
--SELECT  n7, n6 FROM stat_candidats, establissement WHERE   IN ('Centre','Pays-de-la-Loire' );
*/

/*
CREATE VIEW bousier AS SELECT 
  f.filiere,
  SUM(sa.nb_admis)            AS total_admis,
  SUM(sa.nb_admis_boursiers)  AS nb_boursiers,
  ROUND(SUM(sa.nb_admis_boursiers) * 100.0 /SUM(sa.nb_admis), 1) AS pct_boursiers
FROM stats_admis sa JOIN offre o  ON sa.code_uai = o.code_uai AND sa.code_formation = o.code_formation JOIN formation f  ON o.code_formation = f.code_formation JOIN commune com  ON o.code_uai = com.code_uai JOIN departement d ON com.code_dept = d.code_dept 
WHERE d.region IN ('Centre','Pays-de-la-Loire') AND sa.nb_admis <> 0
GROUP BY f.filiere
ORDER BY f.filiere ASC;
*/
--SELECT * FROM boursier;

--IUT Nantes
--IUT de Tours
/*SELECT ROUND(SUM(sc.nb_cand_femmes) * 100.00 / SUM(sc.nb_candidats), 1) AS taux_filles_candidatees FROM Stats_candidats AS sc JOIN offre AS o ON sc.code_uai = o.code_uai AND sc.code_formation = o.code_formation JOIN formation AS f ON o.code_formation = f.code_formation JOIN commune AS com  ON o.code_uai = com.code_uai JOIN departement AS d ON com.code_dept = d.code_dept JOIN etablissement AS e ON e.code_uai = com.code_uai 
WHERE  d.region IN ('Centre','Pays-de-la-Loire') AND e.nom_etablissement = 'I.U.T de Tours'; 

SELECT ROUND(SUM(sc.nb_cand_femmes) * 100.00 / SUM(sc.nb_candidats), 1) AS taux_filles_candidatees FROM Stats_candidats AS sc JOIN offre AS o ON sc.code_uai = o.code_uai AND sc.code_formation = o.code_formation JOIN formation AS f ON o.code_formation = f.code_formation JOIN commune AS com  ON o.code_uai = com.code_uai JOIN departement AS d ON com.code_dept = d.code_dept JOIN etablissement AS e ON e.code_uai = com.code_uai 
WHERE  d.region IN ('Centre','Pays-de-la-Loire') AND e.nom_etablissement = 'I.U.T. Nantes'; */

/*
SELECT ROUND(SUM(n41) * 100.00 / SUM(n35),1) AS taux_btn, ROUND(SUM(n39) * 100.00 / SUM(n35),1) AS taux_gnx FROM import WHERE n7 IN ('Centre','Pays-de-la-Loire') AND n4 = 'I.U.T de Tours';

SELECT ROUND(SUM(n41) * 100.00 / SUM(n35),1) AS taux_btn, ROUND(SUM(n39) * 100.00 / SUM(n35),1) AS taux_gnx FROM import WHERE n7 IN ('Centre','Pays-de-la-Loire') AND n4 = 'I.U.T. Nantes';
*/
-- CREATE VIEW taux_fille AS SELECT 
--   e.nom_etablissement AS iut,
--   SUM(sc.nb_candidats)   AS total_candidats,
--   SUM(sc.nb_cand_femmes) AS nb_femmes,
--   ROUND(SUM(sc.nb_cand_femmes) * 100.0 
--         / NULLIF(SUM(sc.nb_candidats), 0), 1) AS pct_femmes
-- FROM stats_candidats sc
-- JOIN offre o      ON sc.code_uai = o.code_uai 
--                  AND sc.code_formation = o.code_formation
-- JOIN formation f  ON o.code_formation = f.code_formation
-- JOIN etablissement e ON o.code_uai = e.code_uai
-- WHERE e.nom_etablissement IN ('I.U.T de Tours', 'I.U.T. Nantes')
-- GROUP BY e.nom_etablissement;

-- CREATE VIEW taux_secondaire AS SELECT 
--   e.nom_etablissement AS iut,
--   SUM(scl.nb_bg_classes) AS nb_bg,
--   SUM(scl.nb_bt_classes) AS nb_bt,
--   SUM(scl.nb_bp_classes) AS nb_bp,
--   SUM(scl.nb_bg_classes + scl.nb_bt_classes + scl.nb_bp_classes) AS total_classes,
--   ROUND(SUM(scl.nb_bg_classes) * 100.0 
--         / NULLIF(SUM(scl.nb_bg_classes + scl.nb_bt_classes + scl.nb_bp_classes), 0), 1) AS pct_bg,
--   ROUND(SUM(scl.nb_bt_classes) * 100.0 
--         / NULLIF(SUM(scl.nb_bg_classes + scl.nb_bt_classes + scl.nb_bp_classes), 0), 1) AS pct_bt,
--   ROUND(SUM(scl.nb_bp_classes) * 100.0 
--         / NULLIF(SUM(scl.nb_bg_classes + scl.nb_bt_classes + scl.nb_bp_classes), 0), 1) AS pct_bp
-- FROM stats_classes scl
-- JOIN offre o      ON scl.code_uai = o.code_uai 
--                  AND scl.code_formation = o.code_formation
-- JOIN formation f  ON o.code_formation = f.code_formation
-- JOIN etablissement e ON o.code_uai = e.code_uai
-- WHERE e.nom_etablissement IN ('I.U.T de Tours', 'I.U.T. Nantes')
-- GROUP BY e.nom_etablissement;

-- CREATE VIEW taux_boursier AS SELECT 
--   e.nom_etablissement AS iut,
--   SUM(sa.nb_admis)           AS total_admis,
--   SUM(sa.nb_admis_boursiers) AS nb_boursiers,
--   ROUND(SUM(sa.nb_admis_boursiers) * 100.0 
--         / NULLIF(SUM(sa.nb_admis), 0), 1) AS pct_boursiers
-- FROM stats_admis sa
-- JOIN offre o      ON sa.code_uai = o.code_uai 
--                  AND sa.code_formation = o.code_formation
-- JOIN formation f  ON o.code_formation = f.code_formation
-- JOIN etablissement e ON o.code_uai = e.code_uai
-- WHERE e.nom_etablissement IN ('I.U.T de Tours', 'I.U.T. Nantes')
-- GROUP BY e.nom_etablissement;

--\copy (SELECT * FROM etude_scientifique_fille) to taux_boursier.csv DELIMITER ';' NULL '';