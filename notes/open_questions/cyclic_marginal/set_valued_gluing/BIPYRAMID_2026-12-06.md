reviewed: false

# The bipyramid with convex face records (2026-12-06)

Batch 2 of `PLAN_2026-12-05.md`. Pre-registration and dated results: `BATCH2_PREREG_2026-12-06.md`. Definitions and
cited results: `STATEMENTS.md` (§2, Lemma A, Theorems 3–5, §4).

**Status: still open.** There is no proof and no twist.
- One vector class comes out 0 by computation (V-a, §4: equator values in {0, 1}, apex values at the vertices of a
  triangle), with the caveats stated there.
- One hand reduction is new: the mirror lemma, §3.
- Every proof route tried breaks at a named step (§5).

## 1. The concrete case

Equator a, b, c ∈ [0, 1]; apexes d, e. Top faces are the averaging cone of `STATEMENTS.md` §4:

    [abd]: d = (a + b)/2,   [bcd]: d = (b + c)/2,   [cad]: d = (c + a)/2,   (a, b), (b, c), (c, a) ∈ [0, 1]².

- Top shadow S_T is the set of (a, b, c) that extend to the three top faces. Here it is the diagonal
  a = b = c: the three averages agree only there.
- Reflect the equator coordinates, x ↦ 1 − x, and keep the apex. Renaming the apex e gives bottom faces e = 1 − (a + b)/2,
  and so on. Each equator pair image is still the full square. The apex pair images change, but they are again equal
  across the three bottom faces. So this is a valid bottom cone.
- Its shadow S_B is the reflection of the diagonal, which is the diagonal again. S_T ∩ S_B ∋ (½, ½, ½): the
  bipyramid glues at the centre of the equator box.
- Scope: one cone and its mirror, over squares. Here Theorem 4 already forces the gluing, since every pair image is
  centrally symmetric. The case shows the device of §3, not new ground.

## 2. Formal statement and what a twist must meet

Faces [abd][bcd][cad][abe][bce][cae]; compact convex records R_F ⊆ X_F; no-disturbance on the nine edges. Question:
does a joint point (a, b, c, d, e) always exist?

- S_T = p_abc(joint set of the top faces); S_B likewise. A joint point exists ⇔ S_T ∩ S_B ≠ ∅ (reduction lemma,
  CONFIRMED).
- ⟦HAND⟧ Top and bottom interact only through the three equator pair images P_ab, P_bc, P_ca. For fixed equator data the
  question is: are any two shadows of cones over it disjoint? The same list of cones serves top and bottom.
- A twist needs all three of the conditions in `STATEMENTS.md` §4, Open 1. For vector values, Theorem 4's condition
  reads: some face has no split S = U ∪ U′ with both block images centrally symmetric. A block {d} with range H is not
  symmetric.

## 3. Mirror lemma ⟦HAND⟧

**Statement.** Let the equator pair images be centrally symmetric about (m_a, m_b), (m_b, m_c), (m_c, m_a). Let ρ
reflect the equator coordinates, x ↦ 2m − x, and fix the apex.
1. For any top cone K, the family ρK on the top faces has no-disturbance and the same equator pair images. Its
   shadow is ρS_T.
2. m ∈ S_T ⇔ S_T ∩ ρS_T ≠ ∅.
3. Hence, for fixed symmetric equator data, every bipyramid over it glues ⇔ every cone over it has m in its shadow.

**Proof.**
1. ρ acts on the equator coordinates only. Two faces that share an apex edge, say (a, d), have equal images
   p_ad(K_abd) = p_ad(K_cad). Their reflections are equal too. Each equator pair image is mapped onto itself by
   symmetry.
2. (⇒) m = ρm. (⇐) Let y ∈ S_T ∩ ρS_T. Then ρy ∈ S_T, and the midpoint of y and ρy is m, which lies in S_T by convexity.
3. (⇐) Both shadows contain m. (⇒) Use K on top and ρK, with its apex renamed e, on the bottom. By 1 this is a valid
   bipyramid. It glues, so S_T ∩ ρS_T ≠ ∅, and 2 gives m ∈ S_T.

**Scope.** Symmetric equator images only. With scalar values everywhere this adds nothing: every face then has the
split {equator pair} | {apex} with both images symmetric, and Theorem 4 glues. The lemma bites when the apex is a
vector, as in the open orbit of V-a (§4). It turns a two-cone question into a one-cone question. It does not answer it.

**Check.** On the case of §1 by hand. Consistent with §4: all 5,592 short cones there contain m, and by item 3 that
is what gluing over that equator datum requires.

## 4. Computations (batch 2)

Scripts in `scripts/`: `vclass_milp.py`, `vclass_loop.py`, `va_split.py`, `va_cones.py`, `va_xcheck.py`. HiGHS
through scipy 1.13.1. All solver results are floating point.

**Encoding.** The K17 programme of the source is generalised to vertex classes in `vclass_milp.py`.
- Each quantity takes values in {0, 1} or in {A, B, C}, the vertices of H. A record is the hull of a subset of the
  product.
