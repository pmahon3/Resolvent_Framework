"""Work item B, worlds W2b (non-closed contrast) and W4 (approach to the cycle; Floquet multiplier).

theta = (mu, c, tau, coefficients of the monomials (x/2)^i (v/3)^j, i + j <= d). System: c * van der Pol(mu).
rho_cyc: (rotation per lag r = c tau / T(mu), aligned Fourier coefficients of u(s) = h(gamma(s)), K harmonics).
rho_nb: rho_cyc plus the first-order jet of the reconstruction at the cycle: log multiplier per lag a = r ln Lambda(mu)
(Lambda = multiplier per period) and aligned, L2-normalised Fourier coefficients of w(s) = grad h(gamma(s)) . xi(s),
xi the periodic Floquet direction. Cycle, period and xi from scipy DOP853 (rtol 1e-13) on the variational system.
kappa_g by eq:condg with Euclidean norms on these coordinates; 1/kappa_mu = distance of J's mu-column from the span of
the other columns.

Run:  perl -e 'alarm shift; exec @ARGV' 120 python3 -I w24_vdp_polynomial.py D_MAX
"""

import math
import sys

import numpy as np
from scipy.integrate import solve_ivp

N, K = 1024, 40
MU0, C0, TAU0 = 1.0, 1.0, 1.0


def vdp_var(t, y, mu):
    x, v = y[0], y[1]
    Phi = y[2:].reshape(2, 2)
    A = np.array([[0.0, 1.0], [-2 * mu * x * v - 1.0, mu * (1 - x * x)]])
    return np.concatenate([[v, mu * (1 - x * x) * v - x], (A @ Phi).ravel()])


_cache = {}


def cycle(mu):
    """Samples of gamma and of the periodic Floquet direction xi at N uniform phases; period; multiplier per period."""
    if mu in _cache:
        return _cache[mu]
    tr = solve_ivp(lambda t, y: vdp_var(t, np.concatenate([y, np.eye(2).ravel()]), mu)[:2], (0, 80), [2.0, 0.0],
                   method="DOP853", rtol=1e-13, atol=1e-13)
    y0 = tr.y[:, -1]
    ev = lambda t, y, mu=mu: y[1]
    ev.direction = -1
    s1 = solve_ivp(lambda t, y: vdp_var(t, np.concatenate([y, np.eye(2).ravel()]), mu)[:2], (0, 30), y0,
                   method="DOP853", rtol=1e-13, atol=1e-13, events=ev)
    starts = [p for p, tt in zip(s1.y_events[0], s1.t_events[0]) if p[0] > 0]
    y0 = starts[0]
    s2 = solve_ivp(vdp_var, (0, 30), np.concatenate([y0, np.eye(2).ravel()]), args=(mu,), method="DOP853",
                   rtol=1e-13, atol=1e-13, events=ev, dense_output=True)
    T = [tt for tt, p in zip(s2.t_events[0], s2.y_events[0]) if p[0] > 0 and tt > 1.0][0]
    M = s2.sol(T)[2:].reshape(2, 2)
    lam, vec = np.linalg.eig(M)
    i = int(np.argmin(np.abs(lam)))
    Lam, xi0 = lam[i].real, vec[:, i].real
    ts = T * np.arange(N) / N
    Y = s2.sol(ts)
    gam = Y[:2].T
    xi = np.array([Y[2:, j].reshape(2, 2) @ xi0 * Lam ** (-ts[j] / T) for j in range(N)])
    _cache[mu] = (gam, xi, T, Lam)
    return _cache[mu]


def monomials(d):
    return [(i, j) for tot in range(d + 1) for i in range(tot + 1) for j in [tot - i]]


def aligned(u, shift=None):
    ck = np.fft.rfft(u)[: K + 1] / len(u)
    if shift is None:
        shift = np.angle(ck[1])
    ck = ck * np.exp(-1j * np.arange(K + 1) * shift)
    return ck, shift


