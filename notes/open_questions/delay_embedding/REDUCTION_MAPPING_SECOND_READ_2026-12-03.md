reviewed: false

# Reduction mapping: hostile second read (2026-12-03)

Second read of `REDUCTION_MAPPING_SYNTHESIS_2026-12-03.md` (items 1–9) against `REDUCTION_MAPPING_{A,B,C,D}_2026-12-03.md`,
`backward_error_statements.md` (§3, §5, §7) and the paper (`~/Research/Statistics/identification-through-reduction/paper/core.tex`:
Definition 2 / eq. condg, Lemma "the bound", Proposition 2 (prop:target), Proposition 4 (prop:forward), §4.1–4.2).
Machine-drafted. Hand arguments are ⟦HAND⟧. Own scripts, written without reusing A, B or C's code:
`reduction_mapping/second_read/{a_kappa_check.py, b_alias_check.py, c_pair_fisher.py}`. Each final run took under 5 s of wall time.
Peak resident memory, read from `time -l`: 130 MB (`a_kappa_check.py`, 4000 draws), 118 MB (`b_alias_check.py`) and 18 MB
(`c_pair_fisher.py`).
- A first version of `a_kappa_check.py` ran past 120 s and was killed. No output was read from it, and the cause was not
  diagnosed. It used Radau and an 8192 × 2049 complex evaluation matrix (about 270 MB by estimate).
- It was rewritten before any number was taken: DOP853, 4096 phases, 400 harmonics.
- DOP853 at rtol 10⁻¹² is the same integrator and tolerance as A's `vdp_cycle.py`. The code is my own, so the route is
  independent in code and profile method, not in integrator.

## Verdict table

