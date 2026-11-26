import numpy as np

data = np.array([
    [10, 20, 30],
    [20, 30, 40],
    [30, 40, 50],
    [40, 50, 60]
])

x = data[:, 0]
y = data[:, 1]

print("Covariance:", np.cov(x, y)[0, 1])
print("Correlation:", np.corrcoef(x, y)[0, 1])

print("\nCovariance Matrix:")
print(np.cov(data, rowvar=False))

print("\nCorrelation Matrix:")
print(np.corrcoef(data, rowvar=False))
