"""Batch 4 of backward_error_explication_log.md: where the backward error of a delay record sits on a limit cycle.

van der Pol, x'' = mu (1 - x^2) x' - x, mu = 1, observed through x at lag 0.2.

Run:  python3 -I check_limit_cycle_backward_error.py
"""

import math

import numpy as np

MU, LAG = 1.0, 0.2


def f(x, v):
    return v, MU * (1 - x * x) * v - x


def euler(x, v, h):
    a, b = f(x, v)
    return x + h * a, v + h * b


def heun(x, v, h):
    a1, b1 = f(x, v)
    a2, b2 = f(x + h * a1, v + h * b1)
    return x + h * (a1 + a2) / 2, v + h * (b1 + b2) / 2


def rk4(x, v, h):
    a1, b1 = f(x, v)
    a2, b2 = f(x + h * a1 / 2, v + h * b1 / 2)
    a3, b3 = f(x + h * a2 / 2, v + h * b2 / 2)
    a4, b4 = f(x + h * a3, v + h * b3)
    return x + h * (a1 + 2 * a2 + 2 * a3 + a4) / 6, v + h * (b1 + 2 * b2 + 2 * b3 + b4) / 6


def record(step_fn, h, n_lags, discard_time=300.0):
    """The observed sequence at the lag, and the unwrapped angle of (x, v), after the transient is discarded."""
    k = round(LAG / h)
    x, v = 2.0, 0.0
    for _ in range(round(discard_time / h)):
        x, v = step_fn(x, v, h)
    xs, angle, total = np.empty(n_lags), np.empty(n_lags), 0.0
    prev = math.atan2(v, x)
    for n in range(n_lags):
        xs[n], angle[n] = x, total
        for _ in range(k):
            x, v = step_fn(x, v, h)
            now = math.atan2(v, x)
            d = now - prev
            d -= 2 * math.pi * round(d / (2 * math.pi))
            total += d
            prev = now
    return xs, angle


def rotation_per_lag(angle):
    """Turns per lag, by a weighted average of the angle increments (smooth weights converge fast)."""
    d = np.diff(angle) / (2 * math.pi)
    t = (np.arange(len(d)) + 0.5) / len(d)
    w = np.exp(-1.0 / (t * (1 - t)))
    return abs(float((w * d).sum() / w.sum()))


def function_of_phase(xs, rho, harmonics=60):
    """Least-squares trigonometric fit of the sequence against the phase n * rho; returns coefficients and residual."""
    ph = 2 * math.pi * rho * np.arange(len(xs))
    cols = [np.ones_like(ph)]
    for j in range(1, harmonics + 1):
        cols += [np.cos(j * ph), np.sin(j * ph)]
    A = np.stack(cols, 1)
    coef, *_ = np.linalg.lstsq(A, xs, rcond=None)
    return coef, float(np.abs(A @ coef - xs).max())


def aligned_profile(coef, harmonics=60, grid=4096):
    """The function of phase on a grid, rotated so that the first harmonic has zero phase."""
    shift = math.atan2(coef[2], coef[1])
    th = 2 * math.pi * np.arange(grid) / grid
    g = np.full(grid, coef[0])
    for j in range(1, harmonics + 1):
        g += coef[2 * j - 1] * np.cos(j * (th + shift)) + coef[2 * j] * np.sin(j * (th + shift))
    return g


true_x, true_angle = record(rk4, 0.002, 3000)
rho_true = rotation_per_lag(true_angle)
coef_true, res_true = function_of_phase(true_x, rho_true)
g_true = aligned_profile(coef_true)
amp = (true_x.max() - true_x.min()) / 2
print(f"truth: period {LAG / rho_true:.8f}, amplitude {amp:.5f}, sequence is a function of phase to {res_true / amp:.1e} of the amplitude")

for name, fn in (("explicit Euler", euler), ("Heun", heun)):
    last = None
    for h in (0.04, 0.02, 0.01):
        xs, angle = record(fn, h, 20000)
        rho = rotation_per_lag(angle)
        coef, res = function_of_phase(xs, rho)
        g = aligned_profile(coef)
        clock = (LAG / rho) / (LAG / rho_true) - 1
        obs = float(np.abs(g - g_true).max()) / amp
        note = "" if last is None else f"   ratios to the previous step: clock {clock / last[0]:.3f}, observable {obs / last[1]:.3f}"
        print(f"{name:14s} step {h:5.2f}: function of phase to {res / amp:.1e};  clock change {clock:+.3e};  observable change {obs:.3e}{note}")
        last = (clock, obs)
