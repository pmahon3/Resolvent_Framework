"""The recorded factor R(s) of batch 9 at full precision, through batch 9's own code path (its helper functions and
its lines for the condition number, copied verbatim); the rerun's printout has only three decimals.

Run (from this folder):  python3 -I batch9_full_digits.py
"""
import os

import numpy as np

here = os.path.dirname(os.path.abspath(__file__))
src_path = os.path.join(here, "..", "..", "check_limit_cycle_backward_error.py")
src = open(src_path).read().split("true_x, true_angle = record(")[0]
ns = {}
exec(src, ns)
record, rotation_per_lag, function_of_phase, aligned_profile = ns["record"], ns["rotation_per_lag"], ns["function_of_phase"], ns["aligned_profile"]
GRID = 4096
tx, ta = record(ns["rk4"], 0.002, 3000)
g = aligned_profile(function_of_phase(tx, rotation_per_lag(ta))[0], grid=GRID)
dphi = 1.0 / GRID
gp = np.gradient(np.concatenate([g[-2:], g, g[:2]]), dphi)[2:-2]
print(f"batch 9 profile period (lag 0.2 / rho): {0.2 / rotation_per_lag(ta):.10f}")
for frac in (0.05, 0.1, 0.2, 0.3, 0.4, 0.45, 0.48, 0.5, 0.52, 0.55, 0.6, 0.7, 0.8, 0.9, 0.95):
    s = int(round(frac * GRID))
    speed = np.hypot(gp, np.roll(gp, s))
    print(f"{frac:4.2f} {1.0 / speed.min():.8f}")
