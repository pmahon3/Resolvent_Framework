/-
Pins for the statement audit of the identification note (`paper/core.tex` of
`~/Research/Statistics/identification-through-reduction`). Protocol: `notes/programme/WORKFLOW.md`
§ Lean as verification.

Generated, not written by hand: each block is the text Lean prints for the command under it, with the
project's own build options (`lakefile.toml`; printing differs without them, e.g. `=>` for `↦`). The build
fails if a cited statement, a project definition under one, or the list of such definitions changes.
A failure means the cards built from this text are stale and the read of them is void until redone.

This file opens no namespaces, so names print in full. It proves nothing.
-/
import QuerySystem.IdentifiedAlgebra
import QuerySystem.ReductionExamples
import QuerySystem.StatementClosure

/-! ## The project definitions under each of the 26 cited statements -/

/--
info: IdentifiedAlgebra.identifiedOn_iff_factorsOn: [IdentifiedAlgebra.FactorsOn,
 IdentifiedAlgebra.IdentifiedOn,
 IdentifiedAlgebra.ObsEquivFamily]
-/
#guard_msgs in
#statement_closure IdentifiedAlgebra.identifiedOn_iff_factorsOn

/--
info: IdentifiedAlgebra.identified_iff_inIdentifiedAlgebra: [IdentifiedAlgebra.Identified,
 IdentifiedAlgebra.InIdentifiedAlgebra,
 IdentifiedAlgebra.ObsEquiv]
-/
#guard_msgs in
#statement_closure IdentifiedAlgebra.identified_iff_inIdentifiedAlgebra

/--
info: ReductionExamples.averaged_drift_hasDerivAt: []
-/
#guard_msgs in
#statement_closure ReductionExamples.averaged_drift_hasDerivAt

/--
info: ReductionExamples.comp_eq_zero_iff_range: []
-/
#guard_msgs in
#statement_closure ReductionExamples.comp_eq_zero_iff_range

/--
info: ReductionExamples.conditional_mean_of_recorded: []
-/
#guard_msgs in
#statement_closure ReductionExamples.conditional_mean_of_recorded

/--
info: ReductionExamples.const_on_fibre_iff_fderiv_comp_zero: []
-/
#guard_msgs in
#statement_closure ReductionExamples.const_on_fibre_iff_fderiv_comp_zero

/--
info: ReductionExamples.effective_potential_hasDerivAt: []
-/
#guard_msgs in
#statement_closure ReductionExamples.effective_potential_hasDerivAt

/--
info: ReductionExamples.exampleC_response_x: [ReductionExamples.Adrift]
-/
#guard_msgs in
#statement_closure ReductionExamples.exampleC_response_x

/--
info: ReductionExamples.exampleC_scaling_invariants: []
-/
#guard_msgs in
#statement_closure ReductionExamples.exampleC_scaling_invariants

/--
info: ReductionExamples.landau_conditional_mean: []
-/
#guard_msgs in
#statement_closure ReductionExamples.landau_conditional_mean

/--
info: ReductionExamples.landau_marginal: [ReductionExamples.F]
-/
#guard_msgs in
#statement_closure ReductionExamples.landau_marginal

/--
info: ReductionExamples.response_decomposition: []
-/
#guard_msgs in
#statement_closure ReductionExamples.response_decomposition

/--
info: ReductionExamples.response_sq_le_var_mul_info: []
-/
#guard_msgs in
#statement_closure ReductionExamples.response_sq_le_var_mul_info

/--
info: ReductionExamples.reversible_inverse: []
-/
#guard_msgs in
#statement_closure ReductionExamples.reversible_inverse

/--
info: ReductionExamples.tilt_integral_hasDerivAt: []
-/
#guard_msgs in
#statement_closure ReductionExamples.tilt_integral_hasDerivAt

/--
info: exampleB_hidden_rescaling: []
-/
#guard_msgs in
#statement_closure exampleB_hidden_rescaling

/--
info: exampleC_fast_sector_points: []
-/
#guard_msgs in
#statement_closure exampleC_fast_sector_points

/--
info: leaky_condition_number_limit: []
-/
#guard_msgs in
#statement_closure leaky_condition_number_limit

/--
info: local_mean_velocity_matrix: []
-/
#guard_msgs in
#statement_closure local_mean_velocity_matrix

