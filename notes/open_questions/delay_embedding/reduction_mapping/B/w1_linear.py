"""Work item B, world W1 (the Euler oscillator; linear, closed family) and item 3 (admitted set).

Data theta = (A (4 entries, row-major), h (2), tau). State set: all of R^2. Reduction rho_w: orthogonal projector onto
the span of the window-w delay vectors of six fixed random states (w*w entries). Pre-registration:
REDUCTION_MAPPING_B_2026-12-03.md section 1.

Run:  perl -e 'alarm shift; exec @ARGV' 120 python3 -I w1_linear.py [part]     part in {fibre, global, item3, all}
"""

import math
import sys

import numpy as np
from scipy.linalg import expm
from scipy.optimize import least_squares, minimize

RNG = np.random.default_rng(20261203)
STATES = RNG.normal(size=(2, 6))
J0 = np.array([[0.0, 1.0], [-1.0, 0.0]])
TH0 = np.array([0.0, 1.0, -1.0, 0.0, 1.0, 0.0, 0.5])
DT, K = 0.1, 5
NAMES = ["a11", "a12", "a21", "a22", "h1", "h2", "tau"]


def unpack(th):
    return th[:4].reshape(2, 2), th[4:6], th[6]


def proj_from_delays(D):
    """Orthogonal projector onto the column span of D (w x n), numerical rank by a relative threshold."""
    U, s, _ = np.linalg.svd(D, full_matrices=False)
    r = int((s > 1e-9 * s[0]).sum())
    Q = U[:, :r]
    return Q @ Q.T


def delays(M, h, w):
    rows, X = [], STATES.copy()
    for _ in range(w):
        rows.append(h @ X)
        X = M @ X
    return np.array(rows)


def rho(th, w):
    A, h, tau = unpack(th)
    return proj_from_delays(delays(expm(tau * A), h, w)).ravel()


def rho_euler(w, h=np.array([1.0, 0.0])):
    M = np.linalg.matrix_power(np.eye(2) + DT * J0, K)
    return proj_from_delays(delays(M, h, w)).ravel()


def jac(fun, th, eps=1e-6):
    cols = []
    for i in range(len(th)):
        e = np.zeros(len(th)); e[i] = eps
        cols.append((fun(th + e) - fun(th - e)) / (2 * eps))
    return np.array(cols).T


# functionals: (name, kind, function of theta)
def sig_om(th):
    A, _, _ = unpack(th)
    s = np.trace(A) / 2
    return s, math.sqrt(max(np.linalg.det(A) - s * s, 0.0))


G = [
    ("growth per lag sigma*tau", "J", lambda th: sig_om(th)[0] * th[6]),
    ("rotation per lag omega*tau", "J", lambda th: sig_om(th)[1] * th[6]),
    ("growth/rotation sigma/omega", "S", lambda th: sig_om(th)[0] / sig_om(th)[1]),
    ("sigma", "S", lambda th: sig_om(th)[0]),
    ("omega", "S", lambda th: sig_om(th)[1]),
    ("entry a12", "S", lambda th: th[1]),
    ("lag tau", "-", lambda th: th[6]),
    ("|h|", "O", lambda th: math.hypot(th[4], th[5])),
    ("observable direction atan2(h2,h1)", "O", lambda th: math.atan2(th[5], th[4])),
]


def kappa(J, dg, rel=1e-6, tol=1e-5):
    U, s, Vt = np.linalg.svd(J)
    r = int((s > rel * s[0]).sum()) if s[0] > 0 else 0
    ker = Vt[r:]
    leak = np.abs(ker @ dg).max() / np.linalg.norm(dg) if len(ker) else 0.0
    if leak > tol:
        return math.inf, leak, r
    if r == 0:
        return 0.0, leak, r
    Jp = Vt[:r].T @ np.diag(1 / s[:r]) @ U[:, :r].T
    return float(np.linalg.norm(dg @ Jp)), leak, r


