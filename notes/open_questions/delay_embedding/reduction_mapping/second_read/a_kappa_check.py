"""Second read, item A: kappa_g on the van der Pol cycle by an independent route.

Own cycle (scipy solve_ivp DOP853, rtol 1e-12: the same integrator and tolerance as A, own code; not A's vdp_cycle.py), phase origin at the maximum of x, profile by
FFT (x and dx/dphase from the spectrum). Checks:
 (1) reading (a), window 2: max over phase of kappa_phi = 1/|(x'(phi), x'(phi+s))| at s = 0.2, 0.48, 0.5;
 (2) Gauss-Markov: Monte Carlo of the least-squares phase from a noisy delay vector at two points;
 (3) reading (c) at s = 1/2, window 2, coordinates (phi, mu, rho): kappa_rho at phi = 0.13 and at a turning point.
Run: perl -e 'alarm shift; exec @ARGV' 120 python3 -I a_kappa_check.py
"""
import numpy as np
from scipy.integrate import solve_ivp
from scipy.optimize import brentq, minimize_scalar

N = 4096


def cycle(mu):
    f = lambda t, y: [y[1], mu * (1 - y[0] ** 2) * y[1] - y[0]]
    s = solve_ivp(f, (0, 200), [2.0, 0.0], method="DOP853", rtol=1e-12, atol=1e-13).y[:, -1]
    # period: successive upward crossings of v = 0 with x > 0 (maxima of x)
    ev = lambda t, y: y[1]
    ev.direction = -1
    r = solve_ivp(f, (0, 30), s, method="DOP853", rtol=1e-12, atol=1e-13, events=ev, dense_output=True)
    t0, t1 = r.t_events[0][0], r.t_events[0][1]
    T = t1 - t0
    ts = t0 + T * np.arange(N) / N
    x = r.sol(ts)[0]
    return T, np.fft.rfft(x)[:400]  # harmonics above 400 are below 1e-13


def ev_x(c, phi, deriv=0):
    k = np.arange(len(c))
    w = 2 * np.pi * k
    coef = c * (1j * w) ** deriv
    coef = coef.copy(); coef[1:] *= 2  # one-sided, truncated well below Nyquist
    return np.real(np.exp(1j * np.outer(np.atleast_1d(phi), w)) @ coef) / N


T1, c1 = cycle(1.0)
print(f"period mu=1: {T1:.10f}")
phis = np.arange(4096) / 4096
xp = ev_x(c1, phis, 1)
print("check x(phi+1/2) = -x(phi):", np.max(np.abs(ev_x(c1, phis + 0.5) + ev_x(c1, phis))))
print("(1) reading (a), window 2: max_phi kappa_phi  [A reports 0.160131 (0.2), 0.819987 (0.48)]")
for s in (0.2, 0.48, 0.5):
    sp = np.hypot(xp, ev_x(c1, phis + s, 1))
    print(f"   s={s}: max kappa = {1/sp.min():.6f}   (min speed {sp.min():.3e})")

print("(2) Gauss-Markov: sd(phase LS error)/sigma vs kappa_phi(phi) = 1/|J|, 400 draws, sigma 1e-4")
import sys
DRAWS = int(sys.argv[1]) if len(sys.argv) > 1 else 400
rng = np.random.default_rng(int(sys.argv[2]) if len(sys.argv) > 2 else 7)
for s, phi0 in ((0.2, 0.3), (0.48, 0.1)):
    y0 = np.array([ev_x(c1, phi0)[0], ev_x(c1, phi0 + s)[0]])
    kap = 1 / np.hypot(ev_x(c1, phi0, 1)[0], ev_x(c1, phi0 + s, 1)[0])
    errs = []
    for _ in range(DRAWS):
        y = y0 + 1e-4 * rng.standard_normal(2)
        res = minimize_scalar(lambda p: (ev_x(c1, p)[0] - y[0]) ** 2 + (ev_x(c1, p + s)[0] - y[1]) ** 2,
                              bracket=(phi0 - 1e-3, phi0, phi0 + 1e-3), tol=1e-14)
        errs.append(res.x - phi0)
    print(f"   s={s}, phi={phi0}: kappa={kap:.4f}, sd/sigma={np.std(errs)/1e-4:.4f}, ratio={np.std(errs)/1e-4/kap:.3f}")

print("(3) reading (c), s = 1/2, window 2, coordinates (phi, mu, rho)")
h = 1e-4
Tp, cp = cycle(1 + h)
Tm, cm = cycle(1 - h)
for phi0 in (0.13, 0.0, 0.37):
    xph = ev_x(c1, phi0, 1)[0]
    xmu0 = (ev_x(cp, phi0)[0] - ev_x(cm, phi0)[0]) / (2 * h)
    xmu1 = (ev_x(cp, phi0 + 0.5)[0] - ev_x(cm, phi0 + 0.5)[0]) / (2 * h)
    J = np.array([[xph, xmu0, 0.0],
                  [ev_x(c1, phi0 + 0.5, 1)[0], xmu1, ev_x(c1, phi0 + 0.5, 1)[0]]])
    U, S, Vt = np.linalg.svd(J)
    n = Vt[-1]                       # kernel direction (3 columns, rank 2)
    if S[-1] < 1e-8 * S[0]:
        n2 = Vt[-2]
        print(f"   phi={phi0}: rank 1 (sv {S}); kernel holds rho direction? |n_rho| = {abs(n2[2]):.3f}, {abs(n[2]):.3f}"
              f" -> kappa_rho = inf, kappa_phi = inf")
        continue
    Dg_rho = np.array([0, 0, 1.0]); Dg_phi = np.array([1.0, 0, 0])
    k_rho = np.inf if abs(n[2]) > 1e-6 else np.linalg.norm(Dg_rho @ np.linalg.pinv(J))
    k_phi = np.inf if abs(n[0]) > 1e-6 else np.linalg.norm(Dg_phi @ np.linalg.pinv(J))
    print(f"   phi={phi0}: x'={xph:.4f}; kernel n={np.round(n,4)}; kappa_rho={k_rho:.4f} (hand sqrt2/|x'| = "
          f"{np.sqrt(2)/abs(xph):.4f}); kappa_phi={k_phi}")
