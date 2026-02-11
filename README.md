# Clinical Trial Analysis

R-based analysis pipeline for a simulated diabetes RCT with two treatment arms.

## Setup

```r
setwd("clinical_trial_analysis")
source("requirements.R")
```

## Workflow

| Script             | Description                                                                   |
| ------------------ | ----------------------------------------------------------------------------- |
| `01_simulation.R`  | Simulates RCT (n=240), saves `trial_data.rds` and `trial_data.csv`            |
| `02_eda.R`         | Exploratory analysis and figures (distributions, outliers, group comparisons) |
| `03_assumptions.R` | Normality, homogeneity of variance, independence checks                       |
| `04_anova.R`       | Two-way ANOVA, post-hoc (Holm), Cohen's d, partial η²                         |
| `05_regression.R`  | Multivariable regression and clinical interpretation                          |

```r
source("run_all.R")
```

## Outcomes

- **Primary:** ΔHbA1c (%). Glycemic endpoint; 0.5–1% reduction is clinically meaningful.
- **Secondary:** Weight change (kg). Relevant for cardiometabolic risk.

## Outputs

- `trial_data.rds`, `trial_data.csv` – dataset
- `fig_*.png`, `fig_assumptions.pdf` – visualizations

---
