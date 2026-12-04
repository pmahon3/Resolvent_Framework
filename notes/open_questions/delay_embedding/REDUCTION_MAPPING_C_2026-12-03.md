reviewed: false

# Item C: the lag as resolution (2026-12-03)

Plan: `PLAN_reduction_mapping_2026-12-03.md`, item C. Model and conventions from
`~/Research/Statistics/identification-through-reduction/notes/blocks_reversal/` (`toeplitz.py`, `BLOCKS_REVERSAL_CHECK.md`).
Scripts: `reduction_mapping/C/`. Hand mathematics is flagged ⟦HAND⟧.

## 1. Pre-registration (written before any script of this item existed or ran)

### The case

The linear slow–fast pair of blocks_reversal, averaging scaling, slow time units:

    dx = (−a x + b z) dt + √(2 D_x) dW₁
    dz = −γ (z − c x) dt + √(2 γ D_z) dW₂          ε = 1/γ.

θ = (κ, D_x, log γ, u) with b = 1, a = κ + u, c = u, B = D_z. Point κ = 1, D_x = 1, u = 1, B ∈ {0, 1}. Kernel
coordinate log γ. u is a second kernel coordinate and is held known (blocks_reversal configuration K1). Reduced
model: the OU process dx = −κ x dt + √(2D_x) dW, reduced coefficients (κ, D_x).

x is stationary Gaussian with autocovariance c(τ) = R₁e^{−λ₁τ} + R₂e^{−λ₂τ}, λ₁ ≈ κ, λ₂ ≈ γ (closed form from the
Lyapunov solution, as `toeplitz.acov`).

### Which record

- **Primary: the pair law.** The stationary law of (x(t), x(t+τ)), window 2. This is the delay notes' reconstruction
  (§7: "the stationary distribution of delay vectors"). It is N(0, [[c₀, c_τ], [c_τ, c₀]]): two numbers. Natural
  unit: information **per pair**. n independent pairs carry n times that.
- **Secondary (a): independent pairs per unit time**, I_pair/τ, as if pairs were taken back to back and treated as
  independent. This is a bookkeeping unit, not the rate of a trajectory.
- **Secondary (b): the delay sequence** x(0), x(τ), x(2τ), … over time T: the sampled record with interval τ. Unit:
  per unit time, lim I_T/T. Exact Gaussian (Toeplitz) where n is affordable; Whittle on the closed-form sampled
  spectrum elsewhere.

### Forced cases (structural, not evidence)

- **Count.** The pair law has two numbers. With κ, D_x and log γ all free, the efficient information about log γ is
  zero exactly, at every τ. With u free as well, the same. Expected and not evidence. So the only non-degenerate pair
  configuration is **D_x known, κ free, log γ the target**. All pair-law predictions below are for it.
- **Small lag** ⟦HAND⟧. c₀ − c_τ = ½E[(x(τ) − x(0))²] = D_x τ + O(τ²) for every γ: the bare diffusion, fixed by the
  quadratic variation. With D_x known, the leading term of the pair law at τ ≪ ε says nothing about γ. So the pair law
  cannot carry order-ε information per pair at small τ.
- **Large lag.** For τ ≫ 1/κ the pair decorrelates; only c₀ is left, and κ absorbs it. The efficient part falls
  exponentially. τ = 10 and the points with κτ > 2 are kept out of the slope fits.

### Hand expansion (prior, not a result) ⟦HAND⟧

