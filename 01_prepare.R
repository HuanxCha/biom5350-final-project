# =============================================================================
# 01_prepare.R
#
# BIOM5350 Final Project — Step 1: Data download, sample matching, sample QC
#
# Purpose:
#   1. Download NCBI gene-level RNA-seq counts, GEO series matrix, and MAGNet
#      phenotype annotations for GSE141910.
#   2. Map count-matrix GSM columns -> sample titles (from series matrix)
#      -> MAGNet sample_name (from phenoData.csv).
#   3. Restrict to DCM and non-failing donor (NF) samples only; exclude HCM
#      and PPCM.
#   4. Stop on duplicate join keys before merging. Report, separately:
#        (a) GEO series-matrix records with no matching NCBI count column
#        (b) NCBI count columns that fail to match MAGNet metadata
#   5. Verify counts columns and metadata rows are in identical order after
#      matching.
#   6. Print sample-level QC summaries (group counts, exclusions, missing
#      covariates, pool-by-group table, age/sex summaries, library sizes).
#   7. Save matched counts + metadata to disk for the modeling step.
#
# Inputs (all public, no login required):
#   - GSE141910 NCBI-generated gene-level counts (raw_counts_GRCh38.p13_NCBI.tsv.gz)
#   - GSE141910 GEO series matrix (maps GSM -> sample title)
#   - MAGNet phenoData.csv (sample_name -> age, gender, etiology, Library.Pool, etc.)
#
# Dependencies (CRAN packages; install once with install.packages() if needed):
#   - data.table   (fast reading of large tsv/csv files)
#   - stringr       (string parsing of the series matrix text file)
#
# Outputs:
#   - data_processed/matched_counts.rds   (genes x samples count matrix)
#   - data_processed/matched_metadata.rds (one row per sample, same order as
#                                           columns of matched_counts.rds)
#
# Run from the project root directory:
#   Rscript 01_prepare.R
# =============================================================================

suppressPackageStartupMessages({
  library(data.table)   # fast reading of large tsv files
  library(stringr)
})

set.seed(1)

# -----------------------------------------------------------------------------
# 0. Paths and setup
# -----------------------------------------------------------------------------

raw_dir  <- path.expand("~/P00_Final_Project_Data")
proc_dir <- "data_processed"
dir.create(proc_dir, showWarnings = FALSE, recursive = TRUE)

counts_file <- file.path(raw_dir, "GSE141910_raw_counts_GRCh38.p13_NCBI.tsv.gz")
matrix_file <- file.path(raw_dir, "GSE141910_series_matrix.txt.gz")
magnet_file <- file.path(raw_dir, "MAGNet_phenoData.csv")

stopifnot(all(file.exists(counts_file, matrix_file, magnet_file)))
message("Raw inputs found in: ", raw_dir)

# -----------------------------------------------------------------------------
# 1. Load NCBI gene-level counts
#    Rows = genes (Entrez/NCBI gene IDs), columns = GSM accessions.
# -----------------------------------------------------------------------------

counts_dt <- fread(counts_file)
gene_id_col <- names(counts_dt)[1]
gene_ids <- counts_dt[[gene_id_col]]
counts_mat <- as.matrix(counts_dt[, -1, with = FALSE])
rownames(counts_mat) <- gene_ids
colnames(counts_mat) <- names(counts_dt)[-1]

message("Counts matrix dimensions (genes x samples): ",
        paste(dim(counts_mat), collapse = " x "))

stopifnot(all(grepl("^GSM", colnames(counts_mat))))

# Stop on duplicate count-matrix columns (duplicate GSM) before anything else.
dup_counts_gsm <- colnames(counts_mat)[duplicated(colnames(counts_mat))]
if (length(dup_counts_gsm) > 0) {
  stop("Duplicate GSM accessions as columns in the counts matrix: ",
       paste(dup_counts_gsm, collapse = ", "))
}

# -----------------------------------------------------------------------------
# 2. Parse the GEO series matrix to map GSM -> sample title
# -----------------------------------------------------------------------------

sm_lines <- readLines(matrix_file)

extract_series_matrix_field <- function(lines, field_name) {
  hit <- grep(paste0("^!", field_name, "\\t"), lines, value = TRUE)
  if (length(hit) != 1) {
    stop("Expected exactly one line for field '", field_name,
         "' in series matrix; found ", length(hit))
  }
  vals <- str_split(hit, "\\t")[[1]][-1]
  gsub('^"|"$', "", vals)  # strip surrounding quotes
}

gsm_accession <- extract_series_matrix_field(sm_lines, "Sample_geo_accession")
sample_title  <- extract_series_matrix_field(sm_lines, "Sample_title")

stopifnot(length(gsm_accession) == length(sample_title))

gsm_to_title <- data.table(
  gsm_accession = gsm_accession,
  sample_title  = sample_title
)

message("GSM-to-title entries parsed from series matrix: ", nrow(gsm_to_title))

