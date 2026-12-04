"""Item A, parameter set (a): theta = phase on the cycle; claim g = phase. P1, P2, P3 of REDUCTION_MAPPING_A_2026-12-03.md.

kappa_g(phi) = sup{|Dg v| : ||J v|| <= 1} with J = (x'(phi + k s))_k, Dg = 1, i.e. 1/||J||. Max over phi is compared
with the recorded factor R(s) of batch 9 (full digits: batch9_full_digits_output.txt).

Run (from this folder):  python3 -I kappa_phase.py
"""

import os
import sys

import numpy as np
from scipy.optimize import brentq, minimize_scalar

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from vdp_cycle import cycle, shift, at_phase  # noqa: E402

LAGS = [0.05, 0.1, 0.2, 0.3, 0.4, 0.45, 0.48, 0.52, 0.55, 0.6, 0.7, 0.8, 0.9, 0.95]
REC = {}
for line in open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "batch9_full_digits_output.txt")):
    p = line.split()
    if len(p) == 2:
        REC[round(float(p[0]), 2)] = float(p[1])

N = 8192
c = cycle(1.0, n=N)
T, xp, x = c["T"], c["xp"], c["x"]
amp = (x.max() - x.min()) / 2
print(f"period T = {T:.10f}, amplitude {amp:.6f}, |x(phi+1/2)+x(phi)|max/amp = {np.abs(shift(x, 0.5) + x).max() / amp:.1e}")


def speed2(phi, s, w):
    return sum(at_phase(xp, phi + k * s)[0] ** 2 for k in range(w))


def max_kappa(s, w):
    """Max over phase of 1/||J_w||: grid minimum of the speed, refined by a bounded 1-d minimisation."""
    sp = np.sqrt(sum(shift(xp, k * s) ** 2 for k in range(w)))
    i = int(np.argmin(sp))
    r = minimize_scalar(lambda p: speed2(p, s, w), bounds=((i - 2) / N, (i + 2) / N), method="bounded",
                        options={"xatol": 1e-12})
    return 1 / np.sqrt(min(r.fun, sp[i] ** 2)), sp.max()


print("\nP1/P3: max over phase of kappa_g (phase claim, theta = phase), exact lag, derivative from v")
print(" lag  | R(s) batch 9 | w=2 exact | rel diff | w=2 batch-9 route (4096 grid, rounded lag, np.gradient) | rel diff | w=3 exact")
rows = []
G = 4096
xg = x[:: N // G]
dphi = 1.0 / G
gp = np.gradient(np.concatenate([xg[-2:], xg, xg[:2]]), dphi)[2:-2]
for s in LAGS:
    k2, _ = max_kappa(s, 2)
    k3, _ = max_kappa(s, 3)
    sr = int(round(s * G))
    route = 1 / np.hypot(gp, np.roll(gp, -sr)).min()  # batch 9 used np.roll(g, s) on an aligned profile; same min by F2
    R = REC[s]
    rows.append((s, R, k2, route, k3))
    print(f" {s:4.2f} |   {R:9.5f}    | {k2:8.4f}  | {abs(k2 - R) / R:7.2%}  |   {route:8.4f}"
          f"                                            | {abs(route - R) / R:7.3%}  | {k3:8.4f}")
print(f"largest rel diff exact vs R: {max(abs(r[2] - r[1]) / r[1] for r in rows):.3%};"
      f"  route vs R: {max(abs(r[3] - r[1]) / r[1] for r in rows):.3%}")
print(f"w=3 below w=2 at all 14 lags: {all(r[4] < r[2] for r in rows)}; ratio w3/w2 range "
      f"{min(r[4] / r[2] for r in rows):.3f}..{max(r[4] / r[2] for r in rows):.3f}")
print("four independent classes (F2):", sorted({round(r[2], 6) for r in rows}))

print("\nP2: half period. Roots of x' are phi = 0 (max of x, by construction) and the half-period point.")
for w in (2, 3):
    sp_max = np.sqrt(sum(shift(xp, k * 0.5) ** 2 for k in range(w))).max()
    for root_guess in (0.0, 0.5):
        phis = brentq(lambda p: at_phase(xp, p)[0], root_guess - 1e-3, root_guess + 1e-3, xtol=1e-15)
        J = np.array([at_phase(xp, phis + k * 0.5)[0] for k in range(w)])
        print(f" w={w}: root of x' at phi={phis:+.3e}: J = {np.array2string(J, precision=2)}, ||J||/max||J|| = "
              f"{np.linalg.norm(J) / sp_max:.1e}  (kappa_g = 1/||J|| = {1 / np.linalg.norm(J):.2e}; max ||J|| {sp_max:.2f})")
# sign change of x' around phi = 0: the root exists by the intermediate value theorem, independent of the minimiser
print(f" sign of x' at phi = -1e-3, +1e-3: {np.sign(at_phase(xp, -1e-3)[0]):+.0f}, {np.sign(at_phase(xp, 1e-3)[0]):+.0f}")
print(f" v at the event (exact zero by construction): {c['y0'][1]:.1e};  x'(1/2) from dense output: "
      f"{T * c['sol'](T / 2)[1]:.2e}")
