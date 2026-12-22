# Data dictionary

What each data file of this repository holds. Sheet names, column names and row counts were read from the files by script; a column name is given exactly as it stands in the file, including the parts in Portuguese.

## Conventions

- **Sources.** A `Source` cell reads `UID | file | page | table or figure`. `UID` is the number of the report in the sheet `Reports` of the extraction workbook.
- **Identifiers.** `DP-n` and `C-n` identify entries of the review's decision log and conflict log (see the README).
- **Missing values.** `NR` means not reported by the source.
- **Language.** Column names are in English. Many notes are in Portuguese, the authors' working language. Recurring terms: `calculado`, calculated by the review from reported numbers (the manuscript labels such values "calculated"); `VERIFICAR`, flagged during extraction to be checked again; `ABERTO` and `FECHADO`, open and closed; `EXCLUIR`, exclude; `coorte`, cohort; `braço`, arm; `alta`, `média` and `baixa`, high, medium and low; `boa`, `ruim` and `vetorial`, good, poor and vector (image quality).
- **Tiers.** Some notes rank a source: tier 1 is a primary record of a trial (for example a registry or regulatory record, or the congress slides of a trial not yet published); tier 3 is data derived by the review from a source (the digitized curves); tier 5 is news coverage of a congress presentation, always flagged `VERIFICAR` and to be replaced when a primary record appears.

## Extraction workbook: `03_DATA/Extracao_TTVI_v22.xlsx`

The workbook into which the trial data were extracted, one sheet per data domain (19 sheets).

### `Reports` (41 rows, 12 columns)

One row per report that was read for the included trials: journal articles and their supplements, registry and regulatory records, congress abstracts and slides. `UID` is the number by which every other sheet, and every source string of the analysis files, names a report. Reports that were read and not used carry the note `EXCLUIR` (excluded at the full-text stage) with the reason.

Columns: `UID`; `Trial`; `Report_type`; `First_author`; `Year`; `Journal`; `DOI`; `Files_in_folder`; `Pages`; `Supplement_present (Y/N)`; `Data_contributed (resumo do que este relato acrescenta)`; `Notes`.

### `Trials` (8 rows, 42 columns)

One row per trial: registration, design, devices, comparator, eligibility, primary end point, sample size, numbers randomized and analyzed, follow-up, crossover, funding and the reports that describe it. TRIC-I-HF has two rows: `TRIC-I-HF-DZHK24`, written from the design paper before the results were published, and `TRIC-I-HF`, written from the primary report.

Columns: `Trial`; `Registration`; `Design (open-label parallel etc.)`; `Allocation_ratio`; `Countries`; `N_centres`; `Enrolment_start`; `Enrolment_end`; `Device(s)`; `Comparator_definition (verbatim)`; `Key_inclusion (TR grade, symptoms, risk)`; `Key_exclusion`; `Primary_endpoint_definition (verbatim)`; `Primary_endpoint_timepoint`; `Primary_endpoint_analysis (win ratio, Finkelstein-Schoenfeld etc.)`; `Primary_endpoint_result (verbatim, with CI)`; `Sample_size_assumptions`; `N_randomised_total`; `N_randomised_TTVI`; `N_randomised_control`; `N_analysed_ITT_TTVI`; `N_analysed_ITT_control`; `Follow-up_available (months, per report)`; `Follow-up_completeness (% with data)`; `Crossover_control_to_TTVI (n, timing)`; `Core_lab (Y/N)`; `CEC_adjudication (Y/N)`; `Blinded_outcome_assessment (which outcomes)`; `Funding`; `Sponsor_role`; `COI_summary`; `Single-arm_cohort_present (Y/N, n)`; `Reports_UIDs`; `Source`; `Notes`; `N_interim_analyses`; `Stopping_rules_verbatim`; `Protocol_deviations_summary`; `LTFU_by_arm_and_time`; `Missing_data_and_imputation_by_outcome`; `Analysis_population_by_outcome`; `Registry_vs_publication_changes`.

### `Baseline` (16 rows, 42 columns)

Baseline characteristics, one row per trial arm. TRILUMINATE Pivotal has two pairs of rows: the primary cohort of 350 and the full randomized cohort of 572, which is the cohort the analysis uses.

