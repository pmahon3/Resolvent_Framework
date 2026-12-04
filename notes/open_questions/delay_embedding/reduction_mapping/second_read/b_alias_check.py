"""Second read, item B: aliasing, torus relabelling, the per-time remainder, the cube observable.

(1) Euler oscillator (step 0.1, lag 5 steps, observable x): growth and rotation per lag from the Euler matrix power;
    sigma/omega on the branches omega*tau = +-rot + 2 pi k; window-3 delay records of the Euler lag map and of the
    flow A' = sigma' I + omega' J at lag tau' (omega' = 1), observable x or x composed with a reflection, compared.
(2) Per-time remainder with the lag free: |A' - J|_F along the branches (omega' = 1, sigma' = growth/tau').
(3) Two frequencies: the per-time change needed to match any rotation vector at a long lag tau' is <= pi/tau'.
(4) Torus: relabelled and aliased records, 200 starts x 5000 lags.
(5) Cube observable: x -> lam x observed through x, against y -> lam^(1/3) y observed through y^3.
(6) Period-ratio aliasing: two decoupled cycles, periods (1, 2) at lag 0.1 against (1, 22) at lag 1.1.
Run: perl -e 'alarm shift; exec @ARGV' 60 python3 -I b_alias_check.py
"""
import numpy as np
from scipy.linalg import expm

Jm = np.array([[0.0, 1.0], [-1.0, 0.0]])
M5 = np.linalg.matrix_power(np.eye(2) + 0.1 * Jm, 5)
ev = np.linalg.eigvals(M5)[0]
grow, rot = np.log(abs(ev)), abs(np.angle(ev))
print(f"(1) growth/lag {grow:.6f}, rotation/lag {rot:.6f}")
rng = np.random.default_rng(1)
X0 = rng.standard_normal((2, 50))


def rec(T, h, X):
    return np.vstack([h @ np.linalg.matrix_power(T, k) @ X for k in range(3)])


R0 = rec(M5, np.array([[1.0, 0.0]]), X0)
for k in range(0, 4):
    for sgn in (+1, -1):
        wt = sgn * rot + 2 * np.pi * k
        if wt <= 0:
            continue
        tau = wt  # omega' = 1
        sig = grow / tau
        T = expm(tau * (sig * np.eye(2) + Jm))
        # conjugacy P from Euler lag map to flow lag map: identity if rotations agree mod 2 pi, reflection otherwise
        P = np.eye(2) if sgn > 0 else np.diag([1.0, -1.0])
        h = np.array([[1.0, 0.0]]) @ np.linalg.inv(P)
        Rk = rec(T, h, P @ X0)
        print(f"   branch {sgn:+d}rot+2pi*{k}: tau'={tau:8.4f} sigma/omega={sig:.6f} |A'-J|_F={np.sqrt(2)*sig:.5f}"
              f"  records differ by {np.max(np.abs(Rk - R0)):.1e}")

print("(3) two frequencies: needed per-time change to hit target rotations at lag tau' (bound pi/tau')")
w = np.array([1.0, (1 + 5 ** 0.5) / 2]); target = np.array([0.0308, 0.0494]) * 2 * np.pi  # any target
for tau in (10.0, 100.0, 1000.0):
    d = (target - w * tau + np.pi) % (2 * np.pi) - np.pi
    print(f"   tau'={tau:7.1f}: max |delta omega| = {np.max(np.abs(d / tau)):.2e}")

print("(4) torus")
w1, w2, tau = 1.0, (1 + 5 ** 0.5) / 2, 0.7
ph = rng.uniform(0, 2 * np.pi, (200, 2)); n = np.arange(5000)
a = np.cos(ph[:, :1] + w1 * tau * n) + np.cos(ph[:, 1:] + w2 * tau * n)
psi = np.column_stack([ph[:, 0], ph[:, 1] - ph[:, 0]])
b = np.cos(psi[:, :1] + w1 * tau * n) + np.cos(psi[:, :1] + psi[:, 1:] + (w1 + (w2 - w1)) * tau * n)
w1a = w1 + 2 * np.pi / tau
c = np.cos(ph[:, :1] + w1a * tau * n) + np.cos(ph[:, 1:] + w2 * tau * n)
print(f"   relabel ratio {w2/w1:.6f} -> {(w2-w1)/w1:.6f}: records differ by {np.max(np.abs(a-b)):.1e}")
print(f"   alias ratio -> {w2/w1a:.6f}: records differ by {np.max(np.abs(a-c)):.1e}")

print("(5) cube observable")
lam = 0.346456 ** 3
x = rng.uniform(-1, 1, 1000)
r1 = np.vstack([lam ** k * x for k in range(4)])
y = np.cbrt(x)
r2 = np.vstack([(lam ** (k / 3) * y) ** 3 for k in range(4)])
print(f"   multipliers {lam:.6f} vs {lam**(1/3):.6f}; records differ by {np.max(np.abs(r1-r2)):.1e};"
      f" second delay map y -> (y^3, ...) injective, derivative 0 at y = 0")

print("(6) two cycles, lag-map rotations mod 1")
print(f"   periods (1,2) lag 0.1: {np.mod([0.1/1, 0.1/2], 1)};  periods (1,22) lag 1.1: {np.mod([1.1/1, 1.1/22], 1)}")

print("(7) true system with growth sigma0 = -0.1 (A = sigma0 I + J): per-time distance on each branch, tau' optimised")
from scipy.optimize import minimize_scalar
s0 = -0.1
A0 = s0 * np.eye(2) + Jm
ev7 = np.linalg.eigvals(np.linalg.matrix_power(np.eye(2) + 0.1 * A0, 5))[0]
g7, r7 = np.log(abs(ev7)), abs(np.angle(ev7))
for k in range(0, 6):
    for sgn in (+1, -1):
        wt = sgn * r7 + 2 * np.pi * k
        if wt <= 0:
            continue
        d = lambda t: np.sqrt(2 * ((g7 / t - s0) ** 2 + (wt / t - 1) ** 2))
        res = minimize_scalar(d, bounds=(0.05, 200), method="bounded")
        print(f"   branch {sgn:+d}rot+2pi*{k}: best tau'={res.x:8.3f}  |A'-A0|_F={res.fun:.5f}  (floor sqrt2|sigma0| = {np.sqrt(2)*abs(s0):.5f})")
