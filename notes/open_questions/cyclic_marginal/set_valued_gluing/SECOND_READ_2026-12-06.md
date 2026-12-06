reviewed: false

# Second read of STATEMENTS.md (2026-12-06)

Hostile read of `STATEMENTS.md` (2026-12-05), items marked ⟦HAND⟧ or single-read. Sources checked against:
`LEAN_2026-12-05.md`, `SEAM_C_2026-12-03.md` (R3.1, R3.2), `SEAM_C_SECOND_READ_2026-12-03.md` (R3.2d, R3.4d).
Scripts: `/Users/pmahon/.claude/jobs/898b1db8/tmp/hostile/` (`thm5_lp.py`, `thm5_exact.py`, `thm6_disc.py`), each run
under a 300 s timeout. Arguments below marked ⟦HAND⟧ are this reader's own; with the note's argument they make two reads.

Verdicts: 21 CONFIRMED, 4 GAP (scope or definition), 0 FALSE.

## 1. Theorem 5, convex two-loop twist

**(a) Each Q_Z is compact convex with both images H.** CONFIRMED.
- Q_Z is the hull of five points (the six generators with (Z; Z) twice). So it is a compact convex polytope.
- Projection commutes with hull. The first-part generators are {A, B, C}, and so are the second-part ones. Both images
  are H. Checked exactly in `thm5_lp.py`.

**(b) λ_Z(x) + λ_Z(x′) ≥ 1 on Q_Z.** CONFIRMED.
- On generators the value is λ_Z(W) + 1. The exact minimum over the five generators is 1 for each Z (`thm5_lp.py`,
  rational arithmetic). The map is affine, so the bound passes to the hull.
- 20,000 random convex combinations in Q_B: 0 violations.

**(c) Empty triple, pairwise meets.** CONFIRMED.
- Triple: summing (b) over Z gives 2 ≥ 3. The exact generator check is the certificate.
- Pairs: (Z; Z′) is a generator of both Q_Z and Q_{Z′}. The script checks the membership exactly, with weight 1.
- Independent LP (scipy HiGHS, own encoding, not `sr_triangle.py`): every pair feasible, triple infeasible.

**(d) K₂,₃: no-disturbance, no joint point, every proper subfamily glues, cycle rank 2.** CONFIRMED.
- Overlaps of pair records on a simple graph are single vertices. Every record (identity on H, each Q_Z) has both
  images H. So no-disturbance holds.
- No joint point: the identities force m_A = m_B = m_C = s. Then (s; r) ∈ Q_A ∩ Q_B ∩ Q_C, which is empty by (c). The LP
  for the full design returns infeasible.
- Each of the six drop-one designs glues. Exact witnesses, with every membership checked by exact convex weights
  (`thm5_exact.py`). Write Z₁, Z₂ for the other two vertices of H.
  - Drop Q_Z: s = every m = Z₁, r = Z₂.
  - Drop the identity s–m_Z: the same, with m_Z = Z.
  - The LP agrees on all six.
- Smaller subfamilies inherit these joint points. So "every proper subfamily" follows from the six drop-one cases.
- Cycle rank: 6 edges − 5 vertices + 1 = 2.

**(e) Diamond twist with Q_rot and Q_B.** CONFIRMED (already confirmed; rechecked).
- Q_rot's three generators are affinely independent in ℝ⁴. The exact solve gives weights (⅓, ⅓, ⅓) for (g; g).
- λ_B(g) = ⅓, so 2λ_B(g) = ⅔ < 1, against the bound (b) for Q_B. LP infeasible.
- Addition, not in the note: every drop-one subfamily of (e) also glues, so (e) is minimal too. Exact witnesses:
  - drop s–r: s = m₂ = m₃ = A, r = B;
  - drop s–m₂: s = r = m₃ = B, m₂ = A;
  - drop s–m₃: s = r = m₂ = g, m₃ = B, with (B; g) = ⅓[(B; A) + (B; B) + (B; C)];
  - drop Q_rot: all B;
  - drop Q_B: all g.

**(f) Necessary conditions.** CONFIRMED, given item 5 below.
- The cycle-rank half rests on Proposition 4′ with trees attached, plus independence of components. Components share
  no scope, so joint points multiply.
