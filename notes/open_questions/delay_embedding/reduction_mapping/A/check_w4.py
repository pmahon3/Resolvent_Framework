"""Item A, P5: does the effective Jacobian of set (c), columns (phase, mu at fixed rho, rho), lose rank at some phase?
Smallest singular value, minimised over phase, at two grid sizes (a true zero shows as a minimum that keeps falling
with refinement; a positive minimum stays put). Windows 3 and 4.

Run (from this folder):  python3 -I check_w4.py
"""

import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from vdp_cycle import cycle, shift  # noqa: E402

LAGS = [0.05, 0.1, 0.2, 0.3, 0.4, 0.45, 0.48, 0.5, 0.52, 0.55, 0.6, 0.7, 0.8, 0.9, 0.95]
d = 1e-4
res = {}
for n in (2048, 16384):
    c, cp, cm = cycle(1.0, n=n), cycle(1.0 + d, n=n), cycle(1.0 - d, n=n)
    xp, dm = c["xp"], (cp["x"] - cm["x"]) / (2 * d)
    for s in LAGS:
        for w in (3, 4):
            cols = []
            for k in range(w):
                a, b = shift(xp, k * s), shift(dm, k * s)
                cols.append(np.stack([a, b, k * a], 1))
            J = np.stack(cols, 1)                                  # n x w x 3
            S = np.linalg.svd(J, compute_uv=False)
            res[(n, s, w)] = (S[:, -1].min(), np.median(S[:, 0]))
print(" lag  | w=3 min sigma_3 (n=2048, 16384) | w=4 min sigma_3 (n=2048, 16384) | median sigma_1 (w=4)")
for s in LAGS:
    a3, b3 = res[(2048, s, 3)][0], res[(16384, s, 3)][0]
    a4, b4 = res[(2048, s, 4)][0], res[(16384, s, 4)][0]
    print(f" {s:4.2f} | {a3:9.2e}  {b3:9.2e}               | {a4:9.2e}  {b4:9.2e}               | {res[(16384, s, 4)][1]:.2f}")
