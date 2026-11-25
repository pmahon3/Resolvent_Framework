/-
Statement audit of the Lean receipts cited by
`~/Research/Statistics/identification-through-reduction/paper/core.tex`.
Protocol: `notes/programme/WORKFLOW.md` § Lean as verification. Registered and scored in that note's
`README.md` (2026-11-25).

Nothing here proves a new result. Every item tests a STATEMENT:
  * a witness that a theorem's hypotheses can hold together (it is not vacuous);
  * for a hypothesis, either a proved counterexample to the statement without it, or a proof that
    the statement survives without it and why;
  * an instance stated through Mathlib's own objects (matrix inverse, limit, integral), proved to
    agree with the hand-written form;
  * the axioms each cited theorem depends on, as a failing test.

The printed text of the 26 statements and of the project definitions under them is pinned in
`StatementPinsReductionNote.lean`.

A passing file does NOT show that a statement says what the paper's sentence says. That is read by
hand from the cards in the note's `notes/STATEMENT_AUDIT_2026-11-25.md`.
-/
import QuerySystem.IdentifiedAlgebra
import QuerySystem.ReductionExamples
import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Tactic.FunProp
import Mathlib.MeasureTheory.Integral.Bochner.Basic

open MeasureTheory Real

namespace StatementAudit

/-! ## Every cited name must resolve

`core.tex` cites 26 Lean names. These 21 resolved as first cited. -/

#check @IdentifiedAlgebra.identifiedOn_iff_factorsOn
#check @IdentifiedAlgebra.identified_iff_inIdentifiedAlgebra
#check @ReductionExamples.averaged_drift_hasDerivAt
#check @ReductionExamples.comp_eq_zero_iff_range
#check @ReductionExamples.conditional_mean_of_recorded
#check @ReductionExamples.const_on_fibre_iff_fderiv_comp_zero
#check @ReductionExamples.effective_potential_hasDerivAt
#check @ReductionExamples.exampleC_response_x
#check @ReductionExamples.exampleC_scaling_invariants
#check @ReductionExamples.landau_conditional_mean
#check @ReductionExamples.landau_marginal
#check @ReductionExamples.response_decomposition
#check @ReductionExamples.response_sq_le_var_mul_info
#check @ReductionExamples.reversible_inverse
#check @ReductionExamples.tilt_integral_hasDerivAt
#check @exampleB_hidden_rescaling
#check @exampleC_fast_sector_points
#check @leaky_condition_number_limit
#check @local_mean_velocity_matrix
#check @response_split
#check @response_split_noinv

/-! The other five were cited with the prefix `ReductionExamples.` until 2026-11-25. They are declared
after `end ReductionExamples`, so they exist only without it; with the prefix, `#check` fails.
`core.tex` now cites them as below. -/

#check @drift_deriv_gamma_noise
#check @exampleA_hidden_rescaling
#check @exampleA_leaky_effect
#check @integrated_autocov_symmetric_part
#check @leaky_condition_number

/-! ## `IdentifiedAlgebra.identified_iff_inIdentifiedAlgebra` (Proposition 2, global part) -/

section Identified
open IdentifiedAlgebra

/-- The definition is not trivially true or trivially false. In the small case `ρ(a, b) = a b`,
record law = reduced coefficient: the product is identified. -/
example : Identified (fun θ : ℝ × ℝ => θ.1 * θ.2) id (fun θ : ℝ × ℝ => θ.1 * θ.2) :=
  fun _ _ h => h

/-- ...and the first factor alone is not: `(1, 2)` and `(2, 1)` give the same record. -/
example : ¬ Identified (fun θ : ℝ × ℝ => θ.1 * θ.2) id (fun θ : ℝ × ℝ => θ.1) := by
  intro h
  have h12 : ObsEquiv (fun θ : ℝ × ℝ => θ.1 * θ.2) id ((1 : ℝ), (2 : ℝ)) ((2 : ℝ), (1 : ℝ)) := by
    show id ((1 : ℝ) * 2) = id ((2 : ℝ) * 1)
    norm_num
  have := h _ _ h12
  norm_num at this

/-- The hypotheses can hold together, and the theorem then gives the factorisation. -/
example : InIdentifiedAlgebra (fun θ : ℝ × ℝ => θ.1 * θ.2) (fun θ : ℝ × ℝ => θ.1 * θ.2) :=
  (identified_iff_inIdentifiedAlgebra _ id Function.injective_id _).mp (fun _ _ h => h)

/-- Without injectivity of `Λ` the equivalence is false: with `Λ` constant, `g = id` factors
through `ρ = id` and is not identified. So `hΛ` does work in the statement. -/
example : ¬ (Identified (id : Bool → Bool) (fun _ : Bool => ()) (id : Bool → Bool)
    ↔ InIdentifiedAlgebra (id : Bool → Bool) (id : Bool → Bool)) := by
  intro h
  have hid := h.mpr ⟨id, rfl⟩
  have hobs : ObsEquiv (id : Bool → Bool) (fun _ : Bool => ()) true false := rfl
  exact absurd (hid true false hobs) (by decide)

