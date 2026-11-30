import json
import math

with open("model_weights.json", encoding="utf-8") as f:
    model = json.load(f)

mean = model["mean"]
scale = model["scale"]
weights = model["weights"]
bias = model["bias"]

def score_state(hp, until_pity, surge_active, prohibited_active, hp_delta):
    sample = [hp, until_pity, surge_active, prohibited_active, hp_delta]
    z = bias
    for x, mu, sc, w in zip(sample, mean, scale, weights):
        scaled = 0.0 if sc == 0 else (x - mu) / sc
        z += w * scaled
    return 1.0 / (1.0 + math.exp(-z))

scenarios = [
    ("~0%   | HP 8, pity 5, clean",         (8, 5, 0, 0,  0)),
    ("~10%  | HP 4, pity 4, clean",         (4, 4, 0, 0,  0)),
    ("~20%  | HP 4, pity 3, clean",         (4, 3, 0, 0,  0)),
    ("~30%  | HP 3, pity 4, clean",         (3, 4, 0, 0,  0)),
    ("~40%  | HP 4, pity 2, clean",         (4, 2, 0, 0,  0)),
    ("~50%  | HP 3, pity 3, clean",         (3, 3, 0, 0,  0)),
    ("~60%  | HP 4, pity 1, clean",         (4, 1, 0, 0,  0)),
    ("~70%  | HP 3, pity 2, clean",         (3, 2, 0, 0,  0)),
    ("~80%  | HP 2, pity 3, clean",         (2, 3, 0, 0,  0)),
    ("~90%  | HP 2, pity 2, clean",         (2, 2, 0, 0,  0)),
    ("~100% | HP 2, pity 0, surge+proh",    (2, 0, 1, 1, -2)),
]

for label, vals in scenarios:
    prob = score_state(*vals)
    print(f"{label:36s} -> {prob*100:6.2f}% | @0.50: {int(prob >= 0.50)} | @0.65: {int(prob >= 0.65)}")