| Item | Claim (short) | Verdict | One line |
|---|---|---|---|
| S1 | Reconstruction is a reduction; fibre = conjugates + compensating observable + rescaling, "plus" the flow acting on h | GAP | The flow's action h ↦ h∘φ_s is itself a conjugacy (φ_s commutes with the lag map), not an addition. Aliasing branches belong in the fibre and are missing from item 1 |
| S2 | Identified algebra = conjugacy invariants, locally, under H1–H3 | GAP | B's theorem is about **lag-map** conjugacy classes, and under H1–H3 it holds **globally**. "Locally" belongs to the translation into flow invariants (σ/ω, ratios). The κ values quoted are chart-dependent |
| S2-H | Hand argument correct; H1–H3 sufficient; each necessary | CONFIRMED (sufficiency, ⟦HAND⟧); necessity CONFIRMED for H1 and H3 by minimal cases; H2 necessary for one direction only | See §2 |
| S3 | κ_g² = Dg(JᵀJ)⁻¹Dgᵀ = least-squares variance; equals the notes' noise-amplification factor | CONFIRMED for the notes' recorded quantity R(s) (reading (a), Euclidean, turns). It holds by definition plus Gauss–Markov | Reproduced: 0.160130 and 0.819987 against A's 0.160131 and 0.819987. Monte Carlo ratio 1.017 and 0.980 (4000 draws) |
| S3-fold | "infinite for the phase at fold points and finite for an invariant there (0.30)" | FALSE | At the fold points κ_ρ = ∞ too. The value 0.30 is at a generic phase (φ = 0.13) at the half-period lag, where the delay map is 2-to-1 but not folded |
| S3-lit | (implicit) R(s) is the literature's (Casdagli et al.) noise amplification | UNDECIDED | Their factor is for a prediction claim (D, from a restatement). The source has not been read |
| S4 | Window = conditions; kernel dimension 3, 2, 1, 1; period never identified | CONFIRMED (forced by counting; not rerun) | These are dim ker J for the reduction θ ↦ one delay vector, with phase in θ. That is not the fibre of the set-valued reduction of B, and the two should not be conflated |
| S5 | Every backward error; settled diameters 2κ_gU | CONFIRMED (definitional; principal branch; diameters not rerun) | Agreement is 0.3% at worst, not "three digits" for ωτ (0.0587 against 0.0589). For neutral true motion, read it with the lag bounded or per-lag: there the per-time remainder with the lag free is 0 (S6) |
| S6 | Global non-identification; remainder per unit time has infimum 0 through aliasing; contradicts §5 list globally | GAP: the claim holds for neutral true motion only (centre, motion on a cycle, torus) | With a damped true system (σ₀ = −0.1) the alias branches stay near √2\|σ₀\| = 0.141, and the infimum is the principal branch's 0.0714, not 0. Item 6's unqualified "infimum zero" needs "for a true system with no growth" |
| S7 | Floquet multiplier not identified in the smooth class without H1; contradiction depends on "inverses in the class" | CONFIRMED; **not a contradiction** | The cube example violates exactly "inverses in the class". Its delay map is one-to-one with inverse u^{1/3}, not C¹ |
| S8 | Lag as resolution: ε² per pair on both sides; ε vs ε² per unit time; zero at τ₀ ≈ 4.5ε² | CONFIRMED by an independent route; GAP in wording | Per-time "order ε for τ ≲ ε" holds at fixed s ≳ 1. At fixed s ≤ 0.1 (B < 1) it holds only once γ ≫ 4.5/s. Item 8 should also name the record (a stream of independent pairs, or the delay sequence) |
| S8-zero | Exact zero at τ₀ (B < 1) | CONFIRMED real, not a parametrisation artefact | It is a fold of (κ, log γ) ↦ (c₀, c_τ). It does depend on the configuration (D_x and u known) |
| S9 | Heun 22-point case: loose fit | CONFIRMED | Add: with noise, a flat mismatch would be an *approximate*-grade leak under eq. betav (a sup, not a power series). The misfit is with §4.2's order-counting, not with §4.1's grades |
| Bearing | Bearing on the why | GAP (mild overclaim) | It should say "conjugacy class of the lag map, given H1–H3". The global failure is underdetermination (a discrete fibre), not failure to glue: nested windows of one record always glue |
| (a) | Remainder with lag free has infimum 0 through aliasing: contradicts the notes? | **Not a contradiction** | §2 leaves the size of Δf "not yet fixed". The result constrains that open choice: per-time with a free lag is degenerate when the true motion is neutral. It undercuts the log's batch-5 lower bound 0.41h², read globally, since a torus is neutral |
| (b) | Ratios of periods and frequencies identified only locally: contradicts the notes? | **Genuine contradiction** of §5 conj. 2's list (its "For continuous conjugacies: ratios of periods and of frequencies"), read globally | Holds under conj. 1's hypothesis: relabelling and aliasing keep the delay map one-to-one with a C^∞ inverse. The frequency ratio is not even a flow-conjugacy invariant (GL(2, Z)). Period ratios fail under lag-map conjugacy at another lag: periods (1, 2) at lag 0.1 and (1, 22) at lag 1.1 give identical rotations (0.1, 0.05) |
| (c) | Floquet multiplier not identified in smooth class: contradicts the notes? | **Not a contradiction** of conj. 1 + 2 as hypothesised | Conj. 2's wording should inherit conj. 1's hypothesis. Conj. 1 should say the hypothesis applies to the *reproducing* observable |

Counts over the 14 claim rows (S1 to Bearing):
- CONFIRMED 7: S2-H, S3, S4, S5, S7, S8-zero, S9.
- GAP 5: S1, S2, S6, S8, Bearing.
- FALSE 1: S3-fold.
- UNDECIDED 1: S3-lit.

The three contradiction rows:
- (a) The claim is reproduced, but it is not a contradiction. It gives a fix to the notes' §2.
- (b) A genuine contradiction.
- (c) The claim is reproduced, but it is not a contradiction. It gives a wording fix to the notes' §5.

## 1. κ_g and the noise-amplification factor (A; synthesis item 3)

**Same quantity, same norm, same parameter set?** ⟦HAND⟧
- The delay notes' factor is R(s) = 1/min_φ |(x′(φ), x′(φ+s))| (`check_conditioning_backward_error.py`; log batch 9). Here x′ is
  the derivative in phase (turns) and the norm is Euclidean on the window-2 vector. The parameter is the phase alone, on the cycle,
  with everything else known. That is A's reading (a).
