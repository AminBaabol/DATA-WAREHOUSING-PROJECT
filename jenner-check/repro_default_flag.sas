/* Simulated rows with the same variable names as work.training2 (n=90). */
data work.training2;
	call streaminit(2024);
	do i = 1 to 90;
		age = 25 + floor(rand('uniform') * 40);
		balance = floor(rand('uniform') * 3000);
		if rand('uniform') < 0.25 then default = 'yes'; else default = 'no';
		if default = 'yes' then p = 0.05; else p = 0.3;
		if rand('uniform') < p then deposit = 'yes'; else deposit = 'no';
		output;
	end;
	drop i p;
run;

/* As written in Assignment1.sas: the test is against 'ye' */
data work.as_written;
	set work.training2;
	if default = 'ye' then default3 = 1;
		else default3 = 0;
	if deposit = 'yes' then deposit3 = 1;
		else deposit3 = 0;
run;

/* With the full value 'yes' */
data work.fixed;
	set work.training2;
	if default = 'yes' then default3 = 1;
		else default3 = 0;
	if deposit = 'yes' then deposit3 = 1;
		else deposit3 = 0;
run;

title 'As written (default = ye)';
proc freq data=work.as_written;
	tables default3;
run;
proc logistic data=work.as_written;
	model deposit3(event='1') = age balance default3 / expb;
run;

title 'With default = yes';
proc freq data=work.fixed;
	tables default3;
run;
proc logistic data=work.fixed;
	model deposit3(event='1') = age balance default3 / expb;
run;
