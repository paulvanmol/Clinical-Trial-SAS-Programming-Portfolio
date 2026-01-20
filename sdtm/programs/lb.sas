/*******************************************************************************
* PROGRAM: SDTM programs.sas
* PURPOSE: Create SDTM datasets based on CDISC
* AUTHOR:  JAMES ZHAI, SAS Certified Clinical Trials Programmer
* DATE: 2025/10/01
*******************************************************************************/


proc sort data=raw.raw_lb; by SUBJID PARAM LBDT; run;
proc sort data=sdtm.dm; by SUBJID; run;

data sdtm.lb;
    merge raw.raw_lb (in=a)
          sdtm.dm;
    by SUBJID;
    if a;

    length STUDYID $10 LBDTC $10;
    STUDYID = "ABC-301";
    LBDTC = put(LBDT, yymmdd10.);

    keep STUDYID USUBJID SUBJID VISIT PARAM LBDTC AVAL;
run;


