/* From PG2.sas: DO loop variants - iterative, DO WHILE, DO UNTIL, and list-based */

data petlaDo;
	do i = 1 to 10;
		los=rand("integer", 1, 100);
		output;
	end;
run;

data doWhile;
	i = 0;
	do while(i<=10);
		los = rand("integer", 1, 100);
		i = i + 1;
		output;
	end;
run;

data doUntil;
	i = 0;
	do until(i>10);
		los = rand("integer", 1, 100);
		i = i + 1;
		output;
	end;
run;

data doList;
	do miesiac = "Styczen", "Luty", "Marzec";
		los = rand("integer", 1, 100);
		output;
	end;
run;

proc print data=petlaDo noobs;
	title 'Iterative DO loop (1 to 10)';
run;

proc print data=doList noobs;
	title 'List-based DO loop (Polish months)';
run;
title;
