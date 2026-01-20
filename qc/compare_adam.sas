/*----------------------------------------------------------
  QC Program: adae_qc.sas
  Purpose: Independent QC of ADAE
----------------------------------------------------------*/

proc sort data=sdtm.ae out=ae_qc;
    by USUBJID AESTDTC;
run;

proc sort data=adam.adsl out=adsl_qc;
    by USUBJID;
run;

data adam.adae_qc;
    merge ae_qc (in=a)
          adsl_qc (in=b keep=USUBJID TRT01P);
    by USUBJID;
    if a and b;

    keep USUBJID STUDYID SUBJID TRT01P
         AETERM AESER AESEV
         AESTDTC AEENDTC ASTDY AENDY;
run;

