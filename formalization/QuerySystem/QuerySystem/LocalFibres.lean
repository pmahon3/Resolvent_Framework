/-
From null directions at each point to local fibres, as of 2026-12-07: the step that hub items H5
and H12 (`~/Research/Statistics/identification-through-reduction/notes/HUB_2026-12-07.md`) and the
step "Locally" of Proposition 2 of `…/paper/core.tex` (label `prop:target`) take from the
constant rank theorem. Record of this file:
`~/Research/Statistics/identification-through-reduction/notes/LEAN_LOCAL_FIBRES_2026-12-07.md`.

Extended 2026-12-07, later the same day (Parts C, D, E). Part C: the constant rank theorems no
longer ask for a finite-dimensional target. The target may be any real normed space, provided the
ranges of the derivative are finite-dimensional near the point; so a map from a finite-dimensional
space into `L²` is covered. Part D states the result for the form `4 ⟪Ds v, Ds w⟫` of a map `s`
into an inner product space (the shape of the Fisher information of a root density, hub item
H7 joined to H5; see "What Part D covers" for what is not identified). Part E: maps whose
derivatives have the same kernels have the same local fibres, and two points of one local fibre
are joined by a curve in it.

No project file is imported and no definition is introduced. Nothing here is new mathematics.
Credits. The implicit function theorem is Mathlib's. The constant rank theorem is as in
J. M. Lee, *Introduction to Smooth Manifolds*, 2nd ed., Thm 4.12; Parts B and C prove it for C¹
maps between normed spaces, by reduction to the submersion case.

What was found in this Mathlib, and what is used.
* Used. The implicit function theorem for a strictly differentiable map with surjective
  derivative and complemented kernel: `HasStrictFDerivAt.implicitFunctionDataOfComplemented` with
  `ImplicitFunctionData.toOpenPartialHomeomorph` (the chart `x ↦ (ρ x, P (x − θ))`, `P` a
  continuous projection onto the kernel) and
  `ContinuousLinearMap.ker_closedComplemented_of_finiteDimensional_range`.
  `ContDiffAt.hasStrictFDerivAt` (C¹ gives strict differentiability).
  `OpenPartialHomeomorph.contDiffAt_symm` (the inverse of a C¹ chart is C¹ where the derivative is
  invertible) and `ContDiffAt.eventually`. `OpenPartialHomeomorph.restrOpen`. The mean value
  inequality on a convex set, `Convex.norm_image_sub_le_of_norm_hasFDerivWithin_le`. In Parts B
  and C:
  `Submodule.ClosedComplemented.of_finiteDimensional` (a finite-dimensional subspace has a
  continuous projection), `LinearMap.injective_iff_surjective_of_finrank_eq_finrank`, and for C4
  (so for B3) the inverse function theorem for C¹ maps, `ContDiffAt.toOpenPartialHomeomorph`, with
  `ContinuousLinearMap.projKerOfRightInverse`, `ContinuousLinearEquiv.equivOfRightInverse` and
  `ContinuousLinearEquiv.skewProd`. In Parts D and E: `inner_self_eq_zero`,
  `LinearMap.quotKerEquivRange`, `Submodule.quotEquivOfEq`, `Convex.add_smul_sub_mem`,
  `Matrix.rank` (by definition the `finrank` of the range of `M.mulVecLin`) and
  `LinearMap.finrank_range_add_finrank_ker`.
* Not there. No constant rank theorem and nothing on submersions between normed spaces.
  `Mathlib/Geometry/Manifold/Immersion.lean` defines an immersion of manifolds by the existence of
  charts in which the map is `u ↦ (u, 0)`; it does not derive such charts from the derivative.
* `exists_chart`, `constantFiniteRank_reduction` and `constantFiniteRank_normal_form` are
  compiled under `set_option backward.isDefEq.respectTransparency false`, as Mathlib's own
  statements about the
  implicit-function chart are (`Mathlib/Analysis/Calculus/Implicit.lean`). Observed without it:
  `exists_chart` does not find `CompleteSpace` on the kernel (observed before the extension,
  not re-tested), `constantFiniteRank_reduction` does not find `ContinuousSMul ℝ` on the range,
  and a rewrite fails in `constantFiniteRank_normal_form` (both re-observed after the
  extension; the two corollaries `constantRank_reduction` and `constantRank_normal_form`, which
  carried the option before, compile without it). The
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

Part B, constant rank (sections `ConstantRank`, `NormalForm`). Since the extension the five
statements `constantRank_reduction`, `constantRank_factor`, `constantRank_local_fibres`,
`constantRank_sorting_germ` and `constantRank_normal_form` are unchanged word for word, and each
is now derived from the Part C theorem of the same ending (`constantFiniteRank_…`), with `hfin`
supplied by `F` finite-dimensional. The linear algebra lemma `ker_comp_eq_ker_of_finrank` is
listed under Part C.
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
  that `f ∘ φ⁻¹` does not depend on the kernel variable. The Lean proof (now carried out in
  Part C) is that argument through Part A: `π ∘ f` is a submersion at `x₀`; on its chart domain
  constant rank gives `ker D(π ∘ f) = ker Df` (`π` maps the range of `Df(x)` onto a space of
  the same dimension, so injectively); then A3 (→) with `g := f` says `f` is constant on the
  fibres of `π ∘ f`.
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

Setting of Part C (added 2026-12-07). `E` a real Banach space, `F` any real normed space: not
assumed finite-dimensional, and assumed complete in C4 only. `f : E → F` with `ContDiffAt ℝ 1 f x₀`
and, for all `x` near `x₀`, the range of `fderiv ℝ f x` finite-dimensional (`hfin`) and
`Module.finrank ℝ (fderiv ℝ f x).range = r` (`hrank`). `π` is a continuous linear map from `F` onto
the range of `fderiv ℝ f x₀` that fixes it.

Part C, constant finite rank into any normed space (section `ConstantFiniteRank`). The proofs
that were Part B's are here.
* `ker_comp_eq_ker_of_finrank` (linear algebra): if `π ∘ L` is onto `R`, and the range of `L` is
  finite-dimensional of the dimension of `R`, then `ker (π ∘ L) = ker L`. Statement changed in
  place by the extension: `[FiniteDimensional ℝ F]` became `[FiniteDimensional ℝ L.range]`. For
  `F` finite-dimensional Lean supplies the new hypothesis itself, so the earlier statement is
  an instance of this one.
* `finiteDimensional_range_of_finrank_pos`: for `r ≥ 1`, `hrank` gives `hfin`.
* `constantFiniteRank_reduction` (C1 with its chart). As `constantRank_reduction`, for any normed
  `F`, with `hfin` added. On the source of the chart `f` is C¹ with range of `Df` finite-dimensional
  of dimension `r`, `ker D(π ∘ f) = ker Df`, and `f` takes one value on each fibre of `π ∘ f`.
* `constantFiniteRank_factor` (C1). `f x = Ft (π (f x))` on an open `V ∋ x₀`, `D(π ∘ f)(x)` onto
  and `ker D(π ∘ f)(x) = ker Df(x)` for `x ∈ V`; `Ft u = f (e.symm (u, 0))` is C¹ at each point of
  `π (f '' V)`. So `f` factors near `x₀` through the submersion `π ∘ f`, which has the same
  kernels and a finite-dimensional target.
* `constantFiniteRank_local_fibres` (C2). For every neighbourhood `s` of `x₀` there is an open `V`
  with `x₀ ∈ V ⊆ s` on which `f` is C¹ of finite rank `r`, and: each `{x ∈ V | f x = c}`, `c : F`,
  is preconnected; for every `G` and `g : E → G` differentiable on `V`, `Dg` vanishes on `ker Df`
  at every point of `V` iff `g` is constant on the fibres of `f` in `V`, and then `g = g' ∘ f` on
  `V` with `g' : F → G` differentiable at each point of `f '' V`; and for `x ∈ V`, `Df(x) v = 0`
  iff `v` is the velocity at `0` of a curve through `x` that stays in the fibre of `f` for `t`
  near `0`.
