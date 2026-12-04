# Log: the explication of "the error in what a time series tells us"

reviewed: false. Dated entries, oldest first. Companion to `backward_error_explication_skeleton.md`. Registrations
are written before the work they register; results are not backfilled.

## 2026-11-26 (13:01), batch 1 registered: exactness in the smallest world, and one full read

**Batch (no new shapes while it runs).**
1. **Exactness, smallest world.** One noisy linear variable, observed at a fixed interval. Write the definitions
   (record, class, tolerance, backward error, condition number) by hand for that world, and test whether each of the
   five desiderata of the skeleton can be stated as a property of those definitions.
2. **One full read:** Frank and Gottwald 2018 (on the shelf; abstract only so far).

**Forcedness.** That world is exact algebra. Whatever holds there is a consistency check on the definitions and is
not evidence for any wider world.

**What would defeat item 1.** A desideratum that cannot be stated as a property of the definitions; or a backward
error that depends on a choice the definitions do not declare.

**Priors.**
- All five desiderata can be stated in that world: 0.8.
- Desideratum 3 (one currency for scheme, model and sample) needs an object the skeleton does not yet name, a
  discrepancy with a statistical meaning: 0.6.
- Desideratum 4 (safe or fragile) is statable but has no fragile instance while the whole window is observed: 0.6.
- Frank and Gottwald state, in their own terms, that a scheme's error appears as a change in the reduced model's
  coefficients (an equivalent parameter shift): 0.5.
- They define error on the laws of what is observed, relative to a class: 0.15.
- If both hold, the fruitfulness candidates of the skeleton are theirs for slow–fast systems and the thesis shrinks.

## 2026-11-26 (13:02), batch 1: outcomes

**Item 1, the smallest world** (hand work ⟦HAND⟧; numbers from `check_smallest_world.py`, λ = 1.3, σ² = 0.49,
observed every 0.1).
- *Definitions as written.* A **law** is a stationary Gaussian sequence fixed by two numbers (lag-one coefficient a,
  variance v). The **class** is all such laws. The **label map** sends (λ, σ²) to a = e^(−λΔ), v = σ²/(2λ). A
  **record of window m** is the m-window Gaussian. The **discrepancy** is the Kullback–Leibler rate per observation.
  **Backward error** of a law relative to the class is the least discrepancy to a member. The **condition number** of a
  target is its spread over the members within the tolerance.
- *The Euler law lies in the class.* Its backward error is 0. It is the exact law of the labels (1.393, 0.561)
  in place of (1.3, 0.49). So in this world a scheme's error has two parts, and only the second is non-zero:
  distance from the class, and a shift of label.
- *Each desideratum, as a property.*
  1. Error without assuming the model true: yes. Backward error is a distance between laws.
  2. Where it comes from and how large: yes. The label shift is the modified equation, exact here.
  3. One currency: yes, **once a discrepancy with a statistical meaning is declared**. The KL rate of the Euler law
     from the exact law with the same labels is 0.00437 per observation (confirmed by a second route through window
     covariances). Sampling error in the same units is about (number of labels)/(2n). They are equal at n ≈ 229
     observations; at steps 0.05 and 0.025, at n ≈ 931 and 3,756 (the rate falls as the square of the step).
  4. Safe or fragile: yes. With the whole record the information matrix of the labels has eigenvalues 0.034 and
     2.09, both positive: every target is safe. With a window of length 1 it has a zero eigenvalue along the direction
     that keeps σ²/(2λ) fixed: λ and σ² separately are fragile there, their ratio is safe.
  5. Assumptions in one place: yes, but the list is longer than the skeleton says. It is **class, label map,
     window, sampling interval, discrepancy, tolerance**.
- *Window KL grows with the window* (0.0012, 0.0055, 0.0099 at m = 1, 2, 3), as the definitions require.
- *Against the registration.* All five statable (prior 0.8): observed. Desideratum 3 needs a named discrepancy
  (prior 0.6): observed. Desideratum 4 has no fragile instance with the whole window (prior 0.6): observed; the
  window of length 1 supplies one. No undeclared choice was found, but two had to be added to the declared list
  (the label map and the sampling interval), and the direction of the KL discrepancy is itself a choice.
- *Forced.* All of this is exact algebra for one linear variable. It shows the definitions are usable, not that the
  thesis holds anywhere wider.

**Item 2, Frank and Gottwald 2018, read in full** (all five sections; figures skimmed).
- *Setting.* Deterministic slow–fast systems in skew-product form: a slow variable driven by a fast chaotic one,
  with the time step tied to the scale separation (Δt = κ ε²).
- *What they show.* The slow variable's long-time statistics under a scheme are those of the homogenized **modified**
  equation, not of the true homogenized equation. For Euler the reduced equation gains a drift term
  E = −(κ/2) h h′ E[f₀²] (their eq. 10) and a changed diffusion. In their example the reduced model is a
  Cox–Ingersoll–Ross equation and "the only difference … is in the parameter β": an error of 16% in the mean.
  Second-order schemes remove the first-order drift term; a second-order Taylor scheme has no drift bias to the next
  order.
- *Against the registration.* "A scheme's error appears as a change in the reduced model's coefficients" (prior 0.5):
  **yes**, stated and demonstrated. "Error defined on the laws of what is observed, relative to a class"
  (prior 0.15): **no**. They also have no tolerance, no fibre or identifiability, no condition number, and no statement
  about which statistics can tell the shift from a change of another parameter.
- *Consequence for the skeleton.* The first fruitfulness candidate (a scheme's error as an equivalent shift of
  reduced coefficients) is **owned** for slow–fast systems, mechanism included: backward error analysis, then
  homogenization. What they do not have is the second candidate (the split into what a record can and cannot show)
  and the condition number. The thesis is smaller by that much.

**Step back (batch done).** Believed now: the definitions work in the smallest world; the declared list has six items,
not four; one fruitfulness candidate has an owner. Not yet touched: similarity (recovery of the two parents) and any
world with a hidden coordinate, which is the first place the split can be non-trivial.

## 2026-11-26 (13:16), the empirical problem, in the user's words

The user, after discussion in the research group (verbatim):

> It's basically being able to determine what are the right order reducing parameters across N scales in multi scale
> (be it spatial or temporal) phenomena (where one is trying to abstract out by order reducing parameters the
> irrelevant micro scale details for each microscale i-1 for corresponding emergent scale i, for i in 1,...,N) without
> any good a priori intuition of what the 'right' spaces of realizations are.
>
> Again, my gut tells me that there is some way to generalize the philosophical content of a backwards error analysis
> of order reducing dynamical fits (fitting a differential model by some order reduced statistic or parameter derived
> from individual forward solutions to the differential model) and then recursively apply a method that meets such
> proper desiderate to "walk up" the nested chains of scale.

Machine reading of it in the skeleton's terms (⟦HAND⟧, not checked; owners from memory):
- One step i−1 → i is one reduction in the sense of the identification note: a map from the finer description to a
  few coefficients, with a fibre of micro details the coarser record cannot show, and a leak.
- The chain is a composition of reductions. Fibres nest and what stays identified shrinks at each step. Tolerances
  pass down through condition numbers, which multiply along the chain.
- "No a priori intuition of the right spaces" is the record-first stance: the coefficients at scale i are whatever
  the scale-i record pins down within tolerance, defined up to a change of coordinates.
- Likely owners, to be scouted before anything is built: the renormalisation group (relevant and irrelevant
  parameters); Machta, Chachra, Transtrum and Sethna 2013 on parameter compression under coarse-graining; Transtrum
  and Qiu on reduction by manifold boundaries (already named in the identification note).

## 2026-11-26 (13:31), a conjecture about conditioning along the chain, in the user's words

> If I had to guess the principle hard uncertain limits one would run into with such a method is that the
> "conditioning" (how much a problem's output changes in response to small changes or errors in the input for a given
> differential model) compounds up scales. But it might turn out that what one is empirically interested in is
> precisely how such poor conditioning at one scale is minimized by scaling at the next scale to create coherence
> across structure to keep things "non pathological" in some real sense

Machine reading (⟦HAND⟧, not checked; owners from memory):
- There are two condition numbers for one reduction, and they are reciprocal. Upward (micro detail → coarse
  behaviour) the sensitivity is small along the directions the reduction forgets. Downward (coarse record → micro
  detail) it is large along the same directions.
- Along a chain both compound. Upward the small factors multiply: more and more detail stops mattering. Downward the
  large factors multiply: less and less can be inferred.
- So the same fact reads as a pathology asked downward and as stability asked upward. The user's "coherence" is the
  upward reading.
- Likely owners: the renormalisation group (irrelevant directions contract under coarse-graining); Machta, Chachra,
  Transtrum, Sethna 2013; in philosophy, Batterman on universality and minimal models.
- Where it should fail: at a transition, where some direction is amplified upward instead of damped.

## 2026-11-26 (13:34), the chain conjecture is parked; batch 2 registered

**Parked on the user's word:** the conjecture about conditioning along a chain of scales, and the multi-scale problem
it serves. "We still need to proceed incrementally to construct the approach … we shouldn't over specify conclusions
and lose the forest for the trees." Nothing is to be tested or concluded about it until the method exists.

**Batch 2 (one item).** Exactness in the next world: two linear variables with noise, one recorded (example C of the
identification note, values (1, 2, 1, 0.5, 1, 1), observed every 0.1). Question: do the definitions of batch 1 carry
over once something is hidden, and what, if anything, must be added?

