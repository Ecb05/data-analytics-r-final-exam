# Run this script once in RStudio to install dependencies for all 14 programs.
# Base R packages such as stats, datasets, utils and graphics are included with R.

packages <- c(
  "readr", "readxl", "ggplot2", "rvest", "httr", "DBI", "RSQLite",
  "dplyr", "dbplyr", "arules", "arulesViz", "recommenderlab", "Matrix",
  "forecast", "tseries", "maps", "tm", "wordcloud", "RColorBrewer", "SnowballC"
)

missing <- packages[!vapply(packages, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing) > 0) {
  install.packages(missing, repos = "https://cloud.r-project.org")
} else {
  message("All required packages are already installed.")
}
