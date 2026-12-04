"""Batch 2 of backward_error_explication_log.md: the definitions with one hidden variable.

World: d(x, y) = -A (x, y) dt + noise, independent noises, A = [[alpha, kappa], [kappa', delta]]; x is recorded
every Delta. The class is the set of laws of the recorded sequence that such models give.

Run:  python3 -I check_hidden_variable_world.py
"""

import numpy as np

np.set_printoptions(precision=5, suppress=True)


def funm(M, f):
    w, V = np.linalg.eig(M)
    return (V @ np.diag(f(w)) @ np.linalg.inv(V)).real


def stationary_cov_continuous(A, D):
    """Solve A P + P A^T = D."""
    n = len(A)
    K = np.kron(A, np.eye(n)) + np.kron(np.eye(n), A)
    return np.linalg.solve(K, D.reshape(-1)).reshape(n, n)


def record_exact(A, D, Delta, lags):
    """Autocovariance of x at multiples of Delta for the exact model."""
    P = stationary_cov_continuous(A, D)
    return np.array([(funm(-A * Delta * k, np.exp) @ P)[0, 0] for k in range(lags)])


def record_euler(A, D, step, lags):
    M = np.eye(2) - A * step
    P = np.linalg.solve(np.eye(4) - np.kron(M, M), (D * step).reshape(-1)).reshape(2, 2)
    return np.array([(np.linalg.matrix_power(M, k) @ P)[0, 0] for k in range(lags)]), M, P


def reduced(A, D):
    """The four numbers that fix the record of x: trace, determinant, and the two numerator coefficients."""
    return np.array([np.trace(A), np.linalg.det(A), D[0, 0],
                     A[1, 1] ** 2 * D[0, 0] - 2 * A[1, 1] * A[0, 1] * D[0, 1] + A[0, 1] ** 2 * D[1, 1]])


def kl_rate_from_autocov(rP, rQ):
    """KL rate between two stationary Gaussian sequences from their autocovariances (spectral formula)."""
    n = 1 << 14
    def spectrum(r):
        full = np.zeros(n); full[: len(r)] = r; full[-(len(r) - 1):] = r[1:][::-1]
        return np.fft.fft(full).real
    SP, SQ = spectrum(rP), spectrum(rQ)
    return float(np.mean(0.5 * (SP / SQ - 1 - np.log(SP / SQ))))


alpha, delta, kappa, kappa_p, sx, sy = 1.0, 2.0, 1.0, 0.5, 1.0, 1.0
A = np.array([[alpha, kappa], [kappa_p, delta]]); D = np.diag([sx**2, sy**2])
Delta, lags = 0.1, 400

r_euler, M, P = record_euler(A, D, Delta, lags)
r_exact = record_exact(A, D, Delta, lags)

# the modified two-variable model (correlated noise) and its four reduced numbers
Am = -funm(M, np.log) / Delta
Dm = Am @ P + P @ Am.T
rho, rho_m = reduced(A, D), reduced(Am, Dm)
print("reduced numbers of the model      :", rho)
print("reduced numbers the Euler record has:", rho_m, "  relative change:", (rho_m - rho) / rho)
print("modified model's noise is correlated: off-diagonal", round(Dm[0, 1], 5))

# 1. is the Euler record the exact record of some model IN the class (independent noises)?
tr, det, c1, c0 = rho_m
found = []
for d2 in (delta, 1.0, 0.5):                      # three different members: a fibre, if they all match
    a2 = tr - d2
    k2sy2 = c0 - d2**2 * c1                        # kappa^2 sigma_y^2, must be positive
    if k2sy2 <= 0:
        continue
    k2 = np.sqrt(k2sy2); kp2 = (a2 * d2 - det) / k2
    A2 = np.array([[a2, k2], [kp2, d2]]); D2 = np.diag([c1, 1.0])
    r2 = record_exact(A2, D2, Delta, lags)
    found.append((d2, np.abs(r2 - r_euler).max(), A2))
for d2, err, A2 in found:
    print(f"  member with delta = {d2}: A = {A2.round(4).tolist()}, sigma_x^2 = {c1:.4f};  largest mismatch with the Euler record over {lags} lags: {err:.1e}")
print("members of the class reproducing the Euler record exactly:", sum(e < 1e-9 for _, e, _ in found), "of", len(found), "tried")

# 2. the same record, different answers to a question the record cannot settle: the static response of x to a push on x
for d2, err, A2 in found:
    print(f"  delta = {d2}: static response (A^-1)_11 = {np.linalg.inv(A2)[0, 0]:.4f}")
print(f"  the model the simulation was run at: {np.linalg.inv(A)[0, 0]:.4f}")

# 3. one currency: KL rate of the Euler record from the exact record with the same labels
r = kl_rate_from_autocov(r_euler, r_exact)
print(f"KL rate, Euler record from exact record, same labels: {r:.5f} per observation; equals sampling error (4 numbers) at n = {4 / (2 * r):.0f}")
