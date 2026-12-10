# Program 9 - Web scraping, APIs and data connectors

## Aim
Collect data from web pages, a public API, a SQLite database, and an Excel spreadsheet; also demonstrate querying a database through `dplyr`/`dbplyr`.

## Five parts and concepts

### 1. Web scraping
- **HTML:** the markup structure of a web page.
- **CSS selector:** `title` selects the page title; `a` selects hyperlink elements.
- **rvest:** `read_html()` downloads/parses HTML; `html_element()` selects one element; `html_elements()` selects multiple; `html_text2()` extracts readable text; `html_attr()` extracts an attribute such as `href`.

### 2. APIs
- **API endpoint:** URL from which a service exposes data.
- **HTTP GET:** retrieves a resource using `httr::GET()`.
- **Status code:** HTTP 200 indicates a successful request.
- **JSON:** common structured data format; `content(..., as="parsed")` parses the response.

### 3. SQLite data connector
- **DBI:** common database interface in R.
- **RSQLite:** SQLite database driver.
- `dbConnect()` opens a connection; `dbWriteTable()` writes a data frame; `dbGetQuery()` executes SQL; `dbDisconnect()` closes the connection.

### 4. dplyr with SQL databases
- **dbplyr:** translates many dplyr verbs into SQL for a database-backed table.
- `tbl()` creates a lazy table reference; `collect()` retrieves the result into R memory.

### 5. Excel import
- `readxl::read_excel()` reads `.xls` and `.xlsx` files into a tibble/data-frame-like object.
- `file.choose()` avoids hard-coded machine-specific paths.

## Libraries and installation
Run once:
```r
install.packages(c("rvest", "httr", "DBI", "RSQLite", "dplyr", "dbplyr", "readxl"))
```
Then load the specific libraries in the matching section. This script checks for each package and installs it if missing.

## RStudio steps and external requirements
1. Open `program.R` and click **Source**.
2. Parts 1 and 2 need an active internet connection. The sample page and JSONPlaceholder endpoint are the same examples used in the supplied PDF.
3. Part 3 creates `program9_example.db` in the project working directory and writes a sample `students` table; no pre-existing database is needed.
4. Part 4 queries that table with `tbl()` and `collect()` while the DB connection is open.
5. Part 5 opens a file picker. Select your `.xls` or `.xlsx` workbook.
6. The script disconnects from SQLite when it finishes.

## Functions to remember
`read_html()`, `html_element()`, `html_elements()`, `html_text2()`, `html_attr()`, `GET()`, `status_code()`, `content()`, `dbConnect()`, `dbWriteTable()`, `dbGetQuery()`, `tbl()`, `collect()`, `dbDisconnect()`, `read_excel()`.

## Notes / troubleshooting
- Web pages can change their HTML, block scraping, or require JavaScript; selectors may need adjustment.
- Respect the website's terms of use, robots guidance, rate limits, and privacy rules. Do not scrape login-protected or personal data without permission.
- If the API call fails, check internet connectivity and the HTTP status code.
- SQLite database files are created relative to `getwd()`.
- If Excel import reports that a package is missing, run `install.packages("readxl")` and restart the script.

## Viva practice
1. What is web scraping? Programmatically extracting information from web pages.
2. What does an HTTP 200 status indicate? The request succeeded.
3. What is JSON? A text-based structured data interchange format.
4. Difference between `dbGetQuery()` and `dbWriteTable()`? One runs a query and returns results; the other writes a data frame as a table.
5. Why use `collect()`? To bring the results of a lazy remote table query into an in-memory R object.