# STOP on duplicate join keys before merging anything.
dup_gsm   <- gsm_to_title$gsm_accession[duplicated(gsm_to_title$gsm_accession)]
dup_title <- gsm_to_title$sample_title[duplicated(gsm_to_title$sample_title)]
if (length(dup_gsm) > 0) {
  stop("Duplicate GSM accessions in series matrix (join key): ",
       paste(dup_gsm, collapse = ", "))
}
if (length(dup_title) > 0) {
  stop("Duplicate sample titles in series matrix (join key): ",
       paste(dup_title, collapse = ", "))
}

# -----------------------------------------------------------------------------
# 3. Load MAGNet phenotype annotations and standardize column names
#
#    The pinned phenoData.csv version uses 'gender' and 'Library.Pool'
#    instead of 'sex' and 'Pool'. Rename immediately after reading so the
#    rest of the script uses consistent names. RIN is not used by this
#    script and is not required.
# -----------------------------------------------------------------------------

magnet <- fread(magnet_file)

message("MAGNet phenoData.csv columns as read: ", paste(names(magnet), collapse = ", "))

rename_map <- c(gender = "sex", Library.Pool = "Pool")
for (old_name in names(rename_map)) {
  new_name <- rename_map[[old_name]]
  if (old_name %in% names(magnet)) {
    setnames(magnet, old_name, new_name)
    message("Renamed column '", old_name, "' -> '", new_name, "'")
  }
}

expected_cols <- c("sample_name", "etiology", "age", "sex", "Pool")
missing_cols <- setdiff(expected_cols, names(magnet))
if (length(missing_cols) > 0) {
  stop("MAGNet phenoData.csv is missing expected column(s) after renaming: ",
       paste(missing_cols, collapse = ", "),
       ". Inspect names(magnet) and update the rename_map/expected_cols above.")
}

message("MAGNet phenoData rows: ", nrow(magnet))
message("MAGNet etiology categories present: ",
        paste(sort(unique(magnet$etiology)), collapse = ", "))

# STOP on duplicate join keys before merging.
dup_sample_name <- magnet$sample_name[duplicated(magnet$sample_name)]
if (length(dup_sample_name) > 0) {
  stop("Duplicate sample_name values in MAGNet annotation (join key): ",
       paste(dup_sample_name, collapse = ", "))
}

# -----------------------------------------------------------------------------
# 4. Chain the mapping: counts column (GSM) -> sample_title -> MAGNet sample_name
#
#    Report two distinct failure modes separately:
#      (a) GEO series-matrix records with NO corresponding NCBI count column
#          (i.e., GSMs in the series matrix but absent from the counts matrix)
#      (b) NCBI count columns that fail to match MAGNet metadata
#          (i.e., GSMs in the counts matrix whose title has no MAGNet
#          sample_name match)
#
#    FLAG FOR VERIFICATION IN COCALC:
#    This assumes GEO's Sample_title equals MAGNet's sample_name verbatim.
#    Inspect any unmatched values printed below; if titles differ by a
#    prefix/suffix or casing, add a cleaning step before the join.
# -----------------------------------------------------------------------------

# (a) Series-matrix GSMs with no corresponding counts column.
geo_no_count_col <- setdiff(gsm_to_title$gsm_accession, colnames(counts_mat))
message("GEO series-matrix records with NO corresponding NCBI count column: ",
        length(geo_no_count_col))
if (length(geo_no_count_col) > 0) {
  print(gsm_to_title[gsm_accession %in% geo_no_count_col])
}

# (b) Count columns that fail to match metadata (title or MAGNet sample_name).
counts_sample_map <- data.table(gsm_accession = colnames(counts_mat))
counts_sample_map <- merge(counts_sample_map, gsm_to_title,
                            by = "gsm_accession", all.x = TRUE)

no_title_match <- counts_sample_map[is.na(sample_title)]
message("Count columns with NO sample_title found in series matrix: ",
        nrow(no_title_match))
if (nrow(no_title_match) > 0) {
  print(no_title_match)
}

merged <- merge(counts_sample_map, magnet,
                 by.x = "sample_title", by.y = "sample_name",
                 all.x = TRUE)

no_magnet_match <- merged[!is.na(sample_title) & is.na(etiology)]
message("Count columns with a title but NO matching MAGNet metadata: ",
        nrow(no_magnet_match))
if (nrow(no_magnet_match) > 0) {
  print(no_magnet_match[, .(gsm_accession, sample_title)])
}

# Drop any samples that failed to match at either step; record how many.
n_total_counts_cols <- nrow(merged)
merged <- merged[!is.na(sample_title) & !is.na(etiology)]
n_dropped_unmatched <- n_total_counts_cols - nrow(merged)
message("Total count columns dropped for failed ID matching: ", n_dropped_unmatched,
        " (", n_total_counts_cols, " -> ", nrow(merged), " retained)")

