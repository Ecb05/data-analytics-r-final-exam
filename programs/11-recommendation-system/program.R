# Program 11: Movie recommendation using user-based collaborative filtering
# install.packages(c("recommenderlab", "Matrix")) # Run once if needed
library(recommenderlab)
library(Matrix)
data("MovieLense")

cat("MovieLense dataset summary:\n"); print(summary(MovieLense))

# Reproducible random 80/20 user split, as in the supplied lab.
set.seed(123)
train_index <- sample(seq_len(nrow(MovieLense)), size = floor(0.8 * nrow(MovieLense)))
train_data <- MovieLense[train_index, ]
test_data <- MovieLense[-train_index, ]

# Build a user-based collaborative filtering recommender.
rec_model <- Recommender(train_data, method = "UBCF")
cat("\nRecommender model summary:\n"); print(rec_model)

# Top 10 recommendations for all test users; inspect the first user.
predictions <- predict(rec_model, test_data, n = 10)
cat("\nRecommendations for first test user:\n")
print(as(predictions[1], "list"))

# Prediction accuracy metrics supported by recommenderlab.
eval_results <- calcPredictionAccuracy(predictions, test_data)
cat("\nPrediction accuracy (evaluation metrics):\n"); print(eval_results)
