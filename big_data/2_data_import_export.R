# Install packages once if needed
# install.packages(c("readxl", "writexl"))

library(readxl)
library(writexl)

df <- data.frame(
  Name = c("Arun", "Bala", "Kumar"),
  Mark = c(85, 90, 78)
)

# CSV
write.csv(df, "data.csv", row.names = FALSE)
print(read.csv("data.csv"))

# TXT
write.table(df, "data.txt", row.names = FALSE)
print(read.table("data.txt", header = TRUE))



# Excel
write_xlsx(df, "data.xlsx")
print(read_excel("data.xlsx"))
