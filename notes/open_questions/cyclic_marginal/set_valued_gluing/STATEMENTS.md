reviewed: false

# Set-valued gluing with continuous values: statements (2026-12-05)

**2026-12-06:** independent hostile read `SECOND_READ_2026-12-06.md`: 21 CONFIRMED, 4 GAP, 0 FALSE. The four gaps (scope of "smallest"; several records on one pair; the one-loop heading; §6 centred ranges) are fixed below, with two optional clarifications (disc distance; the per-overlap example).

Batch 1, item 1 of `PLAN_2026-12-05.md`. Every result below comes from
`~/Research/Statistics/identification-through-reduction/notes/seams/SEAM_C_2026-12-03.md` (rounds 1–3, cited as
"source"), with the corrections of `SEAM_C_SECOND_READ_2026-12-03.md` (cited as "second read") folded in. Prior-art
records: `~/Research/Statistics/identification-through-reduction/notes/READS_A_GLUING_2026-12-05.md` ("gluing read")
and `READS_A_THESIS_2026-12-05.md` ("thesis read") in the same `notes/` folder; the second read is in `notes/seams/`.

**Check marks.**
- CONFIRMED: the source's argument, checked line by line by the hostile second read. The read is itself one reading.
- ⟦HAND⟧: one reader's argument, not checked by a second.
- "Numerical guard": a computation whose outcome the proof explains. It shows the proof is not contradicted on
  those cases. It is not evidence beyond them.
- "Recall": a theorem named from memory; its source is unread.

## 1. The worked case

**One loop on intervals.** Three quantities a, b, c, each in [0, 1], round a triangle (the graph K₃). Three records:

    record AB:  b = 1 − a,      record BC:  c = 1 − b,      record CA:  a = 1 − c.

- Each record is a segment in the unit square, from one corner to the opposite one. Both its images are [0, 1]. So any
  two records reading the same quantity allow the same values of it.
- Follow a value once round: a ↦ 1 − a ↦ a ↦ 1 − a. The three records compose to the map a ↦ 1 − a.
- Draw its graph in the square. It runs from the top-left corner (0, 1) to the bottom-right corner (1, 0). The
  diagonal runs from bottom-left to top-right. The two segments cross, at (½, ½).
- So a = b = c = ½ satisfies all three records. It is the only point that does.
- Restrict the values to {0, 1}. Each record becomes "differs", the two-colouring of K₃. No point fits: three bits
  cannot all differ round an odd loop. The joint point ½ lies between the grid values. The continuum supplies it.

**The smallest twist on intervals.** Add a fourth quantity d in [0, 1], and two records:

    record AD:  d = a,      record DB:  b = 1 − d².

- The graph is now two triangles sharing the edge AB: K₄⁻, the diamond.
- DB is a curve from (0, 1) to (1, 0). Both its images are [0, 1]. Every record still allows every value of each
  quantity it reads.
- The triangle forces a = b = c = ½. AD gives d = ½. DB then needs b = 1 − ¼ = ¾. No point fits all five records.
- ⟦HAND⟧ Drop any one record and a point fits. For example, without AD, b = ½ = 1 − d² gives d = 1/√2.
- Each loop closes on its own. The two loops close at different places, and that is the failure.

Scope. Values in compact intervals. Records are compact and connected: segments and arcs. Among graphs on which such
records can fail, the diamond has the fewest vertices and edges (Theorem 3 with the ⟦HAND⟧ count there). K₂,₃ and the
bowtie also fail and do not contain it.

## 2. Definitions

**Design.** A finite set V of quantities. Each v ∈ V has a value space X_v, a closed subset of a finite-dimensional
real vector space. For S ⊆ V, put X_S = ∏_{v∈S} X_v, and let p_U : X_S → X_U be the projection, for U ⊆ S. A design is
V with a family 𝒮 of distinct subsets of V, the *scopes*.
- *Pair records:* every scope has two quantities. The design is a simple graph G = (V, E).
- *Face records:* every scope has three quantities. The design is a 2-complex, its faces the scopes. It is written
  in brackets, one bracket per face: [abc][abd][acd][bcd] is the boundary of a tetrahedron.

**Record.** A record on a scope S is a nonempty compact set R_S ⊆ X_S. A family is one record per scope.

**No-disturbance.** A family has no-disturbance if, for any two scopes S, S′,

    p_{S∩S′}(R_S) = p_{S∩S′}(R_{S′}).

- The condition is per overlap, not per quantity. Two face records sharing the pair (z₁, z₂), one projecting onto
  {00, 11} and one onto {01, 10}, agree on each quantity alone and on the pair do not.
- For pair records on a simple graph, overlaps are single quantities. Then each quantity v has one common image I_v,
  and each record projects onto I_v. In constraint-satisfaction terms this is *arc consistency* with domains I_v. For
  face records it is *pairwise consistency* in the database sense (Beeri–Fagin–Maier–Yannakakis 1983, recall).