Write d(τ) = c₀ − c_τ. With D_x known, κ free absorbs c₀ (κ' = D_x/c₀ in the OU family); what is left is the part of
∂_{log γ} d that the OU family cannot match. Information per pair ≈ ½(δd/d)².

- B = 0: z − ux ≈ −(u/γ)·(noise of ẋ), so the effective noise level is D_eff ≈ D_x(1 − 2u/γ), A₁λ₁ = D_eff,
  A₂λ₂ = D_x − D_eff ≈ 2uD_x/γ, A₂ ≈ 2uD_x/γ².
- **τ ≫ ε (and κτ ≲ 1):** d ≈ D_eff τ + A₂. With D_x known the apparent diffusion D_eff ≠ D_x cannot be imitated by
  κ. δd/d ~ 2u/γ. So I_pair ~ 2u²ε²: **order ε² per pair**, roughly flat in τ for ε ≪ τ ≲ 1/κ.
- **τ ≪ ε:** the linear term in τ cancels exactly (c'(0+) = −D_x for every γ). With s = γτ,
  ∂_{log γ}[A₂e^{−γτ}] + 2A₂ − τ∂D_eff = A₂(s − s³/6 + …) − A₂s = −A₂s³/6, so δd ≈ −uD_xγτ³/3 and
  δd/d ≈ −u s² ε/3. So I_pair ~ (u²/18) s⁴ ε²: **order ε² per pair at fixed s**, but growing as τ⁴ at fixed γ.
  A slow-curvature term O(ετ²) in δd is smaller once τ ≫ ε².
- **So per pair the order in γ does not change**; what changes is the dependence on τ: τ⁴ below τ ~ ε, flat above.
- **Per unit time (independent pairs):** I_pair/τ ~ s³ε at fixed s (order ε, but vanishing as s³) and ~ε²/τ at fixed
  τ ≫ ε (order ε²). It peaks at τ ~ ε.
- **Sequence per unit time:** the blocks_reversal results apply (same process, sampled at Δ = τ): order ε at fixed
  s ≲ 1 with D_x known or free; at fixed τ ≫ ε, order ε² with D_x known and ε⁴ with D_x free. These are matching
  checks, not new predictions.
- **Raw (non-efficient) L per pair:** ∂_{log γ}c₀ = O(ε), so raw L per pair is order ε² at every τ, and the efficient
  share should fall as s⁴ at small s.

### Predictions and defeat conditions

The plan's prediction, verbatim: "order ε for τ ≲ ε, order ε² (noise level known) for τ ≫ ε, crossover at τ ~ ε.
Defeat: no change of order, or a crossover far from τ ~ ε."

Conventions for slopes in γ: fit d log I / d log γ over γ ∈ {40, 80, 160, 320}, at B ∈ {0, 1}.
- **Regime τ ≲ ε:** fixed s = γτ ∈ {0.01, 0.1, 1}.
- **Regime τ ≫ ε:** fixed τ ∈ {0.25, 0.5, 1} (γτ ≥ 10 over the fit range).
- "Order ε" means a slope in [−1.2, −0.8]; "order ε²" a slope in [−2.2, −1.8].

| Record (D_x known, κ free, u known) | τ ≲ ε, fixed s | τ ≫ ε, fixed τ | the plan's prediction holds if |
|---|---|---|---|
| pair law, per pair (primary) | ε², level ∝ s⁴ | ε² | adjusted: per pair the order is ε² in both; the plan's prediction is **expected to fail** in this unit (no change of order in γ). The change is in τ: local slope d log I_pair/d log τ ≈ 4 below, ≈ 0 above |
| independent pairs, per unit time | ε, level ∝ s³ | ε² | slope windows met in both regimes |
| delay sequence, per unit time | ε, level ≈ continuous value | ε² (D_x known), ε⁴ (D_x free) | slope windows met; small-s level within 2% of the continuous Whittle value |

**Crossover, defined operationally**, at each γ on the τ grid:
- pair law per pair: τ* where the local slope d log I_pair / d log τ falls through 2;
- independent pairs per unit time: τ* at the maximum of I_pair/τ;
- sequence per unit time: τ* where the efficient rate falls to half its small-τ value.

Prediction: γτ* ∈ [0.1, 30] for each, and γτ* changes by less than a factor 2 across γ ∈ [40, 320].

**Defeat** of the plan's claim on a record:
- the slopes in the two regimes fall in the same window (no change of order); or
- γτ* outside [0.1, 30], or drifting with γ by more than a factor 2 (crossover not at τ ~ ε).

**Defeat of my adjusted per-pair prediction:** a per-pair slope outside [−2.2, −1.8] in either regime, or a local
τ-slope at s ≤ 0.1 outside [3.5, 4.5].

### Matching checks (registered)

- Pair information against `toeplitz.fisher(θ, 2, τ, B, dirs)` (blocks_reversal's code path, n = 2): relative
  agreement 1e−6 where the cancellation allows.
- Two-exponential decomposition against `toeplitz.acov`, value and complex-step derivative: 1e−10.
- c(τ) against a direct numerical inverse Fourier transform of the closed-form spectrum, at a few τ: 1e−6.
- Sequence Whittle against blocks_reversal: Kalman row γ = 320, γ·L_⊥ (B = 0: 0.246 at γΔ = 0.03, 0.242 at 0.3,
  0.086 / 0.198 at 3, 0.0038 / 0.127 at 10, D_x free / known); Toeplitz Δ = 1, B = 0, γ = 320 (L 9.78e−6, L_⊥ D_x
  known 7.67e−6, D_x free 3.79e−11); continuous limit L = 7.73e−4 at γ = 320. Agreement within 1% (Whittle is
  asymptotically exact for the rate).

## 2. Results (2026-12-03, after §1)

Scripts in `reduction_mapping/C/`: `model.py` (imports blocks_reversal's `toeplitz.py`), `pair.py`, `scan_pair.py`,
`seq.py`, `scan_seq.py`, `pair_large_gamma.py`. Outputs: `scan_pair.out`, `scan_pair_B05.out`, `scan_seq.out`,
`pair_large_gamma.out`. All runs under 120 s and well under 500 MB. All numbers are deterministic (no Monte Carlo).
Point κ = 1, D_x = 1, u = 1. "Per pair" is the information of one draw of (x(t), x(t+τ)); "per time" is per unit of
slow time. L is the raw log γ entry; L_⊥ is its efficient part.

### Matching checks (all as registered)

- Two-exponential split against `toeplitz.acov`, value and complex-step derivative: worst relative difference
  2.0e−16 (B = 0) and 1.7e−12 (B = 1).
- c(τ) against a numerical inverse Fourier transform of the closed-form spectrum: 1e−16 to 4e−11 at 16 points.
  (A first version of my spectrum had a wrong B term; the check caught it, and it was fixed before any scan.)
- Pair Fisher matrix against `toeplitz.fisher(θ, 2, τ, B, ·)`: worst relative difference 2.4e−13 over 16 points.
- Pair efficient information against a 50-digit mpmath route (`mp.diff` derivatives): 3e−9 or better at γ ≤ 320,
  down to s = 0.01. At γ = 1e5, s = 0.01 it is 1.1e−4, which is enough for the follow-up below.
- Sequence (Whittle) against blocks_reversal, γ·L_⊥ at γ = 320. Doubling the ω grid changes no digit shown.

| γΔ | 0.03 | 0.3 | 3 | 10 | 20 |
|---|---|---|---|---|---|
| B = 0, D_x free: here / Kalman | 0.2457 / 0.246 | 0.2422 / 0.242 | 0.0856 / 0.086 | 0.0038 / 0.0038 | 0.0004 / 0.00044 |
| B = 0, D_x known | 0.2457 / 0.246 | 0.2432 / 0.243 | 0.1985 / 0.198 | 0.1268 / 0.127 | 0.0760 / 0.076 |
| B = 1, D_x free | 0.0622 / 0.062 | 0.0613 / 0.061 | 0.0216 / 0.022 | 0.0009 / 0.00095 | 0.0001 / 0.00011 |
| B = 1, D_x known | 0.0622 / 0.062 | 0.0616 / 0.062 | 0.0504 / 0.050 | 0.0321 / 0.032 | 0.0193 / 0.019 |

Further anchors:
- Toeplitz at Δ = 1, B = 0, γ = 320: L 9.7792e−6 (registered 9.78e−6), L_⊥ with D_x known 7.6653e−6 (7.67e−6), with
  D_x free 3.7862e−11 (3.79e−11).
- Continuous limit at γ = 320: L = 7.7276e−4 at s = 0.01 (blocks_reversal's Whittle value is 7.7278e−4).

**Deviation from §1.** §1 said exact Gaussian (Toeplitz) where n is affordable. The sequence used Whittle
throughout. It is anchored to the recorded exact Toeplitz and Kalman numbers above, which it matches to every digit
recorded.

**Not registered.** These were added after the registered runs and are labelled where used: B = 0.5 and 0.25/0.75;
s = 3; γ > 320; and the checks in `pair_checks.py`.

### A disclosure about the point B = 1

At B = 1 (with κ = D_x = u = 1) the variance c₀ equals 1 for every γ, so ∂c₀/∂log γ = 0. This coincidence of the
parameter point makes the efficient share exactly 1 there and removes a term (below). I added B = 0.5, which was not
registered, to see the generic case. It behaves like B = 0.

### Pair law, D_x known, κ free (primary record)

**Forced zero confirmed.** With D_x free, |L_⊥|/L ≤ 1e−16 at every point. That is rounding: two numbers cannot
inform three coefficients.

**Per pair, γ²·L_⊥** (order ε² shows as a flat row), γ = 10, 20, 40, 80, 160, 320. Slopes are fitted over
γ ∈ [40, 320].

| B | fixed | γ²·L_⊥ per pair | slope of L_⊥ per pair | slope per time (independent pairs) | efficient share at γ = 320 |
|---|---|---|---|---|---|
| 0 | s = 0.01 | 5.2e−7 … 8.6e−11 | −4.99 | −3.99 | 0.000 |
| 0 | s = 0.1 | 2.7e−5, 4.7e−6, 2.7e−8, 9.6e−7, 2.6e−6, 3.7e−6 | +0.26 | +1.26 | 0.000 |
| 0 | s = 1 | 0.0057, 0.011, 0.015, 0.018, 0.020, 0.021 | −1.86 | −0.86 | 0.040 |
| 0 | s = 3 | 0.17, 0.24, 0.28, 0.31, 0.33, 0.34 | −1.92 | −0.92 | 0.41 |
| 0 | τ = 0.25 | 0.11, 0.50, 0.95, 1.24, 1.40, 1.49 | −1.79 | −1.79 | 0.72 |
| 0 | τ = 0.5 | 0.35, 0.72, 0.97, 1.11, 1.18, 1.22 | −1.89 | −1.89 | 0.66 |
| 0 | τ = 1 | 0.44, 0.61, 0.71, 0.76, 0.79, 0.80 | −1.94 | −1.94 | 0.54 |
| 1 | s = 0.01 | 1.375e−10 (all γ) | −2.00 | −1.00 | 1.000 |
| 1 | s = 0.1 | 1.257e−6 (all γ) | −2.00 | −1.00 | 1.000 |
| 1 | s = 1 | 0.0052 … 0.0054 | −2.00 | −1.00 | 1.000 |
| 1 | s = 3 | 0.075 … 0.086 | −1.98 | −0.98 | 1.000 |
| 1 | τ = 0.25 | 0.054 … 0.38 | −1.83 | −1.83 | 1.000 |
| 1 | τ = 0.5 | 0.14 … 0.31 | −1.93 | −1.93 | 0.998 |
| 1 | τ = 1 | 0.16 … 0.20 | −1.99 | −1.99 | 0.987 |

- **Raw L per pair** is order ε² at every lag, with γ²L ≈ 0.49 at γ = 320 for s ≤ 0.1 (B = 0).
  - At small s nearly all of it is the variance c₀, which κ absorbs. Hence the efficient share falls towards 0 at
    s ≤ 0.1 for B = 0.
- **τ-dependence** (local slope d log L_⊥ / d log τ):
  - B = 1: 3.90 to 3.99 for s ≤ 0.1 at every γ, then near 0 (−0.85 to +0.43) for γτ ≥ 10 and τ ≤ 1, then a fall once
    κτ ≳ 1. At τ = 10, L_⊥ per pair is 2e−12 against a maximum of 4e−6 (γ = 320).
  - B = 0: a sharp minimum of L_⊥ on the grid at γ²τ = 3.69, 4.24, 4.34, 4.35, 4.34, 4.39 (γ = 10 … 320). Away from
    it the local slope tends to 4 (4.13 to 4.46 at s = 0.07 to 0.13, γ = 320).
  - B = 0.5: the minimum sits at γ²τ ≈ 2.3 to 3.0.
  - **It is an exact zero** (`pair_checks.py`, not registered). The Jacobian determinant of (κ, log γ) ↦ (c₀, d)
    changes sign from + to − at τ₀. There L_⊥ = 1e−31 to 1e−33, which is rounding. So at that one lag the pair law
    loses log γ exactly, to first order.
  - γ²τ₀ at γ = 40, 320, 3200:

    | B | γ = 40 | γ = 320 | γ = 3200 |
    |---|---|---|---|
    | 0 | 4.311 | 4.476 | 4.498 |
    | 0.25 | 3.665 | 3.832 | 3.855 |
    | 0.5 | 2.821 | 2.977 | 2.998 |
    | 0.75 | 1.668 | 1.783 | 1.798 |

    The limits fit 9(1 − B)/(2 − B), within 0.2% (4.5, 3.857, 3.0, 1.8). At B = 1 that gives τ₀ = 0, which matches the
    absent zero. This is an empirical fit at κ = D_x = u = 1 only.
- **Follow-up beyond the registered range** (`pair_large_gamma.py`, γ up to 1e5, not registered). At fixed s,
  γ²L_⊥/s⁴ tends to the hand constant. Only its B = 0 value, u²/18, was registered; the B-dependent form
  (2uD_x − B)²/(72D_x²) was derived after the B = 1 numbers were in.

  | B | s | γ = 320 | γ = 1e3 | γ = 1e4 | γ = 1e5 | hand |
  |---|---|---|---|---|---|---|
  | 0 | 0.01 | 0.0086 | 0.0166 | 0.0501 | 0.0545 | 0.0556 |
  | 0 | 0.1 | 0.0367 | 0.0457 | 0.0498 | 0.0502 | 0.0556 |
  | 0.5 | 0.01 | 1.5e−4 | 0.0151 | 0.0291 | 0.0308 | 0.0313 |
  | 0.5 | 0.1 | 0.0231 | 0.0265 | 0.0281 | 0.0283 | 0.0313 |

  At B = 1, γ²L_⊥/s⁴ = 0.01375 at s = 0.01 for every γ, against the hand value 1/72 = 0.01389. The 10% gap at s = 0.1
  is the next order in s.

**Crossovers, pair law.**

| B | γ·τ* where the local τ-slope falls through 2 (γ = 10 … 320) | γ·τ* at the maximum of L_⊥/τ |
|---|---|---|
| 0 | 2.91, 2.81, 2.75, 2.72, 2.70, 2.70 | 4.64, 4.88, 5.28, 5.46, 5.40, 5.66 |
| 0.5 | 2.70, 2.70, 2.69, 2.69, 2.69, 2.69 | 4.64 … 5.66 |
| 1 | 2.38, 2.51, 2.59, 2.64, 2.66, 2.67 | 4.30, 4.88, 5.28, 5.46, 5.40, 5.66 |

At its best lag, a stream of independent pairs carries γ·max(L_⊥/τ) = 0.146 (B = 0) and 0.037 (B = 1) at γ = 320.
That is 59% and 60% of the delay sequence's small-lag rate (0.246, 0.062).

### Delay sequence, per unit time (Whittle; `scan_seq.py`)

| B | fixed | γ·L_⊥, D_x known (γ = 10 … 320) | slope L | slope L_⊥ D_x known | slope L_⊥ D_x free |
|---|---|---|---|---|---|
| 0 | s = 0.01 | 0.153, 0.193, 0.219, 0.234, 0.242, 0.246 | −0.96 | −0.94 | −0.94 |
| 0 | s = 0.1 | 0.152 … 0.245 | −0.96 | −0.94 | −0.94 |
| 0 | s = 1 | 0.140 … 0.233 | −0.96 | −0.94 | −0.95 |
| 0 | s = 3 | 0.104 … 0.198 | −0.95 | −0.93 | −0.93 |
| 0 | τ = 0.25 | — | −1.81 | −1.80 | −4.01 |
| 0 | τ = 0.5 | — | −1.90 | −1.89 | −4.02 |
| 0 | τ = 1 | — | −1.94 | −1.94 | −4.04 |
| 1 | s = 0.01 … 3 | 0.055 … 0.062 | −0.97 to −0.99 | −0.97 to −0.99 | −0.96 to −0.99 |
| 1 | τ = 0.25, 0.5, 1 | — | −1.84, −1.94, −1.98 | −1.84, −1.94, −1.99 | −4.04, −4.05, −4.06 |

- At s ≤ 0.1, D_x known and D_x free agree to 3 digits: the quadratic variation fixes D_x.
- At γ = 320, s = 0.01, L_⊥ = 7.680e−4, equal to the continuous-record value 7.68e−4 (within the registered 2%).
- **Crossover** (γτ where L_⊥ per time falls to half its s = 0.01 value), γ = 10 … 320:
  - D_x known: 5.48, 7.11, 8.47, 9.45, 10.11, 10.52;
  - D_x free: 2.18, 2.26, 2.29, 2.31, 2.31, 2.32.

### Registered conditions: what was observed

- **Plan's prediction, pair law per pair (primary).**
  - At fixed s ≥ 1, slopes are −1.86 to −2.00. At fixed τ they are −1.79 to −1.99.
  - Both regimes are order ε², so there is no change of order in γ. The plan's defeat condition "no change of
    order" is met in this unit, as the adjusted prediction said it would be.
  - The change is in τ: a local slope of 4 below τ ≈ 2.7ε and of 0 above.
- **Adjusted per-pair prediction.**
  - Slopes in [−2.2, −1.8]: met at s ≥ 1 and at τ ≥ 0.5.
  - τ = 0.25, B = 0 gives −1.79, 0.01 outside the window. γ²L_⊥ is still rising at γ = 320 (1.40 → 1.49), so this is
    pre-asymptotic.
  - At s ≤ 0.1, B = 0 the slopes are −4.99 and +0.26: **not met**. The local τ-slope at s ≤ 0.1 is in [3.5, 4.5] for
    B = 1 (3.90 to 3.99). For B = 0 and 0.5 it is not, because of the exact zero at τ₀ ≈ 4.5ε² (B = 0). The
    pre-registration did not foresee it.
  - Beyond the registered range the predicted law c·s⁴ε² is reached: within 2% at s = 0.01 and γ = 1e5. At B = 0 the
    constant is the registered u²/18; its B-dependence is post hoc.
- **Independent pairs per unit time.** Registered small-lag set s ∈ {0.01, 0.1, 1}.
  - B = 1: order ε at all three, slopes −1.00.
  - B = 0: order ε only at s = 1 (−0.86). At s = 0.1 and 0.01 the slopes are +1.26 and −3.99: **not met**, the
    exact zero again. The level there is tiny: at s = 0.01 it is about 1e−7 of its peak value.
  - s = 3 (not registered): −0.92 (B = 0), −0.98 (B = 1).
  - Order ε² at fixed τ: slopes −1.79 to −1.99.
- **Delay sequence per unit time.**
  - Order ε at fixed s ∈ {0.01, 0.1, 1}: slopes −0.94 to −0.99 (s = 3, not registered: −0.93, −0.97).
  - Order ε² at fixed τ with D_x known: −1.80 to −1.99. Order ε⁴ with D_x free: −4.01 to −4.06.
  - The small-s level equals the continuous value.
- **Crossover.** Every crossover lies in γτ* ∈ [2.2, 10.6], inside the registered [0.1, 30].
  - Over γ ∈ [40, 320] the drift is a factor 1.24 for the sequence with D_x known (8.47 → 10.52) and under 1.1 for
    the others. All are within the registered factor 2.

## 3. What the lag resolves ⟦HAND⟧

**The picture.** Take one pair at lag τ and look at its spread, d(τ) = c₀ − c_τ = ½E[(x(τ) − x(0))²]. Then
D_app(τ) = d(τ)/τ is the diffusion the pair sees at that lag.
- For τ ≪ ε the fast variable has not reacted. x moves with its bare noise, so D_app = D_x exactly at leading order,
  for every γ. That is the quadratic variation.
- For ε ≪ τ ≪ 1/κ the fast variable has followed x and fed part of the noise back. x moves with the reduced model's
  effective noise, D_eff = D_x − (2uD_x − B)/γ (B = 0: z − ux ≈ −(u/γ)×(noise of ẋ)).
- The bend between the two levels sits at τ ~ ε.

So a pair law is two numbers, c₀ and D_app(τ). The fast scale enters only through the O(ε) gap between D_eff and D_x,
and through where the bend sits.

**What each regime sees.**
- **τ ≫ ε.** The pair sees D_eff. With D_x known, the reduced model's only free coefficient κ is spent matching c₀,
  and it cannot make D_app differ from D_x. The gap D_x − D_eff = O(ε) is a mismatch of relative size O(ε). Its
  information is O(ε²) per pair whatever τ is, as long as the pair stays correlated (κτ ≲ 1).
  - This is §7's noise-strength case: a change of noise strength costs a fixed amount per sample. To a lag longer than
    ε, a change of the fast scale *is* a change of the slow noise strength.
- **τ ≪ ε.** The pair sees D_x, which is known. Only the start of the bend is left. Expanding
  d = Σ R_j(1 − e^{−λ_jτ}), the linear term is D_xτ for every γ, the quadratic term is a slow-curvature term of size
  O(ετ²), and the cubic term (1/6)Σ R_jλ_j³τ³ ≈ (2uD_x − B)γτ³/6.
  - The cubic term gives δd/d ≈ (2uD_x − B)s²ε/(6D_x) and so ½(δd/d)² = ((2uD_x − B)²/(72D_x²))s⁴ε². This is the
    registered u²/18 at B = 0; it is confirmed at large γ for B = 0, 0.5 and 1.
  - The O(ετ²) term must have the opposite sign at B < 1. This is inferred from the zero, not derived. The two terms
    cancel where ετ² ~ γτ³, so at τ₀ ∝ ε². That is the exact zero, with γ²τ₀ → 4.5 at B = 0.
  - ⟦HAND, unverified⟧ The fit γ²τ₀ → 9(1 − B)/(2 − B) says the slow term scales as (1 − B). That is the
    γ-coefficient of c₀ at this point: c₀ = 0.9167, 0.9583, 1 at γ = 10 for B = 0, 0.5, 1, i.e. c₀ ≈ 1 − (1 − B)/γ.
    It is the factor (2uD_x − B) = (2 − B) that sets the fast term. So the zero is where κ's correction for the shift
    in c₀ cancels the onset of the bend. At B = 1 there is no shift and no zero. This is checked only at
    κ = D_x = u = 1.
- **κτ ≫ 1.** The pair decorrelates, only c₀ is left, and κ absorbs it (exponential fall; L_⊥ per pair at τ = 10 is
  about 1e−6 of its peak).

**Per pair against per time.**
- The pair's information about the fast scale is order ε² at every lag it can use. The lag sets the level, not the
  order: it is suppressed as (τ/ε)⁴ below the bend and flat above it.
- Per unit time, a stream of pairs at lag τ has 1/τ pairs. That gives ε²/τ for τ ≳ ε, which is order ε at τ ~ ε and
  order ε² at fixed τ. The best lag is about 5ε, where pairs carry about 60% of the full record's rate.
- The delay sequence at spacing τ ≲ ε contains every lag kτ. It sees both sides of the bend within one record and
  reaches the continuous rate. In frequency, it has about γ cells per unit time, each with O(ε²), so its rate is O(ε),
  as blocks_reversal found.
- So the plan's "order ε for τ ≲ ε" is a property of a record that has a lag at or below ε **and** lags above it. A
  single small lag (a window-2 law at τ ≪ ε) sees the bare noise and almost nothing else.

**Noise level unknown.**
- The window-2 law carries **nothing** about the fast scale, at any lag: two numbers, two reduced coefficients.
- The delay sequence at τ ≲ ε still carries order ε, because the short lags fix D_x through the quadratic variation
  and the long lags compare it with D_eff.
- At τ ≫ ε the sequence falls to ε⁴: the comparison is gone, and only the lag-0 excess A₂ is left.
- Bearing on window = conditions (plan item 4). What was computed is the two ends only: the window-2 law gives zero,
  the long sequence gives order ε. ⟦HAND, unverified⟧ A finite window above 2, or a record with two lags, presumably
  pins the noise level once it holds one lag below ε and one above. That was not computed.

## 4. What this means for the delay notes

- **§7, "it depends on the lag".** In the linear pair the change of the fast scale is a noise-strength change for any
  lag longer than ε. So it follows §7's fixed-per-sample cost (ε² per pair, flat in τ), not the drift cost.
  - The reduced rate κ behaves as a drift in the transition part (`pair_checks.py`, not registered; B = 0,
    γ = 320). Its κκ information per pair is a fixed 0.49999 from the marginal of x₀, plus a conditional part
    proportional to τ: the conditional part divided by τ is 0.5015, 0.4994, 0.4969 at τ = 1e−4, 1e−2, 0.1, and 0.39 at
    τ = 1. §7 and Gobet concern the transition. The stationary pair law adds a marginal that costs a fixed amount for
    any change that moves the variance.
  - Below ε the same change is no longer a noise-strength change: the pair sees the bare noise. Its cost per sample
    falls as (τ/ε)⁴. Gobet's dichotomy therefore applies with the lag measured against the fast scale, not in absolute
    terms.
  - This is a lens, not a theorem: one linear Gaussian pair, one parameter point, u known.
- **The "which lag" question** (§7 and plan item 4; the notes pose no question under that name). For a claim about a
  fast scale ε:
  - a window-2 reconstruction settles it at order ε² per pair for any lag between about 3ε and the slow correlation
    time, and best per unit time at τ ≈ 5ε;
  - below about 3ε it loses the claim as (τ/ε)⁴;
  - with the noise level unknown it never settles it;
  - a long delay sequence at spacing τ ≲ ε settles it at the continuous rate, order ε per unit time;
  - at spacing τ ≫ ε it settles it at order ε²/τ per unit time (noise level known), or ε⁴ (unknown).
  - So the lag decides which claims about the fast scale a reconstruction can settle, and at what rate, through the
    ratio τ/ε. The window decides whether the noise level is pinned.
- **Bearing on the plan's mapping (item 4).**
  - "Lag = sampling interval" holds for the sequence: the sequence numbers are the paper's coarse/continuous rows
    exactly, at matching settings.
  - For a window-2 law the lag is a resolution in a narrower sense. It selects one scale at which the record sees the
    noise level: bare below ε, effective above.
  - ⟦HAND, unverified⟧ Window-2 laws at τ ≪ ε and at τ ≫ ε, read with the reduced model, imply noise levels that
    differ by O(ε). The computed contrast is between the window-2 law and the long sequence; a two-lag record was not
    computed.

## 5. Verdict: PARTLY

- **Confirmed for the delay sequence.**
  - Order ε for τ ≲ ε (fixed s ∈ {0.01, 0.1, 1}): slopes −0.94 to −0.99.
  - Order ε² for τ ≫ ε with the noise level known: −1.80 to −1.99. With the noise level free it is ε⁴ (−4.01 to
    −4.06).
  - Crossover at τ ~ ε: γτ_half = 8.5 to 10.5 (noise level known) and 2.3 (free), for γ from 40 to 320.
- **Partly confirmed for independent pairs counted per unit time.**
  - Order ε at s = 1 for B = 0 (−0.86) and at s = 0.01 to 1 for B = 1 (−1.00).
  - Not at s ≤ 0.1 for B = 0: slopes +1.26 and −3.99, from the exact zero.
  - Order ε² at fixed τ: −1.79 to −1.99.
  - Crossover: the maximum of L_⊥/τ at γτ* ≈ 5 (4.3 to 5.7).
- **Not confirmed for the primary record, the window-2 law counted per pair.**
  - The order in γ is ε² in both regimes. That meets the plan's own defeat condition, no change of order.
  - The crossover at τ ≈ 2.7ε is a change of τ-dependence, (τ/ε)⁴ to flat, not a change of order.
  - With the noise level free the window-2 law carries exactly nothing at any lag. That is forced by counting.
  - At B = 0 and small fixed s, the registered slopes are missed in the registered γ range. The cause is an exact
    zero of the efficient information at τ₀ ≈ 4.5ε². The registered law is reached at γ ≫ 4.5/s.
- **Scope.**
  - One linear Gaussian slow–fast pair, κ = D_x = u = 1, u known.
  - B ∈ {0, 1} registered; 0.25, 0.5 and 0.75 added. At B = 1 the variance does not depend on γ, a coincidence of the
    point.
  - Exact information, or Whittle anchored to exact numbers. No estimator was studied.

## 6. Bearing on the why

A local view's power to see a hidden fast scale depends on how its scale compares with the hidden one. A single
window at one lag sees one noise level and cannot tell whether it is effective or bare. With the noise level unknown
it sees nothing of the hidden scale, at any lag. The long sequence, which holds every lag, sees it at the full rate.
⟦HAND, unverified⟧ The reading is that views at lags on both sides of the fast scale disagree about the noise level
by O(ε), and that this disagreement is what identifies the hidden variable. Only the two ends were computed, the
single window and the whole sequence, not two glued windows.
