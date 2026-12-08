/-
The pointwise algebra of a leak, and the cost of a map of the parameter space: the Lean items for
`~/Research/Statistics/identification-through-reduction/notes/COLLAPSE_2026-12-07.md` §§1–2, as of
2026-12-07. Record of this file:
`~/Research/Statistics/identification-through-reduction/notes/LEAN_LEAK_GEOMETRY_2026-12-07.md`.

Imports `QuerySystem.ReductionHub` (for `shear_mul_shear_neg` and `cond_sq_split`) and Mathlib.
One definition is introduced, `cost` (item 7). Everything else is stated with Mathlib's objects.
Nothing here is new mathematics: items 1–6 are the block (Schur complement) algebra of one matrix.

Notation, as in `ReductionHub.lean`. Index type `c` for the reduced block, `k` for the fibre block,
`c ⊕ k` for the whole; `Sum.elim u κ` is the vector `(u, κ)`. Every statement writes out
* the block matrix `M = fromBlocks A (ε • Cᵀ) (ε • C) (ε ^ 2 • L)`, that is `(A, εCᵀ; εC, ε²L)`;
* the lift of `u`, `Sum.elim u (-(ε⁻¹) • (L⁻¹ *ᵥ (C *ᵥ u)))`, that is `(u, −ε⁻¹L⁻¹Cu)`;
* `S = A - Cᵀ * L⁻¹ * C`.
None of the three is a definition.

Common to items 1–6. `A`, `C`, `L` are real matrices at one point and `ε` is a real number. Nothing
ties them to a model, to an information matrix or to derivatives, and nothing is said about how they
vary from point to point: (B) and (F) of the specification are outside this file. `M` is assumed
neither symmetric nor positive, except in item 6.

Totalised operations. `M⁻¹`, `L⁻¹`, `S⁻¹` are Mathlib's inverse, which is `0` when the determinant
is not a unit. `ε⁻¹` and `(ε ^ 2)⁻¹` are `0` at `ε = 0`. Each item says which hypothesis excludes
the default value. The `⨆` in `cost` is taken in `ℝ≥0∞`, a complete lattice: it is a true supremum,
`0` over an empty `Θ`, and it may be `∞`.

1. Specification: "The M-orthogonal complement of V is H = { (u, −ε⁻¹L⁻¹C u) }", `V = {(0, k)}`.
* `horizontal_iff`: for `det L` a unit and `ε ≠ 0`, `(0, κ') · M (u, κ) = 0` for every `κ'` iff
  `κ = −ε⁻¹L⁻¹Cu`. Both hypotheses are used. `A` does not enter.
* The fibre vector is on the left. `M` need not be symmetric, and the request's "`L` symmetric" is
  not used and not assumed. With the fibre vector on the right the same computation gives
  `κ = −ε⁻¹(Lᵀ)⁻¹Cu` ⟦HAND⟧; the two agree when `L` is symmetric, as for the specification's
  positive definite `M`.
* Without `det L` a unit the statement is false (`L⁻¹ = 0`: take `u = 0` and `κ ≠ 0` with
  `L κ = 0`) ⟦HAND⟧. Without `ε ≠ 0` it is false (at `ε = 0` the left side holds for every `κ`,
  the right side says `κ = 0`) ⟦HAND⟧.
* `mulVec_horizontal_lift` (helper): `M (u, −ε⁻¹L⁻¹Cu) = (S u, 0)`.
* Not covered: `H` and `V` as subspaces, and that together they span. The statement is the
  membership test for one vector.

2. Specification: "For u lifted to H, its squared length is uᵀ(A − CᵀL⁻¹C)u: free of ε."
* `base_form`: for `det L` a unit and `ε ≠ 0`, the form of `M` at the lifts of `u` and `u'` is
  `u ⬝ᵥ S *ᵥ u'`. Two vectors; the specification's sentence is the case `u' = u`.
* `base_form_needs_eps_ne_zero`: `ε ≠ 0` is needed, and the request did not list it for this item.
  At `ε = 0` Lean's `ε⁻¹` is `0`, the lift is `(u, 0)`, and with `A = C = L = 1` (`1 × 1`) and
  `u = u' = 1` the left side is `1`, the right side `0`.
* `det L` a unit is used by the proof. The statement also holds for singular `L`, only through
  the default value: `L⁻¹ = 0`, the lift is `(u, 0)` and both sides are `u ⬝ᵥ A *ᵥ u'` ⟦HAND⟧.
  The hypothesis is kept because without it `L⁻¹` is not the inverse.
* "Free of ε" here means: `ε` does not occur on the right side. That `A`, `C`, `L` do not depend
  on `ε` is the parametrisation, not a theorem.
* Not covered: that `S` is positive definite when `M` is.

3–5. Specification: "κ_g² = dg M⁻¹ dgᵀ = d_c A⁻¹ d_cᵀ + ε⁻² w L⊥⁻¹ wᵀ = h (A − CᵀL⁻¹C)⁻¹ hᵀ +
ε⁻² d_k L⁻¹ d_kᵀ (h = d_c − ε⁻¹ d_k L⁻¹C)", and "For a claim in 𝒜_ρ (d_k = 0) it gives
κ_g² = d_c (A − CᵀL⁻¹C)⁻¹ d_cᵀ".
* `gram_block_factorisation_base` (helper): for `det L` a unit and `ε ≠ 0`,
  `M = (1, ε⁻¹CᵀL⁻¹; 0, 1) · diag(S, ε²L) · (1, 0; ε⁻¹L⁻¹C, 1)`. No symmetry. Proof by multiplying
  the blocks out.
* `upper_shear_mul_upper_shear_neg` (helper): `(1, X; 0, 1)(1, −X; 0, 1) = 1`.
* `cond_sq_split_base_general`: for `det L`, `det S` units and `ε ≠ 0`, with no symmetry:
  `d ⬝ᵥ M⁻¹ *ᵥ d = h' ⬝ᵥ S⁻¹ *ᵥ h + (ε²)⁻¹ * (dk ⬝ᵥ L⁻¹ *ᵥ dk)`, `h = d_c − ε⁻¹Cᵀ L⁻¹ d_k` and
  `h' = d_c − ε⁻¹Cᵀ (L⁻¹)ᵀ d_k`. All three hypotheses are used.
