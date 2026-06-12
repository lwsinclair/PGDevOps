/* From PG2.sas: Retirement account balance forecast using nested DO loops */
/* Annual investment with quarterly compounding at 7.5% interest rate */

data retirement;
	do Year = 1 to 6;
		Invest+10000;
		do Quarter = 1 to 4;
			Invest = Invest+(Invest*(.075/4));
		end;
		output;
	end;
	drop Quarter;
run;

title1 'Retirement Account Balance per Year';
proc print data=retirement noobs;
	format Invest dollar12.2;
run;
title;
