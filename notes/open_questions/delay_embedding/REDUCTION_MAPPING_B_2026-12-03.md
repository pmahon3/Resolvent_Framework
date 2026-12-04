reviewed: false

# Work item B: fibres and invariants of the delay reconstruction read as a reduction (2026-12-03)

Plan: `PLAN_reduction_mapping_2026-12-03.md`, item B (mapping items 1, 2, 3, 5). Machine-drafted by an LLM agent.
Scripts: `reduction_mapping/B/`. Paper: `~/Research/Statistics/identification-through-reduction/paper/core.tex`
(reduction eq:factor; identified algebra eq:algebra; Proposition "identification relative to a target", here
"Proposition 2"; κ_g eq:condg; admitted set eq:beta; grades §4.1).

## 1. Pre-registration (written 2026-12-03 20:20 MST, before any fibre computation; not edited afterwards)

### 1.1 Conventions common to all worlds

- **Data** θ = (system, observable, lag), each world a finite-dimensional family, Θ open in Euclidean space.
- **Reduction** ρ_w(θ) = the reconstruction with window w over a stated state set, given finite coordinates that do
  not depend on a parametrisation of the set (stated per world). Λ is then the identity on reconstructions; Proposition
  2's content is carried by what the fibres are (see §1.4).
- **Fibre, locally**: ker J, J = Dρ_w by central differences in the stated coordinates. A singular value of J counts as
  zero when below 10⁻⁶ × the largest (10⁻⁴ in the world whose ρ comes from simulated trajectories, W2a). The spectrum is
  reported. **Globally**: many-start minimisation of |ρ(θ) − ρ(θ₀)|² over a stated box; solutions with mismatch
  below 10⁻¹⁰ are kept and clustered into branches.
