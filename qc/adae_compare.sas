/*----------------------------------------------------------
  QC Program: adae_qc.sas
  Purpose: Independent QC of ADAE
----------------------------------------------------------*/

data adam.adae_qc;
    merge ae_qc (in=a)
          adsl_qc (in=b keep=USUBJID TRT01P);
    by USUBJID;
    if a and b;

    keep USUBJID STUDYID SUBJID TRT01P
         AETERM AESER AESEV
         AESTDTC AEENDTC ASTDY AENDY;
run;

