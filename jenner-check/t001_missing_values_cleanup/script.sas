data loan;
	set project.loan;
run;

proc contents data=loan varnum;
run;

proc print data=loan(obs=10);
run;
/************************CHARACTER VARIABLES******************/

proc contents data=loan;
run;

/*Check Missing Values of Character Variables

title "Frequency of all categorical variable";
proc freq data=project.loan;
table VAR51
annual_inc_joint
application_type
dti_joint
earliest_cr_line
emp_length
emp_title
grade
home_ownership	
initial_list_status
issue_d
last_credit_pull_d 
last_pymnt_d 
loan_status 
next_pymnt_d 
purpose 
sub_grade 
term 
title 
verification_status /
NOPERCENT NOCUM;
run; */

/* Replace missing values for variables having missing values*/

title "Frequency of all categorical variable";
proc freq data=project.loan;
table /*emp_title*/
emp_length
title
last_pymnt_d
next_pymnt_d
VAR51
annual_inc_joint
dti_joint
 /
NOPERCENT NOCUM;
run;



/* Changing the data into uppercase */
 data updata;
set project.loan;
array char_vars(*) _character_;
do i = 1 to dim (char_vars);
char_vars(i) = upcase(char_vars(i));
end;
drop i;
run;
proc print data = updata(obs =20);
run;
/* Treat the missing values and replace them with undeclared */ 
data mydata; /* change format and length*/
length emp_title $100 emp_length $10 title $100 last_pymnt_d $10 next_pymnt_d $10 VAR51 $100 ;
format emp_length $10. emp_title $100. title $100. last_pymnt_d $10. next_pymnt_d $10. VAR51 $100. ;
set updata;
run;
data loan_missing;
set mydata;
array char_var {6} $ emp_title emp_length title last_pymnt_d next_pymnt_d VAR51;
do i=1 to 6;
if missing(char_var{i}) then char_var{i} = "Undeclared";
end;
drop i;
run;
proc contents data = loan_missing;
run;
proc print data = loan_missing(obs=20);
run;
/*Check the frequency of the missing values after treating them*/ 
title "Frequency of all categorical variable";
 proc freq data=loan_missing;
table /*emp title*/
emp_length 
title
last_pymnt_d 
next_pymnt_d
VAR51
annual_inc_joint 
dti_joint
/
NOPERCENT NOCUM; 
run;
/* derived variable*/
data der_data;
set loan_missing;
if grade = 'A' then review = 'Excellent';
else if grade in ('B', 'C') then review = 'Good';
else review = 'Fair/Poor';
run;
/* View the new review variable */
proc print data= der_data(keep= id emp_title grade review obs = 10);
