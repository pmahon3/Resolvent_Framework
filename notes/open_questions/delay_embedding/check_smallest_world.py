"""Batch 1, item 1 of backward_error_explication_log.md: the definitions in the smallest world.

World: dX = -lam X dt + sig dW, observed every Delta. Laws are stationary Gaussian AR(1) sequences, fixed by
(a, v): lag-one coefficient a in (0, 1) and variance v > 0. The class C is all such laws; the label map sends
(lam, sig^2) to a = exp(-lam Delta), v = sig^2 / (2 lam). Discrepancy: the Kullback-Leibler rate per observation.

Run:  python3 -I check_smallest_world.py
"""

import numpy as np


def law_exact(lam, sig2, Delta):
    return np.exp(-lam * Delta), sig2 / (2 * lam)


def law_euler(lam, sig2, Delta, k=1):
    """Euler-Maruyama with step Delta / k, observed every k steps."""
    d = Delta / k
    return (1 - lam * d) ** k, sig2 / (lam * (2 - lam * d))


def kl_rate(P, Q):
    """KL rate of AR(1) law P from AR(1) law Q (nats per observation). [HAND] expected KL of the transitions."""
    (aP, vP), (aQ, vQ) = P, Q
    qP, qQ = vP * (1 - aP**2), vQ * (1 - aQ**2)
    return 0.5 * (qP / qQ - 1 - np.log(qP / qQ) + (aP - aQ) ** 2 * vP / qQ)


def kl_window(P, Q, m):
    """KL between the m-window Gaussians, computed from the covariance matrices (independent route)."""
    def cov(law):
        a, v = law
        i = np.arange(m)
        return v * a ** np.abs(i[:, None] - i[None, :])
    SP, SQ = cov(P), cov(Q)
    M = np.linalg.solve(SQ, SP)
    return 0.5 * (np.trace(M) - m - np.linalg.slogdet(M)[1])


lam, sig2, Delta = 1.3, 0.49, 0.1
exact, euler = law_exact(lam, sig2, Delta), law_euler(lam, sig2, Delta)
print("exact law (a, v):", np.round(exact, 5), "  Euler law (a, v):", np.round(euler, 5))

# 1. the Euler law is in the class: it is the exact law of other labels
lam_t = -np.log(euler[0]) / Delta
sig2_t = 2 * lam_t * euler[1]
print(f"backward error of the Euler law relative to the class: {kl_rate(euler, law_exact(lam_t, sig2_t, Delta)):.1e}  (labels {lam_t:.4f}, {sig2_t:.4f} against {lam}, {sig2})")

# 2. the rate formula against the window route
r = kl_rate(euler, exact)
w = [kl_window(euler, exact, m) for m in (1, 2, 3, 50, 51)]
print(f"KL rate, Euler law from exact law with the same labels: {r:.6f};  window route, slope between m = 50 and 51: {w[4] - w[3]:.6f}")
print(f"window KL at m = 1, 2, 3: {w[0]:.6f}, {w[1]:.6f}, {w[2]:.6f}  (grows with the window)")

# 3. one currency: the sample size at which the step error equals the sampling tolerance p / (2 n), p = 2 labels
print(f"sample size at which the step error is as large as sampling error: n = {2 / (2 * r):.0f} observations")
for d in (0.05, 0.025):
    rr = kl_rate(law_euler(lam, sig2, d), law_exact(lam, sig2, d))
    print(f"   at step {d}: KL rate {rr:.6f}, n = {2 / (2 * rr):.0f}")

# 4. safe and fragile: Fisher information of the labels from the KL rate, for window 2 and beyond, and for window 1
def fisher(m_one):
    h = 1e-4
    th0 = np.array([lam, sig2])
    I = np.zeros((2, 2))
    f = (lambda th: 0.5 * (law_exact(*th, Delta)[1] / exact[1] - 1 - np.log(law_exact(*th, Delta)[1] / exact[1]))) if m_one else (lambda th: kl_rate(law_exact(*th, Delta), exact))
    for i in range(2):
        for j in range(2):
            ei, ej = np.eye(2)[i] * h, np.eye(2)[j] * h
            I[i, j] = (f(th0 + ei + ej) - f(th0 + ei - ej) - f(th0 - ei + ej) + f(th0 - ei - ej)) / (4 * h * h)
    return I
I2, I1 = fisher(False), fisher(True)
print("information per observation in (lam, sig^2), whole record:", np.round(I2, 3).tolist(), " eigenvalues", np.round(np.linalg.eigvalsh(I2), 4))
print("information per observation, window of length 1 only:     ", np.round(I1, 3).tolist(), " eigenvalues", np.round(np.linalg.eigvalsh(I1), 6))
d_theta = np.array([lam_t - lam, sig2_t - sig2])
print(f"consistency: half the quadratic form of the label shift = {0.5 * d_theta @ I2 @ d_theta:.6f}  against the KL rate {kl_rate(exact, euler):.6f} (exact from Euler) and {r:.6f} (Euler from exact)")
fibre = np.array([lam, sig2]) / np.hypot(lam, sig2)   # direction along which v = sig^2 / (2 lam) is unchanged
print(f"window 1: information along the fibre direction (lam, sig^2) proportional to ({lam}, {sig2}): {fibre @ I1 @ fibre:.2e}")