# Check for duplicate GSM accessions after merge (would indicate a one-to-many
# join slipped through despite the earlier duplicate-key stops).
dup_after_merge <- merged$gsm_accession[duplicated(merged$gsm_accession)]
if (length(dup_after_merge) > 0) {
  stop("Duplicate GSM accessions after merge — one-to-many join detected: ",
       paste(dup_after_merge, collapse = ", "))
}

# -----------------------------------------------------------------------------
# 5. Restrict to DCM and non-failing donor (NF) samples only
#
#    FLAG FOR VERIFICATION IN COCALC:
#    Confirm the exact category labels used in the 'etiology' column
#    (e.g., "DCM", "HCM", "PPCM", "NF" or "Donor") by inspecting the printed
#    table below and adjust dcm_label/nf_label if they differ.
# -----------------------------------------------------------------------------

message("Full etiology counts before group restriction:")
print(table(merged$etiology))

dcm_label <- "DCM"
nf_label  <- "NF"   # adjust if MAGNet uses "Donor" or similar

keep_group <- merged$etiology %in% c(dcm_label, nf_label)
excluded_other <- merged[!keep_group]

message("Samples excluded as neither DCM nor NF (e.g., HCM, PPCM): ",
        nrow(excluded_other))
if (nrow(excluded_other) > 0) {
  message("Excluded sample etiology breakdown:")
  print(table(excluded_other$etiology))
}

merged <- merged[keep_group]
merged[, group := factor(etiology, levels = c(nf_label, dcm_label))]

message("Group counts after restricting to DCM and NF:")
print(table(merged$group))

# -----------------------------------------------------------------------------
# 6. Check missingness in age, sex, pool for the retained samples
# -----------------------------------------------------------------------------

missing_age  <- sum(is.na(merged$age))
missing_sex  <- sum(is.na(merged$sex))
missing_pool <- sum(is.na(merged$Pool))

message("Missing age  (DCM+NF samples): ", missing_age)
message("Missing sex  (DCM+NF samples): ", missing_sex)
message("Missing pool (DCM+NF samples): ", missing_pool)

if (missing_age > 0 || missing_sex > 0 || missing_pool > 0) {
  message("ACTION NEEDED: samples with missing covariates will need to be",
          " excluded before modeling; review before proceeding to 02_model.R.")
}

# -----------------------------------------------------------------------------
# 7. Pool-by-group table and age/sex summaries by group
# -----------------------------------------------------------------------------

message("Pool-by-group cross-tabulation:")
print(table(Pool = merged$Pool, Group = merged$group))

message("Age summary by group:")
print(merged[, as.list(summary(age)), by = group])

message("Sex counts by group:")
print(table(Sex = merged$sex, Group = merged$group))

# -----------------------------------------------------------------------------
# 8. Align counts matrix to the matched/filtered metadata, in identical order
# -----------------------------------------------------------------------------

counts_mat_matched <- counts_mat[, merged$gsm_accession, drop = FALSE]

stopifnot(identical(colnames(counts_mat_matched), merged$gsm_accession))
message("Counts columns and metadata rows confirmed in identical order. ",
        "Final matched sample count: ", ncol(counts_mat_matched))

# -----------------------------------------------------------------------------
# 9. Library size summary (post-matching, pre-gene-filtering)
#    Flag unusually low or high library sizes for manual review; this script
#    does not drop samples automatically.
# -----------------------------------------------------------------------------

lib_sizes <- colSums(counts_mat_matched)
merged[, library_size := lib_sizes[match(gsm_accession, names(lib_sizes))]]

message("Library size summary (total counts per sample):")
print(summary(lib_sizes))

lib_median <- median(lib_sizes)
lib_mad    <- mad(lib_sizes)
low_cut  <- lib_median - 3 * lib_mad
high_cut <- lib_median + 3 * lib_mad

flagged <- merged[library_size < low_cut | library_size > high_cut]
message("Samples flagged for unusual library size (median +/- 3*MAD): ",
        nrow(flagged))
if (nrow(flagged) > 0) {
  print(flagged[, .(gsm_accession, sample_title, group, library_size)])
  message("These are FLAGGED FOR REVIEW ONLY — not dropped automatically. ",
          "Decide exclusion criteria explicitly before 02_model.R.")
}

message("Library size by group (median, IQR):")
print(merged[, .(median = median(library_size),
                  q1 = quantile(library_size, .25),
                  q3 = quantile(library_size, .75)), by = group])

# -----------------------------------------------------------------------------
# 10. Save matched, QC-annotated data for the modeling step
# -----------------------------------------------------------------------------

saveRDS(counts_mat_matched, file.path(proc_dir, "matched_counts.rds"))
saveRDS(merged,             file.path(proc_dir, "matched_metadata.rds"))

message("Saved: ", file.path(proc_dir, "matched_counts.rds"))
message("Saved: ", file.path(proc_dir, "matched_metadata.rds"))
message("01_prepare.R complete.")
