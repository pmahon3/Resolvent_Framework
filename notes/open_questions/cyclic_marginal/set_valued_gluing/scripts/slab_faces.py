# PROPOSAL for a batch 3 (2026-12-06): not run, untested. Scalar face records cut from the cube by one linear constraint:
#   K = {x in [0,1]^3 : lo <= al . x <= hi},  al in {-R..R}^3 \ 0,  lo, hi on a grid (lo = hi: a plane; lo = -inf: a half-space).
# Pair image on (x,y), third z: {(x,y) in [0,1]^2 : al_x x + al_y y in [lo - max(al_z,0), hi - min(al_z,0)]}, an exact polygon.
# Exhaustive backtracking over all families on the bipyramid with equal pair images (exact, Fractions); joint by LP;
# an LP-infeasible family would still need an exact Farkas check (not written).
# usage: python3 slab_faces.py MODE R DEN TIMELIMIT   (MODE: plane | half | both; kappa grid = multiples of 1/DEN)
import sys, itertools, time
from fractions import Fraction as Fr
import numpy as np
from scipy.optimize import linprog
MODE, RNG, DEN, TL = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), float(sys.argv[4])
INF = None
SQ = [(Fr(0), Fr(0)), (Fr(1), Fr(0)), (Fr(1), Fr(1)), (Fr(0), Fr(1))]

def clip_poly(ax, ay, lo, hi):
    """Polygon {(x,y) in [0,1]^2 : lo <= ax x + ay y <= hi} as a sorted tuple of its vertices (exact); None if empty."""
    pts = list(SQ)
    def cut(P, a, b, c, sense):  # keep a x + b y <= c (sense=1) or >= c (sense=-1)
        out = []
        n = len(P)
        for i in range(n):
            p, q = P[i], P[(i + 1) % n]
            fp = sense * (a * p[0] + b * p[1] - c); fq = sense * (a * q[0] + b * q[1] - c)
            if fp <= 0: out.append(p)
            if (fp < 0 < fq) or (fq < 0 < fp):
                t = fp / (fp - fq); out.append((p[0] + t * (q[0] - p[0]), p[1] + t * (q[1] - p[1])))
        return out
    if ax == 0 and ay == 0:
        ok = (lo is None or lo <= 0) and (hi is None or hi >= 0)
        return tuple(sorted(SQ)) if ok else None
    if hi is not None: pts = cut(pts, ax, ay, hi, 1)
    if pts and lo is not None: pts = cut(pts, ax, ay, lo, -1)
    if not pts: return None
    return tuple(sorted(set(pts)))

def faces():
    ks = [Fr(k, DEN) for k in range(-3 * RNG * DEN, 3 * RNG * DEN + 1)]
    out = {}
    for al in itertools.product(range(-RNG, RNG + 1), repeat=3):
        if al == (0, 0, 0): continue
        # normalise sign: first nonzero coefficient positive (the pair (-al,-hi,-lo) is the same set)
        if [a for a in al if a][0] < 0: continue
        smin = sum(min(a, 0) for a in al); smax = sum(max(a, 0) for a in al)
        bounds = []
        if MODE in ("plane", "both"): bounds += [(k, k) for k in ks if smin <= k <= smax]
        if MODE in ("half", "both"):
            bounds += [(None, k) for k in ks if smin <= k < smax] + [(k, None) for k in ks if smin < k <= smax]
        for lo, hi in bounds:
            imgs = []
            for (i, j, z) in ((0, 1, 2), (0, 2, 1), (1, 2, 0)):
                l2 = None if lo is None else lo - max(al[z], 0)
                h2 = None if hi is None else hi - min(al[z], 0)
                P = clip_poly(Fr(al[i]), Fr(al[j]), l2, h2)
                if P is None: break
                imgs.append(P)
            if len(imgs) < 3: continue
            out[(al, lo, hi)] = tuple(imgs)   # images on (x0,x1), (x0,x2), (x1,x2)
    return out

