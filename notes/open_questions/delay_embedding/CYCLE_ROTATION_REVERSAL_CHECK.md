# Cycle rotation: reversal check of batch 4 (position A against position B)

Fresh hostile check. Script: `check_cycle_phase_locking.py` (same folder). Drafted by an LLM agent; `reviewed: false`.

## 2026-11-27, registration (written before any run; not edited afterwards)

**The two positions.**
- A (batch 4, `backward_error_explication_log.md` lines 280-322): on the cycle the scheme's orbit is a fixed function
  of a uniformly advancing phase, so the simulated record is the true record with a changed clock and a changed
  observable only. "Nothing is left for the system."
- B (scout, no source opened): the scheme's map on its invariant closed curve is a general circle map. On open sets of
  the step h it phase-locks. Then the motion is not conjugate to a rotation and no change of clock and observable of
  the true system reproduces it exactly. Tongues are exponentially narrow in 1/h.

**Three objects, fixed now.** Each position is judged on each.
- O1. The scheme's map on the whole invariant curve (every starting point on the curve).
- O2. A finite record after a finite discard (what batch 4 measured).
- O3. The limiting record: an orbit on the attractor itself (the ω-limit set).

**Hand argument before the run** ⟦HAND, unverified⟧.
1. If the scheme has an attracting invariant closed curve C_h, the map on it is an orientation-preserving circle
   homeomorphism with a rotation number ρ(h), continuous in h, close to h/T.
2. ρ(h) rational = p/q happens either at one h (the q-th iterate is the identity on C_h) or on an interval of h (the
   q-th iterate has isolated fixed points: a sink orbit and a saddle orbit on C_h). The second is the generic case. I
   expect it here because nothing forces the q-th iterate to be the identity.
3. In a locked interval, O1 is not conjugate to a rotation: points on C_h move toward the sink orbit, so phase
   differences between two starting points are not kept. A fails on O1 there and B is right.
4. But on O3 the locked attractor is q points visited in the cyclic order of a rotation by p/q. The true system read
   with a clock that makes the lag an exact rational fraction of the period visits q points of the true cycle in the
   same order. Any observable taking the q recorded values at those q points reproduces the limiting record exactly. So
   I expect B's "no change of clock and observable reproduces it exactly" to FAIL on O3, and A's wording to survive on
   O3 in a degenerate form (observable fixed at q points only, clock pinned to a rational on an interval of h).
5. On O2 in a locked interval: the record is asymptotically periodic but not periodic. A true-system record under any
   clock and continuous observable is almost periodic. So A fails on O2, by an amount that goes to zero along the
   record at the rate of contraction along the curve.
6. For irrational ρ(h): Denjoy (C¹ with derivative of bounded variation) gives a continuous conjugacy to the rotation.
   So A holds on O1 and O3 with a continuous observable. Smoothness of the changed observable needs an arithmetic
   condition on ρ (Herman, Yoccoz). To check in the answers, not numerically.
7. Size at small h: the q-th iterate differs from a rotation in a uniform-phase coordinate by a term of size
   exp(−c/h) (the remainder of the modified equation at optimal truncation, analytic f). Tongue width in h is of that
   size. At h ≤ 0.04 (q ≥ 160) this is far below rounding, so A's residual 10⁻¹⁰ cannot be a locking signal either way.

**Scheme code.** The steppers `f`, `euler`, `heun` are taken from `check_limit_cycle_backward_error.py` by parsing its
source and executing only the function definitions and the constants (the file has no main guard). They are not
retyped. μ is changed by setting `MU` in that namespace. A's own `rotation_per_lag` and `function_of_phase` are loaded
the same way for run R4.

**Runs.**
- R0, survey. Heun and Euler, μ = 1 first (then 0.5, 0.2 only if μ = 1 has no usable curve). Coarse scan of h from 0.1
  upward until the orbit leaves a bounded region. At each h: bounded or not, rotation number per step, and whether the
  attractor is a simple closed curve (points sorted by angle give a single-valued radius). Locate h where ρ passes 1/q,
  q from 5 to 14, and p/q with p = 2 where the curve survives.
