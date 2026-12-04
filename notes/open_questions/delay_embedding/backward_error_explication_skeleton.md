# Skeleton: backward error analysis of generalised delay embeddings

reviewed: false. Opened 2026-11-26. Machine-drafted and not yet rewritten by the user. Nothing here is claimed.

**In scope.** One question: when a delay reconstruction is made from a simulated or sampled system, of what nearby
problem is it the exact reconstruction, and what does that cost anything read off it? "Generalised" means any
observable, lag and window, with noise allowed, and as little assumed about the system behind the data as possible.

**Terms, all standard.** The *observable* is the measured quantity. The *lag* is the time between samples. A *delay
vector* is a run of consecutive samples; the number of samples is the *window*. The *reconstruction* is the set of
all delay vectors of a given window, or their distribution when there is noise. The *time step* is the step of the
numerical scheme. Precise definitions: `backward_error_statements.md`.

**Out of scope, with where it lives.** Fitting models through summary statistics, reductions, interventions:
the paper (`~/Research/Statistics/identification-through-reduction/paper/core.tex`). Several nested scales: set aside,
and noted in the log file.

## 1. The concept
Backward error, in numerical analysis's own sense (Higham: "the smallest Δx such that y = f(x+Δx), for some
appropriate measure of size"), for one particular computed object: a delay reconstruction. Form: Carnap's
explication, so the result must be exact, must reduce to the existing uses, and must say something they do not.

The case that makes it concrete. An oscillator recorded through one coordinate, plotted against its own delayed value.
Simulated with the midpoint rule the picture is a closed curve, traced slightly too slowly. Simulated with explicit
Euler it is a spiral. Each is the exact picture of a nearby system.

## 2. The objects, all from numerical analysis
| Numerical analysis | Here |
|---|---|
| Reference problem | from a system, an observable, a lag and a window, to the reconstruction |
| Data | the system, the observable and the lag |
| Computed solution | the reconstruction made from a simulation at a given time step |
| Backward error | the smallest change of the data whose exact reconstruction is the computed one |
| Condition number | how far anything read off the reconstruction moves under such a change |
| Data and modelling errors | noise in the observations; the time step |

One choice numerical analysis already flags (Higham: the definition is "unsymmetric" in which data are perturbed)
carries the whole subject here: **the change can be attributed to the system, to the observable, or to the lag.**
A change attributed to the observable leaves the reconstruction a reconstruction of the same system. It still
costs something for any quantity read off it (§6, conditioning). A change of lag is a rescaling of time.

## 3. The questions, each able to fail
1. **Without noise.** Is the simulated reconstruction the exact reconstruction of the *true* system through a slightly
   different observable? If so nothing about the system has changed. What cannot be attributed to the observable
   (a frequency, a growth rate) is then the whole error in the system.
   *Fails if* that remainder is not small, or not computable from the scheme's modified equation (the differential
   equation that the scheme solves more accurately than the intended one).
   **So far:** holds at the time steps tried; not exact at every time step (§6).
2. **With noise.** Is the distribution of a simulated delay vector the exact distribution for a nearby stochastic
   system, to a stated order in the time step?
   *Fails if* no such system exists (a backward error "may not exist"), as is likely for a scheme that clips: one
   that resets a variable to zero whenever a step takes it negative.
3. **Conditioning.** How do the lag and the window change the condition number of what is read off the
   reconstruction?
   *Fails if* the answer is only the known amplification of observation noise. **It did** (§6).

## 4. Carnap's tests
- **Similarity.** With the full state observed, a window of two samples, and the observable and lag held fixed,
  the definition must reduce to the scheme's ordinary backward error. (One sample carries no dynamics.) With no time
  step, it must reduce to the embedding theorem. Both hold on the linear oscillator (§6); not written in general.
- **Exactness.** The backward error is the smallest change of system, observable and lag whose exact reconstruction
  is the computed one, with a tolerance on each of the three. Written as a provisional definition in
  `backward_error_statements.md`, with the window, the regularity of the observable, and "exact or to a stated
  order" made explicit. Still open there: the measure of size for a change of system without noise.
- **Fruitfulness.** An answer to any of the three questions. Questions 1 and 2 are answered in small cases only
  (§6), each by a short argument made before the computation or by a published result. Question 3 yields nothing of
  its own. Nothing is shown in general.
- **Simplicity.** Last.

## 5. What is already known, and what was not found
Known: delay embedding (Takens; Sauer, Yorke, Casdagli); modified equations for schemes; their stochastic form for
long-run statistics (Debussche and Faou); embedding with known forcing (Stark et al.); amplification of observation
noise (Casdagli et al.); information about drift and noise from a sampled diffusion (Gobet); uniqueness of the Fisher
information metric (Ay et al.; Bauer et al.). In numerical dynamics, reported by a literature search and mostly not
yet read at source: invariant closed curves of schemes near a periodic orbit (Beyn; Eirola); conjugacy of a scheme
with the true flow when there are no periodic orbits (Garay; Li); shadowing up to a rescaling of time (Coomes, Koçak
and Palmer); the shifted boundary of a clipped random walk (Asmussen, Glynn and Pitman).

