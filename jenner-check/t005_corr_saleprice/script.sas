%let variable= Lot_Area Gr_Liv_Area Garage_Area Basement_Area Deck_Porch_Area Age_Sold;

proc corr data=mylib.Team8 PLOTS=SCATTER(NVAR=all);
 var &variable;
 with SalePrice;
 title "Correlations Plots";
run;