- R1, direct iteration. Fine scan of h across each candidate. At each h: closure max |z_{n+q} − z_n| after a long
  discard; drift of the unwrapped angle minus 2πpn/q over the second half of the run. Bisect both edges.
- R2, Newton. Solve F_h^q(z) = z through the real stepper (finite-difference Jacobian), from the R1 orbit. Continue in
  h to both folds. Report both multipliers, and the saddle partner on the curve. Tongue width = distance between folds.
- R3, widths at two or three q (more if cheap); fit log width against q and against 1/h. Anything stated about
  h ≤ 0.04 from this fit is an extrapolation and will be labelled so.
- R4, A's own test inside a locked window, on the converged record: `rotation_per_lag`, `function_of_phase`. Also a
  direct test of step 4 above: build the clock and observable and compare records.
- R5, a probe that can see locking: two starts at different phases on the curve; is their phase difference kept
  (quasi-periodic) or does it collapse to a multiple of 1/q (locked)? Inside a window and on both sides.
- R6, A's Euler residual grows as h falls (2, 5, 10 × 10⁻¹¹). Vary harmonics and record length at one step to see
  whether it is a floor of the fit.

**Criteria for "locked at p/q" (all required, to guard against false positives).**
- an interval of h, with at least 5 interior values tested;
- at each: closure z_{n+q} = z_n to below 10⁻¹² and minimal period exactly q;
- angle advance over q steps exactly 2πp (rotation number constant on the interval);
- Newton fixed point with one multiplier inside the unit circle along the curve, and a saddle partner;
- on both sides of the interval: closure does not go to zero, the angle drifts with opposite signs on the two sides.
A rational rotation number at one isolated h does not count.

**What would support A.** No interval of locking at any q reachable, with widths bounded below my resolution; or the
q-th iterate is the identity on the curve at the crossing (closure at rounding for every starting phase at one h only).
**What would support B.** Locked intervals meeting all criteria at two or more q, widths shrinking fast with q.
**B's second claim** (no clock and observable reproduces the record) is supported only if R4's constructed clock and
observable fail to reproduce the limiting record.

**Resolution.** If no locking is found, I will state the width in h below which I could not have seen it. Target:
10⁻⁹ by direct iteration, 10⁻¹² by Newton continuation. Rounding in the q-th iterate sets a floor near 10⁻¹⁴.

