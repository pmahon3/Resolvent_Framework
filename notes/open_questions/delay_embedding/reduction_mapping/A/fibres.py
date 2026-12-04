"""Item A, item 3 (window monotonicity and saturation) and P8 (set-level reading at half a period).
P6, P8 of REDUCTION_MAPPING_A_2026-12-03.md; also a check that the w = 4 Jacobian of set (c) has no singular phase.

Phase fibre: phases sharing a delay vector (global). Saturation (statements 3.2): the last sample of the
window-(w+1) vector is a function of the first w, tested as max |dy_w| over pairs with ||dD_w|| < eta, eta -> 0.

Run (from this folder):  python3 -I fibres.py
"""

import os
import sys

import numpy as np
from scipy.spatial import cKDTree

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from vdp_cycle import cycle, shift  # noqa: E402

LAGS = [0.05, 0.1, 0.2, 0.3, 0.4, 0.45, 0.48, 0.5, 0.52, 0.55, 0.6, 0.7, 0.8, 0.9, 0.95]
N = 4096
c = cycle(1.0, n=N)
x, xp, T = c["x"], c["xp"], c["T"]
amp = (x.max() - x.min()) / 2


def delay(s, w, xs=x):
    return np.stack([shift(xs, k * s) for k in range(w)], 1)


def far_min_distance(D, sep=0.05):
    """min ||D_i - D_j|| over pairs at circular phase distance >= sep (chunked; no N x N array)."""
    n = len(D)
    best, arg = np.inf, None
    idx = np.arange(n)
    for a in range(0, n, 64):
        blk = D[a:a + 64]
        d = np.sqrt(((blk[:, None, :] - D[None, :, :]) ** 2).sum(-1))
        ph = np.abs((idx[a:a + 64, None] - idx[None, :] + n // 2) % n - n // 2) / n
        d[ph < sep] = np.inf
        i = np.unravel_index(np.argmin(d), d.shape)
        if d[i] < best:
            best, arg = float(d[i]), (a + i[0], i[1])
    return best, arg


def segments_cross(P):
    """Count proper crossings of the closed polyline P (2-d), non-adjacent segments only."""
    A, B = P, np.roll(P, -1, 0)
    n = len(P)
    count = 0
    for a in range(0, n, 64):
        a1, b1 = A[a:a + 64, None, :], B[a:a + 64, None, :]
        a2, b2 = A[None], B[None]
        def orient(p, q, r):
            return (q[..., 0] - p[..., 0]) * (r[..., 1] - p[..., 1]) - (q[..., 1] - p[..., 1]) * (r[..., 0] - p[..., 0])
        o1, o2 = orient(a1, b1, a2), orient(a1, b1, b2)
        o3, o4 = orient(a2, b2, a1), orient(a2, b2, b1)
        cr = (o1 * o2 < 0) & (o3 * o4 < 0)
        ii = np.arange(a, min(a + 64, n))[:, None]
        jj = np.arange(n)[None]
        gap = np.abs((ii - jj + n // 2) % n - n // 2)
        cr &= gap >= 2
        count += int(cr.sum())
    return count // 2


def next_sample_spread(s, w, eta):
    """max |y_w(i) - y_w(j)| over pairs with ||D_w(i) - D_w(j)|| < eta (D_w = first w samples)."""
    Dw = delay(s, w + 1)
    tree = cKDTree(Dw[:, :w])
    pairs = tree.query_pairs(eta, output_type="ndarray")
    if len(pairs) == 0:
        return 0.0
    return float(np.abs(Dw[pairs[:, 0], w] - Dw[pairs[:, 1], w]).max())


print(f"amplitude {amp:.5f}; N = {N} phases")
print("\nPhase fibre: min ||D_w(phi) - D_w(phi')|| / amplitude over pairs at phase distance >= 0.05 turn"
      " (0 = a second phase in the fibre); window-2 curve self-crossings")
print(" lag  |  w=1     |  w=2     |  w=3     |  w=4     | w=2 crossings (polyline, N=4096)")
for s in LAGS:
    vals = [far_min_distance(delay(s, w)[::2])[0] / amp for w in (1, 2, 3, 4)]   # 2048 phases for the pair search
    cr = segments_cross(delay(s, 2))
    print(f" {s:4.2f} | " + " | ".join(f"{v:8.2e}" for v in vals) + f" | {cr}")

print("\nSaturation (statements 3.2): max |next sample difference| / amplitude among pairs with ||dD_w|| < eta*amp")
print(" lag  | w | eta=0.04 | eta=0.02 | eta=0.01 | eta=0.005 | verdict (function if it falls ~ with eta)")
for s in LAGS:
    for w in (1, 2, 3):
        sp = [next_sample_spread(s, w, e * amp) / amp for e in (0.04, 0.02, 0.01, 0.005)]
        fn = sp[-1] < 0.05 and sp[-1] < 0.6 * sp[0]
        print(f" {s:4.2f} | {w} | " + " | ".join(f"{v:8.2e}" for v in sp) + f" | {'function' if fn else 'NOT a function'}")

print("\nP8: the reconstruction as a set, window 2. Hausdorff distance between S(s+d) and S(s-d), / amplitude")
print(" lag  | d=0.01   | d=0.005  | d=0.0025 | slope (log-log) | d_H(S(s+d), S(s)) at d=0.0025")


def hausdorff(P, Q):
    return max(cKDTree(Q).query(P)[0].max(), cKDTree(P).query(Q)[0].max())


x16 = cycle(1.0, n=16384)["x"]
for s in (0.2, 0.48, 0.5):
    hs = [hausdorff(delay(s + d, 2, x16), delay(s - d, 2, x16)) / amp for d in (0.01, 0.005, 0.0025)]
    slope = np.polyfit(np.log([0.01, 0.005, 0.0025]), np.log(hs), 1)[0]
    base = hausdorff(delay(s + 0.0025, 2, x16), delay(s, 2, x16)) / amp
    print(f" {s:4.2f} | " + " | ".join(f"{h:8.2e}" for h in hs) + f" | {slope:5.2f}           | {base:8.2e}")
print(f" grid spacing along the curve, max ||D(i+1)-D(i)||/amp at s=0.5: "
      f"{np.linalg.norm(np.diff(delay(0.5, 2, x16), axis=0), axis=1).max() / amp:.1e}")