* `cond_sq_split_base` (item 3): the same with `L` symmetric, so `h' = h`. Hypotheses: `L`
  symmetric, `det L` and `det S` units, `ε ≠ 0`; all four are used. The request's "`A` symmetric"
  is not needed and not assumed. No sign condition: invertibility is asked as `IsUnit det`.
  Without `L` symmetric the statement is false ⟦HAND⟧: with `c` of size 1, `k` of size 2, `A = 2`,
  `C = (1; 0)`, `L = (1, 1; 0, 1)`, `ε = 1`, `d_c = 0`, `d_k = (0, 1)` one gets `S = 1`, `h = 1`,
  `h' = 0`, `d ⬝ᵥ M⁻¹ *ᵥ d = 1`, and the right side of item 3 is `2`.
* `cond_sq_basic` (item 4): at `d = (d_c, 0)`, `d ⬝ᵥ M⁻¹ *ᵥ d = d_c ⬝ᵥ S⁻¹ *ᵥ d_c`, for `det L`,
  `det S` units and `ε ≠ 0`. Proved from the general form, so `L` symmetric is not assumed.
* `two_splits_agree` (item 5): under the hypotheses of `ReductionHub.cond_sq_split` (`A` and
  `L⊥ = L − C A⁻¹ Cᵀ` positive definite, `ε ≠ 0`) and of `cond_sq_split_base` together, the two
  right-hand sides are equal. Proof: both equal `d ⬝ᵥ M⁻¹ *ᵥ d`. The three hypotheses of
  `cond_sq_split_base` follow from those of `cond_sq_split` (`L = L⊥ + C A⁻¹ Cᵀ` is symmetric and
  positive definite; `M` is positive definite by `ReductionHub.gram_block_posDef`, and then `S` is
  by `base_form`) ⟦HAND⟧; that is not proved here, and the statement asks for all of them.
* The hypotheses make `L⁻¹`, `S⁻¹`, `ε⁻¹`, `(ε²)⁻¹` true inverses, and `M⁻¹` too: the proof of
  `cond_sq_split_base_general` exhibits a right inverse of `M`.
* `h` is written as a column, `d_c − ε⁻¹ Cᵀ L⁻¹ d_k`. The specification writes the row
  `d_c − ε⁻¹ d_k L⁻¹C`, whose transpose is `d_c − ε⁻¹ Cᵀ (L⁻¹)ᵀ d_k`: the `h'` above.
* Gaps. The left side is the number `d ⬝ᵥ M⁻¹ *ᵥ d`. That it is `κ_g²` needs `M` positive definite
  (`ReductionHub.cond_sq_isGreatest`) and is not restated here. "The second is the splitting
  T = H ⊕ V", "the expression in Proposition 4(ii)" and the paragraph "In statistics' words" are
  not stated or checked.

6. Request (no sentence of the specification): "the base form is no larger than the reduced
block", with equality iff `C u = 0`.
* `base_form_le`: for `M` positive definite, `u ⬝ᵥ S *ᵥ u ≤ u ⬝ᵥ A *ᵥ u`.
* `base_form_eq_iff`: for `M` positive definite, equality holds iff `C *ᵥ u = 0`. One request,
  two theorems.
* `ε ≠ 0` is not assumed. For `k` nonempty it follows from `M` positive definite ⟦HAND⟧; the
  proofs do not split into cases.
* `M.PosDef` makes `L⁻¹` the true inverse (`fibre_block_isUnit_det`). Of `M.PosDef` the proofs use
  only the sign of the form at the vectors `(0, κ)`: not the symmetry of `M`, and not the sign at
  other vectors.
* Helpers: `fibre_block_pos` (`κ ⬝ᵥ L *ᵥ κ > 0` for `κ ≠ 0`), `fibre_block_isUnit_det`,
  `fibre_block_inv_form` (`v ⬝ᵥ L⁻¹ *ᵥ v ≥ 0`, and `= 0` iff `v = 0`), and `base_form_gap`
  (`u ⬝ᵥ A *ᵥ u − u ⬝ᵥ S *ᵥ u = (C u) ⬝ᵥ L⁻¹ *ᵥ (C u)`, with no hypothesis; for singular `L`
  both sides are `0`). The first three are stated with `[Finite c]`: the project's linter set
  rejects `[Fintype c]` as unused in those statements.

7. Specification: "The maps of Θ that preserve each fibre of ρ are still a group. Each has a cost
c(φ) = sup_θ d(P_θ, P_φ(θ)), with c(φ∘ψ) ≤ c(φ) + c(ψ) and c(id) = 0: a group with a length. The
exact symmetries are the elements of length zero; with a leak the length is of order ε times the
displacement along the fibre in L."
* `cost Ψ φ := ⨆ θ, edist (Ψ θ) (Ψ (φ θ))`: the definition. `Θ` is a bare type; `P` is any type
  with an extended pseudo-distance (`PseudoEMetricSpace`: the distance may be `∞`, and distinct
  points may be at distance `0`). `Ψ θ` is the specification's `P_θ`. Which distance between laws
  is meant is not fixed.
* `cost_id`: `cost Ψ id = 0`. `cost_comp_le`: `cost Ψ (φ ∘ ψ) ≤ cost Ψ ψ + cost Ψ φ`.
  `cost_eq_zero_iff`: the cost is `0` iff every `edist (Ψ θ) (Ψ (φ θ))` is `0`.
  `cost_symm`: `cost Ψ e.symm = cost Ψ e` for a bijection `e : Θ ≃ Θ`.
  `cost_eq_zero_of_fibre_preserving`: if `ρ (φ θ) = ρ θ` for all `θ`, then `cost (Λ ∘ ρ) φ = 0`.
  `edist_le_cost` (helper): each `edist (Ψ θ) (Ψ (φ θ))` is at most the cost.
* `φ`, `ψ` are arbitrary maps `Θ → Θ` in all but `cost_symm`: not assumed bijective, nor to
  preserve fibres. The proofs use `edist_self`, the triangle inequality and `edist_comm`.
* Not covered. No group is built: that the fibre-preserving bijections form a group is not stated.
  (All fibre-preserving maps form a monoid; the group is the bijections among them ⟦HAND⟧.)
  Cost `0` is distance `0`, which in a pseudo-distance is not `Ψ (φ θ) = Ψ θ`. Only one direction
  of "the exact symmetries are the elements of length zero" is stated beyond `cost_eq_zero_iff`:
  fibre-preserving gives cost `0` when `Ψ = Λ ∘ ρ` exactly; the converse fails for `Λ` not
  injective ⟦HAND⟧. The last clause of the specification (the order of the length with a leak) is
  not stated. Nothing links `cost` to the matrices of items 1–6.

Statements adjusted against the request, and why.
* Item 1: "`L` symmetric" dropped (not used).
* Item 2: `det L` a unit and `ε ≠ 0` stated; the request listed no hypothesis for this item, and
  `ε ≠ 0` is needed (`base_form_needs_eps_ne_zero`).
