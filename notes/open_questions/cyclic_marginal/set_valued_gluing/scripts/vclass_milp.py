# Batch 2 (2026-12-06). K17 encoding generalised to vertex classes.
# Each quantity takes values in a vertex set: '01' = {0,1} in R, 'H' = {A,B,C} = {(0,0),(1,0),(0,1)} in R^2.
# Records are hulls of subsets of the product of vertex sets. Every product point is extreme in the product polytope,
# so equal point images <=> equal hull images. MILP: min sum_k h_k, h_k >= <lam_k, p> for chosen p,
# lam zero-sum per quantity per coordinate, lam in [-1,1]. Value < 0 iff some family has no hull joint point.
# usage: python3 vclass_milp.py DESIGN CLASS TIMELIMIT          (CLASS: e.g. "01:H" = equator 01, apexes H; see CLASSES)
#        python3 vclass_milp.py --check DESIGN CLASS SECONDS SEED (encoding check against an independent LP)
import itertools, sys, time, io, contextlib
from fractions import Fraction as Fr
import numpy as np
from scipy.optimize import milp, LinearConstraint, Bounds, linprog
from scipy.sparse import lil_matrix

VS = {"01": [(0,), (1,)], "H": [(0, 0), (1, 0), (0, 1)], "2": [(0,), (1,), (2,)]}  # '2' = {0,1,2} unused here
DES = {  # scopes, number of quantities; for bipyr/tetra quantities 0..2 are the equator (a,b,c), 3.. the apexes
    "tetra": ([(0, 1, 2), (0, 1, 3), (0, 2, 3), (1, 2, 3)], 4),
    "bipyr": ([(0, 1, 3), (1, 2, 3), (0, 2, 3), (0, 1, 4), (1, 2, 4), (0, 2, 4)], 5),
    "pasch": ([(0, 1, 2), (0, 3, 4), (1, 3, 5), (2, 4, 5)], 6),
    "k23":   ([(0, 2), (0, 3), (0, 4), (2, 1), (3, 1), (4, 1)], 5),   # hubs 0 (s), 1 (r); middles 2,3,4 (pair scopes)
    "diamond": ([(0, 1), (0, 2), (2, 1), (0, 3), (3, 1)], 4),         # s=0, r=1, m2=2, m3=3
}
def classes(design, cls):
    """cls 'X:Y' -> value set per quantity. For bipyr/tetra: equator (0,1,2) gets X, apexes get Y.
    For tetra the 'apex' is quantity 3. For pasch/k23/diamond, all quantities get X (Y ignored)."""
    X, Y = cls.split(":")
    REC, NQ = DES[design]
    if design in ("bipyr", "tetra", "pasch"): return [X if q < 3 else Y for q in range(NQ)]
    return [X] * NQ

