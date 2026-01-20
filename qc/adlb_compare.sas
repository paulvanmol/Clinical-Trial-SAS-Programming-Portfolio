/*----------------------------------------------------------
  QC Program: compare_adam.sas
  Purpose: Independent QC of ADAE
----------------------------------------------------------*/

proc compare base=adam.adlb compare=adam.adlb_qc
             criterion=1E-12 listall;
    id USUBJID PARAM;
run;