* Item 3: "`A` symmetric" dropped (not used). Invertibility as `IsUnit det`, not positivity.
* Item 4: "`L` symmetric" dropped (not used).
* Item 6: two theorems. `ε ≠ 0` not assumed.
* Items 1, 2, 6: `[DecidableEq c]` is not assumed; those statements take no inverse and no
  identity matrix over `c`.
Added beyond the request: `mulVec_horizontal_lift`, `base_form_needs_eps_ne_zero`,
`upper_shear_mul_upper_shear_neg`, `gram_block_factorisation_base`, `cond_sq_split_base_general`,
`fibre_block_pos`, `fibre_block_isUnit_det`, `fibre_block_inv_form`, `base_form_gap`,
`edist_le_cost`.

Unused hypotheses: the compile reports none. What the linter cannot see:
* `base_form`: `det L` a unit is used, but the statement survives without it (above).
* `two_splits_agree`: of `A.PosDef` and `L⊥.PosDef` only what `ReductionHub.cond_sq_split` uses
  (symmetry and invertibility of `A`, invertibility of `L⊥`); and three of its hypotheses follow
  from the other three (above).
* `base_form_le`, `base_form_eq_iff`: of `M.PosDef` only the sign at the vectors `(0, κ)`.

Compiling this file does not show that a statement says what the specification's sentence says.
The readings above are the LLM's (2026-12-07); the user has not read the statements against the
specification.
-/
import QuerySystem.ReductionHub
import Mathlib.Topology.EMetricSpace.Defs
import Mathlib.Data.ENNReal.Operations

set_option autoImplicit false

namespace LeakGeometry

open Matrix
open scoped ENNReal

/-! ### 1 and 2. Horizontal directions and the base form -/

/-- The block matrix sends the lift `(u, −ε⁻¹ L⁻¹ C u)` to `((A − Cᵀ L⁻¹ C) u, 0)`. -/
theorem mulVec_horizontal_lift {c k : Type*} [Fintype c] [Fintype k] [DecidableEq k]
    (A : Matrix c c ℝ) (C : Matrix k c ℝ) (L : Matrix k k ℝ) (ε : ℝ)
    (hLdet : IsUnit L.det) (hε : ε ≠ 0) (u : c → ℝ) :
    fromBlocks A (ε • Cᵀ) (ε • C) (ε ^ 2 • L) *ᵥ Sum.elim u (-(ε⁻¹) • (L⁻¹ *ᵥ (C *ᵥ u)))
      = Sum.elim ((A - Cᵀ * L⁻¹ * C) *ᵥ u) 0 := by
  have h1 : A *ᵥ u + (ε • Cᵀ) *ᵥ (-(ε⁻¹) • (L⁻¹ *ᵥ (C *ᵥ u))) = (A - Cᵀ * L⁻¹ * C) *ᵥ u := by
    rw [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.mulVec_smul, smul_smul, mul_neg,
      mul_inv_cancel₀ hε, neg_one_smul, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec,
      sub_eq_add_neg]
  have h2 : (ε • C) *ᵥ u + (ε ^ 2 • L) *ᵥ (-(ε⁻¹) • (L⁻¹ *ᵥ (C *ᵥ u))) = 0 := by
    have hscal : ε + ε ^ 2 * -ε⁻¹ = 0 := by
      field_simp
      ring
    rw [Matrix.smul_mulVec, Matrix.smul_mulVec, Matrix.mulVec_smul, smul_smul,
      Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _ hLdet, Matrix.one_mulVec, ← add_smul,
      hscal, zero_smul]
  rw [Matrix.fromBlocks_mulVec, Sum.elim_comp_inl, Sum.elim_comp_inr, h1, h2]

/-- **1. Horizontal directions.** With `L` invertible and `ε ≠ 0`: `(u, κ)` is orthogonal, in the
form of the block matrix and with the fibre vector on the left, to every fibre direction `(0, κ')`
iff `κ = −ε⁻¹ L⁻¹ C u`. -/
theorem horizontal_iff {c k : Type*} [Fintype c] [Fintype k] [DecidableEq k]
    (A : Matrix c c ℝ) (C : Matrix k c ℝ) (L : Matrix k k ℝ) (ε : ℝ)
    (hLdet : IsUnit L.det) (hε : ε ≠ 0) (u : c → ℝ) (κ : k → ℝ) :
    (∀ κ' : k → ℝ, Sum.elim (0 : c → ℝ) κ' ⬝ᵥ
        fromBlocks A (ε • Cᵀ) (ε • C) (ε ^ 2 • L) *ᵥ Sum.elim u κ = 0)
      ↔ κ = -(ε⁻¹) • (L⁻¹ *ᵥ (C *ᵥ u)) := by
  have hform : ∀ κ' : k → ℝ, Sum.elim (0 : c → ℝ) κ' ⬝ᵥ
        fromBlocks A (ε • Cᵀ) (ε • C) (ε ^ 2 • L) *ᵥ Sum.elim u κ
      = κ' ⬝ᵥ (ε • (C *ᵥ u) + ε ^ 2 • (L *ᵥ κ)) := by
    intro κ'
    rw [Matrix.fromBlocks_mulVec, Sum.elim_comp_inl, Sum.elim_comp_inr,
      sumElim_dotProduct_sumElim, zero_dotProduct, zero_add, Matrix.smul_mulVec,
      Matrix.smul_mulVec]
  constructor
  · intro h
    have h0 : ε • (C *ᵥ u) + ε ^ 2 • (L *ᵥ κ) = 0 := by
      have hself := h (ε • (C *ᵥ u) + ε ^ 2 • (L *ᵥ κ))
      rw [hform] at hself
      exact dotProduct_self_eq_zero.mp hself
    have h2 : ε ^ 2 • (L *ᵥ κ) = -(ε • (C *ᵥ u)) := eq_neg_of_add_eq_zero_right h0
    have hscal : (ε ^ 2)⁻¹ * ε = ε⁻¹ := by
      field_simp
    have h1 : L *ᵥ κ = -(ε⁻¹) • (C *ᵥ u) := by
      calc L *ᵥ κ = (ε ^ 2)⁻¹ • (ε ^ 2 • (L *ᵥ κ)) := by
            rw [smul_smul, inv_mul_cancel₀ (pow_ne_zero 2 hε), one_smul]
        _ = -(ε⁻¹) • (C *ᵥ u) := by
            rw [h2, smul_neg, smul_smul, hscal, neg_smul]
    calc κ = L⁻¹ *ᵥ (L *ᵥ κ) := by
          rw [Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul _ hLdet, Matrix.one_mulVec]
      _ = -(ε⁻¹) • (L⁻¹ *ᵥ (C *ᵥ u)) := by
          rw [h1, Matrix.mulVec_smul]
  · rintro rfl κ'
    rw [mulVec_horizontal_lift A C L ε hLdet hε u, sumElim_dotProduct_sumElim, zero_dotProduct,
      dotProduct_zero, add_zero]

