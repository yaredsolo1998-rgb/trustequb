# Trains the late-payment model on SIMULATED data (not real people).
import json, numpy as np
from sklearn.linear_model import LogisticRegression
from sklearn.model_selection import train_test_split
from sklearn.metrics import accuracy_score, roc_auc_score

rng = np.random.default_rng(42)
n = 5000
income = rng.binomial(1, 0.7, n)
guarantor = rng.binomial(1, 0.5, n)
share = np.where(income, rng.uniform(0.05, 0.6, n), 1.0)   # contribution / monthly income
late_rate = rng.beta(1, 6, n)                              # past late payments / rounds
z = -1.5 - 1.2*income - 0.8*guarantor + 2.5*share + 4*late_rate
y = rng.binomial(1, 1/(1+np.exp(-z)))                      # 1 = pays late

X = np.column_stack([income, guarantor, share, late_rate])
Xtr, Xte, ytr, yte = train_test_split(X, y, test_size=0.2, random_state=42)
m = LogisticRegression().fit(Xtr, ytr)
p = m.predict_proba(Xte)[:, 1]
print("accuracy", round(accuracy_score(yte, p > 0.5), 3), "AUC", round(roc_auc_score(yte, p), 3))
print("always-on-time baseline", round(1 - yte.mean(), 3))
json.dump({"w": m.coef_[0].round(4).tolist(), "b": round(float(m.intercept_[0]), 4)}, open("model.json", "w"))
