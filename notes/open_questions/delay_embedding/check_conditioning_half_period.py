"""Check on batch 9: is the condition number at a lag of half a period finite? (see the log, 2026-11-27)

Run:  python3 -I check_conditioning_half_period.py
"""

import numpy as np

src = open("check_limit_cycle_backward_error.py").read().split("true_x, true_angle = record(")[0]
ns = {}
exec(src, ns)
tx, ta = ns["record"](ns["rk4"], 0.002, 3000)
coef = ns["function_of_phase"](tx, ns["rotation_per_lag"](ta))[0]
for grid in (2048, 4096, 8192, 16384, 32768):
    g = ns["aligned_profile"](coef, grid=grid)
    amp = (g.max() - g.min()) / 2
    odd = np.abs(g + np.roll(g, grid // 2)).max() / amp
    gp = np.gradient(np.concatenate([g[-2:], g, g[:2]]), 1.0 / grid)[2:-2]
    speed = np.hypot(gp, np.roll(gp, grid // 2))
    print(f"grid {grid:6d}: largest |x(half a period later) + x| / amplitude = {odd:.2e};  one over the smallest speed = {1 / speed.min():.1f}")
