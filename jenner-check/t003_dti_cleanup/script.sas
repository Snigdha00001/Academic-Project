data loan;
	set project.loan;
run;
/******************NUMERIC VARIABLES*********************/
* there are 32 numeric variables in the dataset;
* check missing count descriptive stats of all numeric vars;
proc means data = loan;
	var _numeric_;
run;

* macro to check distribution of stats and var;
%macro num_check(varname);
proc univariate data=loan plot;
	var &varname;
	histogram;
run;
/*
proc sgplot data=loan;
	hbox &varname;
run;
*/
%mend;
*-----------------------------------;
*variable dti - debt to income ratio;
*-----------------------------------;
%num_check(dti);
* customers with dti value = 0;
proc print data=loan;
	where dti = 0;
run;
* all customers with dti =0 have a valid installment and income amount;
* hence, dti for these customers need to be corrected;
* using installment / (annual_inc/12) ;
data loan;
	set loan;
	if dti = 0 then dti = installment / (annual_inc/12);
run;

* customers with dti = 9999;
proc print data=loan;
	where dti = 9999;
run;
* dti need to be corrected but annual inc is 0 for these customers;
* dti marked missing, as no way to calculate dti;
data loan;
	set loan;
	if dti = 9999 then dti = .;
run;

title "Check for normality - dti";
ods select TestsforNormality histogram;
proc univariate data=loan normal;
	var dti;
	histogram / normal;
run;

* check for outliers using IQR method;
%let Q1 = 12.66;
%let Q3 = 25.52;
%let IQR = %sysevalf(&Q3 - &Q1);
* detect outlier in revol_bal based on IQR;
data outlier_dti_IQR;
	set loan(keep= id installment annual_inc dti);
	if dti < &Q1-1.5*&IQR
	or dti > &Q3+1.5*&IQR
	then outlier = 'Yes';
	else outlier = 'No';
run;
title "Outliers using IQR method - dti";
proc freq data=outlier_dti_IQR;
	tables outlier;
run;
title "List of 52 outliers detected for dti";
proc print data=outlier_dti_IQR;
	where outlier = 'Yes';
run;
* outliers replaced with calculated values;
data outlier_dti_IQR_updated;
	set outlier_dti_IQR;
	if not missing(dti) and outlier = 'Yes'
	then dti_updated = installment / (annual_inc/12);
	else dti_updated = dti;
run;
title "After replacing outliers of dti with calculated values";
proc univariate data=outlier_dti_IQR_updated normal;
	var dti_updated;
	histogram / normal;
run;