**Forcedness.** Linear algebra again. A consistency check on the definitions, not evidence for a wider world.

**What would defeat it.** A desideratum that cannot be stated; or a needed object that cannot be either declared or
derived from what is declared.

**Priors** (⟦HAND⟧ reasoning written before the run: the record of x is fixed by four numbers, and independent-noise
models can reach any positive values of them).
- The Euler record of x is exactly the record of some model in the class, so its distance from the class is 0,
  although the full two-variable model leaves the class (correlated noise): 0.7.
- Nothing new has to be declared; the new objects (the fibre, the reduced coefficients) are derived: 0.7.
- The label shift is defined only on the reduced coefficients, and is undetermined along the fibre: 0.9.

## 2026-11-26 (13:35), batch 2: outcome

Numbers from `check_hidden_variable_world.py`; hand reasoning ⟦HAND⟧.
- **The definitions carry over unchanged.** Nothing new had to be declared. Two objects are derived from what is
  declared: the **reduced numbers** (the four numbers that fix the record of x) and the **fibre** (the members of the
  class sharing them).
- **Distance from the class is again 0** (prior 0.7: observed). The Euler record of x is, to 4 × 10⁻¹⁶ over 400 lags,
  the exact record of a model with independent noises, although the full two-variable modified model has correlated
  noise (0.099) and so lies outside the class. What is hidden absorbed the difference.
- **The matching member is not unique** (prior 0.9: observed). Three different members reproduce the Euler record
  exactly. So "the model the simulation really solved" is defined only up to the fibre. What is defined is the shift
  of the reduced numbers: 12%, 18%, 12% and 39%.
- **A fragile target, concretely.** The static response of x to a push takes the values 1.13, 0.57 and 0.28 on those
  three members (1.33 on the model the simulation was run at). The record cannot say which.
- **One currency:** the KL rate of the Euler record from the exact record with the same labels is 0.0027 per
  observation, equal to sampling error for four numbers at about 730 observations.
- **Against the registration:** all three priors as expected; no desideratum failed to be statable.
- **For the method, and no further:** a scheme's error is to be read as (i) a distance from the class and (ii) a shift
  of the reduced numbers. A statement about any quantity that varies along the fibre is not available from the record,
  for a simulation as for nature. This is two linear worlds; nothing is concluded about nonlinear ones or about chains.

**Step back.** Three machine results in a row (batch 1, the full read, batch 2). By the horizon rule the next thing is
the user's own-words pass on the definitions, before the world is widened or the similarity test is begun.

## 2026-11-26 (20:16), set aside on the user's word

Moving the global half of information geometry (a divergence between laws, projection onto a class) into the
identification paper is dropped for now. It stays in the skeleton, where it needs: one world with a non-zero distance
from the class; a reasoned choice of direction for the divergence; and the owners read (Csiszár; Amari; none held).
The paper was retitled today and otherwise left as it is. Work returns to the skeleton.

## 2026-11-26 (20:22), the user's review of section 4a

Verbatim: "there are too many arbitrary objects. It has no continuity to the already existing field of explicandi".

Machine reading: the eight objects were named afresh instead of being taken from the fields that already have them.
That breaks Carnap's similarity requirement (the explicatum must preserve the uses of the concept it replaces) and
this programme's rule "established terms first". Batches 1 and 2 stand as arithmetic; their vocabulary does not.

## 2026-11-26 (20:27), the objects replaced by the field's own, after checking two sources

**Read at the source.**
- Higham, "What is backward error?" (nhigham.com, 25 March 2020): "the backward error is how much the data must be
  perturbed to produce the approximate solution"; "the smallest Δx such that y = f(x+Δx), for some appropriate measure
  of size"; "There can be many Δx satisfying this equation, so the backward error is the solution to a minimization
  problem"; "For some problems a backward error may not exist … one can consider a mixed backward–forward error"; "if
  the backward error can be shown to be of the same size as any uncertainties in the data then y is as good a solution
  as can be expected"; "forward error ≲ condition number × backward error".
- Corless and Fillion, "Backward error analysis for perturbation methods", arXiv:1609.01321v1, §2: the problem as a map
  given by φ(x, y) = 0; the residual r = φ(x, ŷ); "ŷ then exactly solves the reverse-engineered problem"; the task is
  "determining how similar the reference problem ϕ and the modified problems ϕ̂ are, and whether or not the modified
  problem is a good model for the phenomenon being studied"; the residual matters when it "is small compared to data
  errors or modelling errors". Now held: `~/Research/Statistics/identification-through-reduction/notes/literature/corless_fillion_2016/`
  (the paper cites it; no copy was held).

**What the check changed in my proposed mapping.**
- There are two reference problems, not one: simulating (parameters to law) and fitting (record to parameters). The
  linear checks of batches 1 and 2 computed a backward error of the first kind.
- "Distance from the class" is not a residual in general. The field's name for the case is that no backward error
  exists, with a mixed backward–forward error in its place.
