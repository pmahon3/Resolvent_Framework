reviewed: false

# Audit seed: the backward error of a delay reconstruction, read as identification through a reduction (2026-12-04)

Types declared by Claude for the user's veto (the user asked to audit; the declaration is the user's to change).
Sources: `backward_error_statements.md` (with its 2026-12-04 correction), `REDUCTION_MAPPING_SYNTHESIS_2026-12-03.md`
and its second read, `REDUCTION_MAPPING_{A,B,C,D}_2026-12-03.md`; the paper
`~/Research/Statistics/identification-through-reduction/paper/core.tex`.

## The claims, stripped of project vocabulary
- **C1 (framework).** Map data (vector field f, observable h, lag τ) to the delay reconstruction (the set, or the
  stationary law, of delay vectors). Treat this as a reduction ρ. Then: the set of data a computed reconstruction
  admits within tolerance U is ρ⁻¹ of a ball; a scalar functional g of the data is settled by the record iff it is
  constant on fibres; its sensitivity is κ_g = sup{|Dg v| : ‖Jv‖ ≤ 1} with J the Jacobian of ρ; and κ_g² is the
  least-squares variance of g under unit noise per sample, i.e. the reconstruction's noise-amplification factor.
- **C2 (theorem).** Under H1 (every delay map in the family a C^r embedding), H2 (the family closed under transport by
  conjugacies, stated with flow and lag) and H3 (a saturated window: the last sample a function of the earlier ones),
  the record determines exactly the C^r conjugacy class of the lag map; H1 and H3 are necessary.
- **C3 (impossibility).** At a fixed lag, flow invariants such as period ratios, frequency ratios and growth against
  rotation are not determined by delay records: distinct flows alias (periods (1,2) at lag 0.1 and (1,22) at lag 1.1
  give identical windows); frequency ratios are defined only up to GL(2,Z). With the lag free, the per-time remainder
  has infimum zero for motion without growth.
- **C4 (methodology).** The lag acts as a resolution. For a slow–fast system, the Fisher information about the fast
  scale per delay pair is of order ε² on both sides of τ ~ ε (with the noise level known), with (τ/ε)⁴ growth below
  about 2.7ε; per unit time it is of order ε for τ ≲ ε and ε² at fixed τ. A window-2 law cannot settle the fast scale if
  the noise level is unknown. Lag choice for claims about fast scales follows.

## Declared types and bars
- **Type 3 (unifying framework), for C1.** Bar: method transfer, not analogy. Claimed transfers: the paper's
  condition number of a claim, admitted-set ("every backward error") reading, window-as-conditions rank argument and
  coarse/continuous resolution result become tools for delay reconstruction (which claims a delay record settles, how
  well, and at what lag).
- **Type 1 (new theorem), for C2.** Bar: not known. Suspected owners: realisation theory (Sussmann), embedding
  theorems (Takens; Sauer–Yorke–Casdagli; Stark), identification up to conjugacy (Botvinick-Greenhouse–Martin–Yang
  2024).
- **Type 5 (impossibility), for C3.** Bar: closes an active direction or sharpens non-trivially. Suspected owners:
  aliasing and resonant lags in embedding theory; sampled-data identifiability.
- **Type 7 (methodology), for C4.** Bar: demonstrated advantage, sharp regimes, reproducible. Suspected owners:
  Gobet 2002; multiscale estimation (Papavasiliou–Pavliotis–Stuart; Azencott et al.); lag selection heuristics
  (mutual information, autocorrelation time).

## Honest distance (for the auditor)
Finite families only (one oscillator family, one limit-cycle family, one linear slow–fast pair at one point); local
first-order statements except C2 and C3; the infinite-dimensional observable class is not handled (closed range,
regularity, orbit-type jumps). Prior-art search so far is snippet-level (`REDUCTION_MAPPING_D_2026-12-03.md`).
