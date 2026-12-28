proc reg data=mylib.Team8;
model SalePrice=Age_Sold  / R P VIF SLENTRY = 0.01 ; 
run;

proc reg data =mylib.Team8 plots(only) = (rsquare cp adjrsq);
model SalePrice = Lot_Area Year_Built Gr_Liv_Area Bedroom_AbvGr 
       Fireplaces Garage_Area Mo_Sold Yr_Sold
                   Basement_Area Total_Bathroom Deck_Porch_Area Age_Sold                                                    /selection = rsquare cp adjrsq;
run; 
quit;

