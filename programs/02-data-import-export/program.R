# Program 2: Import/export CSV, Excel and TXT data using data frames
# Required packages: readr, readxl

# Install once if needed:
# install.packages(c("readr", "readxl"))
library(readr)
library(readxl)

# CSV: read a CSV file. Replace the path with your own file, or use file.choose().
csv_path <- file.choose()
df_csv <- read_csv(csv_path, show_col_types = FALSE)
cat("CSV data:\n")
print(df_csv)

# Excel: choose .xls or .xlsx file.
excel_path <- file.choose()
df_excel <- read_excel(excel_path)
cat("Excel data:\n")
print(df_excel)

# TXT: choose a tab-separated text file with a header row.
txt_path <- file.choose()
df_txt <- read.table(txt_path, header = TRUE, sep = "\t", stringsAsFactors = FALSE)
cat("Text-file data:\n")
print(df_txt)

# Export the imported CSV data frame as a new CSV file.
write_csv(df_csv, "program2_csv_export.csv")
cat("Exported CSV to:", file.path(getwd(), "program2_csv_export.csv"), "\n")
