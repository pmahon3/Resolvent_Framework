/-
From null directions at each point to local fibres, as of 2026-12-07: the step that hub items H5
and H12 (`~/Research/Statistics/identification-through-reduction/notes/HUB_2026-12-07.md`) and the
step "Locally" of Proposition 2 of `…/paper/core.tex` (label `prop:target`) take from the
constant rank theorem. Record of this file:
`~/Research/Statistics/identification-through-reduction/notes/LEAN_LOCAL_FIBRES_2026-12-07.md`.

No project file is imported and no definition is introduced. Nothing here is new mathematics.
Credits. The implicit function theorem is Mathlib's. The constant rank theorem is as in
J. M. Lee, *Introduction to Smooth Manifolds*, 2nd ed., Thm 4.12; Part B proves it for C¹ maps
between normed spaces, by reduction to the submersion case.

What was found in this Mathlib, and what is used.
* Used. The implicit function theorem for a strictly differentiable map with surjective
  derivative and complemented kernel: `HasStrictFDerivAt.implicitFunctionDataOfComplemented` with
  `ImplicitFunctionData.toOpenPartialHomeomorph` (the chart `x ↦ (ρ x, P (x − θ))`, `P` a
  continuous projection onto the kernel) and
  `ContinuousLinearMap.ker_closedComplemented_of_finiteDimensional_range`.
  `ContDiffAt.hasStrictFDerivAt` (C¹ gives strict differentiability).
  `OpenPartialHomeomorph.contDiffAt_symm` (the inverse of a C¹ chart is C¹ where the derivative is
  invertible) and `ContDiffAt.eventually`. `OpenPartialHomeomorph.restrOpen`. The mean value
  inequality on a convex set, `Convex.norm_image_sub_le_of_norm_hasFDerivWithin_le`. In Part B:
  `Submodule.ClosedComplemented.of_finiteDimensional` (a finite-dimensional subspace has a
  continuous projection), `LinearMap.injective_iff_surjective_of_finrank_eq_finrank`, and for B3
  the inverse function theorem for C¹ maps, `ContDiffAt.toOpenPartialHomeomorph`, with
  `ContinuousLinearMap.projKerOfRightInverse` and `LinearMap.linearEquivOfInjective`.
* Not there. No constant rank theorem and nothing on submersions between normed spaces.
  `Mathlib/Geometry/Manifold/Immersion.lean` defines an immersion of manifolds by the existence of
  charts in which the map is `u ↦ (u, 0)`; it does not derive such charts from the derivative.
* `exists_chart`, `constantRank_reduction` and `constantRank_normal_form` are compiled under
  `set_option backward.isDefEq.respectTransparency false`, as Mathlib's own statements about the
  implicit-function chart are (`Mathlib/Analysis/Calculus/Implicit.lean`). Observed without it:
  `exists_chart` does not find `CompleteSpace` on the kernel, `constantRank_reduction` does not
  find `ContinuousSMul ℝ` on the range, and a rewrite fails in `constantRank_normal_form`. The
  cause was not traced further (a guess: the subspace carries its topology as a subtype in some
  Mathlib statements and from its norm in others). The option acts on elaboration; the kernel
  checks the proofs as usual.

Setting of Part A. `E` a real Banach space, `F` a finite-dimensional real normed space, `G` any
real normed space; `ρ : E → F` with `ContDiffAt ℝ 1 ρ θ` (continuously differentiable near `θ`) and
`fderiv ℝ ρ θ` surjective. `(fderiv ℝ ρ θ).ker` is the kernel as a subspace of `E`, used as a
type. "Near `θ`" always means: on the one open set constructed.

Part A, for any chart (section `Chart`). The hypotheses are those of a chart
`e : OpenPartialHomeomorph E (F × K)` whose first component is `ρ` on its source, whose target is
`B₁ ×ˢ B₂` with `B₂` convex, and with `e` differentiable on its source and `e.symm` on its target.
Here `E`, `F`, `K`, `G` are any real normed spaces; nothing says where the chart comes from.
* `chart_fibre_isPreconnected` (A2): `{x ∈ e.source | ρ x = c}` is preconnected, every `c`.
* `chart_sorting` (A3), with its two halves `chart_const_on_fibres_of_null` (→) and
  `chart_null_of_const_on_fibres` (←). The half ← does not use the shape of the target.
* `chart_factorisation` (A4): from constancy on fibres, `g x = g (e.symm (ρ x, k₀))` on the
  source, any `k₀ ∈ B₂`.
* `chart_curve`, `chart_ker_iff_curve` (A5). `chart_fderiv_rho_surjective`: `Dρ` is onto at every
  point of the source.
* Helpers: `chart_rho_symm`, `chart_hasFDerivAt_rho`, `chart_fderiv_rho_apply`,
  `chart_fderiv_symm_comp`, `chart_fderiv_comp_symm`.

Part A, the submersion (section `Submersion`).
* `exists_chart` (A1). For every neighbourhood `s` of `θ` there are a chart `e` and `r > 0` with
  `θ ∈ e.source ⊆ s`, `e.target = ball (ρ θ) r ×ˢ ball 0 r` in `F × (fderiv ℝ ρ θ).ker`,
  `e θ = (ρ θ, 0)`, `(e x).1 = ρ x` for every `x`, and `ρ`, `e` C¹ at each point of the source,
  `e.symm` C¹ at each point of the target. `e.source` is the `U` of the specification; `e` is a
  homeomorphism of it onto the product of balls because it is an `OpenPartialHomeomorph`.
* `submersion_local_fibres` (A1 to A5 on one `U`). For every neighbourhood `s` of `θ` there is an
  open `U` with `θ ∈ U ⊆ s` such that: `ρ` is C¹ with surjective derivative at every point of `U`;
  `U` is the source of a chart as in A1; each `{x ∈ U | ρ x = c}` is preconnected (A2); for every
  `G` and every `g : E → G` differentiable on `U`, the two sides of A3 are equivalent, and
  constancy on fibres gives `g'` with `g = g' ∘ ρ` on `U`, differentiable at each point of
  `ρ '' U` (A4); and for `x ∈ U`, `Dρ(x) v = 0` iff `v` is the velocity at `0` of a curve through
  `x` that stays in the fibre of `ρ` through `x` for `t` near `0` (A5).
