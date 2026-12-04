"""Work item B, world W2a: one limit cycle, a closed family, through the real code path.

Base: van der Pol mu = 1 (the field f of check_limit_cycle_backward_error.py, loaded by ast, not retyped).
Group: linear P, phase reparametrisation R_eps (polar (r, phi) -> (r, phi + eps sin phi)), time scale c; lag tau;
base observable h0 = x + beta v, pulled back. theta = (c, tau, P11, P12, P21, P22, eps, beta).
Each record is made by integrating the PUSHED field c * DPhi f(Phi^-1 z) with RK4 (200 steps per lag) and observing
h0(Phi^-1 z). rho is read from the record alone: rotation per lag from the angle of the window-2 delay vector about its
mean (rotation_per_lag of the same file), and the Fourier coefficients of the record as a function of phase
(function_of_phase of the same file), aligned so the first harmonic is a positive cosine.

Run:  perl -e 'alarm shift; exec @ARGV' 120 python3 -I w2a_cycle_closed.py
"""

import ast
import math
import os

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.normpath(os.path.join(HERE, "..", "..", "check_limit_cycle_backward_error.py"))


def load():
    tree = ast.parse(open(SRC).read())
    keep = [n for n in tree.body if isinstance(n, (ast.Import, ast.ImportFrom, ast.FunctionDef))
            or (isinstance(n, ast.Assign) and {x.id for t in n.targets for x in ast.walk(t) if isinstance(x, ast.Name)} <= {"MU", "LAG"})]
    ns = {}
    exec(compile(ast.Module(body=keep, type_ignores=[]), SRC, "exec"), ns)
    return ns


NS = load()
assert NS["MU"] == 1.0
f_vdp, rotation_per_lag, function_of_phase = NS["f"], NS["rotation_per_lag"], NS["function_of_phase"]

NAMES = ["c", "tau", "P11", "P12", "P21", "P22", "eps", "beta"]
TAU0 = 1.006836   # rotation per lag 1/(6 + golden mean) = 0.151102, far from low-order rationals
TH0 = np.array([1.0, TAU0, 1.0, 0.3, -0.2, 1.1, 0.2, 0.3])
STEPS, NLAG, NDISC, HARM = 150, 1000, 30, 30


def phi_inv(z, P, eps):
    """y = R_eps^-1 (P^-1 z), vectorised over the first axis (z shape (m, 2), P (m, 2, 2), eps (m,))."""
    w = np.linalg.solve(P, z[..., None])[..., 0]
    r = np.hypot(w[:, 0], w[:, 1]); psi = np.arctan2(w[:, 1], w[:, 0])
    phi = psi - eps * np.sin(psi)
    for _ in range(6):
        phi -= (phi + eps * np.sin(phi) - psi) / (1 + eps * np.cos(phi))
    return np.stack([r * np.cos(phi), r * np.sin(phi)], 1), r, phi


def phi_fwd(y, P, eps):
    r = np.hypot(y[:, 0], y[:, 1]); phi = np.arctan2(y[:, 1], y[:, 0])
    psi = phi + eps * np.sin(phi)
    zr = np.stack([r * np.cos(psi), r * np.sin(psi)], 1)
    return np.einsum("mij,mj->mi", P, zr)


def field(z, c, P, eps):
    y, r, phi = phi_inv(z, P, eps)
    fx, fv = f_vdp(y[:, 0], y[:, 1])
    rdot = (y[:, 0] * fx + y[:, 1] * fv) / r
    phidot = (y[:, 0] * fv - y[:, 1] * fx) / (r * r)
    psi = phi + eps * np.sin(phi)
    psidot = (1 + eps * np.cos(phi)) * phidot
    zr_dot = np.stack([rdot * np.cos(psi) - r * np.sin(psi) * psidot, rdot * np.sin(psi) + r * np.cos(psi) * psidot], 1)
    return c[:, None] * np.einsum("mij,mj->mi", P, zr_dot)


