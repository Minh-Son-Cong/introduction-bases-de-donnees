-- DROP TABLE IF EXISTS ;

--Q2.2 + Q2.3
CREATE temp TABLE import (
n1 int, n2 text, n3 text, n4 text, n5 text, n6 text, n7 text, n8 text, n9 text, n10 text, n11 text,
n12 text, n13 text, n14 text, n15 text, n16 text, n17 text, n18 int, n19 int, n20 int, n21 int,
n22 text, n23 int, n24 int, n25 int, n26 int, n27 int, n28 int,
n29 int, n30 int, n31 int, n32 int, n33 int, n34 int, n35 int,
n36 int, n37 text, n38 text, n39 int, n40 int, n41 int, n42 int,
n43 int, n44 int, n45 int, n46 int, n47 int, n48 int, n49 int,
n50 int, n51 int, n52 int, n53 int, n54 int, n55 int, n56 int,
n57 int, n58 int, n59 int, n60 int, n61 int, n62 int, n63 int,
n64 int, n65 int, n66 int, n67 int, n68 int, n69 int, n70 text,
n71 text, n72 int, n73 int, n74 float, n75 float, n76 float, n77 float,
n78 float, n79 float, n80 float, n81 float, n82 float, n83 float, n84 float,
n85 float, n86 float, n87 float, n88 float, n89 float, n90 float, n91 float,
n92 float, n93 float, n94 float, n95 float, n96 float, n97 float, n98 float,
n99 float, n100 float, n101 float, n102 text, n103 text, n104 text, n105 text,
n106 text, n107 text, n108 text, n109 text, n110 int, n111 text, n112 text,
n113 text, n114 int, n115 int, n116 int, n117 text, n118 text);

\copy import FROM data.csv DELIMITER ';' NULL '';
--Q2.4
--Q2.5:
--a
SELECT count(DISTINCT n10) AS nbformation FROM import;
--b
SELECT count(DISTINCT n4) AS nbetablissement FROM import;
--c
SELECT count(n10) AS nbformationlillle FROM import WHERE n4 = 'Université de Lille'; 
--d 
SELECT count(n10) AS nbformationiutlille FROM import WHERE n4 = 'Institut universitaire de technologie de Lille - Université de Lille' AND n10 LIKE 'BUT%';
--e 
--f 
SELECT * FROM import WHERE n6 IS NULL;
SELECT * FROM import WHERE n7 IS NULL;
SELECT * FROM import WHERE n17 IS NULL;
SELECT * FROM import WHERE n22 IS NULL;
SELECT * FROM import WHERE n37 IS NULL;


