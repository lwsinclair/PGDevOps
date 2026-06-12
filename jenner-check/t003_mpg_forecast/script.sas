/* From PG2.sas: Projected fuel efficiency with 3% annual increase using DO loop */

data IncMPG;
	set sashelp.cars;
	do year = 1 to 5;
		MPG=mean(MPG_City, MPG_Highway) * 1.03;
		output;
	end;
run;

title 'Projected Fuel Efficiency with 3% Annual Increase';
proc print data=IncMPG(obs=10);
	var Make Model Year MPG;
	format MPG 4.1;
run;
title;
