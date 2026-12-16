/* Adapted from wrds.sas: the Compustat and CRSP extraction steps and the Stata export,
   run locally (straight quotes, local path for myLib). */
libname myLib "%sysfunc(pathname(work))";
%let loc = %sysfunc(pathname(myLib));
/* Compustat */
data compustat; set comp.funda (keep=gvkey datadate fyear indfmt where=(fyear >= 1995));
run;
/* CRSP */
data crsp; set crspa.dsf (keep=PERMNO DATE VOL SHROUT BID ASK RET where=(date >= '01dec1995'd));
run;
/* OUT of WRDS Server */
proc export
DATA=compustat
OUTFILE="&loc/comp.dta"
DBMS=dta REPLACE;
run;
proc print data=compustat; run;
proc print data=crsp; run;
