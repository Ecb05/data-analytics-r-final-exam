# Program 6: PCA dimensionality reduction for a sample house dataset

house_data <- data.frame(
  Price = c(300000, 450000, 500000, 600000, 700000),
  SqFt = c(1500, 2000, 1800, 2200, 2500),
  Bedrooms = c(3, 4, 3, 5, 4),
  Bathrooms = c(2, 3, 2, 3, 4)
)
cat("Original Data:\n"); print(head(house_data))

# PCA requires numeric variables; standardize because units/scales differ.
data_numeric <- house_data[, vapply(house_data, is.numeric, logical(1)), drop = FALSE]
data_scaled <- scale(data_numeric)
pca_result <- prcomp(data_scaled, center = TRUE, scale. = FALSE)

cat("\nPCA Summary:\n"); print(summary(pca_result))
cat("\nPrincipal component loadings (rotation):\n"); print(pca_result$rotation)
cat("\nPrincipal component scores:\n"); print(pca_result$x)

screeplot(pca_result, main = "Scree Plot - House Data")
biplot(pca_result, main = "PCA Biplot - House Data")
