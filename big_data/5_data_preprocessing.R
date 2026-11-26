data <- data.frame(
  Age = c(20, 25, NA, 35, 40),
  Salary = c(10000, 20000, 30000, NA, 50000)
)

cat("Original Data:\n")
print(data)

# Handle missing values
for (i in 1:ncol(data)) {
  data[is.na(data[, i]), i] <-
    mean(data[, i], na.rm = TRUE)
}

cat("After Handling Missing Values:\n")
print(data)

# Min-Max normalization
normalize <- function(x) {
  (x - min(x)) / (max(x) - min(x))
}

normalized_data <- as.data.frame(lapply(data, normalize))

cat("Normalized Data:\n")
print(normalized_data)
