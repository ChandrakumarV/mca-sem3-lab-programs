x <- as.numeric(unlist(strsplit(
  readline("Enter numbers separated by space: "), " ")))

cat("MAX:", max(x), "\n")
cat("MIN:", min(x), "\n")
cat("AVG:", mean(x), "\n")
cat("SUM:", sum(x), "\n")
cat("SQRT:", sqrt(x[1]), "\n")
cat("ROUND:", round(x), "\n")