Columns: `Trial`; `Arm (TTVI / Control)`; `N`; `Age_mean`; `Age_SD`; `Age_median`; `Age_IQR`; `Female_n`; `Female_pct`; `NYHA_III_IV_n`; `NYHA_III_IV_pct`; `AF_n`; `AF_pct`; `Prior_HFH_12m_n`; `Prior_HFH_pct`; `LVEF_mean`; `LVEF_SD`; `TR_severe_n`; `TR_massive_n`; `TR_torrential_n`; `TR_etiology_functional_pct`; `TR_atrial_pct`; `TR_ventricular_pct`; `CIED_lead_pct`; `TAPSE_mean`; `TAPSE_SD`; `RV_FAC_mean`; `PASP_mean`; `TAPSE_PASP_ratio`; `eGFR_mean`; `eGFR_lt45_pct`; `MELD_XI_mean`; `NTproBNP_median`; `KCCQ_baseline_mean`; `KCCQ_baseline_SD`; `6MWD_baseline_mean`; `6MWD_baseline_SD`; `STS_score`; `TRI_SCORE`; `Loop_diuretic_pct`; `Source`; `Notes`.

### `Outcomes_TTE` (82 rows, 23 columns)

Time-to-event outcomes by trial, cohort, analysis population, outcome, time point and arm: events, Kaplan-Meier estimates, hazard ratios with their intervals and tests, and the figure that shows the curve.

Columns: `Trial`; `UID`; `Cohort (full / primary / interim)`; `Population (ITT / mITT / PP)`; `Outcome`; `Outcome_definition_verbatim`; `Timepoint_months`; `Arm`; `N_at_baseline`; `Events_n`; `KM_estimate_pct`; `KM_CI_low`; `KM_CI_high`; `HR`; `HR_CI_low`; `HR_CI_high`; `HR_p`; `HR_direction_checked (Y)`; `Test_used`; `KM_figure_ref (arquivo, página, figura)`; `Numbers_at_risk_available (Y/N)`; `Source`; `Notes`.

### `Recurrent_events` (13 rows, 15 columns)

Total (first and repeat) events: counts, patient-years, rates, rate ratios and the method used by the trial.

Columns: `Trial`; `UID`; `Outcome (Total HFH / Total CV hospitalisations)`; `Timepoint_months`; `Arm`; `N`; `Total_events`; `Patient_years`; `Rate_per_100PY`; `Rate_ratio`; `RR_CI_low`; `RR_CI_high`; `Method (NB / AG / WLW / joint frailty)`; `Source`; `Notes`.

### `Outcomes_binary` (65 rows, 16 columns)

Binary outcomes by trial, time point and arm: events, denominators, percentages and reported effect measures.

Columns: `Trial`; `UID`; `Outcome`; `Definition_verbatim`; `Timepoint_months`; `Arm`; `n`; `N`; `pct`; `Effect_measure (RR/OR/RD)`; `Effect`; `CI_low`; `CI_high`; `p`; `Source`; `Notes`.

### `Outcomes_continuous` (70 rows, 19 columns)

Continuous outcomes by trial, time point and arm: baseline, follow-up and change values, between-group differences and the method of analysis.

Columns: `Trial`; `UID`; `Outcome`; `Timepoint_months`; `Arm`; `N`; `Baseline_mean`; `Baseline_SD`; `Followup_mean`; `Followup_SD`; `Change_mean`; `Change_SD_or_SE`; `Between_group_diff`; `Diff_CI_low`; `Diff_CI_high`; `p`; `Analysis_method (MMRM, ANCOVA, LOCF, imputation)`; `Source`; `Notes`.

### `Safety` (87 rows, 11 columns)

Safety events by trial, time point and arm, with the definition used by the trial.

Columns: `Trial`; `UID`; `Event`; `Definition (BARC/VARC/MVARC etc.)`; `Timepoint`; `Arm`; `n`; `N`; `pct`; `Source`; `Notes`.

### `Subgroups` (40 rows, 15 columns)

Subgroup results reported by the trials, with interaction P values.

Columns: `Trial`; `UID`; `Outcome`; `Subgroup_variable (device, RT mechanism, RV function, TAPSE/PASP, eGFR, MELD-XI, AF, LVEF, sex, age, CIED lead, prior HFH, TR baseline grade)`; `Subgroup_level`; `Arm`; `n`; `N`; `Events`; `HR_or_effect`; `CI_low`; `CI_high`; `Interaction_p`; `Source`; `Notes`.

