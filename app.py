from flask import Flask, render_template, request
import pandas as pd
import joblib
import os

app = Flask(__name__)

# =============================
# LOAD MODEL
# =============================
bundle = joblib.load("house_price_model.pkl")
model = bundle["model"]
scaler = bundle["scaler"]
model_features = bundle["features"]

# =============================
# HOME PAGE
# =============================
@app.route("/")
def home():
    return render_template("index.html", prediction=None, error=None)

# =============================
# PREDICT + VALIDATION + SAVE
# =============================
@app.route("/predict", methods=["POST"])
def predict():

    data = request.form.to_dict()

    try:
        # =============================
        # CONVERT VALUES
        # =============================
        area = float(data.get("area", 0))
        bedrooms = int(data.get("bedrooms", 0))
        bathrooms = int(data.get("bathrooms", 0))
        stories = int(data.get("stories", 0))
        parking = int(data.get("parking", 0))

        # =============================
        # ✅ VALIDATION RULES
        # =============================
        if area <= 0:
            return render_template("index.html", error="❌ Area must be greater than 0")

        if bedrooms < 1 or bedrooms > 10:
            return render_template("index.html", error="❌ Bedrooms must be between 1 and 10")

        if bathrooms < 1 or bathrooms > 10:
            return render_template("index.html", error="❌ Bathrooms must be between 1 and 10")

        if stories < 1 or stories > 5:
            return render_template("index.html", error="❌ Stories must be between 1 and 5")

        if parking < 0 or parking > 5:
            return render_template("index.html", error="❌ Parking must be between 0 and 5")

    except ValueError:
        return render_template("index.html", error="❌ Please enter valid numeric values")

    # =============================
    # DATA PROCESSING
    # =============================
    df = pd.DataFrame([data])

    for col in df.columns:
        try:
            df[col] = pd.to_numeric(df[col])
        except:
            pass

    # One-hot encoding
    df = pd.get_dummies(df)

    # Match model columns
    df = df.reindex(columns=model_features, fill_value=0)

    # Scale if scaler exists
    if scaler:
        df = scaler.transform(df)

    # =============================
    # PREDICTION
    # =============================
    prediction = model.predict(df)[0]
    price = round(prediction, 2)

    # Category
    if price < 3000000:
        category = "Low Budget"
    elif price < 7000000:
        category = "Medium Budget"
    else:
        category = "High Budget"

    # =============================
    # SAVE TO CSV
    # =============================
    data["Predicted_Price"] = price
    data["Category"] = category

    file = "insert.csv"

    if os.path.exists(file):
        old = pd.read_csv(file)
        new = pd.concat([old, pd.DataFrame([data])], ignore_index=True)
    else:
        new = pd.DataFrame([data])

    new.to_csv(file, index=False)

    # =============================
    # RETURN RESULT
    # =============================
    return render_template(
        "index.html",
        prediction=f"₹ {price}",
        category=category,
        error=None
    )

# =============================
# SHOW HISTORY
# =============================
@app.route("/history")
def history():

    file = "insert.csv"

    if os.path.exists(file):
        df = pd.read_csv(file)
        data = df.to_dict(orient="records")
    else:
        data = []

    return render_template("history.html", data=data)

# =============================
# RUN APP
# =============================
if __name__ == "__main__":
    app.run(debug=True)