# Program 4 - Statistical operations

## Aim
Calculate the mean, median, mode, and standard deviation of a sample numeric vector.

## Concepts involved
- **Mean:** arithmetic average, calculated by `mean(x)`.
- **Median:** middle value after sorting; for an even number of values, the average of the two middle values, calculated by `median(x)`.
- **Mode:** most frequently occurring value. In R, `mode(x)` returns the data storage mode (for example, `numeric`), not the statistical mode. The supplied lab PDF therefore uses `names(sort(table(data)))[1]` to find a most frequent value.
- **Standard deviation:** measures spread around the mean; `sd(x)` in R uses the sample standard deviation (denominator n - 1).
- **Frequency table:** `table(x)` counts occurrences.

## Libraries and installation
No additional packages are required; all functions are from base R.

## RStudio steps
1. Open the project and this folder's `program.R`.
2. Click **Source**.
3. Read the printed input vector and statistics in the Console.
4. To experiment, change the values in `data <- c(...)` and run again.

## Function reference
`mean()`, `median()`, and `sd()` calculate the statistics directly. `table()` returns counts; `sort(..., decreasing=TRUE)` puts the most frequent values first; `names(...)[1]` extracts the corresponding value.

**Tie note:** if two or more values occur equally often, this simple expression returns the first tied value in the sorted table. A dataset can have more than one mode.

## Viva practice
1. Define mean, median and mode.
2. What does standard deviation indicate? The dispersion of data values around their mean.
3. Why is `sd()` not the same as variance? Standard deviation is the square root of variance.
4. Why not use `mode(data)` for statistical mode? In R, `mode()` describes the object's storage type.
5. What does `table()` return? A frequency count for each distinct value.