- Every product point is an extreme point, so equal point images are the same as equal hull images.
- Objective: min Σ_F h_F(λ_F), with λ summing to zero at each quantity and coordinate, λ ∈ [−1, 1], and M = 7. The
  bound is |⟨λ, p⟩| ≤ 3.

Validation:
- Reproduces K17 on {0, 1}: tetrahedron 0, Pasch −2, bipyramid 0.
- Finds vector twists on the pair-scope designs of Theorem 5: K₂,₃ at −1, diamond at −1. Whether the families found
  are Theorem 5's own was not checked. Each was re-checked: point
  images recomputed, an independent hull LP infeasible, and an exact rational certificate with zero sums and total −1.
- The `--check` mode (MILP against an independent LP on random fixed families) was written but **not run**. The
  encoding rests on the controls above only.

**V-a: equator {0, 1}, apexes {A, B, C}. Every case came out 0 by one float solver. The registered encoding check was
not run.**
- Unrestricted MILP: not closed (incumbent 0, dual bound −1). Controls passed: tetrahedron 0, Pasch −2.
- Equator pair images fixed, as the declared fallback. There are 24 orbits under relabelling a, b, c and flipping
  bits. 23 orbits were proved 0 by the MILP.
- The open orbit has all three equator images equal to the full square. Split by the apex ranges (vertex, edge or H;
  `va_split.py`): five of the six cases were proved 0. I_d = I_e = H remained.
- That case was settled by a second route, `va_cones.py`, which does not use the MILP:
  - shrink each face to an inclusion-minimal point set with the same pair images: 654 faces, 70,428 cones;
  - 64,836 cones have a shadow full on some equator edge, so the reduction lemma glues them with any cone;
  - the other 5,592 cones all have shadows containing m = (½, ½, ½), so any two of them meet;
  - cross-check through the full joint LP on 3,000 random cone pairs, 70 % of them both short (`va_xcheck.py`): all
    feasible.
- Scope:
  - V-a: hulls of subsets of {0, 1}² × {A, B, C} on each face.
  - ⟦HAND, unchecked⟧ widening, the R2.0a argument: every family whose nine pair images are hulls of vertex subsets.
    A slice of such a polytope at a vertex coordinate is a face of the simplex or of the segment. An intersection of
    faces is a face, so the fibre ends L(v) are vertex hulls and the best lifts are vertices.
- Caveats:
  - "Proved 0" means one float solver's optimality proof.
  - The 70,428 cone tests are float LPs, not re-checked exactly.
  - The 23 + 5 orbit nulls have no second route, and no hand argument. Which of them Theorem 4 or the reduction lemma
    already force was not worked out.
  - The encoding check registered in the pre-registration was not run.

**V-b: equator {A, B, C}, apexes {0, 1}. Says nothing.**
- The tetrahedron gate did not close (dual bound −1 at the time limit).
- The bipyramid run: incumbent 0, dual bound −13.5.
- The run does not show that V-b glues, and it does not show a twist.

**V-c: all values {A, B, C}. Not run.** It is larger than V-b, whose own control did not close.

**S: scalar, q = 2 grid, point images. Says nothing.**
- The tetrahedron gate did not close (dual bound −6.15 after about 1,000 s). Dropped, as registered.
- Nothing is learned about half-integer scalar records.

**Compute note.** Three runs exceeded the 1,200 s cap (up to 1,854 s wall). The `perl alarm` wrapper did not stop the
solver. Later runs used a `kill -9` watchdog.

## 5. Proof attempts and where they break

1. **Helly on the equator (scalar values).** ⟦HAND⟧, the whole item.
   - Holds: for fixed (a, b, c) the apex sets are intervals. So S_T = U₁₂ ∩ U₂₃ ∩ U₃₁, where U_ij is the shadow of
     the two top faces that share an apex edge. Then joint ⇔ the six sets U_ij, V_ij meet.
   - Holds, in star form: joint ⇔ Star_a ∩ Star_b ∩ Star_c ≠ ∅. Star_x is the shadow of the four faces at x, and it
     contains a curve fixed by the equator images alone. At fixed b, the slice 4-cycle a–d–c–e has no-disturbance,
     and its centre is a joint point.
   - Breaks: Helly in ℝ³ needs every four of the six sets to meet. A 4-subset is a relaxation in which one apex is
     used twice. Four graph-like sets in ℝ³ need not share a point, so no-disturbance alone gives no 4-wise meeting.
     The cone structure would have to enter, and no way to make it enter was found.
2. **Lemma A on the two shadows.** ⟦HAND⟧
   - Of the splits tried, the only one that works is X = (a, c), Y = (b, e). That is the reduction lemma, and it needs S_T full on an
     equator edge.
   - The split into two acyclic halves, {abd, abe, bce} against {bcd, cad, cae} with X = (a, e), Y = (b, c, d), breaks
     at p_bcd: the first half's projection onto the face bcd is not contained in R_bcd.
