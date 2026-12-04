"""Item C model: the linear slow-fast pair of blocks_reversal, reused through its own code path.

theta = (kappa, Dx, lg, u); b = 1, a = kappa + u, c = u, Dz = B; gamma = exp(lg), eps = 1/gamma.
acov is blocks_reversal's toeplitz.acov (imported, not retyped). components() splits it into two exponentials
R1 e^{-l1 t} + R2 e^{-l2 t}; check_components() asserts the split sums to toeplitz.acov in value and complex-step
derivative.
"""
import sys
import numpy as np

BR = '/Users/pmahon/Research/Statistics/identification-through-reduction/notes/blocks_reversal'
sys.path.insert(0, BR)
import toeplitz as T  # noqa: E402

acov = T.acov
H = 1e-30


def components(th, B):
    """(R1, R2, l1, l2) with c(t) = R1 e^{-l1 t} + R2 e^{-l2 t}; analytic in theta (complex-step safe).
    Same algebra as toeplitz.acov; check_components() asserts agreement with it."""
    kap, Dx, lg, u = th
    g = np.exp(lg)
    a, c = kap + u, u
    m11, m12, m21, m22 = a, -1.0, -g * c, g
    tr, det = m11 + m22, m11 * m22 - m12 * m21
    disc = np.sqrt(tr * tr / 4 - det)
    l1, l2 = tr / 2 - disc, tr / 2 + disc
    M = np.array([[m11, m12], [m21, m22]], dtype=complex)
    s1, s2 = 2 * Dx, 2 * g * B
    A = np.array([[2 * m11, 2 * m12, 0], [m21, m11 + m22, m12], [0, 2 * m21, 2 * m22]], dtype=complex)
    p11, p12, p22 = np.linalg.solve(A, np.array([s1, 0, s2], dtype=complex))
    P = np.array([[p11, p12], [p12, p22]])
    I2 = np.eye(2)
    R1 = ((M - l2 * I2) @ P)[0, 0] / (l1 - l2)
    R2 = -((M - l1 * I2) @ P)[0, 0] / (l1 - l2)
    return R1, R2, l1, l2


def check_components(B=0.0):
    worst = 0.0
    for gm in [10, 320]:
        th = np.array([1.0, 1.0, np.log(gm), 1.0], complex)
        lags = np.array([0.0, 0.1 / gm, 1 / gm, 0.3, 2.0])
        for v in np.eye(4):
            thc = th + 1j * H * v
            R1, R2, l1, l2 = components(thc, B)
            mine = R1 * np.exp(-l1 * lags) + R2 * np.exp(-l2 * lags)
            ref = acov(thc, lags, B)
            worst = max(worst, np.max(np.abs(mine.real - ref.real) / np.abs(ref.real)),
                        np.max(np.abs(mine.imag - ref.imag) / (np.abs(ref.imag) + 1e-300 + 1e-12 * H)))
    return worst


def spectrum(th, B, w):
    """Closed-form spectrum of x (BLOCKS_REVERSAL_CHECK.md §1), real theta: S = [2Dx(w^2+g^2)+2gB]/|.|^2."""
    kap, Dx, lg, u = th
    g = np.exp(lg)
    # (iw+a)(iw+g) - g u ... X = (iw+g) N1 + N2, |N1|^2 = 2Dx, |N2|^2 = 2 g Dz, b = 1, B = Dz
    num = 2 * Dx * (w**2 + g**2) + 2 * g * B
    den = (g * kap - w**2) ** 2 + w**2 * (kap + u + g) ** 2
    return num / den


def acov_from_spectrum(th, B, t):
    """c(t) = (1/pi) int_0^inf S(w) cos(w t) dw, by quad with a weight (independent route)."""
    from scipy.integrate import quad
    f = lambda w: spectrum(th, B, w)
    if t == 0:
        v1 = quad(f, 0, np.exp(th[2]), limit=500)[0]
        v2 = quad(f, np.exp(th[2]), np.inf, limit=500)[0]
        return (v1 + v2) / np.pi
    return quad(f, 0, np.inf, weight='cos', wvar=t, limit=2000)[0] / np.pi


if __name__ == '__main__':
    for B in [0.0, 1.0]:
        print(f'B={B}: components vs toeplitz.acov, worst rel. diff (value and complex-step deriv): {check_components(B):.2e}')
        for gm in [10, 320]:
            th = np.array([1.0, 1.0, np.log(gm), 1.0])
            for t in [0.0, 0.5 / gm, 0.3, 2.0]:
                ref = acov(th.astype(complex), [t], B)[0].real
                sp = acov_from_spectrum(th, B, t)
                print(f'   gamma={gm:4d} t={t:8.5f}  acov={ref:.12e}  from spectrum={sp:.12e}  rel={abs(sp-ref)/abs(ref):.1e}')