### `KM_curves` (22 rows, 14 columns)

Inventory of the published Kaplan-Meier figures: file, page, figure, outcome, arms, axes, numbers-at-risk table, image quality and whether the curve was digitized.

Columns: `Trial`; `UID`; `File`; `Page`; `Figure_number`; `Outcome`; `Arms_plotted`; `X_axis_max_months`; `Y_axis_scale (%/proportion, cumulative incidence vs survival)`; `Numbers_at_risk_table (Y/N)`; `Risk_table_timepoints (ex.: 0,6,12,18,24)`; `Image_quality (boa/ruim/vetorial)`; `Notes`; `Digitised_already (Y/N)`.

### `RoB2` (14 rows, 14 columns)

Evidence collected for the Cochrane RoB 2 assessment, by trial and type of outcome: for each of the five domains, the evidence with its page, and a judgement column. The judgement columns are filled for CLASP II TR and TRAVEL III only; the risk-of-bias judgements of the review, for every result, are reported in the Supplemental Material of the manuscript.

Columns: `Trial`; `Outcome_type`; `D1_randomisation_process (evidence + page)`; `D1_judgement`; `D2_deviations (crossover, adherence, analysis)`; `D2_judgement`; `D3_missing_data (% missing, methods)`; `D3_judgement`; `D4_measurement (blinding of assessors, adjudication)`; `D4_judgement`; `D5_selective_reporting (registry vs paper; SAP available)`; `D5_judgement`; `Overall`; `Quotes_pages`.

### `Extraction_log` (49 rows, 9 columns)

Dated log of the issues met during extraction: the item, where it is in the source, the action taken and its status.

Columns: `Date`; `Trial`; `UID`; `Item`; `Issue (o quê)`; `Where (arquivo/página)`; `Action_taken`; `Status (open/closed)`; `Needs_author_query (Y/N)`.

### `Author_queries` (16 rows, 6 columns)

Data that would have to be requested from the trial investigators, with the reason and a priority. In this public copy the e-mail addresses are replaced by "[e-mail removed]".

Columns: `Trial`; `Corresponding_author`; `Email (se no PDF)`; `Data_needed`; `Why`; `Priority (alta/média/baixa)`.

### `Procedure` (10 rows, 34 columns)

Procedural and device data by trial arm: device generation and size, implants, technical and device success, procedure times, access, conversions and length of stay.

Columns: `Trial`; `UID`; `Cohort`; `Arm`; `N`; `Device_generation`; `Clips_or_implants_mean`; `Clips_or_implants_SD`; `Clips_or_implants_distribution`; `Device_size_distribution`; `Technical_success_n`; `Technical_success_pct`; `Technical_success_definition_verbatim`; `Device_success_n`; `Device_success_pct`; `Device_success_definition`; `Procedure_time_min_mean_or_median`; `Procedure_time_dispersion`; `Fluoroscopy_time_min`; `Contrast_volume_mL`; `Anaesthesia`; `Access_route`; `Conversion_to_surgery_n`; `Unsuccessful_implant_n`; `SLDA_n`; `Post_implant_gradient_mmHg`; `Iatrogenic_TS_n`; `Length_of_stay_days`; `Discharge_home_n_pct`; `Centre_volume`; `Operator_volume`; `Enrolment_period`; `Source`; `Notes`.

### `Anatomy` (16 rows, 28 columns)

Baseline anatomy and mechanism of tricuspid regurgitation by trial arm: mechanism, coaptation gap, quantitative measures of regurgitation, right-heart dimensions and function, device leads and severity grades.

Columns: `Trial`; `UID`; `Arm`; `N`; `TR_mechanism_atrial_n_pct`; `TR_mechanism_ventricular_n_pct`; `TR_lead_related_n_pct`; `TR_primary_n_pct`; `Coaptation_gap_mm`; `EROA_cm2`; `Vena_contracta_mm`; `Regurgitant_volume_mL`; `Annular_diameter_mm`; `RA_volume_or_area`; `RV_dimensions_mm`; `RV_area`; `TAPSE_mm`; `RV_FAC_pct`; `RV_strain_pct`; `PASP_mmHg`; `TAPSE_PASP_ratio`; `CIED_lead_n_pct`; `Leaflet_anatomy`; `TR_severe_n`; `TR_massive_n`; `TR_torrential_n`; `Source`; `Notes`.

