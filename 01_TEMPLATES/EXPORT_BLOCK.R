PROJECT_DIR <- "C:/Users/manoe/OneDrive/Área de Trabalho/TTVI vs OMT"
Sys.setenv(RENV_PROJECT = PROJECT_DIR)  # DP-19 addendum 2: pin before activation so a direct Render from 04_ANALYSIS/QMD cannot bootstrap a renv tree outside the root
if (file.exists(file.path(PROJECT_DIR, "renv", "activate.R"))) source(file.path(PROJECT_DIR, "renv", "activate.R"))
if (!dir.exists(PROJECT_DIR)) stop("PROJECT_DIR not found - edit the path above")
FIG_DIR <- file.path(PROJECT_DIR, "05_FIGURES"); ANALYSIS_DIR <- file.path(PROJECT_DIR, "04_ANALYSIS")
dir.create(FIG_DIR, showWarnings = FALSE, recursive = TRUE); dir.create(ANALYSIS_DIR, showWarnings = FALSE, recursive = TRUE)
set.seed(20260816)  # declared even where no randomness exists (DP-04)
file_hash <- function(p) digest::digest(p, algo = "sha256", file = TRUE)
png_edge_ink_check <- function(path, border = 3, white = 0.995) {
  img <- png::readPNG(path); if (length(dim(img)) == 3) img <- img[, , 1:3, drop = FALSE]
  top <- img[1:border, , , drop = FALSE]; bot <- img[(dim(img)[1]-border+1):dim(img)[1], , , drop = FALSE]
  lef <- img[, 1:border, , drop = FALSE]; rig <- img[, (dim(img)[2]-border+1):dim(img)[2], , drop = FALSE]
  if (min(top, bot, lef, rig) < white) stop("GEOMETRY GUARD: ink touches canvas edge in ", basename(path))
  invisible(TRUE) }
export_all <- function(draw_fun, stub, width = 10, height = 6) {
  paths <- c(tif = file.path(FIG_DIR, paste0(stub, "_1200dpi.tif")), png = file.path(FIG_DIR, paste0(stub, "_300dpi.png")), pdf = file.path(FIG_DIR, paste0(stub, ".pdf")))
  tiff(paths["tif"], width = width, height = height, units = "in", res = 1200, compression = "lzw", type = "cairo"); draw_fun(); dev.off()
  png(paths["png"], width = width, height = height, units = "in", res = 300, type = "cairo"); draw_fun(); dev.off()
  cairo_pdf(paths["pdf"], width = width, height = height); draw_fun(); dev.off()
  png_edge_ink_check(paths["png"])
  info <- file.info(paths); manifest <- file.path(FIG_DIR, "FIGURE_MANIFEST.txt")
  for (i in seq_along(paths)) cat(sprintf("%s | %s | %d bytes | sha256:%s | %s\n", format(Sys.time(), "%Y-%m-%d %H:%M:%S"), basename(paths[i]), info$size[i], file_hash(paths[i]), R.version.string), file = manifest, append = TRUE)
  cat(sprintf("%-52s %10.2f MB\n", basename(paths), info$size / 1024^2), sep = ""); invisible(paths) }
read_sheet <- function(path, sheet, skip = 0, expect_k = NULL, expect_N = NULL, n_col = "N", key_col = "Trial") {
  d <- as.data.frame(readxl::read_excel(path, sheet = sheet, skip = skip)); d <- d[!is.na(d[[key_col]]), ]
  cat(sheet, ": k =", nrow(d), if (n_col %in% names(d)) paste("| N =", sum(as.numeric(d[[n_col]]), na.rm = TRUE)) else "", "\n")
  if (!is.null(expect_k)) stopifnot(nrow(d) == expect_k); if (!is.null(expect_N)) stopifnot(sum(as.numeric(d[[n_col]]), na.rm = TRUE) == expect_N); d }
HOUSE <- list(diamond_fill = "#87CEEB", diamond_border = "#4682B4", ref_col = "red", ref_lty = 2, ref_lwd = 1.5, pch = 15, cex = 0.92, cex_foot = 0.88, cex_title = 1.05, cex_events = 0.85, step = 0.11)
