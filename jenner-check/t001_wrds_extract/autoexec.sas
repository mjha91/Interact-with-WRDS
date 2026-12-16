/* cap input rows for the captured run */
options obs=100;
/* stand-in for the WRDS libraries: tiny mock COMP and CRSPA tables with the columns wrds.sas keeps */
libname comp "%sysfunc(pathname(work))";
libname crspa "%sysfunc(pathname(work))";
data comp.funda;
  input gvkey $ datadate :date9. fyear indfmt $ sale;
  format datadate date9.;
  datalines;
001004 31MAY1994 1994 INDL 100
001004 31MAY1995 1995 INDL 110
001004 31MAY1996 1996 INDL 120
001045 31DEC1997 1997 INDL 900
;
run;
data crspa.dsf;
  input permno date :date9. vol shrout bid ask ret;
  format date date9.;
  datalines;
10001 30NOV1995 100 5000 10.1 10.3 0.01
10001 04DEC1995 120 5000 10.2 10.4 0.02
10001 05DEC1995 90 5000 10.0 10.2 -0.01
;
run;
