"""Item C, post-hoc checks (not pre-registered): (1) kappa-kappa pair information against tau, split into the
marginal of x0 and the conditional part; (2) sign of the Jacobian determinant of (kappa, lg) -> (c0, d) across the
grid minimum tau0; (3) gamma^2 tau0 at B = 0, 0.25, 0.5, 0.75 against (1 - B)/(2 u Dx - B)."""
import sys
sys.path.insert(0, "/Users/pmahon/Research/Mathematics/Resolvent_Framework/notes/open_questions/delay_embedding/reduction_mapping/C")
import numpy as np
from scipy.optimize import brentq
from pair import fisher_dirs, c0d, th_of, E, eff
from model import H

gm = 320
print('(1) kappa-kappa per pair, B = 0, gamma = 320: total | marginal of x0 (= (dc0/c0)^2/2) | conditional part')
for tau in [1e-4, 1e-3, 1e-2, 0.1, 0.3, 1.0, 3.0]:
    Ikk = fisher_dirs(th_of(gm), tau, 0.0, [E[0]])[0, 0]
    c0, _ = c0d(th_of(gm).astype(complex), tau, 0.0)
    dc0 = c0d(th_of(gm) + 1j * H * E[0], tau, 0.0)[0].imag / H
    marg = 0.5 * (dc0 / c0.real) ** 2
    print(f'   tau={tau:7.0e}: {Ikk:.5e} | {marg:.5e} | {Ikk - marg:.5e}  (cond/tau {(Ikk - marg)/tau:.4e})')


def det(tau, B, gm):
    th = th_of(gm)
    J = []
    for v in (E[0], E[2]):
        cc, dd = c0d(th + 1j * H * v, tau, B)
        J.append([cc.imag / H, dd.imag / H])
    J = np.array(J)
    return J[0, 0] * J[1, 1] - J[0, 1] * J[1, 0]


print('(2)+(3) det J sign change and root tau0; gamma^2 tau0 against (1-B)/(2-B) scaled to B = 0')
for B in [0.0, 0.25, 0.5, 0.75]:
    out = []
    for gm in [40, 320, 3200]:
        lo, hi = 0.5 / gm**2, 20 / gm**2
        dl, dh = det(lo, B, gm), det(hi, B, gm)
        if np.sign(dl) != np.sign(dh):
            t0 = brentq(lambda t: det(t, B, gm), lo, hi, xtol=1e-18, rtol=1e-12)
            e0 = eff(th_of(gm), t0, B, [0])[1]
            out.append(f'gamma={gm}: sign {np.sign(dl):+.0f}->{np.sign(dh):+.0f}, gamma^2 tau0 = {gm*gm*t0:.4f}, Lperp(tau0) = {e0:.1e}')
        else:
            out.append(f'gamma={gm}: no sign change in [0.5,20]/gamma^2')
    print(f'  B={B}: ratio (1-B)/(2-B) / (1/2) = {2*(1-B)/(2-B):.3f}; ' + ' | '.join(out))
