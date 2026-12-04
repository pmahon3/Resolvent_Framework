"""Batch 7 of backward_error_explication_log.md: the first case with noise.

dX = (X - X^3) dt + sig dW, Euler-Maruyama with step d; record = law of (X now, X one lag later), stationary.
All laws are computed on a grid as transition matrices; nothing is sampled.

Run:  python3 -I check_noise_backward_error.py
"""

import numpy as np

SIG, LAG = 0.7, 0.2
x = np.linspace(-3.5, 3.5, 1401)
dx = x[1] - x[0]


def a(x):
    return x - x**3


def kernel(drift, var, h):
    """One Euler-Maruyama step of length h for a diffusion with the given drift and squared noise, as a matrix."""
    mean = (x + h * drift)[:, None]
    s2 = (h * var)[:, None]
    K = np.exp(-((x[None, :] - mean) ** 2) / (2 * s2))
    return K / K.sum(1, keepdims=True)


def power(K, n):
    out, base = None, K
    while n:
        if n & 1:
            out = base if out is None else out @ base
        base = base @ base
        n >>= 1
    return out


def exact_step(drift, var, d, m):
    """Transition over time d of the diffusion: m substeps, Richardson-extrapolated against 2m substeps."""
    K1 = power(kernel(drift, var, d / m), m)
    K2 = power(kernel(drift, var, d / (2 * m)), 2 * m)
    return 2 * K2 - K1, np.abs(K2 - K1).sum(1).max() / 2


def pair_law(K_step, k):
    K_lag = power(K_step, k)
    pi = power(K_lag, 4096)[len(x) // 2]          # stationary law
    pi = np.clip(pi, 0, None); pi /= pi.sum()
    return pi[:, None] * K_lag


def tv(P, Q):
    return 0.5 * np.abs(P - Q).sum()


one = np.ones_like(x)
last = None
for d in (0.04, 0.02, 0.01):
    k = round(LAG / d)
    scheme = pair_law(kernel(a(x), SIG**2 * one, d), k)
    K_orig, floor_o = exact_step(a(x), SIG**2 * one, d, 16)
    da, dda = 1 - 3 * x**2, -6 * x
    drift_m = a(x) - (d / 2) * (a(x) * da + SIG**2 * dda / 2)
    var_m = SIG**2 * (1 - d * da)
    assert var_m.min() > 0
    K_mod, floor_m = exact_step(drift_m, var_m, d, 16)
    t_orig, t_mod = tv(scheme, pair_law(K_orig, k)), tv(scheme, pair_law(K_mod, k))
    note = "" if last is None else f"   ratios to the previous step: {t_orig / last[0]:.3f}, {t_mod / last[1]:.3f}"
    print(f"step {d:5.2f}: distance of the simulated pair law from the original system {t_orig:.3e}, from the modified system {t_mod:.3e}  "
          f"(refinement floor per step {max(floor_o, floor_m):.1e}){note}")
    last = (t_orig, t_mod)