def swap(P): return tuple(sorted((q, p) for p, q in P))
FACES = [("a", "b", "d"), ("b", "c", "d"), ("c", "a", "d"), ("a", "b", "e"), ("b", "c", "e"), ("c", "a", "e")]
def img(F, rec, u, v):
    """Pair image of face record rec (its imgs) placed on face F, on quantities (u, v) in that order."""
    pos = {q: i for i, q in enumerate(F)}; i, j = pos[u], pos[v]
    key = {(0, 1): 0, (0, 2): 1, (1, 2): 2}
    P = rec[key[(min(i, j), max(i, j))]]
    return P if i < j else swap(P)

def lp_joint(fam):
    """fam: list of (al, lo, hi) per face. Feasibility LP over x in [0,1]^5 (a,b,c,d,e)."""
    Q = "abcde"; Aub, bub, Aeq, beq = [], [], [], []
    for F, (al, lo, hi) in zip(FACES, fam):
        row = np.zeros(5)
        for q, a in zip(F, al): row[Q.index(q)] = a
        if lo is not None and hi is not None and lo == hi: Aeq.append(row); beq.append(float(lo)); continue
        if hi is not None: Aub.append(row); bub.append(float(hi))
        if lo is not None: Aub.append(-row); bub.append(-float(lo))
    r = linprog(np.zeros(5), A_ub=np.array(Aub) if Aub else None, b_ub=bub if bub else None,
                A_eq=np.array(Aeq) if Aeq else None, b_eq=beq if beq else None, bounds=[(0, 1)] * 5, method="highs")
    return r.status

if __name__ == "__main__":
    t0 = time.time(); FS = faces()
    print("candidate faces:", len(FS), "built in %.1f s" % (time.time() - t0))
    # index faces by the images they would show on given slots
    keys = list(FS)
    def index(slot, u, v):
        d = {}
        for k in keys: d.setdefault(img(FACES[slot], FS[k], u, v), []).append(k)
        return d
    I1_bd = index(1, "b", "d"); I3_ab = index(3, "a", "b"); I2_ad = index(2, "a", "d"); I4_bc = index(4, "b", "c"); I5_ca = index(5, "c", "a")
    nfam = 0; ninf = 0; found = []; t0 = time.time(); timed_out = False
    for k0 in keys:
        if time.time() - t0 > TL: timed_out = True; break
        r0 = FS[k0]
        for k1 in I1_bd.get(img(FACES[0], r0, "b", "d"), []):
            r1 = FS[k1]
            for k2 in I2_ad.get(img(FACES[0], r0, "a", "d"), []):
                r2 = FS[k2]
                if img(FACES[2], r2, "a", "d") != img(FACES[0], r0, "a", "d"): continue
                if img(FACES[2], r2, "c", "d") != img(FACES[1], r1, "c", "d"): continue
                for k3 in I3_ab.get(img(FACES[0], r0, "a", "b"), []):
                    r3 = FS[k3]
                    for k4 in I4_bc.get(img(FACES[1], r1, "b", "c"), []):
                        r4 = FS[k4]
                        if img(FACES[4], r4, "b", "c") != img(FACES[1], r1, "b", "c"): continue
                        if img(FACES[4], r4, "b", "e") != img(FACES[3], r3, "b", "e"): continue
                        for k5 in I5_ca.get(img(FACES[2], r2, "c", "a"), []):
                            r5 = FS[k5]
                            if img(FACES[5], r5, "c", "a") != img(FACES[2], r2, "c", "a"): continue
                            if img(FACES[5], r5, "a", "e") != img(FACES[3], r3, "a", "e"): continue
                            if img(FACES[5], r5, "c", "e") != img(FACES[4], r4, "c", "e"): continue
                            nfam += 1
                            st = lp_joint([k0, k1, k2, k3, k4, k5])
                            if st != 0:
                                ninf += 1
                                if len(found) < 5: found.append((st, [k0, k1, k2, k3, k4, k5]))
    print(MODE, "R", RNG, "DEN", DEN, "families with no-disturbance:", nfam, "LP not feasible:", ninf,
          "timed out" if timed_out else "complete", "%.1f s" % (time.time() - t0))
    for st, fam in found: print("status", st, [(al, str(lo), str(hi)) for al, lo, hi in fam])
