/*******************************************************************************
* PROGRAM: adsl.sas
* PURPOSE: Create ADaM ADSL dataset based on CDISC
* AUTHOR:  JAMES ZHAI, SAS Certified Clinical Trials Programmer
* DATE: 2025/10/01
*******************************************************************************/

data adam.adsl;
    set sdtm.dm;

    TRT01P = ARM; /* Planned treatment */
    keep USUBJID SUBJID TRT01P SEX AGE RFSTDTC RFENDTC STUDYID;
run;

