reviewed: false

**Audited 2026-12-04 (`AUDIT_delay_reduction_2026-12-04.md`): PARKED.** C1–C3 owned (Parlitz et al. 2015;
Botvinick-Greenhouse–Martin–Yang 2024; Sussmann; Phillips 1973; Hansen–Sargent 1983); C4 fails the methodology bar
(no estimator, one linear pair). Possible home: one worked example in the reduction paper, credited.

# The delay reconstruction read as a reduction: synthesis (2026-12-03)

Sources: `PLAN_reduction_mapping_2026-12-03.md`; results `REDUCTION_MAPPING_{A,B,C,D}_2026-12-03.md`. Second read done (`REDUCTION_MAPPING_SECOND_READ_2026-12-03.md`, 2026-12-04): 7 confirmed, 5 gaps, 1 false, 1
undecided; corrections marked [2nd read] below. The confirmed contradiction (b) is propagated to
`backward_error_statements.md` §5 as a dated correction.

## What holds, locally
1. **The reconstruction is a reduction.** Data (system, observable, lag) ↦ reconstruction. Its fibre is conjugate
   systems with a compensating observable and time rescaling, plus, to first order, the system's own flow acting on
   the observable (B).
2. **The identified algebra is the conjugacy invariants, locally,** under three hypotheses (B, ⟦HAND⟧):
   - H1: every delay map in the family is a C^r embedding;
   - H2: the family is closed under transport by conjugacies, stated with flow and lag, not the lag map alone;
   - H3: the window is saturated (the last sample is a function of the earlier ones).
   Condition numbers: σ/ω 2.25; frequency ratio 2.72; rotation per lag 1–2.65; period 44–71 with the lag fixed, not
   identified with the lag free.
3. **κ_g is the noise-amplification factor.** It is an identity, not a coincidence: κ_g² = Dg(JᵀJ)⁻¹Dgᵀ is the
   least-squares variance of the claim under unit noise per sample (A, with Monte Carlo). It is infinite for a state
   claim (the phase) at fold points of the delay map and finite for an invariant there (lag/period ratio 0.30).
4. **Window = conditions.** Fibre dimension 3, 2, 1, 1 at windows 1–4 on Van der Pol, stopping at the time rescaling;
   the period is never identified (A).
5. **Every backward error, not the smallest.** The remainder is the distance to the admitted set, graded by U; settled
   claims have diameter 2κ_gU to three digits (B).

## What fails, or is subtler
6. **Globally the invariants are not identified.** Aliasing (lag maps conjugate, flows not) and relabelling of the
   torus put several values of σ/ω and of the frequency ratio on one fibre; growth per lag is the same on every branch.
   With the lag free the remainder per unit time has infimum zero through aliasing (B). This contradicts the delay
   notes' §5 list, read globally.
7. **The Floquet multiplier is not identified in the smooth class without H1.** A smooth observable (the cube of the
   normal coordinate) reproduces the record with a different multiplier; its delay map is not an immersion (B). Whether
   this contradicts the delay notes depends on their hypothesis "inverses in the class", which it violates.
8. **The lag as resolution.** Per delay pair the order in ε does not change across τ ~ ε (ε² both sides; the lag changes
   the shape, (τ/ε)⁴ below about 2.7ε). Per unit time it does: order ε for τ ≲ ε, ε² at fixed τ. Above about 3ε a
   change of the fast scale acts as a noise-strength change, the delay notes' §7 fixed cost per sample (Gobet's split,
   with the lag measured against ε). A window-2 law cannot settle the fast scale if the noise level is unknown (C).
9. **Exact versus to-an-order is a loose fit.** The Heun 22-point case is the paper's empty admitted set at U = 0;
   the paper's "higher order or never" is about noisy information and has no slot for it (B).

## Prior art (D, snippet level)
Each piece is owned: noise amplification (Casdagli–Eubank–Farmer–Gibson 1991), identification up to conjugacy
(Botvinick-Greenhouse–Martin–Yang 2024; realisation theory), invariants under embedding (Ruelle; Sauer–Yorke–Casdagli
1991), lag against information (Gobet 2002), group invariants (Lehmann). The combination (κ_g of a conjugacy
invariant through the delay Jacobian, finite iff the invariant is constant on the fibre) was not found; weak evidence.

## Honest distance
- Finite families of systems and observables only; one oscillator family, one limit-cycle family, one linear slow–fast
  pair at one parameter point.
- Statements are local and first-order; the global failures (6, 7) are exactly where local reading stops.
- The infinite-dimensional version needs: closed range of the differential (else identified and finite κ_g come
  apart); regularity bookkeeping (composition with a flow loses derivatives; C⁰ conjugacy kills quantitative
  invariants); orbit-type jumps of the conjugacy action. Carrier, unchecked: semiparametric efficiency (κ_g² = the
  efficiency bound with the observable as nuisance).

## Bearing on the why
Delay windows are local views of one dynamical world. Locally they add up: the windows determine the conjugacy class,
and a longer window settles more until it saturates. Globally, distinct worlds (flows that alias) agree on every
window at a given lag: the local views are each correct and still do not single out one world. That is the paper's
local/global split appearing in dynamics, at the level of a discrete set of branches. Lens only; stated for the
finite families above.

## Second read (2026-12-04): corrections
- [2nd read] Item 1: the flow acting on the observable is itself a conjugacy, not an extra part of the fibre; the
  aliasing branches belong in the fibre.
- [2nd read] Item 2: under H1–H3 the theorem holds globally for the *conjugacy class of the lag map*; "locally" enters
  only in translating to flow invariants (σ/ω, ratios), which hold within one aliasing branch. H1 and H3 shown
  necessary; H2 needed for the converse. The quoted κ values depend on the chart.
- [2nd read] Item 3, FALSE as worded: at fold points the invariant's κ is infinite too. The 0.30 is at a generic phase
  where the half-period delay map is 2-to-1 without folding (0.2985 = √2/|x′|). Corrected: finite except at folds.
  Whether the recorded factor is Casdagli et al.'s is UNDECIDED (their source unread).
- [2nd read] Item 6: the per-time remainder with the lag free has infimum zero only for motion without growth (centre,
  cycle, torus); with damping σ₀ = −0.1 it stays at the principal branch's 0.0714. Not a contradiction of the notes,
  which leave the size of a change unfixed; fix: measure per lag or bound the lag. Period and frequency ratios as listed
  in the notes' §5 conjecture 2 are a genuine contradiction read globally (frequency ratios defined only up to GL(2,Z);
  periods (1,2) at lag 0.1 alias periods (1,22) at lag 1.1).
- [2nd read] Item 7: not a contradiction: the cube observable's inverse u^{1/3} is not C¹, violating exactly the notes'
  "inverses in the class".
- [2nd read] Item 8: name the record (a stream of independent pairs, or the delay sequence); order ε for τ ≲ ε holds at
  fixed s = γτ ≳ 1, and at s ≤ 0.1 with B < 1 only once γ ≫ 4.5/s. The zero at τ₀ is real (a fold of the pair law's
  parameter map), given D_x and u known.
- [2nd read] Item 9: "loose fit" confirmed; the misfit is with §4.2's order-counting, not §4.1's grades.
- [2nd read] Bearing, revised: under H1–H3 the windows determine the conjugacy class of the lag map. Globally,
  distinct flows can share that class (aliasing): the record underdetermines the world. This is underdetermination, not
  a failure to glue; nested windows of one record always glue.
