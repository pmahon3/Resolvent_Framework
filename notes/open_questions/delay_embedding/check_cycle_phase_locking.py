"""Reversal check of batch 4 (CYCLE_ROTATION_REVERSAL_CHECK.md): does the scheme's map on its invariant curve phase-lock?

The steppers are NOT retyped here. They are taken from check_limit_cycle_backward_error.py by parsing its source and
executing only its imports, its function definitions and the constants MU and LAG (that file has no main guard).

Run:  python3 -I check_cycle_phase_locking.py STAGE [args]
STAGE in survey, scan, newton, gap, widths, narrow, twophase, atest, refine, nudge, floor (arguments: see the bottom of the file;
the exact commands used are listed in CYCLE_ROTATION_REVERSAL_CHECK.md).
"""

import ast
import math
import os
import sys

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(HERE, "check_limit_cycle_backward_error.py")


def load_real_scheme():
    tree = ast.parse(open(SRC).read())
    keep = []
    for node in tree.body:
        if isinstance(node, (ast.Import, ast.ImportFrom, ast.FunctionDef)):
            keep.append(node)
        elif isinstance(node, ast.Assign) and all(isinstance(t, ast.Tuple) or isinstance(t, ast.Name) for t in node.targets):
            names = [n.id for t in node.targets for n in ast.walk(t) if isinstance(n, ast.Name)]
            if set(names) <= {"MU", "LAG"}:
                keep.append(node)
    ns = {}
    exec(compile(ast.Module(body=keep, type_ignores=[]), SRC, "exec"), ns)
    return ns


NS = load_real_scheme()
TWO_PI = 2 * math.pi


def stepper(name):
    return NS[name]


def run(fn, h, n_discard, n_keep, z0=(2.0, 0.0), bound=1e3):
    """Discard, then keep n_keep points and the unwrapped angle. Returns None if the orbit leaves the bound."""
    x, v = z0
    for _ in range(n_discard):
        x, v = fn(x, v, h)
        if not (abs(x) < bound and abs(v) < bound):
            return None
    xs, vs, ang = np.empty(n_keep), np.empty(n_keep), np.empty(n_keep)
    prev, total = math.atan2(v, x), 0.0
    for n in range(n_keep):
        xs[n], vs[n], ang[n] = x, v, total
        x, v = fn(x, v, h)
        if not (abs(x) < bound and abs(v) < bound):
            return None
        now = math.atan2(v, x)
        d = now - prev
        d -= TWO_PI * round(d / TWO_PI)
        total += d
        prev = now
    return xs, vs, ang, (x, v)


def minimal_period(xs, vs, ang, max_period=240, tol=1e-10):
    """Smallest P with max |z(n+P) - z(n)| < tol over the kept points, and the winding p over P steps; else None."""
    for P in range(1, max_period + 1):
        if float(np.hypot(xs[P:] - xs[:-P], vs[P:] - vs[:-P]).max()) < tol:
            return P, round(abs(ang[P] - ang[0]) / TWO_PI)
    return None


def survey(scheme, mu, h_lo, h_hi, dh, n_discard=20000, quiet=False):
    NS["MU"] = mu
    fn = stepper(scheme)
    print(f"# survey {scheme} mu={mu}, discard {n_discard}, keep 4000: h, rho per step, 1/rho, periodic (p/q) or not, roughness, rmax")
    k, runs = 0, []
    while True:
        h = h_lo + k * dh
        k += 1
        if h > h_hi + 1e-12:
            break
        out = run(fn, h, n_discard, 4000)
        if out is None:
            print(f"{h:.5f}  unbounded")
            continue
        xs, vs, ang, _ = out
        rho = abs(ang[-1] - ang[0]) / (TWO_PI * (len(ang) - 1))
        per = minimal_period(xs, vs, ang)
        th = np.arctan2(vs, xs)
        order = np.argsort(th)
        r = np.hypot(xs, vs)[order]
        rough = float(np.abs(np.diff(r)).max())
        tag = f"PERIODIC p/q = {per[1]}/{per[0]}" if per else "not periodic (P <= 240, tol 1e-10)"
        if per or not quiet:
            print(f"{h:.5f}  rho {rho:.6f}  1/rho {1 / rho:8.4f}  {tag}  rough {rough:.2e}  rmax {r.max():.3f}")


