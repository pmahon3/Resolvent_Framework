/-
The new proof steps of Propositions 1, 2 and 3 of
`~/Research/Statistics/identification-through-reduction/paper/core.tex` (labels `prop:kernel`,
`prop:target`, `prop:rank`), as of 2026-12-01. Statement-audit cards:
`~/Research/Statistics/identification-through-reduction/notes/LEAN_CARDS_props1-3_2026-12-01.md`.

Definitions reused from `QuerySystem/IdentifiedAlgebra.lean`: `ObsEquivFamily` (joint equality of
the record laws `Λ k (ρ k θ)` over the conditions `k`) and `IdentifiedOn A ρ Λ g` (jointly
equivalent points of `A` have equal `g`), `FactorsOn`. No new definition is introduced.

What is checked here.

* T1 (Prop 1, step "Non-identification").
  - `obsEquiv_of_same_fibre`: at ε = 0 two points of one fibre of `ρ` have equal record laws.
  - `not_identifiedOn_of_not_isolated`: if `θ ∈ F` is not isolated in `F` and all points of `F`
    are pairwise jointly equivalent, the identity is identified on `F ∩ U` for no neighbourhood
    `U` of `θ`, and not on `F`.
  - `fibre_not_identified`: the same for `F` the fibre of `θ`, for ANY family of statistics
    `φ k` of the record law `Λ (ρ θ)`: "θ is not identified within its fibre by any of them,
    locally or globally".
