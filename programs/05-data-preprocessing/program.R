# Program 5: Handling missing data and min-max normalization

# Part I: Missing values
missing_df <- data.frame(
  x = c(1, 2, NA, 4, 5),
  y = c(NA, 7, 8, 9, 10),
  z = c(11, 12, 13, NA, 15)
)
cat("Original data with missing values:\n"); print(missing_df)
missing_count <- sum(is.na(missing_df))
cat("Missing data count:", missing_count, "\n")
clean_data <- na.omit(missing_df)
cat("Rows after na.omit():\n"); print(clean_data)

# Part II: Min-max normalization
normalization_data <- data.frame(
  x = c(1, 2, 3, 4, 5),
  y = c(10, 20, 30, 40, 50),
  z = c(100, 200, 300, 400, 500)
)
min_max_norm <- function(x) {
  value_range <- range(x, na.rm = TRUE)
  if (diff(value_range) == 0) return(rep(0, length(x)))
  (x - value_range[1]) / diff(value_range)
}
norm_data <- as.data.frame(lapply(normalization_data, min_max_norm))
cat("Original data for normalization:\n"); print(normalization_data)
cat("Min-max normalized data (range 0 to 1):\n"); print(norm_data)