# ---------------------------------------------------------------------------------------------------------------------
# q-step map through the real stepper; exact Jacobian by the complex step (the real stepper accepts complex numbers)

def iterate(fn, x, v, h, n):
    for _ in range(n):
        x, v = fn(x, v, h)
    return x, v


def jacobian_q(fn, x, v, h, q, eps=1e-30):
    a = iterate(fn, complex(x, eps), complex(v, 0.0), h, q)
    b = iterate(fn, complex(x, 0.0), complex(v, eps), h, q)
    return np.array([[a[0].imag / eps, b[0].imag / eps], [a[1].imag / eps, b[1].imag / eps]])


def newton(fn, x, v, h, q, max_iter=40, tol=3e-14):
    """Solve F_h^q(z) = z. Returns (x, v, residual, multipliers sorted by modulus descending) or None."""
    for _ in range(max_iter):
        fx, fv = iterate(fn, x, v, h, q)
        r = np.array([fx - x, fv - v])
        J = jacobian_q(fn, x, v, h, q)
        if not np.all(np.isfinite(J)) or float(np.abs(r).max()) > 1e3:
            return None
        if float(np.abs(r).max()) < tol:
            lam = np.linalg.eigvals(J)
            lam = lam[np.argsort(-np.abs(lam))]
            return x, v, float(np.abs(r).max()), lam
        try:
            d = np.linalg.solve(J - np.eye(2), -r)
        except np.linalg.LinAlgError:
            return None
        x, v = x + d[0], v + d[1]
    return None


def tangential_gap(fn, x, v, h, q):
    """Signed displacement of the q-step map along the direction of motion. > 0: the point has gone past itself."""
    x1, v1 = fn(x, v, h)
    xq, vq = iterate(fn, x, v, h, q)
    tx, tv = x1 - x, v1 - v
    return ((xq - x) * tx + (vq - v) * tv) / math.hypot(tx, tv)


def winding(fn, x, v, h, q):
    """Whole turns made in q steps from (x, v)."""
    prev, total = math.atan2(v, x), 0.0
    for _ in range(q):
        x, v = fn(x, v, h)
        now = math.atan2(v, x)
        d = now - prev
        d -= TWO_PI * round(d / TWO_PI)
        total += d
        prev = now
    return total / TWO_PI


# ---------------------------------------------------------------------------------------------------------------------
# R1: direct iteration across a tongue

def scan(scheme, mu, p, q, h_lo, h_hi, n_h, n_discard=400000, n_keep=4000):
    NS["MU"] = mu
    fn = stepper(scheme)
    n_keep -= n_keep % q
    print(f"# scan {scheme} mu={mu} p/q={p}/{q}, discard {n_discard}, keep {n_keep}")
    print("# h, closure max|z(n+q)-z(n)| over the kept points, minimal period, rho - p/q from the kept window, tangential gap min and max over the kept points")
    for i in range(n_h):
        h = h_lo + (h_hi - h_lo) * i / (n_h - 1)
        out = run(fn, h, n_discard, n_keep + q + 1)
        if out is None:
            print(f"{h:.8f} unbounded")
            continue
        xs, vs, ang, _ = out
        clo = float(np.hypot(xs[q:] - xs[:-q], vs[q:] - vs[:-q]).max())
        per = minimal_period(xs, vs, ang, max_period=4 * q, tol=1e-12)
        rho = abs(ang[n_keep] - ang[0]) / (TWO_PI * n_keep)
        tx, tv = xs[1:-q + 1] - xs[:-q], vs[1:-q + 1] - vs[:-q]
        gap = ((xs[q:] - xs[:-q]) * tx[: len(xs) - q] + (vs[q:] - vs[:-q]) * tv[: len(xs) - q]) / np.hypot(tx, tv)[: len(xs) - q]
        print(f"{h:.8f}  closure {clo:.2e}  period {per[0] if per else '-':>3}  rho-p/q {rho - p / q:+.3e}  gap [{gap.min():+.2e}, {gap.max():+.2e}]")


