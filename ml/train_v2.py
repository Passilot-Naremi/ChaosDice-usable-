import json
import numpy as np
import pandas as pd

rng = np.random.default_rng(42)
rows = []

for _ in range(120):
    hp = int(rng.integers(1, 9))
    prev_hp = int(np.clip(hp + rng.integers(-3, 4), 1, 8))
    hp_delta = hp - prev_hp
    until_pity = int(rng.integers(0, 6))
    surge_active = int(rng.random() < 0.30)
    prohibited_active = int(rng.random() < 0.25)

    danger = (
        (5 - hp) * 0.85
        + (2 - until_pity) * 0.55
        + surge_active * 1.4
        + prohibited_active * 0.9
        - hp_delta * 0.25
        + rng.normal(0, 0.5)
    )
    is_lethal_risk = int(danger > 1.2)
    rows.append([hp, until_pity, surge_active, prohibited_active, hp_delta, is_lethal_risk])

features = ["hp", "until_pity", "surge_active", "prohibited_active", "hp_delta"]
df = pd.DataFrame(rows, columns=features + ["is_high_risk"])
df.to_csv("rolls_v2.csv", index=False)

X = df[features].values.astype(float)
y = df["is_high_risk"].values.astype(float)

# Stratified 75/25 split
pos_idx = np.where(y == 1)[0]
neg_idx = np.where(y == 0)[0]
rng.shuffle(pos_idx)
rng.shuffle(neg_idx)

test_idx = np.concatenate([
    pos_idx[: max(1, len(pos_idx) // 4)],
    neg_idx[: max(1, len(neg_idx) // 4)],
])
train_idx = np.setdiff1d(np.arange(len(y)), test_idx)

X_train, y_train = X[train_idx], y[train_idx]
X_test, y_test = X[test_idx], y[test_idx]

mean = X_train.mean(axis=0)
scale = X_train.std(axis=0, ddof=0)
scale = np.where(scale == 0, 1.0, scale)

X_train_s = (X_train - mean) / scale
X_test_s = (X_test - mean) / scale

# Fit logistic regression via L2-regularized gradient descent
w = np.zeros(X_train_s.shape[1], dtype=float)
b = 0.0
lr = 0.15
l2 = 0.01

for _ in range(2000):
    z = X_train_s @ w + b
    pred = 1.0 / (1.0 + np.exp(-np.clip(z, -40, 40)))
    err = pred - y_train
    n = len(y_train)
    grad_w = (X_train_s.T @ err) / n + l2 * w
    grad_b = err.mean()
    w -= lr * grad_w
    b -= lr * grad_b

train_acc = ((1.0 / (1.0 + np.exp(-(X_train_s @ w + b)))) >= 0.5).astype(float)
test_acc = ((1.0 / (1.0 + np.exp(-(X_test_s @ w + b)))) >= 0.5).astype(float)

print(f"Train accuracy: {(train_acc == y_train).mean():.2f}")
print(f"Test accuracy:  {(test_acc == y_test).mean():.2f}")
print("\nLearned weights:")
for name, coef in zip(features, w):
    print(f"  {name:18s}: {coef:+.4f}")
print(f"  {'bias':18s}: {b:+.4f}")

exported = {
    "features": features,
    "mean": mean.tolist(),
    "scale": scale.tolist(),
    "weights": w.tolist(),
    "bias": float(b),
}

with open("model_weights.json", "w", encoding="utf-8") as f:
    json.dump(exported, f, indent=2)

print("\nExported updated model_weights.json successfully.")
