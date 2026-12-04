reviewed: false

# Reduction mapping, item A: condition numbers on Van der Pol (2026-12-03)

Work item A of `PLAN_reduction_mapping_2026-12-03.md`. Machine-drafted. Hand arguments are ⟦HAND⟧ and unverified
unless a check is named. Scripts: `reduction_mapping/A/`.

## 1. Pre-registration (written 2026-12-03 before any run)

**The case.** Van der Pol, x'' = μ(1 − x²)x' − x, μ = 1, observed through x, as in batch 9 of
`backward_error_explication_log.md`. Phase φ is measured in turns (one period = 1). The lag s is in turns too. The
fourteen lags of batch 9 are s = 0.05, 0.1, 0.2, 0.3, 0.4, 0.45, 0.48, 0.52, 0.55, 0.6, 0.7, 0.8, 0.9, 0.95. The
fifteenth, 0.5, is the half period.

**The recorded factor** (batch 9, `check_conditioning_backward_error.py`): R(s) = 1 / min over φ of
|(x'(φ), x'(φ + s))|, Euclidean norm, x' the derivative in phase (turns). The log prints it at 0.05, 0.1, 0.2, 0.3,
0.4, 0.48 to two figures; the full column is to be taken from a rerun of that script, unchanged.

**J and the parameters.** The binding function is the delay map: parameters ↦ delay vector D_w = (y₀, …, y_{w−1}),
y_k the observed value k lags later. J is its Jacobian (w rows). Norm on delay vectors: Euclidean, no weights (no
noise; the paper's "norm chosen and stated"). Three parameter sets:
- **(a) phase.** θ = φ, the state as a point of the cycle. J_w(φ) = (x'(φ), x'(φ+s), …, x'(φ+(w−1)s))ᵀ, one column.
- **(b) planar state.** θ = (x₀, v₀) ∈ ℝ², near the cycle. J_w rows: first row of the flow's derivative Φ(kτ) along
  the cycle, k = 0..w−1 (variational equation). Phase is then the asymptotic phase; Dg is its gradient (the phase
  response curve, from the adjoint equation).
- **(c) phase, system parameter, lag, clock.** θ = (φ, μ, τ, c): the system ẋ = c·f_μ(x) observed at lag τ (absolute
  time). Phase origin: the maximum of x (v = 0, x > 0). D_w depends on (c, τ) only through ρ = cτ/T(μ), so
  (0, 0, τ, −c) is in ker J at every window: the time rescaling with compensating lag.

**Claims g.**
- g = φ (phase). Under (c) its meaning depends on the phase origin chosen for each μ (stated above).
- g = ρ = lag/period = cτ/T(μ): the rotation number of the lag map on the cycle. A conjugacy invariant that a time
  rescaling with compensating lag does not change.
- Contrast claim (not an invariant): the absolute period T(μ)/c. Amplitude is not used as an invariant: it depends
  on the observable (statements §5 does not list it).

**Forced in advance (⟦HAND⟧), so not evidence.**
- F1. Under (a), Dg = 1 and J is one nonzero column, so κ_g(φ) = sup{|v| : |v|·‖J‖ ≤ 1} = 1/‖J_w(φ)‖. Then
  max over φ of κ_g at w = 2 *is* R(s) by definition. The match in (a) tests only the numerics.
- F2. For every w, lags s and 1 − s give the same max (reindex ψ = φ − (w−1)s reverses the vector). Since
  x(φ + ½) = −x(φ) (logged to 5 × 10⁻¹⁴), lags s and s + ½ give the same max too (alternating signs). So the
  fourteen lags are four independent values: {0.05, 0.45, 0.55, 0.95}, {0.1, 0.4, 0.6, 0.9}, {0.2, 0.3, 0.7, 0.8},
  {0.48, 0.52}.
- F3. Adding rows to J can only shrink {v : ‖Jv‖ ≤ 1}: κ_g at window w + 1 ≤ κ_g at window w, and
  ker J_{w+1} ⊆ ker J_w, for every parameter set and claim.
- F4. (b) restricted to the cycle's tangent is (a), so κ_φ(b) ≥ κ_φ(a) pointwise, with equality iff the maximiser
  (JᵀJ)⁻¹Dgᵀ is along the cycle.
- F5. At s = ½ the delay vector is (x, −x, x, …): J_w(φ) = x'(φ)(1, −1, 1, …) vanishes where x' = 0, at every w.

**Predictions.**
- P1 (the plan's prediction, (a), w = 2). max_φ κ_g equals R(s) at each of the fourteen lags. Tolerance: relative
  difference ≤ 1% between my route (exact lag, derivative from v = dx/dt on an independently integrated orbit) and
  the rerun of batch 9; ≤ 0.1% when I also round the lag to the 4096 grid and use its finite difference. Prior 0.95.
- P2 (half period). At a root φ* of x', ‖J_2(φ*)‖ ≤ 10⁻⁶ × max_φ ‖J_2‖, so κ_g(φ*) = ∞ by Lemma 1 (Dg = 1 ≠ 0 on
  ker J = ℝ). Same for w = 3. Prior 0.95.
- P3 (window 3, (a)). max κ_g at w = 3 is below its w = 2 value at all fourteen lags, finite there, infinite at ½.
  Prior 0.9 (strictness is the only part not forced).
- P4 ((b)). κ_φ(b) > κ_φ(a) at every lag (strict): prior 0.8. At w = 2, J_b is singular at some phase for at least
  one of the fourteen lags (so the max of κ_φ(b) is infinite there): prior 0.5. At w = 3 the max is finite at all
  fourteen lags: prior 0.6.
- P5 ((c)). dim ker J = 3, 2, 1, 1 at w = 1, 2, 3, 4 at a generic phase. κ_ρ and κ_φ infinite at w = 1, 2 and finite
  at a generic phase for w ≥ 3; κ_period infinite at every window. At w = 3 the 3 × 3 effective Jacobian is singular
  at some phase (max over phase infinite) for at least one lag: prior 0.6; at w = 4, finite max at all fourteen lags:
  prior 0.7.
- P6 (fibres, item 3). Two fibres are reported separately. (i) Phase fibre: the set of phases sharing a delay vector.
  At w = 1 it has two points (except at the two turning points). At w = 2 it is one point at every lag except ½
  (no transverse self-crossing of the window-2 curve): prior 0.7. At ½ it has two points at every w. (ii) ker J under
  (a): zero except at the turning-point phases where it is all of ℝ; under (c) as in P5. Saturation, tested by the
  statements' own condition (the last sample of the window-(w+1) vector is a function of the first w): holds from
  w = 2 at every lag except ½ (prior 0.7); at ½ it holds already at w = 1, with a two-point fibre that never
  shrinks, so saturation is not one-to-one (prior 0.9).

**Expected differences that are not mismatches.** The log's bound is κ × √2 × (sup-norm change of observable); √w
converts a sup-norm change of each sample to a Euclidean change of the w-vector. The paper's bound (eq. forwardg)
is 2κ_g·u: the 2 is a diameter (two models both within u) against batch 9's distance of one model from the truth.
Both factors sit in the bound, not in κ.

**Defeat conditions.**
- The plan's: a mismatch between max κ_g (a, w = 2) and R(s) beyond the tolerance of P1 at any lag, or κ_g finite at
  half a period with window 2 (‖J_2‖ at the root of x' above the P2 threshold).
- For "the noise-amplification factor *is* κ_g": a parameter set that the delay-reconstruction setting forces on us,
  other than (a), under which κ_φ differs from R(s). If (b) or (c) is the right setting, P1's identity holds only for
  the restricted reading (a) and the verdict is PARTLY.
- For item 3: a lag (≠ ½) at which the window-2 phase fibre has two points, or at which the saturation condition fails
  at w = 2 but holds at a larger w; or a phase fibre that grows with w (would contradict F3's set analogue).

**Addendum, 2026-12-03, still before any run** (on a note relayed from item D's scout). The scout expects κ_g to be
infinite where the delay map is not one-to-one only for state-valued claims (the phase); for an invariant, Dg may
vanish on ker J. Tested explicitly at s = ½, w = 2, for both claims:
- P7. Under (c) at s = ½, w = 2, at a turning point φ* (x'(φ*) = 0): the φ-column x'(φ*)(1, −1) and the lag column
  (0, k·x'(φ*+½))/… both vanish, so a pure change of lag is in ker J while it changes ρ. κ_ρ(φ*) = ∞ and κ_φ(φ*) = ∞.
  Forced (F5 extended), ⟦HAND⟧. At a generic phase at s = ½, w = 2: dim ker J = 2 as at every lag, κ_ρ = ∞, so at
  w = 2 under (c) the half period is not special for ρ. At s = ½, w = 3, generic phase: ker J = the rescaling
  direction only, so κ_φ and κ_ρ are *finite* pointwise there although the delay map identifies two phases
  globally (prior 0.6). This would show κ_g is local: finite κ_g does not imply one-to-one.
- P8 (secondary, a different statistic, labelled as such). Read the reconstruction as a *set* S(ρ) (μ fixed, so
  the claim is ρ alone). Expected ⟦HAND⟧: S(½ + δ) and S(½ − δ) agree to first order in δ (substitute the other
  phase on the same level of x), so the sign of ρ − ½ is invisible to first order and the set-level κ_ρ is infinite
  (no linear J) at s = ½: prior 0.7. At a generic lag the Hausdorff distance between S(s + δ) and S(s − δ) is of
  order δ. Defeat: a distance of order δ at s = ½.
- On Casdagli–Eubank–Farmer–Gibson (1991, not held here; the scout reports their factor as the squared norm of the
  gradient of the prediction map in the linear limit). ⟦HAND⟧, not checked against the source: with i.i.d. noise of
  equal size on each sample, the least-squares (minimum-norm) gradient of the map from a delay vector to the claim
  has squared norm Dg (JᵀJ)⁻¹ Dgᵀ = κ_g². If so, their factor is κ_g squared, Euclidean norm on delay vectors; the
  recorded R(s) is unsquared and takes the worst phase. To be confirmed against the source by item D, not here.

## 2. Results (2026-12-03)

Scripts and outputs in `reduction_mapping/A/`: `vdp_cycle.py` (cycle by scipy DOP853, tolerance 10⁻¹²; x' from
v, not finite differences; lags applied spectrally, exactly), `kappa_phase.py`, `kappa_params.py`, `check_w4.py`,
`fibres.py`, `noise_mc.py`, `batch9_full_digits.py`; each `*_output.txt` beside it. Batch 9's script was rerun
unchanged (`batch9_rerun_output.txt`). Its printout has three decimals, finer than P1's tolerance; full digits come
from `batch9_full_digits.py`, which runs batch 9's own helper functions and its condition-number lines verbatim.
Cycle: period 6.6632868593 (batch 9's profile gives the same to 10 digits), amplitude 2.00862,
|x(φ+½) + x(φ)| ≤ 2 × 10⁻¹³ of the amplitude. Compute: every run under 2 minutes. Every run is under 250 MB as now
written. The first run of `fibres.py` peaked at 600 MB, over the 300 MB cap. Its chunks were then shrunk; the rerun
took 247 MB and gave identical output.

### 2.1 Phase, parameter set (a): P1, P2, P3

max over φ of κ_g = 1/‖J_w(φ)‖ (phase in turns, Euclidean norm on delay vectors):

| lag class (F2) | R(s), batch 9, full digits | κ_g, w = 2, exact route | rel. diff | batch-9 route on my cycle | rel. diff | κ_g, w = 3 |
|---|---|---|---|---|---|---|
| 0.05, 0.45, 0.55, 0.95 | 0.378162 | 0.378426 | 0.07% | 0.3782 | 0.001% | 0.2141 |
| 0.1, 0.4, 0.6, 0.9 | 0.248436 | 0.248565 | 0.05% | 0.2484 | 0.000% | 0.1372 |
| 0.2, 0.3, 0.7, 0.8 | 0.160166 | 0.160131 | 0.02% | 0.1602 | 0.000% | 0.0914 |
| 0.48, 0.52 | 0.819212 | 0.819987 | 0.09% | 0.8192 | 0.003% | 0.4255 |

- Every one of the fourteen lags falls in one of the four classes F2 predicted, to all printed digits, in both
  batch 9's output and mine.
- **P1: CONFIRMED.** The largest difference is 0.095% between the exact route and R. That is under the 1% tolerance.
  It is the error of batch 9's finite difference on a 4096-point grid. On my cycle, the batch-9 route (rounded lag,
  `np.gradient`) agrees with R to 0.003%, under the 0.1% tolerance. By F1 the match is forced, so this tests the
  numerics only.
- **P2: CONFIRMED.** x' has a root at φ = 0: it changes sign between φ = ±10⁻³, and at the root v = 2.8 × 10⁻¹⁶. It
  has a second root at φ = ½. At both roots, for w = 2 and w = 3, ‖J_w(φ*)‖ / max ‖J_w‖ = 1.8 × 10⁻¹³ and 1.5 × 10⁻¹³
  (the threshold was 10⁻⁶). So by Lemma 1 κ_g = ∞ there. Batch 9's 86 was its grid, as the log already corrected.
- **P3: CONFIRMED.** κ_g at w = 3 is 0.52 to 0.57 times its w = 2 value at all fourteen lags. It is finite there and
  infinite at ½ (P2).
- **Independent route (item 4).** `noise_mc.py` adds i.i.d. noise of standard deviation 10⁻⁴ to each sample of the
  delay vector. It then reads the phase back by nonlinear least squares onto the true curve, with 400 draws at each
  of 12 points (lags 0.2 and 0.48, w = 2 and 3, three phases). In every case, sd(phase error)/σ ÷ κ_g(φ) lies
  between 0.968 and 1.050; the sampling standard deviation of this ratio is 0.035. So κ_g(φ) is the noise
  amplification of the phase read at that phase, and R(s) is its worst phase.

### 2.2 Planar state, parameter set (b): P4

The claim is the asymptotic phase. Dg is the phase response curve: Z(0) is the left eigenvector of the monodromy
(eigenvalues 1 and 8.6 × 10⁻⁴), with Z·f·T = 1 to 7 × 10⁻¹². The consistency check J_b·(T f) = J_a holds to
3 × 10⁻¹¹.

| lag | w = 2: max κ_b (2048-phase grid) | det J_b sign changes | κ_a (= R) | w = 3: max κ_b | w = 4: max κ_b |
|---|---|---|---|---|---|
| 0.05 | 0.389 | 0 | 0.378 | 0.214 | 0.152 |
| 0.1 | 0.251 | 0 | 0.249 | 0.151 | 0.105 |
| 0.2 | 0.199 | 0 | 0.160 | 0.098 | 0.087 |
| 0.3 | 0.366 | 0 | 0.160 | 0.154 | 0.084 |
| 0.4 | ∞ (grid 785) | 4 | 0.249 | 0.402 | 0.175 |
| 0.45 | ∞ (89) | 4 | 0.378 | 0.416 | 0.226 |
| 0.48 | ∞ (55) | 4 | 0.820 | 0.873 | 0.443 |
| 0.5 | ∞ | 4 | ∞ | ∞ | ∞ |
| 0.52 | ∞ (1831) | 4 | 0.820 | 0.845 | 0.434 |
| 0.55 | ∞ (50) | 4 | 0.378 | 0.385 | 0.216 |
| 0.6 | ∞ (133) | 4 | 0.249 | 0.287 | 0.205 |
| 0.7 | ∞ (471) | 4 | 0.160 | 0.175 | 0.091 |
| 0.8 | ∞ (50) | 4 | 0.160 | 0.160 | 0.091 |
| 0.9 | ∞ (97) | 4 | 0.249 | 0.250 | 0.173 |
| 0.95 | ∞ (50) | 4 | 0.378 | 0.379 | 0.214 |

"∞ (grid N)": det J_b changes sign along the cycle, so J_b is singular at some phase. The grid maximum is the finite
value seen next to that zero.

- **P4: CONFIRMED in all three parts.**
  - κ_b ≥ κ_a at every grid phase, lag and window (F4), and the maximum is strictly larger at every lag.
  - At w = 2, J_b is singular at some phase for every lag from 0.4 up: 10 of the 14.
  - At w = 3 the grid maximum is finite (at most 0.87) at all fourteen. This window was not refined.
- At lag 0.2, w = 2, the median of κ_b/κ_a over phase is 1.19; at 0.48 it is 1.55.
- F2's symmetry fails here (0.2 ≠ 0.8). The off-cycle contraction has no time reversal.

### 2.3 Phase, system parameter, lag and clock, parameter set (c): P5, P7

At every lag other than ½ (all 1024 sampled phases):

| w | dim ker J | κ_φ | κ_ρ | κ_period |
|---|---|---|---|---|
| 1 | 3 | ∞ | ∞ | ∞ |
| 2 | 2 | ∞ | ∞ | ∞ |
| 3 | 1 (the time rescaling) | finite pointwise; ∞ at isolated phases | finite pointwise; ∞ at isolated phases | ∞ |
| 4 | 1 (the time rescaling) | finite, max 0.77 to 113 | finite, max 0.75 to 18 | ∞ |

- At w = 3, det of the effective 3 × 3 Jacobian (φ, μ, τ) changes sign 6 or 10 times around the cycle at every lag.
  Its smallest singular value, minimised over phase, keeps falling under 8× grid refinement (for example 1.4 × 10⁻⁴
  → 2.2 × 10⁻⁵ at 0.1). So at every lag there are phases where it is singular.
- At w = 4 that minimum does not move under refinement. It is 6.9 × 10⁻³ to 3.7 × 10⁻² at most lags, and 4.4 × 10⁻⁴
  at 0.48 and 0.52, against σ₁ ≈ 28 to 38.
- **P5: CONFIRMED.** Kernel dimensions are 3, 2, 1, 1. κ_period = ∞ at every window: forced, since the period
  changes along the time rescaling. At w = 3 the maximum over phase is infinite at all fourteen lags. At w = 4 it
  is finite at all fourteen.
- **At ½** the kernel dimensions are 3, 2, 2, 2. κ_φ = ∞ at every phase and every window.
  - ⟦HAND⟧ At ρ = ½ the delay vector is (u, −u, u, …) with u = x_μ(φ). Phase and μ enter only through the one
    number u, so a change of μ is undone by a change of phase.
  - κ_ρ is finite at 99.8% of phases at every window: 0.30, 0.15, 0.094 at φ = 0.13 for w = 2, 3, 4. It is infinite
    at the turning points, where the lag column (0, −x'(φ*), …) vanishes.
- **P7: REFUTED in two of its three parts.**
  - Confirmed: at the turning point both κ are ∞.
  - Refuted: I predicted κ_ρ = ∞ at a generic phase at ½, w = 2. It is finite (0.30).
  - Refuted: I predicted κ_φ finite at ½, w = 3. It is infinite, by the confounding above.
  - The scout's expectation holds. At half a period with window 2, the state-valued claim has κ = ∞ and the invariant
    ρ has finite κ at almost every phase.
  - ⟦HAND⟧ Why. At ρ = ½ the φ and μ columns both lie along (1, −1, …), the direction of the segment. A change of ρ
    moves the vector off the segment, by (0, −x'(φ)) at w = 2. So ker J lies inside {dρ = 0}.
  - At w = 2 the half period is therefore *better* for ρ than any generic lag, where κ_ρ = ∞ (2 equations, 3
    unknowns).

### 2.4 Fibres and saturation (item 3): P6, P8

**Phase fibre.** For each pair of phases at least 0.05 turn apart, take the distance between their delay vectors;
the table gives the smallest such distance, ÷ amplitude (2048 phases). Zero means a second phase in the fibre.

| lag class | w = 1 | w = 2 | w = 3 | w = 4 | window-2 self-crossings |
|---|---|---|---|---|---|
| 0.05 class | 2 × 10⁻⁸ | 0.066 | 0.118 | 0.169 | 0 |
| 0.1 class | 2 × 10⁻⁸ | 0.102 | 0.184 | 0.310 | 0 |
| 0.2 class | 2 × 10⁻⁸ | 0.158 | 0.278 | 0.310 | 0 |
| 0.48, 0.52 | 2 × 10⁻⁸ | 0.031 | 0.059 | 0.089 | 0 |
| 0.5 | 2 × 10⁻⁸ | 3 × 10⁻⁸ | 4 × 10⁻⁸ | 4 × 10⁻⁸ | (17: the segment overlaps itself) |

- The phase fibre has two points at w = 1 at every lag.
- At w = 2 it has one point at every lag except ½. No window-2 curve crosses itself, so no lag here is "not
  one-to-one with κ finite". The separation grows with w.
- At ½ the fibre has two points at every window.
- ker J under (a): {0} at every phase for w ≥ 2 and lag ≠ ½. At w = 1, and at ½ for every w, it is all of ℝ at the
  two turning points.
- ker J under (c): §2.3.

**Saturation (statements §3.2, the statement's own condition).** For pairs whose first w samples lie within η of
each other, take the largest difference of the next sample (÷ amplitude), for η = 0.04, 0.02, 0.01, 0.005 times the
amplitude.
- At w = 1, at every lag except ½, it stays at 0.27 to 1.98 as η → 0: not a function.
- At w = 2 and 3, at every lag, it halves with η (for example 0.060 → 0.0074 at 0.05): a function.
- At ½ it is a function from w = 1, where the next sample is exactly −y₀ and the spread equals η.

**P6: CONFIRMED.** At every lag except ½, saturation begins at w = 2: the window-3 record determines every longer
one, and the phase fibre is already a single point at w = 2. At ½, saturation begins at w = 1 with a two-point fibre
that never shrinks. So saturation is not one-to-one. The fibre stops changing; it need not stop at a point.
Under (c), ker J stops shrinking at w = 3 at the time-rescaling direction. At ½ it stops at w = 2 with an extra
direction (phase traded against μ).

**P8: REFUTED.** At w = 2, read as a set, the Hausdorff distance between S(½ + δ) and S(½ − δ) is
3.6 × 10⁻², 1.8 × 10⁻², 9.0 × 10⁻³ of the amplitude at δ = 0.01, 0.005, 0.0025: log-log slope 1.00, so order δ.
At lag 0.2 it is 6.3 × 10⁻² at δ = 0.01. My hand argument assumed that at the paired phase on the same level of x
the speed is the same with opposite sign. That needs a profile symmetric under reversing time. Van der Pol's rising
and falling branches at one level have different speeds. So the set at ½ does separate ρ above ½ from ρ below ½,
to first order. The cancellation would hold only for a time-reversible profile (a sinusoid) ⟦HAND⟧, untested.

## 3. Hand explanation (item 4) ⟦HAND⟧

**An identity, not a coincidence.** The one-line reason: κ_g² = Dg (JᵀJ)⁻¹ Dgᵀ (Proposition 4's proof, where J has
full column rank). That is the variance of the least-squares estimate of g from a delay vector whose samples each
carry independent unit noise. With θ = phase and g = phase it is 1/‖J‖², one over the squared speed of the delay
curve. Batch 9's factor is the square root of this, at the worst phase.

`noise_mc.py` checks this by an independent (nonlinear) route at 12 points: ratios 0.97 to 1.05. Two conditions go
with the identity.
1. **Same parameter set and claim on both sides.** R(s) is κ_g for reading (a): phase on the cycle, all else known.
   - If the state may be off the cycle (b), κ_g is larger. It is infinite at w = 2 for 10 of the 14 lags.
   - If μ and the lag are also unknown (c), κ_g is infinite for any claim at w ≤ 2, and for the period at every w.
   - "Noise amplification = κ_g" stays an identity in each setting. What changes is which number it is.
2. **Local.** κ_g is first-order and pointwise (Lemma 1: rank of J against Dg). It is not one-to-one-ness.
   - At ½ under (a) the delay map is 2-to-1 everywhere. Yet κ_φ is finite at every phase except the two turning
     points. Its maximum over the cycle is what is infinite.
   - Under (c) at ½, κ_ρ is finite at almost every phase while the phase is unidentified.
   - Global failure of one-to-one-ness falls under the paper's own proviso: the bound (eq. forwardrho) needs
     connected level sets near θ, and "on a neighbourhood of another shape the level sets can be disconnected and
     the bound can fail".

**Squared or not, which norm** (for item D; Casdagli et al. not read here). If their factor is the squared norm of
the gradient of the least-squares prediction map under i.i.d. equal noise, it is κ_g² for the predicted claim. Here
the norm is Euclidean on delay vectors and phase is in turns. R(s) is unsquared, at the worst phase. Batch 9's bound
carried √2 (sup-norm change of observable → Euclidean change of a 2-vector) and measured one model's distance from
the truth. The paper's 2κ_g·u is a diameter. Neither factor touches κ.

## 4. Verdicts

| Prediction | Verdict | Key number |
|---|---|---|
| Plan: κ_g = recorded factor at the 14 lags, w = 2 (P1) | CONFIRMED, by definition under (a) (F1) | ≤ 0.095% (exact route); ≤ 0.003% (batch 9's route) |
| Plan: κ_g infinite at half a period, w = 2 (P2) | CONFIRMED for the phase (max over the cycle) | ‖J‖ at x' = 0: 1.8 × 10⁻¹³ of max |
| Plan item 2: infinite where the delay map is not one-to-one | PARTLY: true of the phase's worst case, false pointwise and for the invariant | κ_φ finite off the two turning points; κ_ρ = 0.30 at ½, w = 2 |
| P3 window 3 smaller | CONFIRMED | ratio 0.52–0.57 |
| P4 planar state | CONFIRMED | ∞ at w = 2 for 10 of 14 lags; w = 3 max ≤ 0.87 |
| P5 kernel 3, 2, 1, 1; ρ finite from w = 3; period never | CONFIRMED | w = 3 singular phases at every lag; w = 4 none |
| P6 fibres and saturation | CONFIRMED | saturation at w = 2 (lag ≠ ½); at w = 1 with a 2-point fibre (½) |
| P7 half period under (c) | REFUTED (2 of 3 parts) | κ_ρ finite, κ_φ infinite at ½, every w |
| P8 set at ½ even in ρ − ½ | REFUTED | d_H ∝ δ, slope 1.00 |
| Item 4: identity or coincidence | IDENTITY (Gauss–Markov), for matched parameter set and claim | Monte Carlo ratio 0.97–1.05 |

**Bearing on the plan's mapping.**
- Item 2 survives in its literal form only for reading (a): the noise-amplification factor is κ_g of the phase, at
  the worst phase.
- The scout's correction holds. Where the delay map fails to be one-to-one, a state-valued claim has κ = ∞. The
  invariant ρ can stay finite.
- Item 4 (window = conditions) holds: kernels shrink 3 → 2 → 1 and stop at the time rescaling. The fibre stops
  changing at saturation, which is not one-to-one.

**Bearing on the why.** Each window is a local view. Adding views shrinks what is left undetermined, until what
remains is what no view can see: here the time rescaling, and at the half period a trade between phase and system
parameter. A claim that is the same across that remainder (ρ) can be read; a claim tied to one point (the phase)
cannot. That is the reduction reading in its smallest case. It is a lens with a gap: one system, one observable,
first order, finite parameters.
