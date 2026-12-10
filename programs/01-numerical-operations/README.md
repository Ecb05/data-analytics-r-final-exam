# Program 1 - Numerical operations from user input

## Aim
Accept a comma-separated list of numbers from the user and calculate maximum, minimum, average, sum, square root of the sum, and the rounded average.

## Concepts involved
- **Input:** `readline()` accepts a line of text from the R Console.
- **String splitting:** `strsplit()` separates the comma-delimited values.
- **Vector:** the parsed values are stored as one numeric vector.
- **Type conversion:** `as.numeric()` converts character values to numbers.
- **Descriptive/calculation functions:** `max()`, `min()`, `mean()`, `sum()`, `sqrt()`, and `round()`.
- **Validation:** `trimws()`, `anyNA()`, and `stop()` help reject malformed input.

## Libraries and installation
No additional packages are required. All functions are from base R.

## RStudio steps
1. Open the repository's `.Rproj` file in RStudio.
2. Open `program.R` from this folder.
3. Run the complete script using **Source** (or `Ctrl+Shift+Enter`).
4. When prompted, type values in the **Console**, separated by commas, for example `45,33,23,78,88`, then press Enter.
5. Read the calculated results in the Console.

**Important:** Run this script in the Console using Source. `readline()` needs an interactive Console; running in a non-interactive job may not prompt correctly.

## Code flow
1. Read one line of comma-separated text.
2. Split the text at commas and remove surrounding spaces.
3. Convert the pieces into a numeric vector.
4. Validate that conversion succeeded.
5. Apply the requested arithmetic functions and print results.

## Functions to remember
| Function | Purpose |
|---|---|
| `readline()` | Reads user input as text |
| `strsplit(x, ",")` | Splits a string into pieces |
| `as.numeric()` | Converts values to numeric type |
| `max()` / `min()` | Finds largest / smallest element |
| `mean()` | Calculates arithmetic average |
| `sum()` | Adds all elements |
| `sqrt()` | Calculates square root |
| `round(x, 2)` | Rounds to two decimal places |

## Viva practice
1. What is a vector in R? A one-dimensional collection of elements of the same basic type.
2. Why do we use `as.numeric()`? `readline()` returns character text, so the tokens must be converted before arithmetic.
3. What does `strsplit()` return? A list; `[[1]]` extracts the vector of split pieces from the first element.
4. What is the difference between `mean(x)` and `sum(x)`? Mean divides the sum by the number of values; sum only adds them.
5. What happens if the sum is negative and we call `sqrt()`? The result is `NaN` for real-valued arithmetic; this version prints a clear message instead.