def report_point(th, w, fixed_lag=False, label=""):
    idx = list(range(6)) if fixed_lag else list(range(7))
    def f(sub):
        full = th.copy(); full[idx] = sub
        return rho(full, w)
    J = jac(f, th[idx])
    s = np.linalg.svd(J, compute_uv=False)
    print(f"  {label} w={w} lag {'fixed' if fixed_lag else 'free'}: singular values of J {np.array2string(s, precision=2)}")
    for name, kind, g in G:
        if fixed_lag and name == "lag tau":
            continue
        dg = jac(lambda sub: np.array([g(np.concatenate([sub, th[6:]]) if fixed_lag else sub)]), th[idx])[0]
        k, leak, r = kappa(J, dg)
        print(f"     [{kind}] {name:36s} kappa {k:10.4g}   |Dg on ker J|/|Dg| {leak:.1e}")


def fibre_points():
    """theta0, and a point a finite distance along its fibre: P-conjugation plus a time rescaling plus another h."""
    P = np.array([[1.4, 0.5], [-0.3, 0.8]])
    c = 1.7
    A1 = (P @ J0 @ np.linalg.inv(P)) / c
    h1 = np.array([1.0, 0.0]) @ np.linalg.inv(P)
    th1 = np.concatenate([A1.ravel(), h1, [0.5 * c]])
    rnd = np.array([0.1, 1.3, -0.8, -0.05, 0.7, -0.4, 0.9])
    return [("theta0", TH0), ("theta1 on fibre of theta0", th1), ("random point", rnd)]


def part_fibre():
    print("== W1 local fibre: windows and kappa")
    pts = fibre_points()
    print(f"  check theta1 on the fibre of theta0: |rho3(theta1) - rho3(theta0)| = {np.linalg.norm(rho(pts[1][1], 3) - rho(TH0, 3)):.1e}")
    for w in (1, 2, 3, 4):
        J = jac(lambda t: rho(t, w), TH0)
        s = np.linalg.svd(J, compute_uv=False)
        print(f"  w={w}: rank of J (singular values above 1e-6) {int((s > 1e-6).sum())}; singular values {np.array2string(s, precision=2)}")
    for label, th in pts:
        report_point(th, 3, False, label)
    for label, th in pts:
        report_point(th, 3, True, label)
    report_point(TH0, 4, False, "theta0")


def part_global(n_starts=400, which="euler"):
    print(f"== W1 global fibre of the {which} reconstruction, window 3, box tau in (0, 15], entries of A in [-2.5, 2.5], |h| >= 0.2")
    target = rho(TH0, 3) if which == "true" else rho_euler(3)
    rot0 = 0.5 if which == "true" else 5 * math.atan(DT)
    lo = np.array([-2.5, -2.5, -2.5, -2.5, -3, -3, 0.05]); hi = np.array([2.5, 2.5, 2.5, 2.5, 3, 3, 15.0])
    sols = []
    for _ in range(n_starts):
        x0 = RNG.uniform(lo, hi)
        r = least_squares(lambda t: rho(t, 3) - target, x0, bounds=(lo, hi), xtol=1e-15, ftol=1e-15, gtol=1e-15)
        if np.linalg.norm(r.fun) < 1e-10:
            A, h, tau = unpack(r.x)
            if np.linalg.det(A) - (np.trace(A) / 2) ** 2 <= 0 or np.linalg.norm(h) < 0.2:
                continue
            sols.append(r.x)
    print(f"  {len(sols)} of {n_starts} starts converged to the fibre (mismatch < 1e-10) with complex eigenvalues")
    branches = {}
    for th in sols:
        s, om = sig_om(th)
        k = round((om * th[6] - rot0) / (2 * math.pi)), round((om * th[6] + rot0) / (2 * math.pi))
        key = ("+", k[0]) if abs(om * th[6] - rot0 - 2 * math.pi * k[0]) < 1e-6 else ("-", k[1])
        branches.setdefault(key, []).append(th)
    for key in sorted(branches):
        ths = branches[key]
        vals = np.array([[g(t) for _, _, g in G[:5]] for t in ths])
        print(f"  branch omega*tau = {key[0]}{rot0:.5f} + 2 pi {key[1]}: {len(ths)} points; "
              + "; ".join(f"{G[i][0].split()[0]} {vals[:, i].min():.6f}..{vals[:, i].max():.6f}" for i in range(5)))


