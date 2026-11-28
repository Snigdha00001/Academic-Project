/* cap input rows for the captured run */
options obs=100;

/* mock extract of Loan_Risk_Analysis_Dataset.csv, written where the script's INFILE reads it */
data _null_;
  file './Loan_Risk_Analysis_Dataset.csv';
  put 'Row_ID,id,member_id,loan_amnt,funded_amnt,term,int_rate,installment,grade,sub_grade,emp_title,emp_length,home_ownership,annual_inc,verification_status,issue_d,loan_status,purpose,title,dti,delinq_2yrs,earliest_cr_line,inq_last_6mths,mths_since_last_delinq,open_acc,pub_rec,revol_bal,revol_util,total_acc,initial_list_status,out_prncp,total_pymnt,total_rec_prncp,total_rec_int,total_rec_late_fee,recoveries,collection_recovery_fee,last_pymnt_d,last_pymnt_amnt,next_pymnt_d,last_credit_pull_d,collections_12_mths_ex_med,mths_since_last_major_derog,application_type,annual_inc_joint,dti_joint,acc_now_delinq,tot_coll_amt,tot_cur_bal,total_rev_hi_lim,VAR51,Months_36,Months_60';
  put 'R1,10001,20001,22500,22500,60 months,17.72,495.0,D,D5,Teacher,10+ years,MORTGAGE,34000,Verified,Dec-11,Current,credit_card,Debt consolidation,3.49,1,Jan-95,0,12,5,1,14410,10.0,12,f,0,24750.0,20250.0,4500.0,15,120,20,Jan-15,495.0,,Jan-16,0,,INDIVIDUAL,,,0,500,154496,56993,,,1';
  put 'R2,10002,20002,5000,5000,60 months,16.02,110.0,A,A3,Manager,5 years,MORTGAGE,42000,Verified,Dec-11,Current,car,Credit card refi,3.99,2,Jan-95,1,30,6,1,23834,10.3,8,f,0,5500.0,4500.0,1000.0,0,120,20,Jan-15,110.0,,Jan-16,0,40,INDIVIDUAL,,,0,0,123054,81750,,,1';
  put 'R3,10003,20003,31000,31000,36 months,20.3,930.0,B,B2,Teacher,10+ years,MORTGAGE,114000,Not Verified,Dec-11,Charged Off,other,Car loan,18.66,0,Jan-95,0,45,8,0,5480,84.3,31,f,0,34100.0,27900.0,6200.0,15,0,20,Jan-15,930.0,,Jan-16,0,40,INDIVIDUAL,,,0,0,183267,50898,,1,';
  put 'R4,10004,20004,33500,33500,36 months,7.24,1005.0,D,D3,Manager,< 1 year,RENT,36000,Source Verified,Dec-11,Current,car,Other,9.25,1,Jan-95,2,,17,0,6006,56.9,36,f,0,36850.0,30150.0,6700.0,0,0,0,Jan-15,1005.0,,Jan-16,0,,INDIVIDUAL,,,0,0,103485,70078,,1,';
  put 'R5,10005,20005,7000,7000,36 months,15.89,210.0,D,D2,Manager,10+ years,MORTGAGE,138000,Not Verified,Dec-11,Charged Off,other,Credit card refi,5.38,0,Jan-95,1,12,10,0,16391,75.6,16,w,0,7700.0,6300.0,1400.0,0,0,0,Jan-15,210.0,,Jan-16,0,40,INDIVIDUAL,,,0,500,97797,84929,,1,';
  put 'R6,10006,20006,22000,22000,60 months,21.47,484.0,F,F5,Teacher,3 years,MORTGAGE,146000,Source Verified,Dec-11,Charged Off,other,Other,12.43,1,Jan-95,3,,9,0,7340,42.5,12,w,0,24200.0,19800.0,4400.0,15,0,0,Jan-15,484.0,,Jan-16,0,,INDIVIDUAL,,,0,500,40653,75335,,,1';
  put 'R7,10007,20007,8000,8000,60 months,6.46,176.0,E,E2,,3 years,RENT,136000,Source Verified,Dec-11,Charged Off,car,Car loan,14.75,0,Jan-95,3,45,18,0,10718,12.3,11,w,0,8800.0,7200.0,1600.0,15,0,0,Jan-15,176.0,,Jan-16,0,,INDIVIDUAL,,,0,500,7054,31897,,,1';
  put 'R8,10008,20008,25000,25000,36 months,22.45,750.0,E,E5,Driver,< 1 year,MORTGAGE,122000,Not Verified,Dec-11,Current,car,Credit card refi,11.32,0,Jan-95,2,12,9,0,27315,39.1,19,f,0,27500.0,22500.0,5000.0,15,0,0,Jan-15,750.0,,Jan-16,0,,INDIVIDUAL,,,0,0,74247,66897,,1,';
  put 'R9,10009,20009,18500,18500,36 months,23.22,555.0,E,E3,Driver,< 1 year,RENT,82000,Verified,Dec-11,Fully Paid,other,Credit card refi,10.79,1,Jan-95,0,45,14,1,3278,75.9,12,w,0,20350.0,16650.0,3700.0,15,0,0,Jan-15,555.0,,Jan-16,0,,INDIVIDUAL,,,0,0,167682,48583,,1,';
  put 'R10,10010,20010,7500,7500,60 months,13.13,165.0,F,F1,Nurse,5 years,RENT,76000,Verified,Dec-11,Fully Paid,other,Credit card refi,18.74,2,Jan-95,3,30,7,1,18466,16.1,5,f,0,8250.0,6750.0,1500.0,15,120,0,Jan-15,165.0,,Jan-16,0,40,INDIVIDUAL,,,0,0,56323,8669,,,1';
  put 'R11,10011,20011,18000,18000,36 months,10.33,540.0,E,E3,Driver,3 years,RENT,100000,Verified,Dec-11,Current,car,Other,20.21,2,Jan-95,3,12,20,0,17654,48.4,33,f,0,19800.0,16200.0,3600.0,15,0,0,Jan-15,540.0,,Jan-16,0,,INDIVIDUAL,,,0,0,125123,86146,,1,';
  put 'R12,10012,20012,9500,9500,36 months,18.28,285.0,C,C5,Manager,< 1 year,MORTGAGE,92000,Verified,Dec-11,Fully Paid,credit_card,Car loan,2.22,0,Jan-95,3,,5,0,11169,57.1,37,f,0,10450.0,8550.0,1900.0,15,0,0,Jan-15,285.0,,Jan-16,0,40,INDIVIDUAL,,,0,500,65921,73578,,1,';
  put 'R13,10013,20013,18500,18500,60 months,21.12,407.0,B,B4,Teacher,3 years,OWN,42000,Not Verified,Dec-11,Fully Paid,credit_card,Other,3.12,0,Jan-95,0,12,14,0,8793,80.0,34,f,0,20350.0,16650.0,3700.0,15,0,0,Jan-15,407.0,,Jan-16,0,40,INDIVIDUAL,,,0,0,176068,34322,,,1';
  put 'R14,10014,20014,12000,12000,60 months,13.27,264.0,E,E2,Driver,10+ years,RENT,78000,Source Verified,Dec-11,Charged Off,debt_consolid,Car loan,17.07,1,Jan-95,0,45,13,1,20944,30.1,9,f,0,13200.0,10800.0,2400.0,0,0,0,Jan-15,264.0,,Jan-16,0,40,INDIVIDUAL,,,0,0,11377,28796,,,1';
  put 'R15,10015,20015,19000,19000,60 months,13.6,418.0,G,G3,Manager,5 years,MORTGAGE,141000,Source Verified,Dec-11,Current,other,Car loan,3.59,0,Jan-95,1,45,5,0,1051,58.9,21,f,0,20900.0,17100.0,3800.0,15,0,0,Jan-15,418.0,,Jan-16,0,40,INDIVIDUAL,,,0,0,119954,6513,,,1';
  put 'R16,10016,20016,23500,23500,60 months,22.68,517.0,D,D5,Nurse,< 1 year,MORTGAGE,59000,Source Verified,Dec-11,Fully Paid,debt_consolid,Credit card refi,8.59,0,Jan-95,1,30,12,1,25387,22.5,33,f,0,25850.0,21150.0,4700.0,0,0,0,Jan-15,517.0,,Jan-16,0,40,INDIVIDUAL,,,0,0,5022,7416,,,1';
  put 'R17,10017,20017,34000,34000,36 months,15.26,1020.0,B,B4,Teacher,3 years,MORTGAGE,56000,Not Verified,Dec-11,Current,other,Car loan,20.94,0,Jan-95,2,12,7,0,11888,88.5,13,f,0,37400.0,30600.0,6800.0,0,120,20,Jan-15,1020.0,,Jan-16,0,40,INDIVIDUAL,,,0,0,43794,12261,,1,';
  put 'R18,10018,20018,7000,7000,36 months,21.67,210.0,D,D3,,5 years,MORTGAGE,110000,Not Verified,Dec-11,Fully Paid,other,Credit card refi,5.57,1,Jan-95,0,30,14,0,18426,32.5,7,w,0,7700.0,6300.0,1400.0,0,0,0,Jan-15,210.0,,Jan-16,0,,INDIVIDUAL,,,0,0,101041,15995,,1,';
  put 'R19,10019,20019,32000,32000,36 months,9.62,960.0,F,F1,Teacher,10+ years,RENT,89000,Verified,Dec-11,Charged Off,debt_consolid,Other,1.65,0,Jan-95,1,,19,0,22046,80.9,29,w,0,35200.0,28800.0,6400.0,15,0,0,Jan-15,960.0,,Jan-16,0,40,INDIVIDUAL,,,0,500,163190,89308,,1,';
  put 'R20,10020,20020,11000,11000,36 months,18.87,330.0,G,G4,,5 years,MORTGAGE,90000,Source Verified,Dec-11,Current,debt_consolid,Credit card refi,3.47,0,Jan-95,1,30,6,0,27888,43.4,8,f,0,12100.0,9900.0,2200.0,15,120,20,Jan-15,330.0,,Jan-16,0,,INDIVIDUAL,,,0,0,70151,5434,,1,';
  put 'R21,10021,20021,31000,31000,60 months,22.79,682.0,F,F5,Teacher,< 1 year,MORTGAGE,139000,Source Verified,Dec-11,Charged Off,car,Debt consolidation,25.54,0,Jan-95,1,12,17,0,28206,37.5,35,w,0,34100.0,27900.0,6200.0,0,120,20,Jan-15,682.0,,Jan-16,0,,INDIVIDUAL,,,0,0,158209,24323,,,1';
  put 'R22,10022,20022,23000,23000,36 months,18.47,690.0,F,F5,Nurse,< 1 year,OWN,104000,Verified,Dec-11,Charged Off,car,Debt consolidation,21.07,1,Jan-95,2,30,17,0,15781,70.2,40,f,0,25300.0,20700.0,4600.0,0,0,0,Jan-15,690.0,,Jan-16,0,,INDIVIDUAL,,,0,0,121316,15022,,1,';
  put 'R23,10023,20023,34000,34000,60 months,23.89,748.0,D,D2,Nurse,< 1 year,MORTGAGE,74000,Verified,Dec-11,Fully Paid,car,Car loan,4.85,2,Jan-95,2,,14,0,16814,81.3,36,w,0,37400.0,30600.0,6800.0,0,0,0,Jan-15,748.0,,Jan-16,0,40,INDIVIDUAL,,,0,500,119164,58139,,,1';
  put 'R24,10024,20024,21000,21000,60 months,12.19,462.0,D,D1,Driver,< 1 year,OWN,65000,Not Verified,Dec-11,Charged Off,debt_consolid,Credit card refi,21.68,0,Jan-95,2,30,5,0,13284,89.9,9,w,0,23100.0,18900.0,4200.0,0,0,0,Jan-15,462.0,,Jan-16,0,40,INDIVIDUAL,,,0,0,14531,42437,,,1';
  put 'R25,10025,20025,11500,11500,36 months,13.85,345.0,C,C2,Driver,3 years,RENT,65000,Source Verified,Dec-11,Charged Off,credit_card,Debt consolidation,2.43,1,Jan-95,3,12,12,0,2104,82.5,40,f,0,12650.0,10350.0,2300.0,0,0,0,Jan-15,345.0,,Jan-16,0,40,INDIVIDUAL,,,0,0,79059,38520,,1,';
  put 'R26,10026,20026,18500,18500,36 months,11.42,555.0,B,B4,Teacher,5 years,MORTGAGE,96000,Verified,Dec-11,Fully Paid,credit_card,Other,16.96,1,Jan-95,2,45,16,0,18449,21.4,10,f,0,20350.0,16650.0,3700.0,0,120,0,Jan-15,555.0,,Jan-16,0,40,INDIVIDUAL,,,0,0,97549,38863,,1,';
  put 'R27,10027,20027,14500,14500,60 months,21.67,319.0,F,F4,,5 years,OWN,74000,Not Verified,Dec-11,Charged Off,debt_consolid,Other,9.05,0,Jan-95,1,12,5,0,29886,26.1,30,w,0,15950.0,13050.0,2900.0,0,0,0,Jan-15,319.0,,Jan-16,0,,INDIVIDUAL,,,0,0,112463,67032,,,1';
  put 'R28,10028,20028,33000,33000,36 months,22.74,990.0,D,D5,Manager,3 years,RENT,143000,Verified,Dec-11,Fully Paid,credit_card,Credit card refi,16.15,0,Jan-95,3,,20,0,544,71.5,19,f,0,36300.0,29700.0,6600.0,15,120,0,Jan-15,990.0,,Jan-16,0,,INDIVIDUAL,,,0,500,67006,74239,,1,';
  put 'R29,10029,20029,29500,29500,36 months,7.79,885.0,A,A5,,5 years,OWN,63000,Not Verified,Dec-11,Fully Paid,debt_consolid,Debt consolidation,16.59,1,Jan-95,2,30,10,0,17745,25.0,20,f,0,32450.0,26550.0,5900.0,0,120,20,Jan-15,885.0,,Jan-16,0,40,INDIVIDUAL,,,0,0,6711,30443,,1,';
  put 'R30,10030,20030,33500,33500,60 months,13.56,737.0,F,F2,Manager,10+ years,RENT,57000,Not Verified,Dec-11,Fully Paid,car,Other,11.51,1,Jan-95,1,,12,1,28193,47.9,18,w,0,36850.0,30150.0,6700.0,0,0,0,Jan-15,737.0,,Jan-16,0,,INDIVIDUAL,,,0,0,59049,39736,,,1';
