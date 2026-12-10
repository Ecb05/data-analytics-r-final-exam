# Program 11 - Recommendation system and evaluation

## Aim
Build a movie recommendation model from the MovieLense ratings dataset using user-based collaborative filtering, generate top-N recommendations, and evaluate prediction quality on held-out users.

## Concepts involved
- **Recommendation system:** suggests items (movies) a user may like.
- **User-item ratings matrix:** rows represent users and columns represent movies; entries represent ratings, with missing entries for unrated movies.
- **Collaborative filtering:** predicts preferences using patterns across users/items rather than movie content.
- **User-based collaborative filtering (UBCF):** finds users with similar rating behaviour and uses their preferences to recommend items.
- **Train/test split:** separates users into model-building and evaluation groups.
- **Top-N prediction:** `predict(..., n=10)` returns up to ten recommended items per user.
- **Evaluation metrics:** `calcPredictionAccuracy()` reports error measures supported by the recommender package (such as RMSE/MAE depending on package version and prediction type); lower error is better.

## Libraries and installation
Run once:
```r
install.packages(c("recommenderlab", "Matrix"))
```
Then load `library(recommenderlab)` and `library(Matrix)`. `MovieLense` is provided by `recommenderlab`.

## RStudio steps
1. Install the packages in the Console. On some recent R versions, `recommenderlab` may not have a compatible binary; see troubleshooting below.
2. Open `program.R` and click **Source**.
3. The Console prints dataset summary and the recommender model.
4. It prints the first test user's top recommendations, then evaluation metrics.

## Source-PDF variation and evaluation detail
The supplied PDF creates `train_index <- sample(1:nrow(MovieLense), 0.8*nrow(MovieLense))`, fits UBCF, predicts and calls `calcPredictionAccuracy()`. This repository makes the sample reproducible using `set.seed(123)` and retains the same user-based train/test idea. Recommendation accuracy is generally assessed through rating-prediction error metrics (or ranking metrics in other workflows), not simple classification accuracy.

## Troubleshooting
- If `install.packages("recommenderlab")` says the package is unavailable for your R version, check the package's current CRAN status or use an R version/package source compatible with the lab environment. Do not substitute a different recommender algorithm without noting the change.
- Make sure `recommenderlab` is loaded before calling `data("MovieLense")`.
- This script predicts for test users not included in the training rows; the package's UBCF implementation and package version determine how cold-start users are handled. If evaluation fails because the selected split creates users without usable ratings, adjust the split or use the original full matrix prediction pattern while clearly identifying the evaluation limitation.

## Viva practice
1. What is collaborative filtering? Recommending based on user-item interaction patterns.
2. What does UBCF stand for? User-Based Collaborative Filtering.
3. What is the purpose of train/test split? Fit on one subset and estimate generalization on held-out data.
4. What does `n=10` mean in `predict()`? Request ten recommendations per user.
5. What does RMSE measure? Square root of mean squared prediction error; lower is better.
