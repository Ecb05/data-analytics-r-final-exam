# Program 4: Mean, median, mode and standard deviation
# The statistical mode is the most frequent value; R's mode() reports storage type instead.

data <- c(3, 7, 8, 4, 2, 9, 6, 4, 5, 1)
mean_data <- mean(data)
median_data <- median(data)
mode_data <- names(sort(table(data), decreasing = TRUE))[1]
sd_data <- sd(data)

cat("Data:", data, "\n")
cat("Mean:", mean_data, "\n")
cat("Median:", median_data, "\n")
cat("Mode:", mode_data, "\n")
cat("Standard deviation:", sd_data, "\n")
