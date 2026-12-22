# SETUP_ENV.R | Bootstrap or repair the renv environment, then snapshot. Author sources once.
# Ruled order 2026-08-21: pin, wd swap, bootstrap branch, activation with guard, installs, snapshot.
PROJECT_DIR <- "C:/Users/manoe/OneDrive/Área de Trabalho/TTVI vs OMT"
stopifnot(dir.exists(PROJECT_DIR))
Sys.setenv(RENV_PROJECT = PROJECT_DIR)  # DP-19: activate.R resolves the project from RENV_PROJECT, else getwd()
owd <- setwd(PROJECT_DIR); on.exit(setwd(owd), add = TRUE)
if (!requireNamespace("renv", quietly = TRUE)) install.packages("renv")
if (!file.exists(file.path(PROJECT_DIR, "renv", "activate.R"))) renv::init(bare = TRUE, restart = FALSE)  # bootstrap only when no activation script exists (ruled 2026-08-21; was conditioned on renv.lock)
act <- file.path(PROJECT_DIR, "renv", "activate.R"); if (!file.exists(act)) stop("renv/activate.R still absent after init: report this console output"); source(act)  # DP-19 addendum
if (!any(grepl("renv/library", .libPaths(), fixed = TRUE))) stop("renv library not on .libPaths() after activation: report this console output")
pkgs <- c("quarto","metafor","meta","readxl","rstudioapi","png","digest","survival","survRM2","IPDfromKM","RTSA","bayesmeta","here")
for (p in pkgs) if (!requireNamespace(p, quietly = TRUE)) tryCatch(install.packages(p), error = function(e) message("INSTALL FAILED: ", p, " - ", conditionMessage(e)))
renv::snapshot(prompt = FALSE)
writeLines(capture.output(sessionInfo()), file.path(PROJECT_DIR, "04_ANALYSIS", "SESSION_INFO_SETUP.txt"))
cat("Environment ready. renv.lock written. Keep SESSION_INFO_SETUP.txt with the run records.\n")