def rho(th, d, nb):
    mu, c, tau = th[:3]
    coef = th[3:]
    gam, xi, T, Lam = cycle(mu)
    X, V = gam[:, 0] / 2, gam[:, 1] / 3
    u = np.zeros(N); hx = np.zeros(N); hv = np.zeros(N)
    for a, (i, j) in zip(coef, monomials(d)):
        u += a * X ** i * V ** j
        if i: hx += a * i * X ** (i - 1) * V ** j / 2
        if j: hv += a * j * X ** i * V ** (j - 1) / 3
    r = c * tau / T
    ck, shift = aligned(u)
    out = [r, ck[0].real, ck[1].real] + list(ck[2:].real) + list(ck[2:].imag)
    if nb:
        w = hx * xi[:, 0] + hv * xi[:, 1]
        w = w / np.sqrt(np.mean(w * w))
        wk, _ = aligned(w, shift)
        sgn = np.sign(wk[1].real) if abs(wk[1].real) > 1e-3 else np.sign(wk[0].real)
        wk = wk * sgn
        out += [r * math.log(Lam)] + list(wk.real) + list(wk[1:].imag)
    return np.array(out)


def base_theta(d):
    coef = np.zeros(len(monomials(d)))
    mons = monomials(d)
    coef[mons.index((1, 0))] = 2.0          # h = x + 0.9 v + 0.2 x^2 in the scaled monomials
    coef[mons.index((0, 1))] = 0.9 * 3
    if d >= 2:
        coef[mons.index((2, 0))] = 0.2 * 4
    return np.concatenate([[MU0, C0, TAU0], coef])


def analyse(d, nb, eps_mu=1e-4, eps=1e-6):
    th = base_theta(d)
    cols = []
    for i in range(len(th)):
        e = eps_mu if i == 0 else eps
        dv = np.zeros(len(th)); dv[i] = e
        cols.append((rho(th + dv, d, nb) - rho(th - dv, d, nb)) / (2 * e))
    J = np.array(cols).T
    s = np.linalg.svd(J, compute_uv=False)
    # 1/kappa_mu = distance of the mu column from the span of the others (lag free); also with lag fixed
    out = {}
    for fixed in (False, True):
        others = [i for i in range(1, len(th)) if not (fixed and i == 2)]
        U, sv, _ = np.linalg.svd(J[:, others], full_matrices=False)   # not QR: c and tau give identical columns
        Q = U[:, : int((sv > 1e-12 * sv[0]).sum())]
        resid = J[:, 0] - Q @ (Q.T @ J[:, 0])
        out[fixed] = (np.linalg.norm(resid), np.linalg.norm(J[:, 0]))
    gam, xi, T, Lam = cycle(MU0)
    # C(mu) = -ln Lambda: its kappa is kappa_mu * |dC/dmu|
    Cp = -math.log(cycle(MU0 + eps_mu)[3]); Cm = -math.log(cycle(MU0 - eps_mu)[3])
    dC = (Cp - Cm) / (2 * eps_mu)
    Tp, Tm = cycle(MU0 + eps_mu)[2], cycle(MU0 - eps_mu)[2]
    return s, out, dC, (Tp - Tm) / (2 * eps_mu), T, -math.log(Lam)


if __name__ == "__main__":
    dmax = int(sys.argv[1]) if len(sys.argv) > 1 else 8
    gam, xi, T, Lam = cycle(MU0)
    print(f"mu = 1: period {T:.8f}, multiplier per period {Lam:.6e}, contraction per period C = {-math.log(Lam):.6f}")
    for nb in (False, True):
        print(f"== {'W4: neighbourhood jet (cycle + Floquet direction + log multiplier per lag)' if nb else 'W2b: cycle only'}")
        for d in range(1, dmax + 1):
            s, out, dC, dT, T, C = analyse(d, nb)
            (rf, nf), (rx, nx) = out[False], out[True]
            k_free, k_fix = 1 / rf, 1 / rx
            print(f"  d={d}: params {3 + len(monomials(d))}, rows {len(rho(base_theta(d), d, nb))}, smallest singular values "
                  f"{np.array2string(s[-3:], precision=2)}; |J_mu| {nf:.3g}; dist(J_mu, span others) lag free {rf:.3e}, "
                  f"lag fixed {rx:.3e}; kappa_mu {k_free:.3g} / {k_fix:.3g}; kappa_C {k_free * abs(dC):.3g} / {k_fix * abs(dC):.3g}")
        print(f"  dC/dmu = {dC:.5f}, dT/dmu = {dT:.5f}")