# ---------------------------------------------------------------------------------------------------------------------
# R2: Newton continuation of the sink orbit to both folds

def find_interior(fn, p, q, h_lo, h_hi, n_try=41, n_discard=200000):
    """An h in the bracket where direct iteration closes up with period q and winding p."""
    best = None
    for i in range(n_try):
        h = h_lo + (h_hi - h_lo) * i / (n_try - 1)
        x, v = iterate(fn, 2.0, 0.0, h, n_discard)
        if not (abs(x) < 1e3):
            continue
        xq, vq = iterate(fn, x, v, h, q)
        c = math.hypot(xq - x, vq - v)
        if c < 1e-9 and (best is None or c < best[0]):
            sol = newton(fn, x, v, h, q)
            if sol and abs(abs(winding(fn, sol[0], sol[1], h, q)) - p) < 1e-6:
                best = (c, h, sol)
    return best


def continue_to_fold(fn, q, h0, sol0, direction, ds0, s_min=1e-15):
    """Follow the sink branch (leading multiplier real, in (0, 1)) in h until the step falls below s_min. Returns the last h, and the trail."""
    h, (x, v) = h0, sol0[:2]
    px, pv, ph = x, v, h
    s, trail = ds0, []
    while s > s_min:
        hn = h + direction * s
        # secant predictor
        gx = x + (x - px) * (hn - h) / (h - ph) if h != ph else x
        gv = v + (v - pv) * (hn - h) / (h - ph) if h != ph else v
        sol = newton(fn, gx, gv, hn, q)
        if sol is None:
            sol = newton(fn, x, v, hn, q)
        ok = False
        if sol is not None:
            lam = sol[3]
            jump = math.hypot(sol[0] - x, sol[1] - v)
            l1 = lam[0]
            ok = abs(l1.imag) < 1e-9 and 0.0 < l1.real < 1.0 and jump < 0.3
        if ok:
            px, pv, ph = x, v, h
            x, v, h = sol[0], sol[1], hn
            trail.append((h, float(sol[3][0].real), float(abs(sol[3][1])), x, v))
        else:
            s /= 2
    return h, trail


def find_saddle(fn, q, h, node, p):
    """The saddle partner: a fixed point of the q-step map with a real multiplier above 1, sought along the node orbit's chords."""
    x0, v0 = node
    x1, v1 = fn(x0, v0, h)
    orbit = [(x0, v0)]
    for _ in range(q - 1):
        orbit.append(fn(*orbit[-1], h))
    found = []
    # neighbours along the curve of orbit[0] are the orbit points closest in polar angle
    a0 = math.atan2(v0, x0)
    def dang(z):
        d = math.atan2(z[1], z[0]) - a0
        return abs(d - TWO_PI * round(d / TWO_PI))
    nbrs = sorted(orbit[1:], key=dang)[:2]
    for nb in nbrs:
        for frac in (0.5, 0.35, 0.65, 0.2, 0.8, 0.1, 0.9):
            gx, gv = x0 + frac * (nb[0] - x0), v0 + frac * (nb[1] - v0)
            gx, gv = iterate(fn, gx, gv, h, 0)
            sol = newton(fn, gx, gv, h, q)
            if sol is None:
                continue
            l1 = sol[3][0]
            if abs(l1.imag) < 1e-9 and l1.real > 1.0 and abs(abs(winding(fn, sol[0], sol[1], h, q)) - p) < 1e-6:
                found.append(sol)
                break
    return found


