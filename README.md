# Transcatheter tricuspid valve intervention versus medical therapy: data and code

Data, analysis code and outputs of a systematic review and meta-analysis of randomized trials that compared transcatheter tricuspid valve intervention (TTVI) plus medical therapy with medical therapy alone in adults with severe tricuspid regurgitation. Seven trials with 2,236 randomized participants are included. The review is registered in PROSPERO (CRD420261497617).

**Status: pre-submission snapshot of 22 December 2026.** The manuscript has not been submitted or peer reviewed, and these files may change before submission. The version that accompanies the submitted manuscript will be marked by a tagged release. `CHANGELOG.md` lists every change made to this repository.

## Contents

| Path | What it holds |
|---|---|
| `03_DATA/Extracao_TTVI_v22.xlsx` | Extraction workbook. Every trial-level value carries its report, page and table or figure (for CLASP II TR and TRAVEL III, the congress slide). |
| `03_DATA/ANALYSIS_INPUT_v12.xlsx` | Analysis input workbook: the values the meta-analysis reads, each with its source. |
| `03_DATA/KM_DIGITIZED_v03`, `KM_DIGITIZED_TRICIHF_v04`, `KM_DIGITIZED_VECTOR_v01`, `KM_DIGITIZED_TCT2026_v03` | Coordinates digitized from published Kaplan-Meier curves, with the published numbers at risk. The last folder holds the CLASP II TR and TRAVEL III curves presented at TCT 2026 (congress slides; not yet published). |
| `03_DATA/IPD_RECONSTRUCTED_v08` | Event and censoring times reconstructed from those curves with the Guyot algorithm (R package IPDfromKM), one file per curve. `IPD_RECONSTRUCTED_v07` is the previous set; the meta-analysis document reads it to confirm that the curves the two sets share are identical. No individual participant data were accessed. |
| `03_DATA/RESULTS_v01`, `03_DATA/RESULTS_EXT_v01` | Result tables written by the analysis. `MASTER_RESULTS.csv` and `MASTER_RESULTS_EXT.csv` hold every reported estimate. |
| `04_ANALYSIS/QMD` | The three Quarto documents (reconstruction, meta-analysis, extended analyses) and the runner `RUN_PIPELINE.R`. |
| `01_TEMPLATES/EXPORT_BLOCK.R` | Shared set-up and figure export, sourced by the three documents. |
| `05_FIGURES` | The figures as PNG (300 dpi) and PDF. `FIGURE_NOTES.md` holds the notes of the figures that are not printed in the manuscript or its Supplemental Material. |
| `docs/DATA_DICTIONARY.md` | Every sheet, column and file format. |
| `docs/FIGURE_INDEX.md` | Which file is which figure of the manuscript and of the Supplemental Material. |
| `renv.lock`, `renv/`, `.Rprofile`, `TTVI_vs_OMT.Rproj` | The R environment (R 4.5.2). `.Rprofile` activates renv when the project is opened. |
| `04_ANALYSIS/SETUP_ENV.R` | The script with which the authors built the environment. It is not needed to reproduce the analysis. |
| `MANIFEST.txt`, `tools/verify_manifest.py` | SHA-256 and size of every file, and a script that checks them. |

Folder numbers follow the authors' project folder, which is why some numbers are missing.

## Reproducing the analysis

The authors last ran the analysis on 18 December 2026 with R 4.5.2 on Windows 11; the three documents rendered in about five minutes. The package versions are recorded in `renv.lock` (108 packages, among them meta 8.5-0, metafor 5.0-1, survival 3.8-3, IPDfromKM 0.1.10, survRM2 1.0-4, RTSA 0.2.2 and bayesmeta 3.5).

1. Install R 4.5.2 and Quarto. The figure export uses R's cairo devices, so `capabilities("cairo")` must return `TRUE`.
2. Clone or download the repository and open `TTVI_vs_OMT.Rproj`. `.Rprofile` activates renv. Run `renv::restore()` once in the R console: it installs the package versions recorded in `renv.lock` into the project library.
3. Tell the code where the repository is. The scripts were written for the authors' folder, and four files set `PROJECT_DIR` to that path. Replace it with the path of your copy, with forward slashes, in:
   - `01_TEMPLATES/EXPORT_BLOCK.R`, line 1. Every document sources this file after setting its own path, so the value written here is the one in force.
   - `04_ANALYSIS/QMD/RUN_PIPELINE.R`, line 6.
   - `04_ANALYSIS/QMD/01_ipd_reconstruction_v18.qmd`, line 42.
   - `04_ANALYSIS/QMD/02_meta_analysis_v62.qmd`, line 242.

   `03_extended_analyses_v40.qmd` finds the folder from its own location and needs no edit.