/--
info: response_split: []
-/
#guard_msgs in
#statement_closure response_split

/--
info: response_split_noinv: []
-/
#guard_msgs in
#statement_closure response_split_noinv

/--
info: drift_deriv_gamma_noise: []
-/
#guard_msgs in
#statement_closure drift_deriv_gamma_noise

/--
info: exampleA_hidden_rescaling: []
-/
#guard_msgs in
#statement_closure exampleA_hidden_rescaling

/--
info: exampleA_leaky_effect: []
-/
#guard_msgs in
#statement_closure exampleA_leaky_effect

/--
info: integrated_autocov_symmetric_part: []
-/
#guard_msgs in
#statement_closure integrated_autocov_symmetric_part

/--
info: leaky_condition_number: []
-/
#guard_msgs in
#statement_closure leaky_condition_number

/-! ## Those definitions, as Lean prints them -/

/--
info: def IdentifiedAlgebra.ObsEquiv.{u_1, u_2, u_3} : {Θ : Type u_1} →
  {C : Type u_2} → {P : Type u_3} → (Θ → C) → (C → P) → Θ → Θ → Prop :=
fun {Θ} {C} {P} ρ Λ θ θ' ↦ Λ (ρ θ) = Λ (ρ θ')
-/
#guard_msgs in
#print IdentifiedAlgebra.ObsEquiv

/--
info: def IdentifiedAlgebra.Identified.{u_1, u_2, u_3, u_4} : {Θ : Type u_1} →
  {C : Type u_2} → {P : Type u_3} → {G : Type u_4} → (Θ → C) → (C → P) → (Θ → G) → Prop :=
fun {Θ} {C} {P} {G} ρ Λ g ↦ ∀ (θ θ' : Θ), IdentifiedAlgebra.ObsEquiv ρ Λ θ θ' → g θ = g θ'
-/
#guard_msgs in
#print IdentifiedAlgebra.Identified

/--
info: def IdentifiedAlgebra.InIdentifiedAlgebra.{u_1, u_2, u_4} : {Θ : Type u_1} →
  {C : Type u_2} → {G : Type u_4} → (Θ → C) → (Θ → G) → Prop :=
fun {Θ} {C} {G} ρ g ↦ ∃ g', g = g' ∘ ρ
-/
#guard_msgs in
#print IdentifiedAlgebra.InIdentifiedAlgebra

/--
info: def IdentifiedAlgebra.ObsEquivFamily.{u_1, u_5, u_6, u_7} : {Θ : Type u_1} →
  {K : Type u_5} →
    {Cf : K → Type u_6} → {Pf : K → Type u_7} → ((k : K) → Θ → Cf k) → ((k : K) → Cf k → Pf k) → Θ → Θ → Prop :=
fun {Θ} {K} {Cf} {Pf} ρ Λ θ θ' ↦ ∀ (k : K), Λ k (ρ k θ) = Λ k (ρ k θ')
-/
#guard_msgs in
#print IdentifiedAlgebra.ObsEquivFamily

/--
info: def IdentifiedAlgebra.IdentifiedOn.{u_1, u_4, u_5, u_6, u_7} : {Θ : Type u_1} →
  {G : Type u_4} →
    {K : Type u_5} →
      {Cf : K → Type u_6} →
        {Pf : K → Type u_7} → Set Θ → ((k : K) → Θ → Cf k) → ((k : K) → Cf k → Pf k) → (Θ → G) → Prop :=
fun {Θ} {G} {K} {Cf} {Pf} A ρ Λ g ↦ ∀ θ ∈ A, ∀ θ' ∈ A, IdentifiedAlgebra.ObsEquivFamily ρ Λ θ θ' → g θ = g θ'
-/
#guard_msgs in
#print IdentifiedAlgebra.IdentifiedOn

/--
info: def IdentifiedAlgebra.FactorsOn.{u_1, u_4, u_5, u_6} : {Θ : Type u_1} →
  {G : Type u_4} → {K : Type u_5} → {Cf : K → Type u_6} → Set Θ → ((k : K) → Θ → Cf k) → (Θ → G) → Prop :=
fun {Θ} {G} {K} {Cf} A ρ g ↦ ∃ g', ∀ θ ∈ A, g θ = g' fun k ↦ ρ k θ
-/
#guard_msgs in
#print IdentifiedAlgebra.FactorsOn

