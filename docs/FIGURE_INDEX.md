# Figure index

Which file of `05_FIGURES` is which figure. The numbers are those of the manuscript draft of 21 December 2026 and its Supplemental Material; they will be updated if the numbering changes before submission. Each PNG file listed here was compared byte for byte with the image placed in the manuscript or in the Supplemental Material, and is identical to it.

Every figure exists as `<name>_300dpi.png` and `<name>.pdf`, written by the analysis code. The flow diagram is the exception: it exists as `F00_prisma_flow_v07.png` and `F00_prisma_flow_v07.pdf`, and no script of this repository draws it (it was drawn from the screening counts).

## Manuscript

| Figure | File name | Content | Written by |
|---|---|---|---|
| Figure 1 | `F00_prisma_flow_v07` | PRISMA 2020 flow diagram | drawn outside the analysis code |
| Figure 2 | `F02_forest_coprimary` | Co-primary outcomes at the longest follow-up: all-cause mortality and first heart-failure hospitalization (forest plots) | `02_meta_analysis_v62.qmd` |
| Figure 3 | `F04_km_pooled` | Death and first heart-failure hospitalization over time in two trials (pooled reconstructed curves) | `02_meta_analysis_v62.qmd` |

## Supplemental Material

| Figure | File name | Content | Written by |
|---|---|---|---|
| Figure S1 | `F01_ipd_check_TRILUMINATE`, `F01_ipd_check_TRILUMINATE_p2`, `F01_ipd_check_TRILUMINATE_p3`, `F01_ipd_check_TRISCEND2`, `F01_ipd_check_TRIFR`, `F01_ipd_check_TRICIHF`, `F01_ipd_check_CLASP2TR`, `F01_ipd_check_TRAVEL3` | Reconstruction checks: reconstructed curves over the digitized published points, by trial (eight images, in this order) | `01_ipd_reconstruction_v18.qmd` |
| Figure S2 | `F05_rmst` | Restricted mean survival time, by trial | `02_meta_analysis_v62.qmd` |
| Figure S3 | `F06_tsa_mortality` | Trial sequential analysis of all-cause mortality | `02_meta_analysis_v62.qmd` |
| Figure S4 | `F07_tsa_hfh` | Trial sequential analysis of first heart-failure hospitalization | `02_meta_analysis_v62.qmd` |
| Figure S5 | `F08_forest_secondary`, `F08_forest_secondary_p2` | Secondary outcomes (forest plots, two images) | `02_meta_analysis_v62.qmd` |
| Figure S6 | `F03_forest_12m` | Co-primary outcomes at 12 months (forest plots) | `02_meta_analysis_v62.qmd` |
| Figure S7 | `F09_bayesian_forest` | Pooled hazard ratios of the co-primary outcomes, Bayesian models | `03_extended_analyses_v40.qmd` |
| Figure S8 | `F16_composite_curves` | Reconstructed composite of death or heart-failure hospitalization | `02_meta_analysis_v62.qmd` |

## Not printed in the manuscript or its Supplemental Material

`F10_winratio`, `F11_severity`, `F12_rd_nnt`, `F13_control_arm`, `F14_diuretic` and `F15_responders` are outputs of `03_extended_analyses_v40.qmd` that the review does not print. `05_FIGURES/FIGURE_NOTES.md` describes each of them and says why the pooled values drawn in F10, F12 and F14 are not results of the review.
