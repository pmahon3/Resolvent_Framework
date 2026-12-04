reviewed: false

# Audit: the backward error of a delay reconstruction, read as identification through a reduction (mode: full)

Date 2026-12-04. Audit skill v2.1, run as a hostile referee by one agent. Target:
`AUDIT_SEED_delay_reduction_2026-12-04.md`.

Sources read:
- In full: the seed, `backward_error_statements.md`, `REDUCTION_MAPPING_SYNTHESIS_2026-12-03.md`,
  `REDUCTION_MAPPING_SECOND_READ_2026-12-03.md`, `REDUCTION_MAPPING_{A,D}_2026-12-03.md`.
- B: §2.2, §3, §4, §5.
- C: §1, §3, §4, §5.
- `core.tex`: Definitions 1–2, Lemma 1, and Propositions 1–4 with their proofs (lines 147–600).
- `WHY.md`: the question.
- B §2.1 and §2.3–2.7 and C §2 (the run tables) were not read. Their numbers enter only through B §4 and C §5.

Read levels used below:
- [READ]: the statement read in the source's own text (PDF text extracted locally).
- [READ-restated]: the statement read in a later source that restates it.
- [READ-abstract]: the abstract only.
- [SNIPPET]: search-result text only.
- [SHELF]: read earlier, as recorded on a shelf index or reads file, and not reread here.
- [MEMORY]: background knowledge, unchecked, and not used to carry a verdict.

The task's three levels map as follows: [READ] and [READ-restated] are [READ] of the restating text; [READ-abstract] is
[READ-abstract]; [SHELF] and [MEMORY] count as [SNIPPET] or below. Hand mathematics is marked ⟦HAND⟧.

## Audit: delay reduction seed (mode: full)

### Declared contribution type(s)
- C1: Type 3, unifying framework.
- C2: Type 1, new theorem.
- C3: Type 5, impossibility.
- C4: Type 7, methodology.

Claude declared these types and the user has not yet confirmed them (the seed says so). The seed states a bar for each,
so it is ready for this audit. Two declarations look wrong:
- C1 also claims an *identity* (κ_g² = a least-squares variance = the noise-amplification factor). That part was
  audited as Type 1 content.
- C4 states rates, which are Type 1 content, and was audited both ways.

### Pure verdict, per claim

| Claim | Pure verdict | Nearest owner (read level) |
|---|---|---|
| C1 | **KNOWN** | The identity: the parent paper's own Prop. 4 proof, footnoted "None of Proposition 4 is new" [READ]. κ on the delay Jacobian for state and parameters: Parlitz–Schumann-Bischoff–Luther 2015 [READ]. Fisher form and Cramér–Rao for delay maps: Reza–Faraji 2026 [READ]. Casdagli et al. 1991 [SNIPPET; READ-restated] |
| C2 | **KNOWN** (trivial consequence; C⁰ form in print) | Botvinick-Greenhouse–Martin–Yang, arXiv:2412.00589v2, Thm S3.1 and Remark S3.1 [READ]; realisation theory, Sussmann via Jakubczyk 1980, Thm 1 [READ-restated] |
| C3 | **KNOWN** (aliasing; resonant lags; GL(2,Z) relabelling) | Phillips 1973 and Hansen–Sargent 1983 via Mlikota 2026 [READ-restated]; periodic-point conditions on the lag in the Takens theorem for flows, via BMY's SM [READ-restated]; delay-map aliasing, Reza–Faraji §5.2 [READ]; GL(2,Z) by a two-line ⟦HAND⟧ argument, checked numerically in the second read §3(b) |
| C4 | **UNCLEAR, leaning KNOWN in form** | Regime τ vs ε for slow coefficients: Pavliotis–Stuart 2006/07 [READ: abstract and theorem list], Azencott–Beri–Timofeyev 2010 [READ: abstract and Thm 1 conditions], Papavasiliou–Pavliotis–Stuart 2009 [READ-abstract]. Rates: Gobet 2002 [SHELF]. Sequence rows: the parent paper's own §4.2. No owner found for "Fisher information about the fast scale itself, per delay pair, against τ/ε" |

#### C1: κ_g of a claim through the delay Jacobian; κ_g² = least-squares variance = noise amplification

