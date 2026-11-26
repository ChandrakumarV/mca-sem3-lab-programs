import numpy as np
from sklearn.cluster import KMeans
from sklearn.preprocessing import StandardScaler

X = np.array([
    [1, 2], [2, 1], [2, 3],
    [8, 8], [9, 8], [8, 9],
    [15, 2], [16, 3], [15, 4]
])

X = StandardScaler().fit_transform(X)

for k in [2, 3, 4]:
    model = KMeans(n_clusters=k, random_state=42, n_init=10)
    labels = model.fit_predict(X)

    print("K =", k)

    print("Cluster Labels:", labels)
    print()
