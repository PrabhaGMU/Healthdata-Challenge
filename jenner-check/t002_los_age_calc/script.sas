/* Adapted from SAS Codes/Holmusk-2.sas (PrabhaGMU/Healthdata-Challenge), lines 111-128.
   Original operates on Health.Final_join_health, built earlier in the pipeline
   from four joined CSV-imported tables where date_of_admission/date_of_discharge/
   date_of_birth arrive as character strings from PROC IMPORT. Here a small inline
   table stands in for that joined table, with the same character date columns,
   so the author's LOS and Age calculations (intck on input()-parsed dates) run
   unmodified against real-shaped values. */

data Final_join_health;
   length date_of_admission date_of_discharge date_of_birth $10;
   input patient_id date_of_admission $ date_of_discharge $ date_of_birth $;
   datalines;
1001 2019/01/05 2019/01/12 1975/06/01
1002 2019/02/11 2019/02/20 1982/11/23
1003 2019/03/02 2019/03/05 1968/02/14
1004 2019/03/20 2019/04/02 1990/08/09
1005 2019/04/14 2019/04/18 1959/12/30
;
run;

/*preprocessing the data Step 1: calculating LOS (Length of Stay)*/

data Final_join_Health_LOS1;
    set Final_join_health ;
    sas_admitdate=input(date_of_admission,YYMMDDD.);
    sas_releasedate=input(date_of_discharge,YYMMDDD.);
    LOS=intck('day',sas_admitdate, sas_releasedate );
    put los;
run;

/*step 2: calculating age*/
data Final_join_Health_LOS_Age;
    set Final_join_Health_LOS1 ;
    sas_DOB=input(date_of_birth,YYMMDDD.);
    sas_Date_of_admission=input(date_of_admission,YYMMDDD.);
    Age1=intck('day',sas_DOB,sas_Date_of_admission );
    Age=floor(age1/365);
run;

proc print data=Final_join_Health_LOS_Age;
   var patient_id date_of_admission date_of_discharge LOS date_of_birth Age;
run;
