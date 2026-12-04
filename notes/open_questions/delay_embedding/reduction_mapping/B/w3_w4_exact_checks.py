"""Work item B: exact-algebra checks for W3 (two frequencies on the torus) and the C0 part of W4 (radial power).

W3. Linear flow on the torus, phi' = (w1, w2), observed at lag tau.
  (i)  relabelling: psi = (phi1, phi2 - phi1), psi' = (w1, w2 - w1), observable cos psi1 + cos(psi1 + psi2), against
       phi with observable cos phi1 + cos phi2;
  (ii) aliasing: w1 -> w1 + 2 pi / tau;
  (iii) local: rho = (r1, r2, observable coefficients) with r = tau w (exact algebra); kappa of w2/w1, w1, tau.
W4 (C0 part). Normal form near a cycle: s' = w (mod 1), n' = -k n. Base observable h0(s, n) smooth. Pushed by the radial
  power n -> n|n|^(p-1): rate p k, observable h0(s, sign(m)|m|^(1/p)). Records compared to rounding; the multiplier per
  lag read off the record by the ratio of successive deviations from the cycle's record.

Run:  perl -e 'alarm shift; exec @ARGV' 120 python3 -I w3_w4_exact_checks.py
"""

import math

import numpy as np

rng = np.random.default_rng(3)
TWO_PI = 2 * math.pi

print("== W3 (i) relabelling and (ii) aliasing, 200 random starts, 5000 lags each")
w1, w2, tau = 1.0, (1 + math.sqrt(5)) / 2, 0.7
n = np.arange(5000)
worst_rel, worst_alias = 0.0, 0.0
for _ in range(200):
    p1, p2 = rng.uniform(0, TWO_PI, 2)
    s = np.cos(p1 + n * tau * w1) + np.cos(p2 + n * tau * w2)
    q1, q2 = p1, p2 - p1                                       # the start, relabelled
    s_rel = np.cos(q1 + n * tau * w1) + np.cos(q1 + q2 + n * tau * (w1 + (w2 - w1)))
    s_ali = np.cos(p1 + n * tau * (w1 + TWO_PI / tau)) + np.cos(p2 + n * tau * w2)
    worst_rel = max(worst_rel, np.abs(s - s_rel).max()); worst_alias = max(worst_alias, np.abs(s - s_ali).max())
print(f"  ratio of the data: {w2 / w1:.6f}; relabelled data: {(w2 - w1) / w1:.6f}; aliased data: {w2 / (w1 + TWO_PI / tau):.6f}")
print(f"  largest difference between records: relabelled {worst_rel:.1e}, aliased {worst_alias:.1e}")
# the bijection of starts makes the record SETS equal; check the window-3 sets directly too (Hausdorff on samples)
P = rng.uniform(0, TWO_PI, (1500, 2))
def win(w_a, w_b, starts, relab=False):
    out = []
    for k in range(3):
        if relab:
            out.append(np.cos(starts[:, 0] + k * tau * w_a) + np.cos(starts[:, 0] + starts[:, 1] + k * tau * (w_a + w_b)))
        else:
            out.append(np.cos(starts[:, 0] + k * tau * w_a) + np.cos(starts[:, 1] + k * tau * w_b))
    return np.stack(out, 1)
A = win(w1, w2, P); B = win(w1, w2 - w1, rng.uniform(0, TWO_PI, (1500, 2)), relab=True)
C = win(w1, w2 * 1.01, rng.uniform(0, TWO_PI, (1500, 2)))
def haus(X, Y):
    d = np.sqrt(((X[:, None, :] - Y[None, :, :]) ** 2).sum(-1))
    return max(d.min(1).max(), d.min(0).max())
print(f"  window-3 sets from independent random starts, Hausdorff distance: same data {haus(A, win(w1, w2, rng.uniform(0, TWO_PI, (1500, 2)))):.3f}, "
      f"relabelled {haus(A, B):.3f}, ratio changed by 1% {haus(A, C):.3f}  (sampling floor is the first number; at this sample size the test does not discriminate)")

print("== W3 (iii) local kernel, theta = (w1, w2, tau, a1, a2, b), rho = (tau w1, tau w2, a1, a2, b)")
th = np.array([w1, w2, tau, 1.0, 1.0, 0.3])
rho = lambda t: np.array([t[2] * t[0], t[2] * t[1], t[3], t[4], t[5]])
J = np.array([(rho(th + e) - rho(th - e)) / 2e-6 for e in np.eye(6) * 1e-6]).T
U, s, Vt = np.linalg.svd(J); r = int((s > 1e-6 * s[0]).sum()); ker = Vt[r:]
for name, g in (("w2/w1 (kind S)", lambda t: t[1] / t[0]), ("w1 (kind S)", lambda t: t[0]), ("tau", lambda t: t[2]),
                ("tau*w1 (kind J)", lambda t: t[2] * t[0])):
    dg = np.array([(g(th + e) - g(th - e)) / 2e-6 for e in np.eye(6) * 1e-6])
    leak = np.abs(ker @ dg).max() / np.linalg.norm(dg)
    kap = math.inf if leak > 1e-5 else np.linalg.norm(dg @ np.linalg.pinv(J, rcond=1e-6))
    print(f"  {name:18s} kappa {kap:.4g}  |Dg on ker J|/|Dg| {leak:.1e}")

print("== W4, C0 part: radial power in the normal coordinate (normal form s' = w, n' = -k n)")
w, k, tau = 0.15, 1.06, 1.0
h0 = lambda s, m: np.cos(TWO_PI * s) + 0.5 * m + 0.3 * m * np.cos(TWO_PI * s)
for p in (1.0, 2.0, 0.5, 1 / 3):
    worst, mults = 0.0, []
    for _ in range(50):
        s0, m0 = rng.uniform(0, 1), rng.uniform(-0.5, 0.5)
        nn = np.arange(60)
        base = h0(s0 + nn * w * tau, m0 * np.exp(-k * tau * nn))
        mp0 = math.copysign(abs(m0) ** p, m0)                   # the same start, in the pushed coordinate
        mp = mp0 * np.exp(-p * k * tau * nn)                     # pushed system: rate p k
        pushed = h0(s0 + nn * w * tau, np.sign(mp) * np.abs(mp) ** (1 / p))
        worst = max(worst, np.abs(base - pushed).max())
        dev = pushed - h0(s0 + nn * w * tau, 0.0 * nn)          # deviation from the cycle's record, from the record
        dev_c = dev / (0.5 + 0.3 * np.cos(TWO_PI * (s0 + nn * w * tau)))
        mults.append(np.nanmedian(dev_c[1:15] / dev_c[:14]))
    q = 1 / p
    smooth = ("smooth (odd power)" if abs(q - round(q)) < 1e-12 and round(q) % 2 == 1 else
              "C1, derivative zero on the cycle" if q > 1 else "continuous, not C1")
    if p == 1.0:
        smooth = "the base observable (p = 1)"
    print(f"  p = {p:.4f}: system multiplier per lag {math.exp(-p * k * tau):.6f}; read off the record {np.median(mults):.6f}; "
          f"records differ by {worst:.1e}; observable in the pushed coordinate: {smooth}")
