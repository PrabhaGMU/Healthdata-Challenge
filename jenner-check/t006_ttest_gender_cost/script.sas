/* Adapted from SAS Codes/Holmusk-2.sas (PrabhaGMU/Healthdata-Challenge), line 361-364.
   The author's README calls out this exact test: PROC TTEST comparing total bill
   cost (Final_cost) between the two Gender1 codes (0=Male, 1=Female). Original runs
   against regression_only_Final, built several steps earlier via recoding + input()
   type conversions. Here a small inline table with the same two columns stands in,
   so the author's exact PROC TTEST call runs unmodified. */

data regression_only_Final;
   input Gender1 Final_cost;
   datalines;
0 12500
0 45200
0 8100
0 76300
0 30250
1 15400
1 52300
1 9800
1 61200
1 24100
;
run;

/*ttest for dependent continous varible and independent categorical variable*/

PROC TTEST DATA=regression_only_Final ALPHA=.05;
   VAR Final_cost;
   CLASS Gender1;
RUN;