- The symmetry half rests on Theorem 4(b) with blocks = the two endpoints.
- Every compact convex subset of a line is an interval, hence symmetric. So a non-symmetric range needs affine dimension
  at least 2.
- Nit in *Tools*: "Helly's theorem being sharp" is loose. With three sets in ℝ⁴, Helly's hypothesis is the conclusion.
  The point is only that pairwise meeting does not give a common point once the dimension is at least 2.

## 2. Theorem 6, disc counterexample

**Reading.** In the note, x and y are points of the disc: R ⊆ 𝔻 × 𝔻 ⊆ ℝ⁴, and |x − y| is the Euclidean distance. The
source R3.1 says the same ("Quantities in the closed unit disc D"). On the scalar reading,
R_s = {(x, y) ∈ 𝔻 : |x − y| ≥ ½} with x, y real, the pieces x − y ≥ ½ and y − x ≥ ½ are disjoint, so R_s is
disconnected, so it lies outside the hypotheses of every result in the note. That reading is not the note's. Suggested
wording: "R = {(x, y) : x, y ∈ 𝔻, ‖x − y‖ ≥ ½} ⊆ ℝ²× ℝ²".

**Connected.** CONFIRMED ⟦HAND⟧.
- Fix x ∈ 𝔻 and take p in the slice S_x = 𝔻 ∖ B(x, ½), so p ≠ x. On the ray x + t(p − x), t ≥ 1, the distance to x is
  t|p − x| ≥ ½. The ray meets 𝔻 in a segment, since 𝔻 is convex, and p lies on it. So the part from p to the exit
  point q, |q| = 1, lies in S_x.
- Let T = {u ∈ S¹ : |u − x| ≥ ½}. It is nonempty: if x ≠ 0, −x/|x| is at distance 1 + |x|, and if x = 0 every u is at
  distance 1.
- T is one closed arc. A cleaner route than "two circles meet in at most two points": for x ≠ 0,
  |u − x|² = 1 + |x|² − 2u·x, so T = {u ∈ S¹ : u·x ≤ (¾ + |x|²)/2}. That is a closed arc centred at −x/|x|, or all of
  S¹. For x = 0, T = S¹.
- So S_x is path-connected.
- The projection R → 𝔻 is continuous, closed (R compact) and onto, so it is a quotient map. Its fibres S_x are
  connected and 𝔻 is connected. A quotient map with connected fibres onto a connected space has a connected domain.
- Numerical guard (`thm6_disc.py`): for 7,585 centres x, including |x| = 0.4999, 0.5, 0.5001 and 0.9999, T has exactly
  one arc on a 7,200-point angle grid. 20,000 random ray steps gave 0 exits from 𝔻 and 0 drops below distance ½.

**Images full.** CONFIRMED. The partner −x/|x| is at distance 1 + |x| ≥ 1, and any unit vector works when x = 0. R is
symmetric in x and y.

**Misses the diagonal.** CONFIRMED: |x − x| = 0 < ½.

**"One loop fails".** CONFIRMED. The design is K₃ with R on v₁v₂ and the identity on 𝔻 on v₂v₃ and v₃v₁.
- All images are 𝔻 and overlaps are single vertices, so no-disturbance holds.
- The identities force v₁ = v₃ = v₂, and R has no diagonal point.
- R is compact, as a closed subset of 𝔻 × 𝔻, and connected. So Theorem 1's conclusion fails for compact connected
  records once the value space is the disc.

**"Why" paragraph.** For |x| < ½, B̄(x, ½) lies in the interior of 𝔻, so S_x is an annulus. CONFIRMED. At |x| = ½ the
slice is a pinched annulus, also not acyclic; the note does not claim an "iff", so this is fine.

## 3. Theorem 3 additions

**"The diamond is the smallest graph where connected interval records fail."** GAP (scope word).
- ⟦HAND⟧ True by size. With at most 3 vertices the cycle rank is at most 1. With 4 vertices, the splits 3 + 1 and
  2 + 2 give rank at most 1. A connected graph needs |E| = 5, and K₄ minus an edge is the only such graph. The worked
  case realises it (spanning tree AB, BC, AD; e₁ = CA; e₂ = DB).