def tongue_newton(scheme, mu, p, q, h_lo, h_hi, verbose=True):
    NS["MU"] = mu
    fn = stepper(scheme)
    best = find_interior(fn, p, q, h_lo, h_hi)
    if best is None:
        print(f"newton {scheme} mu={mu} {p}/{q}: no interior point found by direct iteration in [{h_lo}, {h_hi}]")
        return None
    _, h0, sol0 = best
    ds0 = (h_hi - h_lo) / 400
    lo, trail_lo = continue_to_fold(fn, q, h0, sol0, -1, ds0)
    hi, trail_hi = continue_to_fold(fn, q, h0, sol0, +1, ds0)
    width = hi - lo
    # consistency: near a fold (1 - lambda)^2 is linear in h; extrapolate the last points to zero
    def extrap(trail):
        pts = [(t[0], (1 - t[1]) ** 2) for t in trail if 1e-6 < 1 - t[1] < 0.05]
        if len(pts) < 3:
            return float("nan")
        hh, yy = np.array([a for a, _ in pts[-8:]]), np.array([b for _, b in pts[-8:]])
        c = np.polyfit(hh - hh[-1], yy, 1)
        return hh[-1] - c[1] / c[0]
    e_lo, e_hi = extrap(trail_lo), extrap(trail_hi)
    lam0 = sol0[3]
    # minimal period of the Newton orbit
    x, v = sol0[:2]
    minper = q
    for d in range(1, q):
        if q % d == 0:
            xd, vd = iterate(fn, x, v, h0, d)
            if math.hypot(xd - x, vd - v) < 1e-9:
                minper = d
                break
    sad = find_saddle(fn, q, h0, sol0[:2], p)
    print(f"newton {scheme} mu={mu} {p}/{q}: interior h0={h0:.10f} sink multipliers {lam0[0].real:.6f}, {abs(lam0[1]):.2e}; minimal period {minper}; winding {abs(winding(fn, x, v, h0, q)):.9f}")
    print(f"   folds: h- = {lo:.13f}, h+ = {hi:.13f}, width {width:.6e}   [(1-lambda)^2 extrapolation: h- {e_lo:.13f}, h+ {e_hi:.13f}]")
    if trail_lo and trail_hi:
        print(f"   leading multiplier at the last accepted point: lower {trail_lo[-1][1]:.9f}, upper {trail_hi[-1][1]:.9f}")
    if sad:
        for sdl in sad:
            print(f"   saddle partner at h0: ({sdl[0]:+.9f}, {sdl[1]:+.9f}) multipliers {sdl[3][0].real:.6f}, {abs(sdl[3][1]):.2e}; residual {sdl[2]:.1e}")
    else:
        print("   saddle partner at h0: not found from chord guesses")
    return lo, hi, h0, sol0


# ---------------------------------------------------------------------------------------------------------------------
# R3: tongue edges from the sign of the tangential gap over the curve (works when the tongue is too narrow to iterate into)

def gap_at_h(fn, h, q, n_relax=20000):
    x, v = iterate(fn, 2.0, 0.0, h, n_relax)
    if not (abs(x) < 1e3):
        return None
    return tangential_gap(fn, x, v, h, q), winding(fn, x, v, h, q)