def records(TH):
    """Records for a batch of parameter vectors TH (m, 8)."""
    m = len(TH)
    c, tau, P, eps, beta = TH[:, 0], TH[:, 1], TH[:, 2:6].reshape(m, 2, 2), TH[:, 6], TH[:, 7]
    dt = (tau / STEPS)[:, None]
    z = phi_fwd(np.tile([2.0, 0.0], (m, 1)), P, eps)
    out = np.empty((m, NLAG))
    for n in range(NDISC + NLAG):
        if n >= NDISC:
            y, _, _ = phi_inv(z, P, eps)
            out[:, n - NDISC] = y[:, 0] + beta * y[:, 1]
        for _ in range(STEPS):
            k1 = field(z, c, P, eps); k2 = field(z + dt / 2 * k1, c, P, eps)
            k3 = field(z + dt / 2 * k2, c, P, eps); k4 = field(z + dt * k3, c, P, eps)
            z = z + dt / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
    return out


def rho_from_record(s):
    m = s.mean()
    ang = np.unwrap(np.arctan2(s[1:] - m, s[:-1] - m))
    r = rotation_per_lag(ang)
    coef, res = function_of_phase(s, r, HARM)
    a = coef[1::2]; b = coef[2::2]                       # cos and sin coefficients, harmonics 1..HARM
    ck = a - 1j * b
    shift = np.angle(ck[0])
    ck = ck * np.exp(-1j * np.arange(1, HARM + 1) * shift)
    vec = np.concatenate([[r, coef[0], ck[0].real], ck[1:].real, ck[1:].imag])
    return vec, res


T0 = None


def g_funcs(base_cycle):
    """Functionals of theta. base_cycle: samples (y) of the base van der Pol cycle, uniform in time over one period."""
    def amp(th):
        P = th[2:6].reshape(1, 2, 2).repeat(len(base_cycle), 0)
        z = phi_fwd(base_cycle, P, np.full(len(base_cycle), th[6]))
        return z[:, 0].max()
    def speed_ratio(th):
        P = th[2:6].reshape(1, 2, 2).repeat(len(base_cycle), 0)
        e = np.full(len(base_cycle), th[6])
        z = phi_fwd(base_cycle, P, e)
        v = np.linalg.norm(field(z, np.full(len(z), th[0]), P, e), axis=1)
        return v.max() / v.min()
    def sig_range(th):
        u = base_cycle[:, 0] + th[7] * base_cycle[:, 1]
        return u.max() - u.min()
    return [
        ("rotation per lag c*tau/T0", "J", lambda th: th[0] * th[1] / T0),
        ("period T0/c", "S", lambda th: T0 / th[0]),
        ("state-space amplitude max z1", "S", amp),
        ("speed ratio max/min (rescaling-free)", "S", speed_ratio),
        ("signal range", "O", sig_range),
        ("lag tau", "-", lambda th: th[1]),
    ]


