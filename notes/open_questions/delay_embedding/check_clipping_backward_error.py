"""Batch 8 of backward_error_explication_log.md: a scheme that clips at zero.

dX = -(X - X0) dt + sig dW, reflecting wall. Euler-Maruyama with clipping against (i) the reflected system with the
wall at 0 and (ii) the reflected system with the wall moved to -BETA * sig * sqrt(step).

Run:  python3 -I check_clipping_backward_error.py
"""

import math

import numpy as np

SIG, X0, LAG, BETA = 0.7, 0.3, 0.2, 0.5826
DX, TOP = 0.004, 4.0
erf = np.vectorize(math.erf)


def Phi(z):
    return 0.5 * (1 + erf(z / math.sqrt(2)))


def drift(x):
    return -(x - X0)


def power(K, n):
    out, base = None, K
    while n:
        if n & 1:
            out = base if out is None else out @ base
        base = base @ base
        n >>= 1
    return out


def stationary(K):
    pi = power(K, 1 << 14)[K.shape[0] // 3]
    pi = np.clip(pi, 0, None)
    return pi / pi.sum()


def clipped_scheme(step):
    """States: index 0 is the point 0 itself; index j >= 1 is the cell ((j-1) DX, j DX), started from its midpoint."""
    n = round(TOP / DX)
    edges = DX * np.arange(n + 1)
    pts = np.concatenate([[0.0], (edges[:-1] + edges[1:]) / 2])
    mean, sd = pts + step * drift(pts), SIG * math.sqrt(step)
    cdf = Phi((edges[None, :] - mean[:, None]) / sd)
    K = np.concatenate([cdf[:, :1], np.diff(cdf, axis=1)], axis=1)        # mass at or below 0 goes to the point 0
    K[:, -1] += 1 - cdf[:, -1]
    return pts, K


def reflected_substep(wall, h):
    """Reflected Brownian motion with the drift frozen over a substep of length h, wall at `wall`. Cells of width DX."""
    n = round((TOP - wall) / DX)
    edges = wall + DX * np.arange(n + 1)
    pts = (edges[:-1] + edges[1:]) / 2
    mu, s = drift(pts)[:, None], SIG * math.sqrt(h)
    x, y = (pts - wall)[:, None], (edges - wall)[None, :]
    cdf = Phi((y - x - mu * h) / s) - np.exp(np.clip(2 * mu * y / SIG**2, -700, 50)) * Phi((-y - x - mu * h) / s)
    cdf[:, 0] = 0.0
    K = np.diff(cdf, axis=1)
    K = np.clip(K, 0, None)
    K[:, -1] += np.clip(1 - K.sum(1), 0, None)
    return pts, K / K.sum(1, keepdims=True)


def reflected_exact(wall, h):
    """Transition over one LAG of the reflected system, from substeps of fixed length h and h/2 (Richardson).
    The substep is kept long enough that one substep spreads over many grid cells; the first run of this script
    tied the substep to the simulation step and its reference was too coarse (see the log, batch 8)."""
    n1 = round(LAG / h)
    pts, K1 = reflected_substep(wall, LAG / n1)
    _, K2 = reflected_substep(wall, LAG / (2 * n1))
    return pts, 2 * power(K2, 2 * n1) - power(K1, n1)


def summary(pts, K_step, k):
    K_lag = power(K_step, k)
    pi = stationary(K_lag)
    mean = float(pi @ pts)
    lagcov = float(pi @ (pts * (K_lag @ pts))) - mean**2
    return pi, mean, lagcov


# the method's floor, on the true system
pts, Ka = reflected_exact(0.0, 0.008)
_, Kb = reflected_exact(0.0, 0.004)
_, ma, ca = summary(pts, Ka, 1)
_, mb, cb = summary(pts, Kb, 1)
print(f"true reflected system: mean {mb:.6f}, lag covariance {cb:.6f};  floor between refinement levels: mean {abs(ma - mb):.1e}, covariance {abs(ca - cb):.1e}")
true_mean, true_cov = mb, cb

last = None
for step in (0.04, 0.02, 0.01, 0.005):
    k = round(LAG / step)
    p_s, K_s = clipped_scheme(step)
    pi_s, m_s, c_s = summary(p_s, K_s, k)
    atom = float(pi_s[0])
    wall = -BETA * SIG * math.sqrt(step)
    p_w, K_w = reflected_exact(wall, 0.004)
    _, m_w, c_w = summary(p_w, K_w, 1)
    d0, dw = m_s - true_mean, m_s - m_w
    c0, cw = c_s - true_cov, c_s - c_w
    note = "" if last is None else f"\n      ratios to the previous step: point mass {atom / last[0]:.3f}; mean vs wall at 0 {d0 / last[1]:.3f}; mean vs moved wall {dw / last[2]:.3f}"
    print(f"step {step:6.3f}: point mass at 0 = {atom:.4f};  mean minus true {d0:+.5f}, minus moved-wall system {dw:+.5f};  "
          f"lag covariance minus true {c0:+.5f}, minus moved-wall {cw:+.5f}{note}")
    last = (atom, d0, dw)