def build(design, cls, fixed=None, extra=None):
    REC, NQ = DES[design]; K = len(REC); qv = classes(design, cls)
    dim = {q: len(VS[qv[q]][0]) for q in range(NQ)}
    grids = [list(itertools.product(*[range(len(VS[qv[q]])) for q in REC[k]])) for k in range(K)]
    def coords(k, g):  # concatenated coordinates of grid point g of scope k
        return [c for q, i in zip(REC[k], g) for c in VS[qv[q]][i]]
    var = {}; lb = []; ub = []; integ = []
    def add(name, lo, hi, isint):
        var[name] = len(lb); lb.append(lo); ub.append(hi); integ.append(1 if isint else 0)
    for k in range(K):
        for j in range(len(grids[k])): add(("s", k, j), 0, 1, True)
    shares = {}
    for k, l in itertools.combinations(range(K), 2):
        sh = tuple(sorted(set(REC[k]) & set(REC[l])))
        if sh: shares[(k, sh)] = 1; shares[(l, sh)] = 1
    for (k, sh) in shares:
        for g in itertools.product(*[range(len(VS[qv[q]])) for q in sh]): add(("m", k, sh, g), 0, 1, False)
    for k in range(K):
        for q in REC[k]:
            for c in range(dim[q]): add(("lam", k, q, c), -1, 1, False)
        add(("h", k), -3, 3, False)
    n = len(lb); rows = []; rlo = []; rhi = []
    def con(coefs, lo, hi): rows.append(coefs); rlo.append(lo); rhi.append(hi)
    for k in range(K): con({var[("s", k, j)]: 1 for j in range(len(grids[k]))}, 1, np.inf)
    for (k, sh) in shares:
        pos = [REC[k].index(z) for z in sh]
        for g in itertools.product(*[range(len(VS[qv[q]])) for q in sh]):
            mv = var[("m", k, sh, g)]
            pts = [j for j, p in enumerate(grids[k]) if tuple(p[t] for t in pos) == g]
            for j in pts: con({mv: 1, var[("s", k, j)]: -1}, 0, np.inf)
            c = {mv: 1}; c.update({var[("s", k, j)]: -1 for j in pts}); con(c, -np.inf, 0)
    for k, l in itertools.combinations(range(K), 2):
        sh = tuple(sorted(set(REC[k]) & set(REC[l])))
        if not sh: continue
        for g in itertools.product(*[range(len(VS[qv[q]])) for q in sh]):
            con({var[("m", k, sh, g)]: 1, var[("m", l, sh, g)]: -1}, 0, 0)
    for q in range(NQ):
        for c in range(dim[q]):
            con({var[("lam", k, q, c)]: 1 for k in range(K) if q in REC[k]}, 0, 0)
    # |<lam,p>| <= number of unit coordinates of p <= |scope| <= 3, h in [-3,3]; M = 7 > 3 + 3.
    M = 7.0
    for k in range(K):
        lamv = [var[("lam", k, q, c)] for q in REC[k] for c in range(dim[q])]
        for j, g in enumerate(grids[k]):
            p = coords(k, g)
            c = {var[("h", k)]: 1, var[("s", k, j)]: -M}
            for v, pc in zip(lamv, p):
                if pc: c[v] = c.get(v, 0) - pc
            con(c, -M, np.inf)
    if fixed is not None:
        for k in range(K):
            for j, g in enumerate(grids[k]):
                v = var[("s", k, j)]; lb[v] = ub[v] = (1 if g in fixed[k] else 0)
    if extra is not None:   # extra(var, grids) -> list of (coef dict, lo, hi), plus optional ub=0 fixes
        for coefs, lo, hi in extra(var, grids): con(coefs, lo, hi)
    A = lil_matrix((len(rows), n))
    for r, c in enumerate(rows):
        for v, a in c.items(): A[r, v] = a
    cobj = np.zeros(n)
    for k in range(K): cobj[var[("h", k)]] = 1
    return dict(REC=REC, NQ=NQ, K=K, qv=qv, dim=dim, grids=grids, coords=coords, var=var, A=A.tocsr(), rlo=rlo,
                rhi=rhi, lb=lb, ub=ub, integ=np.array(integ), c=cobj, n=n)

def solve(P, TL):
    return milp(P["c"], constraints=LinearConstraint(P["A"], P["rlo"], P["rhi"]), integrality=P["integ"],
                bounds=Bounds(P["lb"], P["ub"]), options={"time_limit": TL, "disp": False, "mip_rel_gap": 0})

def hull_joint(design, cls, F):
    """Independent check: does the hull family F (list of sets of grid index tuples) have a joint point? Plain LP."""
    REC, NQ = DES[design]; qv = classes(design, cls); dim = {q: len(VS[qv[q]][0]) for q in range(NQ)}
    off_q = {}; o = 0
    for q in range(NQ): off_q[q] = o; o += dim[q]
    nx = o; recs = [sorted(F[k]) for k in range(len(REC))]
    n = nx + sum(len(r) for r in recs); Aeq = []; beq = []; off = nx
    for k, r in enumerate(recs):
        row = np.zeros(n); row[off:off + len(r)] = 1; Aeq.append(row); beq.append(1)
        for loc, q in enumerate(REC[k]):
            for c in range(dim[q]):
                row = np.zeros(n); row[off_q[q] + c] = -1
                for j, g in enumerate(r): row[off + j] = VS[qv[q]][g[loc]][c]
                Aeq.append(row); beq.append(0)
        off += len(r)
    res = linprog(np.zeros(n), A_eq=np.array(Aeq), b_eq=np.array(beq), bounds=[(None, None)] * nx + [(0, None)] * (n - nx),
                  method="highs")
    return res.status == 0

