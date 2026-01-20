/*******************************************************************************
* PROGRAM: dm.sas
* PURPOSE: Create SDTM datasets based on CDISC
* AUTHOR:  JAMES ZHAI, SAS Certified Clinical Trials Programmer
* DATE: 2025/10/01
*******************************************************************************/

data sdtm.dm;
    length STUDYID $10 USUBJID $20 ARM $20 RFSTDTC RFENDTC $10;
    set raw.raw_dm;

    STUDYID = "ABC-301";
    USUBJID = cats(STUDYID, "-", SUBJID);

    ARM = ifc(TRTGRP="A", "Drug X 10 mg", "Placebo");

    RFSTDTC = put(RANDDT, yymmdd10.);
    RFENDTC = put(RFENDT, yymmdd10.);

    keep STUDYID USUBJID SUBJID SEX AGE ARM RFSTDTC RFENDTC;
run;