* `submersion_sorting_germ` (A3 in the paper's words). For `g` differentiable at every point near
  `θ`: `Dg` vanishes on `ker Dρ` at every point near `θ` iff `g` is constant on the fibres of `ρ`
  within some neighbourhood of `θ`. The two neighbourhoods need not be the same.

What Part A covers and what it does not.
* Regularity. `ρ` is C¹ near `θ` (`ContDiffAt ℝ 1`), `g` only differentiable. No smoothness.
* Totalised `fderiv`. In every statement each `fderiv` is taken at a point where the map is
  differentiable: `ρ` on `U` by the clause "C¹ at every point of `U`" (in the germ form, near `θ`
  by `hρ`), `g` by `DifferentiableOn ℝ g U` with `U` open (in the germ form by `hg`). In the
  chart lemmas the hypotheses `he`, `hesymm`, `hg` do this. The curve in A5 is given with
  `HasDerivAt`, not `deriv`.
* Dimension. `F` finite-dimensional (so that the kernel is complemented), `E` complete. `E`
  finite-dimensional is not needed. `G` arbitrary.
* A1 gives balls for the sup norm on `F × ker`, so the target is a product of two balls of the
  same radius; "cube" in the paper is this product.
* A4 is stated from the fibre side; from the derivative side it follows by A3. In
  `submersion_local_fibres` the map is `g' c = g (e.symm (c, 0))`.
* A5. The specification asked for a differentiable curve. The curve produced is
  `t ↦ e.symm (e x + t • De(x) v)`, which is defined by the chart only for `t` near `0`. So the
  statement has `HasDerivAt γ v 0` and `ρ (γ t) = ρ x` for `t` near `0`; `chart_curve` adds that
  for `t` near `0` the curve stays in `U` and is differentiable at `t`. A curve differentiable on
  all of `ℝ` is not claimed.
* Gap to the paper's sentence. The paper speaks of `g` "locally identified by reduced
  observables"; here that is read as: constant on the fibres of `ρ` within a neighbourhood. The
  step from observational equivalence to equal `ρ` (injectivity of `Λ`) is in
  `LocalIdentification.lean` (T2, T4), not here. The paper's hypothesis that `[Dρ; Dg]` has
  constant rank (so that the condition at the one point suffices) is not used here; see T3 there.
* Nothing global: the fibres of `ρ` outside `U` are not addressed.

Setting of Part B. `E` a real Banach space, `F` finite-dimensional; `f : E → F` with
`ContDiffAt ℝ 1 f x₀` and `Module.finrank ℝ (fderiv ℝ f x).range = r` for all `x` near `x₀`
(`∀ᶠ x in 𝓝 x₀`). `(fderiv ℝ f x₀).range` is the range of the derivative at `x₀`, a subspace of
`F` used as a type; `π` is a continuous linear map from `F` onto it that fixes it.

Part B, constant rank (section `ConstantRank`).
* `ker_comp_eq_ker_of_finrank` (linear algebra): if `π ∘ L` is onto `R` and the range of `L` has
  the dimension of `R`, then `ker (π ∘ L) = ker L`.
* `constantRank_reduction` (B1 with its chart). For every neighbourhood `s` of `x₀` there are `π`
  as above and a chart `e` of the submersion `π ∘ f` as in A1, with `x₀ ∈ e.source ⊆ s`, such
  that at every point of the source `f` is C¹ of rank `r` and
  `ker D(π ∘ f) = ker Df`, and such that `f` takes one value on each fibre of `π ∘ f` in the
  source.
* `constantRank_factor` (B1). The same with `V = e.source` and the chart forgotten:
  `f x = Ft (π (f x))` on `V`, `D(π ∘ f)(x)` onto and `ker D(π ∘ f)(x) = ker Df(x)` for `x ∈ V`.
  Here `Ft u = f (e.symm (u, 0))`, and it is C¹ at each point of `π (f '' V)`.
* `constantRank_local_fibres` (B2). For every neighbourhood `s` of `x₀` there is an open `V` with
  `x₀ ∈ V ⊆ s` on which `f` is C¹ of rank `r`, and: each `{x ∈ V | f x = c}` is preconnected;
  for every `G` and `g : E → G` differentiable on `V`, `Dg` vanishes on `ker Df` at every point
  of `V` iff `g` is constant on the fibres of `f` in `V`, and then `g = g' ∘ f` on `V` with `g'`
  differentiable at each point of `f '' V`; and for `x ∈ V`, `Df(x) v = 0` iff `v` is the
  velocity at `0` of a curve through `x` that stays in the fibre of `f` for `t` near `0`.
* `constantRank_sorting_germ` (the sentence of Proposition 2, "Locally", and of H5). For `g`
  differentiable near `x₀`: `Dg` vanishes on `ker Df` at every point near `x₀` iff `g` is
  constant on the fibres of `f` within some neighbourhood of `x₀`.
* `constantRank_normal_form` (B3; Lee, Thm 4.12). There are `π` as above, a chart `φ` of `E`
  with `x₀ ∈ φ.source`, into `range Df(x₀) × ker D(π ∘ f)(x₀)`, and a chart `ψ` of `F` with
  `f x₀ ∈ ψ.source`, into `range Df(x₀) × ker π`, such that `f` maps `φ.source` into `ψ.source`
  and `ψ (f (φ.symm p)) = (p.1, 0)` for every `p` in the target of `φ`. `φ` is C¹ on its source
  and `φ.symm` on its target; `ψ` is C¹ at `f x₀` and `ψ.symm` at `ψ (f x₀)`.
  Here `ψ y = (π y, q (y − Ft (π y)))`, `q` the projection onto `ker π` along the range.

What Part B covers and what it does not.
* The route. The specification sketched: split `E` and `F`, invert `x ↦ (π (f x), π_K x)`, show
  that `f ∘ φ⁻¹` does not depend on the kernel variable. The Lean proof is that argument through
  Part A: `π ∘ f` is a submersion at `x₀`; on its chart domain constant rank gives
  `ker D(π ∘ f) = ker Df` (`π` maps the range of `Df(x)` onto a space of the same dimension, so
  injectively); then A3 (→) with `g := f` says `f` is constant on the fibres of `π ∘ f`.
  Rank–nullity in `E` is not used, so `E` need not be finite-dimensional.
* Totalised operations. `Module.finrank` is `0` on a space of infinite dimension: excluded, `F`
  is finite-dimensional. Each `fderiv ℝ f x` and `fderiv ℝ (π ∘ f) x` is taken where `f` is C¹:
  near `x₀` by `hf`, on `V` by the clause "C¹ of rank `r` at every point of `V`".
* `r` is the rank at `x₀` as well (a property near `x₀` holds at `x₀`); the statements do not
  ask for it separately. `r = 0` and `r = finrank F` are allowed.
* B1 of the specification asked for `π`, `V`, `Ft`. Added: `π` fixes the range, `V ⊆ s`, and
  `Ft` C¹ on `π (f '' V)`.
* The `V` of `constantRank_factor` and of `constantRank_local_fibres` are both the source of the
  chart of `constantRank_reduction`, but each theorem has its own `∃`; one `V` for everything is
  what `constantRank_reduction` gives.
* B3 against Lee's theorem. Regularity is C¹ in and C¹ out, not smooth. The model spaces are
  the range of `Df(x₀)`, the kernel of `D(π ∘ f)(x₀)` (which is the kernel of `Df(x₀)`, as a
  different type) and `ker π`, not `ℝ^r`, `ℝ^{n−r}`, `ℝ^{m−r}`; no bases are chosen. `ψ` and
  `ψ.symm` are C¹ at the base points, so on neighbourhoods of them; the statement does not say
  on all of the source and target of `ψ`. The target of `φ` in B3 is an open set, not a product
  of balls (the chart of B1 is cut down so that `f` maps its source into the source of `ψ`).
  The paper uses B1 and B2 only: a chart of `E` in which the fibres of `f` are the slices.
* Not here: H12 (the bound `‖g(θ′) − g(θ)‖ ≤ 2 κ_g U` to first order).
* Gap to the paper's sentence: as for Part A. In the paper `ρ` has values in the reduced
  parameters; here `f` is that `ρ`, and "locally identified" is read as constant on the fibres of
  `f` within a neighbourhood.

Statements adjusted against the specification, and why.
* A5: the curve is differentiable at `0` and near `0`, not on all of `ℝ` (it is defined through
  the chart).
* The kernel and the range are written `(fderiv ℝ ρ θ).ker` and `(fderiv ℝ f x).range`, which
  are `LinearMap.ker` and `LinearMap.range` of the underlying linear map.
* A1 to A5 share one `U` in `submersion_local_fibres`; A2 to A5 are also stated for any chart.
* Every existence statement but B3 takes a neighbourhood `s` and puts `U` (or `V`) inside it.
  This is what turns "on the one open set constructed" into the paper's "on a neighbourhood"
  (the two `…_sorting_germ` theorems).
* Generality: `E` Banach, not finite-dimensional; `G` any real normed space.
Nothing in the specification was found false. No hypothesis had to be added.

Unused hypotheses: the compile reports none.

Compiling this file does not show that a statement says what the paper's sentence says. The
readings above are the LLM's (2026-12-07); the user has not read the statements against the
hub or the paper.
-/
import Mathlib.Analysis.Calculus.Implicit
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.FDeriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Normed.Module.HahnBanach
import Mathlib.Analysis.Normed.Module.Complemented
import Mathlib.LinearAlgebra.FiniteDimensional.Basic

set_option autoImplicit false

namespace LocalFibres

open Set Filter Topology Metric

/-! ### Part A, for any chart whose first component is `ρ` -/

section Chart

variable {E F K G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [NormedAddCommGroup K] [NormedSpace ℝ K]
  [NormedAddCommGroup G] [NormedSpace ℝ G]

omit [NormedSpace ℝ E] [NormedSpace ℝ F] [NormedSpace ℝ K] in
/-- On the target of the chart, `ρ ∘ e⁻¹` is the first coordinate. -/
theorem chart_rho_symm (ρ : E → F) (e : OpenPartialHomeomorph E (F × K))
    (hfst : ∀ x ∈ e.source, (e x).1 = ρ x) {p : F × K} (hp : p ∈ e.target) :
    ρ (e.symm p) = p.1 := by
  rw [← hfst _ (e.map_target hp), e.right_inv hp]

/-- At a point of the source, `ρ` is differentiable and `Dρ = fst ∘ De`. -/
theorem chart_hasFDerivAt_rho (ρ : E → F) (e : OpenPartialHomeomorph E (F × K))
    (hfst : ∀ x ∈ e.source, (e x).1 = ρ x) (he : ∀ x ∈ e.source, DifferentiableAt ℝ e x)
    {x : E} (hx : x ∈ e.source) :
    HasFDerivAt ρ ((ContinuousLinearMap.fst ℝ F K).comp (fderiv ℝ e x)) x := by
  have h1 : HasFDerivAt (fun y => (e y).1)
      ((ContinuousLinearMap.fst ℝ F K).comp (fderiv ℝ e x)) x := (he x hx).hasFDerivAt.fst
  refine h1.congr_of_eventuallyEq ?_
  filter_upwards [e.open_source.mem_nhds hx] with y hy using (hfst y hy).symm

/-- `Dρ(x) v` is the first component of `De(x) v`. -/
theorem chart_fderiv_rho_apply (ρ : E → F) (e : OpenPartialHomeomorph E (F × K))
    (hfst : ∀ x ∈ e.source, (e x).1 = ρ x) (he : ∀ x ∈ e.source, DifferentiableAt ℝ e x)
    {x : E} (hx : x ∈ e.source) (v : E) :
    fderiv ℝ ρ x v = (fderiv ℝ e x v).1 := by
  rw [(chart_hasFDerivAt_rho ρ e hfst he hx).fderiv]
  rfl

/-- `D(e⁻¹)(e x) ∘ De(x) = id` at a point of the source. -/
theorem chart_fderiv_symm_comp (e : OpenPartialHomeomorph E (F × K))
    (he : ∀ x ∈ e.source, DifferentiableAt ℝ e x)
    (hesymm : ∀ p ∈ e.target, DifferentiableAt ℝ e.symm p)
    {x : E} (hx : x ∈ e.source) (v : E) :
    fderiv ℝ e.symm (e x) (fderiv ℝ e x v) = v := by
  have h1 : HasFDerivAt (e.symm ∘ e) ((fderiv ℝ e.symm (e x)).comp (fderiv ℝ e x)) x :=
    (hesymm (e x) (e.map_source hx)).hasFDerivAt.comp x (he x hx).hasFDerivAt
  have h2 : HasFDerivAt (e.symm ∘ e) (ContinuousLinearMap.id ℝ E) x := by
    refine (hasFDerivAt_id x).congr_of_eventuallyEq ?_
    filter_upwards [e.open_source.mem_nhds hx] with y hy using e.left_inv hy
  have h3 := h1.unique h2
  have h4 := congrArg (fun T : E →L[ℝ] E => T v) h3
  simpa using h4

/-- `De(e⁻¹ p) ∘ D(e⁻¹)(p) = id` at a point of the target. -/
theorem chart_fderiv_comp_symm (e : OpenPartialHomeomorph E (F × K))
    (he : ∀ x ∈ e.source, DifferentiableAt ℝ e x)
    (hesymm : ∀ p ∈ e.target, DifferentiableAt ℝ e.symm p)
    {p : F × K} (hp : p ∈ e.target) (w : F × K) :
    fderiv ℝ e (e.symm p) (fderiv ℝ e.symm p w) = w := by
  have h1 : HasFDerivAt (e ∘ e.symm) ((fderiv ℝ e (e.symm p)).comp (fderiv ℝ e.symm p)) p :=
    (he (e.symm p) (e.map_target hp)).hasFDerivAt.comp p (hesymm p hp).hasFDerivAt
  have h2 : HasFDerivAt (e ∘ e.symm) (ContinuousLinearMap.id ℝ (F × K)) p := by
    refine (hasFDerivAt_id p).congr_of_eventuallyEq ?_
    filter_upwards [e.open_target.mem_nhds hp] with q hq using e.right_inv hq
  have h3 := h1.unique h2
  have h4 := congrArg (fun T : F × K →L[ℝ] F × K => T w) h3
  simpa using h4

omit [NormedSpace ℝ E] in
/-- **A2 for a chart.** If the target is `B₁ ×ˢ B₂` with `B₂` convex, each fibre of `ρ` in the
source is preconnected. -/
theorem chart_fibre_isPreconnected (ρ : E → F) (e : OpenPartialHomeomorph E (F × K))
    (hfst : ∀ x ∈ e.source, (e x).1 = ρ x) (B₁ : Set F) (B₂ : Set K)
    (htgt : e.target = B₁ ×ˢ B₂) (hB₂ : Convex ℝ B₂) (c : F) :
    IsPreconnected {x | x ∈ e.source ∧ ρ x = c} := by
  have hS : IsPreconnected ((({c} : Set F) ∩ B₁) ×ˢ B₂ : Set (F × K)) :=
    (((subsingleton_singleton.anti inter_subset_left).convex).prod hB₂).isPreconnected
  have hsub : ((({c} : Set F) ∩ B₁) ×ˢ B₂ : Set (F × K)) ⊆ e.target := by
    rw [htgt]; exact prod_mono inter_subset_right subset_rfl
  have himg : {x | x ∈ e.source ∧ ρ x = c} = e.symm '' ((({c} : Set F) ∩ B₁) ×ˢ B₂) := by
    ext x
    constructor
    · rintro ⟨hx, hc⟩
      have hex : e x ∈ B₁ ×ˢ B₂ := htgt ▸ e.map_source hx
      refine ⟨e x, ⟨⟨?_, hex.1⟩, hex.2⟩, e.left_inv hx⟩
      rw [mem_singleton_iff, hfst x hx, hc]
    · rintro ⟨p, ⟨⟨hpc, hp1⟩, hp2⟩, rfl⟩
      have hp : p ∈ e.target := hsub ⟨⟨hpc, hp1⟩, hp2⟩
      exact ⟨e.map_target hp, by rw [chart_rho_symm ρ e hfst hp]; exact hpc⟩
  rw [himg]
  exact hS.image _ (e.continuousOn_symm.mono hsub)

/-- **A3 (→) for a chart.** If `Dg` vanishes on `ker Dρ` at every point of the source, `g` is
constant on each fibre of `ρ` in the source. -/
theorem chart_const_on_fibres_of_null (ρ : E → F) (e : OpenPartialHomeomorph E (F × K))
    (hfst : ∀ x ∈ e.source, (e x).1 = ρ x) (B₁ : Set F) (B₂ : Set K)
    (htgt : e.target = B₁ ×ˢ B₂) (hB₂ : Convex ℝ B₂)
    (he : ∀ x ∈ e.source, DifferentiableAt ℝ e x)
    (hesymm : ∀ p ∈ e.target, DifferentiableAt ℝ e.symm p)
    (g : E → G) (hg : ∀ x ∈ e.source, DifferentiableAt ℝ g x)
    (hnull : ∀ x ∈ e.source, ∀ v, fderiv ℝ ρ x v = 0 → fderiv ℝ g x v = 0) :
    ∀ x ∈ e.source, ∀ y ∈ e.source, ρ x = ρ y → g x = g y := by
  intro x hx y hy hxy
  have hex : e x ∈ B₁ ×ˢ B₂ := htgt ▸ e.map_source hx
  have hey : e y ∈ B₁ ×ˢ B₂ := htgt ▸ e.map_source hy
  have hc1 : ρ x ∈ B₁ := by
    have := hex.1
    rwa [hfst x hx] at this
  have hmem : ∀ k ∈ B₂, (ρ x, k) ∈ e.target := fun k hk => by
    rw [htgt]; exact ⟨hc1, hk⟩
  have hder : ∀ k ∈ B₂,
      HasFDerivWithinAt (fun k' : K => g (e.symm (ρ x, k'))) (0 : K →L[ℝ] G) B₂ k := by
    intro k hk
    have hp := hmem k hk
    have hsrc := e.map_target hp
    have h1 : HasFDerivAt (fun k' : K => (ρ x, k')) (ContinuousLinearMap.inr ℝ F K) k :=
      hasFDerivAt_prodMk_right (ρ x) k
    have h2 : HasFDerivAt e.symm (fderiv ℝ e.symm (ρ x, k)) (ρ x, k) :=
      (hesymm _ hp).hasFDerivAt
    have h3 : HasFDerivAt g (fderiv ℝ g (e.symm (ρ x, k))) (e.symm (ρ x, k)) :=
      (hg _ hsrc).hasFDerivAt
    have h4 : HasFDerivAt (fun k' : K => g (e.symm (ρ x, k')))
        ((fderiv ℝ g (e.symm (ρ x, k))).comp
          ((fderiv ℝ e.symm (ρ x, k)).comp (ContinuousLinearMap.inr ℝ F K))) k :=
      h3.comp k (h2.comp k h1)
    have hz : (fderiv ℝ g (e.symm (ρ x, k))).comp
        ((fderiv ℝ e.symm (ρ x, k)).comp (ContinuousLinearMap.inr ℝ F K)) = 0 := by
      ext w
      simp only [ContinuousLinearMap.comp_apply, ContinuousLinearMap.inr_apply,
        ContinuousLinearMap.zero_apply]
      apply hnull _ hsrc
      rw [chart_fderiv_rho_apply ρ e hfst he hsrc, chart_fderiv_comp_symm e he hesymm hp]
    rw [hz] at h4
    exact h4.hasFDerivWithinAt
  have hconst : ∀ k₁ ∈ B₂, ∀ k₂ ∈ B₂, g (e.symm (ρ x, k₁)) = g (e.symm (ρ x, k₂)) := by
    intro k₁ hk₁ k₂ hk₂
    have hle := hB₂.norm_image_sub_le_of_norm_hasFDerivWithin_le (𝕜 := ℝ)
      (f := fun k' : K => g (e.symm (ρ x, k'))) (f' := fun _ => (0 : K →L[ℝ] G)) (C := 0)
      hder (fun _ _ => by simp) hk₁ hk₂
    have h0 : ‖g (e.symm (ρ x, k₂)) - g (e.symm (ρ x, k₁))‖ ≤ 0 := by simpa using hle
    exact (sub_eq_zero.mp (norm_le_zero_iff.mp h0)).symm
  have hgx : g x = g (e.symm (ρ x, (e x).2)) := by
    have hpx : (ρ x, (e x).2) = e x := Prod.ext (hfst x hx).symm rfl
    rw [hpx, e.left_inv hx]
  have hgy : g y = g (e.symm (ρ x, (e y).2)) := by
    have hpy : (ρ x, (e y).2) = e y := Prod.ext (by rw [hfst y hy]; exact hxy) rfl
    rw [hpy, e.left_inv hy]
  rw [hgx, hgy]
  exact hconst _ hex.2 _ hey.2

/-- **The curve in the fibre.** At a point `x` of the source, a vector `v` with `Dρ(x) v = 0`
is the velocity at `0` of a curve through `x` which, for `t` near `0`, stays in the source and
in the fibre of `ρ` through `x`, and is differentiable. -/
theorem chart_curve (ρ : E → F) (e : OpenPartialHomeomorph E (F × K))
    (hfst : ∀ x ∈ e.source, (e x).1 = ρ x)
    (he : ∀ x ∈ e.source, DifferentiableAt ℝ e x)
    (hesymm : ∀ p ∈ e.target, DifferentiableAt ℝ e.symm p)
    {x : E} (hx : x ∈ e.source) (v : E) (hv : fderiv ℝ ρ x v = 0) :
    ∃ γ : ℝ → E, γ 0 = x ∧ HasDerivAt γ v 0 ∧
      ∀ᶠ t in 𝓝 (0 : ℝ), γ t ∈ e.source ∧ ρ (γ t) = ρ x ∧ DifferentiableAt ℝ γ t := by
  have hw1 : (fderiv ℝ e x v).1 = 0 := by
    rw [← chart_fderiv_rho_apply ρ e hfst he hx]; exact hv
  have hℓ : ∀ t : ℝ, HasDerivAt (fun t : ℝ => e x + t • fderiv ℝ e x v) (fderiv ℝ e x v) t := by
    intro t
    have h := ((hasDerivAt_id t).smul_const (fderiv ℝ e x v)).const_add (e x)
    simpa using h
  have hℓ0 : e x + (0 : ℝ) • fderiv ℝ e x v = e x := by simp
  have hev : ∀ᶠ t in 𝓝 (0 : ℝ), e x + t • fderiv ℝ e x v ∈ e.target := by
    have hc : ContinuousAt (fun t : ℝ => e x + t • fderiv ℝ e x v) 0 := (hℓ 0).continuousAt
    refine hc.eventually ?_
    change e.target ∈ 𝓝 (e x + (0 : ℝ) • fderiv ℝ e x v)
    rw [hℓ0]
    exact e.open_target.mem_nhds (e.map_source hx)
  refine ⟨fun t => e.symm (e x + t • fderiv ℝ e x v), ?_, ?_, ?_⟩
  · change e.symm (e x + (0 : ℝ) • fderiv ℝ e x v) = x
    rw [hℓ0, e.left_inv hx]
  · have h1 : HasFDerivAt e.symm (fderiv ℝ e.symm (e x))
        (e x + (0 : ℝ) • fderiv ℝ e x v) := by
      rw [hℓ0]; exact (hesymm _ (e.map_source hx)).hasFDerivAt
    have h2 := h1.comp_hasDerivAt (0 : ℝ) (hℓ 0)
    rw [chart_fderiv_symm_comp e he hesymm hx v] at h2
    exact h2
  · filter_upwards [hev] with t ht
    refine ⟨e.map_target ht, ?_, ?_⟩
    · rw [chart_rho_symm ρ e hfst ht]
      simp [hw1, hfst x hx]
    · exact ((hesymm _ ht).hasFDerivAt.comp_hasDerivAt t (hℓ t)).differentiableAt

/-- **A3 (←) for a chart.** If `g` is constant on each fibre of `ρ` in the source, `Dg` vanishes
on `ker Dρ` at every point of the source. -/
theorem chart_null_of_const_on_fibres (ρ : E → F) (e : OpenPartialHomeomorph E (F × K))
    (hfst : ∀ x ∈ e.source, (e x).1 = ρ x)
    (he : ∀ x ∈ e.source, DifferentiableAt ℝ e x)
    (hesymm : ∀ p ∈ e.target, DifferentiableAt ℝ e.symm p)
    (g : E → G) (hg : ∀ x ∈ e.source, DifferentiableAt ℝ g x)
    (hconst : ∀ x ∈ e.source, ∀ y ∈ e.source, ρ x = ρ y → g x = g y) :
    ∀ x ∈ e.source, ∀ v, fderiv ℝ ρ x v = 0 → fderiv ℝ g x v = 0 := by
  intro x hx v hv
  obtain ⟨γ, hγ0, hγ', hγ⟩ := chart_curve ρ e hfst he hesymm hx v hv
  have h1 : HasDerivAt (g ∘ γ) (fderiv ℝ g x v) 0 := by
    have hgx : HasFDerivAt g (fderiv ℝ g x) (γ 0) := by
      rw [hγ0]; exact (hg x hx).hasFDerivAt
    exact hgx.comp_hasDerivAt 0 hγ'
  have h2 : HasDerivAt (g ∘ γ) (0 : G) 0 := by
    refine (hasDerivAt_const (0 : ℝ) (g x)).congr_of_eventuallyEq ?_
    filter_upwards [hγ] with t ht
    exact hconst _ ht.1 _ hx ht.2.1
  exact h1.unique h2

/-- **A3 for a chart.** `Dg` vanishes on `ker Dρ` at every point of the source iff `g` is
constant on each fibre of `ρ` in the source. -/
theorem chart_sorting (ρ : E → F) (e : OpenPartialHomeomorph E (F × K))
    (hfst : ∀ x ∈ e.source, (e x).1 = ρ x) (B₁ : Set F) (B₂ : Set K)
    (htgt : e.target = B₁ ×ˢ B₂) (hB₂ : Convex ℝ B₂)
    (he : ∀ x ∈ e.source, DifferentiableAt ℝ e x)
    (hesymm : ∀ p ∈ e.target, DifferentiableAt ℝ e.symm p)
    (g : E → G) (hg : ∀ x ∈ e.source, DifferentiableAt ℝ g x) :
    (∀ x ∈ e.source, ∀ v, fderiv ℝ ρ x v = 0 → fderiv ℝ g x v = 0) ↔
      (∀ x ∈ e.source, ∀ y ∈ e.source, ρ x = ρ y → g x = g y) :=
  ⟨chart_const_on_fibres_of_null ρ e hfst B₁ B₂ htgt hB₂ he hesymm g hg,
    chart_null_of_const_on_fibres ρ e hfst he hesymm g hg⟩

omit [NormedSpace ℝ E] [NormedSpace ℝ F] [NormedSpace ℝ K] [NormedAddCommGroup G]
  [NormedSpace ℝ G] in
/-- **A4 for a chart.** If `g` is constant on each fibre of `ρ` in the source, then on the source
`g = g' ∘ ρ` with `g' c = g (e⁻¹ (c, k₀))`, for any `k₀ ∈ B₂`. -/
theorem chart_factorisation (ρ : E → F) (e : OpenPartialHomeomorph E (F × K))
    (hfst : ∀ x ∈ e.source, (e x).1 = ρ x) (B₁ : Set F) (B₂ : Set K)
    (htgt : e.target = B₁ ×ˢ B₂) (g : E → G) {k₀ : K} (hk₀ : k₀ ∈ B₂)
    (hconst : ∀ x ∈ e.source, ∀ y ∈ e.source, ρ x = ρ y → g x = g y) :
    ∀ x ∈ e.source, g x = g (e.symm (ρ x, k₀)) := by
  intro x hx
  have hex : e x ∈ B₁ ×ˢ B₂ := htgt ▸ e.map_source hx
  have hp : (ρ x, k₀) ∈ e.target := by
    rw [htgt]; exact ⟨by rw [← hfst x hx]; exact hex.1, hk₀⟩
  exact hconst x hx _ (e.map_target hp) (by rw [chart_rho_symm ρ e hfst hp])

/-- **A5 for a chart.** At a point `x` of the source, `Dρ(x) v = 0` iff `v` is the velocity at
`0` of a curve through `x` that stays in the fibre of `ρ` through `x` for `t` near `0`. -/
theorem chart_ker_iff_curve (ρ : E → F) (e : OpenPartialHomeomorph E (F × K))
    (hfst : ∀ x ∈ e.source, (e x).1 = ρ x)
    (he : ∀ x ∈ e.source, DifferentiableAt ℝ e x)
    (hesymm : ∀ p ∈ e.target, DifferentiableAt ℝ e.symm p)
    {x : E} (hx : x ∈ e.source) (v : E) :
    fderiv ℝ ρ x v = 0 ↔
      ∃ γ : ℝ → E, γ 0 = x ∧ HasDerivAt γ v 0 ∧ ∀ᶠ t in 𝓝 (0 : ℝ), ρ (γ t) = ρ x := by
  constructor
  · intro hv
    obtain ⟨γ, h0, h1, h2⟩ := chart_curve ρ e hfst he hesymm hx v hv
    exact ⟨γ, h0, h1, h2.mono fun t ht => ht.2.1⟩
  · rintro ⟨γ, hγ0, hγ', hγ⟩
    have hρ : HasFDerivAt ρ (fderiv ℝ ρ x) (γ 0) := by
      rw [hγ0]
      exact (chart_hasFDerivAt_rho ρ e hfst he hx).differentiableAt.hasFDerivAt
    have h1 : HasDerivAt (ρ ∘ γ) (fderiv ℝ ρ x v) 0 := hρ.comp_hasDerivAt 0 hγ'
    have h2 : HasDerivAt (ρ ∘ γ) (0 : F) 0 := by
      refine (hasDerivAt_const (0 : ℝ) (ρ x)).congr_of_eventuallyEq ?_
      filter_upwards [hγ] with t ht using ht
    exact h1.unique h2

/-- At a point of the source, `Dρ` is surjective. -/
theorem chart_fderiv_rho_surjective (ρ : E → F) (e : OpenPartialHomeomorph E (F × K))
    (hfst : ∀ x ∈ e.source, (e x).1 = ρ x)
    (he : ∀ x ∈ e.source, DifferentiableAt ℝ e x)
    (hesymm : ∀ p ∈ e.target, DifferentiableAt ℝ e.symm p)
    {x : E} (hx : x ∈ e.source) :
    Function.Surjective (fderiv ℝ ρ x) := by
  intro u
  refine ⟨fderiv ℝ e.symm (e x) (u, 0), ?_⟩
  rw [chart_fderiv_rho_apply ρ e hfst he hx]
  have h := chart_fderiv_comp_symm e he hesymm (e.map_source hx) (u, (0 : K))
  rw [e.left_inv hx] at h
  rw [h]

end Chart

/-! ### Part A: the chart of a submersion -/

section Submersion

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]

