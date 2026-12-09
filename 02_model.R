# =============================================================================
# 02_model.R
#
# BIOM5350 Final Project — Step 2: limma-voom modeling and sensitivity figure
#
# Purpose:
#   1. Load matched counts + metadata from 01_prepare.R; re-verify alignment.
#   2. Set NF as the reference level for group; confirm both model designs
#      are full rank.
#   3. Filter low-expression genes once (defined by the group contrast of
#      interest) and apply TMM normalization once.
#   4. Estimate voom weights using the FULL model (group + Pool + age + sex)
#      and reuse those same weights for BOTH model fits, so the only
#      difference between fits is the presence of age/sex as covariates.
#   5. Fit:
#        Model 1: ~ group + Pool
#        Model 2: ~ group + Pool + age + sex
#      Apply Benjamini-Hochberg correction SEPARATELY within each model,
#      across the same tested gene set.
#   6. Save gene-level results (logFC and FDR from both models).
#   7. Report the median absolute difference in DCM-vs-NF log2 fold changes
#      between the two models.
#   8. Build the main comparison scatterplot (Model 1 vs Model 2 logFC,
#      equality line, 4-category FDR coloring).
#   9. Build a PCA diagnostic plot marking the 13 samples flagged for high
#      library size in 01_prepare.R (retained in the analysis, flagged here
#      for visual review only).
#
# Dependencies (CRAN/Bioconductor packages):
#   - edgeR      (DGEList, filterByExpr, calcNormFactors)
#   - limma      (voom, lmFit, eBayes, topTable, is.fullrank)
#   - ggplot2    (plots)
#   - data.table (table handling, consistent with 01_prepare.R)
#
# Inputs:
#   - data_processed/matched_counts.rds
#   - data_processed/matched_metadata.rds
#
# Outputs:
#   - data_processed/gene_level_results.rds / .csv
#   - figures/sensitivity_scatterplot.png
#   - figures/pca_library_size_flagged.png
#
# Run from the project root directory:
#   Rscript 02_model.R
# =============================================================================

suppressPackageStartupMessages({
  library(edgeR)
  library(limma)
  library(ggplot2)
  library(data.table)
})

set.seed(1)

proc_dir <- "data_processed"
fig_dir  <- "figures"
dir.create(fig_dir, showWarnings = FALSE, recursive = TRUE)

# -----------------------------------------------------------------------------
# 1. Load matched data and re-verify alignment
# -----------------------------------------------------------------------------

counts   <- readRDS(file.path(proc_dir, "matched_counts.rds"))
metadata <- readRDS(file.path(proc_dir, "matched_metadata.rds"))

message("Loaded counts matrix: ", nrow(counts), " genes x ", ncol(counts), " samples")
message("Loaded metadata: ", nrow(metadata), " rows")

stopifnot(ncol(counts) == nrow(metadata))
stopifnot(identical(colnames(counts), metadata$gsm_accession))
message("Counts columns and metadata rows confirmed identical and in matching order.")

# -----------------------------------------------------------------------------
# 2. Set NF as the reference level for group; confirm covariate types
# -----------------------------------------------------------------------------

metadata[, group := relevel(factor(group), ref = "NF")]
metadata[, Pool  := factor(Pool)]
metadata[, sex   := factor(sex)]
# age is left numeric (continuous covariate), as fit in the specified models.

message("Group levels (reference first): ", paste(levels(metadata$group), collapse = ", "))
message("Group counts: ")
print(table(metadata$group))

# -----------------------------------------------------------------------------
# 3. Build both model designs and confirm full rank BEFORE any fitting
# -----------------------------------------------------------------------------

design1 <- model.matrix(~ group + Pool, data = metadata)
design2 <- model.matrix(~ group + Pool + age + sex, data = metadata)

message("Model 1 (~ group + Pool) design dimensions: ",
        paste(dim(design1), collapse = " x "))
message("Model 2 (~ group + Pool + age + sex) design dimensions: ",
        paste(dim(design2), collapse = " x "))

if (!limma::is.fullrank(design1)) {
  stop("Model 1 design (~ group + Pool) is NOT full rank. Check for empty ",
       "pool-by-group combinations or collinear covariates before proceeding.")
}
if (!limma::is.fullrank(design2)) {
  stop("Model 2 design (~ group + Pool + age + sex) is NOT full rank. Check ",
       "for collinearity between age/sex and group/Pool before proceeding.")
}
message("Both model designs confirmed full rank.")

# Confirm the group coefficient name is identical in both designs, since we
# will extract this coefficient from both fits below.
group_coef <- grep("^group", colnames(design1), value = TRUE)
stopifnot(length(group_coef) == 1)
stopifnot(group_coef %in% colnames(design2))
message("Group coefficient to be extracted from both fits: ", group_coef)