- It is not least in the subgraph order. K₂,₃ (no triangle) and the bowtie (two triangles at a vertex; its 4-vertex
  subgraphs have at most 4 edges) both have rank 2, both carry twists by the Theorem 3 construction, and neither
  contains the diamond.
- Also, §1's scope line says "Theorem 3 shows" it. Theorem 3 shows rank 2 is the threshold. The diamond's minimality is
  the separate ⟦HAND⟧ count.
- Fix: "the diamond has the fewest vertices and edges of any graph on which such records fail (unique with 4 vertices);
  other minimal failing graphs, such as K₂,₃ and the bowtie, do not contain it."

**Parallel records.** GAP (definition). The example's arithmetic is right.
- The diagonal and the anti-diagonal meet only at (½, ½). The curve x_q = 1 − x_p² gives ¾ at ½. So the three have no
  common point, and each has images [0, 1].
- The gap is in the definition. No-disturbance in §2 is per overlap. Two records on one pair overlap in the whole pair,
  so it forces them to be equal. Under the note's own definition the three curves are not a no-disturbance family, and
  parallel records glue trivially.
  - The remark makes sense only with agreement per quantity.
  - This is the same distinction as the §2 example {00, 11} against {01, 10}: there it is the point being illustrated;
    here it is overlooked.
- "The count changes" is ambiguous. If it means the vertex and edge count of the smallest failure (the bullet just
  above), it is true under per-quantity agreement: 2 vertices and 3 records against the diamond's 4 and 5.
- If it means the cycle-rank threshold, it is not supported. ⟦HAND⟧ Theorem 1's Poincaré–Miranda proof runs unchanged
  for n = 2. On the face t₁ = 0,
  f₁ = m₁ − π₂γ₂(t₂) ≤ 0, since π₂γ₂ ∈ I₁. So two parallel compact connected records with equal images always meet.
  The Lean card's `one_loop_glue` (convex) also holds for every n ≥ 1.
  - The "only if" construction also runs in a multigraph. An e₁ parallel to a tree edge gives a 2-cycle with one
    anti-map.
  - So with parallel records counted as edges, the criterion stays "every component has cycle rank ≤ 1". What
    changes is the smallest failing design: three records on one pair (2 vertices) instead of the diamond (4 vertices).