**Priors.**
- Locking exists for this scheme at some h (in principle): 0.9.
- I find it under the criteria above at some q ≤ 14: 0.7. Main risk: no attracting closed curve at steps that large.
- Widths shrink at least geometrically in q: 0.8.
- A's test (R4) still returns a tiny residual on a converged locked record, so it cannot see locking: 0.85.
- The constructed clock and observable reproduce the limiting locked record to rounding (B's second claim fails on O3):
  0.8.
- R5 separates locked from unlocked: 0.85.
- R6: the Euler residual is a floor of the fit, not a signal: 0.7.

**Compute.** One process, each run under a 600 s alarm, pure Python and numpy, a few million scheme steps per run.

## 2026-11-27, outcomes (appended after the runs; the registration above is unchanged)

All numbers are from `check_cycle_phase_locking.py`, through the steppers of `check_limit_cycle_backward_error.py`
(loaded by `ast`, not retyped), including the fits and extrapolations (stage `widths`). μ = 1 throughout; lowering μ
was not needed. Each number is from one run unless a count is given. Commands are listed at the end.

**Departures from the registration.**
- R3 uses a route not named above, added after R0 to R2: the sign of the q-step displacement along the curve (the
  "gap"), sampled at 160 points of the curve. Lower edge: the largest gap crosses zero. Upper edge: the smallest gap
  crosses zero. Direct iteration cannot enter a tongue whose contraction is 10⁻⁶ per turn. The route is checked against
  Newton at q = 22. Its first version sampled the curve too close to the tongue and failed; the sampling was moved
  further out and rerun. That second version (160 points, advancing about 0.3 of a hop) filled a hop in about ten
  places only and read some widths narrow, by 2.6% at q = 28 (9.74 against 10.00 × 10⁻⁶) and 3% at q = 29. The widths
  below are from a third version (400 points, golden-mean advance). The gap route still gives a lower bound on each
  width, since a finite sample can miss the extreme.
- R4: I did not build the true-system record numerically. The limiting locked record was checked to be periodic bit
  for bit. The rest is a one-line hand argument (below).
- A stage `refine` (A's residual against the number of harmonics) and a stage `nudge` (A's residual against a small
  change of A's rotation rate) were added after seeing R4.
- The full criteria (Newton sink, saddle partner, multipliers, interior points, both sides) are met at q = 16, 17, 18,
  20, 22 and, without direct iteration, at q = 40 and 48. The other widths rest on the gap route alone.

### R0, survey

- Heun: bounded for h ≤ 0.546, unbounded from 0.547. Not periodic and rotation number rising with h up to about
  h = 0.30. Periodic orbits found in a scan at spacing 0.001: 1/22 near 0.302, 1/20 near 0.333, 1/18 on 0.369 to 0.374,
  1/17 on 0.394 to 0.395, 1/16 on 0.412 to 0.436, 1/14 on 0.460 to 0.469, 1/12 on 0.515 to 0.540.
- Above h ≈ 0.44 the rotation number is no longer monotone in h and period-doubled orbits appear (2/30, 2/28, 4/48,
  12/144). There the attractor is not a smooth closed curve. I draw no conclusion from q ≤ 15.
- Euler: bounded for h ≤ 0.32, unbounded from 0.34. Periodic 1/34 on 0.270 to 0.274. The curve is already rough there.

### R1, direct iteration across two tongues (Heun; discard 400 000 steps)

| p/q | h scanned | Below | Inside | Above |
|---|---|---|---|---|
| 1/22 | 0.30140 to 0.30230, 19 values | 5 values: closure 0.06 to 0.08, gap negative everywhere | 9 values: z(n+22) = z(n) with closure 0 (bit for bit) or 2 × 10⁻¹⁵, minimal period 22, ρ − 1/22 under 10⁻¹⁵ | 5 values: closure 0.04 to 0.06, gap positive everywhere |
| 1/18 | 0.3676 to 0.3760, 22 values | 4 values: closure 0.56 to 0.66, gap negative | 14 values: closure 0 or 4 × 10⁻¹⁵, minimal period 18, ρ − 1/18 under 2 × 10⁻¹⁵ | 4 values: closure 0.46 to 0.55, gap positive |

### R2, Newton on F^q(z) = z, continued in h to both folds (exact Jacobian by the complex step)

| Scheme | p/q | h₋ | h₊ | Width | Sink multipliers at an interior h | Saddle partner |
|---|---|---|---|---|---|---|
| Heun | 1/16 | 0.4119885617 | 0.4368106675 | 2.482 × 10⁻² | 0.889, 3.9 × 10⁻³ | 1.118, 3.7 × 10⁻³ |
| Heun | 1/17 | 0.3937453000 | 0.3956774732 | 1.932 × 10⁻³ | 0.828, 9.8 × 10⁻⁴ | 1.174, 8.7 × 10⁻⁴ |
| Heun | 1/18 | 0.3688724286 | 0.3747695997 | 5.897 × 10⁻³ | 0.646, 2.0 × 10⁻³ | 1.430, 1.5 × 10⁻³ |
| Heun | 1/20 | 0.3321195298 | 0.3336904763 | 1.571 × 10⁻³ | 0.847, 1.5 × 10⁻³ | 1.165, 1.2 × 10⁻³ |
| Heun | 1/22 | 0.3016402412 | 0.3020745798 | 4.343 × 10⁻⁴ | 0.934, 1.3 × 10⁻³ | 1.068, 1.2 × 10⁻³ |
| Euler | 1/34 | 0.2680167902 | 0.2742289635 | 6.212 × 10⁻³ | 0.757, 1.6 × 10⁻¹⁰ | 1.277, 1.2 × 10⁻¹¹ |

- Winding over q steps is 1.000000000 in every row, and the minimal period is q.
- The leading multiplier reaches 0.9999992 to 0.9999999 at the last accepted point on each side. Extrapolating
  (1 − λ)² to zero gives the same folds to 10 or more digits.
- The R1 edges fall inside these folds: 1/22 locked from 0.30165 to 0.30205, 1/18 from 0.3692 to 0.3744.

**Narrow tongues, Newton seeded from a sign change of the gap, at the centre of the tongue.**
- 1/40 at h = 0.16587272372: sink with 1 − λ = 4.24 × 10⁻⁶, saddle with λ − 1 = 4.24 × 10⁻⁶, transverse multiplier
  1.0 × 10⁻³, residual under 2 × 10⁻¹⁴, winding 1.000000000. Sink, saddle, sink, saddle alternate along the curve.
- 1/48 at h = 0.13835240347: sink with 1 − λ = 4.01 × 10⁻⁸, saddle with λ − 1 = 4.01 × 10⁻⁸, transverse 9.8 × 10⁻⁴.

### R3, widths (Heun, gap route; q = 16 to 22 from Newton)

| q even | Width in h | q even | Width in h | q odd | Width in h |
|---|---|---|---|---|---|
| 16 | 2.48 × 10⁻² | 36 | 6.79 × 10⁻⁸ | 17 | 1.93 × 10⁻³ |
| 18 | 5.90 × 10⁻³ | 38 | 1.95 × 10⁻⁸ | 19 | 1.74 × 10⁻⁴ |
| 20 | 1.57 × 10⁻³ | 40 | 5.56 × 10⁻⁹ | 21 | 1.59 × 10⁻⁵ |
| 22 | 4.34 × 10⁻⁴ | 44 | 4.53 × 10⁻¹⁰ | 23 | 1.50 × 10⁻⁶ |
| 24 | 1.22 × 10⁻⁴ | 48 | 3.66 × 10⁻¹¹ | 25 | 1.44 × 10⁻⁷ |
| 26 | 3.49 × 10⁻⁵ | 52 | 2.94 × 10⁻¹² | 27 | 1.38 × 10⁻⁸ |
| 28 | 1.00 × 10⁻⁵ | 56 | 2.35 × 10⁻¹³ | 29 | 1.31 × 10⁻⁹ |
| 30 | 2.87 × 10⁻⁶ | 60 | 1.87 × 10⁻¹⁴ | 33 | 1.17 × 10⁻¹¹ |
| 32 | 8.25 × 10⁻⁷ | | | | |
| 34 | 2.37 × 10⁻⁷ | | | | |

- Cross-check at q = 22: gap route 4.3433 × 10⁻⁴, Newton 4.3434 × 10⁻⁴. The edges agree to 6 × 10⁻⁹ and 3 × 10⁻¹⁰.
- Even q: the width falls by a factor 1.865 to 1.883 per unit of q from q = 22 to 60 (2.05 at 16 to 18). Fit over
  q = 22 to 60 (15 tongues): ln width = 6.07 − 0.627 q = 6.14 − 4.18/h, largest misfit 0.05 in the logarithm, over ten
  decades.
- Odd q: a factor 3.23 to 3.30 per unit of q. Fit over q = 19 to 33 (7 tongues): ln width = 13.4 − 7.75/h. The rate is
  1.86 times the even rate.
- Euler (gap route, 8 tongues): 1/44 1.19 × 10⁻⁶, 1/46 2.81 × 10⁻⁷, 1/48 6.77 × 10⁻⁸, 1/50 1.66 × 10⁻⁸,
  1/52 4.14 × 10⁻⁹, 1/54 1.04 × 10⁻⁹, 1/60 1.76 × 10⁻¹¹, 1/64 1.17 × 10⁻¹². Factor per unit of q: 1.97 to 2.06. Fit:
  ln width = 10.3 − 4.37/h, largest misfit 0.02. With the second version: at 1/80 (h = 0.0900041307) the two edges
  differ by one unit in the last place, below resolution; at 1/40 the route returned a wrong lower edge (rough
  curve); at 1/56 and 1/70 my bracket missed the crossing. Not pursued.
- **Extrapolation, not measurement.** The fits give a width of 10⁻⁴³ at h = 0.04 for both schemes, 10⁻⁸⁸ (Heun) and
  10⁻⁹⁰ (Euler) at 0.02, 10⁻¹⁷⁹ and 10⁻¹⁸⁵ at 0.01. Measured steps reach down to h = 0.11 (Heun) and 0.12 (Euler)
  only.

### R4, A's own test (`rotation_per_lag`, `function_of_phase`; one step per lag; Heun)

| Record | A's rotation rate | A's residual, 60 harmonics |
|---|---|---|
| Inside 1/22 (h = 0.30185), discard 400 000 steps | 0.045454545455 | 7.2 × 10⁻¹²; x(n+22) = x(n) bit for bit |
| Inside 1/22, discard 994 steps (A's discard time 300) | 0.045454545455 | 3.2 × 10⁻⁴ |
| Below (h = 0.3010) | 0.045332010690 | 9.7 × 10⁻⁵ |
| Above (h = 0.3025) | 0.045543813676 | 2.9 × 10⁻⁴ |
| Centre of 1/40 (width 5.6 × 10⁻⁹), discard 2000 steps | 0.025000000006 | 1.9 × 10⁻¹¹ (5.3 × 10⁻⁷ if ρ is set to 1/40 exactly) |
| Below 1/40 (h = 0.1655) | 0.024943541584 | 2.2 × 10⁻¹¹ |
| Above 1/40 (h = 0.1662) | 0.025049574612 | 2.1 × 10⁻¹¹ |

A's defeat criterion (a residual that does not fall as the fit is refined), with 30, 60, 120, 240, 400 harmonics:
- inside 1/22, discard 994: 3.1, 3.1, 3.1, 2.9, 2.8 × 10⁻⁴. It does not fall.
- above (0.3025): 2.9 × 10⁻³, 2.8 × 10⁻⁴, 1.9 × 10⁻⁶, 9.4 × 10⁻⁷, 9.4 × 10⁻⁷. It falls, then stops.
- below (0.3010): 1.2 × 10⁻³, 9.7 × 10⁻⁵, 1.4 × 10⁻⁷, 4.1 × 10⁻⁸, 3.8 × 10⁻⁸.
- between tongues (0.2950): 6.8 × 10⁻⁵, 7.3 × 10⁻⁷, 7.1 × 10⁻⁸, 6.9 × 10⁻⁸, 6.7 × 10⁻⁸.
- The plateaus outside the tongue move with A's rotation rate. Changing it by −7 × 10⁻¹³, −1.6 × 10⁻¹², +1.5 × 10⁻¹¹
  lowers them to 8 × 10⁻¹¹, 2 × 10⁻⁹, 3 × 10⁻⁸ (my grid of changes is coarse; not pushed further). Inside the tongue
  with the short discard the best change gives 3.4 × 10⁻⁵: it stays.

### R5, two starts, (2, 0) and (−1, 1.5): distance from run B to run A's orbit after n steps (Heun)

| h | n = 10³ | 10⁴ | 10⁵ | 10⁶ |
|---|---|---|---|---|
| 0.3010 (below 1/22) | 8.2 × 10⁻² | 8.3 × 10⁻² | 4.1 × 10⁻¹ | 1.6 × 10⁻¹ |
| 0.30185 (inside 1/22) | 7.9 × 10⁻⁴ | 3 × 10⁻¹⁴ | 2 × 10⁻¹⁴ | 3 × 10⁻¹⁴ |
| 0.3025 (above 1/22) | 4.6 × 10⁻² | 3.5 × 10⁻² | 1.8 × 10⁻² | 2.3 × 10⁻² |
| 0.3680 (below 1/18) | 4.7 × 10⁻¹ | 2.9 × 10⁻¹ | 3.2 × 10⁻² | 1.0 × 10⁻¹ |
| 0.3715 (inside 1/18) | 0 | 0 | 0 | 0 |
| 0.3760 (above 1/18) | 1.4 × 10⁻² | 1.2 × 10⁻¹ | 6.4 × 10⁻² | 7.9 × 10⁻² |
| 0.1655 (below 1/40) | 3.2 × 10⁻² | 3.1 × 10⁻² | 2.3 × 10⁻² | 6.6 × 10⁻² |
| 0.16587272372 (centre of 1/40) | 0.1223 | 0.1223 | 0.1224 | 0.1226 |
| 0.1662 (above 1/40) | 7.4 × 10⁻² | 4.8 × 10⁻² | 3.7 × 10⁻² | 8.8 × 10⁻² |

Inside the wide tongues the two runs land on the same orbit. Outside they stay apart. In the narrow tongue 1/40 no
collapse shows in 10⁶ steps, although Newton finds the sink there (1 − λ = 4.2 × 10⁻⁶ per 40 steps).

### R6, A's residuals (lag 0.2, 20 000 lags, 60 harmonics, A's code)

- Euler, h = 0.01, record length 5000, 10 000, 20 000, 40 000 lags: 3.4 × 10⁻¹², 2.6 × 10⁻¹¹, 1.2 × 10⁻¹⁰,
  5.1 × 10⁻¹¹. The same for 45, 60 and 90 harmonics (8.5 × 10⁻¹⁰ with 30).
- All six of A's cases, reproduced, then with A's rotation rate changed by the amount shown:

| Scheme | Step | A's residual (reproduced) | Best residual | Change of rotation rate |
|---|---|---|---|---|
| Euler | 0.04 | 2.0 × 10⁻¹¹ | 4.6 × 10⁻¹³ | −2.2 × 10⁻¹⁶ |
| Euler | 0.02 | 5.1 × 10⁻¹¹ | 1.8 × 10⁻¹² | +5.5 × 10⁻¹⁶ |
| Euler | 0.01 | 1.2 × 10⁻¹⁰ | 3.7 × 10⁻¹² | +1.3 × 10⁻¹⁵ |
| Heun | 0.04 | 3.6 × 10⁻¹¹ | 1.0 × 10⁻¹² | −4.0 × 10⁻¹⁶ |
| Heun | 0.02 | 2.8 × 10⁻¹² | 2.8 × 10⁻¹² | 0 |
| Heun | 0.01 | 1.0 × 10⁻¹¹ | 7.0 × 10⁻¹³ | +1.2 × 10⁻¹⁶ |

- So A's residuals are the rounding of the rotation rate (a few units in the 16th place) multiplied by the record
  length. They are a floor of the fit.

### Against the registration

| Prior | Outcome |
|---|---|
| Locking exists (0.9) | Found. |
| Found under the criteria at some q ≤ 14 (0.7) | Not as worded. Found under the criteria at q = 16, 17, 18, 20, 22 and (Newton only) 40, 48. At q ≤ 14 the curve is already broken and I did not apply the criteria. |
| Widths shrink at least geometrically (0.8) | Held: Heun 1.87 to 1.88 per unit q (even), 3.2 to 3.3 (odd); Euler 1.97 to 2.06. |
| A's test passes on a converged locked record (0.85) | Held: 7.2 × 10⁻¹². Not anticipated: with A's own short discard the same test reads 3.2 × 10⁻⁴ in a wide tongue, so it does see the approach there. |
| Constructed clock and observable reproduce the limiting record (0.8) | Not run as registered. The limiting record is periodic bit for bit; the rest is the hand argument. |
| R5 separates locked from unlocked (0.85) | Held in the wide tongues (1/18, 1/22). Failed in the narrow one (1/40) within 10⁶ steps. |
| R6: the Euler residual is a floor (0.7) | Held, for all six of A's cases. |

**Explained by hand** ⟦HAND, unverified⟧.
- Odd against even q: the vector field is odd, so each scheme commutes with z → −z. In a phase where that is a half
  turn, the map's departure from a rotation has even harmonics only. Rotation 1/q resonates with harmonic q when q is
  even and first with 2q when q is odd. That predicts twice the decay rate for odd q; measured 1.86 times.
- Heun and Euler share the exponent (4.2 and 4.4 per unit of 1/h). An exponent 2πσ with σ the distance of the true
  cycle's nearest complex-time singularity would be a property of the vector field, not of the scheme, giving σ near
  0.67 to 0.70. I did not check σ.

## Answers

**1. Is B right that phase locking occurs for the actual scheme?** Yes. Heun, μ = 1, locks at every 1/q tried from
q = 16 to 60, on an interval of h each time: both folds by Newton for q = 16 to 22, both edges by the sign of the gap
for q = 19 to 60, a Newton sink and saddle at the centre for q = 40 and 48. Euler locks at 1/34 (Newton) and at 1/44,
46, 48, 50, 52, 54, 60, 64 (gap route). Heun widths fall from 2.5 × 10⁻² at q = 16 to 1.9 × 10⁻¹⁴ at q = 60, as
exp(−4.2/h). B's "exponentially narrow in 1/h" matches the measured range (h from 0.11 to 0.30) to 0.05 in the
logarithm.

**2. Is A then false as an exact statement, and what survives?** Per object:

| Object | h in a tongue | h with irrational rotation number |
|---|---|---|
| O1, the map on the whole curve | A is false. A sink orbit and a saddle orbit sit on the curve; two starts collapse onto one orbit (R5). No clock and observable give that. B is right. | A holds ⟦HAND⟧ (Denjoy), with a continuous observable, if the curve is smooth enough (C¹ with derivative of bounded variation). |
| O2, a finite record | A is false, by an amount set by the contraction along the curve. Seen at 1/22 (3 × 10⁻⁴, does not fall with refinement). Not seen at 1/40 (1.9 × 10⁻¹¹, same as outside). | As O1. Numerically the residual falls with refinement, to 4 × 10⁻⁸ to 9 × 10⁻⁷ as A computes it. |
| O3, the limiting record | A's wording holds, degenerately. The record is periodic with period q. B's "no clock and observable reproduces it exactly" is wrong here ⟦HAND⟧: read the true cycle with a clock that puts q lags in p periods, through any observable taking the q recorded values at the q points visited. | A holds, as O1. |

What survives exactly:
- For every h outside the tongues (and with the smoothness hypothesis): clock and observable only.
- For h in a tongue: only the limiting record, and then the observable is pinned at q points only and the clock is the
  same rational on an interval of h. The clock change as a function of h is a staircase, not a power series.
- For all small h: A holds up to a term of size exp(−c/h), with c measured as 4.2 (Heun) and 4.4 (Euler) for the tongue
  width. That is smaller than every power of h, so "to all orders" is also true, and weaker.

**A's numbers against B.** Consistent with B, and they do not discriminate. The extrapolated tongue width at
h = 0.04 is 10⁻⁴³ (an extrapolation from h ≥ 0.11). A's residuals are the floor of its own fit, in all six cases (R6). At a measured tongue
of width 5.6 × 10⁻⁹ A's test reads the same inside as outside. So batch 4's residual supports "a function of a
uniformly advancing phase to 10⁻¹⁰ over 20 000 lags" and nothing finer.

**3. No locking found?** Does not apply for h ≥ 0.11. Below that I measured nothing: my resolution in h is about
10⁻¹⁵, and Euler at 1/80 (h = 0.09) is already under it. Locking at h ≤ 0.04 is not shown by these runs; it is inferred
from the fit and from the hand argument.

**4. A's hand argument (log lines 288 to 293).**
- "To all orders in the step, a scheme is the flow of a modified system": true of the formal series only. The series
  need not converge. Truncated at the best order it leaves a remainder of size exp(−c/h), for analytic f ⟦HAND, from
  memory, no source opened⟧.
- "That system has a limit cycle near the true one": true of each truncation. For the scheme itself the object is an
  attracting invariant closed curve, which needs small h and normal attraction. It does not follow from the series.
  It fails at large steps here (period doubling and a non-monotone rotation number above h ≈ 0.44 for Heun).
- "On a limit cycle the time-τ map is a rigid rotation … so the simulated sequence should be a fixed function of a
  uniformly advancing phase": the "so" carries the all-orders statement to an exact one. The scheme's map on its curve
  is not the time-h map of a flow on that curve; if it were, no tongue could exist, and tongues exist.
- "The rotation rate is the only thing a change of observable cannot absorb": true only for a map conjugate to a
  rotation. A circle map in a tongue has more that neither absorbs: the sink and saddle orbits and their multipliers.
- "A change of observable": for irrational rotation number the new observable is continuous. Its smoothness needs an
  arithmetic condition on the rotation number (Herman, Yoccoz) ⟦HAND, from memory, no source opened⟧. If a smooth
  observable is required, that hypothesis must be stated.
- Prediction 2 (clock change at the scheme's order) can hold only between the steps of the staircase. At the steps
  measured it is unaffected.

**Bearing on the why.** The local steps add up to one cycle with one clock except on windows of step size thinner than
any power of the step, where they add up to a finite orbit. As a lens only: the gap is invisible at the steps batch 4
used.

**A stands in a weaker sense:** on the cycle the simulated record is the true record with a changed clock and observable exactly only for steps with irrational rotation number (continuous observable, smooth invariant curve assumed), and for every small step up to a term of size exp(−c/h) (c ≈ 4.2 measured, Heun); in the locked windows the scheme's map on its curve is not a rotation and "nothing is left for the system" is false there, though the limiting record is still reproduced, degenerately, so B is right on locking and wrong that it cannot be reproduced.

Not propagated. `backward_error_explication_log.md` is unchanged.

## Commands

Each was run as `perl -e 'alarm shift; exec @ARGV' 600 python3 -I check_cycle_phase_locking.py …`, one at a time.

- R0: `survey heun 1.0 0.1 1.2 0.02`; `survey heun 1.0 0.2 0.56 0.001 quiet`; `survey euler 1.0 0.02 0.6 0.004 quiet`;
  `survey euler 1.0 0.02 0.44 0.002 quiet`; `survey euler 1.0 0.02 0.44 0.02`.
- R1: `scan heun 1.0 1 22 0.30140 0.30230 19`; `scan heun 1.0 1 18 0.3676 0.3760 22`.
- R2: `newton heun 1.0 1 16 0.405 0.445`; `newton heun 1.0 1 18 0.364 0.380`; `newton heun 1.0 1 20 0.330 0.336`;
  `newton heun 1.0 1 22 0.300 0.304`; `newton heun 1.0 1 17 0.390 0.398`; `newton euler 1.0 1 34 0.266 0.278`;
  `narrow heun 1.0 1 40 48` (run with the second version of the sampling).
- R3: `widths heun 1.0 1 heun-even 22 24 26 28 30 32 34 36 38 40 44 48 52 56 60`;
  `widths heun 1.0 1 heun-odd 19 21 23 25 27 29 33`; `widths euler 1.0 1 euler 44 46 48 50 52 54 60 64`. Superseded
  runs with the second version: `gap heun 1.0 1 …` for the same q, `gap euler 1.0 1 40 44 48 52 56 60 70 80`.
- R4: `atest heun 1.0 0.30185 20000 400000 locked-converged 0.045454545454545456`; the same with discard `994`;
  `atest heun 1.0 0.3010 20000 400000 below-tongue`; `atest heun 1.0 0.3025 20000 400000 above-tongue`;
  `atest heun 1.0 0.1658727237211151 20000 2000 narrow-q40-centre 0.025`; `atest heun 1.0 0.1655 20000 2000 …`;
  `atest heun 1.0 0.1662 20000 2000 …`. `refine heun 1.0 H 10000 DISCARD LABEL` for (0.30185, 994), (0.3025, 400000),
  (0.3010, 400000), (0.2950, 400000). `nudge heun 1.0 H 1 10000 DISCARD 240 LABEL` for the same four.
- R5: `twophase heun 1.0 22 0.3010 0.30185 0.3025`; `twophase heun 1.0 18 0.3680 0.3715 0.3760`;
  `twophase heun 1.0 40 0.1655 0.1658727237211151 0.1662`.
- R6: `floor euler 0.01`; `nudge SCHEME 1.0 H K 20000 DISCARD 60 LABEL` for euler and heun at (0.04, 5, 7500),
  (0.02, 10, 15000), (0.01, 20, 30000).
