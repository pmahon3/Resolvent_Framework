"""Item C, delay sequence x(0), x(tau), x(2 tau), ...: information per unit time by Whittle on the closed-form
sampled spectrum (two-exponential autocovariance from model.components, i.e. toeplitz.acov's algebra):

  f(w) = sum_j R_j (1 - r_j^2) / ((1 - r_j)^2 + 4 r_j sin^2(w/2)),   r_j = exp(-l_j tau),
  info per sample = (1/2pi) int_0^pi dlog f . dlog f dw,  per unit time = that / tau.

Complex-step derivatives; log-spaced quadrature in w. Efficient part along the least-favourable direction.
"""
import sys
sys.path.insert(0, "/Users/pmahon/Research/Mathematics/Resolvent_Framework/notes/open_questions/delay_embedding/reduction_mapping/C")
import numpy as np
from model import components, H

E = np.eye(4)


def logf(th, tau, B, w):
    R1, R2, l1, l2 = components(th, B)
    out = 0
    s2 = np.sin(w / 2) ** 2
    for R, l in ((R1, l1), (R2, l2)):
        om = -np.expm1(-l * tau)          # 1 - r
        op = -np.expm1(-2 * l * tau)      # 1 - r^2
        r = np.exp(-l * tau)
        out = out + R * op / (om * om + 4 * r * s2)
    return np.log(out)


def grid(th, tau, B, npts):
    R1, R2, l1, l2 = components(np.asarray(th, complex), B)
    wlo = 1e-5 * min(abs(l1.real) * tau, 1.0)
    y = np.linspace(np.log(wlo), np.log(np.pi), npts)
    return wlo, y


def info(th, tau, B, dirs, npts=40001):
    th = np.asarray(th, float)
    wlo, y = grid(th, tau, B, npts)
    w = np.exp(y)
    sc = [logf(th + 1j * H * np.asarray(v, float), tau, B, w).imag / H for v in dirs]
    p = len(dirs)
    I = np.zeros((p, p))
    for i in range(p):
        for j in range(i, p):
            g = sc[i] * sc[j]
            val = np.trapz(g * w, y) + g[0] * wlo   # log-variable trapezoid + flat [0, wlo] piece
            I[i, j] = I[j, i] = val / (2 * np.pi) / tau
    return I


def eff(th, tau, B, red, tgt=2, npts=40001):
    idx = list(red) + [tgt]
    I = info(th, tau, B, [E[i] for i in idx], npts)
    r = len(red)
    beta = np.linalg.solve(I[:r, :r], I[:r, r])
    v = E[tgt] - sum(beta[m] * E[red[m]] for m in range(r))
    return I[r, r], info(th, tau, B, [v], npts)[0, 0]


def th_of(gm):
    return np.array([1.0, 1.0, np.log(gm), 1.0])


if __name__ == '__main__':
    # matching checks against BLOCKS_REVERSAL_CHECK.md
    print('Kalman row, gamma = 320, gamma*Lperp (registered: B=0 Dx free .246 .242 .086 .0038 .00044;'
          ' Dx known .246 .243 .198 .127 .076; B=1 free .062 .061 .022 .00095 .00011; known .062 .062 .050 .032 .019)')
    for B in [0.0, 1.0]:
        for s in [0.03, 0.3, 3, 10, 20]:
            tau = s / 320
            _, kn = eff(th_of(320), tau, B, [0])
            _, fr = eff(th_of(320), tau, B, [0, 1])
            _, kn2 = eff(th_of(320), tau, B, [0], npts=80001)
            print(f'  B={B} s={s:5}: Dx free {320*fr:.4f}  Dx known {320*kn:.4f}  (grid x2: {320*kn2:.4f})')
    print('Toeplitz Delta = 1, B = 0, gamma = 320 (registered: L 9.78e-6, Lperp known 7.67e-6, free 3.79e-11)')
    L, kn = eff(th_of(320), 1.0, 0.0, [0])
    _, fr = eff(th_of(320), 1.0, 0.0, [0, 1])
    print(f'  L {L:.4e}  Lperp known {kn:.4e}  Lperp free {fr:.4e}')
    print('Continuous limit, gamma = 320, B = 0 (registered L = 7.73e-4, Whittle 7.7278e-4)')
    for s in [0.01, 0.001]:
        L, kn = eff(th_of(320), s / 320, 0.0, [0])
        print(f'  s={s}: L {L:.5e}  Lperp known {kn:.5e}')
