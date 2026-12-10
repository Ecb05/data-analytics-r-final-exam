# Data Analytics Lab - R Final External Exam

A single exam-preparation workspace for the 14 R lab programs in the supplied PDFs. Each program has its own folder with runnable `.R` code and a README explaining the aim, concepts, libraries, RStudio setup, execution steps, and likely viva points.

## Programs at a glance

| No. | Program | Main concepts | Extra packages |
|---:|---|---|---|
| 1 | Numerical operations from user input | `readline`, vectors, type conversion, max/min/mean/sum/sqrt/round | None |
| 2 | Data import/export: CSV, Excel, TXT | data frames, import/export, file paths | `readr`, `readxl` |
| 3 | Matrix operations using vector input | matrices, indexing, addition, subtraction, multiplication, inverse, transpose | None |
| 4 | Statistical operations | mean, median, mode, standard deviation | None |
| 5 | Data preprocessing | missing values, `is.na`, `na.omit`, min-max normalization | None |
| 6 | PCA on house data | scaling, dimensionality reduction, principal components, scree plot, biplot | None (base R) |
| 7 | Simple linear regression | `lm`, formula syntax, coefficients, prediction, regression line | `ggplot2` |
| 8 | K-means clustering on Iris | unsupervised learning, centroids, clusters, `set.seed`, visualization | `ggplot2` |
| 9 | Web scraping, APIs, data connectors | HTML parsing, HTTP GET, JSON, SQLite, SQL, `dplyr` | `rvest`, `httr`, `DBI`, `RSQLite`, `dplyr`, `dbplyr`, `readxl` |
| 10 | Association analysis | Apriori, support, confidence, lift, rule inspection, visualization | `arules`, `arulesViz` |
| 11 | Recommendation system | user-based collaborative filtering, predictions, train/test evaluation | `recommenderlab`, `Matrix` |
| 12 | Time-series model and accuracy | `ts`, train/test split, ARIMA, forecast, accuracy metrics | `forecast`, `tseries` |
| 13 | Geographical data visualization | map polygons, coordinates, joins, choropleth maps | `ggplot2`, `maps`, `dplyr` |
| 14 | Text mining and word cloud | corpus, cleaning, stop words, stemming, document-term matrix, word frequency | `tm`, `wordcloud`, `RColorBrewer`, `SnowballC` |

## Quick start

1. Install **R** and **RStudio Desktop**.
2. Download or clone this repository.
3. Open `data-analytics-r-final-exam.Rproj` in RStudio (or open the folder as a project).
4. Open the relevant `programs/NN-.../program.R` file.
5. Read that folder's `README.md` first. Run package installation commands once, then run the script with **Source** or **Ctrl+Shift+Enter**.
6. For Program 1 and Program 3, use the **Console** when prompted because they require interactive input. For Program 2, place your files in `data/` or use the file picker described in its README.

## Important study notes

- Programs 1-8 and 13-14 are written to be self-contained using the sample data shown in the lab PDFs.
- Program 2 includes import and export examples. Its source PDF uses Windows-specific sample paths; this repository replaces them with relative paths and a file-picker fallback.
- Program 9 contains five sub-experiments: web scraping, public API access, SQLite with DBI, `dplyr`/`dbplyr` database access, and Excel import. Internet access is required for its first two sections.
- Program 10's PDF describes Apriori rule mining over `Groceries`; the built-in `Groceries` data is supplied by `arules`.
- Program 11 follows the PDF's MovieLense + user-based collaborative filtering approach. Package/data availability can vary by R version; read its README for setup and troubleshooting.
- The time-series exercise is Program 12 (the separate uploaded PDF), even though its PDF filename has no program number.
- Program 13 deliberately uses `maps` + `ggplot2` + `dplyr`, matching the corrected PDF. It does not require `sf` or `rnaturalearth`.
- The source PDFs are preserved in `source-pdfs/` for comparison with the runnable versions.

## Repository layout

```text
programs/
  01-numerical-operations/
  02-data-import-export/
  ...
  14-text-mining-word-cloud/
source-pdfs/       # original supplied lab PDFs
README.md          # this overview
INSTALL_PACKAGES.R # install all packages used by the programs
```

## Installing all packages at once

Open `INSTALL_PACKAGES.R` in RStudio and run it. Alternatively, install only the packages needed for the selected program as listed in its README.

## Exam workflow

For each program: (1) state the aim, (2) explain the concepts, (3) identify packages and functions, (4) run the code, (5) explain the output, and (6) answer the viva questions in the README.

> The explanations are study notes based on the supplied lab PDFs. Where code has been made more robust for repeatable execution, the README calls that out.
