"""Second read, item C: window-2 pair-law Fisher information about log gamma, by an independent route.

Route: stationary covariance Sigma from the Lyapunov equation solved as a 4x4 linear system (vec form), lag
covariance from mpmath's expm(F tau) Sigma (no two-exponential split), law of (x0, x_tau) in raw coordinates,
Gaussian Fisher 1/2 tr(S^-1 dS S^-1 dS), derivatives by mpmath numerical differentiation at 60 digits.
Model (blocks_reversal, averaging scaling): dx = (-(k+u)x + z)dt + sqrt(2Dx)dW1, dz = -g(z - u x)dt + sqrt(2 g B)dW2.
D_x = u = 1 known, kappa free (nuisance), target log gamma.
Run: perl -e 'alarm shift; exec @ARGV' 120 python3 -I c_pair_fisher.py
"""
import mpmath as mp

mp.mp.dps = 60
DX, U = mp.mpf(1), mp.mpf(1)


def law(kap, lg, tau, B):
    g = mp.e ** lg
    F = mp.matrix([[-(kap + U), 1], [g * U, -g]])
    Q = mp.matrix([[2 * DX, 0], [0, 2 * g * B]])
    # F S + S F^T + Q = 0, S symmetric: unknowns s11, s12, s22
    A = mp.matrix([[2 * F[0, 0], 2 * F[0, 1], 0],
                   [F[1, 0], F[0, 0] + F[1, 1], F[0, 1]],
                   [0, 2 * F[1, 0], 2 * F[1, 1]]])
    s = mp.lu_solve(A, mp.matrix([-Q[0, 0], -Q[0, 1], -Q[1, 1]]))
    S = mp.matrix([[s[0], s[1]], [s[1], s[2]]])
    C = mp.expm(F * tau) * S
    return S[0, 0], C[0, 0]   # c0, c_tau


def fisher(kap, lg, tau, B):
    def cov(k, l):
        c0, ct = law(k, l, tau, B)
        return mp.matrix([[c0, ct], [ct, c0]])
    S = cov(kap, lg)
    Si = S ** -1
    h = mp.mpf(10) ** -20
    dk = (cov(kap + h, lg) - cov(kap - h, lg)) / (2 * h)
    dl = (cov(kap, lg + h) - cov(kap, lg - h)) / (2 * h)
    def tr(M):
        return M[0, 0] + M[1, 1]
    Ikk = tr(Si * dk * Si * dk) / 2
    Ill = tr(Si * dl * Si * dl) / 2
    Ikl = tr(Si * dk * Si * dl) / 2
    detJ = None
    # Jacobian of (kappa, log g) -> (c0, c_tau)
    detJ = dk[0, 0] * dl[0, 1] - dl[0, 0] * dk[0, 1]
    return Ill, Ill - Ikl ** 2 / Ikk, detJ


print("B   gamma   tau        s=g*tau   g^2*L(raw)    g^2*L_perp   per-time g*L_perp/tau... (L_perp/tau)*g")
for B in (0, 1):
    for gm in (40, 320, 2560):
        lg = mp.log(gm)
        for label, tau in (("s=0.1", mp.mpf("0.1") / gm), ("s=1", mp.mpf(1) / gm), ("s=10", mp.mpf(10) / gm),
                           ("tau=0.5", mp.mpf("0.5"))):
            L, Lp, dJ = fisher(mp.mpf(1), lg, tau, B)
            print(f"{B}  {gm:5d}  {label:8s} {float(gm*tau):8.3f}  {float(gm**2*L):11.4e}  {float(gm**2*Lp):11.4e}"
                  f"  {float(gm*Lp/tau):11.4e}")
print()
print("exact zero of L_perp, B < 1: sign of det d(c0,c_tau)/d(kappa,log g) along tau; root located by bisection")
for B in (0, mp.mpf("0.5")):
    for gm in (40, 320, 3200):
        lg = mp.log(gm)
        f = lambda t: fisher(mp.mpf(1), lg, t, B)[2]
        lo, hi = mp.mpf(1) / gm**2, mp.mpf(10) / gm**2
        flo, fhi = f(lo), f(hi)
        if flo * fhi > 0:
            print(f"B={float(B)} gamma={gm}: no sign change in [1,10]/g^2 ({float(flo):.3e}, {float(fhi):.3e})")
            continue
        for _ in range(60):
            mid = (lo + hi) / 2
            if f(mid) * flo > 0:
                lo = mid
            else:
                hi = mid
        t0 = (lo + hi) / 2
        L, Lp, dJ = fisher(mp.mpf(1), lg, t0, B)
        L2, Lp2, _ = fisher(mp.mpf(1), lg, t0 * 1.01, B)
        print(f"B={float(B)} gamma={gm}: g^2 tau0 = {float(gm**2*t0):.4f}; L_perp/L at tau0 = {float(Lp/L):.2e}; "
              f"at 1.01 tau0 = {float(Lp2/L2):.2e}; det sign {float(flo):+.1e} -> {float(fhi):+.1e}")
# reparametrisation check: target g itself, nuisance a = kappa + u (a linear change): efficient info about g at tau0
# equals that about log g times 1/g^2, so a zero stays a zero (coordinate-free).
