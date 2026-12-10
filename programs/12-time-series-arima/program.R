# Program 12: Build and evaluate a time-series model on AirPassengers
# install.packages(c("forecast", "tseries")) # Run once if needed
library(forecast)
library(tseries)
data("AirPassengers")

cat("Dataset summary:\n"); print(summary(AirPassengers))
plot(AirPassengers, main = "Monthly Airline Passenger Numbers (1949-1960)",
     xlab = "Year", ylab = "Number of Passengers (in thousands)", col = "blue", lwd = 2)

# Train: Jan 1949-Dec 1959. Test: Jan-Dec 1960.
train_set <- window(AirPassengers, end = c(1959, 12))
test_set <- window(AirPassengers, start = c(1960, 1))
cat("Training observations:", length(train_set), "\n")
cat("Testing observations:", length(test_set), "\n")

arima_model <- auto.arima(train_set)
cat("\nARIMA model summary:\n"); print(summary(arima_model))
forecasts <- forecast(arima_model, h = length(test_set))
cat("\nForecasts:\n"); print(forecasts)
plot(forecasts, main = "ARIMA Forecast of Airline Passengers",
     xlab = "Year", ylab = "Number of Passengers (in thousands)")

forecast_values <- forecasts$mean
comparison <- data.frame(
  Month = time(test_set),
  Actual = as.numeric(test_set),
  Forecasted = as.numeric(forecast_values)
)
cat("\nActual vs forecasted values:\n"); print(comparison)
accuracy_metrics <- accuracy(forecasts, test_set)
cat("\nForecast accuracy metrics:\n"); print(accuracy_metrics)

plot(test_set, main = "Actual vs Forecasted Airline Passengers",
     xlab = "Year", ylab = "Number of Passengers (in thousands)",
     col = "black", lwd = 2, ylim = range(c(test_set, forecasts$mean)))
lines(forecasts$mean, col = "blue", lwd = 2)
legend("topleft", legend = c("Actual", "Forecasted"),
       col = c("black", "blue"), lty = 1, lwd = 2)
