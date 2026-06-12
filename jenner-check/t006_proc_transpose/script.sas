/* From PG2.sas: PROC TRANSPOSE on sashelp.class - pivot Height and Weight by student name */

proc transpose data=sashelp.class out=classT;
	id name;
	var Height Weight;
run;

proc sort data=sashelp.class out=classS;
	by age;
run;

proc transpose data=classS out=classTbyAge;
	id name;
	var Height Weight;
	by age;
run;

proc print data=classT noobs;
	title 'Transposed class data (Height and Weight by student)';
run;

proc print data=classTbyAge(obs=10) noobs;
	title 'Transposed class data by age group';
run;
title;
