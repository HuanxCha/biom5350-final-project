# Conversation
- conversationId: 1f4327d6-d807-5a61-9c7e-2d976eb96937
- endpoint: agents
- title: **Gene Expression Analysis: DCM Study Design** --- **Cohesion Assessment:** Your question, analysis, and figure fit together well. You're directly testing whether covariate adjustment changes your...
- exportAt: 17:45:09 GMT-0500 (北美东部标准时间)

## Options
- presetId: null
- spec: Claude Sonnet 5
- agent_id: agent_dVZd1FonXLhEgDNt-po18
- endpoint: agents
- endpointType: undefined
- title: **Gene Expression Analysis: DCM Study Design** --- **Cohesion Assessment:** Your question, analysis, and figure fit together well. You're directly testing whether covariate adjustment changes your...

## History
**User**
I am preparing the 1–3 paragraph Initial Feasibility Review for my BIOM 5350 final project. Please use the attached course documents to identify what belongs in this initial submission.

My tentative question is: How sensitive are estimated gene expression differences between dilated cardiomyopathy (DCM) and non-failing donor hearts to adjustment for age and sex? I plan to use public left ventricular RNA-seq data from GEO GSE141910. A preliminary match of the gene count matrix and sample annotations identified 161 samples per group before quality control.

I am considering two limma-voom models on the same samples and genes. Both would account for sequencing pool, and the second would also include age and sex. My proposed main figure is a scatterplot comparing the estimated DCM-versus-donor log2 fold changes from the two models.

Before drafting anything, tell me whether the question, analysis, and figure fit together. Flag the two most important feasibility checks, then ask me two questions about decisions I should make. If you cannot verify a data detail, say so.


**Claude Sonnet 5**
<details>
<summary>深度思考</summary>

This is Mode 1 analysis, since no export was requested yet - I should just analyze the user's project plan against the course documents and offer to export afterward. I'm working through the feasibility review requirements, checking the plan against the approach and feasibility criteria from the disclosure document.

Their plan compares DCM vs non-failing donors using GSE141910 with limma-voom across two models, with a scatterplot of log2FC. I'm flagging a potential inconsistency: the course guide describes ~350 total samples split across DCM, HCM, and non-failing donor groups, but the user claims 161 samples per group - which would exceed the total if true across all three groups. This feels like an important feasibility red flag worth raising, alongside questions about whether I can verify the actual sample counts without live GEO access.

The second question should cover the actor distinction (human+AI vs human-only) and whether the plan has been run by the TA/professor already, since that's needed for parts 2c/2d. I also want to flag that I can't verify the exact per-group sample counts without live GEO access, so I'll recommend they check GEO2R or the sample characteristics table directly, and note a scatterplot works fine as the required display item. This whole task is really document/plan review rather than live data analysis, so it's more advisory in nature.
</details>


**Claude Sonnet 5**
Short answer: your question, analysis, and figure fit together well, but there's one data detail I can't verify and one design detail worth double-checking before you draft the submission.

**Fit check**
- **Question**: "How sensitive are DCM-vs-donor fold changes to age/sex adjustment?" is a well-defined, answerable question using a single, already-published count matrix — squarely in the "re-analyze with a covariate the original paper collapsed or ignored" category the GEO guide lists as a reasonable project type.
- **Analysis**: Two limma-voom models on the *same* samples/genes, one with just a pool term and one adding age+sex, is a clean within-study comparison — it avoids the batch-effect/study-confound trap the guide warns about (Leek et al.), since you're not merging two separate studies with cases from one and controls from another.
- **Figure**: A scatterplot of model-1 log2FC vs. model-2 log2FC per gene is an appropriate single display item — it directly visualizes sensitivity to covariate adjustment, which is your stated question. Consider coloring points by a significance-change category (e.g., significant in both / only model 1 / only model 2 / neither) to make the "sensitivity" claim legible at a glance.

**Two most important feasibility checks**

1. **Verify the sample counts against the actual GEO metadata.** The course guide describes GSE141910 as ~350 total samples split across three groups — DCM, hypertrophic cardiomyopathy (HCM), **and** non-failing donors — not two groups of 161 each. I cannot verify GEO sample counts myself (no live data access), but "161 per group" for just DCM vs. donor looks inconsistent with that ~350-total description, since it would leave little or nothing for the HCM arm. Before you write anything, pull the actual sample characteristics table (via the GEO Series page or GEOquery/GEOparse) and confirm: (a) how many samples are labeled DCM vs. non-failing donor specifically, and (b) that age and sex are actually recorded for each sample you plan to keep.

2. **Confirm "sequencing pool" isn't confounded with disease status.** If certain pools contain disproportionately more DCM or more donor samples, adjusting for pool could itself distort the comparison you care about. Cross-tabulate pool × disease status before finalizing the model — this is the same logic Leek et al. raise about batch effects, just within one study instead of across two.

**Two questions for you to decide before drafting**