run;

/* the import step from the author's script, as generated by the SAS import wizard, minus its FORMAT statements */
    libname project ".";
/*
proc import datafile="/home/u63053896/BAN110NAA/Project/Case_Data.csv"
			dbms=csv
			out=project.loan
			replace;
	*getnames=yes;
run;
*/

data PROJECT.LOAN    ;
%let _EFIERR_ = 0; /* set the ERROR detection macro variable */
infile './Loan_Risk_Analysis_Dataset.csv' delimiter = ',' MISSOVER DSD lrecl=32767 firstobs=2 ;
   informat Row_ID $15. ;
   informat id $15. ;
   informat member_id $15. ;
   informat loan_amnt best32. ;
   informat funded_amnt best32. ;
   informat term $9. ;
   informat int_rate best32. ;
   informat installment best32. ;
   informat grade $1. ;
   informat sub_grade $2. ;
   informat emp_title $25. ;
   informat emp_length $9. ;
   informat home_ownership $8. ;
   informat annual_inc best32. ;
   informat verification_status $15. ;
   informat issue_d $6. ;
   informat loan_status $11. ;
   informat purpose $18. ;
   informat title $23. ;
   informat dti best32. ;
   informat delinq_2yrs best32. ;
   informat earliest_cr_line $6. ;
   informat inq_last_6mths best32. ;
   informat mths_since_last_delinq best32. ;
   informat open_acc best32. ;
   informat pub_rec best32. ;
   informat revol_bal best32. ;
   informat revol_util best32. ;
   informat total_acc best32. ;
   informat initial_list_status $1. ;
   informat out_prncp best32. ;
   informat total_pymnt best32. ;
   informat total_rec_prncp best32. ;
   informat total_rec_int best32. ;
   informat total_rec_late_fee best32. ;
   informat recoveries best32. ;
   informat collection_recovery_fee best32. ;
   informat last_pymnt_d $6. ;
   informat last_pymnt_amnt best32. ;
   informat next_pymnt_d $1. ;
   informat last_credit_pull_d $6. ;
   informat collections_12_mths_ex_med best32. ;
   informat mths_since_last_major_derog best32. ;
   informat application_type $10. ;
   informat annual_inc_joint 1. ;
   informat dti_joint 1. ;
   informat acc_now_delinq best32. ;
   informat tot_coll_amt best32. ;
   informat tot_cur_bal best32. ;
   informat total_rev_hi_lim best32. ;
   informat VAR51 $1. ;
   informat Months_36 1. ;
   informat Months_60 1. ;
input
            Row_ID $
            id $
            member_id $
            loan_amnt
            funded_amnt
            term  $
            int_rate
            installment
            grade  $
            sub_grade  $
            emp_title  $
            emp_length  $
            home_ownership  $
            annual_inc
            verification_status  $
            issue_d  $
            loan_status  $
            purpose  $
            title  $
            dti
            delinq_2yrs
            earliest_cr_line  $
            inq_last_6mths
            mths_since_last_delinq
            open_acc
            pub_rec
            revol_bal
            revol_util
            total_acc
            initial_list_status  $
            out_prncp
            total_pymnt
            total_rec_prncp
            total_rec_int
            total_rec_late_fee
            recoveries
            collection_recovery_fee
            last_pymnt_d  $
            last_pymnt_amnt
            next_pymnt_d  $
            last_credit_pull_d  $
            collections_12_mths_ex_med
            mths_since_last_major_derog
            application_type  $
            annual_inc_joint
            dti_joint
            acc_now_delinq
            tot_coll_amt
            tot_cur_bal
            total_rev_hi_lim
            VAR51  $
            Months_36
            Months_60
;
if _ERROR_ then call symputx('_EFIERR_',1);  /* set ERROR detection macro variable */
run;