**Stripped statement.**
- Let J be the Jacobian of the map from parameters to the delay vector, and g a scalar functional.
- Then g is locally (first-order) settled iff Dg vanishes on ker J.
- Its sensitivity is κ_g = sup{|Dg v| : ‖Jv‖ ≤ 1}, and κ_g² = Dg (JᵀJ)⁻¹ Dgᵀ when J has full column rank. That is the
  linearised least-squares variance of ĝ under unit i.i.d. noise per sample.

**Owners.**
- *The identity and the dichotomy are the parent paper's own, and it disclaims them.*
  - `core.tex` Prop. 4, proof step "Finite or infinite" [READ]: κ_g is finite iff Dg vanishes on ker J, and, where
    M = JᵀJ is invertible, Cauchy–Schwarz in the M inner product gives κ_g² = Dg M⁻¹ Dgᵀ.
  - The proposition's footnote reads: "None of Proposition 4 is new."
  - Prop. 1's footnote: "Proposition 1 is not new."
  - Definition 2 cites the partial condition number (Arioli–Baboulin–Gratton §2) [SHELF, `READS_A_2026-12-03.md`
    Mark 7].
  - Reading Dg M⁻¹ Dgᵀ as a variance is Gauss–Markov, which the second read itself calls "by definition plus
    Gauss–Markov".
- *Applied to the delay map, for state and parameters:* Parlitz, Schumann-Bischoff, Luther, arXiv:1507.05993 [READ,
  pp. 4–6].
  - They take the SVD of the delay-coordinates Jacobian DG with respect to the state x, the system parameters p and
    the measurement-function parameters q.
  - Their uncertainty factor is √([DGᵀDG]⁻¹_jj), eq. (26). They chose it "because it quantitatively describes how
    the initial standard deviation ρ is amplified when estimating variable x_j" (p. 5).
  - That is κ_g² for g = a coordinate (state or parameter), with the seed's norm (unit i.i.d. noise on delay
    coordinates).
  - Delay times are fixed a priori there, "not part of the estimation problem" (p. 6).
- *Delay-map Fisher information:* Reza and Faraji, arXiv:2608.07728 (2026), §2, the paragraph "Nonlinear
  observability" [READ].
  - With additive Gaussian noise, "the corresponding Fisher-information form on the tangent space is
    g_{T,L}(x) = DΦᵀ R⁻¹ DΦ" (eq. 19).
  - The paper then states the local Cramér–Rao bound from its inverse. State only.
- *Casdagli–Eubank–Farmer–Gibson 1991,* "State space reconstruction in the presence of noise", Physica D, pp. 52–98.
  The volume is given as 41 by the catalogue snippet; it is perhaps 51, unverified.
  - [SNIPPET: abstract; READ-restated in Uzal–Grinblat–Verdes, arXiv:1205.3196, §III.A.]
  - Their noise amplification is σ(T, x̄) = lim (1/ε)√Var(x(T) | B_ε(x̄)): the claim "value T steps ahead", with a
    noise ball in delay space.
  - Their *distortion matrix* is described in the abstract snippet as "proportional to the conditional covariance of
    a state, given a series of noisy measurements". In the linear limit that is the state version of (JᵀJ)⁻¹
    ⟦HAND⟧.
  - So "κ_g² is *the* noise-amplification factor" is right for the state (distortion) and for the prediction claim
    only. The second read's UNDECIDED (S3-lit) stands. The 1991 text is paywalled, and the LANL copies could not be
    retrieved (typeset.io returned HTML; core.ac.uk returned 403).

**What A–C add beyond these owners, and why each is a corollary.**

| Statement | Source | Why it is a corollary |
|---|---|---|
| (i) An invariant can be readable where the state is not: κ_ρ = 0.30 at the half-period lag, where the window-2 delay map is 2-to-1 | A | Estimability of a function constant on the fibre: the delta method with Dg ⊥ ker J |
| (ii) Settled claims have diameter 2κ_gU over the admitted set | B §2.2 | Lemma 1, eq. (forwardg), of the parent paper |
| (iii) The per-time remainder with the lag free has infimum 0 for neutral motion | B, second read | Aliasing (C3) |
| (iv) The Floquet contraction is read through the record for generic smooth observables | B §5 | Invariance of differential invariants under a C¹ embedding, Ruelle / Sauer–Yorke–Casdagli, per item D [SNIPPET] |

