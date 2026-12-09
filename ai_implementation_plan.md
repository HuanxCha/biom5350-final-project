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
  were treated as fatal errors (`stop()`), checked _before_ any merge
  was attempted, rather than silently resolved.
- Two distinct failure modes were reported separately rather than
  conflated:
  1. GEO series-matrix records with **no corresponding NCBI count**
     **column**. Ten (10) such records were identified: GEO series-matrix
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
  - Pool-by-group cross-tabulation confirmed that all 12 sequencing pools contained both DCM and NF samples.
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
