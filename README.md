# Data Analytics Lab — R Final External Exam

A quick technical reference for all **14 R programs** in this repository. This README is an index of each program's purpose, required packages, main model/API, model/API inputs, and visualization functions. The details below are based on the `program.R` files in `programs/`.

> **Package note:** Base R functions (for example, `mean()`, `lm()`, `prcomp()`, `plot()`, and `read.table()`) do not require an additional CRAN package. Install only the packages listed for the relevant program.

## Program overview

| No. | Program title | Packages required | Main model / APIs used (and important inputs) | Visualization APIs |
|---:|---|---|---|---|
| 1 | Numerical operations from user input | Base R only | No ML model or external API. `readline(prompt)` accepts console input; `strsplit(x, split, fixed)` separates comma-delimited values; `as.numeric(x)` converts them. Calculations: `max(x)`, `min(x)`, `mean(x)`, `sum(x)`, `sqrt(x)`, `round(x, digits)`. | None |
| 2 | Data import/export — CSV, Excel and TXT | `readr`, `readxl` | `readr::read_csv(file, show_col_types)`: `file` is the CSV path; `show_col_types` controls column-type messages. `readxl::read_excel(path)`: `path` is the .xls/.xlsx path. Base `read.table(file, header, sep, stringsAsFactors)`: path, header-row flag, delimiter and text-to-factor behavior. `readr::write_csv(x, file)`: data frame and output path. | None |
| 3 | Matrix operations using user input | Base R only | No ML model or external API. `matrix(data, nrow, ncol)` constructs a matrix; `A + B` and `A - B` perform element-wise operations; `A %*% B` is matrix multiplication; `solve(A)` computes the inverse for a nonsingular square matrix; `t(A)` transposes; `det(A)` checks determinant. | None |
| 4 | Statistical operations — mean, median, mode and standard deviation | Base R only | No ML model or external API. `mean(x)`, `median(x)`, `table(x)` (frequency counts), and `sd(x)`. The program derives the statistical mode from the most frequent value in `table(x)`; R's `mode()` is a different function that reports storage type. | None |
| 5 | Data preprocessing — missing values and min–max normalization | Base R only | No ML model or external API. `is.na(x)` identifies missing values; `sum(is.na(data))` counts them; `na.omit(data)` removes rows containing missing values. The custom `min_max_norm(x)` maps each column to 0–1 using its minimum and range. | None |
| 6 | Principal Component Analysis (PCA) on house data | Base R only | **PCA:** `prcomp(x, center, scale.)`. `x` is the numeric data matrix/data frame; `center = TRUE` subtracts column means; `scale. = FALSE` controls variance scaling (the script standardizes first with `scale()`, then sets `scale. = FALSE`). Results: `summary(pca_result)`, `pca_result$rotation` (loadings), and `pca_result$x` (component scores). | `screeplot(x)` displays component variance; `biplot(x)` displays observations and variable loadings. |
| 7 | Simple linear regression | `ggplot2` | **Linear model:** `lm(formula, data)`. `formula` specifies response and predictors (here `Y ~ X`); `data` is the data frame containing them. **Prediction:** `predict(object, newdata)`; `object` is the fitted `lm` model and `newdata` contains predictor columns. `summary(model)` reports model statistics. | `ggplot(data, aes(x, y))` initializes the plot; `geom_point()` adds observations; `geom_smooth(method = "lm", se = FALSE)` adds the fitted regression line without a confidence band; `labs()` labels; `theme_minimal()` styles. |
| 8 | K-means clustering on the Iris dataset | `ggplot2`; `datasets` is a recommended/base R package | **K-means:** `kmeans(x, centers, nstart)`. `x` is the numeric feature matrix (four Iris measurements); `centers = 3` requests three clusters; `nstart = 20` runs 20 random initializations and retains the best solution. `set.seed(123)` makes initialization reproducible. | `ggplot()` with `aes(..., color = Cluster)`; `geom_point(size)` plots observations; `labs()` adds labels; `theme_minimal()` applies a theme. Two scatterplots compare sepal and petal measurements. |
| 9 | Web scraping, public APIs and data connectors | `rvest`, `httr`, `DBI`, `RSQLite`, `dplyr`, `dbplyr`, `readxl` | **Web scraping:** `read_html(x)` takes a URL or HTML source; `html_element(x, css)` selects one matching node; `html_elements(x, css)` selects all; `html_text2(x)` extracts text; `html_attr(x, name)` extracts an attribute. **HTTP API:** `GET(url, ...)` sends an HTTP GET request; `status_code(response)` reads status; `content(response, as, type)` controls response parsing (`as = "parsed"`, JSON content type). Example endpoint: JSONPlaceholder users. **SQLite:** `dbConnect(drv, ...)` opens a connection (`SQLite()` supplies the driver); `dbWriteTable(conn, name, value, overwrite)` writes a data frame; `dbGetQuery(conn, statement)` runs SQL. **dplyr/dbplyr:** `tbl(src, from)` references a database table; `collect(x)` brings query results into R. **Excel:** `read_excel(path)` imports a workbook. | None |
| 10 | Association rule mining using Apriori | `arules`, `arulesViz` | **Apriori:** `apriori(data, parameter)`. `data` is a transactions object (here `Groceries`); `parameter` is a list of mining thresholds: `support = 0.001` is the minimum fraction of transactions containing an itemset, and `confidence = 0.5` is the minimum conditional probability of the consequent given the antecedent. Rules are inspected/sorted by confidence or lift. | `arulesViz::plot(rules, method, control)`: `rules` is the association-rule object; `method = "grouped"` chooses grouped visualization; `control = list(k = 5)` sets the display grouping control. |
| 11 | Movie recommendation using user-based collaborative filtering | `recommenderlab`, `Matrix` | **Recommender:** `Recommender(data, method)`. `data` is a rating matrix (training users × movies); `method = "UBCF"` selects user-based collaborative filtering. **Recommendation prediction:** `predict(object, newdata, n)`; `object` is the fitted recommender; `newdata` contains users for whom recommendations are requested; `n = 10` requests up to ten recommendations per user. **Evaluation:** `calcPredictionAccuracy(prediction, data)` compares predictions with held-out ratings. | None in the current script |
| 12 | Time-series forecasting and accuracy evaluation (ARIMA) | `forecast`, `tseries` | **Automatic ARIMA:** `auto.arima(y)`, where `y` is the training time series; it selects ARIMA orders automatically. **Forecast:** `forecast(object, h)`; `object` is the fitted ARIMA model and `h` is the number of future periods (here the 12-month test horizon). **Accuracy:** `accuracy(f, x)`; `f` is the forecast and `x` is the actual test series. | Base `plot()` plots the series/forecast; `lines(x)` overlays forecast values; `legend(x, legend, col, lty, lwd)` adds the actual-versus-forecast key. |
| 13 | Geographical data visualization | `ggplot2`, `maps`, `dplyr` | No statistical/ML model or external API. `maps::map_data(map)` converts built-in map boundaries (e.g. `"world"`, `"state"`) to a data frame; `dplyr::left_join(x, y, by)` joins state values to map polygons using the `region` key. | `ggplot()`; `geom_polygon()` draws country/state shapes; `geom_point()` adds coordinate points; `geom_text()` labels locations; `coord_fixed(ratio)` preserves map proportions; `scale_fill_gradient(low, high, na.value, name)` colors choropleth values; `theme_minimal()`; `labs()`. |
| 14 | Text mining and word-cloud visualization | `tm`, `wordcloud`, `RColorBrewer`, `SnowballC` | No predictive model or external API. Text-mining pipeline: `Corpus(VectorSource(x))` creates a corpus; `tm_map(x, FUN)` transforms documents; `DocumentTermMatrix(x)` creates document-term counts; `colSums(m)` computes term frequencies across documents. Preprocessing functions include `tolower`, `removePunctuation`, `removeNumbers`, `removeWords`, `stopwords`, `stripWhitespace`, and `stemDocument`. | **Word cloud:** `wordcloud(words, freq, min.freq, scale, colors, random.order, rot.per)`. Definitions are listed below. |