4. In the R console, run `source("04_ANALYSIS/QMD/RUN_PIPELINE.R")`. The runner renders the three documents in order: `01_ipd_reconstruction_v18.qmd` (event times reconstructed from the digitized curves), `02_meta_analysis_v62.qmd` (the meta-analyses, the trial sequential analyses and most figures) and `03_extended_analyses_v40.qmd` (the Bayesian and other extended analyses).

Each run writes a folder `04_ANALYSIS/RUNS/run_<timestamp>` with the hashes of the data and figure files before and after the run, the run log, the renv status and the session information; its file `OUTPUT_MANIFEST_CHANGED.csv` lists every file whose hash changed. The documents contain checks that stop the render when a previously reported value is not reproduced. Figures are written to `05_FIGURES` as PNG, PDF and TIFF (1200 dpi; the TIFF files are not kept in this repository), and result tables to `03_DATA/RESULTS_v01` and `03_DATA/RESULTS_EXT_v01`. The PDF figures and the two console logs (`TSA_CONSOLE_LOG.txt`, `BAYES_CONSOLE_LOG.txt`) carry the time of the run, so their hashes differ from those in `MANIFEST.txt` after a run.

Do not run `04_ANALYSIS/SETUP_ENV.R`: it installs whatever package versions the repositories offer and then rewrites `renv.lock`.

## Integrity of the files

`MANIFEST.txt` gives the SHA-256 and the size of every file. To check a copy, run `python tools/verify_manifest.py` (Python 3, standard library only). The repository stores every file byte for byte (`.gitattributes` turns off line-ending conversion), so the hashes hold on every platform.

## Reading the files

- **Identifiers.** Notes in the workbooks, comments in the code and some result tables cite `DP-n` and `C-n`. These identify entries of the review's decision log and conflict log, which record the date, source and reason of each methodological decision and of each discrepancy between sources. The logs are not part of this repository; they are available from the authors on request. Deviations from the registered protocol are listed in Supplemental Table S8 of the manuscript. `UID n` is the number of a report in the sheet `Reports` of the extraction workbook.
- **Language.** The workbooks are the authors' working files. Column names are in English; many notes are in Portuguese. `docs/DATA_DICTIONARY.md` translates the recurring terms.

## How these files differ from the files the analysis ran on

For publication, internal file references, e-mail addresses and the names of software tools were edited out of free-text notes, comments and console messages. Compared with the authors' files:

- No data value differs. `MASTER_RESULTS.csv` and `MASTER_RESULTS_EXT.csv` are identical to the files written by the run of 18 December 2026.
- In the code, only comments, the wording of console messages and two source labels differ. The labels are in `02_meta_analysis_v62.qmd` and in `COUNTS_SOURCE_v01.csv`, which that document writes.
- In the two workbooks, 32 text cells differ: notes, and the contact cells of the sheet `Author_queries`, where e-mail addresses were replaced by "[e-mail removed]".
- In `KM_DIGITIZED_TCT2026_v03`, the README and the metadata lines of the six curve files were reworded; the curve rows are unchanged.

## Not included

The trial reports, their supplements and the congress slide sets (copyrighted; cited in the manuscript); images cropped from published or presented figures; the scripts that digitized the curves, which read those files; the screening records; and the review's internal working logs.

## License

- Code (`01_TEMPLATES`, `04_ANALYSIS`, `tools`): MIT License, in `LICENSE`.
- Data, figures and documentation (`03_DATA`, `05_FIGURES`, `docs` and this file): Creative Commons Attribution 4.0 International, in `LICENSE-DATA`.

`renv/activate.R` is generated by the R package renv and remains under that package's license. The trial results were extracted from published reports, which remain the works of their authors and publishers.

## Citation

Until the article is published, please cite this repository; `CITATION.cff` holds the reference. The reference of the article will be added on publication.

## Contact

Questions and error reports are welcome as issues in this repository.
