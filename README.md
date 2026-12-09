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
