dates <- seq(as.Date("2026-01-01"),
             by = "month", length.out = 12)

prices <- c(100, 105, 103, 110, 115, 112,
            120, 125, 122, 130, 135, 140)

stock <- ts(prices, frequency = 12)

print(stock)

# Moving average
moving_avg <- stats::filter(
  stock, filter = rep(1/3, 3), sides = 1
)

plot(dates, prices, type = "l",
     col = "blue", lwd = 2,
     main = "Stock Market Time-Series Analysis",
     xlab = "Date", ylab = "Stock Price")

lines(dates, moving_avg, col = "red", lwd = 2)

legend("topleft",
       legend = c("Stock Price", "Moving Average"),
       col = c("blue", "red"), lty = 1)