- Under (a), J is the single column (x′(φ), x′(φ+s))ᵀ and Dg = 1. Definition 2 gives κ_g = sup{|v| : |v|·|J| ≤ 1} = 1/|J|.
  So max_φ κ_g = R(s) by definition. The norm on Θ does not enter κ_g at all (eq. condg uses only the data norm), so the turns/radians
  choice enters only through g's units.
- κ_g² = 1/|J|² is the variance of the linearised least-squares phase under i.i.d. unit noise on each sample (Gauss–Markov; the
  paper's Prop. 4 proof gives κ_g² = Dg(JᵀJ)⁻¹Dgᵀ for full column rank). The batch-9 bound carries √2 (sup-norm change of
  observable → Euclidean change of a 2-vector). That sits in the bound, not in κ.
- So the identity holds for the number the notes recorded. It does not show that this number is Casdagli–Eubank–Farmer–Gibson's
  factor. That factor (per D, from a restatement only) is for the claim "future value", with a noise ball in delay space, and the
  gradient of a prediction map whose extension off the delay manifold is not unique. The notes' sentence "the condition number is
  the known noise-amplification factor" is therefore itself unverified (S3-lit, UNDECIDED).

**Independent rerun** (`a_kappa_check.py`; own cycle by DOP853, phase origin at max x, FFT profile).