3. **A centre or canonical point.**
   - Such a proof needs a point, fixed by the equator data, that lies in every shadow over it.
   - For symmetric equator data this is exactly the mirror lemma's condition, item 3. It is equivalent to gluing, not
     a route to it.
   - For non-symmetric equator data no candidate was found. ⟦HAND⟧ In one small class (affine-graph cones over the
     triangle a + b ≤ 1 on every equator edge), the shadows found were the segment a = b = c ∈ [0, ½] and the face
     a + b + c = 1. Both contain (⅓, ⅓, ⅓). Two cones are not a pattern.
4. **Reduction to the three-arc twist (Theorem 5).** ⟦HAND⟧
   - Embed K₂,₃ with the apexes as hubs. Hypothesis: each 4-cycle x–d–y–e is globally consistent (its joint set
     projects onto all four of its relations), and each face is the projection of that joint set. Such families
     always glue.
   - Proof: global consistency of the 4-cycles gives M_x ∩ M_y full images on d and on e, with M_x = R_xd^T ∘ R_xe.
     Lemma A applied to M_a ∩ M_b against M_c gives a common point.
   - Scope: faces equal to that projection only. This withdraws one construction route; it is not evidence for
     gluing. Not checked numerically.
5. **Topological argument.** ⟦HAND⟧ Scalar values: each S_T contains the centre curve d ↦ (mid A(d), mid B(d), mid C(d)), and
   likewise for S_B. Two curves in ℝ³ need not meet, so this gives nothing without more structure.

## 6. What the results do and do not say

- Do: no vertex-class family with equator in {0, 1} and apexes in H twists, by one float solver and float LPs. The
  encoding check was not run. Together
  with K17 on {0, 1}, the smallest vertex classes are null.
- Do not:
  - nothing about equator values in H (V-b, V-c);
  - nothing about scalar records off the 0/1 grid (S);
  - nothing about records whose pair images are not vertex hulls;
  - no proof.
- Weight: the V-a null is evidence for that class only. ⟦HAND⟧ Its only explanation so far is the mirror lemma, which
  restates it. So it is not yet understood.

## 7. Smallest unexplained case

**Which part is explained.** Over the all-full equator, a cone whose shadow is full on an equator edge glues with its
own mirror by the reduction lemma. Mirror-lemma item 2 then puts m in its shadow. That covers the 64,836 full cones by
hand ⟦HAND⟧. The 23 other orbits and the five apex-range cases are explained by the solver only. The unexplained core is
exactly the 5,592 short cones.

**One-cone statement, from the V-a open orbit.** Equator a, b, c with every equator pair image the full square [0, 1]²;
apex d with range H; top faces hulls of subsets of {0, 1}² × {A, B, C}. Claim: every such cone has (½, ½, ½) in its
shadow.
- Computed true for all 5,592 cones short on all three edges (float LP).
- No hand proof. By the mirror lemma a hand proof would close that orbit by hand.
- Smallest version to try first: a single triple of minimal faces, apex H, equator full squares, short on all three
  edges.

**Smallest unsearched class.** V-b: equator values in {A, B, C}, apexes in {0, 1}. 18 points per face. The plain
MILP does not close here, even on the tetrahedron.

## 8. Proposal, not started: batch 3

Opening a new batch is the user's call. Proposal: **scalar faces cut from the cube by one linear constraint.** These
are planes, slabs and half-spaces, {x ∈ [0, 1]³ : lo ≤ ⟨α, x⟩ ≤ hi}. Their vertices are off the 0/1 grid, so the
class is not covered by K17.

- Why this class. With planar faces the six face equations in five unknowns are overdetermined. A twist then needs only
  the six face constants to be inconsistent; no box constraint is needed.
- ⟦HAND, unverified⟧ What is already known about it:
  - with coefficients common per quantity and no face clipped by the cube, no-disturbance forces
    κ₁ − κ₄ = κ₂ − κ₅ = κ₃ − κ₆. Then the system is consistent and the family glues;
  - equal equator coefficients force the same.

  The only freedom left is clipping. A pair-image band that the square cuts off at one end no longer fixes its width.
- Prior: P(twist in this class) ≈ 0.25.
- Cost:
  - `scripts/planar_faces.py`: the common-coefficient case as a small MILP, 18 binaries over clip patterns; seconds.
  - `scripts/slab_faces.py`: exhaustive enumeration with exact (Fraction) pair images and an LP per family. At
    coefficients in {−1, 0, 1} and constants in halves, minutes are expected. At {−2, …, 2}, unknown; grow one step
    at a time.
  - Both scripts are written and **untested**.
- What it would need before running: its own pre-registration, gates (the Pasch half-space twist must be found in a
  Pasch version; the tetrahedron must come out null), and an exact Farkas check for any hit.

## 9. Bearing on WHY.md

Two families of convex local views meet only through three shared pair views round a loop. Every case checked closes.
A disagreement would need the two families' traces on the loop to miss each other. When the loop's pair views are
symmetric, that question folds onto one family and its mirror image: does the family's trace pass through the loop's
centre? The answer stands at "yes in the cases computed". It has no explanation yet, so this is not a result about
local views adding up.
