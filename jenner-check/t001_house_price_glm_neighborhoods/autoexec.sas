/* cap input rows for the captured run */
options obs=100;

/* sample of train.csv / test.csv (Id, Neighborhood, GrLivArea, SalePrice), written next to the script so its PROC IMPORT steps can read them */
data _null_;
  file "train.csv";
  input;
  put _infile_;
  datalines;
Id,Neighborhood,GrLivArea,SalePrice
15,NAmes,1253,157000
17,NAmes,1004,149000
20,NAmes,1339,139000
27,NAmes,900,134800
29,NAmes,1600,207500
34,NAmes,1700,165500
38,NAmes,1297,153000
39,NAmes,1057,109000
40,Edwards,1152,82000
98,Edwards,960,94750
99,Edwards,835,83000
111,Edwards,1855,136900
118,Edwards,1125,155000
146,Edwards,1709,130000
156,Edwards,1096,79000
166,Edwards,1355,127500
10,BrkSide,1077,118000
16,BrkSide,854,132000
30,BrkSide,520,68500
52,BrkSide,1176,114500
78,BrkSide,1285,127000
147,BrkSide,875,105000
150,BrkSide,1344,115000
185,BrkSide,1252,127000
1,CollgCr,1710,208500
3,CollgCr,1786,223500
14,CollgCr,1494,279500
;
run;

data _null_;
  file "test.csv";
  input;
  put _infile_;
  datalines;
Id,Neighborhood,GrLivArea
1461,NAmes,896
1462,NAmes,1329
1470,NAmes,882
1471,NAmes,1337
1510,NAmes,1232
1511,NAmes,1209
;
run;
