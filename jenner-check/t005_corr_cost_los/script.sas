/* Adapted from SAS Codes/Holmusk-2.sas (PrabhaGMU/Healthdata-Challenge), line 354-356.
   This is the headline analysis of the author's README: Pearson correlation
   between total bill cost (tot_amount) and length of stay (LOS). Original runs
   against Health.Final_table_Descriptive_stat, built earlier in the pipeline from
   the joined/summed billing data. Here a small inline table with the same two
   continuous columns stands in for it, so PROC CORR runs the author's exact call. */

data Final_table_Descriptive_stat;
   input patient_id tot_amount LOS;
   datalines;
1001 12500 7
1002 45200 9
1003 8100 3
1004 76300 13
1005 30250 4
1006 15400 6
1007 52300 11
1008 9800 2
1009 61200 15
1010 24100 5
;
run;

/*Pearson Correlation for dependent continous varible and independent continous variable*/

PROC CORR DATA=Final_table_Descriptive_stat PLOTS=SCATTER(NVAR=all);
   VAR tot_amount LOS;
RUN;