## Model/API parameter reference

The following expands the input parameters of the model-building and prediction APIs used in the scripts.

### 1. PCA — `prcomp()` (Program 6)

```r
prcomp(x, center = TRUE, scale. = FALSE)
```

- `x`: numeric matrix or data frame; rows are observations and columns are variables.
- `center`: if `TRUE`, subtracts each variable's mean before PCA.
- `scale.`: if `TRUE`, divides centered columns by their standard deviations. In this repository, the data is already standardized using `scale()`, so `scale. = FALSE`.

### 2. Linear regression — `lm()` and `predict()` (Program 7)

```r
lm(formula, data)
predict(object, newdata)
```

- `formula`: model relationship. `Y ~ X` means predict response `Y` from predictor `X`.
- `data`: data frame containing the formula variables.
- `object`: fitted model returned by `lm()`.
- `newdata`: data frame containing predictor columns for the rows to predict.

### 3. K-means — `kmeans()` (Program 8)

```r
kmeans(x, centers, nstart)
```

- `x`: numeric matrix/data frame of observations; each row is an observation and each column is a feature.
- `centers`: number of clusters (or initial center matrix). This program uses `3`.
- `nstart`: number of random initial configurations to try. This program uses `20`; a larger value can reduce sensitivity to a poor random start.
- `set.seed(123)` is not a `kmeans()` parameter; it fixes the random-number sequence for reproducibility.

### 4. Apriori — `apriori()` (Program 10)

```r
apriori(data, parameter = list(support = 0.001, confidence = 0.5))
```