def tongue_gap(scheme, mu, p, q, t_lo=6.50, t_hi=6.85, n_pts=400, relax_periods=7, advance=0.3819660113):
    NS["MU"] = mu
    fn = stepper(scheme)
    # 1. bracket the crossing rho = p/q by the sign of the gap at one point
    a, b = t_lo * p / q, t_hi * p / q
    ga, gb = gap_at_h(fn, a, q), gap_at_h(fn, b, q)
    if ga is None or gb is None or not (ga[0] < 0 < gb[0]) or round(abs(ga[1])) != p or round(abs(gb[1])) != p:
        print(f"gap {scheme} mu={mu} {p}/{q}: no clean bracket: {ga} at {a:.5f}, {gb} at {b:.5f}")
        return None
    for _ in range(60):
        m = (a + b) / 2
        gm = gap_at_h(fn, m, q)
        if gm[0] < 0:
            a = m
        else:
            b = m
        if b - a < 1e-15:
            break
    h_star = (a + b) / 2
    # 2. points spread along the curve: an orbit of the q-step map at a step h' well outside the tongue, where it
    #    moves along the curve by about `advance` of a one-step hop per q steps. Each point is then relaxed onto the
    #    curve of the step under test (the transverse multiplier per q steps is about 1e-3). The sign pattern of the
    #    gap repeats from one hop to the next, so what matters is how finely the sample fills one hop: `advance` is
    #    the golden-mean fraction by default (the first runs used 0.3 and 160 points, which fills a hop in about ten
    #    places only and read the widths up to 3% narrow).
    h_far = h_star * (1 + advance / q)
    x, v = iterate(fn, 2.0, 0.0, h_far, 30000)
    pts, far_gaps = [], []
    for _ in range(n_pts):
        pts.append((x, v))
        far_gaps.append(tangential_gap(fn, x, v, h_far, q))
        x, v = iterate(fn, x, v, h_far, q)

    def extremes(h):
        g = []
        for (x, v) in pts:
            x, v = iterate(fn, x, v, h, relax_periods * q)
            g.append(tangential_gap(fn, x, v, h, q))
        return min(g), max(g)

    m0, M0 = extremes(h_star)

    def root(which):
        # which = 1: zero of the max over the curve (lower edge); 0: zero of the min (upper edge)
        pad = max(4 * (M0 - m0) / 10.0, 1e-13)
        for _ in range(40):
            lo, hi = h_star - pad, h_star + pad
            if extremes(lo)[which] < 0 < extremes(hi)[which]:
                break
            pad *= 2
        else:
            return float("nan")
        for _ in range(60):
            mid = (lo + hi) / 2
            if mid == lo or mid == hi:
                break
            if extremes(mid)[which] < 0:
                lo = mid
            else:
                hi = mid
        return (lo + hi) / 2

    h_minus, h_plus = root(1), root(0)
    mm, Mm = extremes(h_minus)
    mp, Mp = extremes(h_plus)
    print(f"gap {scheme} mu={mu} {p}/{q}: crossing h* = {h_star:.14f}; edges h- = {h_minus:.16f}, h+ = {h_plus:.16f}, width {h_plus - h_minus:.4e}; "
          f"gap over the curve at h-: [{mm:+.2e}, {Mm:+.2e}], at h+: [{mp:+.2e}, {Mp:+.2e}]; "
          f"sample of {n_pts} points taken at h' = {h_far:.6f} where the gap is in [{min(far_gaps):+.2e}, {max(far_gaps):+.2e}]")
    return h_star, h_minus, h_plus, pts


