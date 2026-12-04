"""Item C, pair law: Fisher information of the stationary law of (x(t), x(t+tau)), window 2.

Coordinates (x0, x_tau - x0), covariance [[c0, -d], [-d, 2d]], d = c0 - c_tau = -sum_j R_j expm1(-l_j tau)
(no cancellation at small tau). Derivatives by complex step. Efficient part along the least-favourable direction.
Configurations: target lg; 'known' = kappa free, Dx and u known; 'free' = kappa and Dx free (zero by count).
"""
import sys
import numpy as np
sys.path.insert(0, "/Users/pmahon/Research/Mathematics/Resolvent_Framework/notes/open_questions/delay_embedding/reduction_mapping/C")
from model import components, H, T

E = np.eye(4)


def c0d(th, tau, B):
    R1, R2, l1, l2 = components(th, B)
    c0 = R1 + R2
    d = -R1 * np.expm1(-l1 * tau) - R2 * np.expm1(-l2 * tau)
    return c0, d


def sig(c0, d):
    return np.array([[c0, -d], [-d, 2 * d]])


def fisher_dirs(th, tau, B, dirs):
    th = np.asarray(th, float)
    c0, d = c0d(th.astype(complex), tau, B)
    S = sig(c0.real, d.real)
    Si = np.linalg.inv(S)
    dS = []
    for v in dirs:
        cc, dd = c0d(th + 1j * H * np.asarray(v, float), tau, B)
        dS.append(Si @ sig(cc.imag / H, dd.imag / H))
    p = len(dirs)
    I = np.zeros((p, p))
    for i in range(p):
        for j in range(i, p):
            I[i, j] = I[j, i] = 0.5 * np.trace(dS[i] @ dS[j])
    return I


def eff(th, tau, B, red, tgt=2):
    idx = list(red) + [tgt]
    I = fisher_dirs(th, tau, B, [E[i] for i in idx])
    r = len(red)
    beta = np.linalg.solve(I[:r, :r], I[:r, r])
    v = E[tgt] - sum(beta[m] * E[red[m]] for m in range(r))
    return I[r, r], fisher_dirs(th, tau, B, [v])[0, 0]


def th_of(gm):
    return np.array([1.0, 1.0, np.log(gm), 1.0])


def check_against_toeplitz():
    worst = 0.0
    for B in [0.0, 1.0]:
        for gm in [10, 320]:
            for tau in [0.3 / gm, 3 / gm, 0.5, 2.0]:
                dirs = [E[0], E[1], E[2]]
                mine = fisher_dirs(th_of(gm), tau, B, dirs)
                ref = T.fisher(th_of(gm), 2, tau, B, dirs)
                rel = np.max(np.abs(mine - ref)) / np.max(np.abs(ref))
                worst = max(worst, rel)
    return worst


def check_mpmath(gm, tau, B):
    """Efficient info (Dx known) at 50 digits: same closed form, mp.diff derivatives (rounding check only)."""
    import mpmath as mp
    mp.mp.dps = 50

    def cd(kap, lg):
        g = mp.e ** lg
        u, Dx = mp.mpf(1), mp.mpf(1)
        a, c = kap + u, u
        m11, m12, m21, m22 = a, mp.mpf(-1), -g * c, g
        A = mp.matrix([[2 * m11, 2 * m12, 0], [m21, m11 + m22, m12], [0, 2 * m21, 2 * m22]])
        p = mp.lu_solve(A, mp.matrix([2 * Dx, 0, 2 * g * B]))
        p11, p12 = p[0], p[1]
        tr, det = m11 + m22, m11 * m22 - m12 * m21
        disc = mp.sqrt(tr * tr / 4 - det)
        l1, l2 = tr / 2 - disc, tr / 2 + disc
        R1 = ((m11 - l2) * p11 + m12 * p12) / (l1 - l2)
        R2 = -((m11 - l1) * p11 + m12 * p12) / (l1 - l2)
        return R1 + R2, -R1 * mp.expm1(-l1 * tau) - R2 * mp.expm1(-l2 * tau)

    k0, g0 = mp.mpf(1), mp.log(gm)
    c0, d = cd(k0, g0)
    S = mp.matrix([[c0, -d], [-d, 2 * d]])
    Si = S ** -1
    dk = [mp.diff(lambda k: cd(k, g0)[i], k0) for i in (0, 1)]
    dl = [mp.diff(lambda l: cd(k0, l)[i], g0) for i in (0, 1)]
    M = lambda q: Si * mp.matrix([[q[0], -q[1]], [-q[1], 2 * q[1]]])
    Mk, Ml = M(dk), M(dl)
    tr = lambda X: X[0, 0] + X[1, 1]
    Ikk, Ikl, Ill = tr(Mk * Mk) / 2, tr(Mk * Ml) / 2, tr(Ml * Ml) / 2
    return float(Ill - Ikl ** 2 / Ikk)


if __name__ == '__main__':
    print(f'pair info vs toeplitz.fisher(n=2), worst rel diff over 16 points: {check_against_toeplitz():.2e}')
    for (gm, s, B) in [(320, 0.01, 0.0), (320, 0.1, 0.0), (40, 0.01, 1.0), (320, 1.0, 1.0)]:
        tau = s / gm
        mine = eff(th_of(gm), tau, B, [0])[1]
        ref = check_mpmath(gm, tau, B)
        print(f'mpmath check gamma={gm} s={s} B={B}: double {mine:.10e}  mp {ref:.10e}  rel {abs(mine-ref)/abs(ref):.1e}')
