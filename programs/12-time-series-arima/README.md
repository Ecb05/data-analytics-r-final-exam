# Program 12 - Time-series model using ARIMA

## Aim
Build an automatic ARIMA model for the monthly AirPassengers time series, forecast the last 12 months, compare forecasts with actual observations, and evaluate accuracy.

## Concepts involved
- **Time series:** observations recorded over time; `AirPassengers` is a monthly `ts` object from 1949 to 1960.
- **Frequency:** monthly series has frequency 12 (12 observations per year).
- **Train/test split:** train from January 1949 through December 1959; test from January through December 1960.
- **ARIMA:** AutoRegressive Integrated Moving Average model. The model is represented by orders (p,d,q), with seasonal orders if applicable.
- **`auto.arima()`:** searches candidate ARIMA models and selects one using an information criterion.
- **Forecast horizon:** `h = length(test_set)` asks for as many future steps as there are test observations (12 months).
- **Accuracy metrics:** `accuracy()` compares forecasts with actual observations and commonly reports ME, RMSE, MAE, MPE, MAPE, MASE and/or ACF1 depending on method/package version. Lower RMSE/MAE/MAPE usually indicates smaller errors.
- **Visualization:** forecast plot and overlay of actual versus forecasted values.

## Libraries and installation
Run once:
```r
install.packages(c("forecast", "tseries"))
```
Then load `library(forecast)` and `library(tseries)`. The `AirPassengers` dataset is included with base R's datasets package. This exact model workflow primarily uses `forecast`.

## RStudio steps
1. Install the packages once in the Console.
2. Open `program.R` and click **Source**.
3. The Console displays the time-series summary, training/testing counts, selected ARIMA model, forecasts, month-by-month comparison, and accuracy metrics.
4. The **Plots** pane will show the original series, forecast plot, and actual-vs-forecast overlay. Use plot-history arrows to move between figures.

## Important date split from the supplied PDF
- Training: January 1949 to December 1959.
- Testing: January 1960 to December 1960.
- Forecast horizon: 12 months.

## Function reference
`data()`, `summary()`, `plot()`, `window()`, `length()`, `auto.arima()`, `forecast()`, `accuracy()`, `lines()`, `legend()`.

## Viva practice
1. What is a time series? Data indexed in chronological order.
2. What does ARIMA stand for? AutoRegressive Integrated Moving Average.
3. Why split into train and test? To evaluate forecasts on observations not used to fit the model.
4. What does `h=12` mean? Forecast 12 future time steps, one year for monthly data.
5. What is RMSE? Square root of mean squared forecast error; lower is better.
