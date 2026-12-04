"""Item A, item 4: is kappa_g the noise amplification of the phase read from a noisy delay vector?
Independent route: add i.i.d. Gaussian noise (sd sigma) to each sample of the window-w delay vector at phase phi0,
read the phase back by nonlinear least squares onto the true delay curve (nearest point, local search), and compare
sd(phase error)/sigma with kappa_g(phi0) = 1/||J_w(phi0)||.

Run (from this folder):  python3 -I noise_mc.py
"""

import os
import sys

import numpy as np
from scipy.optimize import minimize_scalar

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from vdp_cycle import cycle, shift, at_phase  # noqa: E402

c = cycle(1.0, n=2048)
x, xp = c["x"], c["xp"]
rng = np.random.default_rng(20261203)
sigma, M = 1e-4, 400
print(" lag  | w | phi0  | kappa_g = 1/||J|| | sd(phase error)/sigma | ratio")
for s in (0.2, 0.48):
    for w in (2, 3):
        for phi0 in (0.0, 0.13, 0.37):
            D0 = np.array([at_phase(x, phi0 + k * s)[0] for k in range(w)])
            J = np.array([at_phase(xp, phi0 + k * s)[0] for k in range(w)])
            kap = 1 / np.linalg.norm(J)
            err = []
            for _ in range(M):
                y = D0 + sigma * rng.standard_normal(w)
                fun = lambda p: sum((at_phase(x, p + k * s)[0] - y[k]) ** 2 for k in range(w))
                r = minimize_scalar(fun, bounds=(phi0 - 0.01, phi0 + 0.01), method="bounded",
                                    options={"xatol": 1e-12})
                err.append(r.x - phi0)
            amp = np.std(err) / sigma
            print(f" {s:4.2f} | {w} | {phi0:4.2f}  | {kap:12.5f}      | {amp:12.5f}          | {amp / kap:.3f}")
print(f"(M = {M} draws each: the ratio's sampling sd is about 1/sqrt(2M) = {1 / np.sqrt(2 * M):.3f})")