# -----------------------------------------------------------------------------
# 4. Filter low-expression genes ONCE and apply TMM normalization ONCE
#
#    DECISION: The expression filter is defined by `group` (DCM vs NF)
#    alone, via filterByExpr(dge, group = metadata$group), rather than by
#    the full model design matrix. The biological contrast this project is
#    built around is DCM vs NF; the filter should therefore retain genes
#    expressed well enough to support THAT comparison. Pool, age, and sex
#    are adjustment covariates in the regression models, not part of the
#    contrast the filter is meant to protect, so they are deliberately
#    excluded from the filtering step and enter only at the model-fitting
#    stage below. This also guarantees the identical gene set feeds both
#    Model 1 and Model 2, since neither model's extra covariates (Pool in
#    both; age/sex in Model 2 only) can change which genes pass the filter.
# -----------------------------------------------------------------------------

dge <- DGEList(counts = counts)

keep <- filterByExpr(dge, group = metadata$group)
message("Genes before expression filtering: ", nrow(dge))
message("Genes after expression filtering (filtered by group = DCM vs NF): ",
        sum(keep))

dge <- dge[keep, , keep.lib.sizes = FALSE]
dge <- calcNormFactors(dge, method = "TMM")

message("TMM normalization factors summary:")
print(summary(dge$samples$norm.factors))

# -----------------------------------------------------------------------------
# 5. Estimate voom weights using the FULL model design, then reuse those
#    exact weights for both fits. Passing the same voom EList object (v) to
#    lmFit() for both designs below ensures the precision weights are
#    identical between the two models; only the design matrix changes.
# -----------------------------------------------------------------------------

v <- voom(dge, design = design2, plot = FALSE)
message("voom weights estimated using the full model (~ group + Pool + age + sex).")
message("Expression matrix for modeling: ", nrow(v$E), " genes x ", ncol(v$E), " samples")

# -----------------------------------------------------------------------------
# 6. Fit both models using the SAME voom weights (v), DIFFERENT designs
# -----------------------------------------------------------------------------

fit1 <- lmFit(v, design = design1)
fit1 <- eBayes(fit1)

fit2 <- lmFit(v, design = design2)
fit2 <- eBayes(fit2)

message("Model 1 (~ group + Pool) and Model 2 (~ group + Pool + age + sex) fit ",
        "using identical voom weights from the full model.")

# -----------------------------------------------------------------------------
# 7. Extract gene-level DCM-vs-NF results from each model, same gene order.
#    sort.by = "none" keeps rows in the original (identical) gene order for
#    both models, which is required before merging and comparing them below.
# -----------------------------------------------------------------------------

res1 <- topTable(fit1, coef = group_coef, number = Inf, sort.by = "none")
res2 <- topTable(fit2, coef = group_coef, number = Inf, sort.by = "none")

stopifnot(identical(rownames(res1), rownames(res2)))

# Apply Benjamini-Hochberg correction separately within each model, across
# the same tested gene set (topTable's default adjust.method = "BH" already
# does this per call; we recompute explicitly here for transparency/audit).
padj1 <- p.adjust(res1$P.Value, method = "BH")
padj2 <- p.adjust(res2$P.Value, method = "BH")

stopifnot(max(abs(padj1 - res1$adj.P.Val)) < 1e-10)
stopifnot(max(abs(padj2 - res2$adj.P.Val)) < 1e-10)

# -----------------------------------------------------------------------------
# 8. Build the combined gene-level results table
# -----------------------------------------------------------------------------

gene_results <- data.table(
  gene_id       = rownames(res1),
  logFC_model1  = res1$logFC,
  pval_model1   = res1$P.Value,
  padj_model1   = padj1,
  logFC_model2  = res2$logFC,
  pval_model2   = res2$P.Value,
  padj_model2   = padj2
)

gene_results[, abs_diff := abs(logFC_model1 - logFC_model2)]

gene_results[, fdr_category := fifelse(
  padj_model1 < 0.05 & padj_model2 < 0.05, "Significant in both",
  fifelse(padj_model1 < 0.05 & padj_model2 >= 0.05, "Model 1 only",
          fifelse(padj_model1 >= 0.05 & padj_model2 < 0.05, "Model 2 only",
                  "Neither")))]

gene_results[, fdr_category := factor(
  fdr_category,
  levels = c("Significant in both", "Model 1 only", "Model 2 only", "Neither"))]

message("Gene counts by FDR category (5% threshold):")
print(table(gene_results$fdr_category))

