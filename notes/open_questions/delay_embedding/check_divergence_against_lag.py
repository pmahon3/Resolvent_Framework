"""Batch 12 of backward_error_explication_log.md: how the divergence between two diffusions depends on the lag.

Double well. Original system against (i) batch 7's modified system at step H = 0.01, (ii) the same with only the
drift changed. Functions of check_noise_backward_error.py are loaded, not retyped.

Run:  python3 -I check_divergence_against_lag.py
"""

import numpy as np

src = open("check_noise_backward_error.py").read().split("one = np.ones_like(x)")[0]
ns = {}
exec(src, ns)
x, a, power, exact_step, SIG = ns["x"], ns["a"], ns["power"], ns["exact_step"], ns["SIG"]
one = np.ones_like(x)
H, D = 0.01, 0.01                         # the scheme step that defines the modified system; the base time for kernels

da, dda = 1 - 3 * x**2, -6 * x
drift_m = a(x) - (H / 2) * (a(x) * da + SIG**2 * dda / 2)
var_m = SIG**2 * (1 - H * da)


def prob(K):
    K = np.clip(K, 0, None)
    return K / K.sum(1, keepdims=True)


def base(drift, var, m):
    return prob(exact_step(drift, var, D, m)[0])


def stationary(K):
    pi = np.clip(power(K, 1 << 17)[len(x) // 2], 0, None)
    return pi / pi.sum()


def transition_divergence(pi, Ka, Kb):
    m = Ka > 1e-30
    rows = np.where(m, Ka * np.log(np.where(m, Ka, 1.0) / np.maximum(Kb, 1e-300)), 0.0).sum(1)
    return float(pi @ rows)


K_o, K_o2 = base(a(x), SIG**2 * one, 16), base(a(x), SIG**2 * one, 32)
K_m = base(drift_m, var_m, 16)
K_d = base(drift_m, SIG**2 * one, 16)
pi_m, pi_d, pi_o = stationary(K_m), stationary(K_d), stationary(K_o)

noise_pred = float(pi_m @ (0.5 * (var_m / SIG**2 - 1 - np.log(var_m / SIG**2))))
noise_pred_simple = H**2 * float(pi_o @ da**2) / 4
drift_pred = float(pi_d @ ((drift_m - a(x)) ** 2)) / (2 * SIG**2)
print(f"hand values: noise term per observation {noise_pred:.4e} (simple form {noise_pred_simple:.4e}); drift term per unit time {drift_pred:.4e}")
print(" lag  | noise and drift changed: per observation, per unit time | drift only: per observation, per unit time | floor (two refinement levels of the original)")
for k in (1, 2, 5, 10, 20, 40, 80):
    lag = k * D
    Lo, Lo2, Lm, Ld = (prob(power(K, k)) for K in (K_o, K_o2, K_m, K_d))
    both = transition_divergence(pi_m, Lm, Lo)
    drift_only = transition_divergence(pi_d, Ld, Lo)
    floor = transition_divergence(pi_o, Lo, Lo2)
    print(f" {lag:4.2f} |   {both:.4e}   {both / lag:.4e}   |   {drift_only:.4e}   {drift_only / lag:.4e}   |  {floor:.1e}")
