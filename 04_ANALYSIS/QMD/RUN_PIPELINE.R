# RUN_PIPELINE.R | One click: renders every CURRENT production QMD, in order, and records the run.
# v35 runner (DP-161, 2026-10-09; from RUN_PIPELINE_SUCCESSOR_PROPOSAL_v01, approved by the author).
# Usage: open in RStudio and press Source. Nothing else. A stopifnot failure halts the run.
# Each Source writes 04_ANALYSIS/RUNS/run_<timestamp>/ with input/output hashes before and after, the QMDs as run,
# RUN_LOG, RENV_STATUS and SESSION_INFO; the render itself is in place as before (figures to 05_FIGURES).
PROJECT_DIR <- "C:/Users/manoe/OneDrive/Área de Trabalho/TTVI vs OMT"
Sys.setenv(RENV_PROJECT = PROJECT_DIR)
act <- file.path(PROJECT_DIR, "renv", "activate.R"); if (!file.exists(act)) stop("renv/activate.R not found: run 04_ANALYSIS/SETUP_ENV.R once")
owd <- setwd(PROJECT_DIR); source(act); setwd(owd)
if (!any(grepl("renv/library", .libPaths(), fixed = TRUE))) stop("renv library not on .libPaths() after activation: report this console output")
QMD_DIR <- file.path(PROJECT_DIR, "04_ANALYSIS", "QMD"); LOG_DIR <- file.path(PROJECT_DIR, "04_ANALYSIS", "RENDER_LOGS")
RUN_ID  <- format(Sys.time(), "run_%Y%m%d_%H%M%S")
RUN_DIR <- file.path(PROJECT_DIR, "04_ANALYSIS", "RUNS", RUN_ID)
if (dir.exists(RUN_DIR)) stop("run folder already exists: ", RUN_DIR)
dir.create(RUN_DIR, recursive = TRUE); dir.create(LOG_DIR, showWarnings = FALSE, recursive = TRUE)
Sys.setenv(R_LIBS = paste(.libPaths(), collapse = .Platform$path.sep))
preflight <- c("IPDfromKM","survival","survRM2","meta","metafor","digest","png","readxl","quarto")
missing_pkgs <- preflight[!vapply(preflight, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing_pkgs)) stop("PREFLIGHT: not installed in this session: ", paste(missing_pkgs, collapse = ", "))
qmds <- c("01_ipd_reconstruction_v18.qmd", "02_meta_analysis_v62.qmd", "03_extended_analyses_v40.qmd")  # kept in step with QMD_REGISTRY.md
watch_dirs <- file.path(PROJECT_DIR, c("03_DATA", "05_FIGURES", "06_TABLES"))
snap <- function() {
  f <- unlist(lapply(watch_dirs, list.files, recursive = TRUE, full.names = TRUE))
  f <- f[!grepl("/_SUPERSEDED/|/_SNAPSHOT|/~\\$", f)]
  data.frame(file = sub(paste0(PROJECT_DIR, "/"), "", f, fixed = TRUE),
             bytes = file.size(f),
             sha256 = vapply(f, function(p) tryCatch(digest::digest(p, algo = "sha256", file = TRUE), error = function(e) NA_character_), character(1)),
             stringsAsFactors = FALSE, row.names = NULL)
}
before <- snap(); write.csv(before, file.path(RUN_DIR, "HASHES_BEFORE.csv"), row.names = FALSE)
file.copy(file.path(QMD_DIR, qmds), RUN_DIR)
rs_out <- character(0)
rs_msg <- tryCatch(capture.output(rs_out <- capture.output(renv::status()), type = "message"),
                   error = function(e) paste("renv::status() failed:", conditionMessage(e)))
writeLines(c(rs_out, rs_msg), file.path(RUN_DIR, "RENV_STATUS.txt"))
setwd(QMD_DIR)
log_file <- file.path(RUN_DIR, "RUN_LOG.txt")
for (q in qmds) {
  cat("==== Rendering", q, "====\n")
  ok <- tryCatch({ quarto::quarto_render(q); TRUE }, error = function(e) { message("FAILED: ", conditionMessage(e)); FALSE })
  line <- sprintf("%s | %s | %s | %s\n", format(Sys.time(), "%Y-%m-%d %H:%M:%S"), RUN_ID, q, if (ok) "OK" else "FAILED")
  cat(line, file = log_file, append = TRUE); cat(line, file = file.path(LOG_DIR, "RUN_LOG.txt"), append = TRUE)
  if (!ok) { setwd(owd); stop("STOP at ", q, ": report this console output. Nothing after it was run.") }
}
setwd(owd)
writeLines(capture.output(sessionInfo()), file.path(RUN_DIR, "SESSION_INFO.txt"))
after <- snap(); write.csv(after, file.path(RUN_DIR, "HASHES_AFTER.csv"), row.names = FALSE)
m <- merge(before, after, by = "file", all = TRUE, suffixes = c("_before", "_after"))
changed <- m[is.na(m$sha256_before) | is.na(m$sha256_after) | m$sha256_before != m$sha256_after, ]
write.csv(changed, file.path(RUN_DIR, "OUTPUT_MANIFEST_CHANGED.csv"), row.names = FALSE)
cat("\nAll QMDs rendered. Run folder:", RUN_DIR, "\nChanged files:", nrow(changed), "\n")