/--
info: def ReductionExamples.F : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ → ℝ → ℝ :=
fun a b c k h m y ↦ a / 2 * m ^ 2 + b / 4 * m ^ 4 + k / 2 * (y - c * m ^ 2) ^ 2 - h * y
-/
#guard_msgs in
#print ReductionExamples.F

/--
info: def ReductionExamples.Adrift : ℝ → ℝ → ℝ → ℝ → Matrix (Fin 2) (Fin 2) ℝ :=
fun α δ κ κ' ↦ !![α, κ; κ', δ]
-/
#guard_msgs in
#print ReductionExamples.Adrift

/-! ## The 26 cited statements, as Lean prints them -/

/--
info: @IdentifiedAlgebra.identifiedOn_iff_factorsOn : ∀ {Θ : Type u_1} {G : Type u_2} {K : Type u_3} {Cf : K → Type u_4}
  {Pf : K → Type u_5} [Nonempty G] (A : Set Θ) (ρ : (k : K) → Θ → Cf k) (Λ : (k : K) → Cf k → Pf k),
  (∀ (k : K), Function.Injective (Λ k)) →
    ∀ (g : Θ → G), IdentifiedAlgebra.IdentifiedOn A ρ Λ g ↔ IdentifiedAlgebra.FactorsOn A ρ g
-/
#guard_msgs in
#check @IdentifiedAlgebra.identifiedOn_iff_factorsOn

/--
info: @IdentifiedAlgebra.identified_iff_inIdentifiedAlgebra : ∀ {Θ : Type u_1} {C : Type u_2} {P : Type u_3} {G : Type u_4}
  [Nonempty G] (ρ : Θ → C) (Λ : C → P),
  Function.Injective Λ → ∀ (g : Θ → G), IdentifiedAlgebra.Identified ρ Λ g ↔ IdentifiedAlgebra.InIdentifiedAlgebra ρ g
-/
#guard_msgs in
#check @IdentifiedAlgebra.identified_iff_inIdentifiedAlgebra

/--
info: ReductionExamples.averaged_drift_hasDerivAt : ∀ (β : ℝ),
  0 < β →
    ∀ (U V F : ℝ → ℝ),
      Measurable U →
        Measurable V →
          Measurable F →
            ∀ (ε : ℝ),
              0 < ε →
                MeasureTheory.Integrable (fun y ↦ Real.exp (-β * U y)) MeasureTheory.volume →
                  MeasureTheory.Integrable (fun y ↦ F y * Real.exp (-β * U y)) MeasureTheory.volume →
                    MeasureTheory.Integrable (fun y ↦ β * |V y| * Real.exp (-β * U y) * Real.exp (β * ε * |V y|))
                        MeasureTheory.volume →
                      MeasureTheory.Integrable
                          (fun y ↦ |F y| * (β * |V y| * Real.exp (-β * U y) * Real.exp (β * ε * |V y|)))
                          MeasureTheory.volume →
                        HasDerivAt
                          (fun h ↦
                            (∫ (y : ℝ), F y * Real.exp (-β * (U y - h * V y))) /
                              ∫ (y : ℝ), Real.exp (-β * (U y - h * V y)))
                          (β *
                            (((∫ (y : ℝ), F y * V y * Real.exp (-β * U y)) / ∫ (y : ℝ), Real.exp (-β * U y)) -
                              ((∫ (y : ℝ), F y * Real.exp (-β * U y)) / ∫ (y : ℝ), Real.exp (-β * U y)) *
                                ((∫ (y : ℝ), V y * Real.exp (-β * U y)) / ∫ (y : ℝ), Real.exp (-β * U y))))
                          0
-/
#guard_msgs in
#check @ReductionExamples.averaged_drift_hasDerivAt

