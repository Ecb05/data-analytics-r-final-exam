# Program 1: Numerical operations from user input
# Concepts: readline(), strings, strsplit(), numeric vectors, max/min/mean/sum/sqrt/round

input <- readline("Enter comma-separated numbers (example: 45,33,23,78,88): ")
parts <- trimws(strsplit(input, ",", fixed = TRUE)[[1]])
numbers <- suppressWarnings(as.numeric(parts))

if (length(numbers) == 0 || anyNA(numbers) || length(numbers) < 1) {
  stop("Invalid input. Enter one or more comma-separated numeric values.")
}

max_value <- max(numbers)
min_value <- min(numbers)
avg_value <- mean(numbers)
sum_value <- sum(numbers)

cat("Maximum value:", max_value, "\n")
cat("Minimum value:", min_value, "\n")
cat("Average value:", avg_value, "\n")
cat("Sum of values:", sum_value, "\n")
if (sum_value >= 0) {
  cat("Square root of sum:", sqrt(sum_value), "\n")
} else {
  cat("Square root of sum: not a real number because the sum is negative.\n")
}
cat("Average rounded to 2 decimal places:", round(avg_value, 2), "\n")