**Joint point.** A point x ∈ X_V with p_S(x) ∈ R_S for every S ∈ 𝒮. A family is *glued* (amalgamable) if it has a
joint point. A *twist* is a family with no-disturbance and no joint point: a gluing obstruction, possibilistic strong
contextuality in Abramsky–Brandenburger's sense.

**Composite once round a loop.** Let v₁, …, v_n, v₁ be a cycle of G, n ≥ 3. Orient each record as
R_i ⊆ X_{v_i} × X_{v_{i+1}}, indices mod n (take the transpose where needed). The composite is

    C = R_n ∘ ⋯ ∘ R_1 = {(x, x′) ∈ X_{v₁} × X_{v₁} : some x₂, …, x_n has (x, x₂) ∈ R_1, (x_i, x_{i+1}) ∈ R_i, (x_n, x′) ∈ R_n}.

It is the holonomy of the loop, a set-valued map from X_{v₁} to itself.

**Lemma 0 (joint points are fixed points).** On a cycle, the joint points correspond to the points (x, x) of C. Under
no-disturbance, C has nonempty values on I_{v₁} and its range is I_{v₁}. Definitional (source R3.2a); ⟦HAND⟧, not on
the second read's list.

**Cycle rank.** The cycle rank of G is |E| − |V| + (the number of components of G): the number of independent cycles,
the first Betti number. A tree has cycle rank 0, a cycle 1, the diamond 2.

**Spanning.** For compact intervals I, J, a set Γ ⊆ I × J is *spanning* if it meets all four sides. A compact connected
record with images I and J is a spanning continuum in I × J.

## 3. Results

### Lemma A (crossing lemma)

**Statement.** Let K₁, K₂ ⊆ X × Y be compact convex, X and Y finite-dimensional real vector spaces. If

    p_X(K₂) ⊆ p_X(K₁)   and   p_Y(K₁) ⊆ p_Y(K₂),

then K₁ ∩ K₂ ≠ ∅. In particular, equal X-images and equal Y-images force a common point.

Picture: K₁ = [0, 1] × {0} and K₂ = {½} × [−1, 1]. K₁ spans K₂'s X-range, K₂ spans K₁'s Y-range, and they cross.

**Proof.** Suppose K₁ ∩ K₂ = ∅. Strict separation gives a linear functional ℓ(x, y) = ℓ_X(x) + ℓ_Y(y) and a constant
κ with ℓ < κ on K₁ and ℓ > κ on K₂ (the other case is symmetric, with the maximum in place of the minimum). Take
(x₂, y₂) ∈ K₂ with ℓ_Y(y₂) the minimum of ℓ_Y over p_Y(K₂). Since x₂ ∈ p_X(K₁), some (x₂, y₁) lies in K₁. Since
y₁ ∈ p_Y(K₁) ⊆ p_Y(K₂), ℓ_Y(y₁) ≥ ℓ_Y(y₂). So ℓ(x₂, y₁) ≥ ℓ(x₂, y₂) > κ, a contradiction.

**Sharpness.** Each hypothesis is needed. Without compactness: the lines y = x and y = x + 1. With both inclusions the
same way: the diagonal segment of [0, 1]² and the point (¼, ¾). Without convexity: {(0, 0), (1, 1)} and
{(0, 1), (1, 0)}.

**Check.** CONFIRMED (source R2.1; second read, with the sharpness cases). Numerical guard: 3,600 random pairs of convex
hulls with equal images, blocks of dimension up to 3, none disjoint.

**Tools.** Strict separation of disjoint compact convex sets (standard). The lemma itself was not found in any source
read (gluing read §2).

### Theorem 1 (one loop of connected records on intervals)

**Statement.** Let G be a cycle v₁, …, v_n, v₁, n ≥ 3, with X_v = ℝ for every v. Let each record R_i ⊆ ℝ² be compact
and connected, and let the family have no-disturbance, with common images I_i = [m_i, M_i]. Then the family has a joint
point.

**Proof.** (CONFIRMED; source R2.3a)
- *Paths first.* Suppose each R_i holds a path γ_i : [0, 1] → R_i whose first coordinate runs from m_i (at 0) to M_i
  (at 1). Write π₁, π₂ for the coordinates. On the cube [0, 1]^n put

      f_i(t) = π₁ γ_i(t_i) − π₂ γ_{i−1}(t_{i−1}).

  On the face t_i = 0, f_i = m_i − (a value in I_i) ≤ 0. On t_i = 1, f_i ≥ 0. Poincaré–Miranda gives t* with
  f(t*) = 0. Put x_i = π₁ γ_i(t*_i). Then π₂ γ_i(t*_i) = x_{i+1}, so γ_i(t*_i) = (x_i, x_{i+1}) ∈ R_i.
- *Continua.* Let N_ε(R_i) be the open ε-neighbourhood, and π the nearest-point map onto I_i × I_{i+1}. N_ε(R_i) is
  open and connected, so path-connected. π is continuous, 1-Lipschitz and fixes R_i. So π(N_ε(R_i)) is path-connected,
  contains R_i, lies within ε of R_i, and has images I_i and I_{i+1}. The path case gives a joint point x^ε for these
  sets. A limit point of x^ε as ε → 0 lies in every R_i, since each is closed.