* `constantFiniteRank_sorting_germ` (C3; H5's sentence for an infinite-dimensional target). For
  `g` differentiable near `x₀`: `Dg` vanishes on `ker Df` at every point near `x₀` iff `g` is
  constant on the fibres of `f` within some neighbourhood of `x₀`.
* `constantFiniteRank_normal_form` (C4; section `NormalFormBanach`). As `constantRank_normal_form`
  (B3), for `F` a Banach space, with `hfin` added: charts `φ` of `E` at `x₀` and `ψ` of `F` at
  `f x₀` with `ψ (f (φ.symm p)) = (p.1, 0)` on the target of `φ`. This one theorem assumes `F`
  complete (the inverse function theorem is applied in `F`). The derivative of `ψ` at `f x₀` is
  inverted explicitly (`h ↦ (π h, q h)` followed by a shear), where B3 counted dimensions.

What Part C covers and what it does not.
* Dimension. `E` complete (used: the implicit function theorem for `π ∘ f`). `F` any normed space;
  completeness of `F` is used in C4 only. `G` arbitrary. The case "`E` finite-dimensional, `F`
  Banach" is the instance `hfin := .of_forall fun _ => inferInstance` (the range of a linear map on
  a finite-dimensional space is finite-dimensional) with `haveI := FiniteDimensional.complete ℝ E`;
  there is no separate theorem for it.
* Why the target may be infinite-dimensional. Only the ranges matter. The range of `Df(x₀)` is
  finite-dimensional, so it has a continuous projection `π` (Hahn–Banach:
  `Submodule.ClosedComplemented.of_finiteDimensional`); `π ∘ f` has a finite-dimensional target
  and Part A applies to it; the rest is the kernel equality and A3 (→) with `g := f`.
* `hfin` and the totalised `finrank`. `Module.finrank` is `0` on a space of infinite dimension;
  `hfin` excludes that default, and each per-point clause "C¹ of rank `r` on `V`" repeats the
  finite-dimensionality. For `r ≥ 1`, `hfin` follows from `hrank`
  (`finiteDimensional_range_of_finrank_pos`). For `r = 0` it cannot be dropped.
  ⟦HAND, unverified⟧ On `E = F = ℝ² × ℓ²` let `f (x, y, z) = (x, y², z)` and `g (x, y, z) = y³`.
  Every range of `Df` contains `0 × 0 × ℓ²`, so `finrank = 0` at every point. `Dg = 3y² dy`
  vanishes on `ker Df` at every point (`ker Df` is `0` for `y ≠ 0` and the `y`-axis for
  `y = 0`). But `f (x, y, z) = f (x, −y, z)` and `g` takes two values there. With `hfin`, the
  case `r = 0` says `Df = 0` near `x₀`.
* Regularity C¹ for `f`, differentiability for `g`; each `fderiv ℝ f x` is taken where `f` is C¹
  (near `x₀` by `hf`, on `V` by the per-point clause), each `fderiv ℝ g x` where `g` is
  differentiable. The curve is given with `HasDerivAt`.
* The `V` of each theorem has its own `∃`; one `V` for all is what
  `constantFiniteRank_reduction` gives.
* Nothing global. A chart on the side of `F` is in C4 only, and C4 has the limits listed for B3
  ("B3 against Lee's theorem" above): C¹, `ψ` and `ψ.symm` C¹ at the base points, model spaces
  `range Df(x₀)`, `ker D(π ∘ f)(x₀)`, `ker π` (the last now infinite-dimensional in general).

Setting of Part D (added 2026-12-07). `E` a real normed space, finite-dimensional from D2 on;
`H` a real inner product space; `s : E → H`. `⟪x, y⟫_ℝ` is the inner product of `H`. The
information form at `θ` is the expression `4 * ⟪fderiv ℝ s θ v, fderiv ℝ s θ w⟫_ℝ`, written out
in every statement: no definition and no notation is introduced for it.

Part D, the information form (section `Information`).
* `information_null_iff` (D1): `4 * ⟪Ds(θ) v, Ds(θ) v⟫ = 0 ↔ Ds(θ) v = 0`.
  `information_radical_iff`: `(∀ w, 4 * ⟪Ds(θ) v, Ds(θ) w⟫ = 0) ↔ Ds(θ) v = 0`. So the null
  vectors of the form, in either sense, are the kernel of `Ds(θ)`. No hypothesis on `s` or `θ`.
* `information_sorting_germ` (D2, the headline). `s` C¹ at `θ₀`, the rank of `Ds` equal to `r`
  near `θ₀`, `g` differentiable near `θ₀`. Then `Dg` vanishes on the null vectors of the form at
  every point near `θ₀` iff `g` is constant on the fibres of `s` within some neighbourhood of
  `θ₀`. It is C3 with the null condition rewritten by D1.
* `information_local_fibres` (D3). C2 for `s` with the null condition written on the form: on one
  open `V` with `θ₀ ∈ V ⊆ U`, each `{x ∈ V | s x = c}` is preconnected; for `g` differentiable on
  `V` the sorting equivalence holds and constancy on fibres gives `g = g' ∘ s` on `V`; and `v` is
  a null vector of the form at `x ∈ V` iff it is the velocity at `0` of a curve through `x` that
  stays in the fibre of `s` for `t` near `0`.
* `information_same_fibres` (E1 for the form). `ρ : E → F` C¹ at `θ₀`, `F` any normed space. If
  near `θ₀` the null vectors of the form are exactly the vectors killed by `Dρ`, then within some
  neighbourhood of `θ₀`, `s x = s y ↔ ρ x = ρ y`.
* `information_matrix_rank` (D4, linear algebra). For a continuous linear `L : E → H` and a basis
  `b` of `E` indexed by a finite type: `Matrix.rank` of `(4 ⟪L bᵢ, L bⱼ⟫)` equals
  `Module.finrank ℝ L.range`. `Matrix.rank M` is the dimension of the range of `v ↦ M *ᵥ v`.
* `information_sorting_germ_of_matrix_rank` (D2 with the rank read on the information matrix).
  `E` is finite-dimensional because it has the basis `b`; no separate hypothesis.
* `information_fibre_path` (E2 for the form). Within an open `V ∋ θ₀` on which `s` is C¹ of rank
  `r`, two parameters with the same `s` are joined by a curve `γ`, `γ 0 = x`, `γ 1 = y`, which at
  every `t ∈ [0, 1]` is in `V` and in the fibre, is differentiable, and has `deriv γ t` a null
  vector of the form at `γ t`.

What Part D covers and what it does not.
* `H` is an abstract inner product space. Nothing identifies it with `L²` of a measure, `s` with
  a root density `θ ↦ √p_θ`, or the form with the Fisher information of a statistical model. No
  measure, density or model appears in this file.
* The hypothesis `ContDiffAt ℝ 1 s θ₀` is continuous differentiability of `s` as a map into `H`
  near `θ₀`. Whether a given model's root density satisfies it is not addressed. It is not
  differentiability in quadratic mean at the one point `θ₀`: it asks for a derivative at every
  point near `θ₀`, continuous in the point.
* Completeness of `H` is not assumed, because it is not used. `L²` is complete, so it is covered.
* `E` is finite-dimensional in D2, D3, `information_same_fibres` and `information_fibre_path`
  (a finite-dimensional parameter), and in D4 and `information_sorting_germ_of_matrix_rank`
  through the basis `b`. Then every range of `Ds` is finite-dimensional, `Module.finrank` is a
  true dimension, and Part C applies with `hfin` automatic. D1 needs nothing.
* The rank hypothesis is on `Ds`: `Module.finrank ℝ (fderiv ℝ s x).range = r` for `x` near `θ₀`.
  D4 moves it to the form for the germ theorem only: `information_sorting_germ_of_matrix_rank`
  asks that the matrix `(4 ⟪Ds(x) bᵢ, Ds(x) bⱼ⟫)` in a basis `b` of `E` have rank `r` near `θ₀`.
  D3, `information_same_fibres` and `information_fibre_path` keep the hypothesis on `Ds`;
  `information_matrix_rank` converts.
* Totalised `fderiv`. In D2, D3, `information_same_fibres`, `information_fibre_path` and
  `information_sorting_germ_of_matrix_rank`, `Ds(x)` is a true derivative near `θ₀` by `hs` (on
  `V` by the per-point clause of D3 and of `information_fibre_path`) and `Dg(x)` by `hg`. D1 is
  stated for the totalised `fderiv` as it stands: where `s` is not differentiable both sides
  read `0 = 0`. D4 is about a linear map `L`; no `fderiv` in it.
* The factor `4` plays no role in any proof; it is there to match the information.
* Gap to the sentence "where `s` is C¹ and rank `I` is constant near `θ₀`, the local fibres of
  `s` are connected slices, and `g` is locally constant on them exactly when `Dg` vanishes on the
  null space of `I` near `θ₀`". "Same law" is read as `s x = s y`. "Connected" is preconnected
  (D3), within `V`. "Slices" is the chart of `constantFiniteRank_reduction`; it is not restated
  for `s`. "Locally constant on them" is read as: one value on each fibre within a
  neighbourhood.

