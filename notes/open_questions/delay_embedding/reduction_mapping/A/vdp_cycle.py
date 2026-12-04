"""Van der Pol limit cycle, computed independently of batch 9 (scipy DOP853, tight tolerances).

Phase in turns, origin at the maximum of x (v = 0, x > 0). Provides, on a grid of N phases:
x(phi), x'(phi) = T v(phi) (derivative in phase, from v, not from finite differences), the fundamental matrix M(t)
of the variational equation from phase 0, and spectral (Fourier) shifts to evaluate at any lag exactly.
Used by the item-A scripts of PLAN_reduction_mapping_2026-12-03.md.
"""

import numpy as np
from scipy.integrate import solve_ivp

RTOL = ATOL = 1e-12


def rhs(mu):
    def f(t, y):
        x, v = y[0], y[1]
        out = [v, mu * (1 - x * x) * v - x]
        if len(y) > 2:                       # variational equation for the 2x2 fundamental matrix (row major)
            a = np.array([[0.0, 1.0], [-2 * mu * x * v - 1.0, mu * (1 - x * x)]])
            m = np.array(y[2:6]).reshape(2, 2)
            out += list((a @ m).ravel())
        return out
    return f


def cycle(mu=1.0, n=4096, periods=1):
    """Return dict with T, phases, x, xp (= dx/dphi), v, and M on `periods` periods sampled at n per period."""
    f = rhs(mu)
    ev = lambda t, y: y[1]
    ev.direction = -1                       # v goes + to - at the maximum of x
    s = solve_ivp(f, (0, 400), [2.0, 0.0], method="DOP853", rtol=RTOL, atol=ATOL, events=ev)
    te, ye = s.t_events[0], s.y_events[0]
    T = te[-1] - te[-2]
    y0 = ye[-1]
    # refine: integrate one more period from the section point and re-detect the event
    s2 = solve_ivp(f, (0, 1.5 * T), y0, method="DOP853", rtol=RTOL, atol=ATOL, events=ev)
    T = s2.t_events[0][-1]
    y0 = s2.y_events[0][-1]
    t_eval = np.arange(n * periods) * T / n
    s3 = solve_ivp(f, (0, t_eval[-1] + T / n), list(y0) + [1, 0, 0, 1], method="DOP853", rtol=RTOL, atol=ATOL,
                   t_eval=t_eval, dense_output=True)
    x, v = s3.y[0], s3.y[1]
    M = s3.y[2:6].T.reshape(-1, 2, 2)
    MT = s3.sol(T)[2:6].reshape(2, 2)
    return dict(mu=mu, T=T, y0=y0, n=n, phi=np.arange(n * periods) / n, x=x, v=v, xp=T * v, M=M, MT=MT, sol=s3.sol)


def shift(samples, s):
    """Values of a periodic function (samples on one period, n points) at phi + s, exact (spectral) for smooth input."""
    n = len(samples)
    k = np.fft.fftfreq(n, d=1.0 / n)
    return np.real(np.fft.ifft(np.fft.fft(samples) * np.exp(2j * np.pi * k * s)))


def at_phase(samples, phi):
    """Evaluate a periodic function given by n samples at arbitrary phases (trigonometric interpolation)."""
    n = len(samples)
    c = np.fft.fft(samples) / n
    k = np.fft.fftfreq(n, d=1.0 / n)
    phi = np.atleast_1d(phi)
    return np.real(np.exp(2j * np.pi * np.outer(phi, k)) @ c)
