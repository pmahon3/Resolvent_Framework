"""Batch 10 of backward_error_explication_log.md: do all periodic orbits of a chaotic system share one clock change?

Heun's first-order modified system  f + h^2 ( f''(f,f)/12 - f'f'f/6 )  stands in for the scheme.

Run:  python3 -I check_chaos_backward_error.py
"""

import math

import numpy as np

# ---------------------------------------------------------------- van der Pol (validation of the stand-in)
MU = 1.0


def vdp(s):
    x, v = s
    return np.array([v, MU * (1 - x * x) * v - x])


def vdp_modified(h):
    def F(s):
        x, v = s
        f = vdp(s)
        J = np.array([[0.0, 1.0], [-2 * MU * x * v - 1.0, MU * (1 - x * x)]])
        fpp = np.array([0.0, -2 * MU * v * f[0] * f[0] - 4 * MU * x * f[0] * f[1]])
        return f + h * h * (fpp / 12 - J @ (J @ f) / 6)
    return F


# ---------------------------------------------------------------- Lorenz
SIGMA, RHO, BETA = 10.0, 28.0, 8.0 / 3.0


def lorenz(s):
    x, y, z = s
    return np.array([SIGMA * (y - x), x * (RHO - z) - y, x * y - BETA * z])


def lorenz_modified(h):
    def F(s):
        x, y, z = s
        f = lorenz(s)
        J = np.array([[-SIGMA, SIGMA, 0.0], [RHO - z, -1.0, -x], [y, x, -BETA]])
        fpp = np.array([0.0, -2 * f[0] * f[2], 2 * f[0] * f[1]])
        return f + h * h * (fpp / 12 - J @ (J @ f) / 6)
    return F


def flow(F, s, T, dt=5e-4):
    n = max(1, int(math.ceil(T / dt)))
    h = T / n
    for _ in range(n):
        k1 = F(s); k2 = F(s + h * k1 / 2); k3 = F(s + h * k2 / 2); k4 = F(s + h * k3)
        s = s + h * (k1 + 2 * k2 + 2 * k3 + k4) / 6
    return s


def newton_orbit(F, guess, fixed):
    """Periodic orbit through a section where one coordinate is fixed. guess = (free coords..., period)."""
    n = len(guess) - 1
    u = np.array(guess, float)

    def residual(u):
        s0 = np.insert(u[:n], fixed[0], fixed[1])
        return flow(F, s0, u[n]) - s0

    for it in range(40):
        R = residual(u)
        if np.linalg.norm(R) < 1e-10:
            return u, np.linalg.norm(R), it
        Jn = np.empty((n + 1, n + 1))
        for j in range(n + 1):
            du = np.zeros(n + 1); du[j] = 1e-7
            Jn[:, j] = (residual(u + du) - R) / 1e-7
        step = np.linalg.solve(Jn, -R)
        u = u + step
    return u, np.linalg.norm(residual(u)), 40


# ---- 1. validation on van der Pol: section x = 0 would be awkward for Newton; use v = 0 (the turning point)
u0, r0, _ = newton_orbit(vdp, (2.0, 6.66), (1, 0.0))
print(f"van der Pol: period {u0[1]:.8f} (Newton residual {r0:.1e})")
measured = {0.04: -3.831e-4, 0.02: -1.002e-4, 0.01: -2.557e-5}      # batch 4, Heun's own period change
for h in (0.04, 0.02, 0.01):
    um, rm, _ = newton_orbit(vdp_modified(h), tuple(u0), (1, 0.0))
    c = um[1] / u0[1] - 1
    print(f"   step {h:5.2f}: modified system's period change {c:+.4e}; the scheme's own (batch 4) {measured[h]:+.4e}; ratio {c / measured[h]:.4f}")

# ---- 2. Lorenz: orbits through the section z = 27; starting points from memory, kept only if Newton converges
guesses = {"AB": (-13.763610682134, -19.578751942452, 1.558652210),
           "AAB": (-12.595115397689, -16.970525307084, 2.305907266),
           "AAAB": (-11.998523280062, -15.684254096883, 3.023583703),
           "AABB": (-12.915137970311, -17.673100611237, 3.084276778)}
found = {}
for name, g in guesses.items():
    u, r, it = newton_orbit(lorenz, g, (2, 27.0))
    ok = r < 1e-9 and abs(u[2] - g[2]) < 0.05
    print(f"Lorenz orbit {name}: period {u[2]:.9f}, residual {r:.1e}, {it} Newton steps{'' if ok else '   NOT ACCEPTED'}")
    if ok:
        found[name] = u
for h in (0.01, 0.005):
    cs = {}
    for name, u in found.items():
        um, rm, it = newton_orbit(lorenz_modified(h), tuple(u), (2, 27.0))
        if rm < 1e-9:
            cs[name] = um[2] / u[2] - 1
    vals = np.array(list(cs.values()))
    print(f"   Heun step {h}: relative period changes " + ", ".join(f"{k} {v:+.4e}" for k, v in cs.items()))
    print(f"      as multiples of step^2: " + ", ".join(f"{k} {v / h**2:+.3f}" for k, v in cs.items()) +
          f";  spread (max - min) / |mean| = {(vals.max() - vals.min()) / abs(vals.mean()):.3f}")