def part_item3():
    print("== Item 3: admitted set of the Euler reconstruction (dt 0.1, lag 5 steps, observable x, window 3)")
    rE = rho_euler(3)
    M = np.linalg.matrix_power(np.eye(2) + DT * J0, K)
    lamE = np.linalg.eigvals(M)[0]
    gE, rE_rot = math.log(abs(lamE)), abs(math.atan2(lamE.imag, lamE.real))
    print(f"  Euler lag map: growth per lag {gE:.6f}, rotation per lag {rE_rot:.6f}")
    delta = np.linalg.norm(rho(TH0, 3) - rE)
    print(f"  forward error delta = |rho3(true) - rho3(Euler)| = {delta:.6e}")
    sig_c, om_c = math.log(1 + DT * DT) / (2 * DT), math.atan(DT) / DT
    Ac = sig_c * np.eye(2) + om_c * J0
    print(f"  classical (full state, window 2, one step): A' = {sig_c:.5f} I + {om_c:.5f} J, N1 = {np.linalg.norm(Ac - J0):.5f}")

    def td(B):
        E = expm(B)
        return np.array([np.trace(E), np.linalg.det(E)])
    tdE = np.array([np.trace(M), np.linalg.det(M)])
    # sanity: the plane depends on (trace, det) of the lag map only
    chk = np.linalg.norm(rho(np.concatenate([Ac.ravel(), [1, 0], [0.5]]), 3) - rE)
    print(f"  check: the classical A' at lag 0.5 reproduces the Euler reconstruction: {chk:.1e}")

    def solve(obj, cons_fun, x0, ineq=False):
        c = {"type": "ineq" if ineq else "eq", "fun": cons_fun}
        r = minimize(obj, x0, constraints=[c], method="SLSQP", options={"ftol": 1e-15, "maxiter": 500})
        return r

    # smallest backward error with h and tau held (h is irrelevant here: the plane depends on (trace, det) only)
    best = None
    for _ in range(40):
        x0 = J0.ravel() + 0.05 * RNG.normal(size=4)
        r = solve(lambda a: np.sum((a - J0.ravel()) ** 2), lambda a: td(0.5 * a.reshape(2, 2)) - tdE, x0)
        if r.success and np.linalg.norm(td(0.5 * r.x.reshape(2, 2)) - tdE) < 1e-10:
            if best is None or r.fun < best.fun:
                best = r
    A_b = best.x.reshape(2, 2)
    print(f"  smallest, h and tau held: N1 = {math.sqrt(best.fun):.6f}; A' = {np.array2string(A_b, precision=5)};"
          f" check |rho - rho_E| = {np.linalg.norm(rho(np.concatenate([A_b.ravel(), [1, 0], [0.5]]), 3) - rE):.1e}")

    # remainder (h, tau free), N1, branch by branch
    print("  remainder, h and tau free, norm N1 = |A' - J|_F, by aliasing branch k (tau' near (rotation + 2 pi k)):")
    for k in range(0, 6):
        bestk = None
        for _ in range(20):
            tau0 = (rE_rot + 2 * math.pi * k) * (1 + 0.02 * RNG.normal())
            x0 = np.concatenate([J0.ravel() + 0.02 * RNG.normal(size=4), [tau0]])
            r = solve(lambda x: np.sum((x[:4] - J0.ravel()) ** 2),
                      lambda x: td(x[4] * x[:4].reshape(2, 2)) - tdE, x0)
            if r.success and np.linalg.norm(td(r.x[4] * r.x[:4].reshape(2, 2)) - tdE) < 1e-10 and 0.05 < r.x[4] < 60:
                if bestk is None or r.fun < bestk.fun:
                    bestk = r
        A, tau = bestk.x[:4].reshape(2, 2), bestk.x[4]
        s, om = np.trace(A) / 2, math.sqrt(np.linalg.det(A) - (np.trace(A) / 2) ** 2)
        print(f"    k={k}: N1 = {math.sqrt(bestk.fun):.6f} at tau' = {tau:.5f}, sigma' = {s:.6f}, omega' = {om:.6f},"
              f" sigma'*tau' = {s * tau:.6f}, N2 at that point = {np.linalg.norm(tau * A - 0.5 * J0):.4f}")
    # remainder in N2 = |B - 0.5 J|, B = tau' A'; depends on B only
    print("  remainder, h and tau free, norm N2 = |tau' A' - tau0 J|_F (per lag), by branch of the logarithm:")
    for k in range(0, 3):
        bestk = None
        for _ in range(20):
            x0 = (0.5 + 2 * math.pi * k) * J0.ravel() + 0.02 * RNG.normal(size=4)
            r = solve(lambda b: np.sum((b - 0.5 * J0.ravel()) ** 2), lambda b: td(b.reshape(2, 2)) - tdE, x0)
            if r.success and np.linalg.norm(td(r.x.reshape(2, 2)) - tdE) < 1e-10:
                if bestk is None or r.fun < bestk.fun:
                    bestk = r
        print(f"    k={k}: N2 = {math.sqrt(bestk.fun):.6f}; B = {np.array2string(bestk.x.reshape(2, 2), precision=5)}")

    # remainder at tolerance U, and diameters over the admitted set
    lo = np.array([-4, -4, -4, -4, -5, -5, 0.1]); hi = np.array([4, 4, 4, 4, 5, 5, 15.0])
    for U in (0.0, delta / 2, 2 * delta):
        cons = lambda t: U * U - np.sum((rho(t, 3) - rE) ** 2) + (1e-14 if U == 0 else 0.0)
        best = None
        for _ in range(30):
            x0 = np.concatenate([J0.ravel() + 0.05 * RNG.normal(size=4), [1.0, 0.0], [0.5 * (1 + 0.05 * RNG.normal())]])
            r = minimize(lambda t: np.sum((t[:4] - J0.ravel()) ** 2), x0, method="SLSQP",
                         constraints=[{"type": "ineq", "fun": cons}], bounds=list(zip(lo, hi)),
                         options={"ftol": 1e-15, "maxiter": 500})
            if r.success and cons(r.x) > -1e-12 and (best is None or r.fun < best.fun):
                best = r
        print(f"  U = {U:.3e}: remainder N1 on the principal branch = {math.sqrt(max(best.fun, 0)):.6f} (lag {best.x[6]:.4f})")
    # diameters at U = delta/2 on the principal branch (tau' < pi) and in the whole box
    U = delta / 2
    th_E = np.concatenate([Ac.ravel(), [1.0, 0.0], [0.5]])
    J = jac(lambda t: rho(t, 3), th_E)
    for name, kind, g in G[:6] + G[7:8]:
        dg = jac(lambda t: np.array([g(t)]), th_E)[0]
        k, leak, _ = kappa(J, dg)
        vals = {}
        for box, tau_hi in (("principal", math.pi), ("box", 15.0)):
            hi2 = hi.copy(); hi2[6] = tau_hi
            ext = []
            for sgn in (1, -1):
                bestv = None
                for _ in range(12):
                    x0 = th_E + 0.02 * RNG.normal(size=7)
                    if box == "box":
                        x0 = np.clip(RNG.uniform(lo, hi2), lo, hi2)
                    r = minimize(lambda t: sgn * g(t), np.clip(x0, lo, hi2), method="SLSQP",
                                 constraints=[{"type": "ineq", "fun": lambda t: U * U - np.sum((rho(t, 3) - rE) ** 2)},
                                              {"type": "ineq", "fun": lambda t: np.linalg.det(unpack(t)[0]) - (np.trace(unpack(t)[0]) / 2) ** 2 - 1e-6},
                                              {"type": "ineq", "fun": lambda t: np.hypot(t[4], t[5]) - 0.2}],
                                 bounds=list(zip(lo, hi2)), options={"ftol": 1e-14, "maxiter": 400})
                    ok = r.success and U * U - np.sum((rho(r.x, 3) - rE) ** 2) > -1e-12
                    if ok and (bestv is None or sgn * g(r.x) < sgn * bestv):
                        bestv = g(r.x)
                ext.append(bestv)
            vals[box] = ext
        dp = vals["principal"][1] - vals["principal"][0] if None not in vals["principal"] else float("nan")
        db = vals["box"][1] - vals["box"][0] if None not in vals["box"] else float("nan")
        print(f"  [{kind}] {name:32s} kappa {k:9.4g}  2*kappa*U {2 * k * U:9.3g}  diam principal {dp:9.3g}  diam box {db:9.3g}")


if __name__ == "__main__":
    part = sys.argv[1] if len(sys.argv) > 1 else "all"
    if part in ("fibre", "all"):
        part_fibre()
    if part in ("global", "all"):
        part_global(which="true")
        part_global(which="euler")
    if part in ("item3", "all"):
        part_item3()
