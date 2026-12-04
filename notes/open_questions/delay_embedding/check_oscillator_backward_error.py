"""Batch 3 of backward_error_explication_log.md: where the backward error of a delay record sits, for an oscillator.

x'' = -w^2 x, observed through x, lag = k steps. State (x, v); flow matrix J = [[0, 1], [-w^2, 0]].

Run:  python3 -I check_oscillator_backward_error.py
"""

import numpy as np


def expm(M):
    w, V = np.linalg.eig(M)
    return (V @ np.diag(np.exp(w)) @ np.linalg.inv(V)).real


w, dt, k, n = 1.0, 0.1, 5, 400
J = np.array([[0.0, 1.0], [-w * w, 0.0]])
I = np.eye(2)
schemes = {"implicit midpoint": np.linalg.solve(I - dt * J / 2, I + dt * J / 2), "explicit Euler": I + dt * J}
x0 = np.array([1.0, 0.3])

for name, M in schemes.items():
    lam = np.log(np.linalg.eigvals(M)[0].astype(complex)) / dt          # sigma + i w_tilde
    sigma, w_t = lam.real, abs(lam.imag)
    print(f"== {name}: growth rate {sigma:+.6f}, frequency {w_t:.6f}")
    # the observed sequence of the simulation, one value per lag
    s = x0.copy(); seq = []
    for i in range(n):
        seq.append(s[0]); s = np.linalg.matrix_power(M, k) @ s
    seq = np.array(seq)
    # candidate 1: the TRUE system, same observable, a different lag
    lag_true = k * dt * w_t / w
    Phi = expm(J * lag_true)
    s = x0.copy(); alt = []
    for i in range(n):
        alt.append(s[0]); s = Phi @ s
    err_clock = np.abs(seq - np.array(alt)).max()
    print(f"   true system read at lag {lag_true:.6f} instead of {k * dt}: largest mismatch over {n} values {err_clock:.2e}  (clock ratio {w_t / w:.6f})")
    # is the step map exactly a flow of the true system for some time?
    print(f"   step map equals the true flow for time {dt * w_t / w:.6f}: {np.abs(M - expm(J * dt * w_t / w)).max():.2e}")
    # candidate 2: a changed system, same observable, same lag
    A = (sigma * I + (w_t / w) * J)
    print(f"   step map equals the flow of the system  x' = ({sigma:+.4f}) x + ({w_t / w:.5f}) J x  for time {dt}: {np.abs(M - expm(A * dt)).max():.2e}")
    print(f"   lag map: modulus of eigenvalues {abs(np.linalg.eigvals(np.linalg.matrix_power(M, k))[0]):.6f}  (1 means a rotation, conjugate to the true lag map at some lag)")

# the two reductions, on this case
M = schemes["explicit Euler"]
print("\nreduction 1 (full state, no delays): the scheme's ordinary modified system is")
print("   ", np.round((np.log(np.linalg.eigvals(M)[0].astype(complex)) / dt).real, 5), "* I +", np.round(abs((np.log(np.linalg.eigvals(M)[0].astype(complex)) / dt).imag) / w, 5), "* J   (the same system as candidate 2)")
print("reduction 2 (no time step): with the exact flow the mismatch is", f"{np.abs(expm(J * dt) - expm(J * dt)).max():.1e}", "and every conjugate system with the carried observable gives the same record")
c = np.array([[2.0, 0.5], [0.3, 1.5]])                     # a change of state coordinates
Jc = c @ J @ np.linalg.inv(c); h_c = np.linalg.inv(c)[0]   # conjugate system; observable carried along
s, sc = x0.copy(), c @ x0
m = 0.0
for i in range(200):
    m = max(m, abs(s[0] - h_c @ sc)); s = expm(J * k * dt) @ s; sc = expm(Jc * k * dt) @ sc
print(f"   a different system with the carried observable reproduces the record: largest mismatch {m:.1e}")