### `Medication` (20 rows, 23 columns)

Medical therapy by trial arm and time point: diuretic use and dose, other drug classes, antithrombotic regimen after the procedure, adherence and crossover.

Columns: `Trial`; `UID`; `Arm`; `Timepoint_months`; `N`; `Loop_diuretic_n_pct`; `Furosemide_equivalent_mg_mean_SD`; `Furosemide_equivalent_mg_median_IQR`; `Dose_gt_125mg_n_pct`; `Dose_change_description`; `MRA_n_pct`; `SGLT2i_n_pct`; `ARNI_n_pct`; `Beta_blocker_n_pct`; `Anticoagulation_n_pct`; `Antiplatelet_n_pct`; `Post_procedure_antithrombotic_verbatim`; `Adherence_description`; `Crossover_n_pct`; `Crossover_time`; `Crossover_criteria_verbatim`; `Source`; `Notes`.

### `Echo` (32 rows, 24 columns)

Echocardiographic results at follow-up by trial arm: distribution of regurgitation grades, reduction by grade, right-heart function and remodelling.

Columns: `Trial`; `UID`; `Timepoint_months`; `Arm`; `N_assessed`; `TR_none_n`; `TR_mild_n`; `TR_moderate_n`; `TR_severe_n`; `TR_massive_n`; `TR_torrential_n`; `TR_le_moderate_n_pct`; `TR_le_mild_n_pct`; `TR_reduction_ge1_n_pct`; `TR_reduction_ge2_n_pct`; `TAPSE_followup`; `RV_FAC_followup`; `PASP_followup`; `RV_remodelling_measures`; `RA_remodelling_measures`; `Hepatic_vein_flow_reversal_n_pct`; `Core_lab`; `Source`; `Notes`.

### `C058_TRISCEND2_Table2` (5 rows, 11 columns)

TRISCEND II deaths from Table 2 of the primary report (modified intention-to-treat population) and the counts constructed for all randomized participants. The notes mark these rows as a sensitivity input; the primary input is the reconstruction of Figure 2A.

Columns: `Trial`; `UID`; `Outcome`; `Population`; `Window`; `Arm`; `events_n`; `N`; `percent_printed`; `Source`; `Note`.

### `C061_TRIFR_EXT` (2 rows, 18 columns)

Tri.Fr extended follow-up: all-cause death and first heart-failure hospitalization, with events, hazard ratios, the model, the follow-up and adjudication notes.

Columns: `outcome`; `Trial`; `UID`; `Population`; `events_T`; `events_C`; `N_T`; `N_C`; `HR`; `CI_low`; `CI_high`; `p`; `p_type`; `model`; `follow_up`; `Source`; `Flags`; `Adjudication`.

## Analysis input workbook: `03_DATA/ANALYSIS_INPUT_v12.xlsx`

The workbook the meta-analysis documents read (6 sheets). Each row carries its source and, in `Notes`, how the value was obtained.

### `HR_agg` (15 rows, 15 columns)

Trial-level hazard ratios as reported, with the log hazard ratio and its standard error calculated from the confidence interval. `USE` is 1 for a row that enters a pooled analysis and 0 for a descriptive row.

Columns: `Trial`; `UID`; `Cohort`; `Population`; `Outcome`; `Timepoint_months`; `HR`; `CI_low`; `CI_high`; `HR_p`; `logHR`; `SE_logHR`; `USE`; `Source`; `Notes`.

### `Binary` (139 rows, 13 columns)

Events and denominators by trial, outcome, cohort, population, time point and arm. `Category` groups the rows by outcome (for example `death`, `HFH_first`, `major_bleeding`, `pacemaker`); `pct_or_KM` is the percentage or Kaplan-Meier estimate as printed.

Columns: `Trial`; `UID`; `Category`; `Outcome_label`; `Cohort`; `Population`; `Timepoint`; `Arm`; `events_n`; `N`; `pct_or_KM`; `Source`; `Notes`.

### `Continuous` (55 rows, 16 columns)

Continuous outcomes by trial, time point and arm, and between-group differences with their intervals and methods.

Columns: `Trial`; `UID`; `Outcome`; `Type`; `Timepoint_months`; `Arm`; `N`; `Change_mean_or_n`; `SD_SE_note`; `Diff_or_pct`; `CI_low`; `CI_high`; `p`; `Method`; `Source`; `Notes`.