**Second proof, through the composite.** ⟦HAND⟧ (source R3.2c; the second read checked it only in passing.) By
Theorem 2, applied n − 1 times, C contains a spanning continuum Γ in I₁ × I₁. Γ has a point with x = min I₁, where
x′ ≥ x, and a point with x′ = min I₁, where x′ ≤ x. So x′ − x changes sign on the connected set Γ and vanishes: C meets
the diagonal. The mechanism is that the diagonal separates I₁ × I₁. C(x) can be several points.

**Scope.** Compact records, scalar interval values. Each hypothesis is needed. On {0, 1} the worked case fails. On ℝ,
closed connected records t₂ = t₁ + d₁₂, t₃ = t₂ + d₂₃, t₁ = t₃ + d₃₁ fail unless d₁₂ + d₂₃ + d₃₁ = 0 (clock offsets;
not compact). On the disc, Theorem 6.

**Check.** CONFIRMED. Numerical guards: 3,000 triangles of edge-connected cell unions in a 12 × 12 grid, and 1,500
triangles of random polygonal curves with up to 11 segments; every one had a joint point.

**Tools.** Poincaré–Miranda (Miranda 1940; stated with a combinatorial proof in Kulpa 1998, p. 128, read). The
ε-approximating paths are the device of Pireddu's thesis, Lemma 1.1.16 (read).

### Theorem 2 (composition of spanning continua)

**Statement.** Let I, J, L be compact intervals. If R ⊆ I × J and R′ ⊆ J × L are spanning continua, then the composite

    R′∘R = {(x, z) : some y has (x, y) ∈ R and (y, z) ∈ R′}

contains a spanning continuum in I × L.

**Proof.** (CONFIRMED; source R3.2b)
- *Separation lemma (owned).* If F is continuous on [0, 1]², F ≥ 0 on the bottom side and F ≤ 0 on the top side, then
  the zero set of F contains a continuum meeting the left and right sides.
- *Path-connected case.* Take a path α(τ) = (a(τ), b(τ)) in R whose x-values cover I. Take a sub-path
  β(σ) = (g(σ), h(σ)) of R′ from a point with y = min J (σ = 0) to one with y = max J (σ = 1). Put
  F(τ, σ) = b(τ) − g(σ). Then F ≥ 0 at σ = 0 and F ≤ 0 at σ = 1. Its zero set holds a continuum Γ meeting τ = 0 and
  τ = 1. On Γ, (a(τ), b(τ)) ∈ R and (b(τ), h(σ)) ∈ R′. So (τ, σ) ↦ (a(τ), h(σ)) maps Γ onto a continuum in R′∘R whose
  x-values cover a([0, 1]) = I.
- In the same way, a sub-path of R from y = min J to y = max J against a path of R′ whose z-values cover L gives a
  continuum in R′∘R whose z-values cover L.
- A continuum joining left to right meets one joining top to bottom. Their union is a spanning continuum in R′∘R.
- *General continua.* Replace R and R′ by the nearest-point images of their ε-neighbourhoods, as in Theorem 1. Take a
  Hausdorff limit of the spanning continua as ε → 0. It is a continuum, it meets all four sides, and it lies in R′∘R:
  for a limit point (x, z) the intermediate y's have a convergent subsequence, and R and R′ are closed.

**Check.** CONFIRMED. Numerical guard: 82,322 random pairs of spanning polygonal curves; in every pair one connected
component of R′∘R had both images full.

**Tools.** The separation lemma is Pireddu's thesis, Lemma 1.1.15, exactly (read; credited there to the Leray–Schauder
continuation principle). Crossing of a left–right and a top–bottom path: Maehara 1984, Lemma 2 (read; paths only). For
continua it follows by ε-paths (Pireddu Lemma 1.1.16) and a limit, as in Theorem 1; not stated for continua in what was
read. Not found as a statement about relations. The map analogue is Pireddu Lemma 1.1.7, for single-valued maps, where
composition is a path chase.

### Theorem 3 (cycle rank at most one)

**Statement.** Let G be a simple graph, X_v = ℝ for every v, and records compact and connected. Every family with
no-disturbance on G has a joint point iff every component of G has cycle rank at most 1.

**Proof.** (CONFIRMED; source R2.3c, re-derived in R3.4c)
- *If.* A component that is a tree: fix a root value, and extend edge by edge. Each record projects onto I_v at the
  end v already fixed, so it supplies a value at the other end. A component with one cycle: Theorem 1 on the cycle, then
  extend along the trees hanging from it.