def nd(design, F):
    REC, _ = DES[design]
    for k, l in itertools.combinations(range(len(REC)), 2):
        sh = sorted(set(REC[k]) & set(REC[l]))
        if not sh: continue
        a = {tuple(p[REC[k].index(z)] for z in sh) for p in F[k]}
        b = {tuple(p[REC[l].index(z)] for z in sh) for p in F[l]}
        if a != b: return False
    return True

def exact_cert(P, x):
    """Rationalise lam and recompute exactly: per-quantity-coordinate sums and sum of support values over chosen sets."""
    REC, K, var, dim, grids, coords = P["REC"], P["K"], P["var"], P["dim"], P["grids"], P["coords"]
    S = [[g for j, g in enumerate(grids[k]) if x[var[("s", k, j)]] > 0.5] for k in range(K)]
    lam = {key[1:]: Fr(x[v]).limit_denominator(60) for key, v in var.items() if key[0] == "lam"}
    sums = {}
    for (k, q, c), v in lam.items(): sums[(q, c)] = sums.get((q, c), 0) + v
    tot = 0
    for k in range(K):
        lv = [lam[(k, q, c)] for q in REC[k] for c in range(dim[q])]
        tot += max(sum(l * pc for l, pc in zip(lv, coords(k, g))) for g in S[k])
    return S, lam, sums, tot

if __name__ == "__main__":
    if sys.argv[1] == "--check":
        design, cls, T, seed = sys.argv[2], sys.argv[3], float(sys.argv[4]), int(sys.argv[5])
        rng = np.random.default_rng(seed); REC, NQ = DES[design]; qv = classes(design, cls)
        grids = [list(itertools.product(*[range(len(VS[qv[q]])) for q in REC[k]])) for k in range(len(REC))]
        def propagate(F):
            changed = True
            while changed:
                changed = False
                for k, l in itertools.combinations(range(len(REC)), 2):
                    sh = sorted(set(REC[k]) & set(REC[l]))
                    if not sh: continue
                    ik = {tuple(p[REC[k].index(z)] for z in sh) for p in F[k]}
                    il = {tuple(p[REC[l].index(z)] for z in sh) for p in F[l]}
                    cmn = ik & il
                    for m in (k, l):
                        new = {p for p in F[m] if tuple(p[REC[m].index(z)] for z in sh) in cmn}
                        if len(new) < len(F[m]): F[m] = new; changed = True
                    if any(not f for f in F): return None
            return F
        t0 = time.time(); stats = {}; disagree = 0
        while time.time() - t0 < T:
            dens = rng.uniform(0.2, 0.7)
            F = [{p for p in grids[k] if rng.random() < dens} for k in range(len(REC))]
            if any(not f for f in F): continue
            F = propagate(F)
            if F is None: continue
            assert nd(design, F)
            res = solve(build(design, cls, fixed=F), 60); v = res.fun; h = hull_joint(design, cls, F)
            key = ("MILP<0" if v < -1e-6 else "MILP=0", "joint" if h else "no joint")
            stats[key] = stats.get(key, 0) + 1
            if (v < -1e-6) == h: disagree += 1
        print(design, cls, "random families:", stats, "disagreements:", disagree)
        sys.exit()
    design, cls, TL = sys.argv[1], sys.argv[2], float(sys.argv[3])
    P = build(design, cls); t0 = time.time(); res = solve(P, TL)
    print(design, cls, "vars", P["n"], "binaries", int(P["integ"].sum()), "rows", len(P["rlo"]), "status", res.status,
          res.message, "time %.1f" % (time.time() - t0))
    print("objective", res.fun, "dual bound", getattr(res, "mip_dual_bound", None))
    if res.x is None: sys.exit()
    if res.fun < -1e-6:
        S, lam, sums, tot = exact_cert(P, res.x)
        for k in range(P["K"]): print("record", P["REC"][k], sorted(S[k]))
        print("ND recomputed:", nd(design, S), " independent hull joint LP:", hull_joint(design, cls, S))
        print("exact: nonzero coordinate sums:", {k: str(v) for k, v in sums.items() if v != 0}, " total:", tot)
        print("lam:", {k: str(v) for k, v in lam.items() if v != 0})
