proc glm data=mylib.Team8
 plots(only)=(intplot);
 class Heating_QC Season_Sold;
 model SalePrice=Heating_QC Season_Sold Heating_QC*Season_Sold;
 lsmeans Heating_QC*Season_Sold / slice=Heating_QC;
 store out=new;
 title "Model with Heating QC and Season Sold along with their interaction";
run;

proc plm restore=new plots=all;
 	slice Heating_QC*Season_Sold / sliceby=Heating_QC adjust=tukey;
 	effectplot interaction(sliceby = Heating_QC) / clm;
title "Model with PLM";
run;

