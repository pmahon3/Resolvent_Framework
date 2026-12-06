reviewed: false

# Batch 2 pre-registration: the bipyramid (2026-12-06)

Written before any computation in this batch. Two hand observations came first; they are listed in §0 so that nothing
is backfilled. Definitions and results cited are those of `STATEMENTS.md` (§2, Theorems 3–5, §4).

## 0. Hand work done before this file (dated 2026-12-06, before any run)

- (H-a) ⟦HAND⟧ Scalar values: for fixed (a, b, c) the apex sets D₁(a, b), D₂(b, c), D₃(c, a) are intervals, so they meet
  iff they meet pairwise (Helly in dimension 1). Hence S_T = U₁₂ ∩ U₂₃ ∩ U₃₁, where U_ij is the shadow of the two top
  faces sharing an apex edge. Helly in ℝ³ on the six sets U_ij, V_ij does not close the case: a 4-subset is a
  relaxation in which an apex is duplicated, and four graph-like sets in ℝ³ need not meet.
- (H-b) ⟦HAND⟧ Embedding of the three-arc (K₂,₃) shape: apexes d, e as hubs, equator a, b, c as middles, with every face
  record equal to the projection of the joint set of its 4-cycle x–d–y–e. This always glues. Put M_x = R_xd^T ∘ R_xe.
  Global consistency of the 4-cycle (x, y) gives full d- and e-images of M_x ∩ M_y, and Lemma A applied to M_a ∩ M_b
  against M_c gives a common point. Scope: only faces equal to that projection. A withdrawal of one construction route,
  not evidence for gluing.

## 1. Prior

- Scalar values (every X_v = ℝ): P(always glues) ≈ 0.55. For: the exact 0/1 null, and the hidden centre in every
  symmetric case. Against: dimension count. Both shadows can be segments in ℝ³, which are generically disjoint.
- Vector values (some X_v of dimension 2): P(always glues) ≈ 0.4. For: Lemma A's reach, and (H-b). Against: a 2-D apex
  removes (H-a). Theorem 5 shows that convex sets of H that meet pairwise but not all together already twist on pair
  records.
- P(this batch settles either question) ≈ 0.3.

## 2. What would refute "always glues"

An explicit family of compact convex face records on [abd][bcd][cad][abe][bce][cae], given by rational vertex lists,
with:
1. exact no-disturbance: projected hulls equal on all nine edges, checked with `fractions`. Point-set images suffice
   only inside vertex classes, where every grid point is extreme;
2. an exact Farkas certificate: rational λ_F, one per face, summing to zero coordinate by coordinate at every quantity,
   with Σ_F max_{v ∈ vert K_F} ⟨λ_F, v⟩ < 0 computed in `fractions`. If rounding breaks the sums, re-solve λ exactly
   for the fixed family;
3. consistency checks, where failing either one means a bug, not a twist:
   - every face fails Theorem 4's hypothesis. For vector values, a split S = U ∪ U′ counts only when both block
     images are centrally symmetric; an apex block {d} with range H is not;
   - both shadows are short on all three equator edges (one LP each), as the reduction lemma requires.

## 3. What would count as evidence for "always glues"

- A proof by hand (⟦HAND⟧), checked on the smallest concrete case by exact LP. This is the only strong evidence.
- A solver's optimality proof of value 0 on a declared class. This is evidence only for that class: "one float solver's
  optimality proof", class stated. Any widening beyond the class is a separate ⟦HAND⟧ claim.
- A null from a run whose same-class tetrahedron control did not close at 0, or whose in-class positive control did not
  go negative, says nothing and is recorded so.

## 4. Degenerate cases and sizes, checked first

Forced, so excluded from the evidence count, with the reason for each:
- An apex range that is a single point. The top faces are then P_ab × {d₀}, and so on, so S_T is the join of the
  equator images. That join contains S_B, so the family glues. Forced (hand).
- Every face has an admissible symmetric split (Theorem 4(b)). Forced. In particular every scalar family whose faces
  each have one rectangle or segment pair image.
- A shadow full on one equator edge (reduction lemma). Forced.
- Every pair image a 0/1 polygon (K17 with R2.0a). Settled null; not re-run here except as a control.
- Faces that are graphs of affine maps over squares (the averaging cone and its reflections). ⟦HAND⟧ They reduce to
  shadows that are main diagonals of the cube, which meet at the centre. Forced by Theorem 4 anyway.

Not forced, so searched: classes in which some face has three non-symmetric pair images.

## 5. Declared batch (no new shapes while it runs)

1. **Proof attempts (hand).** Helly on the equator, intersection of the cone shadows, a centre or centroid argument,
   reduction to Lemma A or the tetrahedron. Record where each one breaks.
2. **V: vertex classes, exact MILP (K17 encoding generalised).** Each quantity takes values in a vertex set. Values
   are {0, 1} (scalar) or {A, B, C}, the vertices of H = hull{(0,0), (1,0), (0,1)} ⊆ ℝ². Records are hulls of subsets of
   the product. Every product point is extreme, so equal point images are the same as equal hull images. The
   objective is min Σ h_F(λ_F) with λ zero-sum per coordinate, λ ∈ [−1, 1]. M is re-derived for 2-D values. Classes,
   smallest first:
   - V-a: equator {0, 1}, apexes {A, B, C}. 12 points per face.
   - V-b: equator {A, B, C}, apexes {0, 1}. 18 points per face.
   - V-c: everything {A, B, C}. 27 points per face.

   Gates for each class, run before the bipyramid:
   - the same-class tetrahedron control must reach 0, proved optimal;
   - an in-class positive control must go negative. For V-c that is the K₂,₃ pair-record twist of Theorem 5(d), in a
     pair-scope version of the same code. For V-a and V-b it is Pasch with the matching value sets.

   Encoding check: with each family held fixed, compare the MILP value against an independent hull-joint LP on random
   in-class families (the `sr_k17_fixed.py` pattern).

   Timeouts: 1200 s per run. If a class does not close, the declared fallback is to fix the three equator pair images
   as data and loop over them.
