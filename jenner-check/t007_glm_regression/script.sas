/* Adapted from SAS Codes/Holmusk-2.sas (PrabhaGMU/Healthdata-Challenge), line 368-372.
   This is the analysis the whole repo is named for: "Exploring the Relationship
   Between Length of Stay and Total Bill Cost: A Linear Regression Analysis in
   Hospital Management". Original runs against regression_only_Final, built through
   several joins/recodes/type-conversions earlier in the pipeline. Here a small
   inline table (25 rows, comfortably more than the 18 predictors in the author's
   model) carrying the same predictor columns (LOS_1, race1, Gender1, Age1,
   height1, weight1, medical_history_1-7 recoded to medical_history_3N, symptom_1-5)
   stands in for it, so the author's exact PROC GLM model statement runs unmodified. */

data regression_only_Final;
   input Final_cost LOS_1 race1 Gender1 Age1 height1 weight1
         medical_history_1 medical_history_2 medical_history_3N medical_history_4
         medical_history_5 medical_history_6 medical_history_7
         symptom_1 symptom_2 symptom_3 symptom_4 symptom_5;
   datalines;
16139 0 1 1 1 0 0 0 0 1 0 0 0 0 0 0 0 1 0
30388 1 1 0 3 1 1 1 0 0 1 0 0 1 0 1 1 1 0
24166 1 1 1 1 1 1 0 0 0 0 1 0 0 0 1 1 1 1
29443 1 3 0 3 1 0 0 0 0 1 1 1 0 1 0 0 0 1
29066 1 1 0 3 1 0 1 1 1 0 1 0 0 1 1 1 1 0
24980 1 1 0 1 0 0 1 0 1 1 1 1 0 0 1 1 0 1
30399 0 4 0 3 1 0 0 1 0 0 1 0 0 1 1 0 0 1
25651 1 2 0 1 0 0 1 0 0 0 1 0 1 1 0 0 1 1
22090 1 4 1 1 0 0 0 1 0 0 0 0 0 0 0 0 0 1
27258 0 3 1 1 0 1 0 1 1 0 0 0 1 1 1 1 1 0
26109 0 1 1 3 1 0 0 0 0 1 0 1 0 1 1 0 0 1
21868 0 1 0 1 0 0 1 1 1 0 1 0 0 1 0 1 1 1
24365 1 4 0 1 1 0 0 0 1 0 0 1 0 0 0 0 0 0
30495 0 4 0 3 0 0 0 1 1 1 0 1 0 1 1 0 1 1
25635 0 1 1 3 0 0 0 1 0 1 0 0 1 1 0 1 1 0
27697 1 1 0 2 0 0 0 1 1 0 1 0 1 1 1 0 0 1
22471 1 1 0 2 0 1 0 1 1 0 0 0 0 0 1 0 1 0
28785 1 3 0 2 0 0 0 1 1 0 0 0 0 1 0 0 1 1
26044 0 3 0 3 0 1 0 1 0 0 1 1 1 0 0 0 0 1
27977 1 1 1 2 1 1 0 0 1 0 1 0 0 1 1 1 1 0
32755 0 3 0 3 1 0 0 1 1 0 1 1 0 1 1 1 1 1
30993 1 2 0 2 1 0 1 1 0 1 1 0 1 1 1 1 1 0
27529 1 2 0 2 1 0 0 1 0 0 0 0 0 0 1 0 1 1
25834 0 4 1 2 0 0 0 0 1 0 0 1 0 0 0 1 0 1
34112 1 4 1 3 1 0 1 1 1 0 1 1 0 1 1 0 1 0
;
run;

/*Multiple Linear regression Model*/

 proc glm data=regression_only_Final;
 model Final_cost=LOS_1 race1 Gender1 Age1 height1 weight1 medical_history_1 medical_history_2	medical_history_3N	medical_history_4	medical_history_5 medical_history_6	medical_history_7
	 symptom_1 symptom_2 symptom_3 symptom_4 symptom_5/ SOLUTION CLPARM;

 run;
