/* From PG2.sas: String functions - CAT, CATX, LENGTH, CALL MISSING */

data test;
	a = "ala ";
	call missing(a);
	l1 = length(a);
	l2 = lengthc(a);
	l3 = lengthn(a);
run;

data test_names;
	length imie imie2 nazwisko $20;
	imie = "Kasia";
	imie2 = "Barbara";
	nazwisko = "Kowalska";
	fullname = cat(imie, imie2, nazwisko);
	fullname2 = imie || imie2 || nazwisko;
	fullname3 = catx(" ", imie, imie2, nazwisko);
run;

proc print data=test_names noobs;
	title 'String concatenation: CAT vs CATX';
	var imie imie2 nazwisko fullname fullname3;
run;

proc print data=test noobs;
	title 'LENGTH functions after CALL MISSING';
	var a l1 l2 l3;
run;
title;
