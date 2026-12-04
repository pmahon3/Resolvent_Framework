"""Batch 6 of backward_error_explication_log.md: the contraction per period of a limit cycle, under a scheme.

van der Pol, mu = 1. For the truth, contraction per period = period * time average of mu (x^2 - 1) on the cycle.
For a scheme, it is minus the average log-determinant of the step map along its invariant curve, per turn.

Run:  python3 -I check_transient_backward_error.py
"""

import math

import numpy as np

MU = 1.0


def f(x, v):
    return v, MU * (1 - x * x) * v - x


def jac(x, v):
    return np.array([[0.0, 1.0], [-2 * MU * x * v - 1.0, MU * (1 - x * x)]])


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


def logdet_euler(x, v, h):
    return math.log(abs(np.linalg.det(np.eye(2) + h * jac(x, v))))


def logdet_heun(x, v, h):
    a, b = f(x, v)
    J1 = jac(x, v)
    J2 = jac(x + h * a, v + h * b)
    return math.log(abs(np.linalg.det(np.eye(2) + (h / 2) * (J1 + J2 @ (np.eye(2) + h * J1)))))


def weighted_mean(values):
    t = (np.arange(len(values)) + 0.5) / len(values)
    w = np.exp(-1.0 / (t * (1 - t)))
    return float((w * values).sum() / w.sum())


def run(step_fn, h, total_time, per_step, discard_time=300.0):
    """Along the attractor: the turns per step and the mean of a per-step quantity (both by smooth weighted averages)."""
    x, v = 2.0, 0.0
    for _ in range(round(discard_time / h)):
        x, v = step_fn(x, v, h)
    n = round(total_time / h)
    turn, q = np.empty(n), np.empty(n)
    prev = math.atan2(v, x)
    for i in range(n):
        q[i] = per_step(x, v, h)
        x, v = step_fn(x, v, h)
        now = math.atan2(v, x)
        d = now - prev
        d -= 2 * math.pi * round(d / (2 * math.pi))
        turn[i] = abs(d) / (2 * math.pi)
        prev = now
    return weighted_mean(turn), weighted_mean(q)


rho, mean_div = run(rk4, 0.002, 1500.0, lambda x, v, h: MU * (x * x - 1))
T = 0.002 / rho
C = T * mean_div
print(f"truth: period {T:.8f}; contraction per period {C:.8f}  (rate of return {C / T:.6f} per unit time)")

for name, fn, ld in (("explicit Euler", euler, logdet_euler), ("Heun", heun, logdet_heun)):
    last = None
    for h in (0.04, 0.02, 0.01):
        rho_s, mean_ld = run(fn, h, 3000.0, ld)
        T_s = h / rho_s
        C_s = -mean_ld / rho_s
        d_period, d_contr = T_s / T - 1, C_s / C - 1
        note = "" if last is None else f"   ratio to the previous step {d_contr / last:.3f}"
        print(f"{name:14s} step {h:5.2f}: period change {d_period:+.3e}; contraction per period {C_s:.6f}, change {d_contr:+.3e}{note}")
        last = d_contr