/-- Without `Nonempty G` the equivalence is false: no parameters and no target values, one reduced
coefficient. The paper's Proposition leaves this assumption unstated. -/
example : ¬ (Identified (Empty.elim : Empty → Unit) (id : Unit → Unit) (Empty.elim : Empty → Empty)
    ↔ InIdentifiedAlgebra (Empty.elim : Empty → Unit) (Empty.elim : Empty → Empty)) := by
  intro h
  have hid : Identified (Empty.elim : Empty → Unit) (id : Unit → Unit) (Empty.elim : Empty → Empty) :=
    fun θ => θ.elim
  obtain ⟨g', _⟩ := h.mp hid
  exact (g' ()).elim

end Identified

/-! ## `ReductionExamples.conditional_mean_of_recorded` -/

/-- Totalised integral: the hypothesis `∫ f ≠ 0` already forces `f` to be integrable, because the
integral of a non-integrable function is `0` in Mathlib. -/
example (f : ℝ → ℝ) (hf : ∫ y, f y ≠ 0) : Integrable f := by
  by_contra h
  exact hf (integral_undef h)

/-- Without `∫ f ≠ 0` the statement is false: `f = 0`, `c = 1` gives `0 / 0 = 0 ≠ 1`. -/
example : ¬ ((∫ _ : ℝ, (1 : ℝ) * (0 : ℝ)) / (∫ _ : ℝ, (0 : ℝ)) = 1) := by
  simp

/-! ## `ReductionExamples.const_on_fibre_iff_fderiv_comp_zero` -/

/-- The hypotheses can hold together (the whole line, the identity curve, a constant target). -/
example : ∀ x ∈ (Set.univ : Set ℝ),
    (fderiv ℝ (fun _ : ℝ => (1 : ℝ)) (id x)).comp (fderiv ℝ (id : ℝ → ℝ) x) = 0 :=
  (ReductionExamples.const_on_fibre_iff_fderiv_comp_zero Set.univ isOpen_univ isPreconnected_univ
    id (fun _ _ => differentiableAt_id) _ (fun _ _ => differentiableAt_const _)).mp
    (fun _ _ _ _ => rfl)

/-! ## `ReductionExamples.averaged_drift_hasDerivAt` -/

/-- The statement divides by `∫ exp (-β U)`. No hypothesis says it is non-zero; it follows from
integrability, since the integrand is positive. -/
example (β : ℝ) (U : ℝ → ℝ) (hint : Integrable (fun y => exp (-β * U y))) :
    0 < ∫ y, exp (-β * U y) :=
  integral_exp_pos hint

/-! ## `leaky_condition_number` and `leaky_condition_number_limit` -/

section Leaky
open Matrix

/-- The hand-expanded quadratic form in `leaky_condition_number` is `gᵀ I⁻¹ g` for the 2×2
information matrix with a stiff entry `m`, a cross entry `ε c` and a leak entry `ε² a`. -/
example (m a c g₁ g₂ ε : ℝ) (hε : ε ≠ 0) (hd : m * a - c ^ 2 ≠ 0) :
    ![g₁, g₂] ⬝ᵥ ((!![m, ε * c; ε * c, ε ^ 2 * a])⁻¹ *ᵥ ![g₁, g₂])
      = (g₁ ^ 2 * (ε ^ 2 * a) - 2 * g₁ * g₂ * (ε * c) + g₂ ^ 2 * m)
          / (m * (ε ^ 2 * a) - (ε * c) ^ 2) := by
  have hne : m * (ε ^ 2 * a) - (ε * c) ^ 2 ≠ 0 := by
    have h : m * (ε ^ 2 * a) - (ε * c) ^ 2 = ε ^ 2 * (m * a - c ^ 2) := by ring
    rw [h]
    exact mul_ne_zero (pow_ne_zero 2 hε) hd
  rw [Matrix.inv_def, Matrix.det_fin_two_of, Ring.inverse_eq_inv', Matrix.adjugate_fin_two_of]
  simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]
  field_simp
  ring

/-- Without `hε` the statement is false: at `ε = 0` the left side is `0` (division by zero) and the
right side is not. -/
example : ¬ ((0 : ℝ) ^ 2 * (((0 : ℝ) ^ 2 * ((0 : ℝ) ^ 2 * 1) - 2 * 0 * 1 * (0 * 0) + (1 : ℝ) ^ 2 * 1)
      / (1 * ((0 : ℝ) ^ 2 * 1) - (0 * 0) ^ 2))
    = ((0 : ℝ) ^ 2 * 0 ^ 2 * 1 - 2 * 0 * 1 * 0 * 0 + 1 ^ 2 * 1) / (1 * 1 - 0 ^ 2)) := by
  norm_num

/-- Without `hd` the statement survives, but only because both sides divide by zero and are `0`.
The hypothesis is the informal "the information matrix is non-singular" and should stay. -/
example (m a c g₁ g₂ ε : ℝ) (hd : m * a - c ^ 2 = 0) :
    ε ^ 2 * ((g₁ ^ 2 * (ε ^ 2 * a) - 2 * g₁ * g₂ * (ε * c) + g₂ ^ 2 * m)
        / (m * (ε ^ 2 * a) - (ε * c) ^ 2))
      = (g₁ ^ 2 * ε ^ 2 * a - 2 * g₁ * g₂ * ε * c + g₂ ^ 2 * m) / (m * a - c ^ 2) := by
  have h : m * (ε ^ 2 * a) - (ε * c) ^ 2 = ε ^ 2 * (m * a - c ^ 2) := by ring
  rw [h, hd]
  simp

/-- `leaky_condition_number_limit` also survives without `hd`, for the same reason: with
`m a − c² = 0` and `m ≠ 0` both sides divide by zero. -/
example (m a c g₁ g₂ : ℝ) (hm : m ≠ 0) (hd : m * a - c ^ 2 = 0) :
    (g₁ ^ 2 * (0 : ℝ) ^ 2 * a - 2 * g₁ * g₂ * 0 * c + g₂ ^ 2 * m) / (m * a - c ^ 2)
      = g₂ ^ 2 / (a - c ^ 2 / m) := by
  have h : a - c ^ 2 / m = 0 := by
    field_simp
    linarith
  rw [hd, h]
  simp

/-- `leaky_condition_number_limit` without `hm` is false (`m = 0`, `a = c = g₂ = 1`). -/
example : ¬ (((0 : ℝ) ^ 2 * (0 : ℝ) ^ 2 * 1 - 2 * 0 * 1 * 0 * 1 + (1 : ℝ) ^ 2 * 0) / (0 * 1 - (1 : ℝ) ^ 2)
    = (1 : ℝ) ^ 2 / (1 - (1 : ℝ) ^ 2 / 0)) := by
  norm_num

open Filter Topology in
/-- **Companion to `leaky_condition_number_limit`.** That theorem evaluates a formula at `ε = 0`.
This one is the limit: as `ε → 0` through non-zero values, `ε²` times the information bound tends
to `g₂² / (a − c²/m)`. -/
theorem leaky_condition_number_tendsto (m a c g₁ g₂ : ℝ) (hm : m ≠ 0) (hd : m * a - c ^ 2 ≠ 0) :
    Tendsto
      (fun ε : ℝ => ε ^ 2 * ((g₁ ^ 2 * (ε ^ 2 * a) - 2 * g₁ * g₂ * (ε * c) + g₂ ^ 2 * m)
        / (m * (ε ^ 2 * a) - (ε * c) ^ 2)))
      (𝓝[≠] 0) (𝓝 (g₂ ^ 2 / (a - c ^ 2 / m))) := by
  have hcont : Continuous
      (fun ε : ℝ => (g₁ ^ 2 * ε ^ 2 * a - 2 * g₁ * g₂ * ε * c + g₂ ^ 2 * m) / (m * a - c ^ 2)) := by
    fun_prop
  have h0 : Tendsto
      (fun ε : ℝ => (g₁ ^ 2 * ε ^ 2 * a - 2 * g₁ * g₂ * ε * c + g₂ ^ 2 * m) / (m * a - c ^ 2))
      (𝓝[≠] 0) (𝓝 (g₂ ^ 2 / (a - c ^ 2 / m))) := by
    rw [← leaky_condition_number_limit m a c g₁ g₂ hm hd]
    exact (hcont.tendsto 0).mono_left nhdsWithin_le_nhds
  refine h0.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with ε hε
  exact (leaky_condition_number m a c g₁ g₂ ε hε hd).symm

/-- The limit must be punctured: at `ε = 0` itself the left side is `0`, by division by zero. -/
example (m a c g₁ g₂ : ℝ) :
    (fun ε : ℝ => ε ^ 2 * ((g₁ ^ 2 * (ε ^ 2 * a) - 2 * g₁ * g₂ * (ε * c) + g₂ ^ 2 * m)
      / (m * (ε ^ 2 * a) - (ε * c) ^ 2))) 0 = 0 := by
  simp

end Leaky

/-! ## Axioms, as a failing test -/

/-! Each block fails to compile if the axioms change (for example if a `sorry` or a project axiom
enters a dependency). -/

/-- info: 'IdentifiedAlgebra.identified_iff_inIdentifiedAlgebra' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms IdentifiedAlgebra.identified_iff_inIdentifiedAlgebra

/-- info: 'IdentifiedAlgebra.identifiedOn_iff_factorsOn' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms IdentifiedAlgebra.identifiedOn_iff_factorsOn

/-- info: 'ReductionExamples.const_on_fibre_iff_fderiv_comp_zero' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms ReductionExamples.const_on_fibre_iff_fderiv_comp_zero

/-- info: 'ReductionExamples.conditional_mean_of_recorded' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms ReductionExamples.conditional_mean_of_recorded

/-- info: 'ReductionExamples.averaged_drift_hasDerivAt' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms ReductionExamples.averaged_drift_hasDerivAt

/-- info: 'leaky_condition_number' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms leaky_condition_number

/-- info: 'leaky_condition_number_limit' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms leaky_condition_number_limit

/-- info: 'StatementAudit.leaky_condition_number_tendsto' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms StatementAudit.leaky_condition_number_tendsto

end StatementAudit