set_option backward.isDefEq.respectTransparency false in
/-- **A1, the chart.** -/
theorem exists_chart (ρ : E → F) (θ : E) (hρ : ContDiffAt ℝ 1 ρ θ)
    (hsurj : Function.Surjective (fderiv ℝ ρ θ)) (s : Set E) (hs : s ∈ 𝓝 θ) :
    ∃ (e : OpenPartialHomeomorph E (F × (fderiv ℝ ρ θ).ker)) (r : ℝ),
      0 < r ∧ θ ∈ e.source ∧ e.source ⊆ s ∧
      e.target = ball (ρ θ) r ×ˢ ball (0 : (fderiv ℝ ρ θ).ker) r ∧
      e θ = (ρ θ, 0) ∧
      (∀ x, (e x).1 = ρ x) ∧
      (∀ x ∈ e.source, ContDiffAt ℝ 1 ρ x) ∧
      (∀ x ∈ e.source, ContDiffAt ℝ 1 e x) ∧
      (∀ p ∈ e.target, ContDiffAt ℝ 1 e.symm p) := by
  have hstrict : HasStrictFDerivAt ρ (fderiv ℝ ρ θ) θ := hρ.hasStrictFDerivAt one_ne_zero
  have hr : (fderiv ℝ ρ θ).range = ⊤ := LinearMap.range_eq_top.mpr hsurj
  haveI : CompleteSpace F := FiniteDimensional.complete ℝ F
  have hker : (fderiv ℝ ρ θ).ker.ClosedComplemented :=
    (fderiv ℝ ρ θ).ker_closedComplemented_of_finiteDimensional_range
  let φ := HasStrictFDerivAt.implicitFunctionDataOfComplemented ρ (fderiv ℝ ρ θ) hstrict hr hker
  let e₀ : OpenPartialHomeomorph E (F × (fderiv ℝ ρ θ).ker) :=
    φ.toOpenPartialHomeomorph
  have hcoe : ∀ x, e₀ x = (ρ x, Classical.choose hker (x - θ)) := fun x => rfl
  have hθ₀ : θ ∈ e₀.source := φ.pt_mem_toOpenPartialHomeomorph_source
  have he₀θ : e₀ θ = (ρ θ, 0) := by rw [hcoe]; simp
  have hcd : ∀ x, ContDiffAt ℝ 1 ρ x → ContDiffAt ℝ 1 e₀ x := by
    intro x hx
    have hfun : (e₀ : E → F × (fderiv ℝ ρ θ).ker) =
        fun x => (ρ x, Classical.choose hker (x - θ)) := funext hcoe
    rw [hfun]
    exact hx.prodMk ((Classical.choose hker).contDiff.contDiffAt.comp x
      (contDiffAt_id.sub contDiffAt_const))
  have hfd : HasFDerivAt e₀
      ((φ.leftDeriv.equivProdOfSurjectiveOfIsCompl φ.rightDeriv φ.range_leftDeriv
        φ.range_rightDeriv φ.isCompl_ker :
          E ≃L[ℝ] F × (fderiv ℝ ρ θ).ker) :
        E →L[ℝ] F × (fderiv ℝ ρ θ).ker) θ :=
    φ.hasStrictFDerivAt.hasFDerivAt
  have hmem : e₀ θ ∈ e₀.target := e₀.map_source hθ₀
  have hsymm : ContDiffAt ℝ 1 e₀.symm (e₀ θ) :=
    e₀.contDiffAt_symm hmem (by rw [e₀.left_inv hθ₀]; exact hfd)
      (by rw [e₀.left_inv hθ₀]; exact hcd θ hρ)
  have h1 : ∀ᶠ p in 𝓝 (e₀ θ), ContDiffAt ℝ 1 e₀.symm p := hsymm.eventually (by simp)
  have h2 : ∀ᶠ p in 𝓝 (e₀ θ), p ∈ e₀.target := e₀.open_target.mem_nhds hmem
  have h3 : ∀ᶠ p in 𝓝 (e₀ θ), e₀.symm p ∈ s ∧ ContDiffAt ℝ 1 ρ (e₀.symm p) := by
    have hc : ContinuousAt e₀.symm (e₀ θ) := e₀.continuousAt_symm hmem
    have hθev : ∀ᶠ x in 𝓝 (e₀.symm (e₀ θ)), x ∈ s ∧ ContDiffAt ℝ 1 ρ x := by
      rw [e₀.left_inv hθ₀]
      exact (eventually_of_mem hs fun x hx => hx).and (hρ.eventually (by simp))
    exact hc.eventually hθev
  obtain ⟨r, hr0, hball⟩ := Metric.eventually_nhds_iff_ball.mp (h1.and (h2.and h3))
  have hBsub : ball (e₀ θ) r ⊆ e₀.target := fun p hp => (hball p hp).2.1
  let e : OpenPartialHomeomorph E (F × (fderiv ℝ ρ θ).ker) :=
    (e₀.symm.restrOpen (ball (e₀ θ) r) isOpen_ball).symm
  have hecoe : (e : E → F × (fderiv ℝ ρ θ).ker) = e₀ := rfl
  have hesymm : (e.symm : F × (fderiv ℝ ρ θ).ker → E) = e₀.symm := rfl
  have htgt : e.target = ball (e₀ θ) r := by
    change e₀.target ∩ ball (e₀ θ) r = ball (e₀ θ) r
    exact inter_eq_right.mpr hBsub
  have hsrc : ∀ x, x ∈ e.source ↔ x ∈ e₀.source ∧ e₀ x ∈ ball (e₀ θ) r := fun x => Iff.rfl
  have hback : ∀ x ∈ e.source, e₀.symm (e₀ x) = x := fun x hx => e₀.left_inv ((hsrc x).mp hx).1
  refine ⟨e, r, hr0, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact (hsrc θ).mpr ⟨hθ₀, mem_ball_self hr0⟩
  · intro x hx
    have := (hball _ ((hsrc x).mp hx).2).2.2.1
    rwa [hback x hx] at this
  · rw [htgt, he₀θ, ball_prod_same]
  · rw [hecoe]; exact he₀θ
  · intro x; rfl
  · intro x hx
    have := (hball _ ((hsrc x).mp hx).2).2.2.2
    rwa [hback x hx] at this
  · intro x hx
    rw [hecoe]
    refine hcd x ?_
    have := (hball _ ((hsrc x).mp hx).2).2.2.2
    rwa [hback x hx] at this
  · intro p hp
    rw [hesymm]
    rw [htgt] at hp
    exact (hball p hp).1

