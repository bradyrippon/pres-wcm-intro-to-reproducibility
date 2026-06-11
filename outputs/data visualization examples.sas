
/***** DATA VISUALIZATION *****/

/* set output destination */
%let path = %sysget(SAS_EXECFILEPATH);
%let file = %sysget(SAS_EXECFILENAME);
%let outp = %sysfunc( transtrn(&path, &file,) );
%let outp = %sysfunc( cats(&outp, html) );



/*** EXAMPLES ***/

/* EX1 */
ods html file="&outp\patients.html" style=htmlblue;

data patients;
  input id age sex $ height weight;
  datalines;
  1 25 M 70 160
  2 30 F 65 140
  3 45 M 72 190
  4 50 F 63 135
  ;
run;

proc print data=patients;
run;

ods html close;


/* EX2 */
ods html file="&outp\gas.html" style=htmlblue;

proc print data=sashelp.gas(obs=10);
run;

ods html close;
