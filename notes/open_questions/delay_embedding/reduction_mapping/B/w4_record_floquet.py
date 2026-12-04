"""Work item B, addendum (section 5): the Floquet multiplier read through the record, two smooth observables.

Real rk4 stepper and field of check_limit_cycle_backward_error.py (loaded by ast). mu = 1.
Period from a long cycle record (rotation_per_lag of the window-2 delay angle, same file). Lag = period / 30.
Transient from (0.5, 0); window-3 delay vectors; distance of each to the cycle's window-3 delay curve (periodic cubic
spline through the stepper's own cycle, refined by a bounded scalar minimisation); multiplier per period d(n+30)/d(n).

Run:  perl -e 'alarm shift; exec @ARGV' 120 python3 -I w4_record_floquet.py
"""

import ast
import math
import os

import numpy as np
from scipy.interpolate import CubicSpline
from scipy.optimize import minimize_scalar

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.normpath(os.path.join(HERE, "..", "..", "check_limit_cycle_backward_error.py"))
tree = ast.parse(open(SRC).read())
keep = [n for n in tree.body if isinstance(n, (ast.Import, ast.ImportFrom, ast.FunctionDef))
        or (isinstance(n, ast.Assign) and {x.id for t in n.targets for x in ast.walk(t) if isinstance(x, ast.Name)} <= {"MU", "LAG"})]
NS = {}
exec(compile(ast.Module(body=keep, type_ignores=[]), SRC, "exec"), NS)
rk4, rotation_per_lag = NS["rk4"], NS["rotation_per_lag"]
assert NS["MU"] == 1.0

OBS = {"x": lambda x, v: x, "x + 0.5 v + 0.2 x v": lambda x, v: x + 0.5 * v + 0.2 * x * v}

# 1. period from a long cycle record (observable x, lag 0.2, 100 steps of 0.002)
x, v = 2.0, 0.0
for _ in range(150000):
    x, v = rk4(x, v, 0.002)
rec = []
for n in range(3000):
    rec.append(x)
    for _ in range(100):
        x, v = rk4(x, v, 0.002)
rec = np.array(rec); m = rec.mean()
r = rotation_per_lag(np.unwrap(np.arctan2(rec[1:] - m, rec[:-1] - m)))
T = 0.2 / r
tau, K = T / 30, 100
hstep = tau / K
print(f"period read from the record: {T:.8f}; lag = period/30 = {tau:.8f}; rk4 step {hstep:.6f}")

# 2. the stepper's own cycle, sampled every step over one period plus two lags
zc = []
for _ in range(30 * K * 20):
    x, v = rk4(x, v, hstep)
for j in range(30 * K + 2 * K + 1):
    zc.append((x, v)); x, v = rk4(x, v, hstep)
zc = np.array(zc)
print(f"closure of the sampled cycle after one period: {np.hypot(*(zc[30 * K] - zc[0])):.1e}")

for name, h in OBS.items():
    u = h(zc[:, 0], zc[:, 1])
    t = np.arange(30 * K + 1) * hstep
    D = np.stack([u[j * K: j * K + 30 * K + 1] for j in range(3)], 1)
    D[-1] = D[0]
    spl = CubicSpline(t, D, bc_type="periodic")
    # 3. transient
    x, v = 0.5, 0.0
    P = []
    for n in range(30 * 8 + 3):
        P.append(h(x, v))
        for _ in range(K):
            x, v = rk4(x, v, hstep)
    P = np.array(P)
    pts = np.stack([P[:-2], P[1:-1], P[2:]], 1)
    tt = t[:-1]; Dg = D[:-1]
    dist = []
    for p in pts:
        j = int(np.argmin(((Dg - p) ** 2).sum(1)))
        res = minimize_scalar(lambda s: ((spl(s % t[-1]) - p) ** 2).sum(), bounds=(tt[j] - 15 * hstep, tt[j] + 15 * hstep),
                              method="bounded", options={"xatol": 1e-13})
        dist.append(math.sqrt(res.fun))
    dist = np.array(dist)
    print("    distance every 10 lags:", np.array2string(dist[::10], precision=2))
    for label, lo, hi in (("registered window 1e-9..1e-1", 1e-9, 1e-1), ("revised window 3e-7..1e-2 (100 x the floor)", 3e-7, 1e-2)):
        lam = np.array([dist[n + 30] / dist[n] for n in range(len(dist) - 30) if lo < dist[n + 30] and dist[n] < hi])
        C = -np.log(lam)
        print(f"  observable {name:22s} {label}: {len(lam)} ratios; C = -ln(multiplier per period): "
              f"median {np.median(C):.5f}, range {C.min():.5f}..{C.max():.5f}")
print("system's own value (monodromy, w24_vdp_polynomial.py; log-det average, batch 6): 7.058933")
