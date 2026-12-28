proc means data=mylib.Team8;
 var SalePrice;
 class Heating_QC ;
 title 'Descriptive Statistics of SalePrice by Heating_QC';
run;

proc means data=mylib.Team8;
 var SalePrice;
 class Season_Sold ;
 title 'Descriptive Statistics of SalePrice by Season_Sold';
run;

