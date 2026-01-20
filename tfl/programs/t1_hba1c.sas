/*******************************************************************************
* PROGRAM: t1_hba1c.sas
* PURPOSE: Create tlf
* AUTHOR:  JAMES ZHAI, SAS Certified Clinical Trials Programmer
* DATE: 2025/10/01
*******************************************************************************/

/* Table: Mean change in HbA1c by treatment at Week24 */
proc means data=adam.adlb n mean std;
    where PARAM="HbA1c" and VISIT="Week24";
    class TRT01P;
    var CHG;
run;