Part E (added 2026-12-07; sections `SameKernels`, `FibrePath`).
* `finrank_range_eq_of_ker_eq` (linear algebra). Two continuous linear maps on `E` with the same
  kernel have ranges of the same `finrank`, and if one range is finite-dimensional so is the
  other (both ranges are linearly isomorphic to the quotient of `E` by the kernel).
* `same_fibres_of_same_kernels` (E1). `E` a Banach space, `F₁`, `F₂` normed spaces; `f₁`, `f₂` C¹
  at `x₀`; `f₁` of constant finite rank near `x₀`; `ker Df₁(x) = ker Df₂(x)` for `x` near `x₀`.
  Then there is a neighbourhood `V` of `x₀` with `f₁ x = f₁ y ↔ f₂ x = f₂ y` for `x, y ∈ V`.
* `chart_fibre_path` (E2 for any chart as in Part A, target `B₁ ×ˢ B₂` with `B₂` convex). Two
  points `x`, `y` of the source with `ρ x = ρ y` are joined by `γ : ℝ → E` with `γ 0 = x`,
  `γ 1 = y`, such that for every `t ∈ [0, 1]`: `γ t` is in the source, `ρ (γ t) = ρ x`, `γ` is
  differentiable at `t`, and `Dρ(γ t) (deriv γ t) = 0`. `γ t = e.symm (ρ x, (1 − t) k_x + t k_y)`.
* `submersion_fibre_path` (E2, submersion; `F` finite-dimensional) and
  `constantFiniteRank_fibre_path` (E2, constant finite rank; `F` any normed space): an open
  `V ∋ x₀` inside any given neighbourhood, on which the map is C¹ (of finite rank `r`), such
  that any `x, y ∈ V` with the same value are joined by such a curve inside `V`.

What Part E covers and what it does not.
* E1 asks constant rank of `f₁` only. The specification asked it of both maps; for `f₂` it
  follows from the equality of kernels (`finrank_range_eq_of_ker_eq`), so it is not a hypothesis.
* Each direction is C3 with `g` the other map; `V` is the intersection of the two
  neighbourhoods. The kernels are compared as subspaces of `E` (`Submodule ℝ E`), at points where
  both maps are differentiable (near `x₀`, by `hf₁`, `hf₂`).
* Not covered: that `f₂` factors through `f₁` by a C¹ map (C2 gives a map differentiable on the
  image); anything outside `V`.
* E2. The curve is a function on all of `ℝ`, but everything is claimed for `t ∈ [0, 1]` only
  (outside, `e.symm` is evaluated off the target). At `t = 0` and `t = 1` the derivative is
  two-sided. `DifferentiableAt ℝ γ t` makes `deriv γ t` the true velocity, and the per-point
  clause on `V` (for a chart: `he` and `hfst`) makes `Df(γ t)` a true derivative. `V` has its
  own `∃` (it is the source of the chart of `constantFiniteRank_reduction`, as in C2, but the
  statements do not say so). The converse, that a curve with velocity in `ker Df` stays in a
  fibre, is H4: `ReductionHub.const_along_null_curve`. Together ⟦HAND⟧: within `V`, the fibre
  through `x` is the set of points reached from `x` along such curves inside `V`. That sentence
  is not a Lean theorem. No vector field, flow or orbit of a group appears; "leaves lie in
  orbits" is read as the existence of the curve.

Statements adjusted against the specification, and why.
* A5: the curve is differentiable at `0` and near `0`, not on all of `ℝ` (it is defined through
  the chart).
* The kernel and the range are written `(fderiv ℝ ρ θ).ker` and `(fderiv ℝ f x).range`, which
  are `LinearMap.ker` and `LinearMap.range` of the underlying linear map.
* A1 to A5 share one `U` in `submersion_local_fibres`; A2 to A5 are also stated for any chart.
* Every existence statement but B3 (and C4) takes a neighbourhood `s` and puts `U` (or `V`)
  inside it.
  This is what turns "on the one open set constructed" into the paper's "on a neighbourhood"
  (the two `…_sorting_germ` theorems).
* Generality: `E` Banach, not finite-dimensional; `G` any real normed space.
Nothing in the specification was found false. No hypothesis had to be added.

The extension against its specification (Parts C to E).
* Part C was asked for `E` finite-dimensional and `F` a Banach space. It is proved for `E` a
  Banach space and `F` any normed space, with the ranges finite-dimensional near `x₀` (`hfin`),
  as the specification allowed. Completeness of `F` is assumed in C4 only; C1 to C3 do not use
  it.
* The existing theorems were not restated: the five of Part B keep their statements and are now
  corollaries of new theorems `constantFiniteRank_…`; `ker_comp_eq_ker_of_finrank` alone was
  generalised in place.
* Part D was asked for a Hilbert space `H`. Completeness of `H` is not assumed. No definition
  and no notation was introduced for the information form.
* Added beyond the specification: `information_radical_iff`, `information_same_fibres`,
  `information_fibre_path`, `information_sorting_germ_of_matrix_rank`,
  `finiteDimensional_range_of_finrank_pos`, `finrank_range_eq_of_ker_eq`, `chart_fibre_path`.
* E1 was asked with both maps of constant rank; it is proved with that hypothesis on one map.
* D4 is done for the Gram matrix in a basis, and carried into D2 only.
* C4 is done, for `F` complete. E2 is done; the curve is claimed on `[0, 1]`, with two-sided
  derivatives there.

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

import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.LinearAlgebra.Isomorphisms
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.FreeModule.Finite.Basic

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

/-! ### Part C: constant finite rank into any normed space, by reduction to Part A -/

section ConstantFiniteRank

/-- **Linear algebra for B1 and C1.** If `π ∘ L` is onto `R`, the range of `L` is
finite-dimensional and has the dimension of `R`, then `π ∘ L` and `L` have the same kernel. -/
theorem ker_comp_eq_ker_of_finrank {E F R : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    [NormedAddCommGroup R] [NormedSpace ℝ R] [FiniteDimensional ℝ R]
    (L : E →L[ℝ] F) [FiniteDimensional ℝ L.range] (π : F →L[ℝ] R)
    (hsurj : Function.Surjective (π.comp L))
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
  [NormedAddCommGroup F] [NormedSpace ℝ F]

omit [CompleteSpace E] in
/-- **When `hfin` is automatic.** If the rank is `r ≥ 1` near `x₀`, the ranges are
finite-dimensional near `x₀`: a space whose `finrank` is positive is finite-dimensional. -/
theorem finiteDimensional_range_of_finrank_pos (f : E → F) (x₀ : E) (r : ℕ)
    (hr : 0 < r) (hrank : ∀ᶠ x in 𝓝 x₀, Module.finrank ℝ (fderiv ℝ f x).range = r) :
    ∀ᶠ x in 𝓝 x₀, FiniteDimensional ℝ (fderiv ℝ f x).range :=
  hrank.mono fun _ hx => Module.finite_of_finrank_pos (hx ▸ hr)

set_option backward.isDefEq.respectTransparency false in
/-- **C1 with its chart.** `f` is C¹ near `x₀` and, near `x₀`, the range of `Df` is
finite-dimensional of dimension `r`. Then there are a continuous projection `π` of `F` onto the
range of `Df(x₀)` and a chart `e` for the submersion `π ∘ f`, as in `exists_chart`, with source
inside any given neighbourhood `s` of `x₀`, such that on the source: `f` is C¹ of finite rank
`r`, `π ∘ f` and `f` have the same kernel of the derivative, and `f` takes one value on each
fibre of `π ∘ f`. -/
theorem constantFiniteRank_reduction (f : E → F) (x₀ : E) (r : ℕ) (hf : ContDiffAt ℝ 1 f x₀)
    (hfin : ∀ᶠ x in 𝓝 x₀, FiniteDimensional ℝ (fderiv ℝ f x).range)
    (hrank : ∀ᶠ x in 𝓝 x₀, Module.finrank ℝ (fderiv ℝ f x).range = r)
    (s : Set E) (hs : s ∈ 𝓝 x₀) :
    ∃ (π : F →L[ℝ] (fderiv ℝ f x₀).range)
      (e : OpenPartialHomeomorph E ((fderiv ℝ f x₀).range × (fderiv ℝ (π ∘ f) x₀).ker))
      (δ : ℝ),
      (∀ y : (fderiv ℝ f x₀).range, π y = y) ∧ 0 < δ ∧ x₀ ∈ e.source ∧ e.source ⊆ s ∧
      e.target = ball (π (f x₀)) δ ×ˢ ball (0 : (fderiv ℝ (π ∘ f) x₀).ker) δ ∧
      (∀ x, (e x).1 = π (f x)) ∧
      (∀ x ∈ e.source, ContDiffAt ℝ 1 f x ∧ FiniteDimensional ℝ (fderiv ℝ f x).range ∧
        Module.finrank ℝ (fderiv ℝ f x).range = r) ∧
      (∀ x ∈ e.source, ContDiffAt ℝ 1 e x) ∧
      (∀ p ∈ e.target, ContDiffAt ℝ 1 e.symm p) ∧
      (∀ x ∈ e.source, (fderiv ℝ (π ∘ f) x).ker = (fderiv ℝ f x).ker) ∧
      (∀ x ∈ e.source, ∀ y ∈ e.source, π (f x) = π (f y) → f x = f y) := by
  haveI hfin₀ : FiniteDimensional ℝ (fderiv ℝ f x₀).range := hfin.self_of_nhds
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
  have hs' : s ∩ {x | ContDiffAt ℝ 1 f x ∧ FiniteDimensional ℝ (fderiv ℝ f x).range ∧
      Module.finrank ℝ (fderiv ℝ f x).range = r} ∈ 𝓝 x₀ :=
    inter_mem hs ((hf.eventually (by simp)).and (hfin.and hrank))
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
    haveI hfinx : FiniteDimensional ℝ (fderiv ℝ f x).range := (hsub hx).2.2.1
    have hsx : Function.Surjective (fderiv ℝ (π ∘ f) x) :=
      chart_fderiv_rho_surjective (π ∘ f) e hfst' he hesymm hx
    rw [hfd x (hfU x hx)] at hsx ⊢
    exact ker_comp_eq_ker_of_finrank (fderiv ℝ f x) π hsx ((hsub hx).2.2.2.trans hr0.symm)
  refine ⟨π, e, δ, hπ, hδ, hx₀, fun x hx => (hsub hx).1, htgt, hfst,
    fun x hx => (hsub hx).2, heU, hesymmU, hker, ?_⟩
  refine chart_const_on_fibres_of_null (π ∘ f) e hfst' _ _ htgt (convex_ball 0 δ) he hesymm f
    hfU ?_
  intro x hx v hv
  have hmem : v ∈ (fderiv ℝ (π ∘ f) x).ker := hv
  rw [hker x hx] at hmem
  exact hmem

