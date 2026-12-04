"""Batch 5 of backward_error_explication_log.md: two frequencies, where a ratio is left over.

Two van der Pol oscillators, the second faster by W, coupled with strength EPS; observed through x1 + x2 at lag 0.2.

Run:  python3 -I check_two_frequency_backward_error.py
"""

import math

import numpy as np

MU, W, EPS, LAG = 1.0, (1 + math.sqrt(5)) / 2, 0.05, 0.2


def f(s):
    x1, v1, x2, v2 = s
    return (v1, MU * (1 - x1 * x1) * v1 - x1 + EPS * (x2 - x1),
            W * v2, W * (MU * (1 - x2 * x2) * v2 - x2) + EPS * (x1 - x2))


def heun(s, h):
    k1 = f(s)
    k2 = f(tuple(a + h * b for a, b in zip(s, k1)))
    return tuple(a + h * (b + c) / 2 for a, b, c in zip(s, k1, k2))


def rk4(s, h):
    k1 = f(s)
    k2 = f(tuple(a + h * b / 2 for a, b in zip(s, k1)))
    k3 = f(tuple(a + h * b / 2 for a, b in zip(s, k2)))
    k4 = f(tuple(a + h * b for a, b in zip(s, k3)))
    return tuple(a + h * (b + 2 * c + 2 * d + e) / 6 for a, b, c, d, e in zip(s, k1, k2, k3, k4))


def record(step_fn, h, n_lags, discard_time=300.0):
    k = round(LAG / h)
    s = (2.0, 0.0, 1.0, 1.0)
    for _ in range(round(discard_time / h)):
        s = step_fn(s, h)
    obs = np.empty(n_lags); ang = np.empty((n_lags, 2)); tot = [0.0, 0.0]
    prev = [math.atan2(s[1], s[0]), math.atan2(s[3], s[2])]
    for n in range(n_lags):
        obs[n] = s[0] + s[2]; ang[n] = tot
        for _ in range(k):
            s = step_fn(s, h)
            for i in (0, 1):
                now = math.atan2(s[2 * i + 1], s[2 * i])
                d = now - prev[i]
                d -= 2 * math.pi * round(d / (2 * math.pi))
                tot[i] += d; prev[i] = now
    return obs, ang


def rates(ang):
    d = np.diff(ang, axis=0) / (2 * math.pi)
    t = (np.arange(len(d)) + 0.5) / len(d)
    w = np.exp(-1.0 / (t * (1 - t)))
    return np.abs((w[:, None] * d).sum(0) / w.sum())


import sys

MIXED = int(sys.argv[1]) if len(sys.argv) > 1 else 5        # highest mixed harmonic kept in the fit
PAIRS = [(j, 0) for j in range(1, 46)] + [(0, j) for j in range(1, 46)] + \
        [(j1, j2) for j1 in range(1, MIXED + 1) for j2 in range(-MIXED, MIXED + 1) if j2 != 0]


def torus_fit(obs, rho):
    n = np.arange(len(obs))
    p1, p2 = 2 * math.pi * rho[0] * n, 2 * math.pi * rho[1] * n
    cols = [np.ones(len(obs))]
    for j1, j2 in PAIRS:
        a = j1 * p1 + j2 * p2
        cols += [np.cos(a), np.sin(a)]
    A = np.stack(cols, 1)
    coef, *_ = np.linalg.lstsq(A, obs, rcond=None)
    return coef, float(np.abs(A @ coef - obs).max())


def aligned_grid(coef, grid=96):
    """The fitted function on a grid of the two phases, with both phase origins fixed by the first harmonics."""
    idx = {p: i for i, p in enumerate(PAIRS)}
    s1 = math.atan2(coef[2 + 2 * idx[(1, 0)]], coef[1 + 2 * idx[(1, 0)]])
    s2 = math.atan2(coef[2 + 2 * idx[(0, 1)]], coef[1 + 2 * idx[(0, 1)]])
    t = 2 * math.pi * np.arange(grid) / grid
    T1, T2 = np.meshgrid(t + s1, t + s2, indexing="ij")
    g = np.full_like(T1, coef[0])
    for i, (j1, j2) in enumerate(PAIRS):
        a = j1 * T1 + j2 * T2
        g += coef[1 + 2 * i] * np.cos(a) + coef[2 + 2 * i] * np.sin(a)
    return g


obs_t, ang_t = record(rk4, 0.002, 6000)
rho_t = rates(ang_t)
coef_t, res_t = torus_fit(obs_t, rho_t)
g_t = aligned_grid(coef_t)
amp = (obs_t.max() - obs_t.min()) / 2
print(f"mixed harmonics kept up to {MIXED}")
print(f"truth: rates per lag {rho_t[0]:.9f}, {rho_t[1]:.9f}; ratio {rho_t[1] / rho_t[0]:.9f}; function of two phases to {res_t / amp:.1e} of the amplitude")

last = None
for h in (0.04, 0.02, 0.01):
    obs, ang = record(heun, h, 20000)
    rho = rates(ang)
    coef, res = torus_fit(obs, rho)
    g = aligned_grid(coef)
    c1, c2 = rho_t[0] / rho[0] - 1, rho_t[1] / rho[1] - 1          # change of each period
    ratio_change = (rho[1] / rho[0]) / (rho_t[1] / rho_t[0]) - 1
    obs_change = float(np.abs(g - g_t).max()) / amp
    note = "" if last is None else f"; to previous step: ratio {ratio_change / last:.3f}"
    print(f"Heun step {h:5.2f}: function of two phases to {res / amp:.1e}; period changes {c1:+.3e}, {c2:+.3e}; "
          f"ratio of rates changes by {ratio_change:+.3e} = {ratio_change / h**2:+.3f} x step^2; observable change {obs_change:.2e}{note}")
    last = ratio_change
