# install.packages(c("arules", "cluster"))
library(arules)
library(cluster)

# Association Rule Mining
items <- list(
  c("Milk", "Bread"),
  c("Milk", "Butter"),
  c("Milk", "Bread", "Butter"),
  c("Bread", "Butter"),
  c("Milk", "Bread")
)

trans <- as(items, "transactions")
rules <- apriori(trans, parameter = list(
 
 supp = 0.3, conf = 0.5, minlen = 2
))
inspect(rules)

# Clustering
data <- matrix(c(
  1, 2, 2, 1, 3, 2,
  8, 9, 9, 8, 8, 8
), ncol = 2, byrow = TRUE)

result <- kmeans(data, centers = 2)
print(result$cluster)