/-- **C1, the heart of the constant rank theorem, for any normed target.** There are a
continuous projection `π` of `F` onto the range of `Df(x₀)`, an open `V ∋ x₀` inside any given
neighbourhood `s`, and `Ft` with `f = Ft ∘ π ∘ f` on `V`, such that at every point of `V` the
derivative of `π ∘ f` is onto and has the kernel of `Df`. `Ft` is C¹ at each point of
`π (f '' V)`. -/
theorem constantFiniteRank_factor (f : E → F) (x₀ : E) (r : ℕ) (hf : ContDiffAt ℝ 1 f x₀)
    (hfin : ∀ᶠ x in 𝓝 x₀, FiniteDimensional ℝ (fderiv ℝ f x).range)
    (hrank : ∀ᶠ x in 𝓝 x₀, Module.finrank ℝ (fderiv ℝ f x).range = r)
    (s : Set E) (hs : s ∈ 𝓝 x₀) :
    ∃ (π : F →L[ℝ] (fderiv ℝ f x₀).range) (V : Set E) (Ft : (fderiv ℝ f x₀).range → F),
      (∀ y : (fderiv ℝ f x₀).range, π y = y) ∧ IsOpen V ∧ x₀ ∈ V ∧ V ⊆ s ∧
      (∀ x ∈ V, f x = Ft (π (f x))) ∧
      (∀ x ∈ V, Function.Surjective (fderiv ℝ (π ∘ f) x)) ∧
      (∀ x ∈ V, (fderiv ℝ (π ∘ f) x).ker = (fderiv ℝ f x).ker) ∧
      (∀ x ∈ V, ContDiffAt ℝ 1 Ft (π (f x))) := by
  obtain ⟨π, e, δ, hπ, hδ, hx₀, hsub, htgt, hfst, hfU, heU, hesymmU, hker, hconst⟩ :=
    constantFiniteRank_reduction f x₀ r hf hfin hrank s hs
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

/-- **C2: A2 to A5 for a map of constant finite rank into any normed space, on one
neighbourhood.** -/
theorem constantFiniteRank_local_fibres (f : E → F) (x₀ : E) (r : ℕ) (hf : ContDiffAt ℝ 1 f x₀)
    (hfin : ∀ᶠ x in 𝓝 x₀, FiniteDimensional ℝ (fderiv ℝ f x).range)
    (hrank : ∀ᶠ x in 𝓝 x₀, Module.finrank ℝ (fderiv ℝ f x).range = r)
    (s : Set E) (hs : s ∈ 𝓝 x₀) :
    ∃ V : Set E, IsOpen V ∧ x₀ ∈ V ∧ V ⊆ s ∧
      (∀ x ∈ V, ContDiffAt ℝ 1 f x ∧ FiniteDimensional ℝ (fderiv ℝ f x).range ∧
        Module.finrank ℝ (fderiv ℝ f x).range = r) ∧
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
    constantFiniteRank_reduction f x₀ r hf hfin hrank s hs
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

/-- **C3, the germ form.** For `f` of constant finite rank near `x₀`, into any normed space, and
`g` differentiable near `x₀`: `Dg` vanishes on `ker Df` at every point near `x₀` iff `g` is
constant on the fibres of `f` within some neighbourhood of `x₀`. -/
theorem constantFiniteRank_sorting_germ {G : Type*} [NormedAddCommGroup G] [NormedSpace ℝ G]
    (f : E → F) (x₀ : E) (r : ℕ) (hf : ContDiffAt ℝ 1 f x₀)
    (hfin : ∀ᶠ x in 𝓝 x₀, FiniteDimensional ℝ (fderiv ℝ f x).range)
    (hrank : ∀ᶠ x in 𝓝 x₀, Module.finrank ℝ (fderiv ℝ f x).range = r) (g : E → G)
    (hg : ∀ᶠ x in 𝓝 x₀, DifferentiableAt ℝ g x) :
    (∀ᶠ x in 𝓝 x₀, ∀ v, fderiv ℝ f x v = 0 → fderiv ℝ g x v = 0) ↔
      (∃ V ∈ 𝓝 x₀, ∀ x ∈ V, ∀ y ∈ V, f x = f y → g x = g y) := by
  constructor
  · intro hnull
    obtain ⟨V, hVo, hx₀, hsub, -, -, hsort, -⟩ :=
      constantFiniteRank_local_fibres f x₀ r hf hfin hrank _ (hnull.and hg)
    have hgV : DifferentiableOn ℝ g V := fun x hx => (hsub hx).2.differentiableWithinAt
    exact ⟨V, hVo.mem_nhds hx₀, ((hsort G g hgV).1).mp fun x hx => (hsub hx).1⟩
  · rintro ⟨V₁, hV₁, hconst⟩
    obtain ⟨V, hVo, hx₀, hsub, -, -, hsort, -⟩ :=
      constantFiniteRank_local_fibres f x₀ r hf hfin hrank (V₁ ∩ {x | DifferentiableAt ℝ g x})
        (inter_mem hV₁ hg)
    have hgV : DifferentiableOn ℝ g V := fun x hx => (hsub hx).2.differentiableWithinAt
    have hnull := ((hsort G g hgV).1).mpr fun x hx y hy hxy =>
      hconst x (hsub hx).1 y (hsub hy).1 hxy
    exact eventually_of_mem (hVo.mem_nhds hx₀) hnull

end ConstantFiniteRank

/-! ### Part B: constant rank into a finite-dimensional space, as corollaries of Part C -/

section ConstantRank

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]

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
  obtain ⟨π, e, δ, hπ, hδ, hx₀, hsub, htgt, hfst, hfU, heU, hesymmU, hker, hconst⟩ :=
    constantFiniteRank_reduction f x₀ r hf (.of_forall fun _ => inferInstance) hrank s hs
  exact ⟨π, e, δ, hπ, hδ, hx₀, hsub, htgt, hfst, fun x hx => ⟨(hfU x hx).1, (hfU x hx).2.2⟩,
    heU, hesymmU, hker, hconst⟩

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
      (∀ x ∈ V, ContDiffAt ℝ 1 Ft (π (f x))) :=
  constantFiniteRank_factor f x₀ r hf (.of_forall fun _ => inferInstance) hrank s hs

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
  obtain ⟨V, hVo, hx₀, hsub, hfV, hconn, hsort, hcurve⟩ :=
    constantFiniteRank_local_fibres f x₀ r hf (.of_forall fun _ => inferInstance) hrank s hs
  exact ⟨V, hVo, hx₀, hsub, fun x hx => ⟨(hfV x hx).1, (hfV x hx).2.2⟩, hconn, hsort, hcurve⟩