- `data`: transaction data, where each transaction contains a set of items.
- `parameter`: list of mining constraints.
- `support`: minimum proportion of transactions that must contain an itemset/rule.
- `confidence`: minimum conditional probability that the consequent occurs when the antecedent occurs.
- **Lift** is used to rank/filter discovered rules in the script; it is not one of the two thresholds passed in this `parameter` list.

### 5. Collaborative filtering — `Recommender()` and `predict()` (Program 11)

```r
Recommender(data, method = "UBCF")
predict(object, newdata, n = 10)
```

- `data`: training rating matrix supplied to the recommender.
- `method`: recommendation algorithm. `"UBCF"` means user-based collaborative filtering: users with similar rating patterns help identify items to recommend.
- `object`: fitted recommender returned by `Recommender()`.
- `newdata`: test users/rating rows for which recommendations are generated.
- `n`: maximum number of recommendations requested per user; the script asks for `10`.

### 6. ARIMA — `auto.arima()`, `forecast()`, `accuracy()` (Program 12)

```r
auto.arima(y)
forecast(object, h)
accuracy(f, x)
```

- `y`: training time-series object. `auto.arima()` searches for a suitable ARIMA specification.
- `object`: fitted time-series model returned by `auto.arima()`.
- `h`: forecast horizon, i.e. number of future time periods. Here it equals the length of the 12-month test set.
- `f`: forecast object returned by `forecast()`.
- `x`: actual observed test series used to calculate accuracy measures.

## Visualization API parameter reference

| Visualization API | Parameters used / meaning |
|---|---|
| `screeplot(x)` | `x` is the PCA result; displays variance explained by each principal component. |
| `biplot(x)` | `x` is the PCA result; displays observation scores and variable loading directions. |
| `ggplot(data, aes(x, y, ...))` | `data` is the data frame; `aes()` maps columns to visual properties such as x, y, fill and color. |
| `geom_point(size)` | Adds points; `size` controls point size. |
| `geom_smooth(method, se)` | `method = "lm"` fits a linear model; `se = FALSE` hides the confidence interval. |
| `geom_polygon(fill, color)` | Draws map polygons; `fill` controls interior color and `color` controls outlines. |
| `geom_text(aes(label), nudge_y)` | Draws labels from a data column; `nudge_y` offsets labels vertically. |
| `coord_fixed(ratio)` | Fixes the x/y aspect ratio; the map scripts use `1.3`. |
| `scale_fill_gradient(low, high, na.value, name)` | Maps numeric values to a color gradient; sets low/high colors, missing-value color and legend title. |
| `plot(rules, method, control)` | `rules` is the association-rule set; `method = "grouped"` selects grouped plotting; `control` passes plot-specific settings such as `k = 5`. |
| `wordcloud(words, freq, min.freq, scale, colors, random.order, rot.per)` | `words`: terms to draw; `freq`: corresponding frequencies; `min.freq`: omit terms below this count; `scale`: largest/smallest text sizes; `colors`: palette; `random.order`: random placement order; `rot.per`: proportion of words drawn vertically. |

## Package installation

Install the packages once in R or RStudio:

```r
install.packages(c(
  "readr", "readxl",
  "ggplot2",
  "rvest", "httr", "DBI", "RSQLite", "dplyr", "dbplyr",
  "arules", "arulesViz",
  "recommenderlab", "Matrix",
  "forecast", "tseries",
  "maps",
  "tm", "wordcloud", "RColorBrewer", "SnowballC"
))
```

Or run the repository's `INSTALL_PACKAGES.R` script. Some packages may install dependencies automatically. Programs 2 and 9 use `file.choose()` to open file pickers; Program 9 also needs an internet connection for the website and public API examples.

## Run a program

1. Clone the repository and open `data-analytics-r-final-exam.Rproj` in RStudio.
2. Open `programs/NN-program-name/program.R`.
3. Install the packages listed for that program if they are not already installed.
4. Run the script. Programs 1 and 3 require console input; Programs 2 and 9 prompt you to select files.
5. Read the program-specific README for the aim, concepts, execution notes and viva preparation.

## Repository structure

```text
programs/
  01-numerical-operations/
  02-data-import-export/
  ...
  14-text-mining-word-cloud/
source-pdfs/                 # supplied source PDFs
INSTALL_PACKAGES.R
PROGRAM_INDEX.md
README.md                    # this file
```

## Notes

- The repository's `.R` files are the runnable versions. This overview describes the APIs actually called by those files, not every function that could be used for the same topic.
- Programs 1–6 use base R for their calculations/models; no external ML service or API key is required.
- Program 9 demonstrates three different data-access patterns: HTML scraping, an HTTP JSON API, and a local SQLite database connector.
- Program 11's recommender is a user-based collaborative-filtering model, not a remote recommendation API.
- Program 12 uses the built-in `AirPassengers` dataset and fits its model on the training period before forecasting the held-out period.