/-- **A1–A5 on one neighbourhood.** -/
theorem submersion_local_fibres (ρ : E → F) (θ : E) (hρ : ContDiffAt ℝ 1 ρ θ)
    (hsurj : Function.Surjective (fderiv ℝ ρ θ)) (s : Set E) (hs : s ∈ 𝓝 θ) :
    ∃ U : Set E, IsOpen U ∧ θ ∈ U ∧ U ⊆ s ∧
      (∀ x ∈ U, ContDiffAt ℝ 1 ρ x ∧ Function.Surjective (fderiv ℝ ρ x)) ∧
      (∃ (e : OpenPartialHomeomorph E (F × (fderiv ℝ ρ θ).ker)) (r : ℝ),
        0 < r ∧ e.source = U ∧
        e.target = ball (ρ θ) r ×ˢ ball (0 : (fderiv ℝ ρ θ).ker) r ∧ ∀ x, (e x).1 = ρ x) ∧
      (∀ c : F, IsPreconnected {x | x ∈ U ∧ ρ x = c}) ∧
      (∀ (G : Type*) [NormedAddCommGroup G] [NormedSpace ℝ G] (g : E → G),
        DifferentiableOn ℝ g U →
          ((∀ x ∈ U, ∀ v, fderiv ℝ ρ x v = 0 → fderiv ℝ g x v = 0) ↔
            (∀ x ∈ U, ∀ y ∈ U, ρ x = ρ y → g x = g y)) ∧
          ((∀ x ∈ U, ∀ y ∈ U, ρ x = ρ y → g x = g y) →
            ∃ g' : F → G, (∀ x ∈ U, g x = g' (ρ x)) ∧ ∀ x ∈ U, DifferentiableAt ℝ g' (ρ x))) ∧
      (∀ x ∈ U, ∀ v : E, fderiv ℝ ρ x v = 0 ↔
        ∃ γ : ℝ → E, γ 0 = x ∧ HasDerivAt γ v 0 ∧ ∀ᶠ t in 𝓝 (0 : ℝ), ρ (γ t) = ρ x) := by
  obtain ⟨e, r, hr0, hθ, hsub, htgt, -, hfst, hρU, heU, hesymmU⟩ :=
    exists_chart ρ θ hρ hsurj s hs
  have hfst' : ∀ x ∈ e.source, (e x).1 = ρ x := fun x _ => hfst x
  have he : ∀ x ∈ e.source, DifferentiableAt ℝ e x := fun x hx =>
    (heU x hx).differentiableAt one_ne_zero
  have hesymm : ∀ p ∈ e.target, DifferentiableAt ℝ e.symm p := fun p hp =>
    (hesymmU p hp).differentiableAt one_ne_zero
  have hB₂ : Convex ℝ (ball (0 : (fderiv ℝ ρ θ).ker) r) := convex_ball 0 r
  refine ⟨e.source, e.open_source, hθ, hsub, ?_, ⟨e, r, hr0, rfl, htgt, hfst⟩, ?_, ?_, ?_⟩
  · exact fun x hx => ⟨hρU x hx, chart_fderiv_rho_surjective ρ e hfst' he hesymm hx⟩
  · exact fun c => chart_fibre_isPreconnected ρ e hfst' _ _ htgt hB₂ c
  · intro G instG instG' g hg
    have hg' : ∀ x ∈ e.source, DifferentiableAt ℝ g x := fun x hx =>
      (hg x hx).differentiableAt (e.open_source.mem_nhds hx)
    refine ⟨chart_sorting ρ e hfst' _ _ htgt hB₂ he hesymm g hg', fun hconst => ?_⟩
    refine ⟨fun c => g (e.symm (c, 0)),
      chart_factorisation ρ e hfst' _ _ htgt g (mem_ball_self hr0) hconst, ?_⟩
    intro x hx
    have hex : e x ∈ ball (ρ θ) r ×ˢ ball (0 : (fderiv ℝ ρ θ).ker) r :=
      htgt ▸ e.map_source hx
    have hp : (ρ x, (0 : (fderiv ℝ ρ θ).ker)) ∈ e.target := by
      rw [htgt]; exact ⟨by rw [← hfst x]; exact hex.1, mem_ball_self hr0⟩
    have h1 : HasFDerivAt (fun c : F => (c, (0 : (fderiv ℝ ρ θ).ker)))
        (ContinuousLinearMap.inl ℝ F (fderiv ℝ ρ θ).ker) (ρ x) :=
      hasFDerivAt_prodMk_left (ρ x) 0
    exact ((hg' _ (e.map_target hp)).hasFDerivAt.comp (ρ x)
      ((hesymm _ hp).hasFDerivAt.comp (ρ x) h1)).differentiableAt
  · exact fun x hx v => chart_ker_iff_curve ρ e hfst' he hesymm hx v

/-- **A3 as the paper states it.** -/
theorem submersion_sorting_germ {G : Type*} [NormedAddCommGroup G] [NormedSpace ℝ G]
    (ρ : E → F) (θ : E) (hρ : ContDiffAt ℝ 1 ρ θ)
    (hsurj : Function.Surjective (fderiv ℝ ρ θ)) (g : E → G)
    (hg : ∀ᶠ x in 𝓝 θ, DifferentiableAt ℝ g x) :
    (∀ᶠ x in 𝓝 θ, ∀ v, fderiv ℝ ρ x v = 0 → fderiv ℝ g x v = 0) ↔
      (∃ U ∈ 𝓝 θ, ∀ x ∈ U, ∀ y ∈ U, ρ x = ρ y → g x = g y) := by
  constructor
  · intro hnull
    obtain ⟨U, hUo, hθ, hsub, -, -, -, hsort, -⟩ :=
      submersion_local_fibres ρ θ hρ hsurj _ (hnull.and hg)
    have hgU : DifferentiableOn ℝ g U := fun x hx => (hsub hx).2.differentiableWithinAt
    exact ⟨U, hUo.mem_nhds hθ, ((hsort G g hgU).1).mp fun x hx => (hsub hx).1⟩
  · rintro ⟨U₁, hU₁, hconst⟩
    obtain ⟨U, hUo, hθ, hsub, -, -, -, hsort, -⟩ :=
      submersion_local_fibres ρ θ hρ hsurj (U₁ ∩ {x | DifferentiableAt ℝ g x})
        (inter_mem hU₁ hg)
    have hgU : DifferentiableOn ℝ g U := fun x hx => (hsub hx).2.differentiableWithinAt
    have hnull := ((hsort G g hgU).1).mpr fun x hx y hy hxy =>
      hconst x (hsub hx).1 y (hsub hy).1 hxy
    exact eventually_of_mem (hUo.mem_nhds hθ) hnull

end Submersion

/-! ### Part B: constant rank, by reduction to Part A -/

section ConstantRank

/-- **Linear algebra for B1.** If `π ∘ L` is onto `R` and the range of `L` has the dimension of
`R`, then `π ∘ L` and `L` have the same kernel. -/
theorem ker_comp_eq_ker_of_finrank {E F R : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    [NormedAddCommGroup R] [NormedSpace ℝ R] [FiniteDimensional ℝ R]
    (L : E →L[ℝ] F) (π : F →L[ℝ] R) (hsurj : Function.Surjective (π.comp L))
    (hrank : Module.finrank ℝ L.range = Module.finrank ℝ R) :
    (π.comp L).ker = L.ker := by
  ext v
  simp only [LinearMap.mem_ker, ContinuousLinearMap.coe_coe, ContinuousLinearMap.comp_apply]
  constructor
  · intro hv
    let πL : L.range →ₗ[ℝ] R := (π : F →ₗ[ℝ] R).domRestrict L.range
    have hπLsurj : Function.Surjective πL := by
      intro u
      obtain ⟨w, hw⟩ := hsurj u
      exact ⟨⟨L w, LinearMap.mem_range_self (L : E →ₗ[ℝ] F) w⟩, hw⟩
    have hπLinj : Function.Injective πL :=
      (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hrank).mpr hπLsurj
    have h0 : (⟨L v, LinearMap.mem_range_self (L : E →ₗ[ℝ] F) v⟩ : L.range) = 0 :=
      hπLinj (by rw [map_zero]; exact hv)
    exact congrArg Subtype.val h0
  · intro hv
    rw [hv, map_zero]

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]

set_option backward.isDefEq.respectTransparency false in
/-- **B1 with its chart.** `f` is C¹ near `x₀` and the rank of `Df` is `r` near `x₀`. Then there
are a continuous projection `π` of `F` onto the range of `Df(x₀)` and a chart `e` for the
submersion `π ∘ f`, as in `exists_chart`, with source inside any given neighbourhood `s` of `x₀`,
such that on the source: `f` is C¹ of rank `r`, `π ∘ f` and `f` have the same kernel of the
derivative, and `f` takes one value on each fibre of `π ∘ f`. -/
theorem constantRank_reduction (f : E → F) (x₀ : E) (r : ℕ) (hf : ContDiffAt ℝ 1 f x₀)
    (hrank : ∀ᶠ x in 𝓝 x₀, Module.finrank ℝ (fderiv ℝ f x).range = r)
    (s : Set E) (hs : s ∈ 𝓝 x₀) :
    ∃ (π : F →L[ℝ] (fderiv ℝ f x₀).range)
      (e : OpenPartialHomeomorph E ((fderiv ℝ f x₀).range × (fderiv ℝ (π ∘ f) x₀).ker))
      (δ : ℝ),
      (∀ y : (fderiv ℝ f x₀).range, π y = y) ∧ 0 < δ ∧ x₀ ∈ e.source ∧ e.source ⊆ s ∧
      e.target = ball (π (f x₀)) δ ×ˢ ball (0 : (fderiv ℝ (π ∘ f) x₀).ker) δ ∧
      (∀ x, (e x).1 = π (f x)) ∧
      (∀ x ∈ e.source, ContDiffAt ℝ 1 f x ∧ Module.finrank ℝ (fderiv ℝ f x).range = r) ∧
      (∀ x ∈ e.source, ContDiffAt ℝ 1 e x) ∧
      (∀ p ∈ e.target, ContDiffAt ℝ 1 e.symm p) ∧
      (∀ x ∈ e.source, (fderiv ℝ (π ∘ f) x).ker = (fderiv ℝ f x).ker) ∧
      (∀ x ∈ e.source, ∀ y ∈ e.source, π (f x) = π (f y) → f x = f y) := by
  obtain ⟨π, hπ⟩ := Submodule.ClosedComplemented.of_finiteDimensional (fderiv ℝ f x₀).range
  have hr0 : Module.finrank ℝ (fderiv ℝ f x₀).range = r := hrank.self_of_nhds
  have hπf : ContDiffAt ℝ 1 (π ∘ f) x₀ := π.contDiff.contDiffAt.comp x₀ hf
  have hfd : ∀ x, DifferentiableAt ℝ f x → fderiv ℝ (π ∘ f) x = π.comp (fderiv ℝ f x) :=
    fun x hx => (π.hasFDerivAt.comp x hx.hasFDerivAt).fderiv
  have hsurj₀ : Function.Surjective (fderiv ℝ (π ∘ f) x₀) := by
    rw [hfd x₀ (hf.differentiableAt one_ne_zero)]
    intro u
    obtain ⟨v, hv⟩ := u.2
    refine ⟨v, ?_⟩
    have hv' : fderiv ℝ f x₀ v = (u : F) := hv
    rw [ContinuousLinearMap.comp_apply, hv']
    exact hπ u
  have hs' : s ∩ {x | ContDiffAt ℝ 1 f x ∧ Module.finrank ℝ (fderiv ℝ f x).range = r} ∈ 𝓝 x₀ :=
    inter_mem hs ((hf.eventually (by simp)).and hrank)
  obtain ⟨e, δ, hδ, hx₀, hsub, htgt, -, hfst, -, heU, hesymmU⟩ :=
    exists_chart (π ∘ f) x₀ hπf hsurj₀ _ hs'
  have hfst' : ∀ x ∈ e.source, (e x).1 = (π ∘ f) x := fun x _ => hfst x
  have he : ∀ x ∈ e.source, DifferentiableAt ℝ e x := fun x hx =>
    (heU x hx).differentiableAt one_ne_zero
  have hesymm : ∀ p ∈ e.target, DifferentiableAt ℝ e.symm p := fun p hp =>
    (hesymmU p hp).differentiableAt one_ne_zero
  have hfU : ∀ x ∈ e.source, DifferentiableAt ℝ f x := fun x hx =>
    (hsub hx).2.1.differentiableAt one_ne_zero
  have hker : ∀ x ∈ e.source, (fderiv ℝ (π ∘ f) x).ker = (fderiv ℝ f x).ker := by
    intro x hx
    have hsx : Function.Surjective (fderiv ℝ (π ∘ f) x) :=
      chart_fderiv_rho_surjective (π ∘ f) e hfst' he hesymm hx
    rw [hfd x (hfU x hx)] at hsx ⊢
    exact ker_comp_eq_ker_of_finrank (fderiv ℝ f x) π hsx ((hsub hx).2.2.trans hr0.symm)
  refine ⟨π, e, δ, hπ, hδ, hx₀, fun x hx => (hsub hx).1, htgt, hfst,
    fun x hx => (hsub hx).2, heU, hesymmU, hker, ?_⟩
  refine chart_const_on_fibres_of_null (π ∘ f) e hfst' _ _ htgt (convex_ball 0 δ) he hesymm f
    hfU ?_
  intro x hx v hv
  have hmem : v ∈ (fderiv ℝ (π ∘ f) x).ker := hv
  rw [hker x hx] at hmem
  exact hmem

/-- **B1, the heart of the constant rank theorem.** There are a continuous projection `π` of `F`
onto the range of `Df(x₀)`, an open `V ∋ x₀` inside any given neighbourhood `s`, and `Ft` with
`f = Ft ∘ π ∘ f` on `V`, such that at every point of `V` the derivative of `π ∘ f` is onto and
has the kernel of `Df`. `Ft` is C¹ at each point of `π (f '' V)`. -/
theorem constantRank_factor (f : E → F) (x₀ : E) (r : ℕ) (hf : ContDiffAt ℝ 1 f x₀)
    (hrank : ∀ᶠ x in 𝓝 x₀, Module.finrank ℝ (fderiv ℝ f x).range = r)
    (s : Set E) (hs : s ∈ 𝓝 x₀) :
    ∃ (π : F →L[ℝ] (fderiv ℝ f x₀).range) (V : Set E) (Ft : (fderiv ℝ f x₀).range → F),
      (∀ y : (fderiv ℝ f x₀).range, π y = y) ∧ IsOpen V ∧ x₀ ∈ V ∧ V ⊆ s ∧
      (∀ x ∈ V, f x = Ft (π (f x))) ∧
      (∀ x ∈ V, Function.Surjective (fderiv ℝ (π ∘ f) x)) ∧
      (∀ x ∈ V, (fderiv ℝ (π ∘ f) x).ker = (fderiv ℝ f x).ker) ∧
      (∀ x ∈ V, ContDiffAt ℝ 1 Ft (π (f x))) := by
  obtain ⟨π, e, δ, hπ, hδ, hx₀, hsub, htgt, hfst, hfU, heU, hesymmU, hker, hconst⟩ :=
    constantRank_reduction f x₀ r hf hrank s hs
  have hfst' : ∀ x ∈ e.source, (e x).1 = (π ∘ f) x := fun x _ => hfst x
  have he : ∀ x ∈ e.source, DifferentiableAt ℝ e x := fun x hx =>
    (heU x hx).differentiableAt one_ne_zero
  have hesymm : ∀ p ∈ e.target, DifferentiableAt ℝ e.symm p := fun p hp =>
    (hesymmU p hp).differentiableAt one_ne_zero
  refine ⟨π, e.source, fun u => f (e.symm (u, 0)), hπ, e.open_source, hx₀, hsub, ?_, ?_, hker, ?_⟩
  · exact chart_factorisation (π ∘ f) e hfst' _ _ htgt f (mem_ball_self hδ) hconst
  · exact fun x hx => chart_fderiv_rho_surjective (π ∘ f) e hfst' he hesymm hx
  · intro x hx
    have hex : e x ∈ ball (π (f x₀)) δ ×ˢ ball (0 : (fderiv ℝ (π ∘ f) x₀).ker) δ :=
      htgt ▸ e.map_source hx
    have hp : (π (f x), (0 : (fderiv ℝ (π ∘ f) x₀).ker)) ∈ e.target := by
      rw [htgt]; exact ⟨by rw [← hfst x]; exact hex.1, mem_ball_self hδ⟩
    have h1 : ContDiffAt ℝ 1 (fun u : (fderiv ℝ f x₀).range =>
        (u, (0 : (fderiv ℝ (π ∘ f) x₀).ker))) (π (f x)) :=
      contDiffAt_id.prodMk contDiffAt_const
    have h2 : ContDiffAt ℝ 1 (fun u : (fderiv ℝ f x₀).range =>
        e.symm (u, (0 : (fderiv ℝ (π ∘ f) x₀).ker))) (π (f x)) :=
      (hesymmU _ hp).comp (π (f x)) h1
    exact ((hfU _ (e.map_target hp)).1).comp (π (f x)) h2

/-- **B2: A2 to A5 for a map of constant rank, on one neighbourhood.** -/
theorem constantRank_local_fibres (f : E → F) (x₀ : E) (r : ℕ) (hf : ContDiffAt ℝ 1 f x₀)
    (hrank : ∀ᶠ x in 𝓝 x₀, Module.finrank ℝ (fderiv ℝ f x).range = r)
    (s : Set E) (hs : s ∈ 𝓝 x₀) :
    ∃ V : Set E, IsOpen V ∧ x₀ ∈ V ∧ V ⊆ s ∧
      (∀ x ∈ V, ContDiffAt ℝ 1 f x ∧ Module.finrank ℝ (fderiv ℝ f x).range = r) ∧
      (∀ c : F, IsPreconnected {x | x ∈ V ∧ f x = c}) ∧
      (∀ (G : Type*) [NormedAddCommGroup G] [NormedSpace ℝ G] (g : E → G),
        DifferentiableOn ℝ g V →
          ((∀ x ∈ V, ∀ v, fderiv ℝ f x v = 0 → fderiv ℝ g x v = 0) ↔
            (∀ x ∈ V, ∀ y ∈ V, f x = f y → g x = g y)) ∧
          ((∀ x ∈ V, ∀ y ∈ V, f x = f y → g x = g y) →
            ∃ g' : F → G, (∀ x ∈ V, g x = g' (f x)) ∧ ∀ x ∈ V, DifferentiableAt ℝ g' (f x))) ∧
      (∀ x ∈ V, ∀ v : E, fderiv ℝ f x v = 0 ↔
        ∃ γ : ℝ → E, γ 0 = x ∧ HasDerivAt γ v 0 ∧ ∀ᶠ t in 𝓝 (0 : ℝ), f (γ t) = f x) := by
  obtain ⟨π, e, δ, -, hδ, hx₀, hsub, htgt, hfst, hfU, heU, hesymmU, hker, hconst⟩ :=
    constantRank_reduction f x₀ r hf hrank s hs
  have hfst' : ∀ x ∈ e.source, (e x).1 = (π ∘ f) x := fun x _ => hfst x
  have he : ∀ x ∈ e.source, DifferentiableAt ℝ e x := fun x hx =>
    (heU x hx).differentiableAt one_ne_zero
  have hesymm : ∀ p ∈ e.target, DifferentiableAt ℝ e.symm p := fun p hp =>
    (hesymmU p hp).differentiableAt one_ne_zero
  have hB₂ : Convex ℝ (ball (0 : (fderiv ℝ (π ∘ f) x₀).ker) δ) := convex_ball 0 δ
  -- on the source, `Dρ v = 0 ↔ Df v = 0` and `ρ x = ρ y ↔ f x = f y`, for `ρ = π ∘ f`
  have hkey : ∀ x ∈ e.source, ∀ v : E, fderiv ℝ (π ∘ f) x v = 0 ↔ fderiv ℝ f x v = 0 :=
    fun x hx v => by simpa using SetLike.ext_iff.mp (hker x hx) v
  have hfib : ∀ x ∈ e.source, ∀ y ∈ e.source, (π ∘ f) x = (π ∘ f) y ↔ f x = f y :=
    fun x hx y hy => ⟨hconst x hx y hy, fun h => congrArg π h⟩
  refine ⟨e.source, e.open_source, hx₀, hsub, hfU, ?_, ?_, ?_⟩
  · intro c
    by_cases hc : ∃ x₁ ∈ e.source, f x₁ = c
    · obtain ⟨x₁, hx₁, rfl⟩ := hc
      have hset : {x | x ∈ e.source ∧ f x = f x₁} =
          {x | x ∈ e.source ∧ (π ∘ f) x = π (f x₁)} := by
        ext x
        exact ⟨fun ⟨hx, h⟩ => ⟨hx, (hfib x hx x₁ hx₁).mpr h⟩,
          fun ⟨hx, h⟩ => ⟨hx, (hfib x hx x₁ hx₁).mp h⟩⟩
      rw [hset]
      exact chart_fibre_isPreconnected (π ∘ f) e hfst' _ _ htgt hB₂ _
    · have hset : {x | x ∈ e.source ∧ f x = c} = ∅ := by
        ext x
        simp only [mem_setOf_eq, mem_empty_iff_false, iff_false]
        exact fun ⟨hx, h⟩ => hc ⟨x, hx, h⟩
      rw [hset]
      exact isPreconnected_empty
  · intro G instG instG' g hg
    have hg' : ∀ x ∈ e.source, DifferentiableAt ℝ g x := fun x hx =>
      (hg x hx).differentiableAt (e.open_source.mem_nhds hx)
    have hsort := chart_sorting (π ∘ f) e hfst' _ _ htgt hB₂ he hesymm g hg'
    have hfibg : (∀ x ∈ e.source, ∀ y ∈ e.source, f x = f y → g x = g y) ↔
        (∀ x ∈ e.source, ∀ y ∈ e.source, (π ∘ f) x = (π ∘ f) y → g x = g y) :=
      ⟨fun h x hx y hy hxy => h x hx y hy ((hfib x hx y hy).mp hxy),
        fun h x hx y hy hxy => h x hx y hy ((hfib x hx y hy).mpr hxy)⟩
    refine ⟨?_, fun hconstg => ?_⟩
    · rw [hfibg, ← hsort]
      exact ⟨fun h x hx v hv => h x hx v ((hkey x hx v).mp hv),
        fun h x hx v hv => h x hx v ((hkey x hx v).mpr hv)⟩
    · refine ⟨fun c => g (e.symm (π c, 0)),
        chart_factorisation (π ∘ f) e hfst' _ _ htgt g (mem_ball_self hδ) (hfibg.mp hconstg), ?_⟩
      intro x hx
      have hex : e x ∈ ball (π (f x₀)) δ ×ˢ ball (0 : (fderiv ℝ (π ∘ f) x₀).ker) δ :=
        htgt ▸ e.map_source hx
      have hp : (π (f x), (0 : (fderiv ℝ (π ∘ f) x₀).ker)) ∈ e.target := by
        rw [htgt]; exact ⟨by rw [← hfst x]; exact hex.1, mem_ball_self hδ⟩
      have h1 : HasFDerivAt (fun c : F => (π c, (0 : (fderiv ℝ (π ∘ f) x₀).ker)))
          ((ContinuousLinearMap.inl ℝ (fderiv ℝ f x₀).range (fderiv ℝ (π ∘ f) x₀).ker).comp π)
          (f x) :=
        (hasFDerivAt_prodMk_left (π (f x)) (0 : (fderiv ℝ (π ∘ f) x₀).ker)).comp (f x)
          π.hasFDerivAt
      exact ((hg' _ (e.map_target hp)).hasFDerivAt.comp (f x)
        ((hesymm _ hp).hasFDerivAt.comp (f x) h1)).differentiableAt
  · intro x hx v
    constructor
    · intro hv
      obtain ⟨γ, h0, h1, h2⟩ :=
        chart_curve (π ∘ f) e hfst' he hesymm hx v ((hkey x hx v).mpr hv)
      exact ⟨γ, h0, h1, h2.mono fun t ht => (hfib _ ht.1 x hx).mp ht.2.1⟩
    · rintro ⟨γ, hγ0, hγ', hγ⟩
      have hfx : HasFDerivAt f (fderiv ℝ f x) (γ 0) := by
        rw [hγ0]
        exact ((hfU x hx).1.differentiableAt one_ne_zero).hasFDerivAt
      have h1 : HasDerivAt (f ∘ γ) (fderiv ℝ f x v) 0 := hfx.comp_hasDerivAt 0 hγ'
      have h2 : HasDerivAt (f ∘ γ) (0 : F) 0 := by
        refine (hasDerivAt_const (0 : ℝ) (f x)).congr_of_eventuallyEq ?_
        filter_upwards [hγ] with t ht using ht
      exact h1.unique h2

/-- **B2, A3 as the paper states it.** For `f` of constant rank near `x₀` and `g` differentiable
near `x₀`: `Dg` vanishes on `ker Df` at every point near `x₀` iff `g` is constant on the fibres
of `f` within some neighbourhood of `x₀`. -/
theorem constantRank_sorting_germ {G : Type*} [NormedAddCommGroup G] [NormedSpace ℝ G]
    (f : E → F) (x₀ : E) (r : ℕ) (hf : ContDiffAt ℝ 1 f x₀)
    (hrank : ∀ᶠ x in 𝓝 x₀, Module.finrank ℝ (fderiv ℝ f x).range = r) (g : E → G)
    (hg : ∀ᶠ x in 𝓝 x₀, DifferentiableAt ℝ g x) :
    (∀ᶠ x in 𝓝 x₀, ∀ v, fderiv ℝ f x v = 0 → fderiv ℝ g x v = 0) ↔
      (∃ V ∈ 𝓝 x₀, ∀ x ∈ V, ∀ y ∈ V, f x = f y → g x = g y) := by
  constructor
  · intro hnull
    obtain ⟨V, hVo, hx₀, hsub, -, -, hsort, -⟩ :=
      constantRank_local_fibres f x₀ r hf hrank _ (hnull.and hg)
    have hgV : DifferentiableOn ℝ g V := fun x hx => (hsub hx).2.differentiableWithinAt
    exact ⟨V, hVo.mem_nhds hx₀, ((hsort G g hgV).1).mp fun x hx => (hsub hx).1⟩
  · rintro ⟨V₁, hV₁, hconst⟩
    obtain ⟨V, hVo, hx₀, hsub, -, -, hsort, -⟩ :=
      constantRank_local_fibres f x₀ r hf hrank (V₁ ∩ {x | DifferentiableAt ℝ g x})
        (inter_mem hV₁ hg)
    have hgV : DifferentiableOn ℝ g V := fun x hx => (hsub hx).2.differentiableWithinAt
    have hnull := ((hsort G g hgV).1).mpr fun x hx y hy hxy =>
      hconst x (hsub hx).1 y (hsub hy).1 hxy
    exact eventually_of_mem (hVo.mem_nhds hx₀) hnull

end ConstantRank

/-! ### Part B3: the normal form with a chart of `F` -/

section NormalForm

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]

set_option backward.isDefEq.respectTransparency false in
/-- **B3, the constant rank theorem in normal form** (Lee, Thm 4.12). There are a chart `φ` of
`E` at `x₀` and a chart `ψ` of `F` at `f x₀`, with `f` mapping the source of `φ` into the source
of `ψ`, such that `ψ ∘ f ∘ φ⁻¹` is `(u, k) ↦ (u, 0)` on the target of `φ`. -/
theorem constantRank_normal_form (f : E → F) (x₀ : E) (r : ℕ) (hf : ContDiffAt ℝ 1 f x₀)
    (hrank : ∀ᶠ x in 𝓝 x₀, Module.finrank ℝ (fderiv ℝ f x).range = r) :
    ∃ (π : F →L[ℝ] (fderiv ℝ f x₀).range)
      (φ : OpenPartialHomeomorph E ((fderiv ℝ f x₀).range × (fderiv ℝ (π ∘ f) x₀).ker))
      (ψ : OpenPartialHomeomorph F ((fderiv ℝ f x₀).range × π.ker)),
      x₀ ∈ φ.source ∧ f x₀ ∈ ψ.source ∧ (∀ x ∈ φ.source, f x ∈ ψ.source) ∧
      (∀ x ∈ φ.source, ContDiffAt ℝ 1 φ x) ∧ (∀ p ∈ φ.target, ContDiffAt ℝ 1 φ.symm p) ∧
      ContDiffAt ℝ 1 ψ (f x₀) ∧ ContDiffAt ℝ 1 ψ.symm (ψ (f x₀)) ∧
      (∀ p ∈ φ.target, ψ (f (φ.symm p)) = (p.1, 0)) := by
  obtain ⟨π, e, δ, hπ, hδ, hx₀, -, htgt, hfst, hfU, heU, hesymmU, -, hconst⟩ :=
    constantRank_reduction f x₀ r hf hrank univ univ_mem
  haveI : CompleteSpace F := FiniteDimensional.complete ℝ F
  have hfst' : ∀ x ∈ e.source, (e x).1 = (π ∘ f) x := fun x _ => hfst x
  have hfac : ∀ x ∈ e.source, f x = f (e.symm (π (f x), 0)) :=
    chart_factorisation (π ∘ f) e hfst' _ _ htgt f (mem_ball_self hδ) hconst
  have hp₀ : (π (f x₀), (0 : (fderiv ℝ (π ∘ f) x₀).ker)) ∈ e.target := by
    rw [htgt]; exact ⟨mem_ball_self hδ, mem_ball_self hδ⟩
  have hFt : ContDiffAt ℝ 1
      (fun u : (fderiv ℝ f x₀).range => f (e.symm (u, (0 : (fderiv ℝ (π ∘ f) x₀).ker))))
      (π (f x₀)) :=
    ((hfU _ (e.map_target hp₀)).1).comp (π (f x₀))
      ((hesymmU _ hp₀).comp (π (f x₀)) (contDiffAt_id.prodMk contDiffAt_const))
  -- the projection of `F` onto `ker π` along the range of `Df(x₀)`
  let q : F →L[ℝ] π.ker := π.projKerOfRightInverse (fderiv ℝ f x₀).range.subtypeL hπ
  let Ft : (fderiv ℝ f x₀).range → F := fun u => f (e.symm (u, 0))
  let ψf : F → (fderiv ℝ f x₀).range × π.ker := fun y => (π y, q (y - Ft (π y)))
  let A : (fderiv ℝ f x₀).range →L[ℝ] F := fderiv ℝ Ft (π (f x₀))
  let T : F →L[ℝ] (fderiv ℝ f x₀).range × π.ker :=
    π.prod (q.comp (ContinuousLinearMap.id ℝ F - A.comp π))
  have hψfd : HasFDerivAt ψf T (f x₀) :=
    π.hasFDerivAt.prodMk (q.hasFDerivAt.comp (f x₀) ((hasFDerivAt_id (f x₀)).sub
      ((hFt.differentiableAt one_ne_zero).hasFDerivAt.comp (f x₀) π.hasFDerivAt)))
  have hψcd : ContDiffAt ℝ 1 ψf (f x₀) :=
    π.contDiff.contDiffAt.prodMk (q.contDiff.contDiffAt.comp (f x₀)
      (contDiffAt_id.sub (hFt.comp (f x₀) π.contDiff.contDiffAt)))
  have hTker : ∀ h : F, T h = 0 → h = 0 := by
    intro h h0
    have hπh : π h = 0 := by simpa [T] using congrArg Prod.fst h0
    have hqh : q h = 0 := by
      have h2 := congrArg Prod.snd h0
      simpa [T, hπh] using h2
    have hcoe : ((q h : π.ker) : F) = h - (fderiv ℝ f x₀).range.subtypeL (π h) :=
      ContinuousLinearMap.coe_projKerOfRightInverse_apply π (fderiv ℝ f x₀).range.subtypeL hπ h
    rw [hqh, hπh] at hcoe
    simpa using hcoe.symm
  have hTinj : Function.Injective T := (injective_iff_map_eq_zero T).mpr hTker
  have hdim : Module.finrank ℝ F = Module.finrank ℝ ((fderiv ℝ f x₀).range × π.ker) := by
    have hsurjπ : Function.Surjective π := fun u => ⟨u, hπ u⟩
    have h1 := LinearMap.finrank_range_add_finrank_ker (π : F →ₗ[ℝ] (fderiv ℝ f x₀).range)
    rw [LinearMap.range_eq_top.mpr hsurjπ, finrank_top] at h1
    rw [Module.finrank_prod]
    exact h1.symm
  let T' : F ≃L[ℝ] (fderiv ℝ f x₀).range × π.ker :=
    ((T : F →ₗ[ℝ] (fderiv ℝ f x₀).range × π.ker).linearEquivOfInjective hTinj
      hdim).toContinuousLinearEquiv
  have hT' : (T' : F →L[ℝ] (fderiv ℝ f x₀).range × π.ker) = T :=
    ContinuousLinearMap.ext fun h => rfl
  have hψfd' : HasFDerivAt ψf (T' : F →L[ℝ] (fderiv ℝ f x₀).range × π.ker) (f x₀) := by
    rw [hT']; exact hψfd
  let ψ : OpenPartialHomeomorph F ((fderiv ℝ f x₀).range × π.ker) :=
    hψcd.toOpenPartialHomeomorph ψf hψfd' one_ne_zero
  have hψcoe : (ψ : F → (fderiv ℝ f x₀).range × π.ker) = ψf := rfl
  have hψmem : f x₀ ∈ ψ.source := hψcd.mem_toOpenPartialHomeomorph_source hψfd' one_ne_zero
  have hψsymm : ContDiffAt ℝ 1 ψ.symm (ψ (f x₀)) :=
    ψ.contDiffAt_symm (ψ.map_source hψmem) (by rw [ψ.left_inv hψmem]; exact hψfd')
      (by rw [ψ.left_inv hψmem]; exact hψcd)
  -- cut the chart of `E` down so that `f` maps its source into the source of `ψ`
  have hfcont : ContinuousOn f e.source := fun x hx =>
    ((hfU x hx).1.differentiableAt one_ne_zero).continuousAt.continuousWithinAt
  have hopen : IsOpen (e.source ∩ f ⁻¹' ψ.source) :=
    hfcont.isOpen_inter_preimage e.open_source ψ.open_source
  let φ : OpenPartialHomeomorph E ((fderiv ℝ f x₀).range × (fderiv ℝ (π ∘ f) x₀).ker) :=
    e.restrOpen (e.source ∩ f ⁻¹' ψ.source) hopen
  have hφsrc : ∀ x, x ∈ φ.source ↔ x ∈ e.source ∧ x ∈ e.source ∩ f ⁻¹' ψ.source :=
    fun x => Iff.rfl
  have hφtgt : ∀ p, p ∈ φ.target → p ∈ e.target := fun p hp => hp.1
  refine ⟨π, φ, ψ, ?_, hψmem, ?_, ?_, ?_, ?_, hψsymm, ?_⟩
  · exact (hφsrc x₀).mpr ⟨hx₀, hx₀, hψmem⟩
  · exact fun x hx => ((hφsrc x).mp hx).2.2
  · exact fun x hx => heU x ((hφsrc x).mp hx).1
  · exact fun p hp => hesymmU p (hφtgt p hp)
  · rw [hψcoe]; exact hψcd
  · intro p hp
    have hpe : p ∈ e.target := hφtgt p hp
    have hx : e.symm p ∈ e.source := e.map_target hpe
    have hπp : π (f (e.symm p)) = p.1 := chart_rho_symm (π ∘ f) e hfst' hpe
    change ψf (f (e.symm p)) = (p.1, 0)
    have hsub : f (e.symm p) - Ft (π (f (e.symm p))) = 0 := sub_eq_zero.mpr (hfac _ hx)
    change (π (f (e.symm p)), q (f (e.symm p) - Ft (π (f (e.symm p))))) = (p.1, 0)
    rw [hsub, map_zero, hπp]

end NormalForm

end LocalFibres

/-! ### Axioms, as a failing test -/

/-- info: 'LocalFibres.chart_rho_symm' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.chart_rho_symm

/-- info: 'LocalFibres.chart_hasFDerivAt_rho' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.chart_hasFDerivAt_rho

/-- info: 'LocalFibres.chart_fderiv_rho_apply' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.chart_fderiv_rho_apply

/-- info: 'LocalFibres.chart_fderiv_symm_comp' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.chart_fderiv_symm_comp

/-- info: 'LocalFibres.chart_fderiv_comp_symm' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.chart_fderiv_comp_symm

/-- info: 'LocalFibres.chart_fibre_isPreconnected' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.chart_fibre_isPreconnected

/-- info: 'LocalFibres.chart_const_on_fibres_of_null' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.chart_const_on_fibres_of_null

/-- info: 'LocalFibres.chart_curve' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.chart_curve

/-- info: 'LocalFibres.chart_null_of_const_on_fibres' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.chart_null_of_const_on_fibres

/-- info: 'LocalFibres.chart_sorting' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.chart_sorting

/-- info: 'LocalFibres.chart_factorisation' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.chart_factorisation

/-- info: 'LocalFibres.chart_ker_iff_curve' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.chart_ker_iff_curve

/-- info: 'LocalFibres.chart_fderiv_rho_surjective' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.chart_fderiv_rho_surjective

/-- info: 'LocalFibres.exists_chart' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.exists_chart

/-- info: 'LocalFibres.submersion_local_fibres' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.submersion_local_fibres

/-- info: 'LocalFibres.submersion_sorting_germ' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.submersion_sorting_germ

/-- info: 'LocalFibres.ker_comp_eq_ker_of_finrank' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.ker_comp_eq_ker_of_finrank

/-- info: 'LocalFibres.constantRank_reduction' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.constantRank_reduction

/-- info: 'LocalFibres.constantRank_factor' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.constantRank_factor

/-- info: 'LocalFibres.constantRank_local_fibres' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.constantRank_local_fibres

/-- info: 'LocalFibres.constantRank_sorting_germ' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.constantRank_sorting_germ

/-- info: 'LocalFibres.constantRank_normal_form' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.constantRank_normal_form
