from sklearn.datasets import load_iris
from sklearn.model_selection import train_test_split
from sklearn.preprocessing import StandardScaler
from sklearn.neighbors import KNeighborsClassifier
from sklearn.metrics import accuracy_score

iris = load_iris()
X, y = iris.data, iris.target

X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.2, random_state=42
)

scaler = StandardScaler()
X_train = scaler.fit_transform(X_train)
X_test = scaler.transform(X_test)

model = KNeighborsClassifier(n_neighbors=3)
model.fit(X_train, y_train)

pred = model.predict(X_test)

for actual, predicted in zip(y_test, pred):
    if actual == predicted:
        print("Correct:", iris.target_names[actual])
    else:
        print("Wrong: Actual =", iris.target_names[actual],
              "Predicted =", iris.target_names[predicted])

print("Accuracy:", accuracy_score(y_test, pred) * 100, "%")
