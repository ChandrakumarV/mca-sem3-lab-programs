# install.packages("arules")
library(arules)

items <- list(
  c("Milk", "Bread"),
  c("Milk", "Bread", "Butter"),
  c("Milk", "Butter"),
  c("Bread", "Butter"),
  c("Milk", "Bread", "Butter")
)

trans <- as(items, "transactions")

rules <- apriori(
  trans,
  parameter = list(
    supp = 0.4,
    conf = 0.6,
    minlen = 2
  )
)

inspect(rules)