### `Recurrent` (8 rows, 13 columns)

Recurrent-event rates and rate ratios by trial.

Columns: `Trial`; `UID`; `Outcome`; `Timepoint_months`; `Arm`; `N`; `Rate_per_100PY`; `Rate_ratio_HR`; `CI_low`; `CI_high`; `Method`; `Source`; `Notes`.

### `IPD_index` (44 rows, 9 columns)

Index of the reconstructed time-to-event files: label, file, trial, outcome and panel, arm, cohort, time unit, maximum follow-up and the digitized curve each file comes from.

Columns: `label`; `IPD_file`; `trial`; `outcome_panel`; `arm`; `cohort`; `time_unit`; `max_followup`; `Source`.

### `kN` (13 rows, 7 columns)

Ledger of the number of trials (`k`) and of participants per arm expected for each outcome, with the status of the extraction.

Columns: `Outcome`; `Trials_expected`; `k`; `N_TTVI`; `N_control`; `Status`; `Source`.

## Digitized Kaplan-Meier curves: `03_DATA/KM_DIGITIZED_*`

One CSV file per curve (one arm of one published figure). Lines that begin with `#` are metadata written as `#key,value`: trial, source (report, page and figure), panel, arm, the estimate printed at the end of the curve (`reported_end`), the published numbers at risk and their times, and notes on the method. Then come a header and the data: the time (`time_days` or `time_months`), the value read from the figure in percent (`surv_pct`, event-free survival, or `cuminc_pct`, cumulative incidence) and `surv_prob`, the same value as an event-free proportion between 0 and 1, which the reconstruction reads. Each row is one step of the curve; the first row is time zero and the last row the end of follow-up.

- `03_DATA/KM_DIGITIZED_v03` (32 curve files; also `KM_DIGITIZED_INDEX.csv`, `README_KM_DIGITIZED.md`). Curves digitized from the images of published figures (raster digitization): TRILUMINATE Pivotal, TRISCEND II and Tri.Fr. `KM_DIGITIZED_INDEX.csv` lists the files with their source, units, number of steps and end values. `README_KM_DIGITIZED.md`, in Portuguese, records the method and its validation against the printed estimates.
- `03_DATA/KM_DIGITIZED_VECTOR_v01` (12 curve files; also `SHA256SUMS.txt`). TRISCEND II (Figure 2 of the primary report) and TRILUMINATE Pivotal (Figure S5 of its appendix) curves read from the drawing commands of the PDF files, without reading pixels. These twelve files carry the same names as the raster files they replace; the reconstruction document reads them and leaves the twelve raster files of `KM_DIGITIZED_v03` unused.
- `03_DATA/KM_DIGITIZED_TRICIHF_v04` (6 curve files; also `SHA256SUMS.txt`). The six TRIC-I-HF curves, read from the drawing commands of the PDF of the primary report.
- `03_DATA/KM_DIGITIZED_TCT2026_v03` (6 curve files; also `README_KM_DIGITIZED_TCT2026.md`, `SHA256SUMS.txt`). The six CLASP II TR and TRAVEL III curves, digitized from the slides presented at TCT 2026 (raster digitization). `README_KM_DIGITIZED_TCT2026.md` records the method, the validation and the changes between versions.

`SHA256SUMS.txt`, where present, lists the SHA-256 of the curve files of its folder.

## Reconstructed event times: `03_DATA/IPD_RECONSTRUCTED_v08` and `IPD_RECONSTRUCTED_v07`

One CSV file per digitized curve, written by `01_ipd_reconstruction_v18.qmd` with the Guyot algorithm (R package IPDfromKM): one row per reconstructed participant. These are reconstructions from published curves, not individual participant data. `IPD_RECONSTRUCTED_v08` holds 44 files; `IPD_RECONSTRUCTED_v07`, the previous set, holds 38, each identical to the file of the same name in v08, which adds the six curves of CLASP II TR and TRAVEL III.

Columns: `trial`; `label`; `arm`; `time`; `event`; `time_days`. `time` is in the unit of the source curve (days or months) and `time_days` in days (months multiplied by 30.4375); `event` is 1 for an event and 0 for a censored observation; `arm` is `TTVI` or `Control`.

