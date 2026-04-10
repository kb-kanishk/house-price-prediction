import pandas as pd
import joblib

# ==============================
# LOAD DATA
# ==============================

df = pd.read_csv("house_data.csv")

# ==============================
# INPUT & OUTPUT
# ==============================

X = df.drop("price", axis=1)
y = df["price"]

print("Data Loaded ✅")

# ==============================
# ENCODING
# ==============================

X = pd.get_dummies(X)
print("Encoding Done ✅")

# ==============================
# TRAIN TEST SPLIT
# ==============================

from sklearn.model_selection import train_test_split

X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.2, random_state=42
)

print("Train/Test Split Done ✅")

# ==============================
# MODEL TRAINING
# ==============================

from sklearn.ensemble import RandomForestRegressor
from sklearn.metrics import r2_score

model = RandomForestRegressor(n_estimators=50, random_state=42)

model.fit(X_train, y_train)

print("Model Training Done ✅")

# ==============================
# TESTING
# ==============================

y_pred = model.predict(X_test)

print("R2 Score:", r2_score(y_test, y_pred))

# ==============================
# SAVE MODEL
# ==============================

joblib.dump({
    "model": model,
    "scaler": None,
    "features": X.columns.tolist()
}, "house_price_model.pkl")

print("✅ Model Saved Successfully!")