- *Only if.* Take a component with cycle rank at least 2, a spanning tree of it, and two edges e₁, e₂ outside the tree.
  All values in [0, 1].
  - On every edge but e₂ put b = a or b = 1 − a, with an odd number of b = 1 − a round the cycle that e₁ closes in
    the tree.
  - Round that cycle the composite is x ↦ 1 − x. Its only fixed point is ½. Both maps send ½ to ½, so every vertex of
    the cycle is ½, and the tree carries ½ to every vertex. Further edges outside the tree hold b = a, which (½, ½)
    satisfies.
  - On e₂, joining p to q, put x_q = 1 − x_p². It misses (½, ½) in either orientation: x_q = ¾ at x_p = ½, and
    x_p = 1/√2 at x_q = ½.
  - Every record has images [0, 1]. So no-disturbance holds, and there is no joint point.
- ⟦HAND⟧ (mine; checked, second read 2026-12-06) Fewest vertices and edges: among simple graphs of cycle rank 2 the
  diamond K₄⁻ is the only one on four vertices (three vertices carry at most three edges, cycle rank at most 1; four
  vertices need five edges). The worked case is this construction there. K₂,₃ and the bowtie also have cycle rank 2 and
  do not contain the diamond.
- Scope: scopes are distinct, so G is simple. Several records on one pair are a different design: no-disturbance per
  overlap would force them equal, so they must be required to agree on each quantity. With that, the cycle-rank
  criterion is unchanged (Theorem 1's proof runs on a loop of length 2), and the smallest failure is three records on
  one pair: the diagonal, the anti-diagonal and the curve x_q = 1 − x_p² share no point.

**What fails beyond one loop.** (CONFIRMED; source R3.4a) Fix a spanning tree, a root r, and the loops closed by the
edges outside the tree.
- *Graphs of bijections.* A value at r fixes the whole tree. Joint points correspond to common fixed points of the
  holonomies based at r. (Owned: flat connections and coverings of a graph.)
- *Relations.* A value at r no longer fixes the tree, and each loop may close along a different tree chain. Common
  fixed points of the based holonomies are necessary, not sufficient. Example: a theta graph on vertices s, r whose
  three arcs compose to the graph of x_r = |2x_s − 1|, the graph of x_r = 1 − |2x_s − 1|, and the circle of radius ½
  about (½, ½). Based at s through the circle arc, both holonomies fix exactly x_s ∈ {1/10, ½, 9/10}. The two graphs
  meet only at (¼, ½) and (¾, ½), off the circle. No joint point. (Every intersection computed exactly; the second read re-derived them by hand.)

**Check.** CONFIRMED. Numerical guard: on the diamond, a grid of 10⁶ values of a; only a = ½ meets the triangle, and no
value meets all five records.

**Tools.** The tree step is Freuder 1982 (relayed in the Sam-Haroud thesis, pp. 26, 90; Freuder unread). Discrete
contrast, read: van Beek–Dechter 1995 §2.1 print the two-colouring of K₃ as functional, arc consistent and
unsatisfiable. So on finite domains a tree is the threshold, and one cycle can fail. On compact intervals with connected
records the threshold moves to one cycle.

### Theorem 4 (centre lemma)

**Statement.**
- (a) Let K ⊆ X × Y be compact convex, X and Y finite-dimensional. If p_X(K) is centrally symmetric about c_X and
  p_Y(K) about c_Y, then (c_X, c_Y) ∈ K.
- (b) Take any design whose value spaces lie in finite-dimensional spaces, and compact convex records with
  no-disturbance. Suppose each scope S splits into two blocks S = U ∪ U′, U ∩ U′ = ∅, with p_U(R_S) and p_{U′}(R_S)
  centrally symmetric. Then the point c with c_v = the centre of I_v, for every quantity v read by some record, is a
  joint point.

**Proof.** (CONFIRMED; source R3.3a, R3.3b)
- (a) Let K′ = 2(c_X, c_Y) − K, the reflection. It has the same X-image and Y-image as K. By Lemma A, K and K′ share
  a point z. Then z ∈ K and 2(c_X, c_Y) − z ∈ K. Their midpoint (c_X, c_Y) lies in K by convexity.
- (b) The image of a symmetric set under p_v is symmetric about the image of its centre. A bounded set has at most one
  centre of symmetry. So the v-coordinate of each block centre is the centre of I_v. No-disturbance makes I_v the same
  in every record that reads v. Apply (a) to each record.

**Consequences.** (CONFIRMED with (b))
- Pair records with scalar values glue on every graph: every compact interval is symmetric (source round 1, §8).
- Pair records with vector values glue on every graph when every range I_v is centrally symmetric (a box, a disc).
- Face records with scalar values glue on every 2-complex in which each face has at least one centrally symmetric pair
  image. The other block is a single interval.

**Tight case.** K = hull{(0, 0), (1, 0), (0, 1)}. Both images are [0, 1], and (½, ½) lies on the hypotenuse. The centre
can sit on the boundary.

**Check.** CONFIRMED. The numerical runs on convex quadrilaterals (round 1) could not have fired, by (a); withdrawn as
evidence.

**Tools.** Lemma A; strict separation. Not found in any source read, including Sam-Haroud–Faltings 1996 and the
Sam-Haroud thesis. Their convex theorems all assume path consistency, which the interval triangle of §1 does not have.

### Proposition 4′ (one loop of convex records, vector values)

**Statement.** On a cycle v₁, …, v_n, v₁, with each X_v finite-dimensional and compact convex pair records with
no-disturbance, the family has a joint point. With trees attached, the same holds for any graph each of whose components
has cycle rank at most 1.

**Proof.** (CONFIRMED; source R2.2c) Let K₁ be the joint set of the path R_1, …, R_{n−1}, and
K₂ = R_n × ∏_{i=2}^{n−1} I_i, both in X_V. Take X = X_{v₁} and Y = the product of the rest. Propagating forward,
p_X(K₁) = I₁ = p_X(K₂). And p_Y(K₁) ⊆ ∏_{i≥2} I_i = p_Y(K₂). Lemma A gives a joint point. ⟦HAND⟧ (mine) Trees
extend as in Theorem 3: each convex record projects onto I_v at the end already fixed.

A second proof: C has a compact convex graph and nonempty convex values, so Kakutani 1941 (recall) gives a fixed point.

### Theorem 5 (convex two-loop twist)

**Setting.** H = hull{A, B, C} ⊆ ℝ² with A = (0, 0), B = (1, 0), C = (0, 1). For a vertex Z of H, λ_Z(x) is the
barycentric coordinate of x at Z. Write (x; x′) for a point of H × H. For each vertex Z put

    Q_Z = hull{(W; Z), (Z; W) : W ∈ {A, B, C}} ⊆ H × H.

**Statement.**
- (a) Each Q_Z has both images equal to H.
- (b) Every (x; x′) ∈ Q_Z has λ_Z(x) + λ_Z(x′) ≥ 1.
- (c) Q_A ∩ Q_B ∩ Q_C = ∅, and any two of them meet: (Z; Z′) ∈ Q_Z ∩ Q_{Z′}.
- (d) On K₂,₃ (two vertices s, r joined by three paths s–m_Z–r), put the identity relation {(x; x)} on each edge
  s–m_Z and Q_Z on m_Z–r, all values in H. The family has no-disturbance and no joint point. Every proper subfamily
  has a joint point. The graph has cycle rank 2.
- (e) A second twist, on the diamond K₄⁻ (vertices s, r, m₂, m₃; edges s–r, s–m₂, m₂–r, s–m₃, m₃–r). Put the identity
  on s–r, s–m₂, s–m₃, the relation Q_rot = hull{(A; B), (B; C), (C; A)} on m₂–r, and Q_B on m₃–r. No-disturbance holds
  and there is no joint point.
- (f) Every compact convex twist with pair records needs both: some component of cycle rank at least 2 (Proposition
  4′), and some range I_v that is not centrally symmetric (Theorem 4). So it needs a value space of dimension at least
  2. These examples meet both bounds.

**Proof.**
- (a) The first image is hull{W, Z : W ∈ {A, B, C}} = H. The second likewise.
- (b) At each generator one of the two parts is Z, so λ_Z(x) + λ_Z(x′) = λ_Z(W) + 1 ≥ 1. The sum is affine in
  (x; x′), so the bound holds on the hull.
- (c) Summing (b) over the three vertices: Σ_Z λ_Z(x) + Σ_Z λ_Z(x′) = 2, against ≥ 3. And (Z; Z′) is the generator
  (Z; W) of Q_Z with W = Z′, and the generator (W; Z′) of Q_{Z′} with W = Z.
- (d) The identity has images H, so every image is H. A joint point has s = m_A = m_B = m_C = x and r = x′ with
  (x; x′) ∈ Q_A ∩ Q_B ∩ Q_C, empty by (c). Drop the record Q_Z: choose (x; x′) in the other two Q's and m_Z = x. Drop
  the identity on s–m_Z: choose (x; x′) in the other two, and m_Z with (m_Z; x′) ∈ Q_Z, which exists by (a).
- (e) The identities force r = s = m₂ = m₃ = x. Then (x; x) ∈ Q_rot and (x; x) ∈ Q_B. A point of Q_rot with weights
  w_A, w_B, w_C has first part with barycentric coordinates (w_A, w_B, w_C) and second part (w_C, w_A, w_B), so its only
  diagonal point is the centroid g. By (b) every diagonal point of Q_B has λ_B ≥ ½, and λ_B(g) = 1/3. Both images of
  Q_rot are H.

**Check.**
- (a)–(c), and (d) without its last clause: ⟦HAND⟧. The corrected statement is the second reader's own single-read
  argument (second read, R3.4d(ii)), replacing the source's false four-arc claim. Its "every two meet" and empty triple
  were checked by linear programming in the second read.
- "Every proper subfamily has a joint point" in (d): stated by the second reader without proof; the proof above is
  mine, ⟦HAND⟧.
- (e): CONFIRMED (source R3.4d(i)). Linear programming (`sr_triangle.py`): Fix(Q_rot) = {g}; Q_rot with Q_B on the
  diagonal infeasible; Fix(Q_B) = {λ_B ≥ ½} with 0 mismatches on 2,000 random points.
- (f): the cycle-rank half rests on Proposition 4′, CONFIRMED on a cycle, ⟦HAND⟧ for the trees attached; the symmetry
  half on Theorem 4, CONFIRMED.
- What the source got wrong: it claimed a cycle-rank-3 version (four arcs: identity, Q_A, Q_B, Q_C) in which every
  two-loop part glues. False: the three Q-arcs alone already fail, by (c).

**Tools.** Barycentric coordinates; that an affine inequality holding on generators holds on their hull. Not found as a construction in
any source read. It is arc consistent and not path consistent: the pair (B; C) ∉ Q_A (gluing read §3c, ⟦HAND⟧). So it
lies outside the hypotheses of the convex constraint-satisfaction theorems and is neither given nor excluded by them.

### Theorem 6 (disc counterexample)

**Statement.** Let 𝔻 ⊆ ℝ² be the closed unit disc and

    R = {(x, y) ∈ 𝔻 × 𝔻 ⊆ ℝ² × ℝ² : ‖x − y‖ ≥ ½}   (Euclidean distance between points of the disc).

R is compact and connected, both its images are 𝔻, and it misses the diagonal. On K₃ with every value in 𝔻, put R on
the edge v₁v₂ and the identity on v₂v₃ and v₃v₁. The family has no-disturbance and no joint point. So Theorem 1 fails
when intervals are replaced by the disc, even on one loop.

**Proof.**
- Images: x has the partner −x/|x| at distance 1 + |x| (any boundary point if x = 0). Symmetric in y.
- No joint point: the identities force v₁ = v₂, and R has no diagonal point.
- *Connected.* ⟦HAND⟧ (the second read's fix). Fix x. The slice {y ∈ 𝔻 : |y − x| ≥ ½} is path-connected. From a
  point p of it, move along the ray from x through p to the unit circle. The distance to x increases, and the ray stays
  in 𝔻 by convexity. So p joins, inside the slice, the set of unit vectors at distance ≥ ½ from x. That set is one closed
  arc: the radius ½ is less than 1, and two circles meet in at most two points. The projection R → 𝔻 is closed (R is
  compact), onto, with connected fibres, so R is connected.

**Check.** GAP (minor) fixed. The source asserted "the open disc meets the unit circle in at most one arc, so it does
not separate 𝔻", which is not shown. The ray argument replaces it, single-read. Numerical guard: on a grid of 317 points
of 𝔻 (step 0.1), R has 82,920 pairs in one component, every point has a partner, and no pair is diagonal.

**Why.** The slice over x with |x| < ½ is an annulus, not acyclic. With convex records on 𝔻 the loop glues (Proposition
4′). With upper semicontinuous records with acyclic values on a compact absolute retract it glues: Eilenberg–Montgomery
1946 for one map, Górniewicz's admissible maps for composites (both recall; exact hypotheses not confirmed).

### Remark (rotation number on the circle)

Let every X_v be the circle ℝ/ℤ and every record on a cycle the graph of a homeomorphism f_i. Full images are
automatic, so no-disturbance holds. By Lemma 0, joint points correspond to fixed points of h = f_n ∘ ⋯ ∘ f_1.
- If h reverses orientation, it has a fixed point. Its Lefschetz number is 2 (recall). ⟦HAND⟧ (mine) Elementary: a
  lift H has H(x + 1) = H(x) − 1, so H(x) − x drops by 2 over one period and takes an integer value; there h(x) = x.
- If h preserves orientation, it has a fixed point iff its rotation number is 0 mod 1 (Poincaré 1885, recall).
- For rotations, the rotation number is the closure phase (Jennison 1958; programme `R-closure`).
- For continuous maps of degree d ≠ 1, a fixed point exists, since the Lefschetz number is 1 − d (recall).

Status: a consequence of owned results through Lemma 0. Poincaré's theorem is recall, its source unread. Not found as
a gluing criterion (gluing read, L5). The finite analogue is owned and read: on the n-cycle with finite values, the
contextual vertices are the bijective supports whose holonomy is a k-cycle, k ≥ 2 (Kharoof–Ipek–Okay 2024, Def. 4.1,
Thm 4.4).

### On one loop, the value space and the type of record decide

From Theorems 1 and 6, Proposition 4′ and the remark. Records have full images throughout.
- Compact intervals, compact connected records: glued (Theorem 1).
- Compact convex sets, compact convex records: glued (Proposition 4′).
- The disc, compact connected records: a twist (Theorem 6).
- The circle, homeomorphisms: glued iff the holonomy has a fixed point; by rotation number when it preserves
  orientation (remark).
- ℝ, closed connected records: translations twist (clock offsets). Owned in kind: with ℝ as the outcome ring it is an
  "all-versus-nothing" model, strongly contextual (Abramsky–Barbosa–Kishida–Lal–Mansfield 2015, Def. 6, Prop. 7; read).
- A finite set, bijections: glued iff the holonomy permutation has a fixed point (owned; the Liar cycle).

## 4. Face records, and the open cases

### Known, as context

- **Tetrahedron [abc][abd][acd][bcd].** (CONFIRMED; source R2.2a) Compact convex records with no-disturbance glue,
  vector values allowed. Proof: K₁ = the joint set of abc and abd, K₂ = that of acd and bcd. Both have image P_ac on
  (a, c) and P_bd on (b, d), where P is the common pair image. Lemma A with X = (a, c), Y = (b, d).
  - Extreme case: every face the triangle where its three quantities are ≥ 0 and sum to 1. The only joint point is a = b = c = d = 1/3.
  - Convexity is needed: values in ℤ/3, each face admitting the triples with a fixed sum, every pair image full, the
    four sums inconsistent mod 3. (CONFIRMED in passing)
- **Pasch configuration.** (CONFIRMED; source R2.2b) Six quantities x_ij (1 ≤ i < j ≤ 4); record k reads the three
  x_ij with k ∈ {i, j}; any two records share one quantity. All values in [0, 1]:

      record 1: x₁₂ + x₁₄ ≤ x₁₃,   record 2: x₂₃ + x₂₄ ≤ x₁₂,   record 3: x₁₃ + x₃₄ ≤ x₂₃,   record 4: x₁₄ + x₂₄ + x₃₄ ≥ 2.

  Every image is [0, 1]. The first three sum to x₁₄ + x₂₄ + x₃₄ ≤ 0. So bounded convex face records can twist. Every
  three records meet. A second twist on the same design, with three triangular records, was found by exact search. It is not the first up to relabelling or bit flips (0 of 1,536 maps checked).
- **Bipyramid [abd][bcd][cad][abe][bce][cae]: reduction lemma.** (CONFIRMED; source R3.5a) Let the top shadow be the
  set of (a, b, c) that extend to a joint point of the three top faces, and the bottom shadow likewise. Joint points
  exist iff the two shadows meet. If one shadow has the full pair image P_ac on one equator edge ac, a joint point
  exists (Lemma A with X = (a, c), Y = (b, e)). Likewise for any equator edge and either shadow.
  - Each apex value extends: fixing d, the slices of the top faces form a triangle of convex pair records with
    no-disturbance, which Theorem 4 glues. (CONFIRMED)
  - A shadow can be short on all three equator edges: top faces d = (a + b)/2, d = (b + c)/2, d = (c + a)/2 make the
    top shadow the diagonal a = b = c. That cone has square images, so Theorem 4 glues any bipyramid built on it.

### Open

1. **The bipyramid, compact convex face records.** Undecided; the smallest open 2-complex. A twist there needs all
   three of:
   - some face whose three pair images are all not centrally symmetric (else Theorem 4);
   - both shadows short of the full pair image on all three equator edges (else the reduction lemma);
   - some pair image that is not a 0/1 polygon: a polygon with corners at the corners of its box I_a × I_b, after
     rescaling each quantity affinely.

   The exact search behind the third need. A mixed-integer programme over every family of 0/1 point sets with equal
   point images (equal hull images at this grid), minimising the dual certificate:

   | design | optimum | proved optimal in |
   |---|---|---|
   | tetrahedron (control) | −8e−14 | 0.4 s |
   | Pasch (control) | −2 | 2.1 s |
   | bipyramid | −1.7e−12 | 6.3 s |

   (Second-read reruns; the source's runs gave the same optima.) So no family of 0/1 hulls twists on the bipyramid.
   The widening to every family whose nine pair images are 0/1 polygons goes through support functions: a certificate
   against such a family also defeats the hull of the lifts at the certificate-best ends of each fibre range. It does
   not go by inclusion.
   - Status: encoding CONFIRMED by the second read; it agreed with an independent linear programme on 7,255 random
     families. The null rests on one solver's optimality proof over 48 binary variables. It was not re-derived by an
     independent exhaustive route (255⁶ families before symmetry).
   - The run on the half-integer grid says nothing: the tetrahedron control did not close there either.
2. **The octahedron** (eight faces). Undecided. The exact search stopped at its time limit with incumbent 0 and dual
   bound −2.15. Random families with no 0/1 joint point (36) all had hull joint points: weak. It contains a Pasch
   configuration (four alternate faces).
3. **Triangulated spheres** (candidate, unchecked). Do compact convex face records on a triangulated sphere always
   glue? Known: the tetrahedron yes; the Pasch design, not a sphere, no. Discrete records twist on spheres (the ℤ/3
   face sums, on the tetrahedron and on the bipyramid), so the question is for convex records only.
4. **Connected non-convex face records.** Untested, even on the tetrahedron.
5. **Is central symmetry necessary?** Pair records, vector values: for every compact convex range that is not centrally
   symmetric, is there a twist on two loops? Known only for the triangle (Theorem 5).

## 5. Prior art

Depth tags as in the records: read = read in the text; grep = located by search and read only around the hit; unread =
not opened.

**Owned, and used here.**
- The frame: possibilistic gluing, no-disturbance as flasqueness, strong contextuality as no global section.
  Abramsky–Barbosa–Kishida–Lal–Mansfield 2015 (read in full); Abramsky–Brandenburger 2011 (scout summary).
- Finite twists and the finite holonomy classification: van Beek–Dechter 1995 §2.1 (read); the Liar cycle,
  ABKLM §2.1 (read); Kharoof–Ipek–Okay 2024 Thm 4.4 (read §§1, 2, 4).
- The linear translation twist over ℝ: ABKLM Def. 6, Prop. 7 (read).
- The planar tools: Poincaré–Miranda, Kulpa 1998 (read); paths cross, Maehara 1984 Lemma 2 (read); zero-set continuum
  and ε-paths, Pireddu thesis Lemmas 1.1.15, 1.1.16 (read §1.1).
- Convex constraint satisfaction: convexity plus path consistency, or (r, r−1)-relational consistency, gives global
  consistency. Sam-Haroud–Faltings 1996 Thms 2, 7, 9 (read §§1, 2, 5); Sam-Haroud thesis 1995, Thms 5.3, 5.6, 5.9
  (read in OCR, quotes checked on page images); van Beek–Dechter 1995 Thm 1 (read); Deville–Barette–Van Hentenryck 1999
  Thm 18 (read §§1–4). None assumes arc consistency alone.
- Tree plus arc consistency suffices: Freuder 1982 (relayed by the thesis; unread).
- Cycle rank 3 failures of arc-consistent connected continuous networks, owned in kind with qualifiers: the figure from
  Faltings 1994 reproduced as thesis Fig. 3.3 (an instance only in a closed reconstruction on an assumed box); thesis
  Fig. 5.5 (b) on K₄ (unsolvability is the thesis's claim, unverified, three of its six relations undrawn).
- Recall only, sources unread: Kakutani 1941; Eilenberg–Montgomery 1946; Górniewicz's admissible maps; Poincaré's
  rotation number; Beeri–Fagin–Maier–Yannakakis 1983; Helly.

**Also read, with nothing on continuous values.** Santos–Amaral 2020 (read §§I–III; finite outcomes);
Atserias–Kolaitis 2020 (grep §2.1; finite relations); Zhang–Yap 2006 (grep; finite domains; its §8 reads Sam-Haroud–Faltings
as Helly lifted).

**Not found, in the sources above at the depths given.** Lemma A; Theorems 1–6 as statements; the remark as a gluing
criterion.
- None of these is a corollary of the convex theorems: the interval triangle of §1 is convex and arc consistent but not
  path consistent, and the two-loop twists fail path consistency by explicit witnesses (gluing read §3b, §3c; thesis
  read §3).
- Theorems 2 and 6 are likely folklore-grade even if unstated. Theorem 2 sits near Pireddu Lemma 1.1.7 (maps); Theorem
  6 near the acyclic-values literature.

**Not searched in these reads.**
- The tetrahedron result: checked only against Sam-Haroud–Faltings Thm 7, which does not imply it, since
  no-disturbance does not give (3,2)-relational consistency (gluing read §3f).
- The Pasch twist. The source's own table says "likely owned in kind" (pairwise consistency against the basic linear
  relaxation in constraint satisfaction; the Pasch configuration of design theory; recall).
- The bipyramid reduction lemma; Proposition 4′.

**Unread and relevant.**
- Faltings 1994 unread; no novelty claim until read. ("Arc consistency for continuous variables", AIJ 65. Its
  hypothesis is exactly no-disturbance. Both Sam-Haroud sources describe it as a propagation-rule paper.)
- Dechter–Meiri–Pearl 1991 (temporal constraint networks); Kulpa 1997 (AMM) and Gale 1979 (Hex); Eilenberg–Montgomery
  1946 and a Górniewicz text.
- Deville–Van Hentenryck (the thesis's [41]): the thesis relays "arc consistency suffices for functional and monotone
  constraints", which clashes with van Beek–Dechter §2.1. Unresolved.
- Unsearched field: generalized inverse limits and Mahavier products of closed relations on [0, 1], a possible home for
  Theorem 2.
- The gluing read and the thesis read disagree on the Sam-Haroud–Faltings figure with three C-shaped relations (a star,
  satisfiable, as drawn; K₄, unsolvable, as the thesis text describes it). Not settled here.

## 6. Bearing on WHY.md

In this regime (compact values; views that agree with each neighbour on what they share) connected views of
interval-valued quantities always close a single loop, so their disagreement takes one of two shapes: two loops that
each close but at different places, or values with room to slip past, as on the disc, where one view's partners for a
point form an annulus round it, or on the circle, under a rotation. Convex views on pairs of quantities close every
loop at once when each quantity's range has a centre, and can fail without one (a triangle of values). Convex views on
larger scopes can fail even with centred ranges, when neighbours share only one quantity each (the Pasch configuration,
every range [0, 1]). Nothing runs to infinity.
