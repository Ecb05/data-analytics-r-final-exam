# Program 9: Web scraping, APIs and data connectors
# Run each section independently if you want to practice one concept at a time.

# 1. Web scraping with rvest (requires internet)
if (!requireNamespace("rvest", quietly = TRUE)) install.packages("rvest")
library(rvest)
url <- "https://posit.co/resources/cheatsheets/"
webpage <- read_html(url)
title <- webpage |> html_element("title") |> html_text2()
cat("Title of webpage:", title, "\n")
links <- webpage |> html_elements("a") |> html_attr("href")
cat("Hyperlinks (first 20):\n"); print(head(links, 20))

# 2. Public API using httr (requires internet)
if (!requireNamespace("httr", quietly = TRUE)) install.packages("httr")
library(httr)
api_url <- "https://jsonplaceholder.typicode.com/users"
response <- GET(api_url)
if (status_code(response) == 200) {
  api_data <- content(response, as = "parsed", type = "application/json")
  cat("\nData retrieved from API:\n"); print(api_data)
} else {
  cat("API request failed with HTTP status:", status_code(response), "\n")
}

# 3. SQLite database connector using DBI and RSQLite
if (!requireNamespace("DBI", quietly = TRUE)) install.packages("DBI")
if (!requireNamespace("RSQLite", quietly = TRUE)) install.packages("RSQLite")
library(DBI)
library(RSQLite)
con <- dbConnect(RSQLite::SQLite(), "program9_example.db")
on.exit(dbDisconnect(con), add = TRUE)
students <- data.frame(
  RollNo = c(1, 2, 3, 4, 5),
  Name = c("Rahul", "Priya", "Arun", "Sneha", "Kiran"),
  Marks = c(85, 78, 92, 88, 75)
)
dbWriteTable(con, "students", students, overwrite = TRUE)
df_sql <- dbGetQuery(con, "SELECT * FROM students")
cat("\nRows queried from SQLite:\n"); print(df_sql)

# 4. dplyr/dbplyr query interface for the same SQLite table
if (!requireNamespace("dplyr", quietly = TRUE)) install.packages("dplyr")
if (!requireNamespace("dbplyr", quietly = TRUE)) install.packages("dbplyr")
library(dplyr)
library(dbplyr)
df_dplyr <- tbl(con, "students") |> collect()
cat("\nRows collected using dplyr/dbplyr:\n"); print(df_dplyr)

# 5. Excel import with readxl (choose an .xls or .xlsx file)
if (!requireNamespace("readxl", quietly = TRUE)) install.packages("readxl")
library(readxl)
excel_path <- file.choose()
df_excel <- read_excel(excel_path)
cat("\nExcel data:\n"); print(df_excel)