- Fix: "Several records on one pair, required to agree only on each quantity (per-overlap no-disturbance would force
  them equal): the cycle-rank criterion is unchanged (Theorem 1's proof runs for n = 2), but the smallest failure
  shrinks to three records on one pair: the diagonal, the anti-diagonal and x_q = 1 − x_p²."

**Theta example** (on the single-read list by its wording). CONFIRMED ⟦HAND⟧.
- Write u = x_s − ½. Both holonomies reduce to u² + (2|u| − ½)² = ¼, that is 5u² = 2|u|. So x_s ∈ {1/10, ½, 9/10}.
- The V and the tent meet where |2x_s − 1| = ½: at (¼, ½) and (¾, ½), at distance ¼ from the centre, off the circle.

## 4. Theorem 1, second proof (through the composite)

CONFIRMED ⟦HAND⟧, conditional on Theorem 2 (confirmed) in its general-continuum case.
- A compact connected R_i with images I_i, I_{i+1} meets all four sides, so it is a spanning continuum.
- Composition is monotone. So applying Theorem 2 to (R₁, R₂), then to (the continuum found, R₃), and so on, gives a
  spanning continuum Γ ⊆ C in I₁ × I₁ after n − 1 steps.
- On Γ, x′ − x is ≥ 0 where x = min I₁ and ≤ 0 where x′ = min I₁. Γ is connected, so x′ − x vanishes on Γ, at a point
  (x, x) ∈ C.
- Lemma 0 turns (x, x) into a joint point: the chain x₂, …, x_n is part of the definition of C.
- Remark: the argument also covers n = 1 and n = 2.

## 5. Proposition 4′ extended along attached trees

CONFIRMED ⟦HAND⟧.
- A component of cycle rank 1 is one cycle with trees attached. Each tree meets the cycle in exactly one vertex, or
  there would be a second cycle.
- Take a joint point on the cycle. Each cycle value x_u lies in I_u. Walk outward. At a tree edge uw with u fixed,
  x_u ∈ I_u = p_u(R_uw), so some (x_u, x_w) ∈ R_uw, and x_w ∈ I_w. Induct.
- Tree components: the same walk from any value at a root.
- Components share no scope, so joint points of components combine.
- Convexity is used only on the cycle, through Lemma A. Lemma A was rechecked: the separation step and the choice of
  (x₂, y₂) minimising ℓ_Y are sound.
- Kakutani route: C ⊆ I₁ × I₁ has a compact convex graph (a projection of a convex set) and nonempty values on I₁.
  Consistent; the theorem itself is recall.

## 5′. Remaining ⟦HAND⟧ marks

**Lemma 0 (joint points are fixed points).** CONFIRMED ⟦HAND⟧.
- (x, x) ∈ C means there is a chain x₂, …, x_n with (x, x₂) ∈ R₁, (x_i, x_{i+1}) ∈ R_i and (x_n, x) ∈ R_n. That
  is a joint point (x, x₂, …, x_n), and every joint point gives one. The correspondence is many-to-one.
- Nonempty values on I₁: x ∈ I₁ = p₁(R₁) gives x₂ ∈ p₂(R₁) = I₂ = p₁(R₂), and so on round the loop.
- Range I₁: propagate backward the same way. C(x) is empty off I₁.

**Theorem 5 Tools, (B; C) ∉ Q_A.** CONFIRMED.
- λ_A(B) + λ_A(C) = 0 < 1, against bound (b).
- It witnesses failure of path consistency for the unconstrained pair (s, r). The universal relation allows (B, C).
  Along s–m_A–r, the identity forces m_A = B, and then (B; C) ∉ Q_A.
- Arc consistency holds, since it is no-disturbance here.

**Lean card `LEAN_2026-12-05.md`.**
- *Symmetric ⇔ S = 2c − S* (⟦HAND⟧). CONFIRMED. "∀ x ∈ S, 2c − x ∈ S" says 2c − S ⊆ S. Reflection is an involution,
  so applying it gives S ⊆ 2c − S.
- *Averaging counterexample* (⟦HAND⟧). CONFIRMED. (½, 0) ∈ hull{(0,0), (1,0), (0,1)}, and its reflection (½, 1) has
  coordinate sum 3/2 > 1, so it is not in K.
- *Face-record bullet as an instance of `centres_form_joint_point`* (⟦HAND, unverified⟧). CONFIRMED ⟦HAND⟧.
  - Take blocks = the symmetric pair and the remaining quantity. A scalar compact interval is symmetric about its
    midpoint.
  - Per-overlap no-disturbance implies the Lean hypothesis, which is per quantity.
  - The only step left is the identification ∏_{v∈S} X_v ≅ (∏_{v∈U} X_v) × (∏_{v∈U′} X_v) for disjoint covering
    blocks. The card already names it as unformalised.
- *One nonempty record suffices on a cycle* (⟦HAND, unverified⟧). CONFIRMED ⟦HAND⟧. Use snd '' R_i = fst '' R_{i+1}.
  If R_j ≠ ∅ then snd '' R_j ≠ ∅, so R_{j+1} ≠ ∅. Induct round the cycle. (Conversely, one empty record makes all
  empty.)

## 6. Worked cases in §1

**Triangle at ½.** CONFIRMED.
- Each record is the segment from (0, 1) to (1, 0) in its square: compact, connected, both images [0, 1].
- The composite is a ↦ 1 − a. Its only fixed point is ½.
- On {0, 1}, "differs" round an odd cycle has no solution.

**Diamond with d = a, b = 1 − d².** CONFIRMED, including the ⟦HAND⟧ drop-one clause. AD and DB are graphs of bijections
of [0, 1], so they are compact, connected, with images [0, 1]. All overlaps are single quantities with image [0, 1].
No joint point: ½ forces b = ¾ ≠ ½. Every drop-one glues ⟦HAND⟧, solved exactly:
- drop AD: a = b = c = ½, d = 1/√2;
- drop DB: all ½;
- drop AB: a = b = d, b = 1 − b², so b = (√5 − 1)/2 and c = (3 − √5)/2;
- drop BC: c = 1 − a, d = a, 1 − a = 1 − a², so a = 0, b = 1, c = 1, d = 0;
- drop CA: c = a, d = a, the same equation, so a = 0, b = 1, c = 0, d = 0.

The note's "each loop closes on its own" is also right. The loop A–D–B closes where 1 − a² = 1 − a, at a ∈ {0, 1}. The
triangle closes at ½.

## 7. Statements stronger than their proofs

1. **"On one loop, the value space decides"** (heading of the summary list). GAP. On the disc, convex records glue
   (Proposition 4′) and connected records twist (Theorem 6). Same value space, different outcome, so the record class
   decides there. Fix: "On one loop, the value space and the record class decide together", or move the disc's
   convex/connected contrast into the list.
2. **§6, "Convex views close every loop at once when each quantity's range has a centre".** GAP. This holds for pair
   records (Theorem 4). For face records it is false: the Pasch twist has every range [0, 1], which is symmetric. The
   sentence's later "or when neighbours share only one quantity each (the Pasch configuration)" does not repair it.
   Pair records on graphs also share one quantity per overlap. Pasch differs in its three-quantity scopes and
   non-symmetric pair images. Fix: "Convex pair records close every loop when each quantity's range has a centre…;
   convex face records can fail even then (Pasch)."
3. **Theorem 3 "smallest"** and **"the count changes"**: see item 3.
4. **No-disturbance example (§2).** "Two records on (z₁, z₂)" puts two records on one scope, which the definition
   ("distinct subsets") forbids. Read it as two scopes whose overlap is {z₁, z₂}. Wording only.
5. **Theorem 5 Check line.** "(a)–(c), and (d) without its last clause: ⟦HAND⟧". These now have a second read (this
   file), with an exact check. The line can say so once the user accepts this read.
6. **Theorem 1 statement, n ≥ 3.** True but narrower than the proof, which runs for n ≥ 1. Not an overclaim.

Checked and found sound, with no further remark: Lemma A's proof; Lemma 0; Theorem 4(b)'s face-record consequence; the
Remark's orientation-reversing argument (H(x) − x drops by 2 per period, so it hits an integer); the tetrahedron extreme
case (the four sums force a = b = c = d = ⅓); Pasch, where every image is [0, 1] and records 1, 2, 4 meet at
x₂₃ = 0, x₁₂ = ½, x₁₃ = 1, x₁₄ = x₂₄ = ½, x₃₄ = 1.

## Statements that must change

- §1 scope line and Theorem 3 ⟦HAND⟧ bullet: "smallest" means fewest vertices and edges, not "contained in every
  failing graph". Also, Theorem 3 does not itself show it.
- Theorem 3 scope bullet: say that parallel records must agree per quantity (per-overlap no-disturbance forces them
  equal); then "the criterion is unchanged; the smallest failure is three records on one pair".
- Heading "On one loop, the value space decides": the record class also decides (disc, convex against connected).
- §6: restrict "convex views close every loop when each range has a centre" to pair records.
- Optional: Theorem 6, write the norm and ℝ²×ℝ² to block the scalar misreading; §2, fix the two-records-on-one-scope
  example; Theorem 5 Tools, drop "Helly being sharp"; Theorem 5(e), add minimality.

## Method note

A first attempt at an exact LP through `sympy.solvers.simplex.lpmin` returned points that failed their own constraints
on substitution. It was discarded, not used. The exact route is `thm5_exact.py`: explicit witnesses with exact convex
weights found by rational Gaussian elimination over generator subsets (Carathéodory), plus the exact generator-bound
certificate. The float route is the scipy LP.
- On the eleven glued subfamilies the two routes are independent: an exact witness and an LP solution.
- On the two infeasible designs the exact route only re-evaluates the note's own inequality on the generators. The
  independent evidence for infeasibility there is the float LP alone, together with this reader's re-derivation by
  hand.