An expert would read each as "obvious once said". This matches item D's own conclusion that the step is "only the
choice of g ... in an owned formula".

**Verdict C1: KNOWN.** The pieces are owned. The parent paper disclaims novelty for the κ_g result (Prop. 4). The
junction "delay Jacobian → uncertainty of what is estimated" is in print for coordinates (Parlitz et al.), and for
Fisher information (Reza–Faraji).

#### C2: under H1–H3 the record determines exactly the C^r-conjugacy class of the lag map

**Three-line derivation (the "trivial consequence" test)** ⟦HAND⟧.
1. H3 makes the window-w record determine the whole-sequence record. The last sample is a function F of the earlier
   ones, so both systems iterate the same F from the same starting set (statements §3.2).
2. Equal whole-sequence records, with each sequence map E, E′ an injection, give a bijection c = E′⁻¹∘E. The shift
   commutes with the sequence maps, so c∘T = T′∘c, and first coordinates give h′∘c = h. With H1 (C^r embeddings) c is
   a C^r diffeomorphism.
3. Conversely, a C^r conjugacy c transports h to h∘c⁻¹ with the record unchanged. H2 is the assumption that the
   transported data lie in the family, so it buys the converse by hypothesis.

Necessity of H1 and H3 is shown by one-line examples (x ↦ λx through y³; window 1). B §3 calls step 2 set-theoretic.

**Owners.**
- *Botvinick-Greenhouse, Martin, Yang*, "Invariant measures in time-delay coordinates for unique dynamical system
  identification", arXiv:2412.00589v2 (2025), Supplement §3.1 [READ].
  - Theorem S3.1 assumes diffeomorphisms T, S of an open U ⊆ ℝⁿ with compact invariant supports, m > 2 max box-dim,
    and a periodic-point assumption. It concludes that "equality µ̂^(m+1)_(y,T) = ν̂^(m+1)_(y,S) of the
    delay-coordinate invariant measures implies topological conjugacy of the maps T|supp(µ) and S|supp(ν), for
    almost every y ∈ C¹(U, ℝ)".
  - Remark S3.1: the conclusion "still follows if one replaces the assumption ... with the weaker statement that
    supp(µ̂^(m+1)) = supp(ν̂^(m+1))". That is the record read as a *set*, the seed's reconstruction.
  - Mechanism (main text, p. 3, paraphrased): the window one longer than Takens' gives each point together with its
    image, so it holds the graph of the reconstructed map. That is the seed's H3.
  - Differences: BMY is C⁰, takes one observable shared by both systems, and is prevalent in y. The seed is C^r,
    allows a different observable on each side, and assumes the embedding hypotheses instead of deriving them
    generically. Given the derivation above, these differences are bookkeeping.
- *Realisation theory.* Jakubczyk, "Existence and uniqueness of nonlinear realizations", Astérisque 75–76 (1980),
  pp. 141 ff. [READ].
  - He restates Sussmann's result as giving "a minimal realization which is unique up to a diffeomorphism" (§1).
  - His Thm 1 (§6): "Any two C^k ... minimal (C^k-minimal) realizations ... are (C^k) diffeomorphic". Minimal means
    reachable and observable.
  - For an autonomous system, observable means an injective sequence map: H1 at window ∞. Sussmann's original
    (Math. Systems Theory 10 (1976/77) 263–284) was not read.
- *Folklore:* that the reconstructed map Ψ∘T∘Ψ⁻¹ is conjugate to T is stated as standard in BMY (eq. 3) and throughout
  the embedding literature.
- *Neighbour for H3:* Duan, Zhang, Guo, arXiv:2601.22814 [READ-abstract]. They quantify the failure of a window's
  "deterministic closure", which is the seed's saturation. Holstein–Kantz 2008 [SHELF] own "embedding dimension =
  Markov order" in the stochastic case.

