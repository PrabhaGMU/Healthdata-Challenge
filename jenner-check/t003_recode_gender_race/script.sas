/* Adapted from SAS Codes/Holmusk-2.sas (PrabhaGMU/Healthdata-Challenge), lines 133-146.
   Original recodes medical_history_3 ('No'/'Ye' -> 0/1), Gender ('Male'/'m' -> 0,
   'Female'/'f' -> 1) and normalizes free-text Race spellings ('chinese' -> 'Chinese',
   'India'/'Indian' -> 'Indians') on Final_join_Health_LOS_Age. Here a small inline
   table with the same messy-input shape (mixed-case gender codes, inconsistent
   race spellings the author was cleaning up) stands in for that upstream table so
   the same recoding DATA step runs unmodified. */

data Final_join_Health_LOS_Age;
   length Gender $6 race $10 medical_history_3 $2;
   input patient_id Gender $ race $ medical_history_3 $;
   datalines;
1001 Male Chinese No
1002 Female India Ye
1003 m chinese No
1004 f Indian Ye
1005 Male Malay No
;
run;

/*Step 3: recoding variables Medical_history_3, Race and Gender*/

data recoding_Final_join_Health_LOS;
 set Final_join_Health_LOS_Age;
 if medical_history_3='No' or medical_history_3=0 then  medical_history_3=0;
 if medical_history_3='Ye' or medical_history_3=1 then  medical_history_3=1;

 if Gender='Male' or Gender='m'
 then Gender=0;

 if Gender='Female' or Gender='f'
 then Gender=1;

 if race='Chinese' or race='chinese' then Race='Chinese';
 if race='India' or race='Indian' then Race='Indians';
run;

proc print data=recoding_Final_join_Health_LOS;
run;
