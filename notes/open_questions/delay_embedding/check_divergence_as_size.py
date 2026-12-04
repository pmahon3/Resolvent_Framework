"""Batch 11 of backward_error_explication_log.md: Kullback-Leibler divergence of pair laws as a size for a backward error.

Double well, Euler-Maruyama, as in check_noise_backward_error.py (its functions are loaded, not retyped).

Run:  python3 -I check_divergence_as_size.py
"""

import numpy as np

src = open("check_noise_backward_error.py").read().split("one = np.ones_like(x)")[0]
ns = {}
exec(src, ns)
x, a, kernel, power, exact_step, SIG, LAG = ns["x"], ns["a"], ns["kernel"], ns["power"], ns["exact_step"], ns["SIG"], ns["LAG"]
one = np.ones_like(x)


def lag_law(K_step, k):
    """Stationary law and lag transition matrix, made strictly a probability kernel."""
    K = np.clip(power(K_step, k), 0, None)
    K /= K.sum(1, keepdims=True)
    pi = np.clip(power(K, 4096)[len(x) // 2], 0, None)
    return pi / pi.sum(), K


def kl(p, q):
    m = p > 1e-30
    return float((p[m] * np.log(p[m] / np.maximum(q[m], 1e-300))).sum())


def divergence(A, B):
    """KL of the pair law of A from that of B: (stationary part, transition part)."""
    (pa, Ka), (pb, Kb) = A, B
    m = Ka > 1e-30
    rows = np.where(m, Ka * np.log(np.where(m, Ka, 1.0) / np.maximum(Kb, 1e-300)), 0.0).sum(1)
    return kl(pa, pb), float(pa @ rows)


last = None
for d in (0.04, 0.02, 0.01):
    k = round(LAG / d)
    da, dda = 1 - 3 * x**2, -6 * x
    drift_m = a(x) - (d / 2) * (a(x) * da + SIG**2 * dda / 2)
    var_m = SIG**2 * (1 - d * da)
    scheme = lag_law(kernel(a(x), SIG**2 * one, d), k)
    orig = lag_law(exact_step(a(x), SIG**2 * one, d, 16)[0], k)
    orig2 = lag_law(exact_step(a(x), SIG**2 * one, d, 32)[0], k)
    mod = lag_law(exact_step(drift_m, var_m, d, 16)[0], k)
    mod2 = lag_law(exact_step(drift_m, var_m, d, 32)[0], k)
    so, sm, mo, os_ = divergence(scheme, orig), divergence(scheme, mod), divergence(mod, orig), divergence(orig, scheme)
    floor = max(sum(divergence(orig, orig2)), sum(divergence(mod, mod2)))
    tot = lambda t: t[0] + t[1]
    print(f"step {d:5.2f}  (floor between refinement levels {floor:.1e})")
    print(f"   simulated from original: {tot(so):.4e}  (stationary part {so[0]:.3e}, transition part {so[1]:.3e});  other direction {tot(os_):.4e}, ratio {tot(os_) / tot(so):.3f}")
    print(f"   simulated from modified: {tot(sm):.4e}  (stationary part {sm[0]:.3e}, transition part {sm[1]:.3e})")
    print(f"   modified from original:  {tot(mo):.4e};  simulated-from-original divided by this {tot(so) / tot(mo):.4f}")
    if last:
        print(f"   factors per halving: from original {last[0] / tot(so):.2f}, from modified {last[1] / tot(sm):.2f}")
    last = (tot(so), tot(sm))
