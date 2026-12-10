# Program 8: K-means clustering and visualization using Iris
# install.packages("ggplot2") # Run once if needed
library(ggplot2)
library(datasets)
data(iris)

iris_data <- iris[, 1:4]
set.seed(123)
kmeans_result <- kmeans(iris_data, centers = 3, nstart = 20)
iris$Cluster <- as.factor(kmeans_result$cluster)

cat("K-means cluster sizes:\n"); print(kmeans_result$size)
cat("\nCluster centers:\n"); print(kmeans_result$centers)
cat("\nWithin-cluster sum of squares:\n"); print(kmeans_result$tot.withinss)

# Plot Sepal Length vs Sepal Width
ggplot(iris, aes(x = Sepal.Length, y = Sepal.Width, color = Cluster)) +
  geom_point(size = 3) +
  labs(title = "K-Means Clustering of Iris Dataset", x = "Sepal Length", y = "Sepal Width") +
  theme_minimal()

# Plot Petal Length vs Petal Width
ggplot(iris, aes(x = Petal.Length, y = Petal.Width, color = Cluster)) +
  geom_point(size = 3) +
  labs(title = "K-Means Clustering of Iris Dataset", x = "Petal Length", y = "Petal Width") +
  theme_minimal()
