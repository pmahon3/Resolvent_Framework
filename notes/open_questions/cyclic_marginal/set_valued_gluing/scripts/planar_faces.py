# PROPOSAL for a batch 3 (2026-12-06): not run, untested. Planar face records with common vertex coefficients, scalar values in [0,1].
# Face F = {x in [0,1]^F : sum_{v in F} al_v x_v = ka_F}, al_v >= 0 common to all faces containing v.
# Pair image of F on (x,y) (third z): {(x,y) in [0,1]^2 : al_x x + al_y y in [ka_F - al_z, ka_F]}, i.e. the interval
# [max(0, ka_F - al_z), min(ka_F, al_x + al_y)] of s = al_x x + al_y y (the map (x,y) -> s is onto [0, al_x+al_y]).
# No-disturbance on edge xy <=> equal intervals (both nonempty).  Every joint point solves the 6x5 linear system;
# the top three and bottom three give  al_d d - al_e e = ka1-ka4 = ka2-ka5 = ka3-ka6.  So a family with
# (ka1-ka4) != (ka2-ka5) has no joint point at all.  MILP: maximise (ka1-ka4)-(ka2-ka5) over all clip patterns.
# usage: python3 planar_faces.py TIMELIMIT
import sys, itertools
import numpy as np
from scipy.optimize import milp, LinearConstraint, Bounds
Q = "abcde"; FACES = ["abd", "bcd", "cad", "abe", "bce", "cae"]   # ka1..ka6
EDGES = []
for i, j in itertools.combinations(range(6), 2):
    sh = sorted(set(FACES[i]) & set(FACES[j]))
    if len(sh) == 2: EDGES.append((i, j, sh))
assert len(EDGES) == 9
nv = 0; idx = {}
def add(name): global nv; idx[name] = nv; nv += 1
for q in Q: add(("al", q))
for f in range(6): add(("ka", f))
for e in range(9): add(("lo", e)); add(("up", e))     # binaries: lo=1 both lower ends clipped at 0; up=1 both upper ends clipped at R
rows, lo_, hi_ = [], [], []
M = 10.0
def con(d, lo, hi): rows.append(d); lo_.append(lo); hi_.append(hi)
def third(f, sh): return [q for q in FACES[f] if q not in sh][0]
for e, (i, j, sh) in enumerate(EDGES):
    zi, zj = third(i, sh), third(j, sh); L, U = idx[("lo", e)], idx[("up", e)]
    ki, kj = idx[("ka", i)], idx[("ka", j)]; ai, aj = idx[("al", zi)], idx[("al", zj)]
    R = {idx[("al", sh[0])]: 1, idx[("al", sh[1])]: 1}
    # lo = 1: ka_i - al_zi <= 0 and ka_j - al_zj <= 0
    con({ki: 1, ai: -1, L: M}, -np.inf, M); con({kj: 1, aj: -1, L: M}, -np.inf, M)
    # lo = 0: ka_i - al_zi = ka_j - al_zj >= 0
    con({ki: 1, ai: -1, kj: -1, aj: 1, L: M}, 0, np.inf); con({ki: 1, ai: -1, kj: -1, aj: 1, L: -M}, -np.inf, 0)
    con({ki: 1, ai: -1, L: M}, 0, np.inf)
    # up = 1: ka_i >= R and ka_j >= R
    d = {ki: 1, U: -M}; d.update({k: -1 for k in R}); con(d, -M, np.inf)
    d = {kj: 1, U: -M}; d.update({k: -1 for k in R}); con(d, -M, np.inf)
    # up = 0: ka_i = ka_j <= R
    con({ki: 1, kj: -1, U: M}, 0, np.inf); con({ki: 1, kj: -1, U: -M}, -np.inf, 0)
    d = {ki: 1, U: -M}; d.update({k: -1 for k in R}); con(d, -np.inf, 0)
    # nonempty: ka_i >= 0, ka_i - al_zi <= R (same for j)
    for k, a in ((ki, ai), (kj, aj)):
        con({k: 1}, 0, np.inf); d = {k: 1, a: -1}; d.update({kk: -1 for kk in R}); con(d, -np.inf, 0)
A = np.zeros((len(rows), nv))
for r, d in enumerate(rows):
    for k, v in d.items(): A[r, k] += v
lb = np.zeros(nv); ub = np.zeros(nv); integ = np.zeros(nv)
for q in Q: lb[idx[("al", q)]], ub[idx[("al", q)]] = 0, 1
for f in range(6): lb[idx[("ka", f)]], ub[idx[("ka", f)]] = -1, 4
for e in range(9):
    for t in ("lo", "up"): lb[idx[(t, e)]], ub[idx[(t, e)]], integ[idx[(t, e)]] = 0, 1, 1
for name, obj in [("(ka1-ka4)-(ka2-ka5)", {0: 1, 3: -1, 1: -1, 4: 1})]:
    c = np.zeros(nv)
    for f, w in obj.items(): c[idx[("ka", f)]] = -w      # maximise
    res = milp(c, constraints=LinearConstraint(A, lo_, hi_), integrality=integ, bounds=Bounds(lb, ub),
               options={"time_limit": float(sys.argv[1]), "mip_rel_gap": 0})
    print(name, "status", res.status, res.message, "max =", None if res.x is None else -res.fun)
    if res.x is not None:
        print(" al:", {q: round(res.x[idx[("al", q)]], 6) for q in Q})
        print(" ka:", [round(res.x[idx[("ka", f)]], 6) for f in range(6)])
        print(" clips (lo,up) per edge:", [(EDGES[e][2], int(round(res.x[idx[("lo", e)]])), int(round(res.x[idx[("up", e)]])))
                                         for e in range(9)])