3. **S: scalar q = 2 point-image class (K17, M = 6).** Gated on the q = 2 tetrahedron control closing at 0 within
   1200 s. If the control does not close, S is recorded as saying nothing and dropped.
4. Any twist: the exact verification of §2. Any null: a hand explanation if one exists; otherwise the class and the
   solver are stated.

Out of this batch, named so that they are not quietly dropped: a parametric family built from Theorem 5's arcs beyond
(H-b); finer scalar grids (thirds); connected non-convex records.

## 6. Results (appended dated; never backfilled)

(empty at registration)

### 2026-12-06, results as they came (script `scripts/vclass_milp.py`, `scripts/vclass_loop.py`; HiGHS via scipy 1.13.1)

- Controls, values {0,1} everywhere (the q = 1 K17 class): tetrahedron 0 (−8e−14), proved optimal, 0.2 s; Pasch −2
  (exact zero sums, exact total −2; typo "0.0 exact total" corrected 2026-12-06), 1.7 s; bipyramid 0 (−1.7e−12), 5.6 s. The K17 numbers are reproduced by the new encoding.
- In-class positive controls, pair scopes, values {A,B,C}: K₂,₃ −1, 40 s; diamond −1, 2.9 s. Each found family was
  re-checked: no-disturbance recomputed from the point sets, an independent hull LP is infeasible, and the rounded
  certificate has exact zero sums and an exact total of −1. So the H encoding can find vector twists.
- V-a (equator {0,1}, apexes {A,B,C}).
  - Tetrahedron control: 0, proved optimal, 0.7 s.
  - Pasch control (quantities 0–2 in {0,1}, quantities 3–5 in H): −2, exact total −2, 26.6 s.
  - Bipyramid, unrestricted: no proof of optimality within the 1,100 s limit. Incumbent 0, dual bound −1. On its own
    this run says nothing.
  - Declared fallback, the equator pair images fixed. There are 24 orbits under relabelling a, b, c and flipping
    bits. 23 orbits were proved 0 within 60 s each. One orbit stayed open: all three equator images the full square
    {0,1}². Rerun alone at 1,100 s, it was still open: incumbent 0, dual bound −0.6. The wall time was 1,854 s, which
    is over the 1,200 s cap: the alarm did not stop the solver. Later runs use shorter solver limits.
  - So far, in V-a: the null is proved for every equator datum except the all-full one.
- V-a, the open orbit (all-full equator), split further. This is the same class and the same fallback, refined.
  - Split by the apex ranges I_d, I_e (vertex, edge, or H, up to symmetry). Five of the six cases were proved 0 within
    32 s each. Only I_d = I_e = H stayed open (dual bound −1.57 at 200 s).
  - Decomposition (`scripts/va_cones.py`). With the equator images fixed, top and bottom interact only through them.
    Each face shrinks to an inclusion-minimal point set with the same three pair images. That gives 654 minimal faces
    and 70,428 cones.
  - Each cone was tested by float LP. 64,836 cones have a shadow full on some equator edge; by the reduction lemma
    those glue with anything. The other 5,592 cones all have shadows that contain the equator centre (½, ½, ½), so any
    two of them meet.
  - So the V-a null is complete: no family in V-a twists. Caveat: float LPs (HiGHS) for the cone tests; no exact
    re-check of each LP.
  - Cross-check through the full joint LP on 3,000 random cone pairs, 70 % of them both short: all joint-feasible.
  - Hand reading (see the output note, "mirror lemma"). With centrally symmetric equator images, "every shadow
    contains the centre" is the same as "every cone glues with its own mirror image". So the 5,592 containments are
    5,592 gluings of a special kind, not an independent explanation.
- V-b (equator {A,B,C}, apexes {0,1}), solver limit 600 s.
  - Tetrahedron control: not closed. Incumbent 0, dual bound −1, wall 1,586 s.
  - Pasch control: incumbent −2 (exact total −2; the family re-checked), not proved optimal.
  - Bipyramid: incumbent 0, dual bound −13.5, not closed.
  - The gate failed, so the V-b bipyramid run says nothing.
  - V-c (27 points per face) is larger than V-b, whose own control did not close. It was not run; recorded as not
    run.
  - Compute note: three solver runs overshot the 1,200 s wall cap (1,854 s, 1,586 s). The `perl alarm` wrapper did
    not stop the solver process. From here on, runs use a hard `kill -9` watchdog.
- S (scalar q = 2, K17 with M = 6): the gate run on the tetrahedron did not close. Incumbent 0, dual bound −6.15, wall
  1,004 s under the hard watchdog. As registered, S says nothing and is dropped.
- **Batch 2 closed (2026-12-06).** Searches:
  - V-a: complete null.
  - V-b: says nothing (failed control).
  - V-c: not run.
  - S: says nothing (failed control).

  Hand work:
  - (H-a) and (H-b) of §0;
  - the mirror lemma (output note);
  - where each proof route breaks (output note).
- 2026-12-06, after the batch closed: the encoding check registered in §5.2 (MILP against an independent LP on
  random fixed families, `vclass_milp.py --check`) was **not run**. Every V-a "0" rests on one float solver plus the
  controls; no hull-LP agreement test was done. Not run afterwards: running solvers was stopped by the coordinator.
- 2026-12-06: the scratch scripts for the apex-range split and the 3,000-pair cross-check were copied to
  `scripts/va_split.py` and `scripts/va_xcheck.py`.