| check | mine | A |
|---|---|---|
| period | 6.6632868593 | 6.6632868593 |
| max κ_φ, s = 0.2, w = 2 | 0.160130 | 0.160131 (R = 0.160166 on batch 9's grid) |
| max κ_φ, s = 0.48 | 0.819987 | 0.819987 |
| s = 0.5: min speed | 2.0 × 10⁻¹¹ (κ = ∞ up to rounding) | 1.8 × 10⁻¹³ of max |
| Monte Carlo sd/σ ÷ κ_φ (σ = 10⁻⁴) | 400 draws, seed 7: 0.937 (s = 0.2, φ = 0.3), 1.003 (s = 0.48, φ = 0.1). 4000 draws, seed 11: 1.017, 0.980 | 0.97–1.05 |

The 400-draw 0.937 was 1.8 sampling standard deviations (about 0.035) below 1. With 4000 draws the two points give 1.017 and 0.980,
against a sampling standard deviation of about 0.011.

**Reading (c) at the half period, w = 2, coordinates (φ, μ, ρ)** (κ_g does not depend on the Θ coordinates):

| φ | x′ (turns) | kernel direction | κ_ρ | ⟦HAND⟧ √2/|x′| | κ_φ |
|---|---|---|---|---|---|
| 0.13 | −4.738 | (−0.033, −0.9995, 0) | 0.2985 | 0.2985 | ∞ |
| 0.37 | −17.76 | (−0.053, −0.9986, 0) | 0.0796 | 0.0796 | ∞ |
| 0 (turning point) | 0 | rank 1; kernel holds the ρ direction | ∞ | — | ∞ |

⟦HAND⟧ At ρ = ½, x(φ+½) = −x(φ) for every μ (checked: 8 × 10⁻¹⁴). So the φ and μ columns are both along (1, −1) and the ρ column is
(0, −x′(φ)). Its distance from that line is |x′|/√2. That gives κ_ρ = √2/|x′(φ)|, matched to 4 digits.

**S3-fold is FALSE as written.** The synthesis says κ_g is "infinite for a state claim (the phase) at fold points of the delay map
and finite for an invariant there (lag/period ratio 0.30)". At the fold points (the turning points, x′ = 0) κ_ρ is infinite as well.
The 0.30 is at a generic phase of the half-period lag. There the delay map is 2-to-1, but J has full rank on the (φ, μ, ρ) slice it sees.
**Corrected statement:** at the half-period lag, where the window-2 delay map is 2-to-1, κ_φ = ∞ at every phase under (c), and under (a) at the two fold points.
κ_ρ is finite (√2/|x′(φ)|, e.g. 0.30 at φ = 0.13) except at the fold points, where it is infinite too. So κ_g finite does not
imply one-to-one (A's own conclusion, which the synthesis compressed wrongly).

## 2. The local theorem under H1–H3 (B §3; synthesis item 2)

**The argument.** Step 2 is `record_eq_iff` plus regularity ⟦HAND⟧. With injective sequence maps, equal R_∞ ⟺ a bijection c with
c∘T = T′∘c and h′∘c = h. With H1 at window w (embeddings E, E′ with E(X) = E′(X′)), c = E′⁻¹∘E is a C^r diffeomorphism. That
needs X compact, or E proper, so the image is an embedded submanifold: implicit in "embedding". H3 is a property of the record
(statement §3.2), so it holds at every point of a fibre once it holds at one. It makes R_w determine R_∞: the last sample is a
function F on R_{w−1}, and both systems iterate the same F from the same starting set. Step 3 (⇐) needs nothing more. Step 3 (⇒)
needs H2, and B states it correctly for (f′, τ′), not T′ alone. The transported data (f′, τ′, h∘c⁻¹) have delay map E∘c⁻¹, again
an embedding. **I find no error in the argument.** It is set-theoretic: it does not use Proposition 2's local form or constant rank.

**GAP in how the synthesis states it.** Under H1–H3 + H2 the conclusion holds **globally**, and it is about the C^r-conjugacy class
of the **lag map** (jointly system and lag). "Locally" enters only when lag-map invariants are translated into flow invariants (σ/ω,
frequency and period ratios), which agree only below the alias and within one GL(2, Z) branch. Fix for synthesis item 2: "Under
H1–H3 (and H2 for the converse), the system-and-lag part of the identified algebra is exactly the functions of the C^r-conjugacy
class of the lag map. Flow invariants such as σ/ω and frequency ratios belong to it only locally."

**Is each hypothesis necessary?** Smallest cases, exact:
- **H3 fails → conclusion fails.** Take x′ = ax on ℝ, observable x, window 1. H1 holds (h is an embedding). H3 fails (one sample, not
  determined). R_1 = ℝ for every a, so aτ is not identified, though it is a C¹-conjugacy invariant of x ↦ e^{aτ}x. B's W1 at w = 2
  is the planar case (rank J = 0).
- **H1 fails (r ≥ 1) → conclusion fails.** Take x ↦ λx observed through x, and y ↦ λ^{1/3}y observed through y³. Both are smooth,
  and H3 holds (the record is the line y₁ = λy₀). Records equal to 2.2 × 10⁻¹⁶ (`b_alias_check.py` (5); multipliers 0.0416 against
  0.3465). The second delay map is injective, but its inverse u ↦ u^{1/3} is not C¹. So the C¹ invariant λ is not identified. At
  r = 0, H1 (topological embedding) holds for both, and the conclusion holds, since λ is not a C⁰ invariant.
- **H2 fails → only the converse fails.** (⇐) never uses H2. Without H2 the algebra is larger: non-invariants get identified. B's
  W2b (μ identified at d ≤ 2) is the computed case. ⟦HAND⟧ Smallest: the circle flow φ̇ = 1 + β sin φ with the observable fixed at
  cos φ. Every member is conjugate to a uniform rotation, but β changes the waveform of the fixed observable, so β is identified in
  that family.

**Condition numbers quoted in item 2** (σ/ω 2.25, frequency ratio 2.72, rotation per lag 1–2.65, period 44–71). Each depends on the
data norm, and in W2b, W3 and W4 the "record" is a chart computed from the parameters (B §2, departures). Only finite against
infinite is chart-free. These numbers should carry that label.

## 3. The three contradictions

**(a) Remainder with the lag free has infimum 0. Not a contradiction.**
- Reproduced (`b_alias_check.py` (1), (2)): growth per lag 0.024876 and rotation 0.498343. On the branches ωτ′ = ±0.49834 + 2πk
  (ω′ = 1) I get σ/ω = 0.049917, 0.004300, 0.003668, 0.002061, 0.001904, 0.001356, 0.001286, all matching B. Records agree with the
  Euler record to 1.5 × 10⁻¹⁴ or better. The odd branches need a reflection, which is a linear conjugacy. |A′ − J|_F = √2σ′ =
  0.0706, 0.0061, 0.0052, …, 0.0018, matching B's 0.0052 at τ′ = 6.78 and 0.0019 at 18.35.
- **Scope: neutral true motion only.**
  - When the true system has no growth (a centre, motion on a cycle, a torus), the mechanism is the free lag, not a special branch.
    For any rotation vector, choosing integers k_i gives a per-time change δ_i = (α_i − ω_iτ′ + 2πk_i)/τ′ with |δ_i| ≤ π/τ′.
    Two frequencies: 0.30, 0.019, 0.0029 at τ′ = 10, 100, 1000 ((3)).
  - With growth it fails. Growth per lag is the same on every branch, so σ′ = growth/τ′ → 0 at long lags. A true σ₀ ≠ 0 then
    leaves a floor √2|σ₀|.
  - Check (7): true A = −0.1 I + J through its own Euler lag map, τ′ optimised per branch. The principal branch gives 0.0714. The
    branches k = 1 … 5 give 0.135 to 0.140, rising towards 0.1414.
  - So the per-time remainder with the lag free has infimum 0 exactly when the true motion is neutral. The Euler-oscillator case and
    the notes' cycle and torus cases are of that kind, and a damped true system is not. Synthesis item 6 should carry this scope.
- **Per time or per lag in the notes?** §2 sets size of Δf ≤ εa and states "Not yet fixed. The size of a change of system (a norm
  of Δf on a neighbourhood of the motion)". The worked Euler case reports a per-time growth rate (0.0498). So the notes lean per-time
  but fix nothing. The result contradicts no sentence of §2. It shows that a per-time size with c unrestricted makes the remainder 0
  whenever the true motion is neutral (centre, cycle, torus). Fix for §2: measure Δf per lag (B's N2 = 0.0353 here), or keep a
  finite lag tolerance c.
- **What it does undercut.** The log's batch 5 treats 0.41 h² (the ratio shift) as forcing a positive remainder. That holds only
  locally in the lag. §5's case sentence "no change of observable or lag repairs it" survives in its exact form ⟦HAND⟧: with the
  system held, exact repair needs (ω₁τ′, ω₂τ′) ≡ Mα mod 2π, a coincidence that generically fails. It is approximately repairable
  to any accuracy.

**(b) Period and frequency ratios identified only locally. Genuine contradiction** with §5 conjecture 2's list ("For continuous
conjugacies: ratios of periods and of frequencies, and growth as against rotation"). The list is offered as quantities that "must
agree … when the remainder is zero", which is a global condition.
- **Conj. 1's hypothesis is met** on both sides of each example ⟦HAND⟧, so the hypothesis does not rescue the list.
  - Relabelling: the relabelled data's delay map is the original one composed with a linear torus automorphism, so it is one-to-one
    with C^∞ inverse whenever the original's is.
  - Aliasing (fixed lag, ω₁ ↦ ω₁ + 2π/τ): the lag map, the observable and so the delay map are identical.
  - Two cycles: each delay map embeds its cycle once the window is ≥ 3 for a generic observable (not checked here).
- **Frequencies.** The ratio is not a flow-conjugacy invariant at all. (ω₁, ω₂) through cos φ₁ + cos φ₂ and (ω₁, ω₂ − ω₁)
  through cos ψ₁ + cos(ψ₁ + ψ₂) give records equal to 2.8 × 10⁻¹⁴ (forced by a trigonometric identity, so this checks arithmetic
  only). The ratios are 1.618034 and 0.618034. Aliasing at τ = 0.7 gives 0.162193, with records equal to 1.2 × 10⁻¹¹. The invariant
  is the rotation vector up to GL(2, Z) and scale (standard). The notes' list is wrong even for flows here.
- **Periods.** Ratios of periods of closed orbits *are* flow-conjugacy invariants. But conj. 1 equates zero remainder with
  conjugacy of the *lag map* to the true flow's map at *some* lag, and lag-map rotations are periods mod 1. Explicit case
  (`b_alias_check.py` (6)): periods (1, 2) at lag 0.1 and periods (1, 22) at lag 1.1 both give lag-map rotations (0.1, 0.05). The
  ratios are 2 and 22. B only asserted this ("touched by aliasing"); the example settles it.
- **Corrected statement.** In conj. 2, replace the flow invariants by lag-map invariants (with the lag). Ratios of periods and
  frequencies qualify only locally: lag below the alias of the shortest period, and one GL(2, Z) branch on a torus. The local
  lower bound (conj. 2's second sentence) is unaffected.

**(c) Floquet multiplier not identified in the smooth class. Not a contradiction** of the notes as hypothesised.
- Conj. 1's hypothesis: "the delay maps of both the computed and the true system are one-to-one, with inverses in the class". In
  B's p = 1/3 case and in my 1-D version (§2), the non-immersive delay map is one-to-one. Its inverse (u ↦ u^{1/3}) is continuous,
  not C¹. It violates exactly "inverses in the class" for the C¹ class, and nothing else.
- **Two wording gaps in the notes.**
  - Conj. 2 does not restate conj. 1's hypothesis. It should, since it rests on conj. 1.
  - Conj. 1 says "the true system" without saying through which observable. The remainder ranges over all observables in the
    class, so the hypothesis must be imposed on the reproducing observable, i.e. on the admissible changes. Otherwise a non-immersive
    smooth observable gives zero remainder with only a C⁰ conjugacy. In the 1-D case this happens whenever the computed contraction
    is an odd integer power of the true one.
- Synthesis item 7's hedge is accurate. The answer to its open question is "no contradiction". B's own label ("contradicts
  conjecture 2 as worded") is right only about the missing restatement.

## 4. The lag result (C; synthesis item 8)

**Independent route** (`c_pair_fisher.py`). Stationary covariance from the Lyapunov equation as a linear system. c_τ from mpmath's
expm(Fτ)Σ (no two-exponential split). Gaussian Fisher on (x₀, x_τ) in raw coordinates. Derivatives by central differences at 60
digits. κ = D_x = u = 1, D_x and u known, κ free, target log γ.

| B | γ | γ²L⊥ per pair: s = 0.1 | s = 1 | s = 10 | τ = 0.5 | per time γL⊥/τ: s = 1 | τ = 0.5 |
|---|---|---|---|---|---|---|---|
| 0 | 40 | 2.73e−8 | 0.01547 | 0.9466 | 0.9712 | 0.01547 | 4.86e−2 |
| 0 | 320 | 3.67e−6 | 0.02062 | 1.2304 | 1.2190 | 0.02062 | 7.62e−3 |
| 0 | 2560 | 4.85e−6 | 0.02137 | 1.2738 | 1.2516 | 0.02137 | 9.78e−4 |
| 1 | 40 | 1.2572e−6 | 0.005336 | 0.2640 | 0.2688 | 0.005336 | 1.34e−2 |
| 1 | 320 | 1.2573e−6 | 0.005366 | 0.3120 | 0.3086 | 0.005366 | 1.93e−3 |
| 1 | 2560 | 1.2573e−6 | 0.005370 | 0.3190 | 0.3134 | 0.005370 | 2.45e−4 |

- **"ε² per pair on both sides": CONFIRMED.**
  - Below τ ~ ε (s = 0.1), γ²L⊥ is flat in γ for B = 1 (1.2572e−6 to 1.2573e−6). For B = 0 it settles only by γ ≈ 2560
    (3.7e−6 → 4.8e−6), because of the zero at τ₀.
  - At the crossover (s = 1) and above it (s = 10, τ = 0.5) γ²L⊥ settles to a constant for both B. My values match C's (B = 1, s = 0.1: 1.257e−6 against C's 1.257e−6; B = 0, γ = 320, s = 1: 0.0206 against C's 0.020–0.021).
- **"ε vs ε² per unit time": CONFIRMED.** At fixed s, γL⊥/τ = γ²L⊥/s tends to a constant: order ε. At fixed τ = 0.5 it falls by
  7.8× and 8.0× per 8× in γ: order ε².
- **GAP.** At s = 0.1 with B = 0 the per-time column (2.7e−7, 3.7e−5, 4.8e−5) reaches order ε only by γ ≈ 2560. The synthesis's
  "order ε for τ ≲ ε" needs "for γ ≫ 4.5/s when B < 1". It also needs the record named: C's per-time pair figure is a bookkeeping
  stream of independent pairs, while the delay sequence is a different record with the same order (C, Whittle).
- **Zero at τ₀: real.** γ²τ₀ = 4.3109, 4.4755, 4.4975 (B = 0; γ = 40, 320, 3200) and 2.8207, 2.9767, 2.9977 (B = 0.5), matching C.
  At τ₀, L⊥/L = 10⁻⁴²–10⁻⁴⁹ (rounding at 60 digits). At 1.01τ₀ it is 10⁻⁹–10⁻¹⁷, a sharp but simple zero. The Jacobian determinant
  of (κ, log γ) ↦ (c₀, c_τ) changes sign there, so it is a fold of a 2 → 2 map.
- **Not a parametrisation artefact.** Efficient information about a scalar target is unchanged by any smooth reparametrisation of
  the nuisance and by rescaling the target, and a sign change of a Jacobian determinant is invariant under diffeomorphisms of Θ.
  ⟦HAND⟧ At a generic fold the map is locally 2-to-1, so log γ is not locally identified at τ₀ even beyond first order. The zero does
  depend on the configuration: it needs D_x and u known and κ free. It is one lag of measure zero and changes no order claim.

## 5. Item 9 (Heun case ↔ grades)

"Loose fit" is the right call. "Exact backward error fails" is Θ₀ = ∅ in eq. beta (exact). There is no smooth ρ near a tongue (the
record jumps at tongue edges), so the paper's standing assumption (ρ smooth) and eq. factor's "first derivatives O(ε)" both fail
there.
- One refinement ⟦HAND⟧. The misfit is with §4.2's order-counting ("resolves nothing at this order; may at a higher order or never"),
  not with §4.1's grades.
- Eq. betav grades by a supremum, not a power series. A flat mismatch of size e^{−c/h} would grade *approximate* once it is below
  U and *none* above it, and a long noisy record would resolve it at a rate ∝ e^{−2c/h}.
- So in the noisy reading the case is "not at any finite order, but not never". The paper has no phrase for that; its grades handle
  it.

## 6. The bearing paragraph

Mild overclaim (GAP).
1. "Locally they add up: the windows determine the conjugacy class" needs "of the lag map, when the delay maps are embeddings and
   the window is saturated (H1–H3)".
2. The global failure is underdetermination (aliasing flows give one record: a discrete fibre), not a failure to glue. Windows
   of one record are nested projections and always glue. So this bears on the why's "add up to *one* world" (uniqueness), not on
   whether local views are jointly consistent. The torus relabelling is not "distinct worlds": the two flows are C^∞-conjugate,
   one world described twice. The paragraph correctly names only aliasing, and should keep it that way.
3. "The paper's local/global split appearing in dynamics" is fair: Definition "identification on a set" (global) against local
   identification. Lens only, as stated.

## 7. Items not separately re-derived

- S4 kernel dimensions are forced by counting ⟦HAND⟧. Window w gives w equations in the effective unknowns (φ, μ, cτ/T), so dim ker J
  = 4 − min(w, 3) at generic phases. I did not rerun A's singular-phase scans at w = 3, 4.
- S5 diameters were not recomputed. They are first-order, and the 0.3% agreement is what first order predicts at U = δ/2.
- Prior art (D) was not checked. Every owner in it is snippet-level or restated, and the S3-lit question rests on reading Casdagli
  et al. 1991.

## Bearing on the why

Checked, the reduction reading stands with two corrections. What windows fix is the conjugacy class of the lag map, under
embedding and saturation, exactly and globally. What they do not fix is discrete: which alias of the flow lies behind the lag map.
That is non-uniqueness of the world behind consistent views, not inconsistency among views. One sentence of the delay notes is
genuinely wrong: conj. 2's list of ratios, read globally. The Floquet worry is a wording gap. The per-time remainder is an
open choice: for neutral motion it degenerates with the lag free, and this read says how to close it.
