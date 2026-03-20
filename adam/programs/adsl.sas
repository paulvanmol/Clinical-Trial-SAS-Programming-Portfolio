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

/* --- Step 2: Disposition merge --- */
proc sort data=sdtm.ds out=work.ds_eosstt;
  by usubjid descending dthdtc;
  where dsdecod ne '';
run;

data work.adsl;
  merge work.adsl_base (in=a) work.ds_eosstt (in=b keep=usubjid dsdecod);
  by usubjid;
  if a;
  dcsreas = dsdecod;
  if dsdecod = '' then eosstt = 'ONGOING'; else eosstt = 'COMPLETE';
  label dcsreas = 'Reason for Discontinuation'
        eosstt  = 'End of Study Status';
run;

