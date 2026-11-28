data loan;
	set project.loan;
run;
/*********************Target variable*******************/
proc means data=project.loan;
var months_36;
run;

proc means data=project.loan;
var months_60;
run;

proc sgplot data=project.loan;
histogram months_36;
density months_36;
run;

proc sgplot data=project.loan;
histogram months_60;
density months_60;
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
*----------------------------------------------------;
* loan_amnt - amount of loan applied for by borrower;
*----------------------------------------------------;
%num_check(loan_amnt);
* no missing values;
* mean & median are close;
* check for outliers using IQR method;
%let Q1 = 8500;
%let Q3 = 20000;
%let IQR = %sysevalf(&Q3 - &Q1);
data outlier_IQR;
	set loan(keep= id loan_amnt);
	if loan_amnt < &Q1-1.5*&IQR
	or loan_amnt > &Q3+1.5*&IQR
	then outlier = 'Yes';
	else outlier = 'No';
	*if outlier = 'Yes' then &varname = &mean;
run;
title "Loan_amnt outliers (Yes/No) using IQR method";
proc freq data=outlier_IQR;
	tables outlier;
run;
* concluded based on IQR method - no outliers to handle;
*------------------------------------------;
* funded_amnt - amount of loan sanctioned;
*------------------------------------------;
%num_check(funded_amnt);
* no missing values;
* mean & median are close, is not skewed;
* values exactly same as loan_amt var, 
hence this var can be dropped, considering as duplicate;

data project.loan;
	set project.loan;
	drop funded_amt;
run;