def main():
    global T0
    # base cycle and period from the base field with fine RK4 (diagnostic for the functionals only)
    one = np.array([[1.0, 1.0, 1.0, 0.0, 0.0, 1.0, 0.0, 0.0]])
    ybase = np.array([[2.0, 0.0]]); hh = 0.001
    I = np.eye(2)[None]
    for _ in range(40000):
        k1 = field(ybase, np.ones(1), I, np.zeros(1)); k2 = field(ybase + hh / 2 * k1, np.ones(1), I, np.zeros(1))
        k3 = field(ybase + hh / 2 * k2, np.ones(1), I, np.zeros(1)); k4 = field(ybase + hh * k3, np.ones(1), I, np.zeros(1))
        ybase = ybase + hh / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
    traj, t, prev = [], 0.0, ybase.copy()
    crossings = []
    for i in range(16000):
        k1 = field(ybase, np.ones(1), I, np.zeros(1)); k2 = field(ybase + hh / 2 * k1, np.ones(1), I, np.zeros(1))
        k3 = field(ybase + hh / 2 * k2, np.ones(1), I, np.zeros(1)); k4 = field(ybase + hh * k3, np.ones(1), I, np.zeros(1))
        new = ybase + hh / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
        if ybase[0, 1] < 0 <= new[0, 1] and new[0, 0] < 0:
            crossings.append(i * hh + hh * (-ybase[0, 1]) / (new[0, 1] - ybase[0, 1]))
        traj.append(ybase[0].copy()); ybase = new
    T0 = crossings[1] - crossings[0]
    i0 = int(crossings[0] / hh); i1 = int(crossings[1] / hh)
    base_cycle = np.array(traj[i0:i1])
    print(f"base period T0 = {T0:.6f} (RK4 h=0.001, crossing interpolation)")

    P1 = np.array([[0.7, -0.4], [0.5, 1.3]]); lam = 1.6
    TH1 = np.concatenate([[1.0 / lam, TAU0 * lam], P1.ravel(), [-0.35], [0.3]])   # same fibre: c*tau, beta equal
    d = 1e-3
    import sys
    which = sys.argv[1] if len(sys.argv) > 1 else "both"
    chosen = {"theta0": [TH0], "theta1": [TH1], "both": [TH0, TH1]}[which]
    pts = []
    for th in chosen:
        pts.append(th)
        for i in range(8):
            e = np.zeros(8); e[i] = d
            pts += [th + e, th - e]
    recs = records(np.array(pts))
    rhos, ress = zip(*[rho_from_record(s) for s in recs])
    rhos = np.array(rhos)
    print(f"largest fit residual of function_of_phase over all records: {max(ress):.1e} (signal range about 4.4)")
    print(f"rotation per lag read from the record at the first point: {rhos[0][0]:.9f}")
    if which == "both":
        print(f"|rho(theta1) - rho(theta0)| = {np.linalg.norm(rhos[17] - rhos[0]):.2e}  (theta1 = other P, eps, (c, tau) traded)")
    gs = g_funcs(base_cycle)
    labels = {"theta0": ["theta0"], "theta1": ["theta1"], "both": ["theta0", "theta1"]}[which]
    for k, (label, th) in enumerate(zip(labels, chosen)):
        base = 17 * k
        J = np.array([(rhos[base + 1 + 2 * i] - rhos[base + 2 + 2 * i]) / (2 * d) for i in range(8)]).T
        U, s, Vt = np.linalg.svd(J)
        print(f"{label}: singular values of J: {np.array2string(s, precision=2)}")
        print(f"  right singular vectors of the two largest: {np.array2string(Vt[:2], precision=3)}")
        for fixed_lag in (False, True):
            idx = [0, 2, 3, 4, 5, 6, 7] if fixed_lag else list(range(8))
            Js = J[:, idx]
            U, s, Vt = np.linalg.svd(Js)
            rnk = int((s > 1e-4 * s[0]).sum())
            ker = Vt[rnk:]
            print(f"  lag {'fixed' if fixed_lag else 'free'}: rank {rnk}")
            for name, kind, g in gs:
                if fixed_lag and name == "lag tau":
                    continue
                dg = np.array([(g(th + np.eye(8)[i] * d) - g(th - np.eye(8)[i] * d)) / (2 * d) for i in idx])
                if np.linalg.norm(dg) == 0:
                    print(f"    [{kind}] {name:40s} Dg = 0"); continue
                leak = np.abs(ker @ dg).max() / np.linalg.norm(dg) if len(ker) else 0.0
                if leak > 1e-3:
                    kap = math.inf
                else:
                    Jp = Vt[:rnk].T @ np.diag(1 / s[:rnk]) @ U[:, :rnk].T
                    kap = np.linalg.norm(dg @ Jp)
                print(f"    [{kind}] {name:40s} kappa {kap:10.4g}   |Dg on ker J|/|Dg| {leak:.1e}")


if __name__ == "__main__":
    main()
