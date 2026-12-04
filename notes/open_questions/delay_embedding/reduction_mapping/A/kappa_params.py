"""Item A, parameter sets (b) planar state and (c) phase + system parameter + lag + clock. P4, P5, P7 of
REDUCTION_MAPPING_A_2026-12-03.md.

kappa_g = sup{|Dg v| : ||J v|| <= 1} (paper eq. condg), Euclidean norm on delay vectors; computed as infinite when Dg
does not vanish on ker J (Lemma 1), else sqrt(Dg J^+ J^+T Dg^T).

Run (from this folder):  python3 -I kappa_params.py
"""

import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from vdp_cycle import cycle, rhs, shift  # noqa: E402

LAGS = [0.05, 0.1, 0.2, 0.3, 0.4, 0.45, 0.48, 0.5, 0.52, 0.55, 0.6, 0.7, 0.8, 0.9, 0.95]
N = 2048
RTOL_RANK = 1e-9


def kappa(J, Dg):
    """Paper eq. (condg). Returns (kappa, dim ker J)."""
    U, S, Vt = np.linalg.svd(J)
    r = int((S > RTOL_RANK * S.max()).sum()) if S.size and S.max() > 0 else 0
    ker = Vt[r:]
    if ker.shape[0] and np.abs(ker @ Dg).max() > 1e-7 * np.linalg.norm(Dg):
        return np.inf, ker.shape[0]
    y = Vt[:r] @ Dg / S[:r]
    return float(np.linalg.norm(y)), ker.shape[0]


def sign_changes(a):
    s = np.sign(a)
    return int((s != np.roll(s, 1)).sum())


c = cycle(1.0, n=N)
T, xp, sol, MT, y0 = c["T"], c["xp"], c["sol"], c["MT"], c["y0"]
f1 = rhs(1.0)

# ---------- (b) planar state ----------
w_, V = np.linalg.eig(MT.T)                         # left eigenvectors of the monodromy
i1 = int(np.argmin(np.abs(w_ - 1)))
Z0 = np.real(V[:, i1])
Z0 /= Z0 @ np.array(f1(0, y0)[:2]) * T              # Z . f = 1/T (phase in turns)
print(f"monodromy eigenvalues {np.real(w_)}  (1 and the Floquet multiplier)")


def Mat(t):
    """Fundamental matrix from phase 0 at any time t >= 0, via M(r + mT) = M(r) MT^m."""
    m, r = divmod(t, T)
    return sol(r)[2:6].reshape(2, 2) @ np.linalg.matrix_power(MT, int(m))


def Mats(ts):
    """Vectorised Mat for an array of times."""
    m, r = np.divmod(ts, T)
    base = sol(r)[2:6].T.reshape(-1, 2, 2)
    pw = {int(k): np.linalg.matrix_power(MT, int(k)) for k in np.unique(m)}
    return np.stack([b @ pw[int(k)] for b, k in zip(base, m)])


phis = np.arange(N) / N
Mi = [Mat(p * T) for p in phis]
Minv = [np.linalg.inv(m) for m in Mi]
Z = [Z0 @ mi for mi in Minv]
fvec = [np.array(f1(0, sol(p * T)[:2])[:2]) for p in phis]
print(f"check Z.f*T = 1 along the cycle: max dev {max(abs(z @ fv * T - 1) for z, fv in zip(Z, fvec)):.1e}")

print("\n(b) planar state, claim = asymptotic phase")
print(" lag  | w=2: max kappa_b (grid) | det J sign changes | max kappa_a | w=3: max kappa_b | w=4: max kappa_b | kappa_b>=kappa_a everywhere | consistency J_b T f = J_a")
resb = {}
for s in LAGS:
    out = [f" {s:4.2f}"]
    for w in (2, 3, 4):
        kb, ka, dets, cons = [], [], [], 0.0
        Mk = [Mats((phis + k * s) * T) for k in range(w)]
        for i, p in enumerate(phis):
            J = np.array([(Mk[k][i] @ Minv[i])[0] for k in range(w)])
            kb.append(kappa(J, Z[i])[0])
            Ja = J @ (T * fvec[i])
            ka.append(1 / np.linalg.norm(Ja))
            cons = max(cons, np.abs(Ja - np.array([shift(xp, k * s)[i] for k in range(w)])).max()) if i % 256 == 0 else cons
            if w == 2:
                dets.append(np.linalg.det(J))
        kb, ka = np.array(kb), np.array(ka)
        ge = bool(np.all(kb >= ka * (1 - 1e-9)))
        resb[(s, w)] = (kb.max(), ka.max(), ge, sign_changes(np.array(dets)) if w == 2 else None, kb, ka)
        if w == 2:
            out.append(f" {kb.max():12.4g}            | {sign_changes(np.array(dets)):3d}                | {ka.max():9.4g}")
        else:
            out.append(f" {kb.max():12.4g}   ")
    out.append(f" {all(resb[(s, w)][2] for w in (2, 3, 4))}    | {cons:.1e}")
    print(" |".join(out))