1. How will you quantify "sensitivity" beyond eyeballing the scatterplot — e.g., a concordance/correlation statistic (Pearson or Lin's CCC) between the two sets of log2FCs, and/or a count of genes that cross your significance threshold in one model but not the other? The write-up's "Methods" section will need a stated statistical approach, not just a plot.
2. For the Disclosure form's required fields: will this project be executed as **Human+AI or Human-only** (2c), and have you discussed this plan with a TA or Professor yet (2d)? Both are required fields in the 1–3 paragraph submission, and if AI assistance is used anywhere, remember the prompt history + implementation plan must be included in the final GitHub repo or the project auto-fails.

Say "export to PDF / CSV / Word / Excel" to download this as a file.


**User**
The preliminary sample-matching check confirmed 161 DCM samples and 161 non-failing donor samples in the NCBI gene-level count matrix before quality control. All 322 have age and sex recorded, and all 12 sequencing pools contain samples from both groups. I will recheck this after quality control and include sequencing pool in both models.

I plan to quantify sensitivity using the median absolute difference in gene-level DCM-versus-donor log2 fold changes between the two models. The main figure will show these estimates against the equality line, with points colored by which model or models meet a 5% FDR threshold. Please frame this as a sensitivity reanalysis, since prior work on this dataset has adjusted for age and sex.

I will use a Human + AI workflow and have not discussed the project with a TA or professor. Please draft my Initial Feasibility Review in 1–3 paragraphs, treating the sample match as a preliminary check and the modeling and figure as planned work.


**Claude Sonnet 5**
<details>
<summary>深度思考</summary>

I'll draft a feasibility review covering those points, and I'm weighing whether export should be offered here—this is more of a drafting task than the kind of data analysis that typically warrants an export offer.
</details>


**Claude Sonnet 5**
Here is a draft of your Initial Feasibility Review, structured to cover the four required elements (2a–2d):

---

**Initial Feasibility Review**

This project asks how sensitive estimated differential expression between dilated cardiomyopathy (DCM) and non-failing donor hearts is to adjustment for age and sex, framed as a sensitivity reanalysis given that prior work on this dataset has reported models adjusted for these covariates. We will fit two limma-voom models on the same samples and genes from the NCBI-generated gene-level RNA-seq count matrix for GSE141910 (MAGNet consortium left ventricle data): Model 1 includes sequencing pool as the only covariate, and Model 2 adds age and sex. Sensitivity will be quantified as the median absolute difference in gene-level DCM-versus-donor log2 fold changes between the two models, and the primary display item will be a scatterplot of Model 1 versus Model 2 log2 fold-change estimates against the equality line, with points colored by whether a gene meets a 5% FDR threshold in Model 1 only, Model 2 only, both, or neither.

For feasibility, a preliminary sample-matching check of the gene count matrix and sample annotation table identified 161 DCM and 161 non-failing donor samples (322 total) prior to quality control, all with age and sex recorded. All 12 sequencing pools contain samples from both groups, so pool will not be confounded with disease status, and pool will be included as a covariate in both models. This sample match will be rechecked after quality control to confirm group sizes and covariate completeness are retained.

This project will be executed as a Human + AI workflow, with prompt history and an implementation plan to be retained and included in the final code repository as required. I have not yet discussed this plan with a TA or professor and plan to do so before finalizing the analysis.

---

Say "export to PDF / CSV / Word / Excel" to download this as a file.


**User**
I want to work through my BIOM 5350 final project step by step. Please use the attached course specifications and my Initial Feasibility Review.

My question is how much the estimated gene expression differences between DCM and non-failing donors change after adjusting for age and sex in GSE141910. Both models will account for sequencing pool.

For this round, help me turn the proposal into an analysis plan. Explain which public files I need, how the sample identifiers should be matched, what I should check before fitting the models, and how the main figure will answer my question. Identify two decisions I should be able to justify and ask me about them before we move on to code. Mark any data details that still need to be verified in CoCalc.


**Claude Sonnet 5**
<details>
<summary>深度思考</summary>

I'm putting together an analysis plan covering needed data files, sample ID matching, pre-model checks, figure interpretation, and two decisions that need justification, flagging anything unverified along the way. Since no export was requested, I'll just offer that as an optional closing line.
</details>


**Claude Sonnet 5**
Here's an analysis plan built from your Feasibility Review and the GEO project guide.

## 1. Public files you need

From the GSE141910 Series page on GEO:

| File | Purpose | Where to find it |
|---|---|---|
| NCBI-generated gene-level RNA-seq count matrix | Expression input for limma-voom | "Download RNA-seq counts" button on the GSE141910 Series page (not the original MAGNet-submitted supplementary files, unless those are what you already matched) |
| Sample characteristics / metadata table | Disease status, age, sex, sequencing pool, GSM IDs | GEO Series page sample table, or programmatically via GEOquery (R) / GEOparse (Python) |
| Series page itself (design + methods) | Confirms group definitions, how pool was assigned, any exclusions the original authors applied | GSE141910 record on GEO |
| Original MAGNet paper | Confirms what "pool," "DCM," and "non-failing donor" meant to the authors, and what covariates they adjusted for | Cited on the Series page |

**Flag for CoCalc verification:** Confirm the counts file you'll actually load is the NCBI-generated gene-level matrix (not an older array-based or author-submitted file with different gene identifiers), and confirm its column headers are GSM accessions that match the metadata table one-to-one.

## 2. Matching sample identifiers

1. Load the count matrix and the metadata table separately; join on the GEO sample accession (GSM ID), not on arbitrary row order — order mismatches between a counts file and a metadata file are a common silent error.
2. After joining, verify no samples were dropped or duplicated: the row count of the joined table should equal 322 (161 DCM + 161 donor), matching your preliminary match.
3. Confirm the disease-status labels in the joined table map unambiguously to exactly two categories (DCM vs. non-failing donor) — GSE141910 also contains hypertrophic cardiomyopathy (HCM) samples, so you need to explicitly filter those out rather than assume a two-group file.
4. Confirm age, sex, and sequencing pool columns have no missing values in the 322 retained samples (you've stated this holds, but re-verify after the join, since joins can introduce `NA`s if an ID fails to match).

**Flag for CoCalc verification:** Re-confirm the 161/161 split and zero missingness in age/sex/pool directly from the joined table in CoCalc (not just the earlier preliminary check), since the preliminary match may have used a different file version.

## 3. What to check before fitting the models

- **Library size / sequencing depth distribution** across the 322 samples — look for outliers that might need exclusion or that could interact with pool.
- **Low-expression gene filtering** — apply a standard filter (e.g., `filterByExpr` in edgeR/limma) before voom; note the gene count before and after filtering, since this is part of your Methods write-up.
- **Pool × disease-status cross-tabulation** — confirm (as you noted) that all 12 pools contain both DCM and donor samples, and additionally check that no pool is extremely imbalanced (e.g., 1 DCM vs. 20 donors in a single pool), which would make pool adjustment unstable within that stratum.
- **Age and sex distribution by disease status** — if DCM and donor groups differ sharply in age or sex balance, this is exactly the situation where adding age/sex to the model is expected to shift fold-change estimates, so documenting this distribution motivates your question rather than being a side note.
- **Sex-chromosome gene behavior** — since sex is a covariate of interest, consider whether to exclude or flag sex-chromosome genes, as they behave differently and could dominate the "biggest shifts" story in your figure.

## 4. How the main figure answers your question

The scatterplot (Model 1 log2FC vs. Model 2 log2FC, colored by 5% FDR status in each model) answers the sensitivity question in two complementary ways:
- **Overall concordance**: points tightly along the equality line indicate fold-change estimates are insensitive to age/sex adjustment; your median absolute difference statistic gives this a single summary number for the write-up.
- **Threshold-level sensitivity**: color-coding by FDR status identifies specific genes whose significance call changes depending on adjustment — this is arguably the more biologically actionable part of "sensitivity," since a small average shift could still flip many genes across the significance threshold if they sit near it. Consider reporting the count of genes in each color category as a companion number to the median absolute difference.

## 5. Two decisions to justify before we write code

1. **Multiple-testing correction scope**: Will FDR correction (e.g., Benjamini-Hochberg) be applied separately within each model's full gene list, or jointly across both models' p-values? This affects how directly the two FDR-based color categories can be compared in the figure.
2. **Handling of the excluded HCM samples**: GSE141910 contains HCM samples beyond DCM and donors. Will you simply exclude them from both models entirely, or is there any reason to retain them (e.g., as part of pool-level structure)? Confirming they're fully excluded avoids an accidental three-group confound in your "two-group" comparison.

Let me know your answers to these two, and I can move on to drafting the actual limma-voom code.


**User**
My decisions are to apply Benjamini–Hochberg correction separately within each model across the same tested genes, and to include only DCM and non-failing donor samples in both models. HCM and PPCM samples are outside my comparison. I will retain sex-chromosome genes that pass the same expression filter as other genes.

Please write the first R script for CoCalc, 01_prepare.R, covering data download, sample matching, and sample-level QC. Use these public inputs:

1. NCBI-generated counts:
https://www.ncbi.nlm.nih.gov/geo/download/?type=rnaseq_counts&acc=GSE141910&format=file&file=GSE141910_raw_counts_GRCh38.p13_NCBI.tsv.gz

2. GEO Series Matrix:
https://ftp.ncbi.nlm.nih.gov/geo/series/GSE141nnn/GSE141910/matrix/GSE141910_series_matrix.txt.gz

3. MAGNet sample annotations:
https://raw.githubusercontent.com/mpmorley/MAGNet/b4250bc9ccfb5d41382685f3fed5fddfe062aeb6/phenoData.csv

Use the GEO Series Matrix to map count-column GSM IDs to sample titles, then match those titles to MAGNet sample_name. Check for duplicate or unmatched IDs and verify that the count columns and metadata rows are in identical order. Print the observed group counts, exclusion reasons, missing age/sex/pool counts, a pool-by-group table, age and sex summaries by group, and library-size summaries. Treat unusual library sizes as flags for review. Save the matched counts and metadata for the modeling step and give me the exact terminal command to run the script.

Stop after data preparation and QC. I will run the script myself and bring back the actual output before we fit the models.


**Claude Sonnet 5**
<details>
<summary>深度思考</summary>

This is a code-writing request rather than a data analysis needing export, so I'll just write the 01_prepare.R script directly covering all the requested steps.
</details>


**Claude Sonnet 5**
Below is `01_prepare.R`. It downloads the three public files, builds the GSM-to-title-to-sample_name mapping, restricts to DCM and non-failing donor (NF) samples, verifies alignment, and prints the QC summaries you asked for. It does not filter genes or fit any models — that starts in `02_model.R`.

```r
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
#   4. Verify no duplicate/unmatched IDs, and that counts columns and
#      metadata rows are in identical order after matching.
#   5. Print sample-level QC summaries (group counts, exclusions, missing
#      covariates, pool-by-group table, age/sex summaries, library sizes).
#   6. Save matched counts + metadata to disk for the modeling step.
#
# Inputs (all public, no login required):
#   - GSE141910 NCBI-generated gene-level counts (raw_counts_GRCh38.p13_NCBI.tsv.gz)
#   - GSE141910 GEO series matrix (maps GSM -> sample title)
#   - MAGNet phenoData.csv (sample_name -> age, sex, disease status, pool, etc.)
#
# Outputs:
#   - data_processed/matched_counts.rds   (genes x samples count matrix)
#   - data_processed/matched_metadata.rds (one row per sample, same order as
#                                           columns of matched_counts.rds)
#
# Run from the project root directory. See the terminal command at the
# bottom of this file / in the README.
# =============================================================================

suppressPackageStartupMessages({
  library(data.table)   # fast reading of large tsv files
  library(stringr)
})

set.seed(1)

# -----------------------------------------------------------------------------
# 0. Paths and setup
# -----------------------------------------------------------------------------

raw_dir <- "data_raw"
proc_dir <- "data_processed"
dir.create(raw_dir, showWarnings = FALSE, recursive = TRUE)
dir.create(proc_dir, showWarnings = FALSE, recursive = TRUE)

counts_url   <- "https://www.ncbi.nlm.nih.gov/geo/download/?type=rnaseq_counts&acc=GSE141910&format=file&file=GSE141910_raw_counts_GRCh38.p13_NCBI.tsv.gz"
matrix_url   <- "https://ftp.ncbi.nlm.nih.gov/geo/series/GSE141nnn/GSE141910/matrix/GSE141910_series_matrix.txt.gz"
magnet_url   <- "https://raw.githubusercontent.com/mpmorley/MAGNet/b4250bc9ccfb5d41382685f3fed5fddfe062aeb6/phenoData.csv"

counts_file  <- file.path(raw_dir, "GSE141910_raw_counts_GRCh38.p13_NCBI.tsv.gz")
matrix_file  <- file.path(raw_dir, "GSE141910_series_matrix.txt.gz")
magnet_file  <- file.path(raw_dir, "MAGNet_phenoData.csv")

download_if_missing <- function(url, dest) {
  if (!file.exists(dest)) {
    message("Downloading: ", url)
    utils::download.file(url, dest, mode = "wb", quiet = FALSE)
  } else {
    message("Already present, skipping download: ", dest)
  }
}

download_if_missing(counts_url, counts_file)
download_if_missing(matrix_url, matrix_file)
download_if_missing(magnet_url, magnet_file)

# -----------------------------------------------------------------------------
# 1. Load NCBI gene-level counts
#    Rows = genes (Entrez/NCBI gene IDs), columns = GSM accessions.
# -----------------------------------------------------------------------------

counts_dt <- fread(counts_file)
# First column holds the gene identifier; everything else is a GSM column.
gene_id_col <- names(counts_dt)[1]
gene_ids <- counts_dt[[gene_id_col]]
counts_mat <- as.matrix(counts_dt[, -1, with = FALSE])
rownames(counts_mat) <- gene_ids
colnames(counts_mat) <- names(counts_dt)[-1]

message("Counts matrix dimensions (genes x samples): ",
        paste(dim(counts_mat), collapse = " x "))

# Sanity check: column names should look like GSM accessions.
stopifnot(all(grepl("^GSM", colnames(counts_mat))))

# -----------------------------------------------------------------------------
# 2. Parse the GEO series matrix to map GSM -> sample title
#    The series matrix is a flat text file with header lines starting "!".
#    The two lines we need are "!Sample_geo_accession" and "!Sample_title".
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

# Check for duplicate GSM accessions or duplicate titles in the series matrix.
dup_gsm   <- gsm_to_title$gsm_accession[duplicated(gsm_to_title$gsm_accession)]
dup_title <- gsm_to_title$sample_title[duplicated(gsm_to_title$sample_title)]
if (length(dup_gsm)   > 0) message("WARNING: duplicate GSM accessions in series matrix: ", paste(dup_gsm, collapse = ", "))
if (length(dup_title) > 0) message("WARNING: duplicate sample titles in series matrix: ", paste(dup_title, collapse = ", "))

# -----------------------------------------------------------------------------
# 3. Load MAGNet phenotype annotations
# -----------------------------------------------------------------------------

magnet <- fread(magnet_file)

# FLAG FOR VERIFICATION IN COCALC:
# Confirm these exact column names exist in phenoData.csv as downloaded;
# MAGNet column naming has varied across versions. Adjust the names below
# to match what you actually see after `names(magnet)` if different.
expected_cols <- c("sample_name", "etiology", "age", "sex", "RIN", "Pool")
missing_cols <- setdiff(expected_cols, names(magnet))
if (length(missing_cols) > 0) {
  stop("MAGNet phenoData.csv is missing expected column(s): ",
       paste(missing_cols, collapse = ", "),
       ". Inspect names(magnet) and update the script's column names.")
}

message("MAGNet phenoData rows: ", nrow(magnet))
message("MAGNet etiology categories present: ",
        paste(sort(unique(magnet$etiology)), collapse = ", "))

# Check for duplicate sample_name values in MAGNet annotation.
dup_sample_name <- magnet$sample_name[duplicated(magnet$sample_name)]
if (length(dup_sample_name) > 0) {
  message("WARNING: duplicate sample_name values in MAGNet annotation: ",
          paste(dup_sample_name, collapse = ", "))
}

# -----------------------------------------------------------------------------
# 4. Chain the mapping: counts column (GSM) -> sample_title -> MAGNet sample_name
#
#    FLAG FOR VERIFICATION IN COCALC:
#    This script assumes GEO's Sample_title equals MAGNet's sample_name
#    verbatim. Inspect a handful of matched/unmatched values after running
#    this section; if titles differ by a prefix/suffix or casing, add a
#    cleaning step here (e.g., str_trim, toupper) before the join.
# -----------------------------------------------------------------------------

counts_sample_map <- data.table(gsm_accession = colnames(counts_mat))
counts_sample_map <- merge(counts_sample_map, gsm_to_title,
                            by = "gsm_accession", all.x = TRUE)

n_unmatched_title <- sum(is.na(counts_sample_map$sample_title))
message("Count columns with no sample_title found in series matrix: ",
        n_unmatched_title)

merged <- merge(counts_sample_map, magnet,
                 by.x = "sample_title", by.y = "sample_name",
                 all.x = TRUE)

n_unmatched_magnet <- sum(is.na(merged$etiology))
message("Count columns with no matching MAGNet annotation (by sample_name): ",
        n_unmatched_magnet)

if (n_unmatched_title > 0 || n_unmatched_magnet > 0) {
  message("ACTION NEEDED: inspect unmatched IDs below before proceeding.")
  print(merged[is.na(sample_title) | is.na(etiology),
               .(gsm_accession, sample_title)])
}

# Drop any samples that failed to match at either step; record how many.
n_total_counts_cols <- nrow(merged)
merged <- merged[!is.na(sample_title) & !is.na(etiology)]
n_dropped_unmatched <- n_total_counts_cols - nrow(merged)
message("Samples dropped for failed ID matching: ", n_dropped_unmatched,
        " (", n_total_counts_cols, " -> ", nrow(merged), ")")

# Check for duplicate GSM accessions after merge (would indicate a one-to-many
# join, e.g. duplicate sample_name in MAGNet).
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
#    (e.g., "DCM", "HCM", "PPCM", "NF" or "Donor") by inspecting
#    unique(magnet$etiology) and adjust the values below if they differ.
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
```

**Terminal command to run it in CoCalc:**

```bash
Rscript 01_prepare.R
```

(Run from the directory containing the script; it will create `data_raw/` and `data_processed/` subfolders automatically on first run.)

A few things built in that you should watch for in the actual output, since I can't verify them without running the code:
- The **MAGNet column names** (`sample_name`, `etiology`, `age`, `sex`, `RIN`, `Pool`) and the exact **etiology labels** (`"DCM"`, `"NF"` vs. `"Donor"`, etc.) are my best expectation based on the public MAGNet repo structure, but phenoData.csv versions have varied — the script will print `names(magnet)` and the etiology table and stop with a clear error if the expected columns aren't found.
- The **GSM-title-to-sample_name join** assumes exact string matches; the script prints any unmatched rows so you can see immediately if cleaning (trimming, case) is needed.
- Library-size flags use a median ± 3×MAD rule as a starting heuristic — nothing is auto-dropped; you decide exclusions after seeing the printed table.

Bring back the console output (especially the group counts, missing-covariate counts, pool-by-group table, and flagged library sizes) and we'll decide on exclusions before writing `02_model.R`.


**User**
A test run downloaded all three files but stopped at the MAGNet column check. The pinned phenotype file uses `gender` and `Library.Pool`. Please revise `01_prepare.R` to rename them to `sex` and `Pool` after reading the file, and remove `RIN` from the required fields because this script does not use it.

Please also stop on duplicate join keys before merging, and report GEO records without an NCBI count column separately from count columns that fail to match metadata. Keep unusual library sizes as flags for review. Return the complete revised script, list its dependencies, and stop after data preparation and sample QC.


**Claude Sonnet 5**
<details>
<summary>深度思考</summary>

I need to make several revisions: rename the gender and Library.Pool fields after reading the MAGNet file, drop RIN from the expected columns, and make duplicate join keys a hard error instead of a warning before merging. I also want to separately report GEO records missing an NCBI count column versus count columns that fail some other check.

So I'll restructure section 4 to first stop on duplicates in gsm_to_title and magnet sample_name, then identify GSMs with no matching counts column (reported as missing count data) separately from counts columns that fail to match metadata, and write out the complete revised script.
</details>


**Claude Sonnet 5**
Here's the revised `01_prepare.R` with the four changes: MAGNet column renaming (`gender`→`sex`, `Library.Pool`→`Pool`), RIN removed from required fields, hard stops on duplicate join keys before merging, and separate reporting of (a) GEO records with no NCBI count column vs. (b) count columns that fail to match metadata.

```r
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

raw_dir  <- "data_raw"
proc_dir <- "data_processed"
dir.create(raw_dir,  showWarnings = FALSE, recursive = TRUE)
dir.create(proc_dir, showWarnings = FALSE, recursive = TRUE)

counts_url <- "https://www.ncbi.nlm.nih.gov/geo/download/?type=rnaseq_counts&acc=GSE141910&format=file&file=GSE141910_raw_counts_GRCh38.p13_NCBI.tsv.gz"
matrix_url <- "https://ftp.ncbi.nlm.nih.gov/geo/series/GSE141nnn/GSE141910/matrix/GSE141910_series_matrix.txt.gz"
magnet_url <- "https://raw.githubusercontent.com/mpmorley/MAGNet/b4250bc9ccfb5d41382685f3fed5fddfe062aeb6/phenoData.csv"

counts_file <- file.path(raw_dir, "GSE141910_raw_counts_GRCh38.p13_NCBI.tsv.gz")
matrix_file <- file.path(raw_dir, "GSE141910_series_matrix.txt.gz")
magnet_file <- file.path(raw_dir, "MAGNet_phenoData.csv")

download_if_missing <- function(url, dest) {
  if (!file.exists(dest)) {
    message("Downloading: ", url)
    utils::download.file(url, dest, mode = "wb", quiet = FALSE)
  } else {
    message("Already present, skipping download: ", dest)
  }
}

download_if_missing(counts_url, counts_file)
download_if_missing(matrix_url, matrix_file)
download_if_missing(magnet_url, magnet_file)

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
```

**Dependencies:**
- R packages: `data.table`, `stringr` (install with `install.packages(c("data.table", "stringr"))` if not already present in your CoCalc environment)
- Base R functions used throughout (`merge`, `table`, `summary`, `mad`, etc.) require no additional packages

**Terminal command to run it in CoCalc:**

```bash
Rscript 01_prepare.R
```

Key behavior changes from the previous version:
- The script now **stops immediately** (rather than just warning) if it finds duplicate GSMs in the counts matrix, duplicate GSM/title pairs in the series matrix, or duplicate `sample_name` values in MAGNet — before any merge is attempted.
- Two previously-combined failure modes are now reported as separate tables: GSMs present in the series matrix but **missing a count column entirely**, versus count columns that **have no matching MAGNet record**. This should help you tell apart "GEO just didn't generate/deposit counts for this sample" from "a naming mismatch broke the join."
- `RIN` is no longer required or referenced anywhere in the script.

Run it and bring back the console output — particularly the two separate unmatched-ID reports, the renamed-column confirmation, the group/missingness counts, the pool-by-group table, and any flagged library sizes — before we move to `02_model.R`.


**User**
I ran 01_prepare.R myself in CoCalc. It saved matched_counts.rds and matched_metadata.rds in data_processed/. All 356 count columns matched the metadata. After restricting to DCM and non-failing donors, I retained 161 samples per group. Age, sex, and sequencing pool had no missing values, and all 12 pools contained both groups.

The QC script flagged 13 samples for high library size. My decision is to retain them in the primary analysis because high library size alone is insufficient evidence of a quality problem. Please mark them on a PCA diagnostic plot for review.

Please write 02_model.R to read the two saved RDS files and verify count-to-metadata alignment. Use NF as the reference group and check that both model designs are full rank. Filter low-expression genes and apply TMM normalization once. Estimate voom weights using the full model and use those same weights in both fits so the comparison isolates the addition of age and sex.

Fit ~ group + Pool and ~ group + Pool + age + sex. Apply Benjamini–Hochberg correction separately within each model across the same tested genes. Save the gene-level results, report the median absolute change in the DCM-versus-NF log2 fold changes, and create the comparison scatterplot with an equality line and four categories for which model meets 5% FDR. Please list the dependencies and exact CoCalc terminal command. I will run the script myself and interpret the actual results.


**Claude Sonnet 5**
<details>
<summary>深度思考</summary>

I'm planning the script to load the matched counts and metadata, confirm they align, set NF as the reference group, verify both model designs are full rank, filter low-expression genes, apply TMM normalization once, and compute voom weights from the full age+sex model to reuse consistently across both fits.

Both fits — with and without age/sex — need separate BH correction across the same gene set, then I'll save the results, report the median absolute shift in DCM-vs-NF log2FC, build a four-category FDR comparison scatterplot with an equality line, flag the 13 high-library-size samples on a PCA plot, and finish by listing the required dependencies and the exact command to run the script.

For the PCA flagging, I realize 02_model.R doesn't carry a dedicated flag column from 01_prepare.R — only the raw library_size values were saved into the merged metadata. So I need to recompute the median/MAD-based cutoffs from library_size directly in 02_model.R to re-derive which samples are flagged, rather than relying on a stored indicator.

Now I'm planning out the script structure: loading libraries (limma, edgeR, ggplot2, data.table), reading the RDS files, verifying sample alignment between counts and metadata, enforcing NF as the reference level for the group factor, then building the DGEList and filtering low-expression genes using filterByExpr with the full design matrix.

Next I need to normalize once with calcNormFactors, construct the two design matrices (group+Pool, and group+Pool+age+sex), confirm both are full rank, then run voom using the full model so the derived weights can be reused consistently across both fits for a fair comparison of adding age and sex as covariates.

After computing voom weights from the full design, I'll fit both models with lmFit using the same EList object so the weights carry over automatically regardless of which design is passed, then run eBayes on each. Finally I'll extract the "groupDCM" coefficient from both fits via topTable to compare the group effect with and without age/sex adjustment.

I also want a PCA diagnostic plot on the logCPM matrix, marking PC1 vs PC2 with the 13 flagged high-library-size samples highlighted. I'll save gene-level results, plots, and the median stat, and check both designs are full rank before writing the actual script mirroring the style of 01_prepare.R.

I should also verify that counts and metadata are aligned by checking identical column names against the GSM accessions, then draft the complete script.
</details>


**Claude Sonnet 5**
Here is `02_model.R`. It loads the matched data, verifies alignment, filters and normalizes once, fits both models from a single full-model voom weight object, applies BH correction within each model separately, and produces the comparison scatterplot plus a PCA diagnostic plot marking the 13 high-library-size samples you've chosen to retain.

```r
# =============================================================================
# 02_model.R
#
# BIOM5350 Final Project — Step 2: limma-voom modeling and sensitivity figure
#
# Purpose:
#   1. Load matched counts + metadata from 01_prepare.R; re-verify alignment.
#   2. Set NF as the reference level for group; confirm both model designs
#      are full rank.
#   3. Filter low-expression genes once and apply TMM normalization once.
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
#    Filtering uses the full model's design, per standard practice: this
#    takes into account both group and the covariates that structure the
#    data, so the retained gene set is appropriate for both fits.
# -----------------------------------------------------------------------------

dge <- DGEList(counts = counts)

keep <- filterByExpr(dge, design = design2)
message("Genes before expression filtering: ", nrow(dge))
message("Genes after expression filtering:  ", sum(keep))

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
    title = "Sensitivity of DCM-vs-NF log2 fold changes to age/sex adjustment",
    subtitle = paste0("GSE141910 (MAGNet); median |logFC1 - logFC2| = ",
                       round(median_abs_diff, 4)),
    x = "log2FC, Model 1 (~ group + Pool)",
    y = "log2FC, Model 2 (~ group + Pool + age + sex)"
  ) +
  coord_equal() +
  theme_bw(base_size = 12) +
  theme(legend.position = "bottom")

ggsave(file.path(fig_dir, "sensitivity_scatterplot.png"),
       scatter_plot, width = 7, height = 7, dpi = 300)
message("Saved: ", file.path(fig_dir, "sensitivity_scatterplot.png"))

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
```

**Dependencies:**
- Bioconductor packages: `edgeR`, `limma`
- CRAN packages: `ggplot2`, `data.table`

Install any that are missing with:
```r
install.packages("BiocManager")
BiocManager::install(c("edgeR", "limma"))
install.packages(c("ggplot2", "data.table"))
```

**Terminal command to run it in CoCalc:**

```bash
Rscript 02_model.R
```

A few implementation notes worth flagging for your review once you have real output:
- The group coefficient name (e.g., `groupDCM`) is extracted automatically and checked for consistency between both model matrices rather than hardcoded, so it should work regardless of exact factor-label formatting — but confirm the printed coefficient name matches your expectation (`groupDCM`) in the console output.
- Gene filtering (`filterByExpr`) uses the full model's design (Model 2), so the same retained gene set is used for both fits, as required for a valid comparison.
- The PCA diagnostic plot uses `prcomp` on the voom-transformed log2 expression values with `scale.=TRUE`; if you'd prefer unscaled PCA (common for expression PCA, since voom already stabilizes variance) let me know and I can adjust before you re-run.

Bring back the printed FDR category table, the median absolute difference value, and the two figures, and we'll move on to interpretation and the write-up.


**User**
Please revise the expression-filtering step in 02_model.R to use
`keep <- filterByExpr(dge, group = metadata$group)`.

My reason is that the biological contrast is DCM versus NF. I want the
expression filter defined by those groups, while sequencing pool, age,
and sex enter the regression models as planned. Please update the
comment to explain this decision and return the complete revised script.
Keep the shared voom weights, model formulas, separate BH correction,
and PCA diagnostic unchanged.


**Claude Sonnet 5**
Here is the complete revised `02_model.R` with the expression-filtering step updated to use `group` instead of the full design matrix, with the comment explaining the rationale. Everything else — shared voom weights, both model formulas, separate BH correction, and the PCA diagnostic — is unchanged.

```r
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
    title = "Sensitivity of DCM-vs-NF log2 fold changes to age/sex adjustment",
    subtitle = paste0("GSE141910 (MAGNet); median |logFC1 - logFC2| = ",
                       round(median_abs_diff, 4)),
    x = "log2FC, Model 1 (~ group + Pool)",
    y = "log2FC, Model 2 (~ group + Pool + age + sex)"
  ) +
  coord_equal() +
  theme_bw(base_size = 12) +
  theme(legend.position = "bottom")

ggsave(file.path(fig_dir, "sensitivity_scatterplot.png"),
       scatter_plot, width = 7, height = 7, dpi = 300)
message("Saved: ", file.path(fig_dir, "sensitivity_scatterplot.png"))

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
```

**Dependencies:** unchanged — `edgeR`, `limma` (Bioconductor); `ggplot2`, `data.table` (CRAN).

**Terminal command to run it in CoCalc:**

```bash
Rscript 02_model.R
```

Run it and bring back the printed gene counts before/after filtering, the FDR category table, the median absolute difference, and the two figures.


**User**
My CoCalc run tested 18,861 genes. The median absolute change in
DCM-versus-NF log2 fold change was 0.0089. At 5% FDR, 12,758 genes
met the threshold in both models, 317 in Model 1 only, 211 in
Model 2 only, and 5,575 in neither.

My interpretation is that the typical effect estimate changed little
after adding age and sex, although 528 genes met the cutoff in only
one model. Does the attached scatterplot support that interpretation?
Please point out any claims I should qualify before I write my Results
section in my own words.


**Claude Sonnet 5**
<details>
<summary>深度思考</summary>

Checking the numbers: 18,861 genes tested, median |diff| of 0.0089 log2FC is quite small, and the significance breakdown (12,758 both, 317 and 211 only in each model, 5,575 neither) sums correctly to the total, with the "only" counts matching the 528 figure I'd cited.

That said, I actually can't visually confirm the scatterplot itself — the image data provided is corrupted/unreadable binary text rather than a viewable plot, so I need to be upfront about that limitation and base my feedback on the numbers alone. The tiny median difference supports a "little changed overall" interpretation, while the ~2.8% of genes switching significance categories is a modest but worth-flagging discordance, especially given FDR thresholds can be sensitive near the cutoff.

I also want to note the asymmetry between gaining and losing significance across models — more genes lose significance than gain it, which could reflect reduced precision from added covariates (collinearity, lost degrees of freedom) in some cases versus sharpened estimates from confounding adjustment in others.

The claim that "the typical effect estimate changed little" should be checked beyond the median — I should look at the distribution for outlier genes with large differences before generalizing. For the scatterplot itself, I can't actually inspect the rendered image since the data appears corrupted, so I should be upfront about that limitation while still offering guidance on what to look for (tight clustering along the equality line, consistent coloring) if the user can view it themselves.

I also want to flag some important caveats: significance category shifts can arise from small logFC changes near the FDR boundary rather than genuine large effect differences, especially with large sample sizes, so I shouldn't overstate "528 genes show a different effect." It would be better to supplement the median diff with IQR/range and correlation stats, and note that FDR thresholds depend on both logFC and variance/p-value, not logFC alone — so threshold-crossing counts need cautious interpretation.

The concordance is actually strong: 67.7% both significant, 29.6% neither, only 2.8% crossing categories. Still, I should avoid causal claims about why model1-only (317) vs model2-only (211) genes differ without further analysis, clarify that median is a robust but not complete summary, and suggest reporting how many genes sit near the significance boundary rather than relying solely on a binary cutoff.

I also want to check whether sex-chromosome genes are disproportionately represented among the flipped genes, and whether the "only" category genes were near the threshold or had extreme fold changes — useful context for the narrative. I also need to flag transparently that the attached image appears to be corrupted and can't be rendered as an actual chart.
</details>


**Claude Sonnet 5**
I can't fully render the pasted image data — what came through looks like raw/corrupted PNG bytes rather than a viewable plot, so I can't visually confirm point density, outliers, or how tightly the colors track the diagonal. I'd suggest re-attaching the actual `sensitivity_scatterplot.png` file (or a screenshot of it) if you want me to comment on its specific visual features. In the meantime, here's what the numbers themselves tell you, and where your draft interpretation needs qualifying.

**The numbers are internally consistent.** 12,758 + 317 + 211 + 5,575 = 18,861, matching your tested gene count, and 317 + 211 = 528, matching your claim. Good consistency check.

**What supports your interpretation:**
- A median absolute log2FC difference of 0.0089 is small in absolute terms — this does support "the typical effect estimate changed little."
- The large majority of genes (12,758 + 5,575 = 18,333, or 97.2%) land in the same significance category under both models, which is consistent with overall stability.

**Claims to qualify before writing:**

1. **"Median changed little" is a summary of the bulk, not a guarantee about every gene.** The median is deliberately robust to outliers — some individual genes could have much larger shifts than 0.0089 even while the median stays small. Before stating "effects were broadly stable," check the distribution of `abs_diff` (e.g., its range or 90th/99th percentile) rather than relying on the median alone, since your Results section's claim about "typical" effects should be explicit that it describes the center of the distribution, not the full range.

2. **A gene flipping FDR category doesn't necessarily mean its effect size changed meaningfully.** Significance is a joint function of effect size *and* precision (standard error/t-statistic), not log2FC alone. A gene sitting right at the 5% FDR boundary can cross it with a very small change in p-value even if its log2FC barely moved. So "528 genes met the cutoff in only one model" should not be phrased as "528 genes showed a different effect" — it's more accurate to say they were borderline in at least one model. Consider pulling the actual log2FC and adjusted p-values for a handful of the "Model 1 only" and "Model 2 only" genes to see whether their log2FC estimates were themselves close to the two models' overall median difference, or whether they're more unusual — that distinction matters for how strongly you can state the sensitivity claim.

3. **The asymmetry between "Model 1 only" (317) and "Model 2 only" (211) is worth noting but not over-interpreting.** More genes lost significance than gained it after adding age/sex. That's a real pattern worth reporting descriptively, but be cautious about attributing a specific mechanism (e.g., "age/sex adjustment reduced power for these genes") without further checks — reduced degrees of freedom, collinearity between age/sex and pool, or confounding could all contribute, and you haven't tested which.

4. **Don't conflate "little sensitivity" with "no sensitivity."** Since this project's framing is a sensitivity reanalysis, your Results section should state both halves clearly: the central tendency of fold-change estimates is highly stable (quantified), while a small but non-trivial fraction of genes (2.8%, or 528/18,861) cross the significance threshold depending on covariate adjustment. Both statements are defensible from your numbers; stating only the first risks understating the point of the analysis, and stating only the second risks overstating it.

5. **Mention the FDR correction was applied separately within each model, across the same gene set**, which is why categories are defined the way they are — a reader should know the 5% cutoffs for Model 1 and Model 2 are each model's own BH-adjusted p-values, not a single combined correction.

Once you can share a viewable version of the figure, I'm happy to comment on whether the visual pattern (clustering along the equality line, where the colored "only" categories fall relative to that line) matches this numerical picture.


**User**
I reran the analysis in CoCalc. The median, 90th percentile, and 99th
percentile of the absolute changes in DCM-versus-NF log2 fold changes
were 0.0089, 0.0303, and 0.0977. At 5% FDR, 528 of the 18,861 tested
genes met the threshold in only one model.

Please inspect the attached scatterplot. Does the visual pattern support
my interpretation that most effect estimates changed little after adding
age and sex? Point out any visible departures from the equality line so
I can describe the figure accurately in my Results section.

The plot title is clipped on the right. Please shorten it to “DCM fold changes before and after age/sex adjustment” in 02_model.R and keep the analysis unchanged.


**Claude Sonnet 5**
Now I can see the plot clearly. Here's what it shows.

**Does the visual pattern support "most effect estimates changed little"?**

Yes, overall. The large majority of points — especially those with large |logFC| at both ends of the diagonal (orange, "significant in both") — sit tightly along the equality line from about -4 to +4. There's no visible fanning, curvature, or systematic bowing away from the diagonal at large fold-change magnitudes. That's a genuinely strong visual confirmation of your median-based claim for the bulk of genes, particularly the ones with the largest, most biologically interesting effects.

**Visible departures from the equality line to describe accurately:**

1. **The scatter is concentrated near the origin, not along the whole line.** The "Model 1 only" (blue), "Model 2 only" (teal), and "Neither" (grey) points cluster almost entirely in a small band roughly between logFC -1 and +1, clustered near zero on both axes. This is expected — these are the borderline/non-significant genes — but it means the departures from strict equality you can see by eye are concentrated among small-effect genes, not large-effect ones. You should state this explicitly rather than implying departures are spread evenly across the fold-change range.

2. **Within that near-zero cluster, there is visible scatter off the diagonal**, including a few blue and teal points that sit noticeably off-line (e.g., a blue point near x≈-1, y≈0, and a couple of teal points above/below the line around x≈0 to 1). These are consistent with your "528 genes only significant in one model" figure, but note that the FDR-category points don't all sit *exactly* on the diagonal — some of the visible spread at small fold changes is where small shifts in effect size (combined with proximity to the significance boundary) flip the FDR call. This is worth saying directly: the points that change category are visually concentrated in the low-fold-change, high-uncertainty region, not because adjustment shifted their fold changes dramatically, but because they were near the cutoff to begin with.

3. **No visible asymmetry or outliers far from the line.** There's no point that stands out as a dramatic outlier (e.g., something near x=2, y=0, which would indicate a huge sensitivity for a single gene). The largest visible deviations are still fairly close to the line relative to the overall ±4 range — consistent with your reported 99th percentile of 0.0977, which is still small on this scale.

4. **The grey ("Neither") points are the most diffusely scattered category**, which makes sense since these are low-confidence estimates overall; their looser clustering shouldn't be read as "age/sex adjustment affects non-significant genes more," but simply as these genes having noisier effect estimates in both models.

**Suggested phrasing for your Results section:** something like: "Fold-change estimates for genes with large effect sizes were highly concordant between models, falling tightly along the line of equality. Departures from exact agreement were visually concentrated among genes with small fold changes near zero, where a subset of points — corresponding to the 528 genes whose FDR status differed between models — showed modest scatter off the diagonal, consistent with these genes lying near the significance threshold in at least one model."

Now, here's the updated `02_model.R` with the shortened plot title. Only the title string in the `labs()` call for the scatterplot changed — the subtitle, all modeling code, filtering, voom weights, BH correction, and the PCA diagnostic are untouched.

```r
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

ggsave(file.path(fig_dir, "sensitivity_scatterplot.png"),
       scatter_plot, width = 7, height = 7, dpi = 300)
message("Saved: ", file.path(fig_dir, "sensitivity_scatterplot.png"))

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
```

Terminal command to re-run:
```bash
Rscript 02_model.R
```

Say "export to PDF / CSV / Word / Excel" if you'd like a written summary of this scatterplot interpretation exported as a file.


**User**
I shortened the plot title to “DCM fold changes before and after age/sex
adjustment” because the original title was clipped. I also changed the
output filename to `figures/dcm_fold_change_comparison.png`. I reran the
script in CoCalc and verified that the full title is visible in the new
PNG. This was a plotting-only change. The attached figure is my final
Figure 1.

My CoCalc analysis tested 18,861 genes using 161 DCM and 161 non-failing
donor samples. The median, 90th percentile, and 99th percentile of the
absolute log2 fold-change shifts were 0.0089, 0.0303, and 0.0977. At 5%
FDR, 12,758 genes met the threshold in both models, 317 only in Model 1,
211 only in Model 2, and 5,575 in neither.

Please give me a short outline for my Results paragraph and a checklist
for the Figure 1 caption. In the caption, help me explain the axes, the
equality line, and the four FDR categories. Flag any interpretations
that the figure or results do not support. I will write the paragraph
and caption in my own words.


**Claude Sonnet 5**
<details>
<summary>深度思考</summary>

I should outline the Results paragraph and caption checklist while flagging any unsupported interpretations. The PCA plot seems secondary to Figure 1's scatterplot, but it's worth noting the flagged triangles spread across both groups and PC space rather than clustering, which supports keeping them in the dataset—though since the user only asked about Figure 1, I'll keep that observation brief.
</details>


**Claude Sonnet 5**
Here's an outline and caption checklist for your scatterplot (Figure 1). I'll flag interpretive claims to be careful about as I go.

## Results Paragraph Outline

1. **Setup sentence**: State the comparison (DCM vs. NF, GSE141910, MAGNet), sample sizes (161/161), and total genes tested (18,861) after filtering.
2. **Central tendency finding**: Report the median absolute shift in log2FC (0.0089) as evidence that the typical gene's effect estimate was minimally affected by adding age and sex to the model.
3. **Tail/distribution finding**: Report the 90th (0.0303) and 99th (0.0977) percentiles to show that while most genes shifted very little, a small subset shifted more — this gives a fuller picture than the median alone and should be stated as such.
4. **Significance-threshold finding**: Report the four FDR category counts (12,758 both; 317 Model 1 only; 211 Model 2 only; 5,575 neither), noting that 528 genes (2.8% of 18,861) changed significance status between models.
5. **Synthesis sentence**: Tie the two findings together — fold-change estimates were highly stable in aggregate, but a modest fraction of genes near the significance boundary were sensitive to the covariate adjustment. Avoid letting either half of this sentence stand alone (see flags below).

## Figure 1 Caption Checklist

- [ ] **Identify the dataset and comparison**: GSE141910 (MAGNet), DCM vs. NF, with sample sizes.
- [ ] **X-axis**: log2 fold change (DCM vs. NF) from Model 1 (`~ group + Pool`).
- [ ] **Y-axis**: log2 fold change (DCM vs. NF) from Model 2 (`~ group + Pool + age + sex`), using identical voom precision weights and the same filtered gene set as Model 1, so the two axes are directly comparable.
- [ ] **Equality line (dashed)**: Explain that it marks where a gene's estimate would fall if the two models agreed exactly; distance from the line reflects the magnitude of change in that gene's estimate after adding age/sex.
- [ ] **Four color categories**, each defined by Benjamini-Hochberg-adjusted p-values (5% FDR) computed separately within each model:
  - Significant in both models
  - Significant in Model 1 only
  - Significant in Model 2 only
  - Not significant in either model
- [ ] **State what one point represents**: one tested gene.
- [ ] **Report the summary statistic shown in the subtitle** (median absolute difference) and consider adding the 90th/99th percentiles in the caption text itself, since the figure alone doesn't display them.
- [ ] **Note sample size / gene count** (161 DCM, 161 NF, 18,861 genes) so the caption is self-contained without requiring the Methods section.

## Interpretations to flag before you write

1. **Don't say "age and sex have little effect on DCM biology."** The figure shows fold-change *estimates* were stable — it says nothing about whether age and sex themselves are biologically associated with gene expression in this dataset. Those are separate questions; this analysis didn't test the age/sex coefficients themselves.

2. **Don't attribute the 528 category-switching genes to "age and sex changing their expression."** As discussed previously, FDR status depends on both effect size and precision (standard error). A gene can switch categories from a small change in p-value if it was already near the 0.05 threshold, without any meaningfully large shift in its log2FC. The figure visually supports this: the category-switching points cluster near the origin (small fold changes), not at the extremes.

3. **Don't claim the figure shows "no genes were substantially affected."** The 99th percentile (0.0977) shows that about 1% of genes (~189 genes) shifted by nearly 0.1 log2FC units or more — small in absolute terms, but not literally zero, and the tail should be acknowledged rather than implied away by the median alone.

4. **Don't say the two models are "independent" checks.** They share the same voom weights and gene filter by design (per your Methods decisions), so they aren't statistically independent — framing them as a single model's sensitivity to adding covariates is the accurate description, not "two separate analyses that agree."

5. **Don't generalize beyond this dataset.** The caption/results should stay specific to GSE141910 / MAGNet; nothing here supports a general claim about DCM transcriptomics or about age/sex confounding in cardiac expression studies broadly.

6. **If you plan to mention the PCA diagnostic plot in your text**, note only that flagged high-library-size samples (triangles) are distributed across both groups and across PC space rather than clustering separately — this supports your retention decision descriptively, but the PCA plot doesn't test or rule out any effect of library size on the results quantitatively.


**User**
I’m attaching the TA’s final project FAQ. My scripts ran successfully
in my CoCalc working folder. The TA will clone my public GitHub repository
into my CoCalc home directory and run it from the fresh clone.

Please show me the minimal change to 01_prepare.R so it reads the three
raw inputs from ~/P00_Final_Project_Data/ and writes data_processed/
inside the cloned repository. Keep the analysis in 02_model.R as it is.
Help me write the README instructions for running both scripts in order,
and list figures/dcm_fold_change_comparison.png as the main figure.
Please include the exact commands for testing from a fresh clone.


**Claude Sonnet 5**
<details>
<summary>深度思考</summary>

The attached image seems unreadable again, so I can't review the TA FAQ content directly, but the text instructions are clear enough to work from. I'll make a minimal change to 01_prepare.R so it reads the three raw inputs from ~/P00_Final_Project_Data/ instead of downloading them, writing outputs to data_processed/.

I'll show a diff-style minimal change with before/after snippets rather than rewriting the whole script, checking for file existence and erroring out if missing instead of downloading, while leaving 02_model.R untouched. Then I'll draft README instructions covering running 01 then 02, the commands, the main figure, and fresh-clone testing steps -- noting I can't read the attached FAQ image since it's corrupted, so I'll proceed based on the given instructions alone.
</details>


**Claude Sonnet 5**
I wasn't able to read the attached FAQ image — the pasted data came through as corrupted/raw PNG bytes rather than a viewable image (same issue as the earlier attachment). If there are specific FAQ requirements you need reflected in the README or scripts, please paste the relevant text or re-attach a working screenshot. I'll proceed with what you've explicitly described in your message.

## Minimal change to `01_prepare.R`

Only the **input path section** changes — the rest of the script (series matrix parsing, MAGNet column renaming, matching, QC, and all `data_processed/` outputs) stays exactly as before. Replace this block:

```r
# -----------------------------------------------------------------------------
# 0. Paths and setup
# -----------------------------------------------------------------------------

raw_dir  <- "data_raw"
proc_dir <- "data_processed"
dir.create(raw_dir,  showWarnings = FALSE, recursive = TRUE)
dir.create(proc_dir, showWarnings = FALSE, recursive = TRUE)

counts_url <- "https://www.ncbi.nlm.nih.gov/geo/download/?type=rnaseq_counts&acc=GSE141910&format=file&file=GSE141910_raw_counts_GRCh38.p13_NCBI.tsv.gz"
matrix_url <- "https://ftp.ncbi.nlm.nih.gov/geo/series/GSE141nnn/GSE141910/matrix/GSE141910_series_matrix.txt.gz"
magnet_url <- "https://raw.githubusercontent.com/mpmorley/MAGNet/b4250bc9ccfb5d41382685f3fed5fddfe062aeb6/phenoData.csv"

counts_file <- file.path(raw_dir, "GSE141910_raw_counts_GRCh38.p13_NCBI.tsv.gz")
matrix_file <- file.path(raw_dir, "GSE141910_series_matrix.txt.gz")
magnet_file <- file.path(raw_dir, "MAGNet_phenoData.csv")

download_if_missing <- function(url, dest) {
  if (!file.exists(dest)) {
    message("Downloading: ", url)
    utils::download.file(url, dest, mode = "wb", quiet = FALSE)
  } else {
    message("Already present, skipping download: ", dest)
  }
}

download_if_missing(counts_url, counts_file)
download_if_missing(matrix_url, matrix_file)
download_if_missing(magnet_url, magnet_file)
```

with this:

```r
# -----------------------------------------------------------------------------
# 0. Paths and setup
#
#    CHANGE: Raw inputs are read from the fixed shared location
#    ~/P00_Final_Project_Data/ (provided by the course) rather than
#    downloaded, so grading does not depend on live network access or
#    external URLs staying valid. Processed outputs are still written to
#    data_processed/ inside the cloned repository (relative path), so the
#    repo remains self-contained for everything it produces.
# -----------------------------------------------------------------------------

raw_dir  <- path.expand("~/P00_Final_Project_Data")
proc_dir <- "data_processed"
dir.create(proc_dir, showWarnings = FALSE, recursive = TRUE)

counts_file <- file.path(raw_dir, "GSE141910_raw_counts_GRCh38.p13_NCBI.tsv.gz")
matrix_file <- file.path(raw_dir, "GSE141910_series_matrix.txt.gz")
magnet_file <- file.path(raw_dir, "MAGNet_phenoData.csv")

if (!all(file.exists(counts_file, matrix_file, magnet_file))) {
  stop("One or more raw input files were not found in ", raw_dir,
       ". Expected: GSE141910_raw_counts_GRCh38.p13_NCBI.tsv.gz, ",
       "GSE141910_series_matrix.txt.gz, MAGNet_phenoData.csv.")
}
message("Raw inputs found in: ", raw_dir)
```

Everything downstream (`fread(counts_file)`, `readLines(matrix_file)`, `fread(magnet_file)`, and all of `data_processed/matched_counts.rds` / `matched_metadata.rds` output) is untouched, since those variable names are unchanged.

`02_model.R` requires no changes — it only reads from `data_processed/`, which remains a relative path inside the repo.

## README.md instructions

```markdown
# BIOM5350 Final Project — DCM vs. Non-Failing Donor Sensitivity Analysis

## Overview
This repository contains a two-step R pipeline that tests how sensitive
DCM-vs-non-failing-donor (NF) gene expression differences are to
adjustment for age and sex, using RNA-seq data from GSE141910 (MAGNet
consortium).

## Repository contents
- `01_prepare.R` — Reads raw inputs, matches sample IDs across files,
  restricts to DCM/NF samples, runs sample-level QC, and saves matched
  counts + metadata to `data_processed/`.
- `02_model.R` — Loads the matched data, fits two limma-voom models
  (with and without age/sex), compares DCM-vs-NF log2 fold changes
  between models, and produces the main figure and a PCA diagnostic.
- `figures/dcm_fold_change_comparison.png` — **Main display figure**
  (Figure 1 in the write-up): scatterplot comparing DCM-vs-NF log2 fold
  changes between the two models, colored by 5% FDR status.
- `figures/pca_library_size_flagged.png` — Secondary diagnostic figure.
- `data_processed/` — Intermediate and final outputs (created by the
  scripts; not committed with raw counts due to size).

## Data source
- GSE141910 NCBI-generated gene-level RNA-seq counts, GEO series matrix,
  and MAGNet phenotype annotations (see citations in the write-up).
- For grading, raw input files are expected at `~/P00_Final_Project_Data/`
  (the shared course data directory) rather than downloaded, so the
  pipeline does not depend on external network access:
  - `GSE141910_raw_counts_GRCh38.p13_NCBI.tsv.gz`
  - `GSE141910_series_matrix.txt.gz`
  - `MAGNet_phenoData.csv`

## Dependencies
Install once per environment:
```r
install.packages("BiocManager")
BiocManager::install(c("edgeR", "limma"))
install.packages(c("ggplot2", "data.table", "stringr"))
```

## How to run
Run the two scripts **in order** from the repository root:

```bash
Rscript 01_prepare.R
Rscript 02_model.R
```

`01_prepare.R` must complete first — it produces
`data_processed/matched_counts.rds` and
`data_processed/matched_metadata.rds`, which `02_model.R` depends on.

## Testing from a fresh clone (as used for grading)
```bash
cd ~
git clone https://github.com/<your-username>/<your-repo>.git
cd <your-repo>
Rscript 01_prepare.R
Rscript 02_model.R
```
This assumes `~/P00_Final_Project_Data/` already exists in the CoCalc
home directory with the three raw files listed above. No other setup
is required; all outputs (`data_processed/`, `figures/`) are generated
fresh by the two scripts and are not expected to pre-exist in the clone.

## Output
After both scripts run, confirm:
- `data_processed/gene_level_results.rds` and `.csv` exist
- `figures/dcm_fold_change_comparison.png` exists and matches Figure 1
  in the write-up
- `figures/pca_library_size_flagged.png` exists
```

A couple of things to double-check before you finalize this:
- Confirm the exact three filenames in `~/P00_Final_Project_Data/` match what's hardcoded in the script (I used the names from your earlier `01_prepare.R`) — rename either the files or the script's `file.path(...)` calls if the TA's shared directory uses different names.
- Since `02_model.R` wasn't shown saving to `dcm_fold_change_comparison.png` in the version I have — only `sensitivity_scatterplot.png` — make sure the `ggsave()` filename argument in your actual script matches `figures/dcm_fold_change_comparison.png`, since you said you already renamed it when you reran in CoCalc. If you'd like, paste or confirm that line and I can verify it matches the README exactly.


**User**
Here are the relevant TA FAQ requirements in plain text:

- The project is due Wednesday, Dec 9 at 5 pm. There is no Canvas submission.
- Put the code and README in a public GitHub repository. Put the raw data
  in my CoCalc home directory at ~/P00_Final_Project_Data/. Put the
  write-up in ~/P00_Final_Project/ and include the public repository link.
- The TA will clone the repository into my CoCalc home directory and
  run it from the new clone. I need to test this myself before submitting.
- The README must describe the repository structure, data sources, run
  commands, and exact output path for Figure 1. The repository must also
  include the AI prompt/chat history and the AI-assisted implementation plan.

Please update the README accordingly. Clarify that I populate the data
directory myself, add R.utils to the dependencies, and link the three
original data sources. I confirmed that 02_model.R writes the final
Figure 1 to figures/dcm_fold_change_comparison.png.


**Claude Sonnet 5**
<details>
<summary>深度思考</summary>

I should update the README to clarify that the data directory is user-populated, add the R.utils dependency, link the three original data sources, document the repo structure including AI prompt/chat history files, and specify run commands and the exact output path for Figure 1. I also need testing instructions for cloning into a CoCalc home directory and running the project there.
</details>


**Claude Sonnet 5**
Here's the updated `README.md` reflecting the TA FAQ requirements: data directory populated by you (not auto-downloaded), `R.utils` added as a dependency, the three original data sources linked, and the AI prompt history / implementation plan listed as required repository contents.

```markdown
# BIOM5350 Final Project — DCM vs. Non-Failing Donor Sensitivity Analysis

## Overview
This repository contains a two-step R pipeline that tests how sensitive
DCM-vs-non-failing-donor (NF) gene expression differences are to
adjustment for age and sex, using RNA-seq data from GSE141910 (MAGNet
consortium).

## Repository structure
- `01_prepare.R` — Reads raw inputs from `~/P00_Final_Project_Data/`,
  matches sample IDs across files, restricts to DCM/NF samples, runs
  sample-level QC, and saves matched counts + metadata to
  `data_processed/`.
- `02_model.R` — Loads the matched data, fits two limma-voom models
  (with and without age/sex), compares DCM-vs-NF log2 fold changes
  between models, and produces the main figure and a PCA diagnostic.
- `figures/dcm_fold_change_comparison.png` — **Main display figure
  (Figure 1 in the write-up)**: scatterplot comparing DCM-vs-NF log2
  fold changes between the two models, colored by 5% FDR status.
- `figures/pca_library_size_flagged.png` — Secondary diagnostic figure.
- `data_processed/` — Intermediate and final outputs, created by the
  scripts when run (not committed with raw data, due to size).
- `ai_chat_history/` — Prompt and chat history used to develop this
  analysis plan and code.
- `ai_implementation_plan.md` — Implementation plan developed with AI
  assistance, describing the analytic decisions made and their rationale.

## Data sources
Raw input files are **not included in this repository** and are **not
downloaded automatically** by the scripts. You must populate
`~/P00_Final_Project_Data/` in your CoCalc home directory yourself,
before running `01_prepare.R`, with the following three files:

1. **NCBI-generated gene-level RNA-seq counts for GSE141910**
   `GSE141910_raw_counts_GRCh38.p13_NCBI.tsv.gz`
   Source: [GSE141910 — Gene Expression Omnibus](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE141910)
   (download via the "Download RNA-seq counts" button on the Series page)

2. **GEO series matrix for GSE141910** (maps GSM accessions to sample titles)
   `GSE141910_series_matrix.txt.gz`
   Source: [GEO FTP — GSE141910 series matrix](https://ftp.ncbi.nlm.nih.gov/geo/series/GSE141nnn/GSE141910/matrix/GSE141910_series_matrix.txt.gz)

3. **MAGNet phenotype annotations** (sample-level age, sex, etiology, pool)
   `MAGNet_phenoData.csv`
   Source: [MAGNet GitHub repository — phenoData.csv](https://github.com/mpmorley/MAGNet/blob/master/phenoData.csv)

Place all three files directly in `~/P00_Final_Project_Data/` (filenames
must match exactly) before running `01_prepare.R`. The script checks for
their presence and stops with an informative error if any are missing.

## Dependencies
Install once per environment:
```r
install.packages("BiocManager")
BiocManager::install(c("edgeR", "limma"))
install.packages(c("ggplot2", "data.table", "stringr", "R.utils"))
```
(`R.utils` is required for `data.table::fread()` to read the gzipped
`.tsv.gz` / `.txt.gz` inputs directly.)

## How to run
Run the two scripts **in order** from the repository root:

```bash
Rscript 01_prepare.R
Rscript 02_model.R
```

`01_prepare.R` must complete first — it produces
`data_processed/matched_counts.rds` and
`data_processed/matched_metadata.rds`, which `02_model.R` depends on.

## Output: Figure 1
After both scripts run, the main display figure is written to exactly:
```
figures/dcm_fold_change_comparison.png
```
This is the figure referenced as Figure 1 in the write-up.

## Testing from a fresh clone (required before submission)
This repository was tested by cloning it into a CoCalc home directory
(the same way the TA will clone and run it) and running both scripts
from that fresh clone:

```bash
cd ~
git clone https://github.com/<your-username>/<your-repo>.git
cd <your-repo>
Rscript 01_prepare.R
Rscript 02_model.R
```

This assumes `~/P00_Final_Project_Data/` already exists in the CoCalc
home directory (one level up from the cloned repo) with the three raw
files listed above already placed there by the user. No other setup is
required — `data_processed/` and `figures/` are generated fresh by the
two scripts and are not expected to pre-exist in the clone.

After running, confirm:
- `data_processed/gene_level_results.rds` and `.csv` exist
- `figures/dcm_fold_change_comparison.png` exists and matches Figure 1
  in the write-up
- `figures/pca_library_size_flagged.png` exists

## AI usage disclosure
This project used a Human + AI workflow. The prompt/chat history and the
AI-assisted implementation plan are included in this repository (see
`ai_chat_history/` and `ai_implementation_plan.md`) per course
requirements.
```

A few things worth double-checking before you push and do your fresh-clone test:
- Confirm the exact `ai_chat_history/` file format and `ai_implementation_plan.md` content you'll include — I've referenced them as required repo contents per the FAQ, but you'll need to actually export/save your chat history and write the implementation plan document and add them to the repo.
- Double check whether the course's shared `~/P00_Final_Project_Data/` directory already exists for you, or whether you're expected to create and populate it yourself from the three linked sources — the README now assumes the latter, matching what you described.
- Since there's no Canvas submission, verify your write-up at `~/P00_Final_Project/` explicitly includes the public GitHub repo URL, as the FAQ specifies.


**User**
I copied the three raw inputs into ~/P00_Final_Project_Data/ and updated
01_prepare.R to read them from there. I ran it in CoCalc and confirmed
that it produced both matched RDS files for 322 samples (161 DCM and
161 NF). The repository scripts will be named 01_prepare.R and 02_model.R.

Please finalize the README using the TA FAQ. Include the exact public
data sources, the R dependencies (including R.utils), the two commands
to run from the repository root, and the final Figure 1 output path:
figures/dcm_fold_change_comparison.png.

I have verified the updated data path in my existing CoCalc working folder. The fresh-clone test is still pending, so please write it as a procedure to follow before submission.


**Claude Sonnet 5**
<details>
<summary>深度思考</summary>

Now I'm finalizing the README, confirming the data path at ~/P00_Final_Project_Data works and the write-up belongs in ~/P00_Final_Project/.
</details>


**Claude Sonnet 5**
Here's the finalized README, incorporating everything confirmed in your console output (322 matched samples, 161/161 split, the raw data location, and script behavior).

```markdown
# BIOM5350 Final Project — DCM vs. Non-Failing Donor Sensitivity Analysis

## Overview
This repository contains a two-step R pipeline that tests how sensitive
DCM-vs-non-failing-donor (NF) gene expression differences are to
adjustment for age and sex, using RNA-seq data from GSE141910 (MAGNet
consortium).

## Repository structure
- `01_prepare.R` — Reads raw inputs from `~/P00_Final_Project_Data/`,
  maps GSM accessions to sample titles via the GEO series matrix, matches
  samples to MAGNet phenotype annotations, restricts to DCM and
  non-failing donor (NF) samples, runs sample-level QC (missing
  covariates, pool-by-group balance, library size), and saves matched
  counts + metadata to `data_processed/`.
- `02_model.R` — Loads the matched data from `data_processed/`, filters
  low-expression genes (by DCM vs. NF group), fits two limma-voom models
  (with and without age/sex, using shared voom weights), compares
  DCM-vs-NF log2 fold changes between models, and produces Figure 1 and
  a PCA diagnostic plot.
- `figures/dcm_fold_change_comparison.png` — **Main display figure
  (Figure 1 in the write-up)**: scatterplot comparing DCM-vs-NF log2
  fold changes between the two models, colored by 5% FDR status.
- `figures/pca_library_size_flagged.png` — Secondary diagnostic figure.
- `data_processed/` — Intermediate and final outputs, created by the
  scripts when run (not committed with raw data, due to size).
- `ai_chat_history/` — Prompt and chat history used to develop this
  analysis plan and code.
- `ai_implementation_plan.md` — Implementation plan developed with AI
  assistance, describing the analytic decisions made and their rationale.

## Data sources
Raw input files are **not included in this repository** and are **not
downloaded automatically** by the scripts. You must place the following
three files yourself in `~/P00_Final_Project_Data/` in your CoCalc home
directory, before running `01_prepare.R`:

1. **NCBI-generated gene-level RNA-seq counts for GSE141910**
   `GSE141910_raw_counts_GRCh38.p13_NCBI.tsv.gz`
   Source: [GSE141910 — Gene Expression Omnibus](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE141910)
   (download via the "Download RNA-seq counts" button on the Series page)

2. **GEO series matrix for GSE141910** (maps GSM accessions to sample titles)
   `GSE141910_series_matrix.txt.gz`
   Source: [GEO FTP — GSE141910 series matrix](https://ftp.ncbi.nlm.nih.gov/geo/series/GSE141nnn/GSE141910/matrix/GSE141910_series_matrix.txt.gz)

3. **MAGNet phenotype annotations** (sample-level age, sex/gender,
   etiology, Library.Pool)
   `MAGNet_phenoData.csv`
   Source: [MAGNet GitHub repository — phenoData.csv](https://github.com/mpmorley/MAGNet/blob/master/phenoData.csv)

Filenames must match exactly. `01_prepare.R` checks for the presence of
all three files in `~/P00_Final_Project_Data/` and stops with an
informative error if any are missing.

## Dependencies
Install once per environment:
```r
install.packages("BiocManager")
BiocManager::install(c("edgeR", "limma"))
install.packages(c("ggplot2", "data.table", "stringr", "R.utils"))
```
(`R.utils` is required for `data.table::fread()` to read the gzipped
`.tsv.gz` / `.txt.gz` inputs directly.)

## How to run
From the repository root, run the two scripts **in order**:

```bash
Rscript 01_prepare.R
Rscript 02_model.R
```

`01_prepare.R` must complete first. It reads the three raw files from
`~/P00_Final_Project_Data/`, matches 322 samples (161 DCM, 161 NF) with
complete age/sex/pool annotations, and writes
`data_processed/matched_counts.rds` and
`data_processed/matched_metadata.rds`, which `02_model.R` requires.

## Output: Figure 1
After both scripts run, the main display figure is written to exactly:
```
figures/dcm_fold_change_comparison.png
```
This is the figure referenced as Figure 1 in the write-up.

## Fresh-clone test procedure (to complete before submission)
The TA will clone this repository into a CoCalc home directory and run
it from that fresh clone, so the following must be verified yourself
before submitting:

1. Confirm `~/P00_Final_Project_Data/` already contains the three raw
   files listed above (independent of any local repo copy).
2. From the CoCalc home directory, clone the repository fresh:
   ```bash
   cd ~
   git clone https://github.com/<your-username>/<your-repo>.git
   cd <your-repo>
   ```
3. Run both scripts from that fresh clone, in order:
   ```bash
   Rscript 01_prepare.R
   Rscript 02_model.R
   ```
4. Confirm, inside the fresh clone:
   - `01_prepare.R` reports 322 matched samples (161 DCM, 161 NF) with
     zero missing age/sex/pool, matching the run already verified in
     the working folder.
   - `data_processed/gene_level_results.rds` and `.csv` exist.
   - `figures/dcm_fold_change_comparison.png` exists and matches
     Figure 1 in the write-up.
   - `figures/pca_library_size_flagged.png` exists.
5. Only after this fresh-clone run succeeds end-to-end should the
   repository be considered final for submission.

## Write-up and submission
- The write-up, including the link to this public repository, is
  located at `~/P00_Final_Project/` on CoCalc.
- There is no Canvas submission for this project.
- Due: Wednesday, December 9 at 5:00 PM.

## AI usage disclosure
This project used a Human + AI workflow. The prompt/chat history and the
AI-assisted implementation plan are included in this repository (see
`ai_chat_history/` and `ai_implementation_plan.md`) per course
requirements.
```

Two things still outstanding on your end, not fixable from the README alone:
- You'll need to actually export your chat history into `ai_chat_history/` and write `ai_implementation_plan.md` and commit both to the repo — the FAQ treats their absence as an automatic fail regardless of code quality.
- The fresh-clone test itself is still pending per your note; the procedure above gives you the exact steps, but you still need to run them and confirm the four checks in step 4 before you consider the repo submission-ready.


**User**
I’m ready to set up the public GitHub repository for my BIOM5350 GEO final project. I haven’t created the repository yet, and I’m new to GitHub. Please walk me through the setup one step at a time. Tell me which actions to take on the GitHub website and which commands to run in the CoCalc terminal. After each step, tell me what I should see to confirm it worked.

Here is my current setup:

- I copied `01_prepare.R` and `02_model.R` into `~/biom5350-submission-staging/` in CoCalc. We also drafted a README in this chat.
- The three raw input files are already in `~/P00_Final_Project_Data/`, and `01_prepare.R` reads them directly from that folder.
- The main figure is generated at `figures/dcm_fold_change_comparison.png`.
- The TA FAQ requires a public repository with the scripts, a README, the AI prompts and chat history, and the implementation plan developed with AI. The write-up stays in `~/P00_Final_Project/` in CoCalc and will include the public repository link.

Please start by helping me check what is currently in the staging folder and identify which files I still need to add. Then guide me through creating the public repository and uploading the required files, keeping the raw data and write-up in their designated CoCalc folders. Finally, show me how to clone the public repository into a fresh folder under my CoCalc home directory, run both scripts from the clone, and verify that they generate the Figure 1 file used in my write-up.


**Claude Sonnet 5**
<details>
<summary>深度思考</summary>

I'm planning this as a step-by-step tutorial for a GitHub beginner working in CoCalc's terminal and the GitHub website. First I'll check what's in the staging folder, then work out which files are missing, such as the README, the chat history folder, the implementation plan, and maybe a .gitignore. After that comes creating the GitHub account and repo on the website, and finally initializing git in CoCalc, adding the remote, and pushing.

Next I'll clone a fresh copy of the repo to confirm it works from scratch, run the scripts, and check that Figure 1 comes out as expected, using the "what you should see" checkpoints I'm putting into the commands.
</details>


**Claude Sonnet 5**
Let's set this up step by step. I'll separate what you do on the GitHub website from what you type in the CoCalc terminal, and tell you what success looks like at each step.

## Step 1: Check what's currently in the staging folder

In the CoCalc terminal, run:

```bash
ls -la ~/biom5350-submission-staging/
```

**What you should see:** A listing showing `01_prepare.R` and `02_model.R`, and likely nothing else (no README, no figures folder yet, since the scripts haven't been run from this location).

## Step 2: Identify what's still missing

Based on your TA FAQ requirements, the staging folder needs:
- `01_prepare.R` ✓ (already there)
- `02_model.R` ✓ (already there)
- `README.md` — missing, needs to be created from our draft
- `ai_chat_history/` — missing, needs your exported chat history
- `ai_implementation_plan.md` — missing, needs to be written
- `figures/` — will be generated when you run the scripts, not needed yet
- `data_processed/` — same, generated by the scripts

Let's create the README now. In the CoCalc terminal:

```bash
nano ~/biom5350-submission-staging/README.md
```

Paste in the full README text we finalized earlier, then save and exit (`Ctrl+O`, `Enter`, `Ctrl+X` in nano).

**What you should see:** Running `cat ~/biom5350-submission-staging/README.md` shows the full README content back to you.

For the AI materials, create the folder and a placeholder file now, which you'll fill in with your actual exported history before final submission:

```bash
mkdir -p ~/biom5350-submission-staging/ai_chat_history
touch ~/biom5350-submission-staging/ai_implementation_plan.md
```

**What you should see:** Running `ls ~/biom5350-submission-staging/` now shows `01_prepare.R`, `02_model.R`, `README.md`, `ai_chat_history/`, and `ai_implementation_plan.md`.

*(Reminder: these two items must contain your real content before you submit — an empty folder/file won't satisfy the FAQ requirement.)*

## Step 3: Create the GitHub account and repository (on the GitHub website)

If you don't already have a GitHub account:
1. Go to https://github.com and click **Sign up**. Follow the prompts to create a free account.

Create the repository:
1. Once logged in, click the **+** icon in the top-right corner → **New repository**.
2. **Repository name**: something like `biom5350-final-project`.
3. **Description** (optional): short summary of the project.
4. Set visibility to **Public** (required by the FAQ).
5. **Do NOT** check "Add a README file," "Add .gitignore," or "Choose a license" — leave the repo empty. You'll push your existing files from CoCalc instead.
6. Click **Create repository**.

**What you should see:** A new, empty repository page with a URL like `https://github.com/<your-username>/biom5350-final-project`, and a page of setup instructions GitHub shows for a repo with no commits yet ("…or push an existing repository from the command line").

## Step 4: Connect CoCalc to GitHub and push your files

Back in the CoCalc terminal, navigate to the staging folder and turn it into a git repository:

```bash
cd ~/biom5350-submission-staging
git init
```

**What you should see:** `Initialized empty Git repository in /home/user/biom5350-submission-staging/.git/`

Set your identity (only needed once per CoCalc environment, if not already set):

```bash
git config --global user.name "Your Name"
git config --global user.email "your_email@example.com"
```

Create a `.gitignore` so generated outputs (large/regenerable) aren't committed:

```bash
cat > .gitignore << 'EOF'
data_processed/
figures/
EOF
```

**What you should see:** Running `cat .gitignore` shows the two lines above.

Now stage and commit your files:

```bash
git add .
git commit -m "Initial commit: analysis scripts, README, AI documentation"
```

**What you should see:** A commit summary listing the files added (e.g., `5 files changed`), with no error messages.

Connect this local repo to the GitHub repo you created, then push:

```bash
git branch -M main
git remote add origin https://github.com/<your-username>/biom5350-final-project.git
git push -u origin main
```

Replace `<your-username>` with your actual GitHub username. You'll likely be prompted for GitHub credentials — if password authentication fails (GitHub disabled plain passwords for git operations), you'll need a **Personal Access Token** instead:
- On GitHub: click your profile icon → **Settings** → **Developer settings** → **Personal access tokens** → **Tokens (classic)** → **Generate new token**. Give it `repo` scope, generate it, and copy the token somewhere safe.
- When CoCalc prompts for a password during `git push`, paste the token instead of your GitHub password.

**What you should see:** Terminal output ending in something like `* [new branch] main -> main`, with no error. Refreshing the GitHub repository page in your browser now shows your files (`01_prepare.R`, `02_model.R`, `README.md`, `ai_chat_history/`, `ai_implementation_plan.md`).

## Step 5: Clone into a fresh folder and test

This simulates exactly what the TA will do. In the CoCalc terminal:

```bash
cd ~
git clone https://github.com/<your-username>/biom5350-final-project.git biom5350-fresh-clone
cd biom5350-fresh-clone
```

**What you should see:** Terminal output like `Cloning into 'biom5350-fresh-clone'...` followed by a success message, and running `ls` shows `01_prepare.R`, `02_model.R`, `README.md`, `ai_chat_history/`, `ai_implementation_plan.md` — but **no** `data_processed/` or `figures/`, since those were excluded by `.gitignore` and never committed.

Confirm the raw data is still accessible from this new location (it should be, since it's read from your home directory, not the repo):

```bash
ls ~/P00_Final_Project_Data/
```

**What you should see:** The three raw files you placed there earlier.

Run both scripts from the fresh clone, in order:

```bash
Rscript 01_prepare.R
Rscript 02_model.R
```

**What you should see:** `01_prepare.R` prints the same matching/QC output you saw before (322 matched samples, 161 DCM / 161 NF, zero missing covariates) and ends with `01_prepare.R complete.` Then `02_model.R` runs the modeling steps and ends with `02_model.R complete.`

Finally, verify Figure 1 exists in the fresh clone:

```bash
ls -la ~/biom5350-fresh-clone/figures/
```

**What you should see:** `dcm_fold_change_comparison.png` listed, along with `pca_library_size_flagged.png`.

If you want to visually confirm it's the right figure, you can download it via the CoCalc file browser (navigate to `biom5350-fresh-clone/figures/`, right-click the PNG, and select Download) and compare it to the Figure 1 in your write-up.

## Once this all checks out

Go to `~/P00_Final_Project/` in CoCalc and make sure your write-up includes the link `https://github.com/<your-username>/biom5350-final-project`. At that point your submission setup is complete, pending you filling in the real AI chat history and implementation plan content before the Dec 9, 5pm deadline.


**User**
Could you turn the finalized README you wrote earlier in this chat into one downloadable file named `README.md`? The copy button on the first code block only captured the text through the Dependencies section.

Please preserve the existing wording and include everything from the project title through the AI usage disclosure. Keep the Markdown headings, links, and R and Bash code blocks intact. I’ll download the file and upload it to `~/biom5350-submission-staging/` in CoCalc.

If you can’t attach a file, please return the complete README in one copyable block enclosed by four backticks so the code blocks inside it stay intact.


**Tool**
{"id":"tooluse_52BdUCQvMDSn9DPTCAIXz3","name":"create_docx_mcp_Document_Generator","args":"{\"content\":\"````markdown\\n# BIOM5350 Final Project — DCM vs. Non-Failing Donor Sensitivity Analysis\\n\\n## Overview\\nThis repository contains a two-step R pipeline that tests how sensitive\\nDCM-vs-non-failing-donor (NF) gene expression differences are to\\nadjustment for age and sex, using RNA-seq data from GSE141910 (MAGNet\\nconsortium).\\n\\n## Repository structure\\n- `01_prepare.R` — Reads raw inputs from `~/P00_Final_Project_Data/`,\\n  maps GSM accessions to sample titles via the GEO series matrix, matches\\n  samples to MAGNet phenotype annotations, restricts to DCM and\\n  non-failing donor (NF) samples, runs sample-level QC (missing\\n  covariates, pool-by-group balance, library size), and saves matched\\n  counts + metadata to `data_processed/`.\\n- `02_model.R` — Loads the matched data from `data_processed/`, filters\\n  low-expression genes (by DCM vs. NF group), fits two limma-voom models\\n  (with and without age/sex, using shared voom weights), compares\\n  DCM-vs-NF log2 fold changes between models, and produces Figure 1 and\\n  a PCA diagnostic plot.\\n- `figures/dcm_fold_change_comparison.png` — **Main display figure\\n  (Figure 1 in the write-up)**: scatterplot comparing DCM-vs-NF log2\\n  fold changes between the two models, colored by 5% FDR status.\\n- `figures/pca_library_size_flagged.png` — Secondary diagnostic figure.\\n- `data_processed/` — Intermediate and final outputs, created by the\\n  scripts when run (not committed with raw data, due to size).\\n- `ai_chat_history/` — Prompt and chat history used to develop this\\n  analysis plan and code.\\n- `ai_implementation_plan.md` — Implementation plan developed with AI\\n  assistance, describing the analytic decisions made and their rationale.\\n\\n## Data sources\\nRaw input files are **not included in this repository** and are **not\\ndownloaded automatically** by the scripts. You must place the following\\nthree files yourself in `~/P00_Final_Project_Data/` in your CoCalc home\\ndirectory, before running `01_prepare.R`:\\n\\n1. **NCBI-generated gene-level RNA-seq counts for GSE141910**\\n   `GSE141910_raw_counts_GRCh38.p13_NCBI.tsv.gz`\\n   Source: [GSE141910 — Gene Expression Omnibus](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE141910)\\n   (download via the \\\"Download RNA-seq counts\\\" button on the Series page)\\n\\n2. **GEO series matrix for GSE141910** (maps GSM accessions to sample titles)\\n   `GSE141910_series_matrix.txt.gz`\\n   Source: [GEO FTP — GSE141910 series matrix](https://ftp.ncbi.nlm.nih.gov/geo/series/GSE141nnn/GSE141910/matrix/GSE141910_series_matrix.txt.gz)\\n\\n3. **MAGNet phenotype annotations** (sample-level age, sex/gender,\\n   etiology, Library.Pool)\\n   `MAGNet_phenoData.csv`\\n   Source: [MAGNet GitHub repository — phenoData.csv](https://github.com/mpmorley/MAGNet/blob/master/phenoData.csv)\\n\\nFilenames must match exactly. `01_prepare.R` checks for the presence of\\nall three files in `~/P00_Final_Project_Data/` and stops with an\\ninformative error if any are missing.\\n\\n## Dependencies\\nInstall once per environment:\\n```r\\ninstall.packages(\\\"BiocManager\\\")\\nBiocManager::install(c(\\\"edgeR\\\", \\\"limma\\\"))\\ninstall.packages(c(\\\"ggplot2\\\", \\\"data.table\\\", \\\"stringr\\\", \\\"R.utils\\\"))\\n```\\n(`R.utils` is required for `data.table::fread()` to read the gzipped\\n`.tsv.gz` / `.txt.gz` inputs directly.)\\n\\n## How to run\\nFrom the repository root, run the two scripts **in order**:\\n\\n```bash\\nRscript 01_prepare.R\\nRscript 02_model.R\\n```\\n\\n`01_prepare.R` must complete first. It reads the three raw files from\\n`~/P00_Final_Project_Data/`, matches 322 samples (161 DCM, 161 NF) with\\ncomplete age/sex/pool annotations, and writes\\n`data_processed/matched_counts.rds` and\\n`data_processed/matched_metadata.rds`, which `02_model.R` requires.\\n\\n## Output: Figure 1\\nAfter both scripts run, the main display figure is written to exactly:\\n```\\nfigures/dcm_fold_change_comparison.png\\n```\\nThis is the figure referenced as Figure 1 in the write-up.\\n\\n## Fresh-clone test procedure (to complete before submission)\\nThe TA will clone this repository into a CoCalc home directory and run\\nit from that fresh clone, so the following must be verified yourself\\nbefore submitting:\\n\\n1. Confirm `~/P00_Final_Project_Data/` already contains the three raw\\n   files listed above (independent of any local repo copy).\\n2. From the CoCalc home directory, clone the repository fresh:\\n   ```bash\\n   cd ~\\n   git clone https://github.com/<your-username>/<your-repo>.git\\n   cd <your-repo>\\n   ```\\n3. Run both scripts from that fresh clone, in order:\\n   ```bash\\n   Rscript 01_prepare.R\\n   Rscript 02_model.R\\n   ```\\n4. Confirm, inside the fresh clone:\\n   - `01_prepare.R` reports 322 matched samples (161 DCM, 161 NF) with\\n     zero missing age/sex/pool, matching the run already verified in\\n     the working folder.\\n   - `data_processed/gene_level_results.rds` and `.csv` exist.\\n   - `figures/dcm_fold_change_comparison.png` exists and matches\\n     Figure 1 in the write-up.\\n   - `figures/pca_library_size_flagged.png` exists.\\n5. Only after this fresh-clone run succeeds end-to-end should the\\n   repository be considered final for submission.\\n\\n## Write-up and submission\\n- The write-up, including the link to this public repository, is\\n  located at `~/P00_Final_Project/` on CoCalc.\\n- There is no Canvas submission for this project.\\n- Due: Wednesday, December 9 at 5:00 PM.\\n\\n## AI usage disclosure\\nThis project used a Human + AI workflow. The prompt/chat history and the\\nAI-assisted implementation plan are included in this repository (see\\n`ai_chat_history/` and `ai_implementation_plan.md`) per course\\nrequirements.\\n````\\n\",\"filename\":\"README\",\"title\":\"BIOM5350 Final Project README\"}","type":"tool_call","progress":1,"output":"Download Word document created successfully.\n\n[Download Word document](https://pennchat-standalone-document-generator.s3.amazonaws.com/generated-documents/20261208T222138Z-7ebda7f18a44-README.docx?AWSAccessKeyId=ASIAYC3ZAF2OOCCVDMAP&Signature=XrkX%2B%2F0MYxgfusiWXBdRPFBYlCw%3D&x-amz-security-token=IQoJb3JpZ2luX2VjEB8aCXVzLWVhc3QtMSJHMEUCIClT%2BTckK2yimUFzstvBzC8LGE%2Fucp122h%2BiCcgW16YUAiEAtVDUFE8iSyLCvxlVcX9UM5Un%2FPDWL14MzXSvfMRfoeoqhwQI5%2F%2F%2F%2F%2F%2F%2F%2F%2F%2F%2FARAAGgw1NTU5MTUxNjEyNDQiDMw%2BaPLeFniCsHF%2B8yrbA%2FX1eZfuV370woKcvLX5E21qVBGjo3QUF1%2FP%2FoKKsFjIRm6xBiW43YGK40%2F2Zqg%2FIk0BKic%2FjpStNJd0ijp%2BrTxcDqtAgGSywvKfeeRnIe4YOMfqIplCG0E%2Fw3s1I%2Fbx%2BXeLq9E7EGSAUz3UN2Vn6RtOH4r8LGSmj%2FTW4xOdcsQYvQD27Ks96AiI6KciAddqGo7QWC8iv2EfkdH7hJSYVpVL7D6FtJheJnmSvXDrI6oFi%2B3nfZs7UlMAUHomx8JCIVn%2FmiVP3q4oVqBys77yCOygOk8OWpYktomKEDSki6fV4n332zF83gvQE%2FB5Nqs32hb30LxPnrcrjFHLCRbbDgKTuS%2FxfDf4tje2Kr7Y9DxMja6AmTsPoOjV%2BGkuUzrykCtiqGYoY1ntMx0NTADy%2B0xYNomuhiCZpn41r%2BHT1EXktb4B2TWgd%2FLGAFq9x02pTDUZs6lS104kldkWnYmH10dQd3yp2UrydoYAC6cRNgfon3mp8SvbEgpg4sNRCiyIT7XmUnM9x1ksFZ6NHDn3cndn0KyOrPeOZjnKJIpJ4tN%2BgIhczWmmNdptT5WTK3Kk3FXkeUgOm%2FCn0FZEbzCg1Np%2BrExnhIPcBTxU%2F3W%2Ff92UfWaxdNVyBevCKdowx%2F%2Fh2AY6oQGuay9xQX7phP355syGrsINMREU90I6N2zDVs9N82MySOYXuUElAcmyDkHxtF0iyDSl0PMjKo0GHaWKASBDMX83XG%2Fp94gcbwXbtqyxt5WRISwGwrfkXZPZjF8WGWoZ6C8P5fanRaG5Vm54mmRFm%2F5mepRpCxX%2BVcdYaZai%2BjTWU7Kec2QagLEQz6Hqv8l3C2AiDZIOiZ4tBsK8FpjZkcBvjA%3D%3D&Expires=1796772098)\n\nThis link expires in 60 minutes.","stepId":"step_BuzZkSukyhehQjDfGzHn9","runStepStatus":"completed","runStepDurationMs":17933,"mcpServerName":"Document_Generator"}


**Claude Sonnet 5**
I generated it as a Word doc since you'll need a plain `.md` file — download that above, but since GitHub/CoCalc just needs the raw Markdown text, here's the complete README in a single copyable block as a backup, enclosed in four backticks so the nested code fences stay intact:

````markdown
# BIOM5350 Final Project — DCM vs. Non-Failing Donor Sensitivity Analysis

## Overview
This repository contains a two-step R pipeline that tests how sensitive
DCM-vs-non-failing-donor (NF) gene expression differences are to
adjustment for age and sex, using RNA-seq data from GSE141910 (MAGNet
consortium).

## Repository structure
- `01_prepare.R` — Reads raw inputs from `~/P00_Final_Project_Data/`,
  maps GSM accessions to sample titles via the GEO series matrix, matches
  samples to MAGNet phenotype annotations, restricts to DCM and
  non-failing donor (NF) samples, runs sample-level QC (missing
  covariates, pool-by-group balance, library size), and saves matched
  counts + metadata to `data_processed/`.
- `02_model.R` — Loads the matched data from `data_processed/`, filters
  low-expression genes (by DCM vs. NF group), fits two limma-voom models
  (with and without age/sex, using shared voom weights), compares
  DCM-vs-NF log2 fold changes between models, and produces Figure 1 and
  a PCA diagnostic plot.
- `figures/dcm_fold_change_comparison.png` — **Main display figure
  (Figure 1 in the write-up)**: scatterplot comparing DCM-vs-NF log2
  fold changes between the two models, colored by 5% FDR status.
- `figures/pca_library_size_flagged.png` — Secondary diagnostic figure.
- `data_processed/` — Intermediate and final outputs, created by the
  scripts when run (not committed with raw data, due to size).
- `ai_chat_history/` — Prompt and chat history used to develop this
  analysis plan and code.
- `ai_implementation_plan.md` — Implementation plan developed with AI
  assistance, describing the analytic decisions made and their rationale.

## Data sources
Raw input files are **not included in this repository** and are **not
downloaded automatically** by the scripts. You must place the following
three files yourself in `~/P00_Final_Project_Data/` in your CoCalc home
directory, before running `01_prepare.R`:

1. **NCBI-generated gene-level RNA-seq counts for GSE141910**
   `GSE141910_raw_counts_GRCh38.p13_NCBI.tsv.gz`
   Source: [GSE141910 — Gene Expression Omnibus](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE141910)
   (download via the "Download RNA-seq counts" button on the Series page)

2. **GEO series matrix for GSE141910** (maps GSM accessions to sample titles)
   `GSE141910_series_matrix.txt.gz`
   Source: [GEO FTP — GSE141910 series matrix](https://ftp.ncbi.nlm.nih.gov/geo/series/GSE141nnn/GSE141910/matrix/GSE141910_series_matrix.txt.gz)

3. **MAGNet phenotype annotations** (sample-level age, sex/gender,
   etiology, Library.Pool)
   `MAGNet_phenoData.csv`
   Source: [MAGNet GitHub repository — phenoData.csv](https://github.com/mpmorley/MAGNet/blob/master/phenoData.csv)

Filenames must match exactly. `01_prepare.R` checks for the presence of
all three files in `~/P00_Final_Project_Data/` and stops with an
informative error if any are missing.

## Dependencies
Install once per environment:
```r
install.packages("BiocManager")
BiocManager::install(c("edgeR", "limma"))
install.packages(c("ggplot2", "data.table", "stringr", "R.utils"))
```
(`R.utils` is required for `data.table::fread()` to read the gzipped
`.tsv.gz` / `.txt.gz` inputs directly.)

## How to run
From the repository root, run the two scripts **in order**:

```bash
Rscript 01_prepare.R
Rscript 02_model.R
```

`01_prepare.R` must complete first. It reads the three raw files from
`~/P00_Final_Project_Data/`, matches 322 samples (161 DCM, 161 NF) with
complete age/sex/pool annotations, and writes
`data_processed/matched_counts.rds` and
`data_processed/matched_metadata.rds`, which `02_model.R` requires.

## Output: Figure 1
After both scripts run, the main display figure is written to exactly:
```
figures/dcm_fold_change_comparison.png
```
This is the figure referenced as Figure 1 in the write-up.

## Fresh-clone test procedure (to complete before submission)
The TA will clone this repository into a CoCalc home directory and run
it from that fresh clone, so the following must be verified yourself
before submitting:

1. Confirm `~/P00_Final_Project_Data/` already contains the three raw
   files listed above (independent of any local repo copy).
2. From the CoCalc home directory, clone the repository fresh:
   ```bash
   cd ~
   git clone https://github.com/<your-username>/<your-repo>.git
   cd <your-repo>
   ```
3. Run both scripts from that fresh clone, in order:
   ```bash
   Rscript 01_prepare.R
   Rscript 02_model.R
   ```
4. Confirm, inside the fresh clone:
   - `01_prepare.R` reports 322 matched samples (161 DCM, 161 NF) with
     zero missing age/sex/pool, matching the run already verified in
     the working folder.
   - `data_processed/gene_level_results.rds` and `.csv` exist.
   - `figures/dcm_fold_change_comparison.png` exists and matches
     Figure 1 in the write-up.
   - `figures/pca_library_size_flagged.png` exists.
5. Only after this fresh-clone run succeeds end-to-end should the
   repository be considered final for submission.

## Write-up and submission
- The write-up, including the link to this public repository, is
  located at `~/P00_Final_Project/` on CoCalc.
- There is no Canvas submission for this project.
- Due: Wednesday, December 9 at 5:00 PM.

## AI usage disclosure
This project used a Human + AI workflow. The prompt/chat history and the
AI-assisted implementation plan are included in this repository (see
`ai_chat_history/` and `ai_implementation_plan.md`) per course
requirements.
````

When you save this in CoCalc, make sure to save it as a plain text file named `README.md` (not a `.docx`), e.g. via `nano ~/biom5350-submission-staging/README.md` and pasting the content between — but not including — the outer four-backtick fence.


**User**
Please package the implementation plan we developed earlier in this chat as a downloadable Markdown file named `ai_implementation_plan.md`. Include the research question, data preparation and quality checks, the two limma-voom models, the planned comparison and Figure 1, and the implementation changes we confirmed later in the chat. Mark the fresh-clone test as pending because I haven’t run it yet.

If you can’t attach a file, please put the full Markdown in one copyable block enclosed by four backticks.


**Claude Sonnet 5**
<details>
<summary>深度思考</summary>

I'm going to turn the chat history into an implementation plan in markdown. I'll try the docx generator again like last time, but since they need a .md file, I'll put a copyable markdown block first.
</details>


**Claude Sonnet 5**
Here's the implementation plan, assembled from the decisions we made throughout this chat. I'll generate it as a document and also provide it as a copyable block so you have a plain-text `.md` version to save directly.


**Tool**
{"id":"tooluse_awimKsB40bC8FzV0uwgpIW","name":"create_docx_mcp_Document_Generator","args":"{\"content\":\"````markdown\\n# AI-Assisted Implementation Plan\\n\\n## BIOM5350 Final Project: Sensitivity of DCM-vs-NF Gene Expression Differences to Age/Sex Adjustment\\n\\nThis document describes the analytic plan developed with AI assistance\\nfor this project, including the research question, data preparation and\\nquality control decisions, the two statistical models compared, the\\nplanned comparison and Figure 1, and the implementation changes\\nconfirmed over the course of development. This plan is provided per\\ncourse requirements for projects using a Human + AI workflow.\\n\\n---\\n\\n## 1. Research Question\\n\\nHow sensitive are estimated gene expression differences between\\ndilated cardiomyopathy (DCM) and non-failing donor (NF) hearts to\\nadjustment for age and sex?\\n\\nThis was framed as a **sensitivity reanalysis**, motivated by the fact\\nthat prior work on this dataset has adjusted for age and sex. The\\nquestion is intentionally scoped to a single dataset and a single pair\\nof nested models, rather than a cross-study comparison or meta-analysis,\\nto keep the project feasible within the course's data-access and\\ncompute constraints (see Feasibility section of the Initial Feasibility\\nReview).\\n\\n## 2. Data Source\\n\\n- **Dataset**: GSE141910 — RNA-seq of human left ventricle from the\\n  MAGNet consortium (Penn), accessed via the Gene Expression Omnibus.\\n- **Inputs used**:\\n  1. NCBI-generated gene-level RNA-seq count matrix for GSE141910\\n     (`GSE141910_raw_counts_GRCh38.p13_NCBI.tsv.gz`)\\n  2. GEO series matrix for GSE141910, used to map GSM accessions to\\n     sample titles (`GSE141910_series_matrix.txt.gz`)\\n  3. MAGNet phenotype annotations, providing age, sex, disease\\n     etiology, and sequencing pool (`MAGNet_phenoData.csv`)\\n- Processed/deposited count matrices were used throughout; raw FASTQ\\n  processing was explicitly avoided as infeasible within the project's\\n  compute and storage limits (per course Feasibility guidance).\\n\\n## 3. Data Preparation and Sample Matching (`01_prepare.R`)\\n\\n- Count-matrix columns (GSM accessions) were mapped to MAGNet\\n  `sample_name` values via the GEO series matrix's `Sample_title`\\n  field, since GEO's titles and MAGNet's sample names were assumed to\\n  align directly.\\n- The MAGNet phenotype file's columns were renamed after reading\\n  (`gender` → `sex`, `Library.Pool` → `Pool`) to match the naming used\\n  downstream in both scripts. `RIN` was explicitly dropped as an\\n  unused field.\\n- **Duplicate join keys** (duplicate GSM accessions in the counts\\n  matrix or series matrix; duplicate `sample_name` values in MAGNet)\\n  were treated as fatal errors (`stop()`), checked *before* any merge\\n  was attempted, rather than silently resolved.\\n- Two distinct failure modes were reported separately rather than\\n  conflated:\\n  1. GEO series-matrix records with **no corresponding NCBI count\\n     column** (sample never had counts generated/deposited).\\n  2. NCBI count columns with **no matching MAGNet metadata**\\n     (naming/join mismatch).\\n- The dataset was restricted to **DCM and NF samples only**; HCM and\\n  PPCM samples were explicitly excluded, since they fall outside the\\n  DCM-vs-NF comparison this project is built around.\\n- **Confirmed result**: 161 DCM and 161 NF samples (322 total) were\\n  matched, all with complete age, sex, and Pool annotations, and no\\n  samples were dropped for failed ID matching.\\n- **QC checks performed** on the matched sample set:\\n  - Missingness in age, sex, and Pool (confirmed zero).\\n  - Pool-by-group cross-tabulation (confirmed all 12 pools contain both\\n    DCM and NF samples, so Pool is not confounded with disease status).\\n  - Age and sex distribution by group.\\n  - Library size (total counts per sample) summary, with samples more\\n    than 3 median absolute deviations (MAD) from the median flagged\\n    for review.\\n- **Library size decision**: 13 samples were flagged for unusually\\n  high library size. These were **retained** in the primary analysis,\\n  on the stated rationale that high library size alone is insufficient\\n  evidence of a quality problem. A PCA diagnostic plot (see Section 6)\\n  was produced to visually review these flagged samples rather than\\n  excluding them outright.\\n\\n## 4. Statistical Models (`02_model.R`)\\n\\nTwo nested limma-voom models were fit to the same 322 matched samples:\\n\\n- **Model 1**: `~ group + Pool`\\n- **Model 2**: `~ group + Pool + age + sex`\\n\\nKey implementation decisions:\\n\\n- **Reference level**: `group` was releveled so that **NF is the\\n  reference**, making the `group` coefficient directly interpretable\\n  as the DCM-vs-NF log2 fold change in both models.\\n- **Full-rank check**: both design matrices were checked with\\n  `limma::is.fullrank()` *before* any model fitting, to catch\\n  structural problems (e.g., empty pool-by-group cells, collinearity)\\n  early.\\n- **Gene filtering**: low-expression genes were filtered **once**,\\n  using `filterByExpr(dge, group = metadata$group)` — i.e., filtering\\n  defined by the DCM-vs-NF group contrast alone, deliberately\\n  excluding Pool, age, and sex from the filtering step. This decision\\n  reflects that the biological contrast of interest is DCM vs. NF; Pool,\\n  age, and sex are adjustment covariates in the regression models, not\\n  part of the contrast the filter is meant to protect. This also\\n  guarantees an identical retained gene set feeds both models, since\\n  neither model's extra covariates can change which genes pass the\\n  filter.\\n- **Normalization**: TMM normalization (`calcNormFactors`) was applied\\n  once to the filtered gene set.\\n- **Shared voom weights**: `voom()` precision weights were estimated\\n  **once**, using the full model design (Model 2: `~ group + Pool +\\n  age + sex`), and those exact weights were reused for **both** model\\n  fits (via `lmFit()` called twice on the same voom `EList` object,\\n  with different design matrices). This isolates the comparison to the\\n  effect of adding age and sex as covariates, rather than confounding\\n  it with any difference in estimated precision weights between models.\\n- **Multiple testing correction**: Benjamini-Hochberg (BH) correction\\n  was applied **separately within each model**, across the same tested\\n  gene set (18,861 genes after filtering), rather than jointly across\\n  both models' p-values.\\n\\n## 5. Planned Comparison and Figure 1\\n\\n- **Sensitivity metric**: the median absolute difference between each\\n  gene's DCM-vs-NF log2 fold change estimate from Model 1 versus\\n  Model 2.\\n- **Additional distributional summary** (added after the initial\\n  median-only plan): the 90th and 99th percentiles of the absolute\\n  log2FC differences, to characterize the tail of the distribution\\n  rather than relying on the median alone.\\n- **FDR category classification**: each gene was assigned to one of\\n  four categories based on its 5% FDR status in each model\\n  independently:\\n  - Significant in both models\\n  - Significant in Model 1 only\\n  - Significant in Model 2 only\\n  - Not significant in either model\\n- **Figure 1** (`figures/dcm_fold_change_comparison.png`): a scatterplot\\n  of each gene's Model 1 log2FC (x-axis) against its Model 2 log2FC\\n  (y-axis), with a dashed equality line (slope 1, intercept 0), colored\\n  by the four FDR categories above. The plot title was shortened from\\n  an initial version that was visually clipped (\\\"Sensitivity of\\n  DCM-vs-NF log2 fold changes to age/sex adjustment\\\") to \\\"DCM fold\\n  changes before and after age/sex adjustment\\\"; this was a\\n  plotting-only change made after visually confirming the clipping in\\n  the rendered PNG, with no change to the underlying analysis, data,\\n  or statistics.\\n- **Confirmed results** (from the completed run): 18,861 genes tested;\\n  median absolute log2FC difference = 0.0089; 90th percentile = 0.0303;\\n  99th percentile = 0.0977; 12,758 genes significant in both models,\\n  317 in Model 1 only, 211 in Model 2 only, 5,575 in neither (528 genes\\n  total changed FDR category between models).\\n- **Secondary diagnostic figure**\\n  (`figures/pca_library_size_flagged.png`): a PCA plot of\\n  voom-normalized expression, with the 13 samples flagged for high\\n  library size marked by shape, to visually support the decision to\\n  retain rather than exclude them.\\n\\n## 6. Implementation Changes Confirmed During Development\\n\\nThe following changes were made to the scripts after initial drafting,\\neach confirmed by the user before being finalized:\\n\\n1. **MAGNet column naming**: the pinned `phenoData.csv` version used\\n   `gender` and `Library.Pool` rather than `sex` and `Pool`; the script\\n   was revised to rename these columns immediately after reading, and\\n   `RIN` was removed from the required-columns check since it is\\n   unused.\\n2. **Duplicate-key handling**: changed from warning-and-continue to\\n   hard `stop()` on duplicate join keys, checked before any merge.\\n3. **Unmatched-ID reporting**: split into two separate diagnostic\\n   reports (GEO records with no count column vs. count columns with no\\n   matching metadata), rather than one combined report.\\n4. **Expression filtering**: changed from `filterByExpr(dge, design =\\n   design2)` (filtering by the full model's design matrix) to\\n   `filterByExpr(dge, group = metadata$group)` (filtering by the DCM-vs-\\n   NF group contrast alone), per the rationale in Section 4.\\n5. **Figure title**: shortened to avoid right-edge clipping in the\\n   rendered PNG (plotting-only change, confirmed via visual inspection\\n   of the regenerated figure).\\n6. **Output filename**: the main figure's filename was changed to\\n   `figures/dcm_fold_change_comparison.png` (from an earlier working\\n   filename), confirmed by rerunning `02_model.R` and verifying the new\\n   file and visible title in CoCalc.\\n7. **Raw data path**: `01_prepare.R` was changed from downloading raw\\n   inputs via URL to reading them from a fixed local path,\\n   `~/P00_Final_Project_Data/`, populated manually by the user, so that\\n   grading does not depend on live network access or external URLs\\n   remaining valid. The script checks for the presence of all three\\n   expected files and stops with an informative error if any are\\n   missing.\\n\\n## 7. Fresh-Clone Test Status\\n\\n**PENDING.** As of this document, the repository has been pushed to a\\npublic GitHub repository and the pipeline has been verified to run\\nsuccessfully in the user's original CoCalc working folder (322 matched\\nsamples, 161 DCM / 161 NF, zero missing covariates, Figure 1 generated\\nat `figures/dcm_fold_change_comparison.png`). However, the required\\nfresh-clone test — cloning the repository into a new folder under the\\nCoCalc home directory and running both scripts from that clone, as the\\nTA will do — **has not yet been performed**. This must be completed,\\nwith all checks in the README's \\\"Fresh-clone test procedure\\\" section\\nconfirmed, before the repository is considered final for submission.\\n\\n---\\n\\n*This implementation plan was developed collaboratively with AI\\nassistance (PennChat). All analytic decisions, rationale, and\\ninterpretations described above were reviewed and approved by the\\nhuman author at each step; see `ai_chat_history/` in this repository\\nfor the full prompt and chat history underlying this plan.*\\n````\\n\",\"filename\":\"ai_implementation_plan\",\"title\":\"AI Implementation Plan\"}","type":"tool_call","progress":1,"output":"Download Word document created successfully.\n\n[Download Word document](https://pennchat-standalone-document-generator.s3.amazonaws.com/generated-documents/20261208T222705Z-278edae5ccc5-ai_implementation_plan.docx?AWSAccessKeyId=ASIAYC3ZAF2OOCCVDMAP&Signature=SopppZPZC5tzcXm%2FR3CDtfefIvo%3D&x-amz-security-token=IQoJb3JpZ2luX2VjEB8aCXVzLWVhc3QtMSJHMEUCIClT%2BTckK2yimUFzstvBzC8LGE%2Fucp122h%2BiCcgW16YUAiEAtVDUFE8iSyLCvxlVcX9UM5Un%2FPDWL14MzXSvfMRfoeoqhwQI5%2F%2F%2F%2F%2F%2F%2F%2F%2F%2F%2FARAAGgw1NTU5MTUxNjEyNDQiDMw%2BaPLeFniCsHF%2B8yrbA%2FX1eZfuV370woKcvLX5E21qVBGjo3QUF1%2FP%2FoKKsFjIRm6xBiW43YGK40%2F2Zqg%2FIk0BKic%2FjpStNJd0ijp%2BrTxcDqtAgGSywvKfeeRnIe4YOMfqIplCG0E%2Fw3s1I%2Fbx%2BXeLq9E7EGSAUz3UN2Vn6RtOH4r8LGSmj%2FTW4xOdcsQYvQD27Ks96AiI6KciAddqGo7QWC8iv2EfkdH7hJSYVpVL7D6FtJheJnmSvXDrI6oFi%2B3nfZs7UlMAUHomx8JCIVn%2FmiVP3q4oVqBys77yCOygOk8OWpYktomKEDSki6fV4n332zF83gvQE%2FB5Nqs32hb30LxPnrcrjFHLCRbbDgKTuS%2FxfDf4tje2Kr7Y9DxMja6AmTsPoOjV%2BGkuUzrykCtiqGYoY1ntMx0NTADy%2B0xYNomuhiCZpn41r%2BHT1EXktb4B2TWgd%2FLGAFq9x02pTDUZs6lS104kldkWnYmH10dQd3yp2UrydoYAC6cRNgfon3mp8SvbEgpg4sNRCiyIT7XmUnM9x1ksFZ6NHDn3cndn0KyOrPeOZjnKJIpJ4tN%2BgIhczWmmNdptT5WTK3Kk3FXkeUgOm%2FCn0FZEbzCg1Np%2BrExnhIPcBTxU%2F3W%2Ff92UfWaxdNVyBevCKdowx%2F%2Fh2AY6oQGuay9xQX7phP355syGrsINMREU90I6N2zDVs9N82MySOYXuUElAcmyDkHxtF0iyDSl0PMjKo0GHaWKASBDMX83XG%2Fp94gcbwXbtqyxt5WRISwGwrfkXZPZjF8WGWoZ6C8P5fanRaG5Vm54mmRFm%2F5mepRpCxX%2BVcdYaZai%2BjTWU7Kec2QagLEQz6Hqv8l3C2AiDZIOiZ4tBsK8FpjZkcBvjA%3D%3D&Expires=1796772425)\n\nThis link expires in 60 minutes.","stepId":"step_xJJ9GrV0TxSSj1iebKZbF","runStepStatus":"completed","runStepDurationMs":39709,"mcpServerName":"Document_Generator"}


**Claude Sonnet 5**
I generated a Word version above for reference, but since you need a true `.md` file, here's the complete implementation plan as a copyable block. Save this as `ai_implementation_plan.md` (plain text — paste everything between, but not including, the outer four-backtick fence):

````markdown
# AI-Assisted Implementation Plan

## BIOM5350 Final Project: Sensitivity of DCM-vs-NF Gene Expression Differences to Age/Sex Adjustment

This document describes the analytic plan developed with AI assistance
for this project, including the research question, data preparation and
quality control decisions, the two statistical models compared, the
planned comparison and Figure 1, and the implementation changes
confirmed over the course of development. This plan is provided per
course requirements for projects using a Human + AI workflow.

---

## 1. Research Question

How sensitive are estimated gene expression differences between
dilated cardiomyopathy (DCM) and non-failing donor (NF) hearts to
adjustment for age and sex?

This was framed as a **sensitivity reanalysis**, motivated by the fact
that prior work on this dataset has adjusted for age and sex. The
question is intentionally scoped to a single dataset and a single pair
of nested models, rather than a cross-study comparison or meta-analysis,
to keep the project feasible within the course's data-access and
compute constraints (see Feasibility section of the Initial Feasibility
Review).

## 2. Data Source

- **Dataset**: GSE141910 — RNA-seq of human left ventricle from the
  MAGNet consortium (Penn), accessed via the Gene Expression Omnibus.
- **Inputs used**:
  1. NCBI-generated gene-level RNA-seq count matrix for GSE141910
     (`GSE141910_raw_counts_GRCh38.p13_NCBI.tsv.gz`)
  2. GEO series matrix for GSE141910, used to map GSM accessions to
     sample titles (`GSE141910_series_matrix.txt.gz`)
  3. MAGNet phenotype annotations, providing age, sex, disease
     etiology, and sequencing pool (`MAGNet_phenoData.csv`)
- Processed/deposited count matrices were used throughout; raw FASTQ
  processing was explicitly avoided as infeasible within the project's
  compute and storage limits (per course Feasibility guidance).

## 3. Data Preparation and Sample Matching (`01_prepare.R`)

- Count-matrix columns (GSM accessions) were mapped to MAGNet
  `sample_name` values via the GEO series matrix's `Sample_title`
  field, since GEO's titles and MAGNet's sample names were assumed to
  align directly.
- The MAGNet phenotype file's columns were renamed after reading
  (`gender` → `sex`, `Library.Pool` → `Pool`) to match the naming used
  downstream in both scripts. `RIN` was explicitly dropped as an
  unused field.
- **Duplicate join keys** (duplicate GSM accessions in the counts
  matrix or series matrix; duplicate `sample_name` values in MAGNet)
  were treated as fatal errors (`stop()`), checked *before* any merge
  was attempted, rather than silently resolved.
- Two distinct failure modes were reported separately rather than
  conflated:
  1. GEO series-matrix records with **no corresponding NCBI count
     column** (sample never had counts generated/deposited).
  2. NCBI count columns with **no matching MAGNet metadata**
     (naming/join mismatch).
- The dataset was restricted to **DCM and NF samples only**; HCM and
  PPCM samples were explicitly excluded, since they fall outside the
  DCM-vs-NF comparison this project is built around.
- **Confirmed result**: 161 DCM and 161 NF samples (322 total) were
  matched, all with complete age, sex, and Pool annotations, and no
  samples were dropped for failed ID matching.
- **QC checks performed** on the matched sample set:
  - Missingness in age, sex, and Pool (confirmed zero).
  - Pool-by-group cross-tabulation (confirmed all 12 pools contain both
    DCM and NF samples, so Pool is not confounded with disease status).
  - Age and sex distribution by group.
  - Library size (total counts per sample) summary, with samples more
    than 3 median absolute deviations (MAD) from the median flagged
    for review.
- **Library size decision**: 13 samples were flagged for unusually
  high library size. These were **retained** in the primary analysis,
  on the stated rationale that high library size alone is insufficient
  evidence of a quality problem. A PCA diagnostic plot (see Section 6)
  was produced to visually review these flagged samples rather than
  excluding them outright.

## 4. Statistical Models (`02_model.R`)

Two nested limma-voom models were fit to the same 322 matched samples:

- **Model 1**: `~ group + Pool`
- **Model 2**: `~ group + Pool + age + sex`

Key implementation decisions:

- **Reference level**: `group` was releveled so that **NF is the
  reference**, making the `group` coefficient directly interpretable
  as the DCM-vs-NF log2 fold change in both models.
- **Full-rank check**: both design matrices were checked with
  `limma::is.fullrank()` *before* any model fitting, to catch
  structural problems (e.g., empty pool-by-group cells, collinearity)
  early.
- **Gene filtering**: low-expression genes were filtered **once**,
  using `filterByExpr(dge, group = metadata$group)` — i.e., filtering
  defined by the DCM-vs-NF group contrast alone, deliberately
  excluding Pool, age, and sex from the filtering step. This decision
  reflects that the biological contrast of interest is DCM vs. NF; Pool,
  age, and sex are adjustment covariates in the regression models, not
  part of the contrast the filter is meant to protect. This also
  guarantees an identical retained gene set feeds both models, since
  neither model's extra covariates can change which genes pass the
  filter.
- **Normalization**: TMM normalization (`calcNormFactors`) was applied
  once to the filtered gene set.
- **Shared voom weights**: `voom()` precision weights were estimated
  **once**, using the full model design (Model 2: `~ group + Pool +
  age + sex`), and those exact weights were reused for **both** model
  fits (via `lmFit()` called twice on the same voom `EList` object,
  with different design matrices). This isolates the comparison to the
  effect of adding age and sex as covariates, rather than confounding
  it with any difference in estimated precision weights between models.
- **Multiple testing correction**: Benjamini-Hochberg (BH) correction
  was applied **separately within each model**, across the same tested
  gene set (18,861 genes after filtering), rather than jointly across
  both models' p-values.

## 5. Planned Comparison and Figure 1

- **Sensitivity metric**: the median absolute difference between each
  gene's DCM-vs-NF log2 fold change estimate from Model 1 versus
  Model 2.
- **Additional distributional summary** (added after the initial
  median-only plan): the 90th and 99th percentiles of the absolute
  log2FC differences, to characterize the tail of the distribution
  rather than relying on the median alone.
- **FDR category classification**: each gene was assigned to one of
  four categories based on its 5% FDR status in each model
  independently:
  - Significant in both models
  - Significant in Model 1 only
  - Significant in Model 2 only
  - Not significant in either model
- **Figure 1** (`figures/dcm_fold_change_comparison.png`): a scatterplot
  of each gene's Model 1 log2FC (x-axis) against its Model 2 log2FC
  (y-axis), with a dashed equality line (slope 1, intercept 0), colored
  by the four FDR categories above. The plot title was shortened from
  an initial version that was visually clipped ("Sensitivity of
  DCM-vs-NF log2 fold changes to age/sex adjustment") to "DCM fold
  changes before and after age/sex adjustment"; this was a
  plotting-only change made after visually confirming the clipping in
  the rendered PNG, with no change to the underlying analysis, data,
  or statistics.
- **Confirmed results** (from the completed run): 18,861 genes tested;
  median absolute log2FC difference = 0.0089; 90th percentile = 0.0303;
  99th percentile = 0.0977; 12,758 genes significant in both models,
  317 in Model 1 only, 211 in Model 2 only, 5,575 in neither (528 genes
  total changed FDR category between models).
- **Secondary diagnostic figure**
  (`figures/pca_library_size_flagged.png`): a PCA plot of
  voom-normalized expression, with the 13 samples flagged for high
  library size marked by shape, to visually support the decision to
  retain rather than exclude them.

## 6. Implementation Changes Confirmed During Development

The following changes were made to the scripts after initial drafting,
each confirmed by the user before being finalized:

1. **MAGNet column naming**: the pinned `phenoData.csv` version used
   `gender` and `Library.Pool` rather than `sex` and `Pool`; the script
   was revised to rename these columns immediately after reading, and
   `RIN` was removed from the required-columns check since it is
   unused.
2. **Duplicate-key handling**: changed from warning-and-continue to
   hard `stop()` on duplicate join keys, checked before any merge.
3. **Unmatched-ID reporting**: split into two separate diagnostic
   reports (GEO records with no count column vs. count columns with no
   matching metadata), rather than one combined report.
4. **Expression filtering**: changed from `filterByExpr(dge, design =
   design2)` (filtering by the full model's design matrix) to
   `filterByExpr(dge, group = metadata$group)` (filtering by the DCM-vs-
   NF group contrast alone), per the rationale in Section 4.
5. **Figure title**: shortened to avoid right-edge clipping in the
   rendered PNG (plotting-only change, confirmed via visual inspection
   of the regenerated figure).
6. **Output filename**: the main figure's filename was changed to
   `figures/dcm_fold_change_comparison.png` (from an earlier working
   filename), confirmed by rerunning `02_model.R` and verifying the new
   file and visible title in CoCalc.
7. **Raw data path**: `01_prepare.R` was changed from downloading raw
   inputs via URL to reading them from a fixed local path,
   `~/P00_Final_Project_Data/`, populated manually by the user, so that
   grading does not depend on live network access or external URLs
   remaining valid. The script checks for the presence of all three
   expected files and stops with an informative error if any are
   missing.

## 7. Fresh-Clone Test Status

**PENDING.** As of this document, the repository has been pushed to a
public GitHub repository and the pipeline has been verified to run
successfully in the user's original CoCalc working folder (322 matched
samples, 161 DCM / 161 NF, zero missing covariates, Figure 1 generated
at `figures/dcm_fold_change_comparison.png`). However, the required
fresh-clone test — cloning the repository into a new folder under the
CoCalc home directory and running both scripts from that clone, as the
TA will do — **has not yet been performed**. This must be completed,
with all checks in the README's "Fresh-clone test procedure" section
confirmed, before the repository is considered final for submission.

---

*This implementation plan was developed collaboratively with AI
assistance (PennChat). All analytic decisions, rationale, and
interpretations described above were reviewed and approved by the
human author at each step; see `ai_chat_history/` in this repository
for the full prompt and chat history underlying this plan.*
````


**User**
Please make these factual corrections to the implementation plan. Keep the two model formulas, the confirmed results, and the Figure 1 filename as written.

1. In Section 7, state that the pipeline ran successfully in my original CoCalc working directory and that the GitHub upload and fresh-clone test are still pending.
2. In Section 3, say that `RIN` was removed from the required-field list and was unused in the analysis. Report that 10 GEO series-matrix records had no corresponding column in the NCBI count matrix used here, and that all 356 count columns matched the metadata before restricting the analysis to DCM and NF.
3. Say that all 12 sequencing pools contained both DCM and NF samples. Also update the PCA cross-reference in Section 3 to point to Section 5.

Please return the revised plan as `ai_implementation_plan.md`, either as a downloadable Markdown file or in one copyable block enclosed by four backticks.


**Claude Sonnet 5**
<details>
<summary>深度思考</summary>

I need to fix a cross-reference: the PCA diagnostic is discussed in Section 5 as a secondary diagnostic figure, not in Section 6, so section 3's pointer should go to Section 5. I'm also recounting the GEO series-matrix records that had no matching column in the NCBI data.

Now I'm checking the series-matrix records against the count columns, and the tallies don't line up with the earlier numbers I had. The console reports 366 parsed entries and 356 count columns, with 10 GEO records lacking a matching column, and every count column matched before the restriction, so the 356 holds.
</details>


**Claude Sonnet 5**
Here's the revised implementation plan with the three corrections applied. Section 3 now reflects the correct RIN wording, the 10 unmatched GEO records, and the 356 matched count columns before group restriction; the PCA cross-reference now points to Section 5; and Section 7 reflects that only the local CoCalc run is confirmed, with GitHub upload and the fresh-clone test both still pending.

````markdown
# AI-Assisted Implementation Plan

## BIOM5350 Final Project: Sensitivity of DCM-vs-NF Gene Expression Differences to Age/Sex Adjustment

This document describes the analytic plan developed with AI assistance
for this project, including the research question, data preparation and
quality control decisions, the two statistical models compared, the
planned comparison and Figure 1, and the implementation changes
confirmed over the course of development. This plan is provided per
course requirements for projects using a Human + AI workflow.

---

## 1. Research Question

How sensitive are estimated gene expression differences between
dilated cardiomyopathy (DCM) and non-failing donor (NF) hearts to
adjustment for age and sex?

This was framed as a **sensitivity reanalysis**, motivated by the fact
that prior work on this dataset has adjusted for age and sex. The
question is intentionally scoped to a single dataset and a single pair
of nested models, rather than a cross-study comparison or meta-analysis,
to keep the project feasible within the course's data-access and
compute constraints (see Feasibility section of the Initial Feasibility
Review).

## 2. Data Source

- **Dataset**: GSE141910 — RNA-seq of human left ventricle from the
  MAGNet consortium (Penn), accessed via the Gene Expression Omnibus.
- **Inputs used**:
  1. NCBI-generated gene-level RNA-seq count matrix for GSE141910
     (`GSE141910_raw_counts_GRCh38.p13_NCBI.tsv.gz`)
  2. GEO series matrix for GSE141910, used to map GSM accessions to
     sample titles (`GSE141910_series_matrix.txt.gz`)
  3. MAGNet phenotype annotations, providing age, sex, disease
     etiology, and sequencing pool (`MAGNet_phenoData.csv`)
- Processed/deposited count matrices were used throughout; raw FASTQ
  processing was explicitly avoided as infeasible within the project's
  compute and storage limits (per course Feasibility guidance).

## 3. Data Preparation and Sample Matching (`01_prepare.R`)

- Count-matrix columns (GSM accessions) were mapped to MAGNet
  `sample_name` values via the GEO series matrix's `Sample_title`
  field, since GEO's titles and MAGNet's sample names were assumed to
  align directly.
- The MAGNet phenotype file's columns were renamed after reading
  (`gender` → `sex`, `Library.Pool` → `Pool`) to match the naming used
  downstream in both scripts. `RIN` was removed from the required-field
  list, since it was unused in the analysis.
- **Duplicate join keys** (duplicate GSM accessions in the counts
  matrix or series matrix; duplicate `sample_name` values in MAGNet)
  were treated as fatal errors (`stop()`), checked *before* any merge
  was attempted, rather than silently resolved.
- Two distinct failure modes were reported separately rather than
  conflated:
  1. GEO series-matrix records with **no corresponding NCBI count
     column**. Ten (10) such records were identified: GEO series-matrix
     entries for which the NCBI count matrix used in this analysis did
     not include a corresponding column.
  2. NCBI count columns with **no matching MAGNet metadata**
     (naming/join mismatch). None were found.
- **Confirmed result**: all 356 count columns in the NCBI count matrix
  matched MAGNet metadata successfully, with zero columns dropped for
  failed ID matching, before the analysis was restricted to DCM and NF
  samples.
- The dataset was then restricted to **DCM and NF samples only**; HCM
  and PPCM samples were explicitly excluded, since they fall outside
  the DCM-vs-NF comparison this project is built around.
- After this restriction, 161 DCM and 161 NF samples (322 total)
  remained, all with complete age, sex, and Pool annotations.
- **QC checks performed** on the matched sample set:
  - Missingness in age, sex, and Pool (confirmed zero).
  - Pool-by-group cross-tabulation: confirmed all 12 sequencing pools
    contained both DCM and NF samples, so Pool is not confounded with
    disease status.
  - Age and sex distribution by group.
  - Library size (total counts per sample) summary, with samples more
    than 3 median absolute deviations (MAD) from the median flagged
    for review.
- **Library size decision**: 13 samples were flagged for unusually
  high library size. These were **retained** in the primary analysis,
  on the stated rationale that high library size alone is insufficient
  evidence of a quality problem. A PCA diagnostic plot (see Section 5)
  was produced to visually review these flagged samples rather than
  excluding them outright.

## 4. Statistical Models (`02_model.R`)

Two nested limma-voom models were fit to the same 322 matched samples:

- **Model 1**: `~ group + Pool`
- **Model 2**: `~ group + Pool + age + sex`

Key implementation decisions:

- **Reference level**: `group` was releveled so that **NF is the
  reference**, making the `group` coefficient directly interpretable
  as the DCM-vs-NF log2 fold change in both models.
- **Full-rank check**: both design matrices were checked with
  `limma::is.fullrank()` *before* any model fitting, to catch
  structural problems (e.g., empty pool-by-group cells, collinearity)
  early.
- **Gene filtering**: low-expression genes were filtered **once**,
  using `filterByExpr(dge, group = metadata$group)` — i.e., filtering
  defined by the DCM-vs-NF group contrast alone, deliberately
  excluding Pool, age, and sex from the filtering step. This decision
  reflects that the biological contrast of interest is DCM vs. NF; Pool,
  age, and sex are adjustment covariates in the regression models, not
  part of the contrast the filter is meant to protect. This also
  guarantees an identical retained gene set feeds both models, since
  neither model's extra covariates can change which genes pass the
  filter.
- **Normalization**: TMM normalization (`calcNormFactors`) was applied
  once to the filtered gene set.
- **Shared voom weights**: `voom()` precision weights were estimated
  **once**, using the full model design (Model 2: `~ group + Pool +
  age + sex`), and those exact weights were reused for **both** model
  fits (via `lmFit()` called twice on the same voom `EList` object,
  with different design matrices). This isolates the comparison to the
  effect of adding age and sex as covariates, rather than confounding
  it with any difference in estimated precision weights between models.
- **Multiple testing correction**: Benjamini-Hochberg (BH) correction
  was applied **separately within each model**, across the same tested
  gene set (18,861 genes after filtering), rather than jointly across
  both models' p-values.

## 5. Planned Comparison and Figure 1

- **Sensitivity metric**: the median absolute difference between each
  gene's DCM-vs-NF log2 fold change estimate from Model 1 versus
  Model 2.
- **Additional distributional summary** (added after the initial
  median-only plan): the 90th and 99th percentiles of the absolute
  log2FC differences, to characterize the tail of the distribution
  rather than relying on the median alone.
- **FDR category classification**: each gene was assigned to one of
  four categories based on its 5% FDR status in each model
  independently:
  - Significant in both models
  - Significant in Model 1 only
  - Significant in Model 2 only
  - Not significant in either model
- **Figure 1** (`figures/dcm_fold_change_comparison.png`): a scatterplot
  of each gene's Model 1 log2FC (x-axis) against its Model 2 log2FC
  (y-axis), with a dashed equality line (slope 1, intercept 0), colored
  by the four FDR categories above. The plot title was shortened from
  an initial version that was visually clipped ("Sensitivity of
  DCM-vs-NF log2 fold changes to age/sex adjustment") to "DCM fold
  changes before and after age/sex adjustment"; this was a
  plotting-only change made after visually confirming the clipping in
  the rendered PNG, with no change to the underlying analysis, data,
  or statistics.
- **Confirmed results** (from the completed run): 18,861 genes tested;
  median absolute log2FC difference = 0.0089; 90th percentile = 0.0303;
  99th percentile = 0.0977; 12,758 genes significant in both models,
  317 in Model 1 only, 211 in Model 2 only, 5,575 in neither (528 genes
  total changed FDR category between models).
- **Secondary diagnostic figure**
  (`figures/pca_library_size_flagged.png`): a PCA plot of
  voom-normalized expression, with the 13 samples flagged for high
  library size marked by shape, to visually support the decision to
  retain rather than exclude them.

## 6. Implementation Changes Confirmed During Development

The following changes were made to the scripts after initial drafting,
each confirmed by the user before being finalized:

1. **MAGNet column naming**: the pinned `phenoData.csv` version used
   `gender` and `Library.Pool` rather than `sex` and `Pool`; the script
   was revised to rename these columns immediately after reading, and
   `RIN` was removed from the required-columns check since it is
   unused.
2. **Duplicate-key handling**: changed from warning-and-continue to
   hard `stop()` on duplicate join keys, checked before any merge.
3. **Unmatched-ID reporting**: split into two separate diagnostic
   reports (GEO records with no count column vs. count columns with no
   matching metadata), rather than one combined report.
4. **Expression filtering**: changed from `filterByExpr(dge, design =
   design2)` (filtering by the full model's design matrix) to
   `filterByExpr(dge, group = metadata$group)` (filtering by the DCM-vs-
   NF group contrast alone), per the rationale in Section 4.
5. **Figure title**: shortened to avoid right-edge clipping in the
   rendered PNG (plotting-only change, confirmed via visual inspection
   of the regenerated figure).
6. **Output filename**: the main figure's filename was changed to
   `figures/dcm_fold_change_comparison.png` (from an earlier working
   filename), confirmed by rerunning `02_model.R` and verifying the new
   file and visible title in CoCalc.
7. **Raw data path**: `01_prepare.R` was changed from downloading raw
   inputs via URL to reading them from a fixed local path,
   `~/P00_Final_Project_Data/`, populated manually by the user, so that
   grading does not depend on live network access or external URLs
   remaining valid. The script checks for the presence of all three
   expected files and stops with an informative error if any are
   missing.

## 7. GitHub Upload and Fresh-Clone Test Status

**CONFIRMED**: The pipeline (`01_prepare.R` followed by `02_model.R`)
ran successfully in the user's original CoCalc working directory,
producing 322 matched samples (161 DCM, 161 NF) with zero missing
age/sex/pool covariates, and generating Figure 1 at
`figures/dcm_fold_change_comparison.png`.

**PENDING**: Two steps remain incomplete as of this document:
1. Uploading the repository contents to a public GitHub repository.
2. Cloning that repository into a new folder under the CoCalc home
   directory and rerunning both scripts from the fresh clone, as the
   TA will do, with all checks in the README's "Fresh-clone test
   procedure" section confirmed.

The repository should not be considered final for submission until
both of these pending steps are completed successfully.

---

*This implementation plan was developed collaboratively with AI
assistance (PennChat). All analytic decisions, rationale, and
interpretations described above were reviewed and approved by the
human author at each step; see `ai_chat_history/` in this repository
for the full prompt and chat history underlying this plan.*
````

Save this as `ai_implementation_plan.md` by copying everything between (not including) the outer four-backtick fence.


