/*========================================================
  Master Run Script
  Study: ABC-301
  Note: Run the setup.sas in macros folder first 
========================================================*/

/*---------------- SDTM ----------------*/
%put ==== RUNNING SDTM ====;
%include "&root./sdtm/programs/dm.sas";
%include "&root./sdtm/programs/ae.sas";
%include "&root./sdtm/programs/lb.sas";

/*---------------- ADaM ----------------*/
%put ==== RUNNING ADAM ====;
%include "&root./adam/programs/adsl.sas";
%include "&root./adam/programs/adlb.sas";
%include "&root./adam/programs/adae.sas";

/*---------------- TLF ----------------*/
%put ==== RUNNING TLFs ====;
%include "&root./tlf/programs/t1_hba1c.sas";
%include "&root./tlf/programs/ae_listing.sas";

/*---------------- QC ----------------*/
%put ==== QC ====;
%include "&root./qc/adae_qc.sas";
%include "&root./qc/adlb_qc.sas";
%include "&root./qc/adlb_compare.sas";
%include "&root./qc/adae_compare.sas";

%put ==== STUDY COMPLETE ====;
