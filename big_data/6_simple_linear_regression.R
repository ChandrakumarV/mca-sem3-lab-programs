data <- data.frame(
  Hours = c(1, 2, 3, 4, 5),
  Marks = c(20, 30, 40, 50, 60)
)

model <- lm(Marks ~ Hours, data = data)

print(summary(model))

new_data <- data.frame(Hours = 6)
prediction <- predict(model, new_data)

cat("Predicted Marks:", prediction, "\n")

plot(data$Hours, data$Marks,
     main = "Simple Linear Regression",
     xlab = "Study Hours", ylab = "Marks",
     pch = 19)

abline(model, col = "red")
