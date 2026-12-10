# Program 5 - Data preprocessing: missing values and min-max normalization

## Aim
Detect and remove missing observations, then scale numeric columns using min-max normalization.

## Concepts involved
- **Missing value:** represented by `NA` in R.
- **Detection:** `is.na()` returns TRUE for missing entries; `sum(is.na(df))` counts them across a data frame.
- **Row removal:** `na.omit()` returns the data with rows containing missing values removed.
- **Normalization:** transforms values to a common 0-to-1 range using `(x - min(x)) / (max(x) - min(x))`.
- **Apply by column:** `lapply()` applies a function to each column; `as.data.frame()` converts the returned list to a data frame.

## Libraries and installation
No extra packages are required; this exercise uses base R.

## RStudio steps
1. Open the project and `program.R`.
2. Click **Source**.
3. The Console displays the original data, number of missing values, cleaned data, and normalized data.
4. Try inserting `NA` into a different column or changing the numeric range, then run again.

## Important explanation
`na.omit()` removes an entire row if any column in that row contains `NA`. This can reduce the dataset substantially. Min-max normalization is performed column-by-column, so each column is scaled using its own minimum and maximum. The normalized values are between 0 and 1, assuming the input column has at least two distinct finite values.

## Viva practice
1. How is a missing value represented in R? `NA`.
2. Difference between `is.na()` and `na.omit()`? The first detects missing entries; the second removes rows that contain them.
3. State the min-max formula: `(x - min(x)) / (max(x) - min(x))`.
4. Why normalize data? To put features measured on different scales onto a common scale.
5. What happens if a column is constant? Its maximum equals minimum, so the denominator is zero; this implementation returns zeros for that column.
