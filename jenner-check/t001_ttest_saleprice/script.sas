proc ttest data=mylib.Team8 h0=135000
 plots(only shownull)=interval;
 var SalePrice;
 title 'Testing Whether the Mean Sale Price is 135000';
run;

proc ttest data=mylib.Team8 plots(only shownull)=interval;
class Masonry_Veneer;
var SalePrice;
title "Two-sample t-Test Comparing homes with masonry veneer and those without";
run;

