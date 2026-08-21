/* Adapted from SAS Codes/Holmusk-2.sas (PrabhaGMU/Healthdata-Challenge)
   Original reads 4 CSVs via PROC IMPORT from /folders/myfolders/MySASProject/HealthData/
   (bill_id.csv, bill_amount.csv, demographics.csv, clinical_data.csv) into a
   Health libname, then joins bill_id+bill_amount and demographics+clinical_data.
   Here the same joins run against small inline mock tables shaped like the
   author's real columns (patient_id/id, bill_id, gender, race, medical_history_*,
   symptom_*, weight, height, date_of_admission, date_of_discharge). */

data billID;
   input patient_id bill_id date_of_admission :yymmdd10.;
   format date_of_admission yymmdd10.;
   datalines;
1001 5001 2019-01-05
1002 5002 2019-02-11
1003 5003 2019-03-02
1004 5004 2019-03-20
1005 5005 2019-04-14
;
run;

data BillAmount;
   input bill_id amount;
   datalines;
5001 12500
5002 45200
5003 8100
5004 76300
5005 30250
;
run;

/* joining Bill_ID and Bill_Amount */
proc sql;
create table Newbill as
select x.patient_id, coalesce(x.bill_ID,y.bill_ID) as Bill_ID, x.date_of_admission, y.amount
from billID as x full join BillAmount as y
on x.Bill_id = y.Bill_id;
quit;

data Demographics;
   length gender $6 race $10 resident_status $12;
   input patient_id gender $ race $ resident_status $ date_of_birth :yymmdd10.;
   format date_of_birth yymmdd10.;
   datalines;
1001 Male Chinese Citizen 1975-06-01
1002 Female Indian Citizen 1982-11-23
1003 Male Malay PR 1968-02-14
1004 Female chinese Citizen 1990-08-09
1005 m Others Citizen 1959-12-30
;
run;

data Clinicaldata;
   length medical_history_3 $2;
   input id gender $ race $ date_of_admission :yymmdd10. date_of_discharge :yymmdd10.
         medical_history_1 medical_history_2 medical_history_3 $ medical_history_4
         medical_history_5 medical_history_6 medical_history_7
         preop_medication_1 preop_medication_2 preop_medication_3
         preop_medication_4 preop_medication_5 preop_medication_6
         symptom_1 symptom_2 symptom_3 symptom_4 symptom_5
         lab_result_1 lab_result_2 lab_result_3 weight height;
   datalines;
1001 Male Chinese 2019-01-05 2019-01-12 0 1 No 0 1 0 1 0 1 0 1 0 1 0 1 0 1 12.1 5.3 1.2 82.5 170.2
1002 Female Indian 2019-02-11 2019-02-20 1 0 Ye 1 0 1 0 1 0 1 0 1 0 1 0 1 13.4 6.1 1.5 65.3 160.5
1003 Male Malay 2019-03-02 2019-03-05 0 0 No 0 0 1 1 0 0 1 0 0 1 0 0 1 0 11.8 5.9 1.1 90.2 175.0
1004 Female Chinese 2019-03-20 2019-04-02 1 1 Ye 0 1 1 0 1 1 0 1 1 0 1 1 0 14.2 6.8 1.4 70.0 165.8
1005 Male Others 2019-04-14 2019-04-18 0 0 No 1 0 0 1 0 0 1 0 0 1 0 0 1 0 10.9 5.2 1.0 88.7 172.3
;
run;

/* joining Demographics and Clinical_data */
proc sql;
create table Demo_Clinical as
select coalesce(x.patient_ID,y.ID) as Patient_ID, x.Gender,
x.race, x.resident_status, x.date_of_birth,
y.date_of_admission, y.date_of_discharge,
y.medical_history_1, y.medical_history_2, y.medical_history_3,
y.medical_history_4, y.medical_history_5, y.medical_history_6,
y.medical_history_7, y.preop_medication_1, y.preop_medication_2,
y.preop_medication_3, y.preop_medication_4, y.preop_medication_5,
y.preop_medication_6, y.symptom_1, y.symptom_2, y.symptom_3, y.symptom_4,
y.symptom_5, y.lab_result_1, y.lab_result_2, y.lab_result_3, y.weight,
y.height
from Demographics as x full join Clinicaldata as y
on x.patient_id = y.id;
quit;

proc print data=Demo_Clinical;
run;

proc print data=Newbill;
run;