**Verdict C2: KNOWN.**
- It is a trivial consequence: the C⁰ form is in print (BMY Thm S3.1 / Remark S3.1), and uniqueness of observable
  realisations up to C^k diffeomorphism is realisation theory.
- No residual clears Type 1. That the conjugacy is of the lag map, not the flow, is C3's content.

#### C3: flow invariants not determined at a fixed lag; aliasing; GL(2,Z); infimum zero with the lag free

**Two-line argument** ⟦HAND⟧.
- *Aliasing.* Rotation by 2π is the identity. So a flow with angular frequency ω and one with ω + 2πk/τ have the same
  time-τ map: identical lag maps, the same observable, identical records.
- *Relabelling.* A linear torus automorphism M ∈ GL(2,Z) carries the linear flow x ↦ x + tω to x ↦ x + tMω. So the
  ratio ω₂/ω₁ is not a conjugacy invariant: M = [[1,0],[−1,1]] sends (ω₁, ω₂) to (ω₁, ω₂ − ω₁).
- Both are checked numerically in the second read §3(b): records equal to 2.8 × 10⁻¹⁴ (relabelling) and 1.2 × 10⁻¹¹
  (aliasing).
- The free-lag infimum is Dirichlet approximation, scoped by the second read to neutral motion.

**Owners.**
- *Continuous-time identification from sampled data:* Mlikota, arXiv:2608.13224 (2026), §1 [READ-restated].
  - Phillips (1973) treats Dx = Ax + ξ sampled at spacing h, where B = e^{Ah}, "whose inversion yields countably
    infinitely many parameter-matrices A. Phillips (1973) concludes that there are countably infinitely many
    observationally equivalent models".
  - Hansen and Sargent (1983) reduce the count to finitely many using the noise covariance.
  - This is the seed's aliasing fibre, in the linear stochastic case. Phillips 1973 and Hansen–Sargent 1983 themselves
    were not read.
- *Sampled-data control:* a sampling period T with (λ_p − λ_q)T = 2πj/ℓ is "pathological": the sampled system loses
  observability or controllability.
  - Kreisselmeier, IEEE TAC 44 (1999) [SNIPPET].
  - The usual attribution to Kalman–Ho–Narendra 1963 is [MEMORY]. The search did not confirm it.
- *Embedding theorems for flows:* the Takens / Sauer–Yorke–Casdagli theorem for a time-τ map carries periodic-point
  conditions on periods up to mτ. BMY's SM restates them as Assumption S2.1 and remarks that a small enough τ satisfies
  them for a flow (p. 14) [READ-restated; Embedology Thm 2.7 itself not read]. The owned theorems therefore exclude
  resonant lags by hypothesis.
- *Delay maps:* Reza–Faraji 2026, §5.2 [READ]: "The condition s_min > 0 excludes temporal aliasing between distinct
  modes".

**Seed wording defect.** C3 says "at a fixed lag", but its example compares lag 0.1 with lag 1.1; both give rotations
(0.1, 0.05). The example needs the lag free, or the lag as part of the data. Fixed-lag aliasing is ω ↦ ω + 2πk/τ at one
τ. Correct this before reuse.

**Verdict C3: KNOWN.** Every part is aliasing or relabelling, both classical.

#### C4: lag as resolution for a fast scale; ε² per pair on both sides; ε against ε² per unit time

