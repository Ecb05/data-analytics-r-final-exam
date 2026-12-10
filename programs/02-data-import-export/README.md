# Program 2 - Data import/export (CSV, Excel, TXT)

## Aim
Import CSV, Excel and text files into R data frames and demonstrate exporting a data frame back to CSV.

## Concepts involved
- **Data frame:** tabular data represented as rows and columns.
- **File paths:** absolute paths point to a specific location; relative paths are interpreted from the RStudio project working directory.
- **CSV:** comma-separated values; commonly imported with `readr::read_csv()`.
- **Excel:** `.xls`/`.xlsx` workbooks imported with `readxl::read_excel()`.
- **TXT:** tab-delimited text can be read with base R's `read.table()`.
- **Export:** `write_csv()` writes a data frame to a CSV file.
- **Working directory:** `getwd()` reports where relative outputs are written.

## Libraries and installation
Run once in the Console:
```r
install.packages(c("readr", "readxl"))
```
Load them in each new R session with `library(readr)` and `library(readxl)`. `read.table()` is part of base R.

## RStudio steps
1. Open the repository `.Rproj` file.
2. Open `program.R` and click **Source**.
3. A file picker opens three times: select a CSV file, an Excel workbook, and a tab-separated TXT file.
4. Check each printed data frame in the Console.
5. The imported CSV is exported as `program2_csv_export.csv` in the current project working directory. Find the location with `getwd()`.

**Files needed:** provide your own three files when prompted. The source PDF used local Windows paths that do not exist on every computer; this script uses `file.choose()` so the same program works on different machines.

## Function reference
| Function | Purpose |
|---|---|
| `read_csv(path)` | Reads a CSV file (readr) |
| `read_excel(path)` | Reads the first sheet of an Excel workbook (readxl) |
| `read.table(path, header=TRUE, sep="\t")` | Reads tab-delimited text (base R) |
| `write_csv(df, path)` | Exports a data frame to CSV |
| `file.choose()` | Opens an OS file-selection dialog |
| `getwd()` | Shows the current working directory |

## Troubleshooting
- **Wrong delimiter:** for a comma-separated TXT file, use `sep=","`; for tab-separated text use `sep="\t"`.
- **Excel sheet selection:** `read_excel(path, sheet=2)` selects the second sheet; `sheet="SheetName"` selects by name.
- **File not found:** use the file picker, or check `getwd()` and the supplied path.
- **Package not found:** run `install.packages("readr")` or `install.packages("readxl")` once, then call `library()`.

## Viva practice
1. What is a data frame? A two-dimensional tabular structure whose columns can have different data types.
2. Difference between `read_csv()` and `read.table()`? `read_csv()` is from readr and handles CSV files; `read.table()` is a base R function with configurable separators.
3. What is a header? The first row containing column names.
4. What does `file.choose()` do? Opens a dialog so the user can select a file without hardcoding its path.
5. Where does the export file go? To the current working directory, displayed by `getwd()`.