Not found in four literature searches, mostly at the level of abstracts: a treatment joining backward error and delay
embedding. The search is not complete, so nothing here may be called new. Record:
`notes/literature_review/BEA_DELAY_EMBEDDING_SOURCE_CHECK_2026-11-26.md`.

## 6. Cases worked so far
- **Linear oscillator.** Midpoint rule: the whole backward error is a rescaling of time (0.083% slow); system and
  observable are unchanged. Explicit Euler: no backward error exists in the lag and a *continuous* change of
  observable, and the system must change (growth rate +0.0498). If a discontinuous observable is allowed, one does
  exist (§7, item 2).
- **A limit cycle (van der Pol).** At the time steps tried, the simulated reconstruction is the true system's with
  time rescaled and the observable changed, to one part in ten billion. Both changes shrink at the scheme's order of
  accuracy. This is not exact at every time step. On narrow intervals of the time step the scheme phase-locks: it
  settles onto a finite periodic orbit, which no rescaling of time and continuous change of observable can produce.
  Measured widths of these intervals: 0.0004 at time step 0.3, falling as exp(−4.2/step) down to 0.11. Below that
  the width (10^-43 at 0.04) is an extrapolation that rests on a theorem recalled but not read. Details:
  `CYCLE_ROTATION_REVERSAL_CHECK.md`.
- **Two frequencies (two coupled oscillators).** The first case with a remainder. The frequency ratio shifts by about
  0.41 × (time step)² under Heun's scheme, as computed beforehand. Neither a rescaling of time nor a change of
  observable can account for it.
- **Approach to a limit cycle.** The rate of return to the cycle (its Floquet multiplier) is a second remainder. With
  Euler at time step 0.04 it is off by 19%, against 3% for the period. A smooth change of observable cannot account
  for it; a merely continuous one could. So how regular the observable may be has to be part of the definition.
- **Noise: a particle in a double well, Euler–Maruyama scheme.** To first order in the time step, the distribution of
  the simulated delay vectors is the exact one for a nearby stochastic system. Its distance from the original system
  halves when the time step halves. Its distance from the nearby system quarters, and is 11 to 41 times smaller. The
  nearby system has multiplicative (state-dependent) noise, though the original has additive noise.
- **A measure of size for that case.** The Kullback–Leibler divergence between the joint distributions of (value now,
  value one lag later), proposed in the user's earlier note `archive/articles/theory/measure_conjugacy.tex`. Against
  the original system it falls as the time step squared; against the nearby system, as its fourth power (700 times
  smaller at time step 0.01). To leading order the modified equation alone gives it. It is unusable without noise
  (zero or infinite) and for a scheme that clips (infinite).
- **The same measure against the lag** (two exact systems, no scheme). A change in the noise strength costs a fixed
  amount per sample, however short the lag. A change in the drift costs in proportion to the time observed. Per unit
  time the divergence is 34 times larger at lag 0.01 than at lag 0.2. The general result is Gobet's (2002).
- **A scheme that clips at zero** (one noisy variable held non-negative). The error is of order the square root of
  the time step, not the time step. Most of it is a backward error in the position of the boundary: the simulation
  behaves like the true system with its reflecting boundary shifted outward by 0.5826 × noise strength ×
  √(time step). The constant and the direction are those of Asmussen, Glynn and Pitman (1995), for a constant drift.
  The simulation also spends a positive fraction of the time exactly at zero, which no diffusion does.
- **Conditioning.** The phase read from a delay vector of two samples errs by at most the condition number times the
  change of observable. The condition number is the known noise-amplification factor. It is 0.2 to 0.8 at most lags
  and infinite at a lag of half a period, where the two-sample delay map is not one-to-one. Question 3 therefore
  yields nothing of its own.
- **Chaos (Lorenz system, Heun's scheme, computed through its modified equation).** The periods of four unstable
  periodic orbits change by slightly different factors (a spread of 2.6%). So no single rescaling of time serves them
  all, and part of the error must be attributed to the system. About 97% of the change in the periods is nonetheless
  one common rescaling.
- **Two linear noisy cases, solved exactly.** The simulated sequence has the distribution of a system of the same
  kind with other parameters: uniquely when every variable is observed, and up to a family when one is unobserved.
  Both are exact algebra and show nothing beyond themselves.

Not tried: noise with more than one unobserved variable. Dated predictions and results for every case:
`backward_error_explication_log.md`.

## 7. Definitions and statements
Written out, as provisional definitions and conjectures, in `backward_error_statements.md`. In one line each:
1. The backward error is Higham's, with a tolerance on each of system, observable and lag, for a stated window and a
   stated regularity of the observable.
2. The *remainder* is the smallest change of the system once observable and lag are free to change.
3. The backward error cannot decrease as the window grows, and stops growing once the next sample is determined by
   the window.
4. A change of observable costs nothing for the system and costs the condition number times its size for anything
   read off the reconstruction.
5. Zero remainder is conjugacy of the scheme's lag map with the true flow's; quantities that conjugacies preserve
   bound the remainder from below. Their classification is an established subject.
6. An exact backward error can fail to exist; the definition is also given to a stated order in the time step.
7. With noise, the size of a change of system is a Kullback–Leibler divergence at a stated lag and window.