**Owners.**
- *The regime boundary, sampling interval against the fast scale, for slow (homogenised or OU) coefficients:*
  - Pavliotis–Stuart, arXiv:math/0603668 [READ: abstract and theorem list]: "if the data is sampled too finely then
    the parameter fit will fail".
  - Azencott–Beri–Timofeyev, J. Stat. Phys. 139 (2010) [READ: abstract and Thm 1 conditions]: favourable schemes need
    "ε → 0, ∆ → 0, (∆/ε) → ∞, and N∆ → ∞".
  - Papavasiliou–Pavliotis–Stuart 2009 [READ-abstract]: in the averaging case (C4's scaling) MLE of the slow drift
    is asymptotically unbiased without subsampling.
- *Information per observation against per unit time:* Gobet 2002, Thm 4.1 [SHELF].
- *Finance, sampling frequency against a fast nuisance:* Aït-Sahalia–Mykland–Zhang 2005 (RFS 18) [SNIPPET].
- *The delay-sequence rows* (order ε for τ ≲ ε, ε² or ε⁴ above) are the parent paper's §4.2 coarse/continuous cases
  (`core.tex`, eqs. coarse and continuous) [READ]. C §4 says they match "exactly". They are not new here.

**Not found.** The target here is the fast scale ε itself, not the slow coefficients, and the record is a window-2 pair
law. Nothing in these searches gives:
- the efficient Fisher information about ε per delay pair against τ/ε (ε² flat above ~3ε, (τ/ε)⁴ below);
- the exact zero at τ₀ ≈ 4.5ε².

Two searches were run for this specific target; nothing came back on point.

**Verdict C4: UNCLEAR, leaning KNOWN in form.** The regime structure is owned. The specific pair-law numbers have no
owner found, but they rest on one linear Gaussian pair at one parameter point. C's own verdict is PARTLY, and its
primary prediction (a change of order across τ ~ ε) met its own defeat condition.

### Applied verdict (C4, Type 7): FAIL

| Bar | Observed |
|---|---|
| Decision test | It does not yet change what a practitioner does. The rule "for fast-scale claims, lag ~ 3–5ε; with the noise level unknown a window-2 law is useless" needs ε, the quantity being sought. ABT 2010 note the same limit for their own rule (concluding section) |
| Computational comparison | None. No estimator was run, and nothing was compared with mutual-information or autocorrelation lag choice or with subsampled MLE (PS, ABT) |
| Regime boundaries | Sharp for one linear Gaussian pair (τ ≈ 2.7ε, 3ε, 5ε, the zero at τ₀). Untested on any second system |
| Non-obvious insight | The exact zero of efficient information at τ₀ ≈ 4.5ε² (a fold of a 2→2 map) is the only item a referee would not predict. It has measure zero in τ and changes no order claim |
| Reproducibility | Scripts exist (`reduction_mapping/`), on one parameter point |

**Practitioner test.** "I already subsample at Δ ≫ ε (PS, ABT) or model the noise and use all the data (Aït-Sahalia–
Mykland–Zhang). Why use your criterion?" There is no concrete answer yet. **Kill conditions met:** no estimator and no
comparison.

### Contribution type verdicts (mode = full)

