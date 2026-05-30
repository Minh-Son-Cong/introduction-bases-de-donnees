DROP TABLE IF EXISTS Stats_admis, Stats_classes, Stats_candidats, offre, commune, etablissement, departement, formation CASCADE;

CREATE TABLE departement (code_dept, nom_dept, region, nom_academie)AS SELECT  DISTINCT n5, n6, n7, n8 FROM import;

CREATE TABLE etablissement (code_uai, nom_etablissement, statut, etab_id_paysage, compo_id_paysage) AS SELECT DISTINCT n3, n4, n2, n117, n118 FROM import;

CREATE TABLE commune (nom_commune, code_dept, code_uai) AS SELECT DISTINCT n9, n5, n3 FROM import;

CREATE TABLE formation (code_formation, filiere, concours_communs, selectivite, lien_formation_parcoursup) AS SELECT n110, n10, n111, n11, n112 FROM import;

CREATE TABLE offre (code_uai, code_formation, annee, coords_gps, capacite, regroupement1, regroupement2, regroupement3, rang_dernier_g1, rang_dernier_g2, rang_dernier_g3, list_com, tri) AS SELECT n3, n110, n1, n17, n18, n102, n104, n106, n103, n105, n107, n108, n109 FROM import;

CREATE TABLE Stats_candidats(code_uai, code_formation, annee, nb_candidats, nb_cand_femmes, nb_cand_ph1, nb_cand_internat, nb_bg_ph1, nb_bg_brs_ph1, nb_bt_ph1, nb_bt_brs_ph1, nb_bp_ph1, nb_bp_brs_ph1, nb_autres_ph1, nb_cand_ph2, nb_bg_ph2, nb_bt_ph2, nb_bp_ph2, nb_autres_ph2) AS SELECT n3, n110, n1, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34 FROM import;

CREATE TABLE Stats_classes(code_uai, code_formation, annee, nb_classes_ph1, nb_classes_ph2, nb_classes_internat, nb_classes_h_internat, nb_bg_classes, nb_bg_brs_cl, nb_autres_cl, nb_propositions, nb_tg_prop, nb_tg_brs_prop, nb_tt_prop, nb_tt_brs_prop, nb_tp_prop, nb_tp_brs_prop, nb_autres_autres_prop) AS SELECT n3, n110, n1, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n95, n96, n97, n98, n99, n100, n101 FROM import;

CREATE TABLE Stats_admis(code_uai, code_formation, annee, nb_admis, nb_admises, nb_admis_ph1, nb_admis_ph2, nb_admis_ouverture, nb_admis_avt_bac, nb_admis_avt_fin, nb_admis_internat, nb_admis_boursiers, nb_admis_bg, nb_admis_bt, nb_admis_bp, nb_admis_autres, nb_sans_info_mention, nb_sans_mention, nb_mention_ab, nb_mention_b, nb_mention_tb, nb_mention_tbf, nb_bg_mention, nb_bt_mention, nb_bp_mention, nb_meme_etab, nb_meme_etab_f, nb_meme_acad, nb_meme_acad_pv) AS SELECT n3, n110, n1, n47, n48, n49, n50, n51, n52, n53, n54, n55, n57, n58, n59, n60, n61, n62, n63, n64, n65, n66, n67, n68, n69, n70, n71, n72, n73 FROM import;

-- l'ensemble des clefs primaires
ALTER TABLE departement 
ADD CONSTRAINT pk_dept 
PRIMARY KEY (code_dept);

ALTER TABLE etablissement 
ADD CONSTRAINT pk_etab 
PRIMARY KEY (code_uai);

ALTER TABLE commune 
ADD CONSTRAINT pk_comm 
PRIMARY KEY (code_dept, code_uai);

ALTER TABLE formation 
ADD CONSTRAINT pk_form 
PRIMARY KEY (code_formation);

ALTER TABLE offre 
ADD CONSTRAINT pk_offre 
PRIMARY KEY (code_uai, code_formation, annee);

ALTER TABLE stats_candidats
ADD CONSTRAINT pk_stats_candidats 
PRIMARY KEY (code_uai, code_formation, annee);

ALTER TABLE stats_classes
ADD CONSTRAINT pk_stats_classes 
PRIMARY KEY (code_uai, code_formation, annee);

ALTER TABLE stats_admis
ADD CONSTRAINT pk_stats_admis 
PRIMARY KEY (code_uai, code_formation, annee);

-- l'ensemble des clefs etrangère

ALTER TABLE commune 
ADD CONSTRAINT fk_dept 
FOREIGN KEY (code_dept) 
REFERENCES departement(code_dept);

ALTER TABLE commune 
ADD CONSTRAINT fk_etab 
FOREIGN KEY (code_uai) 
REFERENCES etablissement(code_uai);

ALTER TABLE offre 
ADD CONSTRAINT fk_etab_offre 
FOREIGN KEY (code_uai) 
REFERENCES etablissement(code_dept);

ALTER TABLE offre 
ADD CONSTRAINT fk_form 
FOREIGN KEY (code_formation) 
REFERENCES formation(code_formation);

ALTER TABLE stats_candidats
ADD CONSTRAINT fk_stca_offre
FOREIGN KEY (code_uai, code_formation, annee)
REFERENCES offre (code_uai, code_formation, annee);

ALTER TABLE stats_classes
ADD CONSTRAINT fk_stcl_offre
FOREIGN KEY (code_uai, code_formation, annee)
REFERENCES offre (code_uai, code_formation, annee);

ALTER TABLE stats_admis
ADD CONSTRAINT fk_stad_offre
FOREIGN KEY (code_uai, code_formation, annee)
REFERENCES offre (code_uai, code_formation, annee);