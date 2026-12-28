proc glm data=mylib.Team8
plots(only)=diagnostics;
 class Heating_QC;
 model SalePrice=Heating_QC;
 means Heating_QC / hovtest=levene;
 title "One-Way ANOVA with SalePrice as Heating_QC using levene";
run;
quit;

proc glm data=mylib.Team8
plots(only)=diagnostics;
 class Heating_QC;
 model SalePrice=Heating_QC;
 lsmeans Heating_QC / slice=Heating_QC;
 title "One-Way ANOVA with SalePrice as Heating_QC including lsmeans";
run;
quit;

