proc freq data = mylib.Team8;
tables Bonus;
run;
proc freq data = mylib.Team8;
tables Fireplaces;
run;
proc freq data = mylib.Team8;
tables Lot_Shape_2 ;
run;
proc freq data = mylib.Team8;
tables Bonus *Fireplaces;
run;
proc freq data = mylib.Team8;
tables Bonus *Lot_Shape_2;
run;

proc freq data=mylib.Team8;
tables Fireplaces*Bonus / chisq cl;
Run;

