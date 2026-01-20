/*******************************************************************************
* PROGRAM: adae.sas
* PURPOSE: Create ADaM ADAE dataset based on CDISC
* AUTHOR:  JAMES ZHAI, SAS Certified Clinical Trials Programmer
* DATE: 2025/10/01
*******************************************************************************/

proc sort data=sdtm.ae; by USUBJID AESTDTC; run;
proc sort data=adam.adsl; by USUBJID; run;

data adam.adae;
    merge sdtm.ae (in=a)
          adam.adsl (in=b keep=USUBJID TRT01P);
    by USUBJID;
    if a and b;

    keep USUBJID STUDYID TRT01P SUBJID AETERM AESER AESEV AESTDTC AEENDTC ASTDY AENDY;
run;

