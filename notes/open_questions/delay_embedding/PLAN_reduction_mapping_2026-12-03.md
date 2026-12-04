reviewed: false

# Plan: the delay reconstruction read as a reduction (2026-12-03)

**Question.** Is the backward error of a delay reconstruction (`backward_error_statements.md`) an instance of the
identification-through-reduction paper (`~/Research/Statistics/identification-through-reduction/paper/core.tex`)?
The suggestion under test: *the identified algebra of a delay reconstruction is the set of conjugacy invariants of
the observable class that a time rescaling does not change, and their condition numbers are the reconstruction's
noise-amplification factors.*

**The mapping to test** (⟦HAND⟧, from the session of 2026-12-03, unchecked):
1. The reconstruction is a reduction ρ: data (system, observable, lag) ↦ the set (or stationary law) of delay
   vectors. Its fibre is the data that reproduce it: conjugate systems with a compensating observable and time
   rescaling.
2. The identified algebra A_ρ is the conjugacy invariants (frequency and period ratios, growth against rotation;
   Floquet multipliers for smooth conjugacies). Their κ_g (paper eq. condg) are the noise-amplification factors of §4,
   infinite where the delay map is not one-to-one.
3. "Every backward error, not the smallest": the record admits a set; the remainder of §2 is the distance from the
   true system to it.
4. Window = conditions (longer window, smaller fibre; saturation when the next sample is determined); lag = sampling
   interval (which claims a record settles, and how fast, depends on the lag against the system's fast scales; compare
   the paper's coarse vs continuous records, §4.2).
5. §6 (exact backward error fails, mismatch beyond all orders) = the paper's "resolves nothing at this order".
6. Windows as local views; whether they glue is the seam-C question (Takens: generically yes).

## Work items (run 2026-12-03, in parallel)

**A. Condition numbers on Van der Pol (items 2, 4-window).** Compute κ_g of the phase, and of one invariant, from the
paper's formula with J the delay map's Jacobian, at the fourteen lags of skeleton §6 and at window 2 and 3. Compare
with the noise-amplification factors already recorded there. Defeat: a mismatch beyond rounding at any lag, or κ_g
finite at half a period with window 2. Then check window monotonicity and saturation (statement §3.1–2) as fibre
shrinkage.

**B. Fibres and invariants (items 1–3, 5).** On the smallest worlds of the delay notes (Euler oscillator; one limit
cycle; two frequencies; approach to a cycle; the Heun 22-point case), compute the fibre of the reconstruction
numerically where it is finite-dimensional (a parametrised family of systems and observables), and test whether the
functionals constant on it are exactly the listed invariants. Defeat: an invariant that varies on a fibre, or a
non-invariant that is constant on every fibre.

**C. The lag as resolution (item 4-lag).** The linear slow–fast pair of `~/Research/Statistics/identification-through-
reduction/notes/blocks_reversal/`, observed through delay pairs (x(t), x(t+τ)) of the stationary process. Fisher
information about γ (kernel coordinate log γ) from the pair law as τ runs from ≪ ε to ≫ ε. Pre-registered prediction:
order ε for τ ≲ ε, order ε² (noise level known) for τ ≫ ε, crossover at τ ~ ε. Defeat: no change of order, or a
crossover far from τ ~ ε.

**D. Prior art and honest distance (all items).** One scout. Owners to look for: noise amplification in delay
reconstruction (Casdagli–Eubank–Farmer–Gibson 1991); identifiability modulo conjugacy and observational equivalence in
nonlinear system identification (Aeyels; Sontag; Stark 1999 for forced systems); invariants of embedding (Sauer–
Yorke–Casdagli 1991); information of sampled diffusions vs lag (Gobet 2002). And the distance: the paper's propositions
assume a finite-dimensional open Θ; the observable class is infinite-dimensional. Which propositions survive, which
need a different setting (manifolds of maps, Banach spaces), and what breaks.

**After A–D.** Synthesis in plain words with the bearing on WHY.md; then one hostile second read of the claims that
survive (verification last); nothing propagated before it.