/-- **2. The base form.** With `L` invertible and `ε ≠ 0`: the form of the block matrix at the
lifts of `u` and `u'` is the form of `A − Cᵀ L⁻¹ C` at `u` and `u'`. The right side has no `ε`. -/
theorem base_form {c k : Type*} [Fintype c] [Fintype k] [DecidableEq k]
    (A : Matrix c c ℝ) (C : Matrix k c ℝ) (L : Matrix k k ℝ) (ε : ℝ)
    (hLdet : IsUnit L.det) (hε : ε ≠ 0) (u u' : c → ℝ) :
    Sum.elim u (-(ε⁻¹) • (L⁻¹ *ᵥ (C *ᵥ u))) ⬝ᵥ
        fromBlocks A (ε • Cᵀ) (ε • C) (ε ^ 2 • L) *ᵥ Sum.elim u' (-(ε⁻¹) • (L⁻¹ *ᵥ (C *ᵥ u')))
      = u ⬝ᵥ (A - Cᵀ * L⁻¹ * C) *ᵥ u' := by
  rw [mulVec_horizontal_lift A C L ε hLdet hε u', sumElim_dotProduct_sumElim, dotProduct_zero,
    add_zero]

/-- **2 needs `ε ≠ 0`.** At `ε = 0` Lean's `ε⁻¹` is `0`, the lift of `u` is `(u, 0)`, and the two
sides differ: with all blocks the `1 × 1` matrix `1` and `u = u' = 1` the left side is `1` and the
right side is `0`. -/
theorem base_form_needs_eps_ne_zero :
    ∃ (A C L : Matrix (Fin 1) (Fin 1) ℝ) (u u' : Fin 1 → ℝ), IsUnit L.det ∧
      Sum.elim u (-((0 : ℝ)⁻¹) • (L⁻¹ *ᵥ (C *ᵥ u))) ⬝ᵥ
          fromBlocks A ((0 : ℝ) • Cᵀ) ((0 : ℝ) • C) ((0 : ℝ) ^ 2 • L) *ᵥ
            Sum.elim u' (-((0 : ℝ)⁻¹) • (L⁻¹ *ᵥ (C *ᵥ u')))
        ≠ u ⬝ᵥ (A - Cᵀ * L⁻¹ * C) *ᵥ u' := by
  refine ⟨1, 1, 1, fun _ => 1, fun _ => 1, by simp, ?_⟩
  rw [Matrix.fromBlocks_mulVec, Sum.elim_comp_inl, Sum.elim_comp_inr, sumElim_dotProduct_sumElim]
  simp [dotProduct]

/-! ### 3, 4, 5. The split of the inverse form along horizontal and fibre directions -/

/-- An upper shear `(1, X; 0, 1)` is inverted by `(1, −X; 0, 1)`. -/
theorem upper_shear_mul_upper_shear_neg {c k : Type*} [Fintype c] [Fintype k] [DecidableEq c]
    [DecidableEq k] (X : Matrix c k ℝ) :
    fromBlocks (1 : Matrix c c ℝ) X 0 (1 : Matrix k k ℝ) * fromBlocks 1 (-X) 0 1 = 1 := by
  rw [Matrix.fromBlocks_multiply]
  simp only [Matrix.mul_one, Matrix.one_mul, Matrix.mul_zero, Matrix.zero_mul, add_zero,
    zero_add, Matrix.mul_neg, neg_zero, neg_add_cancel, Matrix.fromBlocks_one]