def narrow(scheme, mu, p, q, t_lo=6.50, t_hi=6.85, relax_periods=7):
    """A tongue too narrow to iterate into: Newton for the sink and the saddle at its centre, seeded from sign changes of the gap."""
    out = tongue_gap(scheme, mu, p, q, t_lo, t_hi)
    if out is None:
        return
    fn = stepper(scheme)
    _, h_minus, h_plus, pts = out
    h_mid = (h_minus + h_plus) / 2
    rel = [iterate(fn, x, v, h_mid, relax_periods * q) for (x, v) in pts]
    g = [tangential_gap(fn, x, v, h_mid, q) for (x, v) in rel]
    shown = 0
    for i in range(len(g) - 1):
        if g[i] * g[i + 1] < 0 and shown < 4:
            t = g[i] / (g[i] - g[i + 1])
            gx, gv = rel[i][0] + t * (rel[i + 1][0] - rel[i][0]), rel[i][1] + t * (rel[i + 1][1] - rel[i][1])
            sol = newton(fn, gx, gv, h_mid, q)
            kind = "sink (gap + then -)" if g[i] > 0 else "saddle (gap - then +)"
            if sol is None:
                print(f"   narrow {p}/{q} at h = {h_mid:.16f}: Newton failed from a {kind} seed")
            else:
                l1 = sol[3][0]
                print(f"   narrow {p}/{q} at h = {h_mid:.16f}: {kind}: fixed point of the q-step map ({sol[0]:+.12f}, {sol[1]:+.12f}), residual {sol[2]:.1e}, "
                      f"multipliers 1 {1 - l1.real:+.3e} (so 1 - lambda = {1 - l1.real:.3e}) and {abs(sol[3][1]):.2e}; winding {abs(winding(fn, sol[0], sol[1], h_mid, q)):.9f}; moved {math.hypot(sol[0] - gx, sol[1] - gv):.1e} from the seed")
            shown += 1


def widths(scheme, mu, p, qs, label):
    """Gap-route widths for a list of q, then the fits of ln(width) against q and against 1/h, and the extrapolations."""
    rows = []
    for q in qs:
        out = tongue_gap(scheme, mu, p, q, t_lo=6.7, t_hi=9.5) if scheme == "euler" else tongue_gap(scheme, mu, p, q)
        if out is not None and out[2] > out[1]:
            rows.append((q, (out[1] + out[2]) / 2, out[2] - out[1]))
    q = np.array([r[0] for r in rows], float)
    h = np.array([r[1] for r in rows])
    w = np.array([r[2] for r in rows])
    a, b = np.polyfit(q, np.log(w), 1), np.polyfit(1 / h, np.log(w), 1)
    mq = float(np.abs(np.polyval(a, q) - np.log(w)).max())
    mh = float(np.abs(np.polyval(b, 1 / h) - np.log(w)).max())
    print(f"widths {label}: {len(rows)} tongues, q = {[int(x) for x in q]}")
    print(f"   ln width = {a[1]:.3f} {a[0]:+.4f} q (largest misfit {mq:.3f});  ln width = {b[1]:.3f} {b[0]:+.4f} / h (largest misfit {mh:.3f})")
    print("   factor per unit q between neighbours: " + ", ".join(f"{(w[i] / w[i + 1]) ** (1 / (q[i + 1] - q[i])):.3f}" for i in range(len(w) - 1)))
    print("   extrapolated (NOT measured) width: " + ", ".join(f"h = {hh}: 10^{np.polyval(b, 1 / hh) / math.log(10):.1f}" for hh in (0.04, 0.02, 0.01)))


# ---------------------------------------------------------------------------------------------------------------------
# R5: two starts. Is their phase difference kept, or does it collapse onto the sink orbit?

def twophase(scheme, mu, h, q, checkpoints=(1000, 10000, 100000, 1000000)):
    NS["MU"] = mu
    fn = stepper(scheme)
    za, zb = (2.0, 0.0), (-1.0, 1.5)
    n = 0
    out = []
    for c in checkpoints:
        za, zb = iterate(fn, *za, h, c - n), iterate(fn, *zb, h, c - n)
        n = c
        # distance from zb to the nearest of za's next 4q points, and the same for the mirror image -zb
        w, best, best_m, j_best = za, 1e9, 1e9, -1
        for j in range(4 * q):
            d = math.hypot(w[0] - zb[0], w[1] - zb[1])
            dm = math.hypot(w[0] + zb[0], w[1] + zb[1])
            if d < best:
                best, j_best = d, j
            best_m = min(best_m, dm)
            w = fn(*w, h)
        out.append(f"n={c}: {best:.3e} (shift {j_best}), mirror {best_m:.3e}")
    print(f"twophase {scheme} mu={mu} h={h:.10f} q={q}: distance from run B to run A's orbit: " + "; ".join(out))


