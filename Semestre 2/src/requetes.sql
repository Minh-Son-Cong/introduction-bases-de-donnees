--Ex3

DROP TABLE IF EXISTS ;

--Q1:
SELECT n56, (n47-n60) AS n56_recalcul FROM import; --Effectif des admis neo bacheliers--
-- n47 correspond a l'ensemble des admis, n56 coresspond aux personnes viennent d'etre admis cette annee(bac general, bac technologie, bac professionnel) et n60 signifie les autres admis tels que redoublants, reprises d'etudes, etrangers,... => n47 = n56 + n60

--Q2:
SELECT n56 AS verifie_n56 FROM import WHERE n56 <> ALL(SELECT n47-n60 FROM import); 

--Q3

SELECT n74, ROUND(((n51*1.0/n47)*100),0) AS n74_recalcul FROM import WHERE n47 <> 0;
--n51 = effectif des admis ayant recu leur proposition d'admission a l'ouverture de la procedure principale
--n47 = l'ensemble des admis 
-- => n74 = % admis ayant recu leur proposition d'admission a l'ouverture de la procedure principale = n51(effectif) / n47(total) * 100

--Q4:

SELECT n74 AS verifie_n74 FROM import WHERE n74 <> ALL(SELECT ROUND(((n51*1.0/n47)*100),0) AS n74_recalcul FROM import WHERE n47 <> 0);

--Q5:

SELECT n76, ROUND(((n53*1.0/n47)*100),0) AS n76_recalcul FROM import WHERE n47 <> 0;

--n51 = effectif des admis ayant recu leur proposition d'admission avant la fin de la procedure principale
--n47 = l'ensemble des admis 
-- => n74 = % admis ayant recu leur proposition d'admission avant la fin de la procedure principale = n51(effectif) / n47(total) * 100

SELECT n76 AS verifie_n76 FROM import WHERE n76 <> ALL(SELECT ROUND(((n53*1.0/n47)*100),0) AS n76_recalcul FROM import WHERE n47 <> 0);

--Ces donnees sont exacts a partir de 0 decimal sauf une donnee : 12

--Q6: 

SELECT ROUND(((nb_admis_avt_fin*1.0/nb_admis)*100),0) AS n76_recalcul FROM Stats_admis WHERE nb_admis <> 0;

SELECT n76 AS verifie_n76 FROM import WHERE n76 <> ALL(SELECT ROUND(((nb_admis_avt_fin*1.0/nb_admis)*100),0) AS n76_recalcul FROM Stats_admis WHERE nb_admis <> 0);

--Q7:

SELECT ROUND(((n55*1.0/n56)*100),0) AS n81_recalcul FROM import WHERE n56 <> 0;

SELECT n81 AS verifie_n81 FROM import WHERE n81 <> ALL(SELECT ROUND(((n55*1.0/n56)*100),0) AS n81_recalcul FROM import WHERE n56 <> 0);

--Ces donnees sont exacts a partir de 0 decimal

SELECT ROUND(((nb_admis_boursiers*1.0/nb_admis_bg)*100),0) AS n81_recalcul FROM Stats_admis WHERE nb_admis_bg <> 0;

SELECT n81 AS verifie_n81 FROM import WHERE n81 <> ALL(SELECT ROUND(((nb_admis_boursiers*1.0/nb_admis_bg)*100),0) AS n81_recalcul FROM Stats_admis WHERE nb_admis_bg <> 0);