/-- **B2, A3 as the paper states it.** For `f` of constant rank near `x₀` and `g` differentiable
near `x₀`: `Dg` vanishes on `ker Df` at every point near `x₀` iff `g` is constant on the fibres
of `f` within some neighbourhood of `x₀`. -/
theorem constantRank_sorting_germ {G : Type*} [NormedAddCommGroup G] [NormedSpace ℝ G]
    (f : E → F) (x₀ : E) (r : ℕ) (hf : ContDiffAt ℝ 1 f x₀)
    (hrank : ∀ᶠ x in 𝓝 x₀, Module.finrank ℝ (fderiv ℝ f x).range = r) (g : E → G)
    (hg : ∀ᶠ x in 𝓝 x₀, DifferentiableAt ℝ g x) :
    (∀ᶠ x in 𝓝 x₀, ∀ v, fderiv ℝ f x v = 0 → fderiv ℝ g x v = 0) ↔
      (∃ V ∈ 𝓝 x₀, ∀ x ∈ V, ∀ y ∈ V, f x = f y → g x = g y) :=
  constantFiniteRank_sorting_germ f x₀ r hf (.of_forall fun _ => inferInstance) hrank g hg

end ConstantRank

/-! ### Part C4: the normal form with a chart of `F`, for a Banach target -/

section NormalFormBanach

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]

set_option backward.isDefEq.respectTransparency false in
/-- **C4, the constant rank theorem in normal form, for a Banach target.** `f` is C¹ near `x₀`
and, near `x₀`, the range of `Df` is finite-dimensional of dimension `r`. There are a chart `φ`
of `E` at `x₀` and a chart `ψ` of `F` at `f x₀`, with `f` mapping the source of `φ` into the
source of `ψ`, such that `ψ ∘ f ∘ φ⁻¹` is `(u, k) ↦ (u, 0)` on the target of `φ`. -/
theorem constantFiniteRank_normal_form (f : E → F) (x₀ : E) (r : ℕ) (hf : ContDiffAt ℝ 1 f x₀)
    (hfin : ∀ᶠ x in 𝓝 x₀, FiniteDimensional ℝ (fderiv ℝ f x).range)
    (hrank : ∀ᶠ x in 𝓝 x₀, Module.finrank ℝ (fderiv ℝ f x).range = r) :
    ∃ (π : F →L[ℝ] (fderiv ℝ f x₀).range)
      (φ : OpenPartialHomeomorph E ((fderiv ℝ f x₀).range × (fderiv ℝ (π ∘ f) x₀).ker))
      (ψ : OpenPartialHomeomorph F ((fderiv ℝ f x₀).range × π.ker)),
      x₀ ∈ φ.source ∧ f x₀ ∈ ψ.source ∧ (∀ x ∈ φ.source, f x ∈ ψ.source) ∧
      (∀ x ∈ φ.source, ContDiffAt ℝ 1 φ x) ∧ (∀ p ∈ φ.target, ContDiffAt ℝ 1 φ.symm p) ∧
      ContDiffAt ℝ 1 ψ (f x₀) ∧ ContDiffAt ℝ 1 ψ.symm (ψ (f x₀)) ∧
      (∀ p ∈ φ.target, ψ (f (φ.symm p)) = (p.1, 0)) := by
  obtain ⟨π, e, δ, hπ, hδ, hx₀, -, htgt, hfst, hfU, heU, hesymmU, -, hconst⟩ :=
    constantFiniteRank_reduction f x₀ r hf hfin hrank univ univ_mem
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
  -- `T` is invertible: it is `h ↦ (π h, q h)` followed by the shear `(u, k) ↦ (u, k - q (A u))`
  let T' : F ≃L[ℝ] (fderiv ℝ f x₀).range × π.ker :=
    (ContinuousLinearEquiv.equivOfRightInverse π (fderiv ℝ f x₀).range.subtypeL hπ).trans
      ((ContinuousLinearEquiv.refl ℝ (fderiv ℝ f x₀).range).skewProd
        (ContinuousLinearEquiv.refl ℝ π.ker) (-(q.comp A)))
  have hT' : (T' : F →L[ℝ] (fderiv ℝ f x₀).range × π.ker) = T := by
    refine ContinuousLinearMap.ext fun h => ?_
    change (π h, q h + (-(q.comp A)) (π h)) = (π h, q (h - A (π h)))
    rw [map_sub]
    simp [sub_eq_add_neg]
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

end NormalFormBanach

/-! ### Part B3: the normal form for a finite-dimensional target, as a corollary of C4 -/

section NormalForm

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]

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
  haveI : CompleteSpace F := FiniteDimensional.complete ℝ F
  exact constantFiniteRank_normal_form f x₀ r hf (.of_forall fun _ => inferInstance) hrank

end NormalForm

/-! ### Part E1: equal kernels of the derivatives give equal local fibres -/

section SameKernels

/-- **Linear algebra for E1.** Two linear maps on `E` with the same kernel have ranges of the
same dimension, and if one range is finite-dimensional so is the other. -/
theorem finrank_range_eq_of_ker_eq {E F₁ F₂ : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F₁] [NormedSpace ℝ F₁] [NormedAddCommGroup F₂] [NormedSpace ℝ F₂]
    (L₁ : E →L[ℝ] F₁) (L₂ : E →L[ℝ] F₂) (h : L₁.ker = L₂.ker) :
    (FiniteDimensional ℝ L₁.range → FiniteDimensional ℝ L₂.range) ∧
      Module.finrank ℝ L₂.range = Module.finrank ℝ L₁.range := by
  let φ : L₁.range ≃ₗ[ℝ] L₂.range :=
    (L₁ : E →ₗ[ℝ] F₁).quotKerEquivRange.symm.trans
      ((Submodule.quotEquivOfEq _ _ h).trans (L₂ : E →ₗ[ℝ] F₂).quotKerEquivRange)
  exact ⟨fun _ => Module.Finite.equiv φ, φ.finrank_eq.symm⟩