# ---------------------------------------------------------------------------------------------------------------------
# R4: A's own test (its functions, loaded from its file) on locked and unlocked records, one step per lag

def atest(scheme, mu, h, n_lags, discard_steps, label, rho_exact=None):
    NS["MU"] = mu
    NS["LAG"] = h  # one scheme step per lag: A's record() then uses k = 1
    fn = stepper(scheme)
    xs, angle = NS["record"](fn, h, n_lags, discard_time=discard_steps * h)
    rho = NS["rotation_per_lag"](angle)
    amp = (xs.max() - xs.min()) / 2
    line = f"atest {label}: {scheme} h={h:.10f}, discard {discard_steps} steps, {n_lags} lags: A's rho = {rho:.12f} (1/rho = {1 / rho:.8f})"
    for harm in (60,):
        coef, res = NS["function_of_phase"](xs, rho, harmonics=harm)
        line += f"; A's residual ({harm} harmonics, A's rho) = {res / amp:.2e} of amplitude"
    if rho_exact is not None:
        coef, res = NS["function_of_phase"](xs, rho_exact, harmonics=60)
        line += f"; with rho = {rho_exact:.12f} exactly: {res / amp:.2e}"
        q = round(1 / rho_exact)
        line += f"; max|x(n+q)-x(n)| = {float(np.abs(xs[q:] - xs[:-q]).max()):.2e}"
    print(line)


def refine(scheme, mu, h, n_lags, discard_steps, label):
    """A's stated defeat criterion: does the residual fall as the fit is refined (more harmonics)? One step per lag."""
    NS["MU"] = mu
    NS["LAG"] = h
    fn = stepper(scheme)
    xs, angle = NS["record"](fn, h, n_lags, discard_time=discard_steps * h)
    rho = NS["rotation_per_lag"](angle)
    amp = (xs.max() - xs.min()) / 2
    row = []
    for harm in (30, 60, 120, 240, 400):
        coef, res = NS["function_of_phase"](xs, rho, harmonics=harm)
        row.append(f"{harm}: {res / amp:.1e}")
    print(f"refine {label}: {scheme} h={h:.10f}, discard {discard_steps} steps, {n_lags} lags, A's rho = {rho:.12f}; A's residual by harmonics: " + ", ".join(row))


def nudge(scheme, mu, h, lag_steps, n_lags, discard_steps, harm, label):
    """Is the plateau of A's residual an error in A's rotation rate? Minimise the residual over a small change of rho."""
    NS["MU"] = mu
    NS["LAG"] = h * lag_steps
    fn = stepper(scheme)
    xs, angle = NS["record"](fn, h, n_lags, discard_time=discard_steps * h)
    rho = NS["rotation_per_lag"](angle)
    amp = (xs.max() - xs.min()) / 2
    res0 = NS["function_of_phase"](xs, rho, harmonics=harm)[1] / amp
    best = (res0, 0.0)
    for e in range(-16, -7):
        for m in (1.0, 2.0, 5.0):
            for sgn in (1, -1):
                d = sgn * m * 10.0 ** e
                r = NS["function_of_phase"](xs, rho + d, harmonics=harm)[1] / amp
                if r < best[0]:
                    best = (r, d)
    # refine around the best nudge
    d0 = best[1]
    if d0 != 0.0:
        for t in np.linspace(0.3, 3.0, 28):
            r = NS["function_of_phase"](xs, rho + d0 * t, harmonics=harm)[1] / amp
            if r < best[0]:
                best = (r, d0 * t)
    print(f"nudge {label}: {scheme} h={h}, {lag_steps} steps per lag, {n_lags} lags, {harm} harmonics: A's rho = {rho:.15f}, residual {res0:.2e}; "
          f"best residual {best[0]:.2e} at rho {best[1]:+.2e}")


