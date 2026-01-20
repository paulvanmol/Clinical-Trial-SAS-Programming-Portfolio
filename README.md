
# Clinical Trial SAS Programming Portfolio

## About Me
- Name: James Zhai
- GitHub: https://github.com/wxzhai
- LinkedIn: https://www.linkedin.com/in/james-zhai-5038b154 
- Email: wxzhai@gmail.com

## Overview
This repository demonstrates an end-to-end clinical trial SAS programming workflow,
from raw data to SDTM, ADaM, TLFs, and QC, following CDISC standards.

The project simulates a Phase II randomized study (ABC-301) and is intended for
portfolio and demonstration purposes only.

## Study Summary
- Indication: Type 2 Diabetes
- Design: Randomized, parallel-group
- Primary Endpoint: Change from baseline in HbA1c at Week 24
- Analysis Standards: SDTM v3.2, ADaM v2.1 (conceptual)

## Project Workflow
Raw Data → SDTM → ADaM → Tables/Listings → QC

## Key Features
- SDTM domains: DM, AE, LB
- ADaM datasets: ADSL, ADLB, ADAE
- Baseline derivation and change from baseline
- Visit windowing and LOCF imputation
- Independent QC programs with PROC COMPARE
- End-to-end master run script

## Folder Structure
- rawdata/: simulated raw datasets
- sdtm/: SDTM programs and outputs
- adam/: ADaM programs and outputs
- tlf/: tables and listings
- qc/: independent QC programs
- run_all.sas: master execution script

## Notes
- All data are simulated and contain no real patient information.
- This project reflects typical CRO programming practices.

    

