# Batch 2 fallback, V-a, the one open orbit (2026-12-06): equator a,b,c in {0,1} with all three equator pair images
# the full square, apexes in {A,B,C}. Top and bottom interact only through the equator images, which are fixed here.
# So a twist exists in this orbit iff two cones (one used on top with apex d, one on bottom with apex e) have
# disjoint shadows S = {(a,b,c) : some apex value extends} (shadows of hulls).  Faces are shrunk to inclusion-minimal
# point sets with the same three pair images (shrinking keeps no-disturbance and shrinks the shadow).
# usage: python3 va_cones.py SECONDS
import itertools, sys, time
import numpy as np
from scipy.optimize import linprog
T = float(sys.argv[1]); t0 = time.time()
HV = [(0.0, 0.0), (1.0, 0.0), (0.0, 1.0)]
G = [(x, y, z) for x in range(2) for y in range(2) for z in range(3)]          # (equator1, equator2, apex)
def imgs(F):
    return (frozenset((p[0], p[1]) for p in F), frozenset((p[0], p[2]) for p in F), frozenset((p[1], p[2]) for p in F))
full_ab = frozenset(itertools.product(range(2), range(2)))
byimg = {}
for r in range(4, 13):
    for F in itertools.combinations(G, r):
        I = imgs(F)
        if I[0] != full_ab or {p[2] for p in F} != {0, 1, 2}: continue
        byimg.setdefault(I, []).append(frozenset(F))
# keep inclusion-minimal point sets per image triple
faces = {}
for I, Fs in byimg.items():
    Fs.sort(key=len); keep = []
    for F in Fs:
        if not any(K <= F for K in keep): keep.append(F)
    faces[I] = keep
nI = len(faces); nF = sum(len(v) for v in faces.values())
print("image triples:", nI, "minimal faces:", nF, "%.1f s" % (time.time() - t0), flush=True)
# A cone: faces F1 on (a,b,d), F2 on (b,c,d), F3 on (c,a,d); each face (x,y,d) with x->y orientation as written.
# Matching: F1.(b,d) = F2.(b,d) [F2 image 1 is (b,d)]; F2.(c,d) = F3.(c,d); F3.(a,d) = F1.(a,d).
by_first = {}   # image on (x,d) -> list of (I, F)
for I, Fs in faces.items():
    for F in Fs: by_first.setdefault(I[1], []).append((I, F))
cones = []
for I1, F1s in faces.items():
    for F1 in F1s:
        for I2, F2 in by_first.get(I1[2], []):          # F2's (b,d) image (its first-coordinate image) = F1's (b,d)
            for I3, F3 in by_first.get(I2[2], []):      # F3's (c,d) image = F2's (c,d)
                if I3[2] != I1[1]: continue             # F3's (a,d) image = F1's (a,d)
                cones.append((F1, F2, F3))
print("cones:", len(cones), "%.1f s" % (time.time() - t0), flush=True)
def lp_pair(top, bot):
    """Joint feasibility for a top cone (apex d) and bottom cone (apex e). Variables a,b,c, d(2), e(2), weights."""
    recs = [(top[0], (0, 1, "d")), (top[1], (1, 2, "d")), (top[2], (2, 0, "d")),
            (bot[0], (0, 1, "e")), (bot[1], (1, 2, "e")), (bot[2], (2, 0, "e"))]
    nx = 7; n = nx + sum(len(F) for F, _ in recs); Aeq, beq = [], []; off = nx
    apex = {"d": (3, 4), "e": (5, 6)}
    for F, (x, y, ap) in recs:
        F = sorted(F)
        row = np.zeros(n); row[off:off + len(F)] = 1; Aeq.append(row); beq.append(1)
        for loc, q in ((0, x), (1, y)):
            row = np.zeros(n); row[q] = -1
            for j, p in enumerate(F): row[off + j] = p[loc]
            Aeq.append(row); beq.append(0)
        for c in range(2):
            row = np.zeros(n); row[apex[ap][c]] = -1
            for j, p in enumerate(F): row[off + j] = HV[p[2]][c]
            Aeq.append(row); beq.append(0)
        off += len(F)
    r = linprog(np.zeros(n), A_eq=np.array(Aeq), b_eq=np.array(beq), bounds=[(None, None)] * nx + [(0, None)] * (n - nx),
                method="highs")
    return r.status
# Pairs: by symmetry (swap top/bottom) test unordered pairs i <= j.
if len(sys.argv) > 2: cones_pairs = False
else: cones_pairs = True
N = len(cones) if cones_pairs else 0; tested = 0; bad = []; done = True
for i in range(N):
    if time.time() - t0 > T: done = False; break
    for j in range(i, N):
        st = lp_pair(cones[i], cones[j]); tested += 1
        if st != 0: bad.append((i, j, st))
print("pairs tested:", tested, "of", N * (N + 1) // 2, "complete" if done else "INCOMPLETE", "not feasible:", len(bad),
      "%.1f s" % (time.time() - t0))
for i, j, st in bad[:5]:
    print("status", st, "top", [sorted(F) for F in cones[i]], "bottom", [sorted(F) for F in cones[j]])

def cone_lp(cone, fixed):
    """Feasibility of the top cone alone with some of a,b,c fixed (dict q->value)."""
    recs = [(cone[0], (0, 1)), (cone[1], (1, 2)), (cone[2], (2, 0))]
    nx = 5; n = nx + sum(len(F) for F, _ in recs); Aeq, beq = [], []; off = nx
    for F, (x, y) in recs:
        F = sorted(F)
        row = np.zeros(n); row[off:off + len(F)] = 1; Aeq.append(row); beq.append(1)
        for loc, q in ((0, x), (1, y)):
            row = np.zeros(n); row[q] = -1
            for j, p in enumerate(F): row[off + j] = p[loc]
            Aeq.append(row); beq.append(0)
        for c in range(2):
            row = np.zeros(n); row[3 + c] = -1
            for j, p in enumerate(F): row[off + j] = HV[p[2]][c]
            Aeq.append(row); beq.append(0)
        off += len(F)
    bnds = [(fixed.get(q), fixed.get(q)) if q in fixed else (None, None) for q in range(3)] + [(None, None)] * 2 + [(0, None)] * (n - nx)
    return linprog(np.zeros(n), A_eq=np.array(Aeq), b_eq=np.array(beq), bounds=bnds, method="highs").status == 0
if len(sys.argv) > 2 and sys.argv[2] == "classify":
    t1 = time.time(); short = []; ncentre = 0
    for i, cone in enumerate(cones):
        full_edge = any(all(cone_lp(cone, {x: u, y: v}) for u in (0, 1) for v in (0, 1)) for x, y in ((0, 1), (1, 2), (2, 0)))
        if full_edge: continue
        cen = cone_lp(cone, {0: 0.5, 1: 0.5, 2: 0.5})
        short.append((i, cen)); ncentre += cen
    print("cones short on all three equator edges:", len(short), "of which contain the centre:", ncentre,
          "%.0f s" % (time.time() - t1), flush=True)
    import pickle; pickle.dump(short, open("/Users/pmahon/.claude/jobs/898b1db8/tmp/bipyramid/va_short.pkl", "wb"))
