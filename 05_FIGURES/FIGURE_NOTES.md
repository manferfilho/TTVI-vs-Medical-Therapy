# Figure notes

These notes belong to the figures of this package that are not printed in the manuscript or its Supplemental Material (F10, F11, F12, F13, F14 and F15); the figures themselves carry no notes. F10, F11, F14 and F15 show analyses added by a protocol amendment (deviations: Supplemental Table S8 of the manuscript). F10, F12 and F14 also draw pooled estimates that the review does not report; each note says why. Every number below is the one printed by the analysis code (MASTER_RESULTS_EXT.csv and the rendered QMD 03 output) unless it is marked as published.

- **F10_winratio.** A, win ratio of the hierarchical composite by trial (TRILUMINATE, full 572 cohort; Tri.Fr; TRISCEND II; TRIC-I-HF) and
  the random-effects pooled win ratio (REML with Hartung-Knapp), 2.05 (95% CI 1.71 to 2.46), 95% prediction interval 1.61 to 2.62; Weight,
  random-effects weight; under the Total row, heterogeneity and the test for the overall effect; a win ratio above 1 favors TTVI. The
  hierarchies are not identical (TRISCEND II includes NYHA class and the six-minute walk distance; TRIC-I-HF counts heart-failure
  hospitalizations), which is clinical, not statistical, heterogeneity. B, share of the device wins contributed by each layer (hard events,
  heart-failure hospitalization, symptoms and quality of life), from published pair counts or percentages; descriptive, not pooled.
  The review does not report this pooled win ratio (Supplemental Table S1H): because the hierarchies differ, the pooled value drawn
  in panel A is an output of the code, not a result of the review.
- **F11_severity.** TRISCEND II at 18 months by baseline tricuspid regurgitation severity (severe; massive or torrential): Kaplan-Meier
  risk differences, transcatheter replacement minus control, in percentage points (values below 0 favor TTVI), from Figure 5 of the report
  cited as reference 26 of the manuscript (Lurz et al.). Interaction P (Altman-Bland, calculated from the published intervals): first heart-failure hospitalization 0.009; death or
  heart-failure hospitalization 0.053; all-cause mortality 0.480. The review reports the published interaction P values (first
  heart-failure hospitalization 0.020; death or heart-failure hospitalization 0.078; all-cause mortality 0.585; Supplemental Table S1I);
  the calculated values above approximate them from the published intervals.
- **F12_rd_nnt.** Pooled Kaplan-Meier risk differences, control minus TTVI, in percentage points, at 1, 6 and 12 months for all-cause
  death (A) and first heart-failure hospitalization (B), from the pooled reconstructed curves, with within-trial bootstrap 95% intervals.
  The review does not report these pooled values (removed in version 12 of the Supplemental Material): the curves are pooled without
  stratification across trials with 1:1 and 2:1 allocation, so trial composition alone can shift them; the figure is an output of the
  code, not a result of the review.
- **F13_control_arm.** Pooled medical-therapy arms with reconstructed curves (TRILUMINATE full 572 cohort and TRISCEND II): death (solid
  blue line) and first heart-failure hospitalization (dashed blue line), with pointwise 95% confidence bands (light blue); descriptive. The
  black dashed vertical line
  at 12 months marks the start of permitted crossover in TRILUMINATE; intention-to-treat reads beyond 12 months are diluted by crossover.
- **F14_diuretic.** Change in furosemide-equivalent loop-diuretic dose by arm (arm-level means; TRILUMINATE and TRISCEND II). Pooled mean
  difference -16.7 (95% CI -29.9 to -3.5) mg/day, common effect, k = 2, with change standard deviations imputed at a correlation of 0.5;
  Tri.Fr reports dose bands only and TRICAVAL is narrative. Exploratory; not a validated estimate of dose change. The review does not
  report this pooled difference (Results and Supplemental Table S1K): the trials measured diuretic dose differently and the arm-level
  means are unpaired, so the value drawn is an output of the code, not a result of the review.
- **F15_responders.** Kansas City Cardiomyopathy Questionnaire responders by threshold, never pooled: improvement of at least 15
  points in TRILUMINATE (52% versus 24%; 249 and 248 analyzed) and of at least 10 points in TRISCEND II (66.4% versus 36.5%; 211 and 96
  analyzed); event counts derived from the published percentages and analyzed numbers; a risk ratio above 1 favors TTVI; the thresholds are distinct outcomes. A separate published
  alive-and-well end point (TRILUMINATE initial 350 cohort; 147 and 148 evaluable) was 74.8% versus 45.9%, published NNT 3.5 (2.5 to 5.5); its threshold boundary and its handling of death and missing data are not resolved by the report.
