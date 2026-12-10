# Program 8 - K-means clustering and visualization (Iris)

## Aim
Perform K-means clustering on the four numeric Iris measurements using three clusters and visualize the cluster assignments with two scatter plots.

## Concepts involved
- **Unsupervised learning:** the algorithm groups observations without using the species label.
- **K-means:** partitions observations into K clusters by minimizing within-cluster sum of squares.
- **Centroid:** the mean location of observations assigned to a cluster.
- **`centers = 3`:** requests three clusters, corresponding to the three Iris species count in the classic dataset, but K-means itself does not use the species labels.
- **`set.seed(123)`:** makes the random initialization reproducible.
- **`nstart = 20`:** tries 20 initial configurations and keeps the best within-cluster solution.
- **`as.factor()`:** treats cluster IDs as categorical values for plot colours.
- **Visualization:** `ggplot()`, `geom_point()`, `labs()`, and `theme_minimal()`.

## Libraries and installation
Install once:
```r
install.packages("ggplot2")
```
`datasets` is included with R. Load packages using `library(ggplot2)` and `library(datasets)`.

## RStudio steps
1. Install `ggplot2` once if required.
2. Open `program.R` and click **Source**.
3. The Console displays cluster sizes, cluster centres and within-cluster sum of squares.
4. The **Plots** pane shows Sepal Length vs Sepal Width and Petal Length vs Petal Width. Use the plot-history arrows to switch between them.

## Data and interpretation
The built-in `iris` dataset has four numeric measurements: Sepal.Length, Sepal.Width, Petal.Length, and Petal.Width, plus a Species label. The code clusters only `iris[, 1:4]`; Species is not included in fitting. Cluster numbers are arbitrary labels and may not correspond to species names.

## Viva practice
1. Is K-means supervised or unsupervised? Unsupervised.
2. What does K represent? The number of clusters.
3. Why set a seed? To reproduce random initialization/results.
4. What is `nstart`? Number of random starts attempted.
5. Does cluster 1 mean Setosa? Not necessarily; cluster IDs are arbitrary. Compare plots or labels after fitting if you want to interpret them.
