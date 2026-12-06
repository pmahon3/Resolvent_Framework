# Batch 2 (2026-12-06), copied from scratch. V-a all-full equator orbit, split by the single images of the apexes d (quantity 3) and e (quantity 4).
import sys, itertools, time
sys.path.insert(0, "/Users/pmahon/Research/Mathematics/Resolvent_Framework/notes/open_questions/cyclic_marginal/set_valued_gluing/scripts")
import vclass_milp as V
TL = float(sys.argv[1])
TYPES = {"V": {0}, "E": {0, 1}, "H": {0, 1, 2}}
for td, te in [("V","V"),("V","E"),("V","H"),("E","E"),("E","H"),("H","H")]:
    Sd, Se = TYPES[td], TYPES[te]
    def extra(var, grids):
        out = []
        for k, q, Sq in [(0, 3, Sd), (1, 3, Sd), (2, 3, Sd), (3, 4, Se), (4, 4, Se), (5, 4, Se)]:
            pos = V.DES["bipyr"][0][k].index(q)
            for j, g in enumerate(grids[k]):
                if g[pos] not in Sq: out.append(({var[("s", k, j)]: 1}, 0, 0))
            if k in (0, 3):
                for v in Sq: out.append(({var[("s", k, j)]: 1 for j, g in enumerate(grids[k]) if g[pos] == v}, 1, float("inf")))
        return out
    P = V.build("bipyr", "01:H", extra=extra); var = P["var"]
    for (k, sh) in [(0, (0, 1)), (1, (1, 2)), (2, (0, 2))]:
        for g in itertools.product(range(2), repeat=2): v = var[("m", k, sh, g)]; P["lb"][v] = P["ub"][v] = 1
    t0 = time.time(); res = V.solve(P, TL)
    print(td, te, res.status, res.message, res.fun, getattr(res, "mip_dual_bound", None), "%.0f s" % (time.time() - t0), flush=True)
    if res.x is not None and res.fun < -1e-6:
        S, lam, sums, tot = V.exact_cert(P, res.x); print("ND", V.nd("bipyr", S), "joint", V.hull_joint("bipyr", "01:H", S), tot)
        for k in range(6): print(P["REC"][k], sorted(S[k]))
