import pandas as pd
from sklearn.model_selection import train_test_split
from sklearn.naive_bayes import GaussianNB
from sklearn.metrics import accuracy_score

data = pd.DataFrame({
    'Age': [22, 25, 47, 52, 46, 56, 23, 30, 48, 55],
    'Salary': [20000, 25000, 50000, 60000, 52000,
               65000, 22000, 30000, 55000, 70000],
    'Buy': [0, 0, 1, 1, 1, 1, 0, 0, 1, 1]
})

data.to_csv("data.csv", index=False)
data = pd.read_csv("data.csv")


X = data[['Age', 'Salary']]
y = data['Buy']

X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.3, random_state=42, stratify=y
)

model = GaussianNB()
model.fit(X_train, y_train)

pred = model.predict(X_test)

print("Actual:", list(y_test))
print("Predicted:", list(pred))
print("Accuracy:", accuracy_score(y_test, pred) * 100, "%") 