- Which data may be perturbed is itself a stated choice (Higham's remark that the definition is "unsymmetric").

**Done.** Skeleton §1 now names backward error as the concept explicated, with the neighbouring exact concepts to be
met and not renamed. §4a lists the field's seven objects with their own words and their reading here; the eight coined
objects are gone. Batches 1 and 2 are reworded in §5; their arithmetic is unchanged.

## 2026-11-26 (20:41), scoped back to the starting aim (user's decision)

- The user: "I feel like we have some goal creep on this skeleton, what did we start out aiming for?", then, after an
  assessment that the broad thesis had thinned to "backward error analysis applies here": "lets scope it back to the
  original backwards error analysis of generalized delay embeddings".
- The broad skeleton is kept as `backward_error_skeleton_broad_superseded.md`. What it established is a finding about
  framing: the right frame for the identification paper is backward error analysis itself.
- The skeleton now holds one question in three parts (without noise; with noise; conditioning), each with what would
  make it fail, and Carnap's tests restated in that scope. The five subject desiderata are dropped from it.
- Out of scope and pointed to: fitting through statistics (the paper), chains of scales (parked).

## 2026-11-26 (20:43), the broad version deleted (user's decision)

`backward_error_skeleton_broad_superseded.md` is deleted on the user's word; it was never committed, so no copy
remains. What it established is recorded in the entries above.

## 2026-11-26 (20:48), batch 3 registered: the definition, and the two reductions, without noise

**Batch (no new shapes while it runs).** From the skeleton's open items, the first two of Carnap's tests in the
noise-free case only.
1. *Exactness.* Write the backward error of a delay record as a definition, saying which data may be perturbed.
2. *Similarity.* Check the two reductions: full state observed with no delays gives the scheme's ordinary backward
   error; no time step gives the embedding theorem.
3. *One check of both on the oscillator* (explicit Euler; implicit midpoint).

**Hand argument written before the check** (⟦HAND⟧).
- Take the record to be the set of observed sequences, (h(x at time nτ)) over n, for x in the invariant set.
- The data that can be perturbed are three: the system, the observable, and the lag (the clock).
- Two records are equal, when each sequence determines its starting state, exactly when the two lag maps are conjugate
  by a change of state that carries one observable to the other. So what a delay record can show is the conjugacy class
  of the lag map, and nothing else.
- Midpoint rule on the linear oscillator: the step map is a function of the same matrix as the flow, so it is the
  exact flow for a slightly different time. Prediction: the whole backward error sits on the lag; system and observable
  unchanged.
- Explicit Euler: the step map expands. No change of observable or lag turns a rotation into an expanding spiral.
  Prediction: no backward error exists on observable and lag; the system has to change.

**Priors.** The definition can be stated with those three perturbable parts: 0.8. Both reductions hold: 0.8. The
midpoint prediction: 0.9. The Euler prediction: 0.9.

**Forcedness.** A linear oscillator is exact algebra. Whatever holds here is a check of the definition on one case.

**What would defeat it.** A reduction that fails; or a case where the definition gives no answer and the field's
"mixed backward–forward error" does not cover it.

## 2026-11-26 (20:48), batch 3: outcome

Numbers from `check_oscillator_backward_error.py` (ω = 1, step 0.1, lag 5 steps).
- **The definition, as it stands** (⟦HAND⟧). The record is the set of observed sequences. The data are the system,
  the observable and the lag. The backward error of a computed record is the smallest change of those three whose
  exact record is the computed one, with a stated restriction on which of the three may change. Equal records, when
  sequences determine states, means conjugate lag maps with the observable carried along.
- **Midpoint rule** (prior 0.9): as predicted. The simulated sequence is the true oscillator's, read at lag 0.499584
  in place of 0.5, to 6 × 10⁻¹⁴ over 400 values. The step map is the true flow for time 0.099917 to 10⁻¹⁶. The whole
  backward error is a clock running slow by 0.083%; system and observable are untouched.
- **Explicit Euler** (prior 0.9): as predicted. Read at any lag the true oscillator misses by 2 × 10⁴: no backward error
  exists on observable and lag, because the lag map expands (modulus 1.025) and a rotation does not. The system must
  change, to growth rate +0.0498 and frequency ratio 0.99669, and that system reproduces the step map to 2 × 10⁻¹⁶.
- **Reduction 1** (full state, no delays): the changed system is the scheme's ordinary modified equation. Holds.
- **Reduction 2** (no time step): the error is 0, and a different system with the observable carried along gives the
  same record to 4 × 10⁻¹⁴. That non-uniqueness is the content of the embedding theorem read from the record. Holds.
- **Against the registration:** all four priors as expected. Nothing fell outside the field's cases: the Euler case is
  "a backward error on those data does not exist", and it does exist once the system may change.
- **Not predicted in the skeleton:** the lag is a third place the error can sit, beside system and observable.
- **Forced.** One linear oscillator. A check of the definition, not a result.

## 2026-11-26 (23:57), batch 4 registered: question 1 on one nonlinear system

**Batch (one item).** The van der Pol oscillator (μ = 1), observed through x, on its limit cycle only, no noise.
Schemes: explicit Euler and Heun, at steps 0.04, 0.02 and 0.01, lag 0.2. "Truth": fourth-order Runge–Kutta at step
0.002.

**Hand argument written before the run** (⟦HAND⟧). To all orders in the step, a scheme is the flow of a modified
system. That system has a limit cycle near the true one, with a slightly different period. On a limit cycle the
time-τ map is a rigid rotation in the phase. So the simulated sequence should be a fixed function of a uniformly
advancing phase. If so, the whole backward error is two things: a clock change (the period) and a change of observable
(the function of phase). Nothing is left for the system, because on a single cycle the rotation rate is the only thing
a change of observable cannot absorb.

**Predictions.**
1. The simulated sequence is a single-valued function of a uniformly advancing phase, to far below the scheme's own
   error (residual under 10⁻⁶ of the amplitude): prior 0.8. It could fail through phase locking, or through my estimate
   of the rotation rate.
2. The clock change shrinks with the step at the scheme's order (halving the step: ×½ for Euler, ×¼ for Heun): 0.85.
3. The change of observable shrinks at the same order: 0.8.

**What would defeat the hand argument.** A residual in prediction 1 that does not fall as the fit is refined: the
sequence is then not a function of phase, and something besides clock and observable has changed.

**If it holds.** It is explained by the hand argument above, so it is no evidence beyond a single cycle. The question
then moves to the smallest case the argument does not reach: two frequencies, or a record that includes transients.

## 2026-11-26 (23:58), batch 4: outcome

Numbers from `check_limit_cycle_backward_error.py`. Truth: period 6.66328686, and its own sequence is a function of
phase to 2.5 × 10⁻¹² of the amplitude (the floor of the method).

| Scheme | Step | Function of a uniformly advancing phase, to | Clock change | Change of observable |
|---|---|---|---|---|
| Euler | 0.04 | 2 × 10⁻¹¹ | +3.20% | 4.47% |
| Euler | 0.02 | 5 × 10⁻¹¹ | +1.53% | 2.19% |
| Euler | 0.01 | 1 × 10⁻¹⁰ | +0.75% | 1.09% |
| Heun | 0.04 | 4 × 10⁻¹¹ | −0.038% | 0.061% |
| Heun | 0.02 | 3 × 10⁻¹² | −0.010% | 0.016% |
| Heun | 0.01 | 1 × 10⁻¹¹ | −0.0026% | 0.0040% |

- **Prediction 1** (prior 0.8): held. The simulated sequence is a function of a uniformly advancing phase to about
  10⁻¹⁰, eight orders below Euler's own error. So the simulated record is the true system's record with two changes
  only: the clock and the observable.
- **Prediction 2** (prior 0.85): held. Halving the step multiplies the clock change by 0.48 and 0.49 (Euler), 0.26 and
  0.255 (Heun).
- **Prediction 3** (prior 0.8): held. The observable change goes by 0.49 and 0.50 (Euler), 0.256 and 0.253 (Heun).
- **As registered, this is explained by the hand argument** (a modified system with a nearby limit cycle; a rigid
  rotation in phase), so it is withdrawn as evidence for anything beyond a single cycle.
- **Relocated.** The smallest cases the argument does not reach: two frequencies, where a clock change can absorb one
  rate and their ratio is left; and a record that includes transients, where the rate of return to the cycle is left
  if the observable must stay smooth.

## 2026-11-27 (00:03), batch 5 registered: two frequencies

**Batch (one item).** Two van der Pol oscillators (μ = 1), the second running faster by the golden ratio 1.618, weakly
coupled (strength 0.05), observed through the sum x₁ + x₂ at lag 0.2, no noise. Scheme: Heun at steps 0.04, 0.02,
0.01. "Truth": fourth-order Runge–Kutta at step 0.002.

**Hand argument written before the run** (⟦HAND⟧). If the motion is quasi-periodic it is a steady rotation in two
phases at once. A change of clock multiplies both rotation rates by the same factor, and a change of observable
changes neither. So their **ratio** is beyond the reach of clock and observable. A scheme with one step for both
oscillators takes relatively larger steps for the faster one, so it shifts the two rates by different amounts.
Prediction: the ratio changes, and that change is a backward error that has to be put on the system.

**Size, from batch 4.** For one oscillator Heun's clock change was about −0.256 × (step)². The faster oscillator sees
a step 1.618 times larger in its own time. So the ratio of rates should change by about
−0.256 × (1 − 1.618²) × (step)² ≈ +0.41 × (step)², ignoring the coupling.

**Predictions.**
1. The simulated sequence is a single-valued function of two uniformly advancing phases, to far below the scheme's
   error (under 10⁻⁵ of the amplitude): prior 0.7. It fails if the two oscillators lock, or if my fit is too coarse.
2. The ratio of the two rotation rates differs from the true ratio, by between 0.3 and 0.5 times (step)²: prior 0.7.
3. That difference quarters when the step is halved: prior 0.8.

**What would defeat the hand argument.** A ratio unchanged to within the method's floor while the single rates change:
the leftover would then not be where the argument puts it.

**Forcedness.** For uncoupled oscillators the outcome is forced by batch 4. The weak coupling makes the torus a
single object and not a product, so the check is slightly more than a restatement, but only slightly.

## 2026-11-27 (00:04), batch 5: outcome

Numbers from `check_two_frequency_backward_error.py`. True rates per lag 0.030812176 and 0.049376201, ratio 1.602490.

| Heun step | Period changes (slow, fast) | Change in the ratio of rates | as a multiple of (step)² | Change of observable |
|---|---|---|---|---|
| 0.04 | −0.039%, −0.096% | +5.65 × 10⁻⁴ | 0.353 | 1.1 × 10⁻³ |
| 0.02 | −0.010%, −0.026% | +1.57 × 10⁻⁴ | 0.392 | 3.0 × 10⁻⁴ |
| 0.01 | −0.0026%, −0.0067% | +4.09 × 10⁻⁵ | 0.409 | 8.3 × 10⁻⁵ |

- **Prediction 2** (prior 0.7): held. The ratio of the two rates changes, by 0.35 to 0.41 times (step)², inside the
  registered range 0.3 to 0.5 and approaching the 0.41 computed beforehand from batch 4.
- **Prediction 3** (prior 0.8): held. Halving the step multiplies the change by 0.277 and 0.261.
- **Prediction 1** (prior 0.7): **not met as registered.** The threshold was 10⁻⁵ of the amplitude. With the first fit
  (mixed harmonics to 5) the residual was 3.9 × 10⁻³, for the truth as well as for every scheme. With a finer fit
  (mixed harmonics to 12) it fell to 3.4 × 10⁻⁵ for the truth and 3.5 to 4.4 × 10⁻⁵ for the schemes. So the residual is
  the fit's own floor and falls as the fit is refined, which is the opposite of the registered defeating outcome; but
  the method cannot certify single-valuedness below 3.5 × 10⁻⁵, and the observable change at step 0.01 is only about
  twice that floor.
- **What this adds.** The first case with something left over. A change of clock fixes one rate; a change of
  observable fixes none; the ratio stays shifted. On this record the backward error cannot be put on clock and
  observable alone: the system has to change, by the amount in the table.
- **Explained by hand**, and sized in advance from the one-oscillator result, so it is not evidence beyond
  quasi-periodic motion. The coupling made little difference to the size.

**Step back.** Three machine results in a row (batches 3, 4, 5). Believed now, without noise: the backward error of a
delay record has three places to sit, and what cannot be moved to clock or observable is a short list of numbers
(here one ratio). Untouched: a record with transients; chaos; noise (question 2); conditioning (question 3); any
statement in general. Next is the user's read, before more is built.

## 2026-11-27 (00:06), the step-back rule is suspended for this work; batch 6 registered

**On the user's word:** "drop that rule for now. Lets proceed". The stop after three machine results is suspended for
this hub until the user says otherwise. Registration before each run, and dated outcomes, continue.

**Batch 6 (one item): a record that includes the approach to the cycle.** One van der Pol oscillator (μ = 1), as in
batch 4, but asking what a record shows when it starts off the limit cycle.

**Hand argument written before the run** (⟦HAND⟧). Near an attracting cycle the motion is a steady rotation in the
phase together with a steady decay of the distance from the cycle. A record of the approach therefore shows two
numbers: the rotation per lag and the decay per lag. A change of clock scales both together. So one number is beyond
the reach of the clock: the decay over one full turn (the contraction per period). A change of observable cannot alter
it either, provided the observable stays smooth; a merely continuous change could, since any two attracting cycles look
alike to a continuous change of coordinates. Prediction: the scheme shifts the contraction per period, and that shift
is a backward error that must be put on the system, unless one allows rough observables.

**How it is measured.** For the true system: the period times the time-average of the divergence of the vector field
along the cycle. For a scheme: the average of the log-determinant of its step map along its invariant curve, per turn.

**Predictions.**
1. The contraction per period of each scheme differs from the true one: prior 0.85.
2. The difference shrinks at the scheme's order (halving the step: ×½ Euler, ×¼ Heun): prior 0.8.

**What would defeat it.** A contraction per period that agrees with the truth to the method's floor while the period
itself is shifted: the rate of return would then be absorbed by the clock after all.

**Not checked by this run:** that a finite record actually resolves the decay; that is the hand part.

## 2026-11-27 (00:07), batch 6: outcome; batch 7 registered (question 2, the first case with noise)

**Batch 6.** Numbers from `check_transient_backward_error.py`. Truth: contraction per period 7.058933 (rate of return
1.059377 per unit time).

| Scheme | Step | Period change | Change in contraction per period |
|---|---|---|---|
| Euler | 0.04 | +3.20% | +18.9% |
| Euler | 0.02 | +1.53% | +8.7% |
| Euler | 0.01 | +0.75% | +4.2% |
| Heun | 0.04 | −0.038% | −0.175% |
| Heun | 0.02 | −0.010% | −0.044% |
| Heun | 0.01 | −0.0026% | −0.011% |

- Prediction 1 (prior 0.85): held. The contraction per period is shifted, by several times the shift in the period.
- Prediction 2 (prior 0.8): held. Ratios on halving: 0.459, 0.480 (Euler); 0.253, 0.251 (Heun).
- So a record that includes the approach to the cycle has one number left over that no clock can absorb. A smooth
  change of observable cannot absorb it either; a merely continuous one could (hand part, not tested). The definition
  therefore needs the regularity of the allowed observable stated as part of the measure of size.
- Explained by hand, so no evidence beyond a single attracting cycle.

**Batch 7 (one item): noise.** A particle in a double well, dX = (X − X³) dt + 0.7 dW, simulated by Euler–Maruyama at
steps 0.04, 0.02, 0.01; the record is the pair (X now, X one lag of 0.2 later) in the stationary regime. Because the
simulated sequence is a Markov chain, this pair law fixes the law of every longer window.

**Hand argument written before the run** (⟦HAND, unverified⟧; I expect it to agree with Shardlow 2006 and Zygalakis
2011, which are not held). Expanding one Euler–Maruyama step against the exact semigroup to second order in the step δ
gives a first-order modified generator that is again a diffusion:
drift a − (δ/2)(a a′ + σ² a″/2), squared noise σ²(1 − δ a′).
With a = x − x³ this has state-dependent noise, σ²(1 − δ + 3δx²): the nearby problem lies outside the class of
constant-noise models. In one dimension a state-dependent noise is a constant one seen through a changed coordinate,
so that part can again be moved to the observable (hand remark, not tested here).

**Predictions**, with the pair laws computed on a grid, not by sampling.
1. The distance (total variation) between the simulated pair law and the original system's halves when the step
   halves: prior 0.85.
2. The distance to the modified system's pair law is much smaller and quarters when the step halves: prior 0.65. It
   fails if my modified generator is wrong, or if the grid's own error is as large as the effect.

**What would defeat the hand argument.** A distance to the modified system that is no smaller than the distance to
the original, or that only halves.

**Method floor.** "Exact" laws are built from many small Euler–Maruyama substeps with one Richardson extrapolation; the
floor is reported by comparing two refinement levels.

## 2026-11-27 (00:08), batch 7: outcome

Numbers from `check_noise_backward_error.py` (laws on a grid of 1,401 points; nothing sampled).

| Step | Distance of the simulated pair law from the original system | from the modified system |
|---|---|---|
| 0.04 | 2.13 × 10⁻² | 1.96 × 10⁻³ |
| 0.02 | 1.05 × 10⁻² | 4.99 × 10⁻⁴ |
| 0.01 | 5.24 × 10⁻³ | 1.26 × 10⁻⁴ |

- Prediction 1 (prior 0.85): held. Ratios on halving the step: 0.494, 0.497.
- Prediction 2 (prior 0.65): held. Ratios 0.255, 0.253, and the distance is 11 to 41 times smaller than to the
  original.
- **Method floor.** The figure the script prints as a floor is not one: it compares two un-extrapolated levels and
  takes the worst starting point, far out in the tails. Measured properly, the same law built at two refinement levels
  differs by 2.6 × 10⁻⁶ (step 0.04) and 1.8 × 10⁻⁷ (step 0.01), far below every entry in the table.
- **What this says.** To first order in the step, the law of the simulated record is the exact law for a nearby
  stochastic system, and the hand-derived modified drift and noise are that system. The nearby system has
  state-dependent noise, so it lies outside the constant-noise class the simulation was written in.
- **What it does not say.** Nothing beyond first order; nothing about a scheme that clips; nothing in more than one
  dimension, where state-dependent noise cannot in general be moved to the observable. The modified generator is
  ⟦HAND⟧ and has not been compared with the literature it should match.

## 2026-11-27 (00:12), batch 8 registered: a scheme that clips

**Batch (one item).** A noisy variable that must stay non-negative, dX = −(X − 0.3) dt + 0.7 dW with a reflecting wall
at 0. Simulated by Euler–Maruyama with clipping (a negative value is set to 0), at steps 0.04, 0.02, 0.01, 0.005.
This is the smallest analogue of the rule in the brain-network code that keeps the firing rate from going negative.

**Hand argument written before the run** (⟦HAND, unverified⟧; the constant is from memory of the "continuity
correction" for random walks at a barrier, which I believe is owned by Siegmund, by Asmussen–Glynn–Pitman 1995 and by
Broadie–Glasserman–Kou 1997; none is held or read).
- Clipping parks the variable exactly at 0 with positive probability. So the simulated law has a point mass at the
  wall, of size proportional to the square root of the step. No ordinary diffusion has one. In a measure that sees
  point masses, a backward error therefore does not exist among ordinary diffusions, and the unavoidable mismatch
  shrinks only as the square root of the step.
- Away from the wall, the simulated law should be that of the same system with the **wall moved outward**, to
  −0.5826 × 0.7 × √step. That would be a backward error on a piece of the data nobody thinks of as data: where the
  wall is.

**Predictions** (laws on a grid; nothing sampled).
1. The point mass at 0 shrinks by about 0.71 when the step halves: prior 0.8.
2. The simulated stationary mean is below the true reflected system's, by an amount that shrinks by about 0.71 when
   the step halves: prior 0.7.
3. Against the system with the wall moved to −0.5826 × 0.7 × √step, the difference in the mean is several times
   smaller and shrinks faster (by 0.55 or less per halving): prior 0.55.

**What would defeat it.** If prediction 3 fails, the square-root term is not a displaced wall, or my constant or its
sign is wrong. If 1 and 2 fail, the order is not one half.

**Method.** The true reflected system's transitions use the closed form for reflected Brownian motion with the drift
frozen over a substep, then one Richardson extrapolation. The floor is measured by building the same law at two
refinement levels.

## 2026-11-27 (00:13), batch 8: outcome

Numbers from `check_clipping_backward_error.py`.

**A repair before scoring.** The first run built the true reflected system's law from substeps tied to the simulation
step. They became too fine for the grid, and the reference was not converged (floor 1.2 × 10⁻³ in the mean; the
comparison with the moved wall changed sign and grew: +0.0044, +0.0015, −0.0010, −0.0040). The reference does not
depend on the simulation step, so the second run builds it once from substeps of fixed length. Floor then: 1.8 × 10⁻⁴
in the mean, 7.4 × 10⁻⁵ in the lag covariance. The point masses were identical in both runs. Scored on the second run:

| Step | Point mass at 0 | Mean minus true system | Mean minus moved-wall system | Lag covariance minus true | minus moved-wall |
|---|---|---|---|---|---|
| 0.04 | 0.0817 | −0.0331 | +0.0046 | +0.0102 | −0.0003 |
| 0.02 | 0.0595 | −0.0248 | +0.0023 | +0.0071 | −0.0003 |
| 0.01 | 0.0430 | −0.0183 | +0.0010 | +0.0050 | −0.0002 |
| 0.005 | 0.0309 | −0.0133 | +0.0004 | +0.0035 | −0.0002 |

- Prediction 1 (prior 0.8): held. The point mass shrinks by 0.728, 0.723, 0.719 per halving.
- Prediction 2 (prior 0.7): held. The simulated mean is below the true one; the gap shrinks by 0.749, 0.738, 0.729.
- Prediction 3 (prior 0.55): held. Against the system with its wall at −0.5826 × 0.7 × √step the gap in the mean is 7
  to 32 times smaller and shrinks by 0.49, 0.46, 0.41 per halving; in the lag covariance it is about 35 times smaller
  and within a few floors of zero.
- **What this says.** For a clipped scheme the leading error is of order the square root of the step, and most of it
  is a backward error on the position of the wall. What is not absorbed that way is of higher order, plus a point mass
  at the wall that no ordinary diffusion has.
- **What it does not say.** One dimension, one linear drift. The constant and the reading as a moved wall are from
  memory of the random-walk literature (Siegmund; Asmussen, Glynn and Pitman; Broadie, Glasserman and Kou), unread.
  Nothing has been checked on the brain-network scheme, which clips inside a two-stage step with noise on two variables.

## 2026-11-27 (00:16), batch 9 registered: question 3, conditioning

**Batch (one item).** The van der Pol cycle of batch 4, Heun at step 0.04. The quantity read off the record is the
phase (where on the cycle the system is), from a delay vector of two values, at lags from 5% to 95% of the period.

**Hand argument written before the run** (⟦HAND⟧). Batch 4 put the scheme's error on the clock and on the observable.
Once the clock is matched, the change of observable displaces each simulated delay vector from the true delay curve
by at most √2 times the change of observable. Reading a phase from a displaced point errs by that displacement divided
by the speed at which the delay curve is traced. So the error in the phase should be at most the condition number
(one over the slowest speed along the curve) times the backward error. The slowest speed vanishes when the lag makes
both entries of the delay vector turn around at once, which for this oscillator is a lag of half a period.

**Predictions.**
1. At every lag where the condition number is below 50, the largest error in the phase is at most 1.2 times the
   condition number times √2 times the change of observable: prior 0.8.
2. The condition number, and the error in the phase, are largest near a lag of half a period: prior 0.8.
3. Nothing in the outcome goes beyond the known amplification of a small disturbance of the observations (Casdagli
   et al. 1991, not held). By the skeleton's own test for question 3 that counts as the question failing to yield
   anything of its own: prior 0.8.

**What would defeat the hand argument.** A phase error well above the bound at a well-conditioned lag.

## 2026-11-27 (00:17), batch 9: outcome

Numbers from `check_conditioning_backward_error.py`. Change of observable for Heun at step 0.04: 0.061% of the
amplitude. (The first run read the phase only to the grid spacing, 2.4 × 10⁻⁴ of a turn, as large as the errors; the
second refines below it. Scored on the second.)

| Lag ÷ period | Condition number | Largest phase error (turns) | Bound | Error ÷ bound |
|---|---|---|---|---|
| 0.05 | 0.38 | 4.1 × 10⁻⁴ | 6.6 × 10⁻⁴ | 0.62 |
| 0.10 | 0.25 | 2.4 × 10⁻⁴ | 4.3 × 10⁻⁴ | 0.55 |
| 0.20 | 0.16 | 9.8 × 10⁻⁵ | 2.8 × 10⁻⁴ | 0.35 |
| 0.30 | 0.16 | 9.8 × 10⁻⁵ | 2.8 × 10⁻⁴ | 0.35 |
| 0.40 | 0.25 | 2.4 × 10⁻⁴ | 4.3 × 10⁻⁴ | 0.55 |
| 0.48 | 0.82 | 8.6 × 10⁻⁴ | 1.4 × 10⁻³ | 0.60 |
| 0.50 | 86 | 3.9 × 10⁻² | 1.5 × 10⁻¹ | 0.26 |

(The table is symmetric about 0.5, as the oscillator is.)

- Prediction 1 (prior 0.8): held. At the 14 lags with condition number below 50 the phase error is at most 0.62 of
  the bound.
- Prediction 2 (prior 0.8): held. Both peak at a lag of half a period: condition number 86, phase error 0.039 of a
  turn (14 degrees) from a change of observable of 0.061%.
- Prediction 3 (prior 0.8): held, which means **question 3 fails by the skeleton's own test.** The condition number
  here is the reconstruction literature's amplification factor and nothing more. What the backward-error reading adds
  is one line: a scheme's change of observable is amplified exactly as observation noise of that size would be.
- A consequence for question 1: "an error moved onto the observable costs nothing" is true of the record and false of
  anything read from it at a badly conditioned lag.

## Where the three questions stand after batches 3 to 9
1. **Without noise:** answered in the cases tried, each by a hand argument that also predicted the numbers. The error
   sits on clock, observable and system; what cannot leave the system is a short list (nothing on one cycle; a ratio of
   rates; a contraction per period). Chaos and more than one hidden dimension untried.
2. **With noise:** first order, one dimension: a nearby stochastic system exists and is outside the model class; for a
   clipped scheme the leading term is a moved wall and a point mass has no counterpart. Both match results that are
   owned and unread here.
3. **Conditioning:** nothing of its own.

Every piece found so far has an owner or a short hand explanation. What is this hub's own, if anything, is the
arrangement: one definition with three places for the error to sit and a list of what cannot be moved.

## 2026-11-27 (00:20), batch 10 registered: chaos

**Batch (one item).** The Lorenz system at its standard values, Heun's scheme. Question 1 again: can the scheme's
error be put on clock and observable?

**Hand argument written before the run** (⟦HAND⟧). A chaotic attractor carries infinitely many unstable periodic
orbits. A change of clock multiplies all their periods by one factor; a change of observable changes none. A scheme
is the flow of a modified system, and there is no reason for it to stretch every orbit's period by the same factor.
Prediction: the relative period changes differ from orbit to orbit, so no clock serves them all, and the error cannot
be moved off the system. The list of what cannot be moved is then not short: it has an entry for every orbit, and the
compact description is the classical one, the modified system itself.

**Method, and its limit.** The scheme is not run on the unstable orbits (its own counterparts of them are invariant
curves that are hard to compute). Its first-order modified system is used in its place: for Heun,
f + h²( f″(f, f)/12 − f′f′f/6 ), the form read in Frank and Gottwald 2018, eq. 17. This stand-in is first validated
on the van der Pol cycle, where the scheme's own period change is known from batch 4. Periodic orbits are found by
Newton's method; starting points for the Lorenz orbits are from memory of Viswanath 2003 and are accepted only if
Newton converges.

**Predictions.**
1. On van der Pol the modified system's period change matches the scheme's measured one to within 3% at step 0.01:
   prior 0.8.
2. On Lorenz the relative period changes of the orbits found differ from one another by more than 2% of their mean:
   prior 0.75.

**What would defeat the hand argument.** Period changes equal across orbits to the method's floor: a single clock
would then do, and chaos would be no different from one cycle.

## 2026-11-27 (00:21), batch 10: outcome

Numbers from `check_chaos_backward_error.py`.

**Validation of the stand-in on van der Pol** (prediction 1, prior 0.8): held. The modified system's period change is
1.087, 1.040 and 1.0195 times the scheme's own at steps 0.04, 0.02, 0.01: within 3% at 0.01, and the gap halves with
the step, as a next-order term should.

**Lorenz.** All four starting points from memory converged at once (Newton residuals 10⁻¹¹ or better); periods
1.558652211, 2.305907264, 3.023583703, 3.084276776.

| Orbit | Period change ÷ step², at step 0.01 | at step 0.005 |
|---|---|---|
| AB | −11.75 | −11.79 |
| AAB | −11.89 | −11.92 |
| AAAB | −12.06 | −12.09 |
| AABB | −11.80 | −11.83 |

- Prediction 2 (prior 0.75): held, narrowly. The four relative period changes differ by 2.6% of their mean, against a
  registered threshold of 2%. The spread is the same at both steps and far above the solver's floor, so it is a
  property of the modified system.
- **Reading.** No single clock serves all four orbits, so in a chaotic system the error cannot be moved wholly off
  the system: the list of what is left has an entry per orbit. But the entries are nearly equal. About 97% of the
  period error is one common clock change (about −11.9 × step²), and only a few percent of it is orbit-specific.
- **Limits.** The scheme itself was not run on these orbits; its first-order modified system stood in, and that
  stand-in is itself about 2% off at step 0.01 on van der Pol. The statement is therefore about the leading
  coefficients as the step goes to zero, which agree between the two steps to 0.3%. Four short orbits only. Periods
  only: the orbits' instability rates, which a clock change also cannot fix, were not computed.

## 2026-11-27 (00:31), toward writing theory: a fourth scout, and the one elementary statement

The user asked whether there is enough to write core theory. Assessment given: not yet. Two blockers: the numerical-
dynamics literature was never searched, and nothing is stated in general. Agreed order: (1) one scout on numerical
dynamics; (2) write the definition and statements precisely; (3) prove the record-equality statement by hand and check
it in Lean. The scout is out (statements S1 to S8: invariant curves and period shifts; conjugacy of a scheme with the
true flow; shadowing with time rescaling; tori; Floquet multipliers; unstable periodic orbits; the modified equation
for Euler–Maruyama; the moved wall).

**The statement and its hand proof** (⟦HAND⟧, written before the Lean check).
Setting: state sets X and X′ with lag maps T and T′, and observables h and h′ into a common set of values. The observed
sequence from x is n ↦ h(Tⁿx). The record is the set of observed sequences.
*Claim.* If each state is determined by its observed sequence, in both systems, then the two records are equal if and
only if there is a one-to-one correspondence c between X and X′ with c∘T = T′∘c and h′∘c = h.
*Proof.* If c exists, the sequence from c(x) in the second system is the sequence from x in the first, by induction on
n; so the records are equal (this direction needs no assumption). Conversely, with equal records send x to the unique
x′ with the same sequence. Then h′(c x) = h(x) is the 0th entry. Shifting a sequence is applying the lag map, so the
sequence from T′(c x) equals that from c(T x), and uniqueness gives T′(c x) = c(T x). ∎
*What would break it.* Without the assumption, a two-state system that never moves, seen through a constant
observable, has the same record as a one-state system, and there is no one-to-one correspondence.

## 2026-11-27 (00:32), the record-equality statement: Lean check and card

`DelayRecord.lean` (this folder; not part of the Lean project) compiled with exit code 0 under the project's Lean and
Mathlib and its build options, no warnings or errors from the file, no `sorry` (lake printed only its ten usual
notices that packages have local changes). The `#check` printed the statement below and the axiom guard
passed (`propext`, `Classical.choice`, `Quot.sound` only). Compiled by `lake env lean`, not `lake build`, since the
file is outside the project.

**Card (for the user's read; unread until then, so not to be cited as formalised).**

| | |
|---|---|
| Sentence | If each state is determined by its observed sequence, in both systems, the two records are equal if and only if there is a one-to-one correspondence c of states with c∘T = T′∘c and h′∘c = h. |
| Lean statement | `record_eq_iff (T : X → X) (h : X → O) (T' : X' → X') (h' : X' → O) : Function.Injective (seq T h) → Function.Injective (seq T' h') → (record T h = record T' h' ↔ ∃ c : X ≃ X', (∀ x, c (T x) = T' (c x)) ∧ ∀ x, h' (c x) = h x)` |
| Definitions under it | `seq T h x := fun n => h (T^[n] x)` (the sequence h(x), h(Tx), h(T²x), …); `record T h := Set.range (seq T h)` (the set of those sequences). `X ≃ X'` is Mathlib's bijection with a two-sided inverse. |
| Witnesses in the file | The hypotheses can hold (identity observable). Without them the statement fails (two still states under a constant observable against one state). |

**What the Lean statement does not say.**
- Sets and maps only. No topology, no smoothness, no measure: c is a bare bijection. The batches needed c near the
  identity and of stated regularity (batch 6); none of that is here.
- One-sided sequences, lag fixed in advance and hidden inside T. A change of lag is a change of T.
- "Each state is determined by its observed sequence" is the embedding property, assumed, not derived.
- The one-direction lemma `record_eq_of_conj` needs no assumption.

**Standing.** Elementary. It says a system whose states are determined by their observed sequences is a copy of the
shift on its record; I expect that to be folklore in symbolic dynamics and in the derived-state literature (Knight;
Shalizi and Crutchfield), not something of ours. Its use here is as the fixed point the definition of backward error
rests on.

## 2026-11-27 (00:36), two corrections to the record-equality statement before anything is built on it

Both raised by the advisor's review of this session, both checked here.

**1. The Lean statement is too weak to be the fixed point: it allows any bijection** (⟦HAND⟧).
Test on the batch 3 oscillator. Explicit Euler's lag map is an expanding spiral; the true lag map at a lag that is not
a rational fraction of the period is a rotation. As bare maps of the plane each is a bijection with one fixed point
and a continuum of orbits, every one of them infinite. Two bijections with the same number of orbits of each length
are conjugate by a bare bijection. So by `record_eq_of_conj` the Euler record **is** the true system's record through
some observable, a wild one. The batch 3 line "with explicit Euler no backward error exists on observable and lag" is
therefore true only once the correspondence must be continuous (a continuous one would carry a closed orbit closure
onto a spiral, which it cannot). Batch 6 found the same thing one level up (continuous against smooth).
- Consequence for the definition: it must be indexed by the regularity allowed to the correspondence (bare,
  continuous, smooth, near the identity). Conjecture to write next, not yet stated carefully: what cannot be moved off
  the system at a given level is exactly the conjugacy invariants of that level, up to the one-parameter change of
  lag. The batches line up with it: growth against rotation, periods and the ratio of two rates at the continuous
  level; contraction per period at the smooth level only.
- The card's "Standing" line is amended by this entry: the statement is the bare level of a ladder, not the fixed point.

**2. The backward-error question is one-sided, and its answer needs no assumption.** Given the true system and a
computed record R: is R the record of the true system through *some* observable? Hand proof (⟦HAND⟧): yes exactly when
there is a map π from states onto R under which applying the lag map shifts the sequence. (If h exists take π = the
observed sequence. If π exists take h = the first entry of π.) Lean: `exists_observable_iff` in `DelayRecord.lean`,
compiled exit 0, axiom `Quot.sound` only (no choice). Statement as printed:
`(∃ h, record T h = R) ↔ ∃ π, Set.range π = R ∧ ∀ x n, π (T x) n = π x (n + 1)`.
- So "each state is determined by its observed sequence" (the embedding assumption, which is an assumption about the
  hidden system) is needed only to turn "onto" into "one-to-one". The assumption-free form is the primary statement
  for an observation-first treatment; `record_eq_iff` is its corollary. Same card status: unread, not to be cited as
  formalised. Same standing: elementary, expected folklore (a system is a factor onto the shift on its record).

**3. Batch 8, a caution on its last row.** At step 0.005 the gap in the mean against the moved-wall system
(4.2 × 10⁻⁴) is about two floors (1.8 × 10⁻⁴). The "32 times smaller" and the last ratio 0.41 rest on that row and are
not to be carried forward; the first three rows (7, 11 and 18 times smaller; ratios 0.49, 0.46) stand.

## 2026-11-27 (00:36), fourth scout (numerical dynamics): report, scored

Report in the session; summary in `notes/literature_review/BEA_DELAY_EMBEDDING_SOURCE_CHECK_2026-11-26.md` (round 4).
The scout read two sources (Asmussen, Glynn and Pitman 1995; the Abdulle, Cohen, Vilmart and Zygalakis report). The
rest is from its memory and is **secondary, unverified**.

| My statement | Scout | Standing |
|---|---|---|
| S1 a scheme's orbit near a cycle is conjugate to a rotation | invariant curve: owned (Beyn 1987; Eirola 1988). "Conjugate to a rotation": **wrong as stated**; the circle map can phase-lock on open sets of the step; rotation only up to an exponentially small term | disputes batch 4's reading. Sent to a fresh hostile check (`CYCLE_ROTATION_REVERSAL_CHECK.md`) before anything is propagated. Batch 4's registration had named phase locking as a way to fail. |
| S2 conjugacy of scheme and true flow | owned for flows without periodic orbits (Garay 1994, abstract read; Garay 1996 and Li 1997 not seen). Periodic orbits obstruct through the rotation number | owned; hypotheses unconfirmed |
| S3 shadowing allows a change of clock | standard (Anosov; Bowen; Coomes, Koçak and Palmer 1995; Pilyugin) | owned, textbook |
| S4 frequency ratio on a torus | right, elementary; missing hypothesis: the torus may not persist at resonant ratios (Shang 1999; Dieci and Lorenz 1995) | owned; my batch 5 needs that hypothesis |
| S5 contraction per period | invariant under smooth, not under continuous, correspondence; changes at the scheme's order | owned, textbook |
| S6 unequal period changes in chaos | no owner found for a criterion for when the modified system is a pure change of clock, nor for Lorenz orbit periods against step | not found (one scout, from memory) |
| S7 modified equation for Euler–Maruyama | **agrees**, signs and factors, by the scout's independent re-derivation. Not quoted from Shardlow or Zygalakis (neither opened). Hypotheses: one dimension, additive noise, smooth drift, step × drift slope below 1, weak sense | two independent derivations agree; the owners remain unread |
| S8 the moved wall | **agrees**, read at source by the scout: Asmussen, Glynn and Pitman 1995, Theorem 2, constant −ζ(½)/√(2π) ≈ 0.5826, for reflected Brownian motion with constant drift; the simulated path lies below the true one, i.e. wall moved outward. Caution: this is for the mean; path by path the shift is random | agrees in constant and direction; not read by me; my case has a non-constant drift |

## 2026-11-27 (04:43), REVERSAL (partial), confirmed: batch 4's reading of the cycle

**Old reading (batch 4 outcome, and skeleton §6).** On a single cycle the simulated record is the true system's record
with a changed clock and a changed observable, and "nothing is left for the system".
**Now.** That is exact only at steps where the scheme's motion round its closed curve does not lock. At other steps the
scheme locks onto a finite repeating orbit, and there the reading is false. The locked windows of step size are
thinner than any power of the step, so the reading holds to all orders, and up to a term of size exp(−c/step).

Fresh hostile check: `CYCLE_ROTATION_REVERSAL_CHECK.md` (registration before runs; script
`check_cycle_phase_locking.py`, through batch 4's own stepping code). What it observed:
- Heun locks at every rotation 1/q tried, q = 16 to 60. At 1/22 the window is the steps 0.3016402 to 0.3020746:
  inside it nine step values return to the same point after 22 steps bit for bit; a sink orbit (multiplier 0.934) and
  a saddle orbit (1.068) sit on the curve.
- Window widths: 2.5 × 10⁻² (q = 16), 4.3 × 10⁻⁴ (22), 5.6 × 10⁻⁹ (40), 1.9 × 10⁻¹⁴ (60). Fit over ten decades:
  ln width = 6.14 − 4.18/step (Heun); −4.37/step (Euler). Extrapolated, not measured: 10⁻⁴³ at step 0.04.
- Batch 4's residuals (about 10⁻¹⁰) do not discriminate: they are rounding of the fitted rotation rate, and the same
  test reads 1.9 × 10⁻¹¹ inside the 1/40 window.
- The scout's objection also overreached: once locked, the limiting record is periodic and is reproduced by a rational
  clock and an observable pinned at q points.
- Hypotheses batch 4's argument left out: the scheme's closed curve must exist (it breaks above step ≈ 0.44 for Heun);
  a smooth change of observable needs an arithmetic condition on the rotation number (from the checker's memory).

**What the old batches still show.** Batch 4's numbers stand as measured. Batches 5, 6, 9 and 10 used steps of 0.04
and below, where the extrapolated windows are far below rounding; their hand arguments inherit the same qualification
(true to all orders, not exactly).

**What it means for the definition.** An exact backward error on clock and observable does not exist on open sets of
step sizes, even in the simplest nonlinear case. This is the field's own "a backward error may not exist" (Higham),
and the field's own repair applies: a backward error to a stated order, or a mixed backward and forward error.

**Propagated to:** skeleton §6 (cycle bullet) and §7. Not asserted elsewhere (Compass and the paper do not carry it).

## 2026-11-27 (04:45), three qualifications to the entry above (after the advisor's review)

1. **"The scout's objection also overreached" holds only with no restriction on the observable** (⟦HAND⟧; the checker
   did not run this test as registered, it argued it by hand). On the true cycle with a continuous observable, the map
   from starting state to observed sequence is continuous, so the record is a connected set of sequences. A locked
   record is q ≥ 2 separate sequences, which is not connected. So the locked record is the true cycle's record only
   through a discontinuous observable, or after the state set is cut down to q points, which is a change of system.
   With a continuous observable the scout was right.
2. **"Thinner than any power of the step" is a fit plus a recalled theorem.** Measured: window widths at rotations
   1/q for steps between 0.11 and 0.44, falling as exp(−4.18/step) over ten decades. That it continues to smaller
   steps is the exponentially small remainder of backward error analysis for analytic systems (Hairer, Lubich and
   Wanner, ch. IX; recalled, not read).
3. **Where the windows sit: unverified.** Windows were measured only at rotations 1/q. For a typical family of maps
   of a circle one sits at every rational rotation (recalled, not checked here). If so the windows are dense in the
   step: an exact backward error on clock and continuous observable would fail arbitrarily close to every step, on a
   set of very small total length.

## 2026-11-27 (04:51), batch 11 registered: the parked note's measure of size, tried on the double well

**Source.** The user's parked note `archive/articles/theory/measure_conjugacy.tex` (April 2026; recorded verdict in
`notes/knowledge_map/knowledge_map_body.tex` line 498: its theorem is true by definition). Its proposal for a size:
the Kullback–Leibler divergence between the law of (a delay vector, the next one) under two systems, with a Fisher
quadratic form as its local approximation. The skeleton has no measure of size yet. The user: "lets try it out and see
if it works".

**Batch (one item).** Batch 7's case: the double well under Euler–Maruyama, lag 0.2, steps 0.04, 0.02, 0.01. Laws on
a grid, nothing sampled. Divergence of the pair law (value now, value one lag later), split by the chain rule into a
part from the stationary law and a part from the transition law.

**What "works" would mean here.** As a size for a backward error it should (a) be small exactly when the nearby system
reproduces the record, (b) be computable from the scheme's modified equation, and (c) behave as a squared distance
for small steps, so that a quadratic form on the changes of drift and noise describes it.

**Hand argument before the run** (⟦HAND⟧). For nearby laws the divergence is half a squared distance. Batch 7 found the
distance from the original system proportional to the step and from the modified system proportional to its square.
So the divergence should go as the step squared and as its fourth power.

**Predictions.**
1. Divergence of the simulated pair law from the original system's falls by a factor 3.5 to 4.5 per halving: prior 0.8.
2. From the modified system's it falls by a factor 10 to 22 per halving, unless the floor is reached: prior 0.6.
3. The divergence from the original system is, within 10% at step 0.01, the divergence between the modified system
   and the original: prior 0.7. If so the size of the backward error can be computed from the modified equation alone.
4. The two directions of the divergence agree within 10% at step 0.01 (the quadratic regime): prior 0.8.

**Not run, because forced** (⟦HAND⟧).
- Windows longer than a pair add nothing new for this case: the simulated sequence and both diffusions are Markov at
  the lag, so the divergence for n lags is the stationary part plus n times the transition part.
- Without noise the transition laws are point masses and the divergence is 0 or infinite. The parked note's size is
  unusable there, as said to the user before the run.
- The clipped scheme of batch 8: its law has a point mass at the wall, so its divergence from any ordinary diffusion
  is infinite. Against the moved-wall system it is infinite in both directions, since that system also puts mass
  below zero where the scheme has none. Yet the moved wall matched the mean 7 to 18 times better than the true wall.
  So this size cannot see the one backward error batch 8 found.

**What would defeat it.** Prediction 3 failing: the size would not be computable from the modified equation.
Prediction 1 or 4 failing: no quadratic regime at these steps, so no Fisher form.

## 2026-11-27 (04:51), batch 11: outcome

Numbers from `check_divergence_as_size.py` (batch 7's functions loaded, not retyped; one run per value). Floor between
refinement levels: 1.3 × 10⁻¹⁰, 7.2 × 10⁻¹², 4.3 × 10⁻¹³.

| Step | Simulated from original | of which transition part | Simulated from modified | Modified from original | First ÷ third | Other direction ÷ first |
|---|---|---|---|---|---|---|
| 0.04 | 2.22 × 10⁻³ | 1.48 × 10⁻³ | 4.21 × 10⁻⁵ | 1.70 × 10⁻³ | 1.30 | 0.92 |
| 0.02 | 5.26 × 10⁻⁴ | 3.51 × 10⁻⁴ | 2.84 × 10⁻⁶ | 4.60 × 10⁻⁴ | 1.14 | 0.96 |
| 0.01 | 1.28 × 10⁻⁴ | 8.54 × 10⁻⁵ | 1.85 × 10⁻⁷ | 1.20 × 10⁻⁴ | 1.07 | 0.98 |

- Prediction 1 (prior 0.8): held. Factors per halving 4.22, 4.10.
- Prediction 2 (prior 0.6): held. Factors 14.9, 15.3; the floor is five orders below.
- Prediction 3 (prior 0.7): held. At step 0.01 the divergence from the original system is 1.07 times the divergence
  between the modified and original systems; the excess halves with the step (0.30, 0.14, 0.07).
- Prediction 4 (prior 0.8): held. The two directions differ by 2% at step 0.01 (8% at 0.04).
- **What this says.** In this case the parked note's size does the three things asked of it: it is 700 times smaller
  against the modified system than against the original at step 0.01; it is given to leading order by the modified
  equation alone; and it is in its quadratic regime at these steps, so a Fisher form on the changes of drift and
  noise describes it. About two thirds of it sits in the transition law and one third in the stationary law.
- **As registered, the scalings are explained by the hand argument** (half a squared distance), so they are withdrawn
  as evidence beyond this case. Prediction 3 is the part the argument did not force.
- **Where it does not work** (⟦HAND⟧, not run): without noise (0 or infinite), and for the clipped scheme (infinite
  against every ordinary diffusion, the moved-wall system included). My reading, untested: a change of drift or noise
  is measured well by a divergence; a change of where things sit (a wall, an observable) needs a distance that charges
  for displacement, such as a transport distance.
- **Not done.** The Fisher form itself was not written out or compared with the note's matrix J
  (`~/Research/Statistics/identification-through-reduction/paper/core.tex`). One dimension, one lag.

## 2026-11-27 (05:12), batch 12 registered: does the size depend on the lag?

The user asked whether the size should be the natural (Fisher) metric of information geometry. Answer given, from
memory: yes for changes of drift and noise; it is blind to changes of observable by design; and it belongs to the law
of the record at a given lag. User: "find, shelve, run". A fifth scout is out for the sources (statements T1 to T5:
the Fisher metric as the local form of the divergence; Čencov's uniqueness; information rates for drift and noise
under sampled observation; laws whose support moves; transport geometry). This batch is the "run".

**Batch (one item).** The double well. Two exact diffusions, no scheme: the original, and the modified system of
batch 7 at step 0.01 (drift and noise both changed). A third as control: drift changed, noise left alone. Divergence
of the transition law at lags 0.01, 0.02, 0.05, 0.1, 0.2, 0.4, 0.8, averaged over the stationary law.

**Hand argument before the run** (⟦HAND⟧). Over a short lag τ the transition law is nearly normal. Between two normal
laws the divergence is a noise term, (r − 1 − ln r)/2 with r the ratio of variances, which does not depend on τ, plus
a drift term, (difference of drifts)² τ / (2 × noise²), which is proportional to τ. Here r = 1 − 0.01 a′, so the noise
term per observation tends to 0.01² × mean(a′²)/4, and per unit time it grows as 1/τ. The drift term per unit time
tends to mean((difference of drifts)²)/(2 × noise²).

**Predictions.**
1. Noise and drift changed: the transition divergence per observation at lags 0.01 to 0.05 is within 20% of
   0.01² × mean(a′²)/4 (computed in the script from the stationary law): prior 0.7.
2. So per unit time it is at least 5 times larger at lag 0.01 than at lag 0.2: prior 0.8.
3. Control, drift only: per unit time it stays within a factor 1.5 across lags 0.01 to 0.2, near
   mean((difference of drifts)²)/(2 × 0.49): prior 0.7.

**What would defeat the caution.** If the per-unit-time divergence with the noise changed does not grow as the lag
shrinks, the size does not depend on the lag in the way I told the user.

## 2026-11-27 (05:13), batch 12: outcome

Numbers from `check_divergence_against_lag.py` (one run per value; floor 10⁻¹² or below). Hand values computed in the
script before the table: noise term per observation 1.39 × 10⁻⁴; drift term per unit time 1.82 × 10⁻⁴.

| Lag | Noise and drift changed: per observation | per unit time | Drift only: per observation | per unit time |
|---|---|---|---|---|
| 0.01 | 1.34 × 10⁻⁴ | 1.34 × 10⁻² | 1.82 × 10⁻⁶ | 1.82 × 10⁻⁴ |
| 0.02 | 1.30 × 10⁻⁴ | 6.50 × 10⁻³ | 3.62 × 10⁻⁶ | 1.81 × 10⁻⁴ |
| 0.05 | 1.18 × 10⁻⁴ | 2.36 × 10⁻³ | 8.79 × 10⁻⁶ | 1.76 × 10⁻⁴ |
| 0.10 | 1.02 × 10⁻⁴ | 1.02 × 10⁻³ | 1.61 × 10⁻⁵ | 1.61 × 10⁻⁴ |
| 0.20 | 8.01 × 10⁻⁵ | 4.00 × 10⁻⁴ | 2.57 × 10⁻⁵ | 1.28 × 10⁻⁴ |
| 0.40 | 5.78 × 10⁻⁵ | 1.44 × 10⁻⁴ | 3.28 × 10⁻⁵ | 8.20 × 10⁻⁵ |
| 0.80 | 4.42 × 10⁻⁵ | 5.52 × 10⁻⁵ | 3.61 × 10⁻⁵ | 4.52 × 10⁻⁵ |

- Prediction 1 (prior 0.7): held. Per observation at lags 0.01, 0.02, 0.05 the divergence is 3%, 7% and 15% below the
  hand value.
- Prediction 2 (prior 0.8): held. Per unit time it is 34 times larger at lag 0.01 than at lag 0.2, and still doubling
  as the lag halves.
- Prediction 3 (prior 0.7): held, narrowly. With the drift alone changed, the divergence per unit time stays within a
  factor 1.42 from lag 0.01 to 0.2 (registered limit 1.5), and at lag 0.01 it is 0.2% from the hand value.
- **What this says.** The size belongs to the record at its lag. A change of noise costs a fixed amount per
  observation however short the lag; a change of drift costs in proportion to the time observed. At lag 0.01 the
  changed noise accounts for 74 times as much of the distance as the changed drift; at lag 0.8 the two are comparable.
- **Explained by the hand argument** (two normal laws), so withdrawn as evidence beyond this case. I expect the general
  statement to be owned (rates of information for drift and diffusion parameters under sampled observation); that is
  statement T3 with the scout.
- **A consequence for the skeleton's objects.** The lag was listed as data that an error can sit on. It is also what
  sets the price of an error that sits on the noise. So "how far" has no answer until the lag and the window are named.

## 2026-11-27 (05:17), fifth scout (information geometry): scored, six papers shelved

Shelved to `notes/literature_review/literature/` with index entries (new question key `information_geometry`); record
in `notes/literature_review/BEA_DELAY_EMBEDDING_SOURCE_CHECK_2026-11-26.md`, round 5. "Read" below means the quoted
statement was read in the downloaded PDF in the main session as well as by the scout; nothing else in each paper was.

| What I told the user (from memory) | Source | Standing |
|---|---|---|
| T1 the Fisher metric is the local form of the divergence | Nielsen 2020 (survey), read: a standard f-divergence between p_θ and p_θ+dθ is dθᵀ I(θ) dθ. Owners (Rao 1945; Kullback 1959) not opened | holds under regularity (densities twice differentiable in the parameter); secondary source only |
| T2 it is the only metric unchanged by relabelling the data | Ay, Jost, Lê and Schwachhöfer 2013, Theorem 2.10(2), read: unique up to a constant among quadratic forms "invariant under sufficient statistics". Bauer, Bruveris and Michor 2014, read: unique among metrics invariant under diffeomorphisms, on a compact manifold of dimension at least 2 | **needs a correction of wording.** Invariant under an invertible smooth change of the data variable: yes. Unique under such changes alone: only in dimension 2 or more. In dimension 1 (the double well) uniqueness needs the larger class (sufficient statistics). Čencov 1982 itself is not held |
| T3 information about noise is per observation, about drift per time observed | Gobet 2002, abstract and Theorem 4.1, read: rate √(nΔ) for the drift parameter and √n for the diffusion parameter, under Δ → 0 and nΔ → ∞ | owned; batch 12 is an instance. The rates are for short lags; at a fixed lag they differ, as batch 12's long-lag rows show. "Infinitely far apart under continuous observation" is standard and not sourced |
| T4 a law whose support moves has no Fisher metric in the regular sense | no open source states it; Ibragimov and Has'minskii 1981 not held. The scout's hand check on the uniform law agrees | ⟦HAND⟧ only, twice |
| T5 a transport distance charges for displacement | Chizat, Peyré, Schmitzer and Vialard 2015 (read by the scout); Liero, Mielke and Savaré 2016, Lemma 7.8, read: HK² ≤ μ₁(X) + μ₂(X) | a distance exists that is finite between a law with a point mass and one without. Not tried on batch 8 |

**Not obtained (paywalled; for the user's library access if wanted):** Amari and Nagaoka 2000; Amari 2016; Čencov
1982; Campbell 1986; Otto 2001; Ibragimov and Has'minskii 1981; Kessler 1997; Rao 1945; Kullback 1959.

## 2026-11-27 (05:40), jargon pass on the skeleton; order of work set by the user

- Skeleton reworded in standard terms on the user's request ("do an internal jargon pass on the skeleton"); no result
  or number changed; the user: "looks good!". It is 4 pages. A table for §6 was proposed and not done.
- **Order of work (user, verbatim):** "own words pass will come after the skeleton is done and converted to a full
  form paper". So for this hub the own-words pass no longer comes before building further. Sequence: finish the
  skeleton, convert it to a full paper, then the user's pass. Sharing stays with the user, after that pass.
- What "done" means for the skeleton, from its own §4 and §7: the definition written precisely with its regularity
  class and measure of size; the two reductions written in general; the conjecture about the remainder stated
  precisely; exact against to a stated order settled.

## 2026-11-27 (05:43), a check on batch 9's largest condition number, registered

Raised while writing the definition (the skeleton calls a change attributed to the observable "harmless", and batch 9
shows it is not for a quantity read off the reconstruction).
**Hand argument** (⟦HAND⟧). The van der Pol equation is unchanged by x → −x, and its limit cycle is unique, so half a
period later x has the opposite sign. At a lag of half a period the two-sample delay vector is therefore (x, −x): the
reconstruction is a line segment traced back and forth, the delay map is not one-to-one, and the speed along it is
zero at the turning points. The condition number there is infinite. Batch 9's "86" would then be an artefact of the
grid (one over the smallest nonzero speed found among the grid points).
**Predictions.** (1) x half a period later equals −x to within 10⁻⁶ of the amplitude: prior 0.9. (2) The computed
"condition number" at a lag of half a period grows by a factor 1.5 to 2.5 each time the grid is doubled: prior 0.8.
**What would defeat it.** A value near 86 at every grid.

## 2026-11-27 (05:45), the half-period check: outcome; definitions written

**The check** (`check_conditioning_half_period.py`, one run).
- Prediction 1 (prior 0.9): held. Half a period later x equals −x to 5 parts in 10¹⁴ of the amplitude.
- Prediction 2 (prior 0.8): **not met as registered.** One over the smallest speed, at grids 2048, 4096, 8192, 16384,
  32768: 86.9, 86.3, 264.5, 264.8, 13294. It grows, but in jumps, not by a steady factor of 1.5 to 2.5.
- The defeating outcome (a value near 86 at every grid) did not occur. With the symmetry exact, the speed is zero at
  the turning points, so the condition number at a lag of half a period is infinite and batch 9's 86 was a property of
  its grid. Batch 9's measured phase error there (0.039 of a turn) stands as measured. Skeleton §6 corrected.

**Definitions and statements written** to `backward_error_statements.md` (new), as provisional definitions and
conjectures. Three things were settled by hand first (⟦HAND⟧), on the advisor's review:
1. *The window.* The skeleton defined the reconstruction as a set of delay vectors while the Lean statement and every
   case used whole sequences. Now indexed by the window. With one sample the reconstruction is the observable's range
   and a rescaling of time is invisible. The backward error cannot decrease with the window. It stops growing once
   the computed reconstruction's next sample is a function of the window, a condition on the computed object alone.
2. *"Harmless".* The jargon pass had written that a change attributed to the observable is harmless "(the embedding
   theorem)". That was a claim, not a rewording, and batch 9 contradicts it for anything read off the reconstruction.
   Reworded: free for the system; costs the condition number times its size for a quantity read off.
3. *The remainder as a quantity.* Higham's normwise backward error with a tolerance on each of system, observable and
   lag; the remainder is the case with observable and lag unrestricted. Checked by hand against three logged cases:
   Euler on the oscillator with full state, window two and fixed lag gives the classical backward error (growth
   0.0498, frequency ratio 0.99669, as logged 2026-11-26); in a phase-locked interval the exact backward error does
   not exist, while to every order the remainder is zero; "zero remainder" becomes conjugacy.
- Also corrected in the skeleton: the Similarity test said "no delays"; one sample carries no dynamics, so the
  reduction to the scheme's ordinary backward error needs a window of two.
- Skeleton §7 now points to the statements file.

**My reading of what "done" means for the skeleton** (to be confirmed by the user): the statements file with its
open items closed, namely a size for a change of system without noise, a distance between reconstructions, and the
regularity bookkeeping in the conjugacy conjecture.
