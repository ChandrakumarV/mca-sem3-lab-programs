A <- matrix(c(4, 2, 1, 3), nrow = 2)
B <- matrix(c(2, 1, 1, 2), nrow = 2)

cat("Matrix A:\n")
print(A)

cat("Matrix B:\n")
print(B)

cat("Addition:\n")
print(A + B)

cat("Subtraction:\n")
print(A - B)

cat("Multiplication:\n")
print(A %*% B)

cat("Inverse of A:\n")
print(solve(A))



cat("Transpose of A:\n")
print(t(A))

cat("Element-wise Division:\n")
print(A / B)