/--
info: @ReductionExamples.comp_eq_zero_iff_range : ∀ {E : Type u_1} {F : Type u_2} {G : Type u_3} [inst : NormedAddCommGroup E]
  [inst_1 : NormedSpace ℝ E] [inst_2 : NormedAddCommGroup F] [inst_3 : NormedSpace ℝ F] [inst_4 : NormedAddCommGroup G]
  [inst_5 : NormedSpace ℝ G] (g' : F →L[ℝ] G) (γ' : E →L[ℝ] F), g'.comp γ' = 0 ↔ ∀ v ∈ (↑γ').range, g' v = 0
-/
#guard_msgs in
#check @ReductionExamples.comp_eq_zero_iff_range

/--
info: ReductionExamples.conditional_mean_of_recorded : ∀ (f : ℝ → ℝ) (c : ℝ),
  ∫ (y : ℝ), f y ≠ 0 → (∫ (y : ℝ), c * f y) / ∫ (y : ℝ), f y = c
-/
#guard_msgs in
#check @ReductionExamples.conditional_mean_of_recorded

/--
info: @ReductionExamples.const_on_fibre_iff_fderiv_comp_zero : ∀ {E : Type u_1} {Θ : Type u_2} {G : Type u_3}
  [inst : NormedAddCommGroup E] [inst_1 : NormedSpace ℝ E] [inst_2 : NormedAddCommGroup Θ] [inst_3 : NormedSpace ℝ Θ]
  [inst_4 : NormedAddCommGroup G] [inst_5 : NormedSpace ℝ G] (W : Set E),
  IsOpen W →
    IsPreconnected W →
      ∀ (γ : E → Θ),
        (∀ x ∈ W, DifferentiableAt ℝ γ x) →
          ∀ (g : Θ → G),
            (∀ x ∈ W, DifferentiableAt ℝ g (γ x)) →
              ((∀ x ∈ W, ∀ y ∈ W, g (γ x) = g (γ y)) ↔ ∀ x ∈ W, (fderiv ℝ g (γ x)).comp (fderiv ℝ γ x) = 0)
-/
#guard_msgs in
#check @ReductionExamples.const_on_fibre_iff_fderiv_comp_zero

/--
info: ReductionExamples.effective_potential_hasDerivAt : ∀ (β : ℝ),
  0 < β →
    ∀ (U V : ℝ → ℝ),
      Measurable U →
        Measurable V →
          ∀ (ε : ℝ),
            0 < ε →
              MeasureTheory.Integrable (fun y ↦ Real.exp (-β * U y)) MeasureTheory.volume →
                MeasureTheory.Integrable (fun y ↦ β * |V y| * Real.exp (-β * U y) * Real.exp (β * ε * |V y|))
                    MeasureTheory.volume →
                  HasDerivAt (fun h ↦ -β⁻¹ * Real.log (∫ (y : ℝ), Real.exp (-β * (U y - h * V y))))
                    ((-∫ (y : ℝ), V y * Real.exp (-β * U y)) / ∫ (y : ℝ), Real.exp (-β * U y)) 0
-/
#guard_msgs in
#check @ReductionExamples.effective_potential_hasDerivAt

/--
info: ReductionExamples.exampleC_response_x : ∀ (α δ κ κ' : ℝ),
  α * δ - κ * κ' ≠ 0 → (ReductionExamples.Adrift α δ κ κ')⁻¹ 0 0 = δ / (α * δ - κ * κ')
-/
#guard_msgs in
#check @ReductionExamples.exampleC_response_x

/--
info: ReductionExamples.exampleC_scaling_invariants : ∀ (α δ κ κ' σx σy lam : ℝ),
  lam ≠ 0 →
    (α + δ, α * δ - lam * κ * (κ' / lam), σx ^ 2, δ ^ 2 * σx ^ 2 + (lam * κ) ^ 2 * (σy / lam) ^ 2) =
      (α + δ, α * δ - κ * κ', σx ^ 2, δ ^ 2 * σx ^ 2 + κ ^ 2 * σy ^ 2)
-/
#guard_msgs in
#check @ReductionExamples.exampleC_scaling_invariants

/--
info: ReductionExamples.landau_conditional_mean : ∀ (b s : ℝ),
  0 < b → ∫ (y : ℝ), y * Real.exp (-b * (y - s) ^ 2) = s * ∫ (y : ℝ), Real.exp (-b * (y - s) ^ 2)
-/
#guard_msgs in
#check @ReductionExamples.landau_conditional_mean

/--
info: ReductionExamples.landau_marginal : ∀ (β a b c k h m : ℝ),
  0 < β →
    0 < k →
      ∫ (y : ℝ), Real.exp (-β * ReductionExamples.F a b c k h m y) =
        Real.exp (-β * ((a - 2 * h * c) / 2 * m ^ 2 + b / 4 * m ^ 4 - h ^ 2 / (2 * k))) * √(2 * Real.pi / (β * k))
-/
#guard_msgs in
#check @ReductionExamples.landau_marginal

/--
info: @ReductionExamples.response_decomposition : ∀ {n : Type u_1} [inst : Fintype n] [inst_1 : DecidableEq n]
  (A P S : Matrix n n ℝ),
  A * P + P * A.transpose = S →
    IsUnit (S + (A * P - P * A.transpose)).det → A⁻¹ = 2 • (P * (S + (A * P - P * A.transpose))⁻¹)
-/
#guard_msgs in
#check @ReductionExamples.response_decomposition

/--
info: @ReductionExamples.response_sq_le_var_mul_info : ∀ {Ω : Type u_1} [inst : MeasurableSpace Ω]
  (μ : MeasureTheory.Measure Ω) (B₀ ℓ : Ω → ℝ),
  MeasureTheory.Integrable (fun ω ↦ B₀ ω * B₀ ω) μ →
    MeasureTheory.Integrable (fun ω ↦ ℓ ω * ℓ ω) μ →
      MeasureTheory.Integrable (fun ω ↦ B₀ ω * ℓ ω) μ →
        (∫ (ω : Ω), B₀ ω * ℓ ω ∂μ) ^ 2 ≤ (∫ (ω : Ω), B₀ ω * B₀ ω ∂μ) * ∫ (ω : Ω), ℓ ω * ℓ ω ∂μ
-/
#guard_msgs in
#check @ReductionExamples.response_sq_le_var_mul_info

/--
info: @ReductionExamples.reversible_inverse : ∀ {n : Type u_1} [inst : Fintype n] [inst_1 : DecidableEq n]
  (A P S : Matrix n n ℝ), IsUnit S.det → A * P = (1 / 2) • S → A⁻¹ = 2 • (P * S⁻¹)
-/
#guard_msgs in
#check @ReductionExamples.reversible_inverse

/--
info: ReductionExamples.tilt_integral_hasDerivAt : ∀ (β : ℝ),
  0 < β →
    ∀ (U V W : ℝ → ℝ),
      Measurable U →
        Measurable V →
          Measurable W →
            ∀ (ε : ℝ),
              0 < ε →
                MeasureTheory.Integrable (fun y ↦ W y * Real.exp (-β * U y)) MeasureTheory.volume →
                  MeasureTheory.Integrable
                      (fun y ↦ |W y| * (β * |V y| * Real.exp (-β * U y) * Real.exp (β * ε * |V y|)))
                      MeasureTheory.volume →
                    HasDerivAt (fun h ↦ ∫ (y : ℝ), W y * Real.exp (-β * (U y - h * V y)))
                      (∫ (y : ℝ), W y * (β * V y * Real.exp (-β * U y))) 0
-/
#guard_msgs in
#check @ReductionExamples.tilt_integral_hasDerivAt

/--
info: exampleB_hidden_rescaling : ∀ (k c m y l β : ℝ),
  0 < l →
    k / 2 * (y - c * m ^ 2) ^ 2 = k / l ^ 2 / 2 * (l * y - l * c * m ^ 2) ^ 2 ∧
      l * c * √(β * (k / l ^ 2)) = c * √(β * k)
-/
#guard_msgs in
#check @exampleB_hidden_rescaling

/--
info: exampleC_fast_sector_points : (2 ^ 2 * 1 + 1 ^ 2 * 1) / (1 * 2 - 1 * (1 / 2)) ^ 2 =
    ((3 / 2) ^ 2 * 1 + 1 ^ 2 * (11 / 4)) / (3 / 2 * (3 / 2) - 1 * (3 / 4)) ^ 2 ∧
  (2 * 2 * 1 * (1 * 2 - 1 * (1 / 2)) - 2 * 1 * (2 ^ 2 * 1 + 1 ^ 2 * 1)) / (1 * 2 - 1 * (1 / 2)) ^ 3 ≠
    (2 * (3 / 2) * 1 * (3 / 2 * (3 / 2) - 1 * (3 / 4)) - 2 * (3 / 2) * ((3 / 2) ^ 2 * 1 + 1 ^ 2 * (11 / 4))) /
      (3 / 2 * (3 / 2) - 1 * (3 / 4)) ^ 3
-/
#guard_msgs in
#check @exampleC_fast_sector_points

/--
info: leaky_condition_number_limit : ∀ (m a c g₁ g₂ : ℝ),
  m ≠ 0 →
    m * a - c ^ 2 ≠ 0 →
      (g₁ ^ 2 * 0 ^ 2 * a - 2 * g₁ * g₂ * 0 * c + g₂ ^ 2 * m) / (m * a - c ^ 2) = g₂ ^ 2 / (a - c ^ 2 / m)
-/
#guard_msgs in
#check @leaky_condition_number_limit

/--
info: @local_mean_velocity_matrix : ∀ {n : Type u_1} [inst : Fintype n] [inst_1 : DecidableEq n] (A P S : Matrix n n ℝ),
  IsUnit P.det → A * P + P * A.transpose = S → A - (1 / 2) • (S * P⁻¹) = (1 / 2) • ((A * P - P * A.transpose) * P⁻¹)
-/
#guard_msgs in
#check @local_mean_velocity_matrix

/--
info: @response_split : ∀ {n : Type u_1} [inst : Fintype n] [inst_1 : DecidableEq n] (A P S : Matrix n n ℝ),
  IsUnit A.det →
    IsUnit S.det → A * P + P * A.transpose = S → A⁻¹ = 2 • (P * S⁻¹) - A⁻¹ * (A * P - P * A.transpose) * S⁻¹
-/
#guard_msgs in
#check @response_split

/--
info: @response_split_noinv : ∀ {n : Type u_1} [inst : Fintype n] [inst_1 : DecidableEq n] (A P S : Matrix n n ℝ),
  IsUnit A.det → A * P + P * A.transpose = S → 2 • P = A⁻¹ * S + A⁻¹ * (A * P - P * A.transpose)
-/
#guard_msgs in
#check @response_split_noinv

/--
info: drift_deriv_gamma_noise : ∀ (a b c x x0 γ : ℝ),
  γ ≠ 0 →
    HasDerivAt (fun γ ↦ x0 * (1 + 2 * a * b * x ^ 2 / γ) + c * x / γ) (-(2 * a * b * x ^ 2 * x0 + c * x) / γ ^ 2) γ
-/
#guard_msgs in
#check @drift_deriv_gamma_noise

/--
info: exampleA_hidden_rescaling : ∀ (ε₀ a b γ x y u l : ℝ),
  l ≠ 0 →
    ε₀ * x - b * x * y = ε₀ * x - b / l * x * (l * y) ∧
      l * -(γ * (y - a * x ^ 2 - u)) = -(γ * (l * y - l * a * x ^ 2 - l * u))
-/
#guard_msgs in
#check @exampleA_hidden_rescaling

/--
info: exampleA_leaky_effect : ∀ (ε₀ a b γ x : ℝ),
  HasDerivAt (fun u ↦ ((ε₀ - b * u) * x - a * b * x ^ 3) * (1 + 2 * a * b * x ^ 2 / γ))
    (-(b * x) * (1 + 2 * a * b * x ^ 2 / γ)) 0
-/
#guard_msgs in
#check @exampleA_leaky_effect

/--
info: @integrated_autocov_symmetric_part : ∀ {n : Type u_1} [inst : Fintype n] [inst_1 : DecidableEq n]
  (G P S : Matrix n n ℝ),
  IsUnit G.det → P.transpose = P → G * P + P * G.transpose = S → G⁻¹ * P + (G⁻¹ * P).transpose = G⁻¹ * S * G⁻¹.transpose
-/
#guard_msgs in
#check @integrated_autocov_symmetric_part

/--
info: leaky_condition_number : ∀ (m a c g₁ g₂ ε : ℝ),
  ε ≠ 0 →
    m * a - c ^ 2 ≠ 0 →
      ε ^ 2 * ((g₁ ^ 2 * (ε ^ 2 * a) - 2 * g₁ * g₂ * (ε * c) + g₂ ^ 2 * m) / (m * (ε ^ 2 * a) - (ε * c) ^ 2)) =
        (g₁ ^ 2 * ε ^ 2 * a - 2 * g₁ * g₂ * ε * c + g₂ ^ 2 * m) / (m * a - c ^ 2)
-/
#guard_msgs in
#check @leaky_condition_number