* T2 (Prop 3, step "Equivalence near θ"; also Prop 2, step "Locally", the sentence "With Λ
  injective, observational equivalence is ρ(θ') = ρ(θ'')").
  - `rho_eq_of_obsEquivFamily_local`: if each `Λ k` is injective on `N k` and `ρ k` maps `U`
    into `N k`, jointly equivalent points of `U` have equal `ρ k` for every `k`.
  - `exists_nhds_mapsTo`: with finitely many conditions, each `ρ k` continuous at `θ` and each
    `N k` a neighbourhood of `ρ k θ`, such a neighbourhood `U` of `θ` exists.
  - `identifiedOn_iff_factorsOn_local`: on `U ∩ A`, `g` is identified iff it factors through the
    joint reduction `θ ↦ (ρ k θ)_k`; the local analogue of `identifiedOn_iff_factorsOn`, with
    injectivity only on `N k`. The ← direction alone is `identifiedOn_of_factorsOn_local`.
* T3 (Prop 3, step "From Θ_adm to a neighbourhood" and the line "By linear algebra"; Prop 2, the
  sentence "With [Dρ; Dg] of constant rank as well, the condition at the point suffices").
  - `ker_le_iff_mem_rowspan`: `d v = 0` for every `v` with `R v = 0` iff `d` is in the row span
    of `R`.
  - `rowspan_iff_rank_fromRows`: every row of `D` lies in the row span of `R` iff
    `rank [R; D] = rank R`. `D` may have several rows (a claim `g` with values in `ℝ^q`).
    `mem_rowspan_iff_rank` is the one-row case.
  - `eventually_rowspan_of_rank_const`: if `rank R(x)` and `rank [R(x); D(x)]` are equal to their
    values at `θ` for all `x` near `θ`, and the rows of `D(θ)` lie in the row span of `R(θ)`, then
    the rows of `D(x)` lie in the row span of `R(x)` for all `x` near `θ`.
    `eventually_mem_rowspan_of_rank_const` is the one-row case.
  - `eventually_ker_of_rank_const`: the one-row case in kernel form, as Prop 2 states it: if
    `d(θ)` kills `ker R(θ)` and both ranks are constant near `θ`, `d(x)` kills `ker R(x)` near `θ`.
  - `span_rows_fromRows` (helper): the row span of `[R; D]` is the row span of `R` joined with
    that of `D`.
* T4 (Prop 2 step "Locally" and Prop 3 step "Equivalence near θ": the slice step).
  - `rho_eq_iff_slice`: if on `U` the reduction is `ρ = ψ ∘ Prod.fst ∘ φ` with `ψ` injective,
    two points of `U` have equal `ρ` iff `φ` gives them equal first coordinates.
  - `identifiedOn_iff_const_on_slices`: with in addition `Λ` injective on a set `N ⊇ ρ '' U`,
    `g` is identified on `U` iff it is constant on every slice `{(φ ·).1 = y} ∩ U`.

What is assumed rather than proved.

* The constant rank theorem (Lee 2012, Thm 4.12) is not in this Mathlib. In T4 its conclusion is
  a hypothesis: the coordinates `φ` and the injective `ψ` with `ρ = ψ ∘ Prod.fst ∘ φ` on `U`.
  T4 uses only that equation and the injectivity of `ψ`; it does not use that `φ` is a
  homeomorphism or a diffeomorphism, that `U` is a cube, or that slices are connected, so none of
  these is assumed.
* In T3 the constancy of the two ranks near `θ` is a hypothesis, as in the paper. The matrices
  are abstract functions of a point; nothing ties them to derivatives of `ρ_k`, `h` or `g`.
* That a slice is connected with tangent space `ker R`, and "constant on a slice iff `Dg`
  annihilates its tangent space", are not here; the calculus half is
  `ReductionExamples.const_on_fibre_iff_fderiv_comp_zero` (with `comp_eq_zero_iff_range`), whose
  parametrisation of the slice is itself a hypothesis.
* Not checked: Prop 1's Fisher-information and compatible-set clauses; Prop 3's "Joint
  equivalence" step (null space of the joint data metric); the counterexamples `ρ = θ₁`,
  `g = θ₂²` (Prop 2), `c ↦ c³` (Prop 3) and `f(c) = c + c² sin(1/c)` (the paragraph after Prop 3).

Weakened: nothing relative to the targets set on 2026-12-01. Strengthened: T3 allows several rows
in `D`; T2 adds the existence of `U` and the → direction.

Compiling this file is not the statement audit of
`~/Research/Mathematics/Resolvent_Framework/notes/programme/WORKFLOW.md` (§ Lean as verification).
The cards are written; no one has yet read these statements against the sentences they are for.

Against the paper of 2026-12-08. Everything above is as written on 2026-12-01 and quotes that
version's sentences.

* The paper's places. The slice step (T4, with `ReductionExamples.const_on_fibre_iff_fderiv_comp_zero`)
  is now Lemma 1(a), (eq:slices), which the proofs of Propositions 2 and 3 cite. Proposition 2's
  local statement is a display: the condition on a neighbourhood where `Dρ` has constant rank,
  and at the point alone where `[Dρ; Dg]` has constant rank too (T3). The sentences quoted above
  are worded differently there. The three counterexamples listed under "Not checked" are all in
  the paper of 2026-12-08: `g = θ₂²` with binding function `θ₁` now follows Lemma 1 (§1.4), and
  `c ↦ c³` and `f(c) = c + c² sin(1/c)` are in the Remark of §3.
* The constant rank theorem. "Not in this Mathlib" above is as of 2026-12-01. Since 2026-12-07
  `LocalFibres.lean` proves it for C¹ maps between normed spaces (`constantRank_normal_form`)
  and the sorting on a neighbourhood with no chart assumed (`constantRank_local_fibres`,
  `constantRank_sorting_germ`). T4 here still takes the chart as a hypothesis and has not been
  restated on top of `LocalFibres`.
* Cards. The statement cards and the required read of them were dropped on 2026-12-03
  (`~/Research/CLAUDE.md`, Method). The last paragraph above is as of 2026-12-01.
-/
import QuerySystem.IdentifiedAlgebra
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Data.Matrix.ColumnRowPartitioned
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.Order.Filter.Finite
import Mathlib.Topology.ContinuousOn
import Mathlib.Data.Real.Basic

set_option autoImplicit false

open Filter Topology Set

namespace LocalIdentification

open IdentifiedAlgebra

variable {Θ : Type*}

/-! ### T1: Proposition 1, non-identification along a non-isolated fibre -/

/-- **T1a.** At ε = 0 two points of one fibre of `ρ` are observationally equivalent. -/
theorem obsEquiv_of_same_fibre {C P : Type*} (ρ : Θ → C) (Λ : C → P) {θ θ' : Θ}
    (h : ρ θ' = ρ θ) : ObsEquiv ρ Λ θ' θ := by
  show Λ (ρ θ') = Λ (ρ θ); rw [h]

/-- **T1.** If `θ ∈ F` is not isolated in `F` and all points of `F` are pairwise jointly
equivalent, the identity is not identified on `F ∩ U` for any neighbourhood `U` of `θ`, nor on
`F`. -/
theorem not_identifiedOn_of_not_isolated [TopologicalSpace Θ]
    {K : Type*} {Cf : K → Type*} {Pf : K → Type*}
    (ρ : ∀ k, Θ → Cf k) (Λ : ∀ k, Cf k → Pf k) (F : Set Θ) (θ : Θ) (hθ : θ ∈ F)
    (hacc : ∀ U ∈ 𝓝 θ, ∃ θ' ∈ F ∩ U, θ' ≠ θ)
    (hequiv : ∀ a ∈ F, ∀ b ∈ F, ObsEquivFamily ρ Λ a b) :
    (∀ U ∈ 𝓝 θ, ¬ IdentifiedOn (F ∩ U) ρ Λ id) ∧ ¬ IdentifiedOn F ρ Λ id := by
  have key : ∀ U ∈ 𝓝 θ, ¬ IdentifiedOn (F ∩ U) ρ Λ id := by
    intro U hU hid
    obtain ⟨θ', ⟨hF, hU'⟩, hne⟩ := hacc U hU
    exact hne (hid θ' ⟨hF, hU'⟩ θ ⟨hθ, mem_of_mem_nhds hU⟩ (hequiv θ' hF θ hθ))
  refine ⟨key, fun hid => key univ univ_mem ?_⟩
  intro a ha b hb h
  exact hid a ha.1 b hb.1 h

/-- **T1, the fibre.** Let `θ` be non-isolated in its fibre `ρ⁻¹{ρ θ}`. For any family of
statistics `φ k` of the record law, the identity is identified, with respect to the family
`φ k ∘ Λ ∘ ρ`, neither on the fibre meet `U` for a neighbourhood `U` of `θ`, nor on the fibre. -/
theorem fibre_not_identified [TopologicalSpace Θ] {C P : Type*} (ρ : Θ → C) (Λ : C → P)
    {K : Type*} {Pf : K → Type*} (φ : ∀ k, P → Pf k) (θ : Θ)
    (hacc : ∀ U ∈ 𝓝 θ, ∃ θ' ∈ ρ ⁻¹' {ρ θ} ∩ U, θ' ≠ θ) :
    (∀ U ∈ 𝓝 θ, ¬ IdentifiedOn (ρ ⁻¹' {ρ θ} ∩ U)
        (fun _ : K => ρ) (fun k c => φ k (Λ c)) id) ∧
      ¬ IdentifiedOn (ρ ⁻¹' {ρ θ}) (fun _ : K => ρ) (fun k c => φ k (Λ c)) id := by
  refine not_identifiedOn_of_not_isolated (Cf := fun _ => C) _ _ _ θ rfl hacc ?_
  intro a ha b hb k
  have ha' : ρ a = ρ θ := ha
  have hb' : ρ b = ρ θ := hb
  show φ k (Λ (ρ a)) = φ k (Λ (ρ b))
  rw [ha', hb']

/-! ### T2: Proposition 3, equivalence near θ with `Λ k` injective only near `ρ k θ` -/

section Local

variable {K : Type*} {Cf : K → Type*} {Pf : K → Type*}

/-- **T2.** If each `Λ k` is injective on `N k` and `ρ k` maps `U` into `N k`, jointly
equivalent points of `U` have equal `ρ k` for every `k`. -/
theorem rho_eq_of_obsEquivFamily_local (ρ : ∀ k, Θ → Cf k) (Λ : ∀ k, Cf k → Pf k)
    (N : ∀ k, Set (Cf k)) (hΛ : ∀ k, InjOn (Λ k) (N k)) (U : Set Θ)
    (hU : ∀ k, MapsTo (ρ k) U (N k)) :
    ∀ a ∈ U, ∀ b ∈ U, ObsEquivFamily ρ Λ a b → ∀ k, ρ k a = ρ k b :=
  fun _ ha _ hb h k => hΛ k (hU k ha) (hU k hb) (h k)

/-- **T2, existence of `U`.** With finitely many conditions, each `ρ k` continuous at `θ` and
each `N k` a neighbourhood of `ρ k θ`, some neighbourhood `U` of `θ` has `ρ k '' U ⊆ N k`. -/
theorem exists_nhds_mapsTo [TopologicalSpace Θ] [∀ k, TopologicalSpace (Cf k)] [Finite K]
    (ρ : ∀ k, Θ → Cf k) (θ : Θ) (hc : ∀ k, ContinuousAt (ρ k) θ)
    (N : ∀ k, Set (Cf k)) (hN : ∀ k, N k ∈ 𝓝 (ρ k θ)) :
    ∃ U ∈ 𝓝 θ, ∀ k, MapsTo (ρ k) U (N k) :=
  ⟨⋂ k, ρ k ⁻¹' N k, iInter_mem.mpr fun k => hc k (hN k),
    fun k _ hx => mem_iInter.mp hx k⟩

/-- **T2, ← direction.** If each `Λ k` is injective on `N k`, `ρ k` maps `U` into `N k`, and `g`
factors on `U ∩ A` through the joint reduction, then `g` is identified on `U ∩ A`. -/
theorem identifiedOn_of_factorsOn_local {G : Type*} (ρ : ∀ k, Θ → Cf k)
    (Λ : ∀ k, Cf k → Pf k) (N : ∀ k, Set (Cf k)) (hΛ : ∀ k, InjOn (Λ k) (N k))
    (U A : Set Θ) (hU : ∀ k, MapsTo (ρ k) U (N k)) (g : Θ → G)
    (hg : FactorsOn (U ∩ A) ρ g) : IdentifiedOn (U ∩ A) ρ Λ g := by
  obtain ⟨g', hg'⟩ := hg
  intro a ha b hb h
  rw [hg' a ha, hg' b hb]
  congr 1
  funext k
  exact rho_eq_of_obsEquivFamily_local ρ Λ N hΛ U hU a ha.1 b hb.1 h k

/-- **T2, both directions.** The local analogue of `identifiedOn_iff_factorsOn`: with each `Λ k`
injective only on `N k ⊇ ρ k '' U`, `g` is identified on `U ∩ A` iff it factors on `U ∩ A`
through the joint reduction. -/
theorem identifiedOn_iff_factorsOn_local {G : Type*} [Nonempty G] (ρ : ∀ k, Θ → Cf k)
    (Λ : ∀ k, Cf k → Pf k) (N : ∀ k, Set (Cf k)) (hΛ : ∀ k, InjOn (Λ k) (N k))
    (U A : Set Θ) (hU : ∀ k, MapsTo (ρ k) U (N k)) (g : Θ → G) :
    IdentifiedOn (U ∩ A) ρ Λ g ↔ FactorsOn (U ∩ A) ρ g := by
  refine ⟨fun h => ?_, identifiedOn_of_factorsOn_local ρ Λ N hΛ U A hU g⟩
  let B := U ∩ A
  let ρB : {a : Θ // a ∈ B} → (∀ k, Cf k) := fun a k => ρ k a.1
  let gB : {a : Θ // a ∈ B} → G := fun a => g a.1
  have hft : Function.FactorsThrough gB ρB := by
    intro a b hab
    apply h a.1 a.2 b.1 b.2
    intro k
    have : ρ k a.1 = ρ k b.1 := congrFun hab k
    show Λ k (ρ k a.1) = Λ k (ρ k b.1); rw [this]
  refine ⟨Function.extend ρB gB (fun _ => Classical.arbitrary G), ?_⟩
  intro θ hθ
  exact (hft.extend_apply _ ⟨θ, hθ⟩).symm

end Local

/-! ### T3: rank propagation -/

section Rank

open Matrix

variable {m n p : Type*} [Fintype n]

/-- **T3, kernel and row span.** `d ⬝ᵥ v = 0` for every `v` with `R *ᵥ v = 0` iff `d` lies in
the row span of `R`. -/
theorem ker_le_iff_mem_rowspan (R : Matrix m n ℝ) (d : n → ℝ) :
    (∀ v : n → ℝ, R *ᵥ v = 0 → d ⬝ᵥ v = 0) ↔
      d ∈ Submodule.span ℝ (range R.row) := by
  constructor
  · intro h
    by_contra hd
    obtain ⟨f, hf, hmap⟩ := Submodule.exists_dual_map_eq_bot_of_notMem hd inferInstance
    classical
    let v : n → ℝ := fun i => f (fun j => if i = j then 1 else 0)
    have key : ∀ w : n → ℝ, f w = w ⬝ᵥ v := by
      intro w
      rw [LinearMap.pi_apply_eq_sum_univ f w]
      simp [dotProduct, v, smul_eq_mul]
    have hRv : R *ᵥ v = 0 := by
      funext i
      have hmem : f (R i) ∈ (Submodule.span ℝ (range R.row)).map f :=
        Submodule.mem_map_of_mem (Submodule.subset_span ⟨i, rfl⟩)
      rw [hmap, Submodule.mem_bot, key] at hmem
      simpa [Matrix.mulVec] using hmem
    exact hf (by rw [key]; exact h v hRv)
  · intro hd v hv
    induction hd using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨i, rfl⟩ := hx
      have := congrFun hv i
      simpa [Matrix.mulVec] using this
    | zero => simp
    | add x y _ _ hx hy => rw [add_dotProduct, hx, hy, add_zero]
    | smul a x _ hx => rw [smul_dotProduct, hx, smul_zero]

omit [Fintype n] in
/-- The rows of `[R; D]` are the rows of `R` together with the rows of `D`. -/
theorem span_rows_fromRows (R : Matrix m n ℝ) (D : Matrix p n ℝ) :
    Submodule.span ℝ (range (Matrix.fromRows R D).row) =
      Submodule.span ℝ (range R.row) ⊔ Submodule.span ℝ (range D.row) := by
  rw [← Submodule.span_union]
  congr 1
  ext w
  constructor
  · rintro ⟨i | i, rfl⟩
    · exact Or.inl ⟨i, rfl⟩
    · exact Or.inr ⟨i, rfl⟩
  · rintro (⟨i, rfl⟩ | ⟨i, rfl⟩)
    · exact ⟨Sum.inl i, rfl⟩
    · exact ⟨Sum.inr i, rfl⟩

/-- **T3, at one point.** Every row of `D` lies in the row span of `R` iff
`rank [R; D] = rank R`. -/
theorem rowspan_iff_rank_fromRows [Finite m] [Finite p] (R : Matrix m n ℝ) (D : Matrix p n ℝ) :
    (∀ i, D i ∈ Submodule.span ℝ (range R.row)) ↔
      (Matrix.fromRows R D).rank = R.rank := by
  rw [Matrix.rank_eq_finrank_span_row, Matrix.rank_eq_finrank_span_row, span_rows_fromRows]
  set S := Submodule.span ℝ (range R.row)
  set T := Submodule.span ℝ (range D.row)
  have hTS : T ≤ S ↔ ∀ i, D i ∈ S := by
    rw [Submodule.span_le]
    constructor
    · intro h i; exact h ⟨i, rfl⟩
    · rintro h _ ⟨i, rfl⟩; exact h i
  rw [← hTS]
  constructor
  · intro h; rw [sup_eq_left.mpr h]
  · intro h
    have heq : S = S ⊔ T := Submodule.eq_of_le_of_finrank_eq le_sup_left h.symm
    rw [heq]; exact le_sup_right

/-- **T3, at one point, one row.** `d` lies in the row span of `R` iff
`rank [R; d] = rank R`. -/
theorem mem_rowspan_iff_rank [Finite m] (R : Matrix m n ℝ) (d : n → ℝ) :
    d ∈ Submodule.span ℝ (range R.row) ↔
      (Matrix.fromRows R (Matrix.replicateRow Unit d)).rank = R.rank := by
  rw [← rowspan_iff_rank_fromRows]
  exact ⟨fun h _ => h, fun h => h ()⟩

/-- **T3, near θ.** If `rank R(x)` and `rank [R(x); D(x)]` equal their values at `θ` for all `x`
near `θ`, and every row of `D(θ)` lies in the row span of `R(θ)`, then for all `x` near `θ`
every row of `D(x)` lies in the row span of `R(x)`. -/
theorem eventually_rowspan_of_rank_const [Finite m] [Finite p] {X : Type*} [TopologicalSpace X]
    (R : X → Matrix m n ℝ) (D : X → Matrix p n ℝ) (θ : X)
    (hR : ∀ᶠ x in 𝓝 θ, (R x).rank = (R θ).rank)
    (hRD : ∀ᶠ x in 𝓝 θ, (Matrix.fromRows (R x) (D x)).rank =
      (Matrix.fromRows (R θ) (D θ)).rank)
    (h0 : ∀ i, D θ i ∈ Submodule.span ℝ (range (R θ).row)) :
    ∀ᶠ x in 𝓝 θ, ∀ i, D x i ∈ Submodule.span ℝ (range (R x).row) := by
  have hθ := (rowspan_iff_rank_fromRows (R θ) (D θ)).mp h0
  filter_upwards [hR, hRD] with x hx hxd
  rw [rowspan_iff_rank_fromRows, hxd, hθ, hx]

/-- **T3, near θ, one row.** -/
theorem eventually_mem_rowspan_of_rank_const [Finite m] {X : Type*} [TopologicalSpace X]
    (R : X → Matrix m n ℝ) (d : X → n → ℝ) (θ : X)
    (hR : ∀ᶠ x in 𝓝 θ, (R x).rank = (R θ).rank)
    (hRd : ∀ᶠ x in 𝓝 θ, (Matrix.fromRows (R x) (Matrix.replicateRow Unit (d x))).rank =
      (Matrix.fromRows (R θ) (Matrix.replicateRow Unit (d θ))).rank)
    (h0 : d θ ∈ Submodule.span ℝ (range (R θ).row)) :
    ∀ᶠ x in 𝓝 θ, d x ∈ Submodule.span ℝ (range (R x).row) := by
  have hθ := (mem_rowspan_iff_rank (R θ) (d θ)).mp h0
  filter_upwards [hR, hRd] with x hx hxd
  rw [mem_rowspan_iff_rank, hxd, hθ, hx]

/-- **T3, near θ, kernel form** (Prop 2's sentence as stated): if `d(θ)` kills `ker R(θ)` and both
ranks are constant near `θ`, then `d(x)` kills `ker R(x)` for all `x` near `θ`. -/
theorem eventually_ker_of_rank_const [Finite m] {X : Type*} [TopologicalSpace X]
    (R : X → Matrix m n ℝ) (d : X → n → ℝ) (θ : X)
    (hR : ∀ᶠ x in 𝓝 θ, (R x).rank = (R θ).rank)
    (hRd : ∀ᶠ x in 𝓝 θ, (Matrix.fromRows (R x) (Matrix.replicateRow Unit (d x))).rank =
      (Matrix.fromRows (R θ) (Matrix.replicateRow Unit (d θ))).rank)
    (h0 : ∀ v : n → ℝ, R θ *ᵥ v = 0 → d θ ⬝ᵥ v = 0) :
    ∀ᶠ x in 𝓝 θ, ∀ v : n → ℝ, R x *ᵥ v = 0 → d x ⬝ᵥ v = 0 :=
  (eventually_mem_rowspan_of_rank_const R d θ hR hRd
    ((ker_le_iff_mem_rowspan _ _).mp h0)).mono fun _ hx => (ker_le_iff_mem_rowspan _ _).mpr hx

end Rank

/-! ### T4: the slice step, with the constant-rank coordinates as a hypothesis -/

section Slice

variable {C P Y Z : Type*}

/-- **T4.** If on `U` the reduction is `ρ = ψ ∘ Prod.fst ∘ φ` with `ψ` injective, two points of
`U` have equal `ρ` iff they have equal first coordinate under `φ` (they lie in one slice). -/
theorem rho_eq_iff_slice (ρ : Θ → C) (φ : Θ → Y × Z) (ψ : Y → C) (hψ : Function.Injective ψ)
    (U : Set Θ) (hρ : ∀ θ ∈ U, ρ θ = ψ (φ θ).1) :
    ∀ a ∈ U, ∀ b ∈ U, ρ a = ρ b ↔ (φ a).1 = (φ b).1 := by
  intro a ha b hb
  rw [hρ a ha, hρ b hb]
  exact hψ.eq_iff

/-- **T4, identification on `U`.** With in addition `Λ` injective on `N ⊇ ρ '' U`, `g` is
identified on `U` iff it is constant on every slice of `U`. -/
theorem identifiedOn_iff_const_on_slices {G : Type*} (ρ : Θ → C) (Λ : C → P) (N : Set C)
    (hΛ : InjOn Λ N) (U : Set Θ) (hU : MapsTo ρ U N) (φ : Θ → Y × Z) (ψ : Y → C)
    (hψ : Function.Injective ψ) (hρ : ∀ θ ∈ U, ρ θ = ψ (φ θ).1) (g : Θ → G) :
    IdentifiedOn U (fun _ : Unit => ρ) (fun _ => Λ) g ↔
      ∀ a ∈ U, ∀ b ∈ U, (φ a).1 = (φ b).1 → g a = g b := by
  constructor
  · intro h a ha b hb hab
    apply h a ha b hb
    intro _
    show Λ (ρ a) = Λ (ρ b)
    rw [(rho_eq_iff_slice ρ φ ψ hψ U hρ a ha b hb).mpr hab]
  · intro h a ha b hb hab
    apply h a ha b hb
    have : ρ a = ρ b := hΛ (hU ha) (hU hb) (hab ())
    exact (rho_eq_iff_slice ρ φ ψ hψ U hρ a ha b hb).mp this

end Slice

/-! ### Axioms, as a failing test -/

/-- info: 'LocalIdentification.obsEquiv_of_same_fibre' does not depend on any axioms -/
#guard_msgs in
#print axioms obsEquiv_of_same_fibre
/-- info: 'LocalIdentification.not_identifiedOn_of_not_isolated' depends on axioms: [propext, Quot.sound] -/
#guard_msgs in
#print axioms not_identifiedOn_of_not_isolated
/-- info: 'LocalIdentification.fibre_not_identified' depends on axioms: [propext, Quot.sound] -/
#guard_msgs in
#print axioms fibre_not_identified
/-- info: 'LocalIdentification.rho_eq_of_obsEquivFamily_local' does not depend on any axioms -/
#guard_msgs in
#print axioms rho_eq_of_obsEquivFamily_local
/-- info: 'LocalIdentification.exists_nhds_mapsTo' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms exists_nhds_mapsTo
/-- info: 'LocalIdentification.identifiedOn_of_factorsOn_local' depends on axioms: [Quot.sound] -/
#guard_msgs in
#print axioms identifiedOn_of_factorsOn_local
/-- info: 'LocalIdentification.identifiedOn_iff_factorsOn_local' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms identifiedOn_iff_factorsOn_local
/-- info: 'LocalIdentification.ker_le_iff_mem_rowspan' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms ker_le_iff_mem_rowspan
/-- info: 'LocalIdentification.span_rows_fromRows' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms span_rows_fromRows
/-- info: 'LocalIdentification.rowspan_iff_rank_fromRows' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms rowspan_iff_rank_fromRows
/-- info: 'LocalIdentification.mem_rowspan_iff_rank' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms mem_rowspan_iff_rank
/-- info: 'LocalIdentification.eventually_rowspan_of_rank_const' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms eventually_rowspan_of_rank_const
/-- info: 'LocalIdentification.eventually_mem_rowspan_of_rank_const' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms eventually_mem_rowspan_of_rank_const
/-- info: 'LocalIdentification.eventually_ker_of_rank_const' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms eventually_ker_of_rank_const
/-- info: 'LocalIdentification.rho_eq_iff_slice' does not depend on any axioms -/
#guard_msgs in
#print axioms rho_eq_iff_slice
/-- info: 'LocalIdentification.identifiedOn_iff_const_on_slices' does not depend on any axioms -/
#guard_msgs in
#print axioms identifiedOn_iff_const_on_slices

end LocalIdentification