/-- **The factorisation from the fibre corner.** With `L` invertible and `ε ≠ 0`,
`S = A − Cᵀ L⁻¹ C`: `(A, ε Cᵀ; ε C, ε² L) = (1, ε⁻¹ Cᵀ L⁻¹; 0, 1) · diag(S, ε² L) ·
(1, 0; ε⁻¹ L⁻¹ C, 1)`. No symmetry is assumed. -/
theorem gram_block_factorisation_base {c k : Type*} [Fintype c] [Fintype k] [DecidableEq c]
    [DecidableEq k] (A : Matrix c c ℝ) (C : Matrix k c ℝ) (L : Matrix k k ℝ) (ε : ℝ)
    (hLdet : IsUnit L.det) (hε : ε ≠ 0) :
    fromBlocks A (ε • Cᵀ) (ε • C) (ε ^ 2 • L)
      = fromBlocks 1 (ε⁻¹ • (Cᵀ * L⁻¹)) 0 1
        * fromBlocks (A - Cᵀ * L⁻¹ * C) 0 0 (ε ^ 2 • L)
        * fromBlocks 1 0 (ε⁻¹ • (L⁻¹ * C)) 1 := by
  have hs : ε⁻¹ * ε ^ 2 = ε := by
    field_simp
  have hs' : ε ^ 2 * ε⁻¹ = ε := by
    field_simp
  have hX : ε⁻¹ • (Cᵀ * L⁻¹) * ε ^ 2 • L = ε • Cᵀ := by
    rw [Matrix.smul_mul, Matrix.mul_smul, smul_smul, Matrix.mul_assoc,
      Matrix.nonsing_inv_mul _ hLdet, Matrix.mul_one, hs]
  have hY : ε ^ 2 • L * ε⁻¹ • (L⁻¹ * C) = ε • C := by
    rw [Matrix.smul_mul, Matrix.mul_smul, smul_smul, ← Matrix.mul_assoc,
      Matrix.mul_nonsing_inv _ hLdet, Matrix.one_mul, hs']
  have hXY : ε • Cᵀ * ε⁻¹ • (L⁻¹ * C) = Cᵀ * L⁻¹ * C := by
    rw [Matrix.smul_mul, Matrix.mul_smul, smul_smul, mul_inv_cancel₀ hε, one_smul,
      Matrix.mul_assoc]
  rw [Matrix.fromBlocks_multiply, Matrix.fromBlocks_multiply]
  simp only [Matrix.one_mul, Matrix.mul_one, Matrix.mul_zero, Matrix.zero_mul, add_zero,
    zero_add, hX, hY, hXY, sub_add_cancel]

/-- **3 without symmetry.** With `L` and `S = A − Cᵀ L⁻¹ C` invertible and `ε ≠ 0`, the inverse
form of the block matrix at `d = (d_c, d_k)` is a form of `S⁻¹` plus `ε⁻²` times the form of `L⁻¹`
at `d_k`. The two arguments of `S⁻¹` differ by a transpose of `L⁻¹`: `d_c − ε⁻¹ Cᵀ (L⁻¹)ᵀ d_k` on
the left and `d_c − ε⁻¹ Cᵀ L⁻¹ d_k` on the right. -/
theorem cond_sq_split_base_general {c k : Type*} [Fintype c] [Fintype k] [DecidableEq c]
    [DecidableEq k] (A : Matrix c c ℝ) (C : Matrix k c ℝ) (L : Matrix k k ℝ) (ε : ℝ)
    (hLdet : IsUnit L.det) (hS : IsUnit (A - Cᵀ * L⁻¹ * C).det) (hε : ε ≠ 0)
    (dc : c → ℝ) (dk : k → ℝ) :
    Sum.elim dc dk ⬝ᵥ (fromBlocks A (ε • Cᵀ) (ε • C) (ε ^ 2 • L))⁻¹ *ᵥ Sum.elim dc dk
      = (dc - ε⁻¹ • (Cᵀ *ᵥ ((L⁻¹)ᵀ *ᵥ dk))) ⬝ᵥ
            (A - Cᵀ * L⁻¹ * C)⁻¹ *ᵥ (dc - ε⁻¹ • (Cᵀ *ᵥ (L⁻¹ *ᵥ dk)))
        + (ε ^ 2)⁻¹ * (dk ⬝ᵥ L⁻¹ *ᵥ dk) := by
  have hε2 : ε ^ 2 ≠ 0 := pow_ne_zero 2 hε
  -- the three factors and their inverses
  have hUU' : fromBlocks (1 : Matrix c c ℝ) (ε⁻¹ • (Cᵀ * L⁻¹)) 0 (1 : Matrix k k ℝ)
      * fromBlocks 1 (-(ε⁻¹ • (Cᵀ * L⁻¹))) 0 1 = 1 := upper_shear_mul_upper_shear_neg _
  have hVV' : fromBlocks (1 : Matrix c c ℝ) 0 (ε⁻¹ • (L⁻¹ * C)) (1 : Matrix k k ℝ)
      * fromBlocks 1 0 (-(ε⁻¹ • (L⁻¹ * C))) 1 = 1 := ReductionHub.shear_mul_shear_neg _
  have hDD' : fromBlocks (A - Cᵀ * L⁻¹ * C) 0 0 (ε ^ 2 • L)
      * fromBlocks (A - Cᵀ * L⁻¹ * C)⁻¹ 0 0 ((ε ^ 2)⁻¹ • L⁻¹) = 1 := by
    rw [Matrix.fromBlocks_multiply]
    simp only [Matrix.mul_zero, Matrix.zero_mul, add_zero, zero_add, Matrix.smul_mul,
      Matrix.mul_smul, smul_smul, smul_zero, Matrix.mul_nonsing_inv _ hS,
      Matrix.mul_nonsing_inv _ hLdet, inv_mul_cancel₀ hε2, one_smul, Matrix.fromBlocks_one]
  have hinv : (fromBlocks A (ε • Cᵀ) (ε • C) (ε ^ 2 • L))⁻¹
      = fromBlocks (1 : Matrix c c ℝ) 0 (-(ε⁻¹ • (L⁻¹ * C))) (1 : Matrix k k ℝ)
        * fromBlocks (A - Cᵀ * L⁻¹ * C)⁻¹ 0 0 ((ε ^ 2)⁻¹ • L⁻¹)
        * fromBlocks 1 (-(ε⁻¹ • (Cᵀ * L⁻¹))) 0 1 := by
    apply Matrix.inv_eq_right_inv
    rw [gram_block_factorisation_base A C L ε hLdet hε]
    calc fromBlocks (1 : Matrix c c ℝ) (ε⁻¹ • (Cᵀ * L⁻¹)) 0 (1 : Matrix k k ℝ)
          * fromBlocks (A - Cᵀ * L⁻¹ * C) 0 0 (ε ^ 2 • L)
          * fromBlocks 1 0 (ε⁻¹ • (L⁻¹ * C)) 1
          * (fromBlocks (1 : Matrix c c ℝ) 0 (-(ε⁻¹ • (L⁻¹ * C))) (1 : Matrix k k ℝ)
            * fromBlocks (A - Cᵀ * L⁻¹ * C)⁻¹ 0 0 ((ε ^ 2)⁻¹ • L⁻¹)
            * fromBlocks 1 (-(ε⁻¹ • (Cᵀ * L⁻¹))) 0 1)
        = fromBlocks (1 : Matrix c c ℝ) (ε⁻¹ • (Cᵀ * L⁻¹)) 0 (1 : Matrix k k ℝ)
          * (fromBlocks (A - Cᵀ * L⁻¹ * C) 0 0 (ε ^ 2 • L)
            * (fromBlocks (1 : Matrix c c ℝ) 0 (ε⁻¹ • (L⁻¹ * C)) (1 : Matrix k k ℝ)
              * fromBlocks 1 0 (-(ε⁻¹ • (L⁻¹ * C))) 1)
            * fromBlocks (A - Cᵀ * L⁻¹ * C)⁻¹ 0 0 ((ε ^ 2)⁻¹ • L⁻¹))
          * fromBlocks 1 (-(ε⁻¹ • (Cᵀ * L⁻¹))) 0 1 := by
          simp only [Matrix.mul_assoc]
      _ = 1 := by
          rw [hVV', Matrix.mul_one, hDD', Matrix.mul_one, hUU']
  -- the right factor applied to `d`, as a column
  have hUd : fromBlocks (1 : Matrix c c ℝ) (-(ε⁻¹ • (Cᵀ * L⁻¹))) 0 (1 : Matrix k k ℝ)
      *ᵥ Sum.elim dc dk = Sum.elim (dc - ε⁻¹ • (Cᵀ *ᵥ (L⁻¹ *ᵥ dk))) dk := by
    rw [Matrix.fromBlocks_mulVec, Sum.elim_comp_inl, Sum.elim_comp_inr]
    simp only [Matrix.one_mulVec, Matrix.zero_mulVec, zero_add, Matrix.neg_mulVec,
      Matrix.smul_mulVec, ← Matrix.mulVec_mulVec, ← sub_eq_add_neg]
  -- the left factor applied to `d`, as a row
  have hdV : Sum.elim dc dk ᵥ* fromBlocks (1 : Matrix c c ℝ) 0 (-(ε⁻¹ • (L⁻¹ * C)))
      (1 : Matrix k k ℝ) = Sum.elim (dc - ε⁻¹ • (Cᵀ *ᵥ ((L⁻¹)ᵀ *ᵥ dk))) dk := by
    rw [Matrix.vecMul_fromBlocks, Sum.elim_comp_inl, Sum.elim_comp_inr]
    simp only [Matrix.vecMul_one, Matrix.vecMul_zero, zero_add, Matrix.vecMul_neg,
      Matrix.vecMul_smul, ← Matrix.vecMul_vecMul, Matrix.mulVec_transpose, ← sub_eq_add_neg]
  rw [hinv, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec, hdV, hUd,
    Matrix.fromBlocks_mulVec, Sum.elim_comp_inl, Sum.elim_comp_inr, sumElim_dotProduct_sumElim]
  simp only [Matrix.zero_mulVec, add_zero, zero_add, Matrix.smul_mulVec, dotProduct_smul,
    smul_eq_mul]

/-- **3. The split along horizontal and fibre directions.** With `L` symmetric, `L` and
`S = A − Cᵀ L⁻¹ C` invertible and `ε ≠ 0`: `d M⁻¹ dᵀ = h S⁻¹ hᵀ + ε⁻² d_k L⁻¹ d_kᵀ`,
`h = d_c − ε⁻¹ Cᵀ L⁻¹ d_k`. -/
theorem cond_sq_split_base {c k : Type*} [Fintype c] [Fintype k] [DecidableEq c] [DecidableEq k]
    (A : Matrix c c ℝ) (C : Matrix k c ℝ) (L : Matrix k k ℝ) (ε : ℝ)
    (hL : L.IsSymm) (hLdet : IsUnit L.det) (hS : IsUnit (A - Cᵀ * L⁻¹ * C).det) (hε : ε ≠ 0)
    (dc : c → ℝ) (dk : k → ℝ) :
    Sum.elim dc dk ⬝ᵥ (fromBlocks A (ε • Cᵀ) (ε • C) (ε ^ 2 • L))⁻¹ *ᵥ Sum.elim dc dk
      = (dc - ε⁻¹ • (Cᵀ *ᵥ (L⁻¹ *ᵥ dk))) ⬝ᵥ
            (A - Cᵀ * L⁻¹ * C)⁻¹ *ᵥ (dc - ε⁻¹ • (Cᵀ *ᵥ (L⁻¹ *ᵥ dk)))
        + (ε ^ 2)⁻¹ * (dk ⬝ᵥ L⁻¹ *ᵥ dk) := by
  have h := cond_sq_split_base_general A C L ε hLdet hS hε dc dk
  rwa [Matrix.transpose_nonsing_inv, hL.eq] at h

/-- **4. A claim with no fibre component.** With `L` and `S = A − Cᵀ L⁻¹ C` invertible and
`ε ≠ 0`: at `d = (d_c, 0)` the inverse form of the block matrix is `d_c S⁻¹ d_cᵀ`. -/
theorem cond_sq_basic {c k : Type*} [Fintype c] [Fintype k] [DecidableEq c] [DecidableEq k]
    (A : Matrix c c ℝ) (C : Matrix k c ℝ) (L : Matrix k k ℝ) (ε : ℝ)
    (hLdet : IsUnit L.det) (hS : IsUnit (A - Cᵀ * L⁻¹ * C).det) (hε : ε ≠ 0) (dc : c → ℝ) :
    Sum.elim dc (0 : k → ℝ) ⬝ᵥ
        (fromBlocks A (ε • Cᵀ) (ε • C) (ε ^ 2 • L))⁻¹ *ᵥ Sum.elim dc (0 : k → ℝ)
      = dc ⬝ᵥ (A - Cᵀ * L⁻¹ * C)⁻¹ *ᵥ dc := by
  rw [cond_sq_split_base_general A C L ε hLdet hS hε dc 0]
  simp only [Matrix.mulVec_zero, smul_zero, sub_zero, zero_dotProduct, mul_zero, add_zero]

/-- **5. The two splits agree.** Under the hypotheses of `ReductionHub.cond_sq_split` and of
`cond_sq_split_base` together, the two right-hand sides are equal: both are `d M⁻¹ dᵀ`. -/
theorem two_splits_agree {c k : Type*} [Fintype c] [Fintype k] [DecidableEq c] [DecidableEq k]
    (A : Matrix c c ℝ) (C : Matrix k c ℝ) (L : Matrix k k ℝ) (ε : ℝ)
    (hA : A.PosDef) (hLperp : (L - C * A⁻¹ * Cᵀ).PosDef)
    (hL : L.IsSymm) (hLdet : IsUnit L.det) (hS : IsUnit (A - Cᵀ * L⁻¹ * C).det) (hε : ε ≠ 0)
    (dc : c → ℝ) (dk : k → ℝ) :
    dc ⬝ᵥ A⁻¹ *ᵥ dc
        + (ε ^ 2)⁻¹ * ((dk - ε • (C *ᵥ (A⁻¹ *ᵥ dc))) ⬝ᵥ
            (L - C * A⁻¹ * Cᵀ)⁻¹ *ᵥ (dk - ε • (C *ᵥ (A⁻¹ *ᵥ dc))))
      = (dc - ε⁻¹ • (Cᵀ *ᵥ (L⁻¹ *ᵥ dk))) ⬝ᵥ
            (A - Cᵀ * L⁻¹ * C)⁻¹ *ᵥ (dc - ε⁻¹ • (Cᵀ *ᵥ (L⁻¹ *ᵥ dk)))
        + (ε ^ 2)⁻¹ * (dk ⬝ᵥ L⁻¹ *ᵥ dk) := by
  rw [← ReductionHub.cond_sq_split A C L ε hA hLperp hε dc dk,
    cond_sq_split_base A C L ε hL hLdet hS hε dc dk]

/-! ### 6. The base form is no larger than the reduced block -/

/-- If the block matrix is positive definite, the form of `L` is positive off zero. -/
theorem fibre_block_pos {c k : Type*} [Finite c] [Fintype k]
    (A : Matrix c c ℝ) (C : Matrix k c ℝ) (L : Matrix k k ℝ) (ε : ℝ)
    (hM : (fromBlocks A (ε • Cᵀ) (ε • C) (ε ^ 2 • L)).PosDef) {κ : k → ℝ} (hκ : κ ≠ 0) :
    0 < κ ⬝ᵥ L *ᵥ κ := by
  have := Fintype.ofFinite c
  have hx : Sum.elim (0 : c → ℝ) κ ≠ 0 := by
    intro h
    apply hκ
    funext i
    simpa using congrFun h (Sum.inr i)
  have h := hM.dotProduct_mulVec_pos hx
  simp only [star_trivial, Matrix.fromBlocks_mulVec, Sum.elim_comp_inl, Sum.elim_comp_inr,
    sumElim_dotProduct_sumElim, zero_dotProduct, zero_add, Matrix.mulVec_zero,
    Matrix.smul_mulVec, dotProduct_smul, smul_eq_mul] at h
  by_contra hneg
  have hle : κ ⬝ᵥ L *ᵥ κ ≤ 0 := not_lt.mp hneg
  have := mul_nonpos_of_nonneg_of_nonpos (sq_nonneg ε) hle
  linarith

/-- If the block matrix is positive definite, `L` is invertible. -/
theorem fibre_block_isUnit_det {c k : Type*} [Finite c] [Fintype k] [DecidableEq k]
    (A : Matrix c c ℝ) (C : Matrix k c ℝ) (L : Matrix k k ℝ) (ε : ℝ)
    (hM : (fromBlocks A (ε • Cᵀ) (ε • C) (ε ^ 2 • L)).PosDef) : IsUnit L.det := by
  rw [← Matrix.isUnit_iff_isUnit_det, ← Matrix.mulVec_injective_iff_isUnit]
  intro x y hxy
  by_contra hne
  have hpos := fibre_block_pos A C L ε hM (sub_ne_zero.mpr hne)
  rw [Matrix.mulVec_sub, hxy, sub_self, dotProduct_zero] at hpos
  exact lt_irrefl _ hpos

/-- If the block matrix is positive definite, the form of `L⁻¹` is nonnegative and vanishes only
at zero. -/
theorem fibre_block_inv_form {c k : Type*} [Finite c] [Fintype k] [DecidableEq k]
    (A : Matrix c c ℝ) (C : Matrix k c ℝ) (L : Matrix k k ℝ) (ε : ℝ)
    (hM : (fromBlocks A (ε • Cᵀ) (ε • C) (ε ^ 2 • L)).PosDef) (v : k → ℝ) :
    0 ≤ v ⬝ᵥ L⁻¹ *ᵥ v ∧ (v ⬝ᵥ L⁻¹ *ᵥ v = 0 ↔ v = 0) := by
  have hLdet := fibre_block_isUnit_det A C L ε hM
  have hv : L *ᵥ (L⁻¹ *ᵥ v) = v := by
    rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _ hLdet, Matrix.one_mulVec]
  have hq : v ⬝ᵥ L⁻¹ *ᵥ v = (L⁻¹ *ᵥ v) ⬝ᵥ L *ᵥ (L⁻¹ *ᵥ v) := by
    rw [hv, dotProduct_comm]
  by_cases hw : L⁻¹ *ᵥ v = 0
  · have hv0 : v = 0 := by
      rw [← hv, hw, Matrix.mulVec_zero]
    refine ⟨by rw [hw, dotProduct_zero], fun _ => hv0, fun _ => by rw [hw, dotProduct_zero]⟩
  · have hpos := fibre_block_pos A C L ε hM hw
    rw [← hq] at hpos
    refine ⟨hpos.le, fun h0 => absurd h0 hpos.ne', fun hv0 => absurd ?_ hw⟩
    rw [hv0, Matrix.mulVec_zero]

/-- The reduced block exceeds the base form by the form of `L⁻¹` at `C u`. No hypothesis. -/
theorem base_form_gap {c k : Type*} [Fintype c] [Fintype k] [DecidableEq k]
    (A : Matrix c c ℝ) (C : Matrix k c ℝ) (L : Matrix k k ℝ) (u : c → ℝ) :
    u ⬝ᵥ A *ᵥ u - u ⬝ᵥ (A - Cᵀ * L⁻¹ * C) *ᵥ u = (C *ᵥ u) ⬝ᵥ L⁻¹ *ᵥ (C *ᵥ u) := by
  rw [Matrix.sub_mulVec, dotProduct_sub, sub_sub_cancel, ← Matrix.mulVec_mulVec,
    ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec, Matrix.vecMul_transpose]

/-- **6. The base form is no larger than the reduced block.** With the block matrix positive
definite: `u (A − Cᵀ L⁻¹ C) uᵀ ≤ u A uᵀ`. -/
theorem base_form_le {c k : Type*} [Fintype c] [Fintype k] [DecidableEq k]
    (A : Matrix c c ℝ) (C : Matrix k c ℝ) (L : Matrix k k ℝ) (ε : ℝ)
    (hM : (fromBlocks A (ε • Cᵀ) (ε • C) (ε ^ 2 • L)).PosDef) (u : c → ℝ) :
    u ⬝ᵥ (A - Cᵀ * L⁻¹ * C) *ᵥ u ≤ u ⬝ᵥ A *ᵥ u := by
  have h := (fibre_block_inv_form A C L ε hM (C *ᵥ u)).1
  rw [← base_form_gap A C L u] at h
  linarith

/-- **6, the case of equality.** With the block matrix positive definite, the two forms agree at
`u` iff `C u = 0`. -/
theorem base_form_eq_iff {c k : Type*} [Fintype c] [Fintype k] [DecidableEq k]
    (A : Matrix c c ℝ) (C : Matrix k c ℝ) (L : Matrix k k ℝ) (ε : ℝ)
    (hM : (fromBlocks A (ε • Cᵀ) (ε • C) (ε ^ 2 • L)).PosDef) (u : c → ℝ) :
    u ⬝ᵥ (A - Cᵀ * L⁻¹ * C) *ᵥ u = u ⬝ᵥ A *ᵥ u ↔ C *ᵥ u = 0 := by
  rw [← (fibre_block_inv_form A C L ε hM (C *ᵥ u)).2, ← base_form_gap A C L u]
  constructor
  · intro h
    rw [h, sub_self]
  · intro h
    linarith

/-! ### 7. The cost of a map of the parameter space -/

/-- **The one definition of this file.** The cost of a map `φ` of the parameter space `Θ`, for a
model `Ψ : Θ → P` with values in a space with an extended pseudo-distance: the supremum over `θ` of
the distance from `Ψ θ` to `Ψ (φ θ)`. It is an extended nonnegative real and may be `∞`. -/
noncomputable def cost {Θ P : Type*} [PseudoEMetricSpace P] (Ψ : Θ → P) (φ : Θ → Θ) : ℝ≥0∞ :=
  ⨆ θ, edist (Ψ θ) (Ψ (φ θ))

/-- Each displacement is at most the cost. -/
theorem edist_le_cost {Θ P : Type*} [PseudoEMetricSpace P] (Ψ : Θ → P) (φ : Θ → Θ) (θ : Θ) :
    edist (Ψ θ) (Ψ (φ θ)) ≤ cost Ψ φ :=
  le_iSup (fun θ => edist (Ψ θ) (Ψ (φ θ))) θ

/-- **7.** The cost is zero iff every displacement is zero. -/
theorem cost_eq_zero_iff {Θ P : Type*} [PseudoEMetricSpace P] (Ψ : Θ → P) (φ : Θ → Θ) :
    cost Ψ φ = 0 ↔ ∀ θ, edist (Ψ θ) (Ψ (φ θ)) = 0 :=
  ENNReal.iSup_eq_zero

/-- **7.** The identity costs nothing. -/
theorem cost_id {Θ P : Type*} [PseudoEMetricSpace P] (Ψ : Θ → P) : cost Ψ id = 0 := by
  rw [cost_eq_zero_iff]
  intro θ
  exact edist_self _

/-- **7.** The cost of a composite is at most the sum of the costs. -/
theorem cost_comp_le {Θ P : Type*} [PseudoEMetricSpace P] (Ψ : Θ → P) (φ ψ : Θ → Θ) :
    cost Ψ (φ ∘ ψ) ≤ cost Ψ ψ + cost Ψ φ := by
  refine iSup_le fun θ => ?_
  calc edist (Ψ θ) (Ψ ((φ ∘ ψ) θ))
      ≤ edist (Ψ θ) (Ψ (ψ θ)) + edist (Ψ (ψ θ)) (Ψ (φ (ψ θ))) := edist_triangle _ _ _
    _ ≤ cost Ψ ψ + cost Ψ φ := add_le_add (edist_le_cost Ψ ψ θ) (edist_le_cost Ψ φ (ψ θ))

/-- **7.** A bijection and its inverse cost the same. -/
theorem cost_symm {Θ P : Type*} [PseudoEMetricSpace P] (Ψ : Θ → P) (e : Θ ≃ Θ) :
    cost Ψ e.symm = cost Ψ e := by
  apply le_antisymm
  · refine iSup_le fun θ => ?_
    have h := edist_le_cost Ψ e (e.symm θ)
    rwa [e.apply_symm_apply, edist_comm] at h
  · refine iSup_le fun θ => ?_
    have h := edist_le_cost Ψ e.symm (e θ)
    rwa [e.symm_apply_apply, edist_comm] at h

/-- **7, the exact case.** If the model factors through `ρ` and `φ` preserves each fibre of `ρ`,
the cost of `φ` is zero. -/
theorem cost_eq_zero_of_fibre_preserving {Θ P B : Type*} [PseudoEMetricSpace P]
    (Λ : B → P) (ρ : Θ → B) (φ : Θ → Θ) (hφ : ∀ θ, ρ (φ θ) = ρ θ) :
    cost (Λ ∘ ρ) φ = 0 := by
  rw [cost_eq_zero_iff]
  intro θ
  rw [Function.comp_apply, Function.comp_apply, hφ θ, edist_self]

end LeakGeometry

/-! ### Receipts: every name resolves (the compile log shows these lines), and the axioms -/

-- For printing only: the `#check` lines below then show `ᵀ`, `*ᵥ`, `ℝ≥0∞` as the statements do.
open Matrix
open scoped ENNReal

#check @LeakGeometry.mulVec_horizontal_lift
#check @LeakGeometry.horizontal_iff
#check @LeakGeometry.base_form
#check @LeakGeometry.base_form_needs_eps_ne_zero
#check @LeakGeometry.upper_shear_mul_upper_shear_neg
#check @LeakGeometry.gram_block_factorisation_base
#check @LeakGeometry.cond_sq_split_base_general
#check @LeakGeometry.cond_sq_split_base
#check @LeakGeometry.cond_sq_basic
#check @LeakGeometry.two_splits_agree
#check @LeakGeometry.fibre_block_pos
#check @LeakGeometry.fibre_block_isUnit_det
#check @LeakGeometry.fibre_block_inv_form
#check @LeakGeometry.base_form_gap
#check @LeakGeometry.base_form_le
#check @LeakGeometry.base_form_eq_iff
#check @LeakGeometry.cost
#check @LeakGeometry.edist_le_cost
#check @LeakGeometry.cost_eq_zero_iff
#check @LeakGeometry.cost_id
#check @LeakGeometry.cost_comp_le
#check @LeakGeometry.cost_symm
#check @LeakGeometry.cost_eq_zero_of_fibre_preserving

/-- info: 'LeakGeometry.mulVec_horizontal_lift' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LeakGeometry.mulVec_horizontal_lift

/-- info: 'LeakGeometry.horizontal_iff' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LeakGeometry.horizontal_iff

/-- info: 'LeakGeometry.base_form' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LeakGeometry.base_form

/-- info: 'LeakGeometry.base_form_needs_eps_ne_zero' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LeakGeometry.base_form_needs_eps_ne_zero

/-- info: 'LeakGeometry.upper_shear_mul_upper_shear_neg' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LeakGeometry.upper_shear_mul_upper_shear_neg

/-- info: 'LeakGeometry.gram_block_factorisation_base' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LeakGeometry.gram_block_factorisation_base

/-- info: 'LeakGeometry.cond_sq_split_base_general' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LeakGeometry.cond_sq_split_base_general

/-- info: 'LeakGeometry.cond_sq_split_base' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LeakGeometry.cond_sq_split_base

/-- info: 'LeakGeometry.cond_sq_basic' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LeakGeometry.cond_sq_basic

/-- info: 'LeakGeometry.two_splits_agree' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LeakGeometry.two_splits_agree

/-- info: 'LeakGeometry.fibre_block_pos' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LeakGeometry.fibre_block_pos

/-- info: 'LeakGeometry.fibre_block_isUnit_det' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LeakGeometry.fibre_block_isUnit_det

/-- info: 'LeakGeometry.fibre_block_inv_form' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LeakGeometry.fibre_block_inv_form

/-- info: 'LeakGeometry.base_form_gap' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LeakGeometry.base_form_gap

/-- info: 'LeakGeometry.base_form_le' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LeakGeometry.base_form_le

/-- info: 'LeakGeometry.base_form_eq_iff' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LeakGeometry.base_form_eq_iff

/-- info: 'LeakGeometry.cost' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LeakGeometry.cost

/-- info: 'LeakGeometry.edist_le_cost' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LeakGeometry.edist_le_cost

/-- info: 'LeakGeometry.cost_eq_zero_iff' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LeakGeometry.cost_eq_zero_iff

/-- info: 'LeakGeometry.cost_id' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LeakGeometry.cost_id

/-- info: 'LeakGeometry.cost_comp_le' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LeakGeometry.cost_comp_le

/-- info: 'LeakGeometry.cost_symm' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LeakGeometry.cost_symm

/-- info: 'LeakGeometry.cost_eq_zero_of_fibre_preserving' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LeakGeometry.cost_eq_zero_of_fibre_preserving