# ---------------------------------------------------------------------------------------------------------------------
# R6: is A's Euler residual a floor of the fit?

def floor(scheme, h, lag=0.2):
    NS["MU"] = 1.0
    NS["LAG"] = lag
    fn = stepper(scheme)
    xs, angle = NS["record"](fn, h, 40000)
    amp = (xs.max() - xs.min()) / 2
    for n in (5000, 10000, 20000, 40000):
        rho = NS["rotation_per_lag"](angle[:n])
        row = []
        for harm in (30, 45, 60, 90):
            coef, res = NS["function_of_phase"](xs[:n], rho, harmonics=harm)
            row.append(f"{harm} harm: {res / amp:.1e}")
        # sensitivity to rho: residual when rho is nudged by 1e-12 relative
        print(f"floor {scheme} h={h} lags={n}: rho = {rho:.13f}; " + ", ".join(row))


if __name__ == "__main__":
    stage = sys.argv[1]
    if stage == "survey":
        scheme, mu = sys.argv[2], float(sys.argv[3])
        h_lo, h_hi, dh = (float(a) for a in sys.argv[4:7])
        survey(scheme, mu, h_lo, h_hi, dh, quiet=len(sys.argv) > 7)
    elif stage == "scan":
        scheme, mu, p, q = sys.argv[2], float(sys.argv[3]), int(sys.argv[4]), int(sys.argv[5])
        scan(scheme, mu, p, q, float(sys.argv[6]), float(sys.argv[7]), int(sys.argv[8]))
    elif stage == "newton":
        scheme, mu, p, q = sys.argv[2], float(sys.argv[3]), int(sys.argv[4]), int(sys.argv[5])
        tongue_newton(scheme, mu, p, q, float(sys.argv[6]), float(sys.argv[7]))
    elif stage == "gap":
        scheme, mu, p = sys.argv[2], float(sys.argv[3]), int(sys.argv[4])
        for q in (int(a) for a in sys.argv[5:]):
            if scheme == "euler":
                tongue_gap(scheme, mu, p, q, t_lo=6.7, t_hi=9.5)
            else:
                tongue_gap(scheme, mu, p, q)
    elif stage == "widths":
        scheme, mu, p = sys.argv[2], float(sys.argv[3]), int(sys.argv[4])
        widths(scheme, mu, p, [int(a) for a in sys.argv[6:]], sys.argv[5])
    elif stage == "narrow":
        scheme, mu, p = sys.argv[2], float(sys.argv[3]), int(sys.argv[4])
        for q in (int(a) for a in sys.argv[5:]):
            narrow(scheme, mu, p, q)
    elif stage == "atest":
        scheme, mu, h, n_lags, discard = sys.argv[2], float(sys.argv[3]), float(sys.argv[4]), int(sys.argv[5]), int(sys.argv[6])
        atest(scheme, mu, h, n_lags, discard, sys.argv[7], float(sys.argv[8]) if len(sys.argv) > 8 else None)
    elif stage == "twophase":
        scheme, mu, q = sys.argv[2], float(sys.argv[3]), int(sys.argv[4])
        for h in (float(a) for a in sys.argv[5:]):
            twophase(scheme, mu, h, q)
    elif stage == "refine":
        scheme, mu, h, n_lags, discard = sys.argv[2], float(sys.argv[3]), float(sys.argv[4]), int(sys.argv[5]), int(sys.argv[6])
        refine(scheme, mu, h, n_lags, discard, sys.argv[7])
    elif stage == "nudge":
        scheme, mu, h, k, n_lags, discard, harm = sys.argv[2], float(sys.argv[3]), float(sys.argv[4]), int(sys.argv[5]), int(sys.argv[6]), int(sys.argv[7]), int(sys.argv[8])
        nudge(scheme, mu, h, k, n_lags, discard, harm, sys.argv[9])
    elif stage == "floor":
        floor(sys.argv[2], float(sys.argv[3]))
