/*----------------------------------------------------------
  Project: ABC-301
  Purpose: Global setup file
  Author : James
----------------------------------------------------------*/

/* Clear environment */
dm 'log; clear; output; clear;';
ods _all_ close;

/*----------------------------------------------------------
  Root path (CHANGE ONLY THIS LINE)
----------------------------------------------------------*/
%let root = ~/CDISC/clinical-trial-sas-project;

/*----------------------------------------------------------
  Libraries
----------------------------------------------------------*/
libname raw   "&root./rawdata";
libname sdtm  "&root./sdtm/data";
libname adam  "&root./adam/data";
libname tlf   "&root./tlf/outputs";

/*----------------------------------------------------------
  Macro paths
----------------------------------------------------------*/
options
    mprint
    mlogic
    symbolgen
    sasautos=(
        "&root./macros"
        sasautos
    );

/*----------------------------------------------------------
  Formats
----------------------------------------------------------*/
* %include "&root./macros/formats.sas";

/*----------------------------------------------------------
  Study-level macro variables
----------------------------------------------------------*/
%let studyid = ABC-301;
%let protocol = ABC-301;
%let cutoffdt = 30JUN2022;

/*----------------------------------------------------------
  Titles & Footnotes
----------------------------------------------------------*/
title;
footnote;