variable {E F₁ F₂ : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  [NormedAddCommGroup F₁] [NormedSpace ℝ F₁] [NormedAddCommGroup F₂] [NormedSpace ℝ F₂]

/-- **E1, same kernels, same local fibres.** `f₁` and `f₂` are C¹ near `x₀`, `f₁` has constant
finite rank near `x₀`, and `Df₁(x)`, `Df₂(x)` have the same kernel for `x` near `x₀`. Then on some
neighbourhood of `x₀` two points have the same value of `f₁` iff they have the same value of
`f₂`. -/
theorem same_fibres_of_same_kernels (f₁ : E → F₁) (f₂ : E → F₂) (x₀ : E) (r : ℕ)
    (hf₁ : ContDiffAt ℝ 1 f₁ x₀) (hf₂ : ContDiffAt ℝ 1 f₂ x₀)
    (hfin : ∀ᶠ x in 𝓝 x₀, FiniteDimensional ℝ (fderiv ℝ f₁ x).range)
    (hrank : ∀ᶠ x in 𝓝 x₀, Module.finrank ℝ (fderiv ℝ f₁ x).range = r)
    (hker : ∀ᶠ x in 𝓝 x₀, (fderiv ℝ f₁ x).ker = (fderiv ℝ f₂ x).ker) :
    ∃ V ∈ 𝓝 x₀, ∀ x ∈ V, ∀ y ∈ V, f₁ x = f₁ y ↔ f₂ x = f₂ y := by
  have hfin₂ : ∀ᶠ x in 𝓝 x₀, FiniteDimensional ℝ (fderiv ℝ f₂ x).range := by
    filter_upwards [hfin, hker] with x h1 h2 using (finrank_range_eq_of_ker_eq _ _ h2).1 h1
  have hrank₂ : ∀ᶠ x in 𝓝 x₀, Module.finrank ℝ (fderiv ℝ f₂ x).range = r := by
    filter_upwards [hrank, hker] with x h1 h2 using
      ((finrank_range_eq_of_ker_eq _ _ h2).2).trans h1
  have hd₁ : ∀ᶠ x in 𝓝 x₀, DifferentiableAt ℝ f₁ x :=
    (hf₁.eventually (by simp)).mono fun x hx => hx.differentiableAt one_ne_zero
  have hd₂ : ∀ᶠ x in 𝓝 x₀, DifferentiableAt ℝ f₂ x :=
    (hf₂.eventually (by simp)).mono fun x hx => hx.differentiableAt one_ne_zero
  obtain ⟨V₁, hV₁, h₁⟩ := (constantFiniteRank_sorting_germ f₁ x₀ r hf₁ hfin hrank f₂ hd₂).mp
    (hker.mono fun x hx v hv => by
      have hmem : v ∈ (fderiv ℝ f₁ x).ker := hv
      rw [hx] at hmem
      exact hmem)
  obtain ⟨V₂, hV₂, h₂⟩ := (constantFiniteRank_sorting_germ f₂ x₀ r hf₂ hfin₂ hrank₂ f₁ hd₁).mp
    (hker.mono fun x hx v hv => by
      have hmem : v ∈ (fderiv ℝ f₂ x).ker := hv
      rw [← hx] at hmem
      exact hmem)
  exact ⟨V₁ ∩ V₂, inter_mem hV₁ hV₂, fun x hx y hy =>
    ⟨h₁ x hx.1 y hy.1, h₂ x hx.2 y hy.2⟩⟩

end SameKernels

/-! ### Part E2: two points of one local fibre are joined by a curve in the fibre -/

section FibrePath

/-- **E2 for a chart.** If the target is `B₁ ×ˢ B₂` with `B₂` convex, two points `x`, `y` of the
source with `ρ x = ρ y` are joined by a curve `γ` with `γ 0 = x`, `γ 1 = y` which, at every time
`t ∈ [0, 1]`, is in the source and in the fibre of `ρ` through `x`, is differentiable, and has
velocity in the kernel of `Dρ`. -/
theorem chart_fibre_path {E F K : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [NormedAddCommGroup K] [NormedSpace ℝ K]
    (ρ : E → F) (e : OpenPartialHomeomorph E (F × K))
    (hfst : ∀ x ∈ e.source, (e x).1 = ρ x) (B₁ : Set F) (B₂ : Set K)
    (htgt : e.target = B₁ ×ˢ B₂) (hB₂ : Convex ℝ B₂)
    (he : ∀ x ∈ e.source, DifferentiableAt ℝ e x)
    (hesymm : ∀ p ∈ e.target, DifferentiableAt ℝ e.symm p)
    {x y : E} (hx : x ∈ e.source) (hy : y ∈ e.source) (hxy : ρ x = ρ y) :
    ∃ γ : ℝ → E, γ 0 = x ∧ γ 1 = y ∧
      ∀ t ∈ Icc (0 : ℝ) 1, γ t ∈ e.source ∧ ρ (γ t) = ρ x ∧ DifferentiableAt ℝ γ t ∧
        fderiv ℝ ρ (γ t) (deriv γ t) = 0 := by
  have hex : e x ∈ B₁ ×ˢ B₂ := htgt ▸ e.map_source hx
  have hey : e y ∈ B₁ ×ˢ B₂ := htgt ▸ e.map_source hy
  have hc1 : ρ x ∈ B₁ := by
    have := hex.1
    rwa [hfst x hx] at this
  let p : ℝ → F × K := fun t => (ρ x, (e x).2 + t • ((e y).2 - (e x).2))
  have hp : ∀ t : ℝ, HasDerivAt p ((0 : F), (e y).2 - (e x).2) t := by
    intro t
    have h1 : HasDerivAt (fun t : ℝ => (e x).2 + t • ((e y).2 - (e x).2))
        ((e y).2 - (e x).2) t := by
      have h := ((hasDerivAt_id t).smul_const ((e y).2 - (e x).2)).const_add (e x).2
      simpa using h
    exact (hasDerivAt_const t (ρ x)).prodMk h1
  have hmem : ∀ t ∈ Icc (0 : ℝ) 1, p t ∈ e.target := by
    intro t ht
    rw [htgt]
    exact ⟨hc1, hB₂.add_smul_sub_mem hex.2 hey.2 ht⟩
  have hp0 : p 0 = e x := by
    have h2 : (e x).2 + (0 : ℝ) • ((e y).2 - (e x).2) = (e x).2 := by simp
    exact Prod.ext (hfst x hx).symm h2
  have hp1 : p 1 = e y := by
    have h2 : (e x).2 + (1 : ℝ) • ((e y).2 - (e x).2) = (e y).2 := by simp
    exact Prod.ext (by rw [hfst y hy]; exact hxy) h2
  refine ⟨fun t => e.symm (p t), ?_, ?_, ?_⟩
  · change e.symm (p 0) = x
    rw [hp0, e.left_inv hx]
  · change e.symm (p 1) = y
    rw [hp1, e.left_inv hy]
  · intro t ht
    have hpt := hmem t ht
    have hγd : HasDerivAt (fun t => e.symm (p t))
        (fderiv ℝ e.symm (p t) ((0 : F), (e y).2 - (e x).2)) t :=
      (hesymm _ hpt).hasFDerivAt.comp_hasDerivAt t (hp t)
    have hsrc : e.symm (p t) ∈ e.source := e.map_target hpt
    refine ⟨hsrc, chart_rho_symm ρ e hfst hpt, hγd.differentiableAt, ?_⟩
    have hev : ∀ᶠ t' in 𝓝 t, p t' ∈ e.target :=
      (hp t).continuousAt.eventually (e.open_target.mem_nhds hpt)
    have h1 : HasDerivAt (ρ ∘ fun t => e.symm (p t))
        (fderiv ℝ ρ (e.symm (p t)) (deriv (fun t => e.symm (p t)) t)) t :=
      (chart_hasFDerivAt_rho ρ e hfst he hsrc).differentiableAt.hasFDerivAt.comp_hasDerivAt t
        hγd.differentiableAt.hasDerivAt
    have h2 : HasDerivAt (ρ ∘ fun t => e.symm (p t)) (0 : F) t := by
      refine (hasDerivAt_const t (ρ x)).congr_of_eventuallyEq ?_
      filter_upwards [hev] with t' ht'
      exact chart_rho_symm ρ e hfst ht'
    exact h1.unique h2

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- **E2 for a submersion.** Near a point where `Dρ` is onto, on an open set where `ρ` is C¹, two
points with the same value of `ρ` are joined by a curve that stays in their fibre and whose
velocity is in `ker Dρ` at every time of `[0, 1]`. -/
theorem submersion_fibre_path [FiniteDimensional ℝ F] (ρ : E → F) (θ : E)
    (hρ : ContDiffAt ℝ 1 ρ θ) (hsurj : Function.Surjective (fderiv ℝ ρ θ))
    (s : Set E) (hs : s ∈ 𝓝 θ) :
    ∃ U : Set E, IsOpen U ∧ θ ∈ U ∧ U ⊆ s ∧ (∀ x ∈ U, ContDiffAt ℝ 1 ρ x) ∧
      ∀ x ∈ U, ∀ y ∈ U, ρ x = ρ y →
        ∃ γ : ℝ → E, γ 0 = x ∧ γ 1 = y ∧
          ∀ t ∈ Icc (0 : ℝ) 1, γ t ∈ U ∧ ρ (γ t) = ρ x ∧ DifferentiableAt ℝ γ t ∧
            fderiv ℝ ρ (γ t) (deriv γ t) = 0 := by
  obtain ⟨e, r, -, hθ, hsub, htgt, -, hfst, hρU, heU, hesymmU⟩ := exists_chart ρ θ hρ hsurj s hs
  refine ⟨e.source, e.open_source, hθ, hsub, hρU, fun x hx y hy hxy => ?_⟩
  exact chart_fibre_path ρ e (fun x _ => hfst x) _ _ htgt (convex_ball 0 r)
    (fun x hx => (heU x hx).differentiableAt one_ne_zero)
    (fun p hp => (hesymmU p hp).differentiableAt one_ne_zero) hx hy hxy

/-- **E2 for constant finite rank.** Near a point where `f` has constant finite rank, on an open
set where `f` is C¹ of rank `r`, two points with the same value of `f` are joined by a curve that
stays in their fibre and whose velocity is in `ker Df` at every time of `[0, 1]`. -/
theorem constantFiniteRank_fibre_path (f : E → F) (x₀ : E) (r : ℕ) (hf : ContDiffAt ℝ 1 f x₀)
    (hfin : ∀ᶠ x in 𝓝 x₀, FiniteDimensional ℝ (fderiv ℝ f x).range)
    (hrank : ∀ᶠ x in 𝓝 x₀, Module.finrank ℝ (fderiv ℝ f x).range = r)
    (s : Set E) (hs : s ∈ 𝓝 x₀) :
    ∃ V : Set E, IsOpen V ∧ x₀ ∈ V ∧ V ⊆ s ∧
      (∀ x ∈ V, ContDiffAt ℝ 1 f x ∧ FiniteDimensional ℝ (fderiv ℝ f x).range ∧
        Module.finrank ℝ (fderiv ℝ f x).range = r) ∧
      ∀ x ∈ V, ∀ y ∈ V, f x = f y →
        ∃ γ : ℝ → E, γ 0 = x ∧ γ 1 = y ∧
          ∀ t ∈ Icc (0 : ℝ) 1, γ t ∈ V ∧ f (γ t) = f x ∧ DifferentiableAt ℝ γ t ∧
            fderiv ℝ f (γ t) (deriv γ t) = 0 := by
  obtain ⟨π, e, δ, -, -, hx₀, hsub, htgt, hfst, hfU, heU, hesymmU, hker, hconst⟩ :=
    constantFiniteRank_reduction f x₀ r hf hfin hrank s hs
  refine ⟨e.source, e.open_source, hx₀, hsub, hfU, fun x hx y hy hxy => ?_⟩
  obtain ⟨γ, h0, h1, hγ⟩ := chart_fibre_path (π ∘ f) e (fun x _ => hfst x) _ _ htgt
    (convex_ball 0 δ) (fun x hx => (heU x hx).differentiableAt one_ne_zero)
    (fun p hp => (hesymmU p hp).differentiableAt one_ne_zero) hx hy (congrArg π hxy)
  refine ⟨γ, h0, h1, fun t ht => ?_⟩
  obtain ⟨hsrc, hfib, hdiff, hvel⟩ := hγ t ht
  refine ⟨hsrc, hconst _ hsrc x hx hfib, hdiff, ?_⟩
  have hmem : deriv γ t ∈ (fderiv ℝ (π ∘ f) (γ t)).ker := hvel
  rw [hker _ hsrc] at hmem
  exact hmem

end FibrePath

/-! ### Part D: the information form `4 ⟪Ds v, Ds w⟫` of a map into an inner product space -/

section Information

open scoped InnerProductSpace

variable {E H : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup H] [InnerProductSpace ℝ H]

/-- **D1.** The information form vanishes at `(v, v)` iff `Ds(θ) v = 0`. -/
theorem information_null_iff (s : E → H) (θ v : E) :
    4 * ⟪fderiv ℝ s θ v, fderiv ℝ s θ v⟫_ℝ = 0 ↔ fderiv ℝ s θ v = 0 := by
  constructor
  · intro h
    exact inner_self_eq_zero.mp ((mul_eq_zero.mp h).resolve_left (by norm_num))
  · intro h
    rw [h, inner_zero_left, mul_zero]

/-- **D1, the null space as a radical.** `v` is orthogonal to every `w` for the information
form iff `Ds(θ) v = 0`. -/
theorem information_radical_iff (s : E → H) (θ v : E) :
    (∀ w, 4 * ⟪fderiv ℝ s θ v, fderiv ℝ s θ w⟫_ℝ = 0) ↔ fderiv ℝ s θ v = 0 :=
  ⟨fun h => (information_null_iff s θ v).mp (h v),
    fun h w => by rw [h, inner_zero_left, mul_zero]⟩

/-- **D4, linear algebra.** For a continuous linear map `L : E → H` and a basis `b` of `E`, the
matrix `(4 ⟪L bᵢ, L bⱼ⟫)` has the rank of `L`. -/
theorem information_matrix_rank {ι : Type*} [Fintype ι] (b : Module.Basis ι ℝ E)
    (L : E →L[ℝ] H) :
    (Matrix.of fun i j => 4 * ⟪L (b i), L (b j)⟫_ℝ).rank = Module.finrank ℝ L.range := by
  classical
  let Φ : (ι → ℝ) →ₗ[ℝ] H := (L : E →ₗ[ℝ] H) ∘ₗ (b.equivFun.symm : (ι → ℝ) →ₗ[ℝ] E)
  have hΦ : ∀ c : ι → ℝ, Φ c = ∑ j, c j • L (b j) := by
    intro c
    simp [Φ, Module.Basis.equivFun_symm_apply, map_sum]
  have hmul : ∀ (c : ι → ℝ) (i : ι),
      ((Matrix.of fun i j => 4 * ⟪L (b i), L (b j)⟫_ℝ).mulVec c) i = 4 * ⟪L (b i), Φ c⟫_ℝ := by
    intro c i
    rw [hΦ, inner_sum, Finset.mul_sum]
    simp only [Matrix.mulVec, dotProduct, Matrix.of_apply, real_inner_smul_right]
    exact Finset.sum_congr rfl fun j _ => by ring
  have hker : LinearMap.ker (Matrix.of fun i j => 4 * ⟪L (b i), L (b j)⟫_ℝ).mulVecLin =
      LinearMap.ker Φ := by
    ext c
    simp only [LinearMap.mem_ker, Matrix.mulVecLin_apply]
    constructor
    · intro h
      have h1 : ∀ i, ⟪L (b i), Φ c⟫_ℝ = 0 := fun i => by
        have h2 := congrFun h i
        rw [hmul] at h2
        simpa using h2
      have h3 : ⟪∑ j, c j • L (b j), Φ c⟫_ℝ = 0 := by
        rw [sum_inner]
        exact Finset.sum_eq_zero fun i _ => by rw [real_inner_smul_left, h1 i, mul_zero]
      rw [← hΦ c] at h3
      exact inner_self_eq_zero.mp h3
    · intro h
      funext i
      rw [hmul, h, inner_zero_right, mul_zero]
      rfl
  have hrange : LinearMap.range Φ = L.range :=
    LinearMap.range_comp_of_range_eq_top _ (LinearEquiv.range _)
  have h1 := LinearMap.finrank_range_add_finrank_ker
    (Matrix.of fun i j => 4 * ⟪L (b i), L (b j)⟫_ℝ).mulVecLin
  have h2 := LinearMap.finrank_range_add_finrank_ker Φ
  rw [hker] at h1
  rw [Matrix.rank, ← hrange]
  omega

variable [FiniteDimensional ℝ E]

/-- **D2, the headline.** `s` is C¹ near `θ₀` with `Ds` of constant rank `r` near `θ₀`, and `g`
is differentiable near `θ₀`. Then `Dg` vanishes on the null vectors of the information form at
every point near `θ₀` iff `g` is constant on the fibres of `s` within some neighbourhood of
`θ₀`. -/
theorem information_sorting_germ {G : Type*} [NormedAddCommGroup G] [NormedSpace ℝ G]
    (s : E → H) (θ₀ : E) (r : ℕ) (hs : ContDiffAt ℝ 1 s θ₀)
    (hrank : ∀ᶠ x in 𝓝 θ₀, Module.finrank ℝ (fderiv ℝ s x).range = r) (g : E → G)
    (hg : ∀ᶠ x in 𝓝 θ₀, DifferentiableAt ℝ g x) :
    (∀ᶠ x in 𝓝 θ₀, ∀ v, 4 * ⟪fderiv ℝ s x v, fderiv ℝ s x v⟫_ℝ = 0 → fderiv ℝ g x v = 0) ↔
      (∃ V ∈ 𝓝 θ₀, ∀ x ∈ V, ∀ y ∈ V, s x = s y → g x = g y) := by
  haveI : CompleteSpace E := FiniteDimensional.complete ℝ E
  simp only [information_null_iff]
  exact constantFiniteRank_sorting_germ s θ₀ r hs (.of_forall fun _ => inferInstance) hrank g hg

/-- **D3: the local fibres of `s`, on one neighbourhood.** -/
theorem information_local_fibres (s : E → H) (θ₀ : E) (r : ℕ) (hs : ContDiffAt ℝ 1 s θ₀)
    (hrank : ∀ᶠ x in 𝓝 θ₀, Module.finrank ℝ (fderiv ℝ s x).range = r)
    (U : Set E) (hU : U ∈ 𝓝 θ₀) :
    ∃ V : Set E, IsOpen V ∧ θ₀ ∈ V ∧ V ⊆ U ∧
      (∀ x ∈ V, ContDiffAt ℝ 1 s x ∧ Module.finrank ℝ (fderiv ℝ s x).range = r) ∧
      (∀ c : H, IsPreconnected {x | x ∈ V ∧ s x = c}) ∧
      (∀ (G : Type*) [NormedAddCommGroup G] [NormedSpace ℝ G] (g : E → G),
        DifferentiableOn ℝ g V →
          ((∀ x ∈ V, ∀ v, 4 * ⟪fderiv ℝ s x v, fderiv ℝ s x v⟫_ℝ = 0 → fderiv ℝ g x v = 0) ↔
            (∀ x ∈ V, ∀ y ∈ V, s x = s y → g x = g y)) ∧
          ((∀ x ∈ V, ∀ y ∈ V, s x = s y → g x = g y) →
            ∃ g' : H → G, (∀ x ∈ V, g x = g' (s x)) ∧ ∀ x ∈ V, DifferentiableAt ℝ g' (s x))) ∧
      (∀ x ∈ V, ∀ v : E, 4 * ⟪fderiv ℝ s x v, fderiv ℝ s x v⟫_ℝ = 0 ↔
        ∃ γ : ℝ → E, γ 0 = x ∧ HasDerivAt γ v 0 ∧ ∀ᶠ t in 𝓝 (0 : ℝ), s (γ t) = s x) := by
  haveI : CompleteSpace E := FiniteDimensional.complete ℝ E
  obtain ⟨V, hVo, hθ, hsub, hsV, hconn, hsort, hcurve⟩ :=
    constantFiniteRank_local_fibres s θ₀ r hs (.of_forall fun _ => inferInstance) hrank U hU
  refine ⟨V, hVo, hθ, hsub, fun x hx => ⟨(hsV x hx).1, (hsV x hx).2.2⟩, hconn, ?_, ?_⟩
  · intro G _ _ g hg
    simp only [information_null_iff]
    exact hsort G g hg
  · intro x hx v
    rw [information_null_iff]
    exact hcurve x hx v

omit [FiniteDimensional ℝ E] in
/-- **D2 with the rank read on the information matrix.** As `information_sorting_germ`, with the
hypothesis: in a basis `b` of `E`, the matrix `(4 ⟪Ds(x) bᵢ, Ds(x) bⱼ⟫)` has rank `r` for `x` near
`θ₀`. -/
theorem information_sorting_germ_of_matrix_rank {G : Type*} [NormedAddCommGroup G]
    [NormedSpace ℝ G] {ι : Type*} [Fintype ι] (b : Module.Basis ι ℝ E)
    (s : E → H) (θ₀ : E) (r : ℕ) (hs : ContDiffAt ℝ 1 s θ₀)
    (hrank : ∀ᶠ x in 𝓝 θ₀,
      (Matrix.of fun i j => 4 * ⟪fderiv ℝ s x (b i), fderiv ℝ s x (b j)⟫_ℝ).rank = r)
    (g : E → G) (hg : ∀ᶠ x in 𝓝 θ₀, DifferentiableAt ℝ g x) :
    (∀ᶠ x in 𝓝 θ₀, ∀ v, 4 * ⟪fderiv ℝ s x v, fderiv ℝ s x v⟫_ℝ = 0 → fderiv ℝ g x v = 0) ↔
      (∃ V ∈ 𝓝 θ₀, ∀ x ∈ V, ∀ y ∈ V, s x = s y → g x = g y) := by
  haveI : FiniteDimensional ℝ E := Module.Finite.of_basis b
  refine information_sorting_germ s θ₀ r hs (hrank.mono fun x hx => ?_) g hg
  rw [← information_matrix_rank b]
  exact hx

/-- **E2 for the information form.** Near `θ₀`, two parameters with the same `s` are joined by a
curve that stays in their fibre and whose velocity is a null vector of the information form at
every time of `[0, 1]`. -/
theorem information_fibre_path (s : E → H) (θ₀ : E) (r : ℕ) (hs : ContDiffAt ℝ 1 s θ₀)
    (hrank : ∀ᶠ x in 𝓝 θ₀, Module.finrank ℝ (fderiv ℝ s x).range = r)
    (U : Set E) (hU : U ∈ 𝓝 θ₀) :
    ∃ V : Set E, IsOpen V ∧ θ₀ ∈ V ∧ V ⊆ U ∧
      (∀ x ∈ V, ContDiffAt ℝ 1 s x ∧ Module.finrank ℝ (fderiv ℝ s x).range = r) ∧
      ∀ x ∈ V, ∀ y ∈ V, s x = s y →
        ∃ γ : ℝ → E, γ 0 = x ∧ γ 1 = y ∧
          ∀ t ∈ Icc (0 : ℝ) 1, γ t ∈ V ∧ s (γ t) = s x ∧ DifferentiableAt ℝ γ t ∧
            4 * ⟪fderiv ℝ s (γ t) (deriv γ t), fderiv ℝ s (γ t) (deriv γ t)⟫_ℝ = 0 := by
  haveI : CompleteSpace E := FiniteDimensional.complete ℝ E
  obtain ⟨V, hVo, hθ, hsub, hsV, hpath⟩ :=
    constantFiniteRank_fibre_path s θ₀ r hs (.of_forall fun _ => inferInstance) hrank U hU
  refine ⟨V, hVo, hθ, hsub, fun x hx => ⟨(hsV x hx).1, (hsV x hx).2.2⟩, ?_⟩
  simp only [information_null_iff]
  exact hpath

/-- **E1 for the information form.** `s` is C¹ near `θ₀` with `Ds` of constant rank, `ρ` is C¹
near `θ₀`, and near `θ₀` the null vectors of the information form are the vectors killed by
`Dρ`. Then on some neighbourhood of `θ₀` two points have the same `s` iff they have the same
`ρ`. -/
theorem information_same_fibres {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (s : E → H) (ρ : E → F) (θ₀ : E) (r : ℕ) (hs : ContDiffAt ℝ 1 s θ₀)
    (hρ : ContDiffAt ℝ 1 ρ θ₀)
    (hrank : ∀ᶠ x in 𝓝 θ₀, Module.finrank ℝ (fderiv ℝ s x).range = r)
    (hnull : ∀ᶠ x in 𝓝 θ₀, ∀ v,
      4 * ⟪fderiv ℝ s x v, fderiv ℝ s x v⟫_ℝ = 0 ↔ fderiv ℝ ρ x v = 0) :
    ∃ V ∈ 𝓝 θ₀, ∀ x ∈ V, ∀ y ∈ V, s x = s y ↔ ρ x = ρ y := by
  haveI : CompleteSpace E := FiniteDimensional.complete ℝ E
  refine same_fibres_of_same_kernels s ρ θ₀ r hs hρ (.of_forall fun _ => inferInstance) hrank ?_
  filter_upwards [hnull] with x hx
  ext v
  simp only [LinearMap.mem_ker, ContinuousLinearMap.coe_coe]
  rw [← information_null_iff]
  exact hx v

end Information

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

/-- info: 'LocalFibres.finiteDimensional_range_of_finrank_pos' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.finiteDimensional_range_of_finrank_pos

/-- info: 'LocalFibres.constantFiniteRank_reduction' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.constantFiniteRank_reduction

/-- info: 'LocalFibres.constantFiniteRank_factor' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.constantFiniteRank_factor

/-- info: 'LocalFibres.constantFiniteRank_local_fibres' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.constantFiniteRank_local_fibres

/-- info: 'LocalFibres.constantFiniteRank_sorting_germ' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.constantFiniteRank_sorting_germ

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

/-- info: 'LocalFibres.constantFiniteRank_normal_form' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.constantFiniteRank_normal_form

/-- info: 'LocalFibres.constantRank_normal_form' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.constantRank_normal_form

/-- info: 'LocalFibres.finrank_range_eq_of_ker_eq' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.finrank_range_eq_of_ker_eq

/-- info: 'LocalFibres.same_fibres_of_same_kernels' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.same_fibres_of_same_kernels

/-- info: 'LocalFibres.chart_fibre_path' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.chart_fibre_path

/-- info: 'LocalFibres.submersion_fibre_path' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.submersion_fibre_path

/-- info: 'LocalFibres.constantFiniteRank_fibre_path' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.constantFiniteRank_fibre_path

/-- info: 'LocalFibres.information_null_iff' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.information_null_iff

/-- info: 'LocalFibres.information_radical_iff' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.information_radical_iff

/-- info: 'LocalFibres.information_matrix_rank' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.information_matrix_rank

/-- info: 'LocalFibres.information_sorting_germ' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.information_sorting_germ

/-- info: 'LocalFibres.information_local_fibres' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.information_local_fibres

/-- info: 'LocalFibres.information_sorting_germ_of_matrix_rank' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.information_sorting_germ_of_matrix_rank

/-- info: 'LocalFibres.information_fibre_path' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.information_fibre_path

/-- info: 'LocalFibres.information_same_fibres' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LocalFibres.information_same_fibres
