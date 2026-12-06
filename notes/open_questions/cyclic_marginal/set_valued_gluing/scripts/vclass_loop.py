# Batch 2 declared fallback (2026-12-06): fix the three equator pair images (as point sets) and solve the vclass MILP
# for each orbit of equator data under bit flips / vertex permutations of each equator value set and permutations of a,b,c.
# usage: python3 vclass_loop.py CLASS PER_RUN_TIMELIMIT TOTAL_SECONDS
import sys, itertools, time
import numpy as np
sys.path.insert(0, __import__("os").path.dirname(__file__))
import vclass_milp as V
cls, TL, TOT = sys.argv[1], float(sys.argv[2]), float(sys.argv[3])
eqv = cls.split(":")[0]; nv = len(V.VS[eqv])
pairs = list(itertools.product(range(nv), repeat=2))
subsets = [frozenset(s) for r in range(1, len(pairs) + 1) for s in itertools.combinations(pairs, r)]
# equator pair images on (a,b), (b,c), (c,a) as subsets of value-index pairs in that orientation
def singles(P, i): return frozenset(p[i] for p in P)
def canon(Pab, Pbc, Pca):
    best = None
    perms_val = list(itertools.permutations(range(nv)))
    for sig in itertools.permutations(range(3)):           # relabel a,b,c
        for fa, fb, fc in itertools.product(perms_val, repeat=3):
            f = (fa, fb, fc)
            E = {(0, 1): Pab, (1, 2): Pbc, (2, 0): Pca}
            new = {}
            for (x, y), P in E.items():
                X, Y = sig[x], sig[y]
                Q = frozenset((f[X][p[0]], f[Y][p[1]]) for p in P)
                if (X, Y) in E: new[(X, Y)] = Q
                else: new[(Y, X)] = frozenset((q[1], q[0]) for q in Q)
            key = tuple(tuple(sorted(new[e])) for e in [(0, 1), (1, 2), (2, 0)])
            if best is None or key < best: best = key
    return best
orbits = {}
for Pab in subsets:
    for Pbc in subsets:
        if singles(Pab, 1) != singles(Pbc, 0): continue
        for Pca in subsets:
            if singles(Pca, 0) != singles(Pbc, 1) or singles(Pca, 1) != singles(Pab, 0): continue
            orbits.setdefault(canon(Pab, Pbc, Pca), (Pab, Pbc, Pca))
print(cls, "equator data orbits:", len(orbits), flush=True)
t0 = time.time(); stats = {"zero": 0, "neg": 0, "open": 0}; opened = []
for key, (Pab, Pbc, Pca) in sorted(orbits.items()):
    if time.time() - t0 > TOT: print("TOTAL time reached"); break
    P = V.build("bipyr", cls)
    var = P["var"]
    fix = {(0, (0, 1)): Pab, (1, (1, 2)): Pbc, (2, (0, 2)): frozenset((p[1], p[0]) for p in Pca)}
    for (k, sh), S in fix.items():
        for g in itertools.product(range(nv), repeat=2):
            v = var[("m", k, sh, g)]; P["lb"][v] = P["ub"][v] = (1 if g in S else 0)
    res = V.solve(P, TL)
    if res.status == 0 and res.fun > -1e-6: stats["zero"] += 1
    elif res.x is not None and res.fun < -1e-6:
        stats["neg"] += 1
        S, lam, sums, tot = V.exact_cert(P, res.x)
        print("NEGATIVE", key, res.fun, "ND", V.nd("bipyr", S), "hull joint", V.hull_joint("bipyr", cls, S), "exact total", tot,
              {k: str(v) for k, v in sums.items() if v != 0})
        for k in range(6): print("  record", P["REC"][k], sorted(S[k]))
    else:
        stats["open"] += 1; opened.append((key, res.status, res.fun, getattr(res, "mip_dual_bound", None)))
    print(len(stats) and sum(stats.values()), stats, "%.0f s" % (time.time() - t0), flush=True)
print("FINAL", cls, stats, "open:", opened)