| Claim | Type (declared) | Verdict | Bar applied and why |
|---|---|---|---|
| C1 | Type 3, unifying framework | **FAIL** | The bar is method transfer, not analogy. The four tools claimed as transferred are owned before transfer, and the parent paper disclaims novelty for Prop. 1 and Prop. 4 itself: the condition number of a claim (Prop. 4; partial condition number); the admitted set (Def. 1, an inverse image of a ball); window = conditions (the rank of the delay Jacobian, Parlitz et al.; Rothenberg's rank condition, cited at Prop. 3); coarse/continuous resolution (§4.2; Gobet; PS). The transfer into delay reconstruction already exists for state and parameter coordinates (Parlitz et al. 2014/15) and for Fisher information (Reza–Faraji 2026). The four further statements in A–C, (i) to (iv) above, are corollaries of owned results. No technique becomes newly applicable |
| C2 | Type 1, new theorem | **FAIL** | KNOWN: trivial consequence (three lines above). C⁰ form in print (BMY Thm S3.1 / Remark S3.1). Uniqueness up to C^k diffeomorphism is realisation theory |
| C3 | Type 5, impossibility | **FAIL** | (a) Closing an active direction: in these searches no line of work was found that seeks flow invariants from a fixed-lag record without a Nyquist-type or periodic-point hypothesis. The owned embedding theorems assume one. (b) Sharpening an existing impossibility: none. Aliasing (Phillips 1973), pathological sampling and GL(n,Z) relabelling are classical, and the restatement adds no weaker hypothesis or stronger conclusion |
| C4 | Type 7, methodology | **FAIL** | See the applied verdict |
| (C4 as Type 1) | not declared | UNCLEAR | Rates owned in form; the pair-law specifics are unowned but slight |

**Type 6 (exposition), not declared, noted for completeness.**
- Audience: delay-embedding practitioners.
- The literature is accessible to them, in Parlitz et al. (Chaos / PRE), BMY and Phillips.
- The translation is notation plus the delta method. On the programme bar it would FAIL (b) and (c).

### Cross-reference
- The components are known and so is their assembly, so this is not "known components but novel assembly".
  - "Delay Jacobian → uncertainty of what is estimated" is in Parlitz et al.
  - "Delay record → identification up to conjugacy" is in BMY.
- What the mapping adds is one vocabulary across the two (reduction, κ_g, admitted set). Every statement it produces
  here is an owned statement or a one-line corollary.
- The best-supported new content is internal: two corrections to the project's own notes, both resting on classical
  aliasing.
  - The global failure of `backward_error_statements.md` §5 conj. 2's list of period and frequency ratios.
  - The per-time remainder degenerating for neutral motion with the lag free.

### Recommendation
- **Park C1, C2, C3 as standalone claims.** Record each as `owned_by` (table below).
  - Bars evaluated: Type 3 (method transfer: failed, transfer pre-exists), Type 1 (failed, trivial consequence plus
    owner in print), Type 5 (failed, classical aliasing).
- **Park C4 as methodology** (Type 7 kill conditions met).
- **Redirect, if the user wants the delay case at all.** Its home is one worked example in the parent paper
  (`~/Research/Statistics/identification-through-reduction/paper/core.tex`). There it shows the reduction reading on a
  familiar object. It should credit Parlitz et al. (κ on the delay Jacobian), BMY (conjugacy from the (m+1)-window),
  Phillips (aliasing) and PS/ABT (the sampling regime). It would be an illustration, not a contribution.
- **Housekeeping, owed but not done here** (this audit edits nothing else):
  - `backward_error_statements.md` §5 conjecture 1 is owned (BMY Remark S3.1 for C⁰; the Sussmann/Jakubczyk principle
    for C^k).
  - §4's sentence "The condition number is the known noise-amplification factor" should be scoped to Parlitz et al.'s
    uncertainty factor for state and parameters. Casdagli's σ is for a prediction claim.
  - The seed's C3 example needs "with the lag free".

### `owned_by` entries (one line each)
- C1, the identity κ_g² = Dg(JᵀJ)⁻¹Dgᵀ and the finite/infinite dichotomy: core.tex Prop. 4 proof, self-declared not
  new; partial condition number, Arioli–Baboulin–Gratton §2. [READ; SHELF]
- C1, κ on the delay Jacobian for state and parameters: Parlitz, Schumann-Bischoff, Luther, arXiv:1507.05993
  (Chaos 24 (2014) 024411 per the search; venue not checked), eqs. (26)–(27), pp. 4–6. [READ]
- C1, Fisher form and Cramér–Rao bound for delay maps (state): Reza, Faraji, arXiv:2608.07728 (2026), §2 eq. (19).
  [READ]
- C1, noise amplification (prediction claim) and distortion (state covariance): Casdagli–Eubank–Farmer–Gibson 1991,
  Physica D. [SNIPPET; READ-restated in Uzal et al. arXiv:1205.3196 §III.A]
- C2, conjugacy from equal (m+1)-window delay records (C⁰, prevalent y; supports suffice): Botvinick-Greenhouse,
  Martin, Yang, arXiv:2412.00589v2, Thm S3.1 and Remark S3.1, SM §3.1. [READ]
- C2, uniqueness of observable realisations up to C^k diffeomorphism: Sussmann 1976/77, via Jakubczyk, Astérisque
  75–76 (1980), Thm 1. [READ-restated]
- C2/H3, window determining the next sample ("deterministic closure"): Duan, Zhang, Guo, arXiv:2601.22814.
  [READ-abstract]
- C3, aliasing of continuous-time models from sampled data: Phillips 1973, J. Econometrics 1; Hansen–Sargent 1983,
  Econometrica 51; via Mlikota, arXiv:2608.13224, §1. [READ-restated]
- C3, pathological sampling periods: Kreisselmeier, IEEE TAC 44 (1999) [SNIPPET]; Kalman–Ho–Narendra 1963 [MEMORY].
- C3, resonant-lag exclusion in embedding theorems for time-τ maps: Sauer–Yorke–Casdagli 1991, Thm 2.7, as restated in
  BMY SM Assumption S2.1 / Thm S2.2. [READ-restated]
- C3, aliasing between modes of delay maps: Reza–Faraji 2026, §5.2. [READ]
- C4, sampling relative to the fast scale for slow coefficients: Pavliotis–Stuart 2006/07, Thms 4.1–4.5;
  Azencott–Beri–Timofeyev 2010, Thm 1; Papavasiliou–Pavliotis–Stuart 2009. [READ partial / READ-abstract]
- C4, drift information per unit time, diffusion information per observation: Gobet 2002, Thm 4.1. [SHELF]
- C4, optimal sampling frequency against a fast nuisance: Aït-Sahalia–Mykland–Zhang 2005, RFS 18. [SNIPPET]

### Bearing on the why (one line)
Delay windows are local views that always glue (nested projections). What they fail at is uniqueness: aliasing gives
several worlds behind one consistent record. That is classical underdetermination, already owned, and it bears on
"one world", not on "add up". Lens only.

### Referee estimate: REJECT-LIKELY
- **Unit assessed:** the assembled item (C1–C4 as one paper, "the backward error of a delay reconstruction as
  identification through a reduction"), in its own field: nonlinear dynamics and time-series analysis (Physica D,
  Chaos, SIADS).
- **Venue class:** none as a research paper. At most an example section inside the parent statistics paper.
- **Value carried by:** none clearly.
  - Factor 3 (a framework yielding a new statement) is not met. The new statements are one-line corollaries or
    corrections of the project's own notes.
  - Factor 4 (exposition) is weak. Parlitz et al. and BMY already present both halves to this audience.
- **Main risk a referee would raise:** each central result is already in print, so a paper crediting the owners would
  have no main result left. The owners are BMY Thm S3.1 / Remark S3.1 (conjugacy from (m+1)-window records),
  Parlitz et al. (κ on the delay Jacobian), the parent paper's own Prop. 4 (the identity) and Phillips 1973
  (aliasing). The seed names BMY, Sussmann and the multiscale owners as suspects, but not Parlitz or Phillips. What
  remains is one linear Gaussian pair and two finite families.
- **Rules applied.**
  - "Main result already in print". A referee would also apply the renaming rule (dev item RN1): the central notions
    are existing ones under the parent paper's names, and no new statement is exhibited beyond corollaries. That rule
    sets REJECT-LIKELY, not BORDERLINE.
  - In calibration, known items scored BORDERLINE were recorded as partial misses (RN2, NP1, NR2 in
    `calibration_v2_2026-10-26/RESULTS.md`), which supports REJECT-LIKELY here.
  - The "not credited" cap is not the ground. The seed is not a paper and names most owners as suspects.
  - C4's pure UNCLEAR would cap a C4-only estimate at BORDERLINE; it is not the main result of the assembled item.
  - The read-depth cap does not bind, because no NOVEL or ACCEPT verdict is given.

### Sources a NOVEL or ACCEPT verdict would still need read (not read here)
- Casdagli–Eubank–Farmer–Gibson 1991 (Physica D), full text: the definitions of distortion and noise amplification.
  Paywalled; the LANL copies were not retrievable.
- Sussmann 1976/77 (Math. Systems Theory 10), the original theorem and hypotheses.
- Sauer–Yorke–Casdagli 1991 (J. Stat. Phys. 65), Thm 2.7; Stark 1999 (J. Nonlinear Sci. 9); Stark–Broomhead–Davies–Huke
  2003 (J. Nonlinear Sci. 13).
- Phillips 1973; Hansen–Sargent 1983; Kalman–Ho–Narendra 1963.
- van der Vaart 1998, ch. 25 (for the unchecked "κ_g² = semiparametric efficiency bound with the observable as
  nuisance").
- Aït-Sahalia–Mykland–Zhang 2005 (RFS 18).
- Azencott–Beri–Jain–Timofeyev 2013 (Comm. Math. Sci.), and any work targeting the fast time scale itself from sampled
  slow data. This would be the C4 owner if one exists.

None of these could plausibly reverse the C2 or C3 verdicts. That would need a source refuting the three-line
derivation, or showing aliasing is not classical. The Casdagli read could only sharpen the C1 owner line.
