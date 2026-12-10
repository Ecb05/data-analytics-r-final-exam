# Program 7: Simple linear regression in R
# install.packages("ggplot2") # Run once if not installed
library(ggplot2)

data <- data.frame(
  X = c(1, 2, 3, 4, 5),
  Y = c(2, 4, 5, 4, 6)
)
cat("Original Data:\n"); print(data)
model <- lm(Y ~ X, data = data)
cat("\nModel Summary:\n"); print(summary(model))
data$Predicted_Y <- predict(model, newdata = data)
cat("\nData with Predicted Values:\n"); print(data)

ggplot(data, aes(x = X, y = Y)) +
  geom_point() +
  geom_smooth(method = "lm", se = FALSE, color = "blue") +
  labs(title = "Simple Linear Regression", x = "X", y = "Y") +
  theme_minimal()
