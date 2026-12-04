"""Batch 9 of backward_error_explication_log.md: conditioning of what is read off a delay record.

van der Pol cycle, Heun at step 0.04; the phase is read from a delay vector of two values, at a range of lags.

Run:  python3 -I check_conditioning_backward_error.py
"""

import math

import numpy as np

src = open("check_limit_cycle_backward_error.py").read().split("true_x, true_angle = record(")[0]
ns = {}
exec(src, ns)
record, rotation_per_lag, function_of_phase, aligned_profile = ns["record"], ns["rotation_per_lag"], ns["function_of_phase"], ns["aligned_profile"]

GRID = 4096
tx, ta = record(ns["rk4"], 0.002, 3000)
g = aligned_profile(function_of_phase(tx, rotation_per_lag(ta))[0], grid=GRID)
sx, sa = record(ns["heun"], 0.04, 20000)
gs = aligned_profile(function_of_phase(sx, rotation_per_lag(sa))[0], grid=GRID)
amp = (g.max() - g.min()) / 2
backward = float(np.abs(gs - g).max())
print(f"change of observable (the backward error once the clock is matched): {backward:.3e}  ({backward / amp:.2e} of the amplitude)")

dphi = 1.0 / GRID
gp = np.gradient(np.concatenate([g[-2:], g, g[:2]]), dphi)[2:-2]            # derivative with respect to phase (in turns)

print(" lag/period | condition number | largest phase error | bound: cond x sqrt2 x backward | error / bound")
rows = []
for frac in (0.05, 0.1, 0.2, 0.3, 0.4, 0.45, 0.48, 0.5, 0.52, 0.55, 0.6, 0.7, 0.8, 0.9, 0.95):
    s = int(round(frac * GRID))
    C = np.stack([g, np.roll(g, s)], 1)             # true delay curve, indexed by phase
    Cs = np.stack([gs, np.roll(gs, s)], 1)          # simulated delay curve at the matched clock
    speed = np.hypot(gp, np.roll(gp, s))
    cond = 1.0 / speed.min()
    # read the phase of each simulated point from the true curve: nearest point within a window around its own
    # phase, refined below the grid spacing by projecting onto the curve's tangent there (the first run of this
    # script stopped at the grid spacing, 2.4e-4, which is as large as the errors themselves; see the log)
    half = GRID // 25
    T = np.stack([gp, np.roll(gp, s)], 1)           # tangent of the true curve, per turn of phase
    err = 0.0
    for i in range(0, GRID, 4):
        idx = (i + np.arange(-half, half + 1)) % GRID
        d = np.hypot(C[idx, 0] - Cs[i, 0], C[idx, 1] - Cs[i, 1])
        j = idx[int(np.argmin(d))]
        fine = float((Cs[i] - C[j]) @ T[j]) / max(float(T[j] @ T[j]), 1e-30)
        off = ((j - i + GRID // 2) % GRID - GRID // 2) * dphi + fine
        err = max(err, abs(off))
    bound = cond * math.sqrt(2) * backward
    rows.append((frac, cond, err, bound))
    print(f"   {frac:5.2f}    |   {cond:11.3f}    |     {err:.3e}       |        {bound:.3e}             |   {err / bound:.3f}")
ok = [r for r in rows if r[1] < 50]
print(f"lags with condition number below 50: {len(ok)} of {len(rows)}; largest error/bound among them: {max(r[2] / r[3] for r in ok):.3f}")
worst = max(rows, key=lambda r: r[1])
print(f"largest condition number at lag/period = {worst[0]}; largest phase error at lag/period = {max(rows, key=lambda r: r[2])[0]}")
