import json
import math
import numpy as np
import pandas as pd
from sklearn.linear_model import LogisticRegression
from sklearn.metrics import accuracy_score
from sklearn.model_selection import train_test_split
from sklearn.preprocessing import StandardScaler

# 1. Generate realistic starter dataset matching the updated mechanics
rng = np.random.default_rng(42)
rows = []

for _ in range(120):
  hp = int(rng.integers(1, 9))
  prev_hp = int(np.clip(hp + rng.integers(-3, 4), 1, 8))
  hp_delta = hp - prev_hp
  until_pity = int(rng.integers(0, 6))  # 0 = guaranteed risky roll
  surge_active = int(rng.random() < 0.30)
  prohibited_active = int(rng.random() < 0.25)

  # Underlying danger score used to label starter data
  danger = (
      (5 - hp) * 0.85
      + (2 - until_pity) * 0.55
      + surge_active * 1.4
      + prohibited_active * 0.9
      - hp_delta * 0.25
      + rng.normal(0, 0.5)
  )
  is_lethal_risk = int(danger > 1.2)
  rows.append(
      [hp, until_pity, surge_active, prohibited_active, hp_delta, is_lethal_risk]
  )

features = [
    "hp",
    "until_pity",
    "surge_active",
    "prohibited_active",
    "hp_delta",
]
df = pd.DataFrame(rows, columns=features + ["is_high_risk"])
df.to_csv("rolls_v2.csv", index=False)

# 2. Train / test split & scaling
X = df[features].values
y = df["is_high_risk"].values

X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.25, random_state=42, stratify=y
)

scaler = StandardScaler()
X_train_scaled = scaler.fit_transform(X_train)
X_test_scaled = scaler.transform(X_test)

clf = LogisticRegression()
clf.fit(X_train_scaled, y_train)

print(f"Train accuracy: {accuracy_score(y_train, clf.predict(X_train_scaled)):.2f}")
print(f"Test accuracy:  {accuracy_score(y_test, clf.predict(X_test_scaled)):.2f}")
print("\nLearned weights:")
for name, coef in zip(features, clf.coef_[0]):
  print(f"  {name:18s}: {coef:+.4f}")
print(f"  {'bias':18s}: {clf.intercept_[0]:+.4f}")

# 3. Export JSON for Devvit server
exported = {
    "features": features,
    "mean": scaler.mean_.tolist(),
    "scale": scaler.scale_.tolist(),
    "weights": clf.coef_[0].tolist(),
    "bias": float(clf.intercept_[0]),
}

with open("model_weights.json", "w", encoding="utf-8") as f:
  json.dump(exported, f, indent=2)

print("\nExported updated model_weights.json successfully.")