- **κ_g** (eq:condg), Euclidean norms on the stated θ-coordinates and ρ-coordinates: κ_g = ∞ if |Dg·n| > 10⁻⁵|Dg| for a
  unit vector n of ker J (the ratio is reported), else κ_g = |Dg J⁺|. Evaluated at three points per world at least, two
  of them a finite distance apart on one fibre (the paper's θ₂² example: one point is not enough).
- **Which functionals count.** Three kinds, reported separately:
  (S) functionals of the system alone (σ, ω, period, Floquet multiplier, a ratio of frequencies, a shape parameter);
  (J) joint functionals of system and lag (rotation per lag, growth per lag);
  (O) functionals of the observable or of the pair (signal range, observable direction).
  "Invariant" in the suggestion means kind S unchanged by the conjugacies of the class and by a time rescaling
  (f, τ) ↦ (c f, τ/c). Kind J and kind O functionals that are constant on fibres are expected and are **not** a defeat
  (they are reduced coefficients, not claims about the system).
- **Lag free and lag fixed** are registered separately: lag fixed = τ removed from θ.
- **Closed and non-closed families.** A family is *closed* if it is a base system pushed forward by a finite-dimensional
  group of conjugacies (plus time rescaling and the lag), with the observable pulled back, so that the fibre in the
  family can be the whole conjugacy orbit. A non-closed family (bounded-degree polynomial observables on van der Pol
  with μ free) is run as a registered contrast.

**Defeat conditions** (for the local form; the global form separately):
- D1: a kind-S invariant with |Dg·n| > 10⁻⁵|Dg| on ker J at a point of a closed family (varies along the fibre).
- D2: a kind-S non-invariant with Dg ⊥ ker J at every test point of a **closed** family (constant on every fibre).
- D2 in the non-closed contrast is predicted, not a defeat; it is the test of the closure hypothesis.
- Global form: a kind-S invariant that differs between two branches of one fibre found by many-start minimisation
  defeats the *global* reading (Proposition 2 unrestricted); the local form of Proposition 2 can still hold.

### 1.2 The worlds

**W1. The Euler oscillator (linear; closed).** θ = (A ∈ R^{2×2}, h ∈ R^{1×2}, τ) ∈ R⁷. Base θ₀ = (J, (1, 0), 0.5),
J = [[0, 1], [−1, 0]]. GL(2) acts by (A, h) ↦ (PAP⁻¹, hP⁻¹); a C¹ conjugacy of linear flows is linear at the fixed
point, so the family is closed for the C¹ class. State set: all of R². ρ_w: the orthogonal projector onto the span of
the window-w delay vectors (w² entries), computed from delay vectors of six random states propagated by expm(τA)
(computed reconstruction: by the Euler step matrix, dt = 0.1, lag 5 steps, observable x).
Predictions:
- rank J = 0, 0, 2, 2 at w = 1, 2, 3, 4 (nothing at w ≤ 2 over all states; saturation at w = 3, where the next sample is
  determined). Prior 0.9.
- w = 3, lag free: constant on the local fibre (κ finite): growth per lag στ, rotation per lag ωτ (kind J), growth
  against rotation σ/ω (kind S). Not constant (κ = ∞): σ, ω, τ, |h|, observable direction atan2(h₂, h₁), entry a₁₂.
  Prior 0.95.
- Lag fixed: σ and ω also constant (κ finite). Prior 0.95.
- Global: branches ω′τ′ = ±ωτ + 2πk (aliasing) inside the box τ′ ∈ (0, 15]; σ/ω differs between branches, στ does
  not. So σ/ω is identified locally, not globally. Prior 0.9.
- Forcedness: exact linear algebra; a check of the definitions, not evidence beyond linear systems.

**W2. One limit cycle (van der Pol, state set = the cycle, window 3).**
- *W2a, closed, through the real code path.* Base: van der Pol μ = 1. Group: linear P (4 parameters), a phase
  reparametrisation R_ε (polar (r, φ) ↦ (r, φ + ε sin φ)), time scale c; lag τ; base observable h₀ = x + β v (β a
  parameter of the pair). θ = (c, τ, P₁₁, P₁₂, P₂₁, P₂₂, ε, β) ∈ R⁸; base (1, 1.0, [[1, 0.3], [−0.2, 1.1]], 0.2, 0.3).
  System: the van der Pol field times c, pushed forward by Φ = P∘R_ε; observable h₀∘Φ⁻¹. Records are made by
  integrating the pushed field (RK4, 400 steps per lag), not by the identity that makes them equal. ρ: rotation per
  lag r (by the weighted-average routine `rotation_per_lag` of `check_limit_cycle_backward_error.py`, loaded by `ast`,
  applied to the angle of the window-2 delay vector about its mean, i.e. from the record alone) and the Fourier
  coefficients of the record as a function of phase (`function_of_phase` from the same file), aligned so that the first
  harmonic is a positive cosine (removes the phase origin).
  Predictions: rank J = 2 (r and β); fibre dimension 6 (P, ε, c–τ). Kind S, lag free: period T = T₀/c, state-space
  amplitude max|z₁|, speed non-uniformity (ε) all κ = ∞; no kind-S functional is identified. Lag fixed: period T
  identified (κ finite). Kind J: r identified. Kind O: signal range identified. Prior 0.85 (main risk: the record-only
  rotation routine or the fit floor blurs the gap; then the threshold 10⁻⁴ may not separate).
- *W2b, non-closed contrast.* θ = (μ, c, τ, coefficients of all monomials in (x, v) of degree ≤ d), cycle of
  van der Pol μ computed by an adaptive integrator; ρ = (r, aligned Fourier coefficients of h along the cycle, 40
  harmonics). Hand fact ⟦HAND⟧: on the cycle alone any two cycles are smoothly conjugate after a time rescaling, so in
  the full smooth class μ is not identified by the cycle record. Predictions: at d = 1, μ is constant on fibres
  (κ_μ finite): the false defeat D2 that non-closure produces. κ_μ grows with d, by at least two orders of magnitude
  from d = 1 to d = 8. Prior 0.75. Defeat of the closure reading: κ_μ bounded in d.

**W3. Two frequencies (linear flow on the torus; closed under GL(2, Z) and time rescaling).** θ = (ω₁, ω₂, τ,
observable coefficients) with observable a Fourier polynomial in the two angles. Exact algebra.
Predictions:
- Locally, lag free: ω₂/ω₁ constant on fibres (κ finite); ω₁, ω₂ not. Prior 0.95.
- Globally: (i) aliasing ω₁ ↦ ω₁ + 2π/τ reproduces the record exactly; (ii) relabelling: (ω₁, ω₂ − ω₁) observed
  through cos ψ₁ + cos(ψ₁ + ψ₂) reproduces the record of (ω₁, ω₂) observed through cos φ₁ + cos φ₂, so the ratio
  shifts by 1 on one fibre. Prior 0.95 each. Then the kind-S invariant is the rotation vector up to GL(2, Z) and scale,
  and "frequency ratio" is identified locally only.

**W4. Approach to the cycle (Floquet multiplier).** van der Pol family θ = (μ, c, τ, polynomial observable of degree
≤ d). State set: a thin neighbourhood of the cycle. ρ_nb = ρ of W2b plus the first-order jet of the reconstruction at
the cycle: log multiplier per lag a = −C(μ) r (C = contraction per period) and the aligned, normalised Fourier
coefficients of the observed Floquet direction w(s) = ∇h(γ(s))·ξ(s). This jet is a function of the reconstruction when
the window-w delay map is a C¹ embedding of the neighbourhood (assumed, not checked). Predictions:
- C (kind S, unchanged by time rescaling) has κ finite at every d; κ_μ stays bounded in d (C pins μ), against W2b's
  growth. Prior 0.8.
- C⁰ class ⟦HAND⟧: the radial power n ↦ n|n|^(p−1) in the normal coordinate conjugates normal rate κ to pκ, and the
  pulled-back observable is continuous, not C¹. So with p free the multiplier varies along the fibre; at p = 1 it does
  not. Checked numerically on the normal form by equality of the two records to rounding. Prior 0.95.

**W5. Heun's 22-point case.** No new computation; the numbers are those of `CYCLE_ROTATION_REVERSAL_CHECK.md`. The object
is fixed first (map on the whole curve O1, finite record O2, limiting record O3). Prediction ⟦HAND⟧: the closer image
in the paper is "a residual that is not structured; structured backward error infinite" (§2.1) together with an
admitted set Θ_U empty for U below a threshold set by the tongue's contraction, not the grades of a direction (§4.1).
The correspondence with "resolves nothing at this order; may at a higher order or never" is loose: the paper's phrase
is about the order of a leak in a power series, here every order is exact and the failure is beyond all orders.
Prior 0.7.

### 1.3 Item 3 (admitted set, W1)

Computed reconstruction: Euler, dt = 0.1, lag 5 steps, observable x, window 3. Norms on a change of system, both
reported: N1 = |A′ − A₀|_F (per unit time) and N2 = |τ′A′ − τ₀A₀|_F (per lag; unchanged by time rescaling). U is in the
ρ coordinates (Frobenius norm of the projector difference). δ = forward error of the true data against the computed
reconstruction. U ∈ {0, δ/2, 2δ}.
Predictions:
- Classical value (full state, window 2, one step; A′ = 0.0498 I + 0.99669 J): N1 = 0.0706. Smallest backward error with
  h and τ held (scalar observable, window 3): at most 0.0706, strictly smaller since A′ need not commute with J. Prior
  0.7.
- Remainder (h and τ free), N1: infimum 0, not attained, along the aliasing branches τ′ = (ωτ)_E + 2πk, σ′ =
  0.024876/τ′ → 0. ⟦HAND⟧ Prior 0.9. On the principal branch alone, ≈ 0.07 (within 20%). Prior 0.6.
- Remainder in N2: positive, about 0.035 (within 20%), and no branch gives less. Prior 0.7.
- Remainder at tolerance U: 0 exactly when U ≥ δ (the true data are then admitted). Prior 0.95.
- Diameters over Θ_U (box: τ′ ∈ [0.1, 15], |A′| ≤ 4, |h′| ∈ [0.2, 5]): στ and ωτ about 2κU (within a factor 1.5 at
  U = δ/2); σ, ω, |h| set by the box. Prior 0.8.

### 1.4 Hand argument to be written after the runs

Whether "identified algebra = conjugacy invariants of the class, unchanged by time rescaling" is a theorem in the
finite-dimensional setting, via Proposition 2 and `DelayRecord.lean` (`record_eq_iff`, `exists_observable_iff`). Expected
hypotheses: injective delay map on both sides (in the class: an embedding), window at saturation, a family closed
under the class's conjugacies, and a statement local in the lag (aliasing) and in GL(2, Z) relabellings. The Lean gap
will be stated: whole sequences, bare bijections, no regularity, no finite window.

## 2. Results (appended 2026-12-03, after the runs; §1 unchanged)

Scripts and commands (each under `perl -e 'alarm shift; exec @ARGV' 120 python3 -I …`, one at a time, in
`reduction_mapping/B/`): `w1_linear.py fibre|global|item3`; `w2a_cycle_closed.py both`; `w24_vdp_polynomial.py 10`;
`w3_w4_exact_checks.py`. Each number is from one run. Peak memory well under 300 MB. One run of `w2a_cycle_closed.py` (the
superseded one) took 15.6 min of wall time for 41 s of CPU; the alarm did not fire, which suggests the laptop slept.
The final run took 39 s.

**Departures from the registration.**
- W1, windows 1 and 2: J is identically zero (singular values ≤ 1.3 × 10⁻⁹, finite-difference noise on a constant
  projector), so the registered *relative* threshold is degenerate there. Read with an absolute threshold of 10⁻⁶ the
  rank is 0.
- W2a: the first run put the base at τ = 1.0, i.e. rotation per lag 0.150076, 7.6 × 10⁻⁵ from 3/20. There A's
  `function_of_phase` is ill-conditioned (harmonics k and k + 20 nearly alias over 1000 lags). The fit residual was 1.0 ×
  10⁻⁴, and at θ₁ a spurious third singular value 1.8 × 10⁻² appeared, with τ "identified" at κ = 52. The base was moved
  to τ = 1.006836, giving rotation 1/(6 + golden mean) = 0.151102, and the run was repeated. Only the second run is
  scored. RK4 used 150 steps per lag and 1000 lags, not 200 and 1500, to fit the time limit.
- W2b and W4, first run: the distance of the μ column from the span of the others was taken by QR. The c and τ columns
  are identical, so QR returned an arbitrary vector for the duplicate, and in W4 with the lag free this read as κ_μ
  growing to 4 × 10⁴. Replaced by an SVD with a relative cutoff of 10⁻¹². Lag free and lag fixed then agree, as they
  must, since c and τ enter only through cτ. Only the corrected run is scored.
- W3 (i): a Hausdorff distance between sampled window-3 sets was added. With 1500 samples it does not discriminate
  (floor 0.275, a 1% change of ratio 0.303). The decisive check is the equality of records under a bijection of starts.
- W4: one case was added after seeing the C⁰ result: p = 1/3, where the observable in the pushed coordinate is smooth.
- W2a: the registration said 400 RK4 steps per lag. The runs used 150 (and 1000 lags).
- Test points: "three per world" was met only in W1. W2a has two, a finite distance apart on one fibre. W2b, W3 and W4
  have one each.
- W2a's script counts κ as ∞ when |Dg on ker J|/|Dg| > 10⁻³, not the registered 10⁻⁵. This is immaterial: every value
  found is either ≤ 1.8 × 10⁻⁹ or ≥ 0.36.
- Not stated in the registration, though κ depends on them:
  - the W2b/W4 base observable: x + 0.9 v, plus 0.2 x² from d = 2;
  - the monomial scaling: (x/2)^i (v/3)^j.
- The two diagnoses (the 3/20 resonance, and the QR duplicate) came from throwaway scripts in `/tmp`, one of them run
  without `-I`. They are not kept. The corrected scripts in `B/` reproduce the scored numbers.
- In W2b, W3 and W4, ρ is a local chart computed from the parameters (rotation per lag, aligned coefficients), not from
  records. Relabelled or aliased data have the same record but a different chart value. "On one fibre" in §2.1 and
  §2.6 refers to equal records, checked directly; in W1 the chart is the projector, which is a function of the set.

### 2.1 W1, the Euler oscillator (exact linear algebra; closed family)

**Windows.** rank J = 0, 0, 2, 2 at w = 1, 2, 3, 4. The next sample is determined at w = 3, and nothing more is
identified after that (the two nonzero singular values at w = 3 are 0.400 and 0.314; at w = 4, 0.931 and 0.512; the
rest are ≤ 10⁻⁹). Over all states, window 2 identifies nothing, though the delay map R² → R² is one-to-one: the set of
pairs is the whole plane. So κ = ∞ has two sources: a delay map that is not one-to-one (item A's half-period case), and a
window below saturation.

**κ_g, window 3** (Euclidean norms on θ = (A row-major, h, τ) and on the 9 projector entries). Four reads: at θ₀, at θ₁
(a point a finite distance along θ₀'s fibre: P-conjugate, time rescaled by 1.7, other h; |ρ(θ₁) − ρ(θ₀)| = 1.6 × 10⁻¹⁵),
at a random point, and at the random point with the lag fixed. κ = ∞ means |Dg on ker J|/|Dg| ≥ 0.017; finite means
≤ 1.5 × 10⁻⁹.

| functional (kind) | θ₀ | θ₁ | random point | random, lag fixed |
|---|---|---|---|---|
| growth per lag στ (J) | 1.127 | 1.127 | 0.934 | 0.934 |
| rotation per lag ωτ (J) | 2.649 | 2.649 | 1.100 | 1.100 |
| growth/rotation σ/ω (S) | 2.254 | 2.254 | 1.022 | 1.022 |
| σ (S) | 2.254 | 1.326 | ∞ | 1.038 |
| ω (S) | ∞ | ∞ | ∞ | 1.222 |
| a₁₂, τ, \|h\|, observable direction | ∞ | ∞ | ∞ | ∞ (τ not a parameter) |

- σ reads finite at θ₀ and θ₁ because σ = 0 there, and σ = 0 is constant on that fibre (στ = 0). At a point with σ ≠ 0
  it is ∞. This is the paper's warning that one point is not enough (θ₂² example), met in practice.

**Global fibre** (400 starts, box entries of A in [−2.5, 2.5], τ ∈ (0, 15]), at the Euler reconstruction:

| branch ωτ | points | στ | σ/ω |
|---|---|---|---|
| 0.49834 (principal) | 265 | 0.024876 | 0.049917 |
| −0.49834 + 2π | 17 | 0.024876 | 0.004300 |
| 0.49834 + 2π | 9 | 0.024876 | 0.003668 |
| −0.49834 + 4π | 7 | 0.024876 | 0.002061 |
| 0.49834 + 4π | 3 | 0.024876 | 0.001904 |
| further branches up to ±0.49834 + 8π | 12 | 0.024876 | 0.001010 to 0.001356 |

Within each branch σ/ω is constant to 6 digits; between branches it is not. Growth per lag is the same on every branch.
So **σ/ω is identified locally, not globally** (global reading defeated, as registered). At θ₀ itself σ/ω = 0 on every
branch, so the aliasing is invisible there. It shows only at a point with σ ≠ 0.

### 2.2 Item 3: the admitted set of the Euler reconstruction (W1)

Computed reconstruction: Euler, step 0.1, lag 5 steps, observable x, window 3. Its lag map has growth 0.024876 and
rotation 0.498343 per lag. Forward error of the true data: δ = 2.206 × 10⁻² (projector coordinates).

| quantity | registered | found |
|---|---|---|
| classical backward error (full state, window 2, one step), N1 = \|A′ − J\|_F | 0.0706 | 0.07052 (A′ = 0.04975 I + 0.99669 J) |
| smallest, h and τ held (scalar observable, window 3) | < 0.0706 (prior 0.7) | **0.070515, the same A′**: not smaller |
| remainder (h, τ free), N1, principal branch | ≈ 0.07 | 0.070506 at τ′ = 0.49958, σ′ = 0.04979, ω′ = 0.99751 |
| remainder (h, τ free), N1, over the branches | infimum 0, not attained | 0.0052 (τ′ = 6.78), 0.0019 (18.35), 0.0014 (25.63), 0.0011 (31.91); ≈ √2 × 0.024876/τ′ |
| remainder, N2 = \|τ′A′ − τ₀J\|_F (per lag) | ≈ 0.035, no branch smaller | 0.035258 (principal); 8.88 and 17.77 on the next branches |
| remainder at tolerance U, N1, principal branch | 0 exactly when U ≥ δ | 0.0705 (U = 0), 0.0352 (U = δ/2), 0 (U = 2δ) |

Diameters over Θ_U at U = δ/2 = 0.01103, against 2κ_gU (κ_g at a point of the Euler fibre):

| functional | κ_g | 2κ_gU | diameter, τ′ < π | diameter, τ′ ≤ 15 |
|---|---|---|---|---|
| στ | 1.129 | 0.0249 | 0.0249 | 0.0249 |
| ωτ | 2.662 | 0.0587 | 0.0589 | 0.0589 |
| σ/ω | 2.291 | 0.0505 | 0.0507 | many branches (§2.1); solver failed |
| σ | ∞ | ∞ | 0.298 | 0.301 |
| ω | ∞ | ∞ | 3.85 | solver failed |
| a₁₂ | ∞ | ∞ | 3.99 | 8.0 (whole box) |
| \|h\| | ∞ | ∞ | 6.87 | 6.87 (box) |

- The unsettled diameters are set by the box, as registered.
- *Explained by hand* ⟦HAND⟧. With h and τ held, the constraint fixes the eigenvalues of A′. The Frobenius distance
  from the normal matrix J to a matrix with given eigenvalues is least at a normal matrix, so the classical value
  recurs. Unverified beyond 40 starts.
- *Remainder at tolerance U.* On the principal branch it falls linearly to zero at U = δ (0.0705 → 0.0352 → 0).

**What the set adds to "the smallest backward error" and "the remainder".**
1. *Which claims are settled.* The two numbers in the notes are points: a choice of representative of the admitted set,
   made by the norm. The set decides which claims are settled. Growth per lag, rotation per lag and (locally) σ/ω have
   diameter 2κ_gU. σ, ω, the matrix entries and the observable are fixed only by the box. "The system must change, by
   growth rate +0.0498" is a representative. "Growth per lag 0.0249 ± 2κU" is the settled claim.
2. *The remainder with the lag free is ill-posed in a per-time norm.* Its infimum is zero along the aliasing branches:
   the true oscillator read at lag 2πk + 0.4983 with growth 0.0249/τ′. It is well posed in a per-lag norm (N2 =
   0.0353), or with a finite lag tolerance c. The notes' §2 leaves the size of Δf open. This run says the size must be
   unchanged by a time rescaling, or the lag must be bounded. ⟦unverified; contradicts nothing written but changes §2's
   "remainder"; not propagated⟧
3. *The remainder is the distance from the true system to the system part of Θ_U.* Mapping item 3 holds as a
   definition: a = 0 in §2 is "the true system lies in the admitted set's projection". The set's version is graded in
   U, and its diameter gives the forward bound eq:forwardrho, which the smallest backward error alone does not.

### 2.3 W2a, one cycle, closed family, through the real code path

Records were made by integrating the pushed field. ρ was read from the record alone, with A's routines loaded by `ast`.
The largest fit residual was 2.0 × 10⁻⁸; the measured rotation was 0.151102004. θ₁ was another P, ε = −0.35 and
(c, τ) traded by 1.6; |ρ(θ₁) − ρ(θ₀)| = 1.69 × 10⁻⁹.

- Singular values of J at θ₀: 0.811, 0.213, then 4.0 × 10⁻⁷ and below. At θ₁: 0.811, 0.259, then 4.4 × 10⁻⁷. Rank 2 at
  both, lag free and lag fixed. The two directions are β (the observable's shape) and c, τ together. The fibre has
  dimension 6, as registered.

| functional (kind) | θ₀ lag free | θ₀ lag fixed | θ₁ lag free | θ₁ lag fixed |
|---|---|---|---|---|
| rotation per lag cτ/T₀ (J) | 1.000 | 1.000 | 1.000 | 1.000 |
| signal range (O) | 3.51 | 3.51 | 3.51 | 3.51 |
| period T₀/c (S) | ∞ (0.70) | 44.1 | ∞ (0.36) | 70.6 |
| state-space amplitude (S) | ∞ (0.76) | ∞ (0.76) | ∞ (0.77) | ∞ (0.84) |
| speed ratio max/min, unchanged by rescaling (S) | ∞ (0.72) | ∞ (0.72) | ∞ (0.72) | ∞ (0.72) |
| τ | ∞ (0.71) | n/a | ∞ (0.93) | n/a |

The number in brackets is |Dg on ker J|/|Dg|; the finite entries have ≤ 1.8 × 10⁻⁹. On a single cycle with the lag free
**no functional of the system alone is identified**. The period is identified once the lag is fixed. Neither defeat
condition fired.

### 2.4 W2b, the non-closed contrast: μ through bounded-degree polynomial observables (cycle only)

κ_μ = 1/(distance of J's μ-column from the span of the other columns). The same value is found with the lag free and
with it fixed. The contraction per period C(μ) is a function of μ, so κ_C = 8.576 κ_μ.

| degree d | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---|---|---|---|---|---|---|---|---|---|
| κ_μ | 2.69 | 2.69 | 74.6 | 81.8 | 6.4 × 10³ | 5.9 × 10⁴ | 2.0 × 10⁶ | 2.5 × 10⁸ | 4.9 × 10⁹ | 1.7 × 10¹⁰ |

- From d = 8 on, the distance (3.9 × 10⁻⁹ and below) is at the finite-difference noise of the μ-column, about 10⁻⁹. So
  read d ≥ 8 as "below resolution".
- At d = 1 and 2, μ, a non-invariant on the cycle, is constant on every fibre: the false defeat D2 that non-closure
  produces, as registered.
- It dissolves as the class grows: eight orders of magnitude by d = 8. On the cycle alone μ is not identified in the
  smooth class ⟦HAND⟧ (any two cycles are smoothly conjugate after a time rescaling).
- From d = 3 a singular value near 5 × 10⁻¹¹ appears. It is h ↦ h + ε ∇h·f, the pull-back of h by the system's own flow,
  which shifts the phase. It is a kernel direction to first order that does not integrate inside the polynomial
  family, so the constant-rank hypothesis of Proposition 2's local form fails there.

### 2.5 W4, approach to the cycle (Floquet multiplier)

μ = 1: period 6.66328686; multiplier per period 8.597 × 10⁻⁴; C = 7.058933. Batch 6 recorded 7.058933 by a log-determinant
average, so two independent routes agree.

| degree d | 1 | 2 | 3 | 4 | 5 | 6 | 7 to 10 |
|---|---|---|---|---|---|---|---|
| κ_μ (neighbourhood jet) | 0.86 | 0.93 | 3.83 | 4.24 | 5.32 | 5.43 | 5.54 |
| κ_C | 7.37 | 7.97 | 32.9 | 36.4 | 45.6 | 46.6 | 47.5 |

- Bounded in d, against W2b's growth. The contraction per period is identified by the neighbourhood record whatever the
  degree, so the record pins μ through C.
- κ_C = 47.5 is set by the coordinates. The record holds r and a = −rC as separate entries, and the best compensation
  trades them: |Jv| ≥ r|ΔC|/√(1 + C²) = 0.021|ΔC|.
- **Forced, withdrawn as evidence.** ρ here contains r ln Λ, taken from the monodromy matrix, so C is a coordinate of
  the chart by construction, and the bound above explains the table by hand. The table says only that the chart's other
  entries do not wash C out. The test through the record is §5: there two smooth observables give C = 7.052 and 7.049,
  against 7.0589, in a window revised after the registered one failed.

**C⁰ class, radial power** (normal form; 50 starts × 60 lags):

| p | system multiplier per lag | read off the record | records differ by | observable in the pushed coordinate |
|---|---|---|---|---|
| 1 | 0.346456 | 0.346456 | 0 | base |
| 2 | 0.120032 | 0.346456 | 1.1 × 10⁻¹⁶ | continuous, not C¹ |
| 1/2 | 0.588605 | 0.346456 | 2.2 × 10⁻¹⁶ | C¹, zero normal derivative on the cycle |
| 1/3 | 0.702343 | 0.346456 | 2.2 × 10⁻¹⁶ | **smooth** (an odd power) |

- **Not anticipated** (the p = 1/3 row). Two data, each a smooth system with a smooth observable, have the same record
  and different Floquet multipliers. The second delay map is not an immersion (the observable depends on the normal
  coordinate only through its cube), so the conjugacy between them, n ↦ n^(1/3), is not C¹.
- So "Floquet multipliers in the smooth class" needs the delay map to be a C¹ embedding, inverse in the class. A smooth
  observable alone does not give it. It holds locally at a generic point, where nearby members of the fibre are
  embeddings too. It fails globally over all smooth data. ⟦unverified; contradicts statements §5 conjecture 2 as
  worded; not propagated⟧

### 2.6 W3, two frequencies (exact algebra)

- Locally: κ(ω₂/ω₁) = 2.717 and κ(τω₁) = 1; ω₁ and τ have κ = ∞ (|Dg on ker J|/|Dg| = 0.49 and 0.35).
- Relabelling: (ω₁, ω₂ − ω₁) through cos ψ₁ + cos(ψ₁ + ψ₂) reproduces the record of (ω₁, ω₂) through cos φ₁ + cos φ₂.
  Over 200 starts × 5000 lags the records differ by at most 1.1 × 10⁻¹³, and the map of starts is a bijection of the
  torus. The ratio is 1.618034 on one side and 0.618034 on the other.
- Aliasing: ω₁ ↦ ω₁ + 2π/τ gives records equal to 1.1 × 10⁻¹¹; the ratio becomes 0.162193.
- The two flows in the relabelling are C^∞-conjugate. So the frequency ratio of a quasi-periodic torus is **not a
  conjugacy invariant of flows**. The invariant is the rotation vector up to GL(2, Z) and scale.
- The ratio is identified locally only. The GL(2, Z) argument concerns torus frequencies. Ratios of periods of closed
  orbits are touched only by aliasing (when read through one lag).
- So the notes' §5 conjecture 2 list ("ratios of periods and of frequencies") holds only locally: for frequencies,
  within a GL(2, Z) branch and below the alias; for periods, below the alias. ⟦unverified; contradicts the notes; not
  propagated⟧
- ⟦HAND⟧ Batch 5's lower bound on the remainder from the ratio shift (0.41 h²) should survive, since it is local: a
  small change cannot jump to another branch.

### 2.7 W5, Heun's 22-point case: mapping onto the paper's grades (no new computation)

Objects as in `CYCLE_ROTATION_REVERSAL_CHECK.md`: O1 the map on the invariant curve; O2 a finite record after a finite
discard; O3 the limiting record. The data class is a true flow with a clock and a continuous observable.

| delay notes (§6 and reversal check) | paper | fit |
|---|---|---|
| O1, O2 in a tongue: no clock and observable reproduce the record; exact backward error does not exist | §2.1: "a residual that is not structured is matched by no Δθ, and its structured backward error is infinite"; equivalently Θ₀ = ∅ in eq:beta | exact, as definitions |
| O2: A's residual 3.2 × 10⁻⁴ that does not fall with refinement (discard 994 steps) | Θ_U = ∅ for U below that mismatch, non-empty above | exact, as definitions; the threshold is measured only at this one point |
| O3: the limiting record (22 points, bit-for-bit periodic) is reproduced, observable pinned at 22 points, clock rational on an interval of h | Θ₀ ≠ ∅, with a very large fibre. ⟦HAND⟧ The identified algebra shrinks to the minimal period q = 22 and the cyclic sequence of 22 values. The numerator is not pinned: with the observable free at the 22 points, a clock with rotation p/22 works for every p coprime to 22, giving the value seen at step j to the point visited at step j | exact |
| mismatch smaller than any power of h (⟦HAND⟧; measured: tongue widths exp(−4.2/h) in h, not the mismatch itself) | §4.1 grades a direction v by the forward error along it; a leak O(ε) graded approximate or none against U | loose: the grade is a property of a direction in a fibre of a smooth ρ, while here the issue is whether Θ₀ is empty. No direction v and no leak ε with first derivatives O(ε) (eq:factor's requirement) can be named. The would-be leak exp(−c/h) has every h-derivative zero at h = 0 |
| "to every order p the remainder is zero" | §4.2: "the record resolves nothing at this order. It may at a higher order or never" | loose: the paper's phrase is about the order in ε at which the leak reaches g in the information of a long noisy record. Here there is no noise and no record length, every finite order resolves nothing, and yet a finite h does. The paper's "higher order or never" has no slot for "at no finite order, but not never" (a flat, non-perturbative leak) |
| longer discard: O2 → O3, the record becomes reproducible again (degenerately) | longer record: smaller U, more is resolved | not comparable: the reversal check varied the discard, not the record length. A longer record with the same discard still contains the approach |

## 3. Hand argument: is the suggestion a theorem in this setting? ⟦HAND, unverified⟧

**Setting.** Θ ⊂ R^m open. θ ↦ (X_θ, f_θ, h_θ, τ_θ): an invariant state set X_θ, a flow f_θ, an observable h_θ and a lag
τ_θ. The lag map is T_θ = φ^{f_θ}_{τ_θ} on X_θ. ρ(θ) = R_w(θ), the set of window-w delay vectors over X_θ, in finite
coordinates.

**Step 1: Λ.** Take the record to be the reconstruction itself. Then Λ is the identity: injective, and Proposition 2
reduces to "identified ⇔ constant on the fibres of ρ", which is the definition. Its content lies in what the fibres are.
- The reading changes if the record is the stationary law of delay vectors (statements §1 with noise, or §7). Then
  Λ: set ↦ law must be well defined: the set must determine the law. That needs the window at saturation (so the set
  carries the dynamics) and unique ergodicity on X (it fails at rational rotation and in a tongue).
- Λ is injective if the invariant measure has full support, so that the law's support is the set.
- **Neither of these is injectivity of the delay map.** That is a separate hypothesis (H1 below), and it does the real
  work.

**Step 2: the fibres** (`DelayRecord.lean`, `record_eq_iff`).
- Statement: if the sequence map seq_θ is injective on X_θ and seq_θ′ on X_θ′, then R_∞(θ) = R_∞(θ′) exactly when
  there is a bijection c: X_θ → X_θ′ with c∘T_θ = T_θ′∘c and h_θ′∘c = h_θ.
- Lean gap: whole sequences (ℕ → O), not a finite window. Bare bijections: no topology, no regularity. No measure. Not
  recompiled in this item. Statements §3.3 says the user has not compared the machine statement with the sentence, so
  it is used here as a Lean-checked lemma about bijections. It is not cited as formalising the C^r claim.
- To use it at window w and in a class C^r:
  (H1) each window-w delay map is a C^r embedding of X_θ;
  (H3) the window is at saturation: within R_w the last sample is a function of the first w − 1. Then R_w determines
  R_∞ (statement §3.2).
- Then c = seq_θ′⁻¹∘seq_θ is a C^r diffeomorphism. The fibre of θ is the set of θ′ whose pair (lag map, observable) is
  C^r-conjugate to θ's, the observable carried along.
- In W4 the p = 1/3 row is H1 failing with a smooth observable. In W1 at w = 2 H3 fails.

**Step 3: from pairs to systems.** Let g(θ) = G(f_θ, τ_θ) depend on the system and the lag only.
- (⇐) If G depends only on the C^r-conjugacy class of the lag map, g is constant on fibres, so g ∈ A_ρ. Such a G is
  automatically unchanged by (f, τ) ↦ (cf, τ/c), which leaves the lag map unchanged.
- (⇒) needs (H2): the family is closed under transport. For every θ, every (f′, τ′) in the family's systems and every
  C^r conjugacy c from T_θ to φ^{f′}_{τ′}, the data (f′, τ′, h_θ∘c⁻¹) are in the family. It must be stated for
  (f′, τ′), not for the lag map T′ alone: equal lag maps do not give equal (f, τ) (aliasing).
- Under H2, g ∈ A_ρ forces G(f, τ) = G(f′, τ′) whenever φ^f_τ and φ^{f′}_{τ′} are C^r-conjugate. So the system-and-lag
  part of A_ρ is exactly the functions of (f, τ) that depend on the C^r-conjugacy class of the lag map alone.
- A finite-dimensional family satisfies H2 only if the relevant conjugacies form a finite-dimensional group acting on
  it. That holds for W1 (GL(2) acting on linear data), W2a and W3. It fails generically: W2b, where μ comes out
  "identified" at d ≤ 2.

**Step 4: lag-map invariants against flow invariants.** The suggestion speaks of conjugacy invariants of the flow class
unchanged by a time rescaling. These differ from lag-map invariants in two ways.
- (a) Aliasing. Non-conjugate flows have conjugate, even equal, lag maps (ωτ ↦ ±ωτ + 2πk). So a flow invariant such as
  σ/ω is a function of the lag-map class only on a set where the lag is below the Nyquist bound: locally (W1, W3).
- (b) Flow conjugacy is coarser than the suggestion's list. The torus relabelling is a C^∞ flow conjugacy and changes
  the frequency ratio (W3). The ratio is not an invariant at all, only locally constant.
- Proposition 2's local form then applies at a point where D(ρ) and [Dρ; Dg] have constant rank. That fails where
  first-order kernel directions do not integrate in the family: W2b's flow-pull-back direction.

**Conclusion.** It is a theorem, ⟦HAND⟧, in the form: *under H1 (C^r-embedding delay maps for every member), H2 (a
family closed under transport of observables by C^r conjugacies), H3 (window at saturation, or whole sequences) and
Λ = identity, the part of the identified algebra that depends on the system and lag alone is the set of functions of the
C^r-conjugacy class of the lag map. These are unchanged by time rescaling.*
- The suggestion's wording ("conjugacy invariants of the class [of flows] that a time rescaling does not change")
  matches this only locally: below the Nyquist bound, and within a GL(2, Z) branch on a torus.
- The Floquet multiplier belongs to it only under H1 in C¹, not under "smooth observable".
- In a finite family without H2 the algebra is larger. It contains shape parameters (μ), and its κ_g are finite but
  grow without bound as the observable class grows.

## 4. Verdicts

| mapping item | verdict | scope |
|---|---|---|
| 1. ρ = data ↦ reconstruction; fibre = conjugate systems with a compensating observable and time rescaling | **CONFIRMED locally in closed families** (W1, W2a, W3, W4 normal form); **PARTLY** globally and in general | The fibre is larger than "conjugacy + rescaling": it also holds aliasing branches (lag-map conjugacy without flow conjugacy) and, to first order, the system's own flow acting on h. In a non-closed finite family it is smaller (W2b). Over an open state set below saturation (W1, w = 2) it is everything. |
| 2. A_ρ = conjugacy invariants (frequency and period ratios, growth against rotation, Floquet multipliers in the smooth class); κ_g finite on them, infinite off them | **PARTLY** | Locally confirmed: σ/ω (κ 2.25 at θ₀, 1.02 elsewhere), ω₂/ω₁ (2.72), rotation per lag, the period once the lag is fixed (44 and 71). C: through the record, two smooth observables give 7.052 and 7.049 against 7.0589 (§5; window revised after the registered one failed). The κ table for C (47.5, bounded in d) is forced by the chart and is not evidence. Globally refuted: σ/ω takes values 0.0499, 0.0043, 0.0037, … on one fibre; the frequency ratio takes 1.618, 0.618 and 0.162; the Floquet multiplier differs (0.346 against 0.702 per lag) between smooth data with one record (p = 1/3). κ = ∞ also comes from a window below saturation, not only from a delay map that is not one-to-one. That κ_g equals the noise-amplification factor is item A's, not tested here. |
| 3. "Every backward error, not the smallest"; the remainder is the distance from the true system to the admitted set | **CONFIRMED**, as a definitional identity, with two refinements | The remainder at tolerance U is 0.0705, 0.0352 and 0 at U = 0, δ/2 and 2δ. Settled claims have diameter 2κ_gU (0.0249, 0.0589, 0.0507, matching to 3 digits); unsettled ones are set by the box. The §2 remainder with the lag free has infimum 0 in a per-time norm (aliasing, 0.0705 → 0.0011 as τ′ → 31.9); it is 0.0353 in a per-lag norm. The registered prediction that the h- and τ-held backward error is strictly below the classical one failed: it equals it (0.070515). |
| 5. §6 = "resolves nothing at this order" | **PARTLY; the correspondence is loose** | The exact part: "exact backward error fails" is the paper's infinite structured backward error, Θ₀ = ∅ (§2.1, eq:beta). The phrase "resolves nothing at this order; may at a higher order or never" concerns the order of a leak in the information of a noisy record. §6 is a flat, beyond-all-orders leak with no noise and no named direction, so the paper's dichotomy has no slot for it. A longer discard (O2 → O3) makes the record reproducible again, degenerately. That is not the paper's record length, so the two are not compared. |

**Hypotheses under which the suggestion holds** (from §3): H1, delay maps C^r embeddings (C¹ for the Floquet
multiplier); H2, the family closed under transport of observables by the conjugacies; H3, window at saturation; the
record taken as the reconstruction (Λ = identity), or as a law that the set determines (unique ergodicity, full
support); and the statement read **locally** (lag below the Nyquist bound; one GL(2, Z) branch on a torus).

**Bearing on the why.** Here the local views are windows of one world. They add up to one thing, the conjugacy class of
the lag map, exactly when the delay maps are embeddings and the window is long enough. What they do not settle is
discrete and global: which branch of the lag's alias, which labelling of the torus. Those are the places where
"correct as far as it goes" views agree locally and still leave the world undetermined. This is a lens only. Nothing
here touches the cycle-gluing questions of the programme.

**Forcedness.** W1 and W3 are exact algebra, checks of the definitions. W4's C⁰ and p = 1/3 rows are exact by
construction. W2a is the one world run through the real code path. W2b and W4's κ tables use an adaptive integrator on
the real system, but compute ρ from the system, not from records. Nothing here is evidence beyond these families.
Verification is owed: a hostile second read (plan, "After A–D").

## 5. Addendum, registered 2026-12-03 after §2 to §4 and before running: the Floquet multiplier through the record

The W4 κ table (§2.5) is forced: ρ there contains r ln Λ from the monodromy matrix, and the bound |Jv| ≥ r|ΔC|/√(1 + C²)
explains it by hand. So it is withdrawn as evidence that the record identifies C; it is a statement about the chart.
The test that is owed goes through the record. Real `rk4` stepper of `check_limit_cycle_backward_error.py` (loaded by
`ast`); μ = 1; period read from a long cycle record (rotation per lag of the window-2 delay angle); lag τ = period/30;
a transient from (0.5, 0); window-3 delay vectors; the distance of each to the cycle's window-3 delay curve (periodic
spline through the stepper's own cycle); multiplier per period = d(n + 30)/d(n). Two smooth observables, x and
x + 0.5 v + 0.2 x v. Prediction: both give C = −ln(multiplier) within 1% of 7.058933, and within 1% of each other. Prior
0.8. Defeat: the two observables differ by more than 5%.

**Outcome (appended after the run; the registration above is unchanged).** `w4_record_floquet.py`, one run.
- The period read from the record is 6.66328686; the lag is period/30 = 0.22210956. The sampled cycle closes to
  4.7 × 10⁻¹⁰.
- **Registered window (distances 10⁻⁹ to 10⁻¹): failed as an instrument.** The distance to the delay curve has a
  phase-dependent floor of 0.6 to 3 × 10⁻⁹ (the spline and the minimiser's bracket). Ratios at the floor are about 1.
  Medians: C = 0.195 (x) and 0.005 (the other observable). This says nothing about C.
  - A first version of the bracket (±2 steps) had a floor up to 2.4 × 10⁻⁷. It was widened to ±15 steps before the
    numbers below.
- **Revised window, not registered** (d(n + 30) > 3 × 10⁻⁷, 100 times the floor; d(n) < 10⁻²):

| observable | ratios | C, median | C, range |
|---|---|---|---|
| x | 15 | 7.05202 | 7.04269 to 7.05809 |
| x + 0.5 v + 0.2 x v | 13 | 7.04926 | 7.01040 to 7.05694 |

- Against 7.058933 (the system's own value): 0.10% and 0.14% low. The two observables agree to 0.04%. The defeat
  (more than 5% apart) did not occur. The prediction (within 1%) held in the revised window only.
- ⟦HAND, unverified⟧ The residual low bias is probably the nonlinear part of the approach at the larger distances.
- So the record identifies the contraction per period for these two generic smooth observables, as the C¹-embedding
  hypothesis says. The p = 1/3 case of §2.5 is the non-immersive exception.