for s in (0.2, 0.48):
    kb, ka = resb[(s, 2)][4], resb[(s, 2)][5]
    print(f" lag {s}: w=2 median kappa_b/kappa_a over phase {np.median(kb / ka):.3g}; min {np.min(kb / ka):.3g}")

# ---------- (c) phase, mu, lag tau, clock c ----------
d = 1e-4
cp, cm = cycle(1.0 + d, n=N), cycle(1.0 - d, n=N)
dxdmu = (cp["x"] - cm["x"]) / (2 * d)               # at fixed phase (origin: maximum of x)
Tp = (cp["T"] - cm["T"]) / (2 * d)
print(f"\n(c) T(1) = {T:.8f}, dT/dmu = {Tp:.6f}")


_cache = {}


def J_c(i, s, w):
    """Jacobian of D_w w.r.t. (phi, mu, tau, c) at mu = 1, c = 1, tau = s T, phase index i."""
    tau, cc = s * T, 1.0
    rho = cc * tau / T
    drho = np.array([0.0, -rho * Tp / T, cc / T, tau / T])
    rows = []
    for k in range(w):
        if (s, k) not in _cache:
            _cache[(s, k)] = (shift(xp, k * rho), shift(dxdmu, k * rho))
        xpk, dmk = _cache[(s, k)][0][i], _cache[(s, k)][1][i]
        rows.append(np.array([xpk, dmk, 0.0, 0.0]) + k * xpk * drho)
    return np.array(rows), drho


Dphi = np.array([1.0, 0, 0, 0])
Dmu = np.array([0, 1.0, 0, 0])
Dper = np.array([0, Tp, 0, -T])                      # period T(mu)/c at c = 1
print(" lag  | w | dim ker J (median over phase) | kappa_phi finite at fraction of phases | kappa_rho finite at fraction | kappa_period finite at fraction | max kappa_rho (grid) | max kappa_phi | eff. det sign changes (w=3)")
resc = {}
for s in LAGS:
    for w in (1, 2, 3, 4):
        kers, kph, krh, kpe, kmu, dets = [], [], [], [], [], []
        for i in range(0, N, 2):
            J, drho = J_c(i, s, w)
            a, kd = kappa(J, Dphi)
            b, _ = kappa(J, drho)
            e, _ = kappa(J, Dper)
            kers.append(kd); kph.append(a); krh.append(b); kpe.append(e)
            if w == 3:
                dets.append(np.linalg.det(J[:, :3]))  # columns phi, mu, tau: tau column = k x' (c/T), c column is parallel
        kph, krh, kpe = map(np.array, (kph, krh, kpe))
        resc[(s, w)] = (kers, kph, krh, kpe)
        sc = sign_changes(np.array(dets)) if w == 3 else ""
        print(f" {s:4.2f} | {w} | {int(np.median(kers))}  (range {min(kers)}..{max(kers)}) | {np.isfinite(kph).mean():5.3f} | "
              f"{np.isfinite(krh).mean():5.3f} | {np.isfinite(kpe).mean():5.3f} | {krh.max():10.4g} | {kph.max():10.4g} | {sc}")

print("\nP7: half period, (c), at the turning point phi* = 0 (grid point 0) and at a generic phase (0.13)")
for w in (2, 3, 4):
    for i in (0, int(0.13 * N)):
        J, drho = J_c(i, 0.5, w)
        S = np.linalg.svd(J, compute_uv=False)
        print(f" w={w} phi={i / N:.3f}: singular values {np.array2string(S, precision=3)}; "
              f"kappa_phi {kappa(J, Dphi)[0]:.4g}, kappa_rho {kappa(J, drho)[0]:.4g}, dim ker {kappa(J, Dphi)[1]}")
