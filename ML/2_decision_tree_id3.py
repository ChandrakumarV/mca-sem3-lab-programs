from sklearn.tree import DecisionTreeClassifier, plot_tree
from sklearn.preprocessing import LabelEncoder
import pandas as pd
import matplotlib.pyplot as plt

data = pd.DataFrame({
    'Weather': ['Sunny', 'Sunny', 'Rainy', 'Rainy', 'Overcast'],
    'Wind': ['Weak', 'Strong', 'Weak', 'Strong', 'Weak'],
    'Play': ['No', 'No', 'Yes', 'No', 'Yes']
})

encoders = {}
for col in data.columns:
    encoders[col] = LabelEncoder()
    data[col] = encoders[col].fit_transform(data[col])


X = data[['Weather', 'Wind']]
y = data['Play']

model = DecisionTreeClassifier(criterion='entropy', random_state=0)
model.fit(X, y)

plot_tree(model, feature_names=X.columns,
          class_names=encoders['Play'].classes_,
          filled=True)
plt.show()

sample = pd.DataFrame([{
    'Weather': encoders['Weather'].transform(['Rainy'])[0],
    'Wind': encoders['Wind'].transform(['Weak'])[0]
}])

prediction = model.predict(sample)
print("Prediction:", encoders['Play'].inverse_transform(prediction)[0])
