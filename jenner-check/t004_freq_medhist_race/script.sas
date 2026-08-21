/* Adapted from SAS Codes/Holmusk-2.sas (PrabhaGMU/Healthdata-Challenge), line 303-305.
   Original runs PROC FREQ with a two-way table (medical_history_7*race, norow nocol)
   against Health.Healthdata_descriptive_only, the descriptive-analysis table built
   several steps earlier in the pipeline. Here a small inline table with the same
   two columns stands in for it, so the author's exact PROC FREQ call runs unmodified. */

data Healthdata_descriptive_only;
   length race $10;
   input medical_history_7 race $;
   datalines;
0 Chinese
1 Chinese
0 Indians
1 Malay
0 Others
1 Chinese
0 Indians
1 Malay
0 Chinese
1 Others
;
run;

/* Descriptive Analysis- inserted different variables to
form a table with all variables*/

proc freq data=Healthdata_descriptive_only;
tables medical_history_7*race/ norow nocol;
run;
