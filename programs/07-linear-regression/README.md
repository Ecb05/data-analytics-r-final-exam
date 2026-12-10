# Program 7 - Simple linear regression

## Aim
Fit a simple linear regression model to the sample X/Y data, inspect the model summary, predict Y values, and plot the fitted line.

## Concepts involved
- **Regression:** models the relationship between a response variable (Y) and a predictor (X).
- **Simple linear regression:** fits `Y = beta0 + beta1 * X + error`.
- **Formula syntax:** `Y ~ X` means explain Y using X.
- **`lm()`:** fits the linear model using least squares.
- **`summary()`:** shows coefficient estimates, standard errors, t statistics, p-values, residual error, R-squared, and F-statistic.
- **`predict()`:** generates fitted/predicted response values for supplied data.
- **Visualization:** `geom_point()` displays observations; `geom_smooth(method="lm")` draws the linear fit.

## Libraries and installation
Install once:
```r
install.packages("ggplot2")
```
Load each session with `library(ggplot2)`. `lm()`, `summary()`, and `predict()` are base R.

## RStudio steps
1. Run `install.packages("ggplot2")` once in the Console if needed.
2. Open `program.R`, then click **Source**.
3. Examine model coefficients and diagnostic summary in the Console.
4. View the scatter plot and blue regression line in the **Plots** pane.

## Interpretation guide
- **Intercept:** estimated Y when X equals zero.
- **Slope:** estimated change in Y for a one-unit increase in X.
- **R-squared:** proportion of variation in Y explained by the fitted model.
- **p-value for slope:** evidence against a zero linear slope under the model assumptions.
- The model in this experiment is fitted to the same sample rows used for prediction; this is fitted-value illustration, not a separate test-set evaluation.

## Viva practice
1. What does `lm(Y ~ X, data=data)` do? Fits a linear model of Y as a function of X.
2. What is the slope? Expected change in Y for each one-unit increase in X.
3. What does R-squared indicate? The fraction of response variation explained by the model.
4. Difference between observed and predicted values? Observed values are actual Y; predictions are fitted estimates from the model.
5. Which ggplot layer draws the line? `geom_smooth(method="lm")`.