`SUMMARY.csv` has one row per file (44 rows). Columns: `label`; `n`; `events`; `S_end_reported`; `S_end_reconstructed`; `n_at_risk_end_published`; `n_at_risk_end_reconstructed`; `n_promoted`. It compares each reconstruction with its source: number of participants, events, and the end-of-curve estimate and number at risk as published and as reconstructed.

## Result tables: `03_DATA/RESULTS_v01`

Written by `02_meta_analysis_v62.qmd`, except `RASTER_VS_VECTOR_v01.csv`, a record kept with the results that the Quarto documents do not write.

- `MASTER_RESULTS.csv` (263 rows). Every estimate of the meta-analysis document, one row per analysis: identifier, outcome, time point, model, number of trials, participants and events by arm, estimate with its confidence interval and P value, between-trial variance, I-squared (as a proportion: 0.36 is 36%), prediction interval, required information size and a note. Columns: `analysis_id`; `outcome`; `timepoint`; `model`; `k`; `n_TTVI`; `n_control`; `events_TTVI`; `events_control`; `estimate`; `ci_low`; `ci_high`; `p`; `tau2`; `I2`; `PI_low`; `PI_hi`; `RIS_unadjusted`; `RIS_heterogeneity_adjusted`; `note`.
- `A_trial_effects.csv` (30 rows). Trial-level log hazard ratios and standard errors by outcome and time point, with the cohort and the type of source. Columns: `trial`; `outcome`; `timepoint`; `followup_used`; `cohort`; `source_type`; `logHR`; `SE`; `HR`.
- `B_coprimary_inputs.csv` (15 rows). The inputs of the co-primary meta-analyses: log hazard ratio, standard error, source, follow-up, events and participants by arm, and device class. Columns: `outcome`; `trial`; `logHR`; `SE`; `src`; `fup`; `e1`; `e0`; `n1`; `n0`; `device`.
- `COUNTS_SOURCE_v01.csv` (62 rows). Event counts by trial, outcome and time point, with how each count was derived and its source. Columns: `trial`; `outcome`; `timepoint`; `cohort`; `e1`; `n1`; `e0`; `n0`; `derivation`; `source`.
- `C_rmst.csv` (7 rows). Differences in restricted mean survival time, by trial and outcome. Columns: `outcome`; `tau`; `trial`; `diff_days`; `lo`; `hi`.
- `D_recurrent.csv` (8 rows). Recurrent heart-failure hospitalizations: annualized rates and reported hazard ratios. Columns: `trial`; `arm`; `annualized_rate_per_ptyr`; `joint_frailty_HR`; `ci`; `one_sided_UCL95`; `p`; `note`.
- `RASTER_VS_VECTOR_v01.csv` (26 rows). Record of the comparison between the estimates obtained from the raster and from the vector digitization of the same curves. Columns: `section`; `quantity`; `unit`; `raster`; `vector`; `difference`; `note`.
- `TSA_CONSOLE_LOG.txt`: the console output of the trial sequential analyses. `TSA_PACKAGE_NOTES.txt`: the warnings of the RTSA package and how each was answered.

## Result tables: `03_DATA/RESULTS_EXT_v01` (written by `03_extended_analyses_v40.qmd`)

- `MASTER_RESULTS_EXT.csv` (46 rows). Every estimate of the extended analyses, one row per analysis, including the Bayesian models (posterior summaries and the probabilities named in `extra_name`). Columns: `analysis_id`; `outcome`; `timepoint`; `model`; `k`; `estimate`; `ci_low`; `ci_high`; `p`; `tau_median`; `PI_low`; `PI_hi`; `extra_name`; `extra_value`; `label`; `note`.
- `I_winratio_components.csv` (18 rows). Published wins by layer of the hierarchical composite end points, by trial. Columns: `trial`; `layer`; `wins`; `source`.
- `J_baseline_severity_distribution.csv` (5 rows). Distribution of baseline regurgitation severity by trial, in percent: a pair of values for the two groups, or one value for the whole trial where the report gives no values by group. Columns: `trial`; `severe`; `massive`; `torrential`; `source`.
- `L_crossover_natural_history.csv` (10 rows). Descriptive items on the crossover of control participants and on their course, with sources. Columns: `item`; `value`; `source`.
- `P_descriptive_notes.csv` (7 rows). Descriptive findings that were not pooled. Columns: `id`; `content`; `label`.
- `BAYES_CONSOLE_LOG.txt`: the console output of the Bayesian analyses, with the prior specification.
