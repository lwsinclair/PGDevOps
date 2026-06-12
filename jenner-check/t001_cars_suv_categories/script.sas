/* From PG_1.sas: filter SUVs under $30,000 and categorize cars by price tier */

data suv_upto_30000;
	set SASHELP.cars;
	where Type EQ "SUV" AND MSRP LT 30000;
run;

data cars_avg;
	format mpg_mean 5.2;
	set sashelp.cars;
	mpg_mean = mean(mpg_city, mpg_highway);
run;

data cars_categories;
	set sashelp.cars;
	length car_category $12;
	if MSRP <= 30000 then do;
		num_category=1;
		car_category="basic";
	end;
	else if MSRP <= 60000 then do;
		num_category=2;
		car_category="premium";
	end;
	else do;
		num_category=3;
		car_category="luxury";
	end;
run;

proc freq data=cars_categories;
	tables car_category;
run;

proc print data=suv_upto_30000(obs=5);
	var Make Model MSRP MPG_City MPG_Highway;
run;