# -----------------------------------------------------------------------------
# 9. Report the median absolute difference in DCM-vs-NF log2 fold changes
# -----------------------------------------------------------------------------

median_abs_diff <- median(gene_results$abs_diff)
message("Median absolute difference in DCM-vs-NF log2FC between models: ",
        round(median_abs_diff, 4))

# -----------------------------------------------------------------------------
# 10. Save gene-level results
# -----------------------------------------------------------------------------

saveRDS(gene_results, file.path(proc_dir, "gene_level_results.rds"))
fwrite(gene_results, file.path(proc_dir, "gene_level_results.csv"))
message("Saved: ", file.path(proc_dir, "gene_level_results.rds"))
message("Saved: ", file.path(proc_dir, "gene_level_results.csv"))

# -----------------------------------------------------------------------------
# 11. Main display figure: Model 1 vs Model 2 logFC scatterplot
#     NOTE: Title shortened to avoid right-edge clipping; subtitle unchanged.
# -----------------------------------------------------------------------------

category_colors <- c(
  "Significant in both" = "#D55E00",
  "Model 1 only"        = "#0072B2",
  "Model 2 only"        = "#009E73",
  "Neither"             = "grey70"
)

scatter_plot <- ggplot(gene_results,
                        aes(x = logFC_model1, y = logFC_model2,
                            color = fdr_category)) +
  geom_abline(slope = 1, intercept = 0, linetype = "dashed", color = "black") +
  geom_point(alpha = 0.6, size = 1.2) +
  scale_color_manual(values = category_colors, name = "5% FDR status") +
  labs(
    title = "DCM fold changes before and after age/sex adjustment",
    subtitle = paste0("GSE141910 (MAGNet); median |logFC1 - logFC2| = ",
                       round(median_abs_diff, 4)),
    x = "log2FC, Model 1 (~ group + Pool)",
    y = "log2FC, Model 2 (~ group + Pool + age + sex)"
  ) +
  coord_equal() +
  theme_bw(base_size = 12) +
  theme(legend.position = "bottom")

ggsave(file.path(fig_dir, "dcm_fold_change_comparison.png"),
       scatter_plot, width = 7, height = 7, dpi = 300)
message("Saved: ", file.path(fig_dir, "dcm_fold_change_comparison.png"))

# -----------------------------------------------------------------------------
# 12. PCA diagnostic plot marking the 13 samples flagged for high library
#     size in 01_prepare.R. These are RETAINED in the primary analysis; this
#     plot is for visual review only, per your stated decision.
#
#     The flag is recomputed here from the saved library_size column using
#     the same median +/- 3*MAD rule applied in 01_prepare.R, so the flagged
#     set matches exactly what was reported in the QC step.
# -----------------------------------------------------------------------------

lib_median <- median(metadata$library_size)
lib_mad    <- mad(metadata$library_size)
low_cut    <- lib_median - 3 * lib_mad
high_cut   <- lib_median + 3 * lib_mad

metadata[, lib_size_flag := fifelse(
  library_size < low_cut | library_size > high_cut,
  "Flagged (high library size)", "Not flagged")]

message("Samples re-identified as flagged for library size in 02_model.R: ",
        sum(metadata$lib_size_flag == "Flagged (high library size)"))

# PCA on the voom-transformed log2 expression values (v$E), genes as features.
pca <- prcomp(t(v$E), scale. = TRUE)
pca_var <- round(100 * (pca$sdev^2 / sum(pca$sdev^2)), 1)

pca_df <- data.table(
  gsm_accession = metadata$gsm_accession,
  PC1 = pca$x[, 1],
  PC2 = pca$x[, 2],
  group = metadata$group,
  lib_size_flag = metadata$lib_size_flag
)

pca_plot <- ggplot(pca_df, aes(x = PC1, y = PC2)) +
  geom_point(aes(color = group, shape = lib_size_flag),
             size = 2, alpha = 0.8) +
  scale_shape_manual(values = c("Flagged (high library size)" = 17,
                                 "Not flagged" = 16),
                      name = "Library size QC") +
  labs(
    title = "PCA of voom-normalized expression, with flagged samples marked",
    subtitle = "Samples flagged for high library size are retained in the primary analysis",
    x = paste0("PC1 (", pca_var[1], "% variance)"),
    y = paste0("PC2 (", pca_var[2], "% variance)"),
    color = "Group"
  ) +
  theme_bw(base_size = 12) +
  theme(legend.position = "bottom", legend.box = "vertical")

ggsave(file.path(fig_dir, "pca_library_size_flagged.png"),
       pca_plot, width = 7, height = 7, dpi = 300)
message("Saved: ", file.path(fig_dir, "pca_library_size_flagged.png"))

message("02_model.R complete.")
