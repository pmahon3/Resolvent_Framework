/-
The new Lean items of the hub
`~/Research/Statistics/identification-through-reduction/notes/HUB_2026-12-07.md` (H3, H4, H6, H7,
H8, H10, H11), as of 2026-12-07. Record of this file:
`~/Research/Statistics/identification-through-reduction/notes/LEAN_HUB_2026-12-07.md`.

No project file is imported and no definition is introduced. Every statement uses Mathlib's
objects only. Nothing here is new mathematics; H6 and the Gram half of H7 restate Mathlib lemmas.

Notation. `Ψ θ` is a measure on the data space `Y` (not required to be a probability measure);
the law of a statistic `T` is the pushforward `(Ψ θ).map T`. A matrix kernel is the kernel of
`v ↦ M *ᵥ v` (`M.mulVecLin`). In H10 and H11 `d` is the row `Dg` of a scalar claim, written as
a vector, and `d ⬝ᵥ v` is `Dg v`. In H11 the coordinates are already split: index type `c` for the
reduced block, `k` for the kernel block, `c ⊕ k` for the whole; `Sum.elim dc dk` is `(d_c, d_k)`.

Totalised operations, common to what follows. `Measure.map f μ` is `0` when `f` is not
a.e.-measurable. `fderiv` and `deriv` are `0` where the function is not differentiable. `M⁻¹` is
`0`-valued (`Ring.inverse M.det • M.adjugate`) when `det M` is not a unit. `√x` is `0` for
`x < 0`. Each item says which hypothesis excludes the default value.

H3. Hub: "Let a group act on Y and on Θ with Ψ(a·θ) = a∗Ψ(θ), and let T∘a = T. Then
T∗Ψ(a·θ) = T∗Ψ(θ): the orbits in Θ lie in the fibres of θ ↦ law of T."
* `law_of_invariant_statistic_of_equivariant`: one map `a : Y → Y`, one map `ā : Θ → Θ`.
* `law_of_invariant_statistic_const_on_orbit`: the group form, from the one above.
* `orbit_subset_fibre_of_law`: the same as an inclusion of `MulAction.orbit G θ` in a fibre.
* Added to the hub's wording: `T` measurable, and each `y ↦ a • y` measurable
  (`MeasurableConstSMul G Y`; no measurable structure on `G`). These make every `Measure.map`
  in the statements a true pushforward. Both are used by the proof.
* Not used: the group laws and the action laws. `[Group G]` and the two `[MulAction …]` enter only
  through `•`; the statement holds for any family of maps indexed by `G`. `Θ` is a bare type.
* Not covered: maximal invariants (Lehmann), and the hub's remark on the converse.

H4. Hub: "A differentiable curve γ with γ′(s) ∈ N(γ(s)) for all s keeps b∘γ constant. No rank
hypothesis. So the flow of any vector field with values in N preserves b."
* `const_along_null_curve`: `b` differentiable on all of `E`, `γ` on all of `ℝ`; `N = ker Db` is
  written `fderiv ℝ b (γ s) (deriv γ s) = 0`.
* `const_along_null_curve_Ioo`: the same on an open interval `(l, u)`, with differentiability of
  `γ` asked at the times in the interval and of `b` at the points of the curve only.
* The differentiability hypotheses exclude the default value of `fderiv` and `deriv`; all are used.
  `E` and `F` are any real normed spaces.
* Not covered: the second sentence. Nothing here speaks of flows or of their existence.

H6. Hub: "N = ker Dh ∩ ⋂ₖ ker Dρₖ = ker R, R the stacked matrix".
* `ker_stack_eq_iInf` is Mathlib's `LinearMap.ker_pi`, renamed; `mem_ker_stack_iff` is its
  pointwise form (`v` is in the kernel of the stack iff every `f k v = 0`).
* The stack is the linear map `LinearMap.pi f : V → ∀ k, W k`, not a matrix built with
  `Matrix.fromRows`. `Dh` is not separate: it is one more member of the family. Any index type.
* Not covered here: the row-span line of H6 (`LocalIdentification.ker_le_iff_mem_rowspan`).
  Nothing ties the `f k` to derivatives.

H7. Hub: "For a Gram form, ker(JᵀJ) = ker J. For the whole record at ε = 0, I = Dρᵀ I_𝒞 Dρ, so
ker Dρ ⊆ ker I, with equality when I_𝒞 is nonsingular."
* `ker_gram_eq_ker` is Mathlib's `Matrix.ker_mulVecLin_transpose_mul_self`, renamed.
* `ker_le_ker_pullback_information`: `ker R ⊆ ker (Rᵀ I_𝒞 R)`, any `I_𝒞`.
* `ker_pullback_information`: equality for `I_𝒞` positive definite (`Matrix.PosDef`: symmetric and
  `x ⬝ᵥ I_𝒞 *ᵥ x > 0` for `x ≠ 0`). The proof uses the positivity only, not the symmetry.
* `ker_pullback_information_of_posSemidef`: equality for `I_𝒞` positive semidefinite with
  `det I_𝒞` a unit. This is the hub's "nonsingular" for a matrix that is an information matrix.
* `ker_pullback_information_needs_positivity`: for symmetric `I_𝒞` with `det ≠ 0` and no sign
  condition the equality can fail (`I_𝒞 = (0, 1; 1, 0)`, `R = (1; 0)`). So "nonsingular" in the
  hub's sentence is carrying "and positive semidefinite".
* Not covered: `I = Dρᵀ I_𝒞 Dρ` itself (the chain rule for the information). `R` and `I_𝒞` are
  abstract matrices.

H8. Hub: "For f twice continuously differentiable and vector fields V, W with Df·V = 0 and
Df·W = 0 near θ: Df·[V, W] = 0 at θ. So the fields with values in N form a Lie algebra."
* `bracket_null`: `Df(x)` kills `DW(x)(V x) − DV(x)(W x)`. `bracket_null_lieBracket`: the same
  with `VectorField.lieBracket ℝ V W x`, which is that expression by definition.
* Hypotheses are at the point: `ContDiffAt ℝ 2 f x`, and `V`, `W` differentiable at `x`. They
  exclude the default value of every `fderiv` in the statement (`ContDiffAt ℝ 2 f x` makes `f`
  differentiable at every point near `x`). The two null conditions are asked at every point near
  `x` (`∀ᶠ y in 𝓝 x`). All five are used. `E`, `F` are any real normed spaces.
* Not covered: the second sentence. It needs a class of fields closed under the bracket (smooth
  ones, say) and the null condition at every point; only the pointwise step is here.

H10. Hub: "Where M = JᵀJ is positive definite, κ_g² = Dg M⁻¹ Dgᵀ", with
κ_g = sup{|Dg v| : ‖Jv‖ ≤ 1}.
* `cond_sq_eq_inv_form`: `d ⬝ᵥ M⁻¹ *ᵥ d` is the least upper bound (`IsLUB`) of
  `{(d ⬝ᵥ v)² : v ⬝ᵥ M *ᵥ v ≤ 1}`, for any positive definite `M`.
* `cond_sq_isGreatest`: the same number is the greatest element of that set (`IsGreatest`): the
  bound is attained, at `v = M⁻¹d / √(d M⁻¹ dᵀ)` when `d ≠ 0`. `cond_sq_eq_inv_form` follows.
* `cond_eq_sqrt_inv_gram`: in the hub's variables. For `JᵀJ` positive definite,
  `√(d ⬝ᵥ (JᵀJ)⁻¹ *ᵥ d)` is the greatest element of `{|d ⬝ᵥ v| : (J v) ⬝ᵥ (J v) ≤ 1}`.
* `M.PosDef` makes `M⁻¹` the true inverse and `d ⬝ᵥ M⁻¹ *ᵥ d ≥ 0`, so `√` is not at its default.
  No `sSup` is used. Symmetry and positivity of `M` are both used.
* Gaps. The norm on the data side is the plain Euclidean one, `(J v) ⬝ᵥ (J v)`; a weighted norm
  is not stated. The claim is scalar (one row `d`). Nothing ties `J` and `d` to derivatives, and
  no theorem links these sets to the `κ_g` of `DualStructure.lean` (continuous linear maps
  between inner product spaces).

H11. Hub: "With M = (A, εCᵀ; εC, ε²L), A positive definite, L⊥ = L − C A⁻¹ Cᵀ,
E = (I, 0; εCA⁻¹, I): M = E diag(A, ε²L⊥) Eᵀ, Dg E⁻ᵀ = (D_𝒞g, w), w = D_ker g − ε D_𝒞g A⁻¹Cᵀ,
κ_g² = D_𝒞g A⁻¹ D_𝒞gᵀ + ε⁻² w L⊥⁻¹ wᵀ (ε ≠ 0, L⊥ positive definite)."
* `gram_block_factorisation`: the first identity, for `A` symmetric with `det A` a unit. Both are
  used: `Eᵀ` carries `(A⁻¹)ᵀ`, and `A⁻¹` must be the true inverse. Any `C`, `L`, `ε`; no sign
  condition. Proof: Mathlib's `Matrix.fromBlocks_eq_of_invertible₁₁`.
* `cond_sq_split_of_isUnit`: the last identity, as an identity for `d ⬝ᵥ M⁻¹ *ᵥ d`, for `A`
  symmetric, `det A` and `det L⊥` units, `ε ≠ 0`. No sign condition.
* `cond_sq_split`: the same under the hub's hypotheses (`A`, `L⊥` positive definite, `ε ≠ 0`).
  Positivity is used only to get symmetry of `A` and the two invertibilities.
* `gram_block_posDef`: under the hub's hypotheses `M` is positive definite. It is stated with
  `[Finite k]`, without `[Fintype k] [DecidableEq k]`: the project's linter set rejects those two
  as unused in the statement.
* `cond_sq_leak`: H10 and H11 together. Under the hub's hypotheses
  `d_c A⁻¹ d_cᵀ + ε⁻² w L⊥⁻¹ wᵀ` is the greatest element of `{(d ⬝ᵥ v)² : v ⬝ᵥ M *ᵥ v ≤ 1}`.
* `shear_mul_shear_neg`, `shear_neg_mul_shear` (helpers): `(1, 0; X, 1)` and `(1, 0; −X, 1)` are
  inverse to each other.
* The middle identity, `Dg E⁻ᵀ = (D_𝒞g, w)`, is a step of the proof of `cond_sq_split_of_isUnit`
  (`hEd`, in column form `E⁻¹ d = (d_c, w)`), not a named theorem.
* The hypotheses make `A⁻¹`, `L⊥⁻¹` and `M⁻¹` true inverses. In `w`, the hub's row
  `D_𝒞g A⁻¹Cᵀ` is written as the column `C *ᵥ (A⁻¹ *ᵥ dc)`; its transpose is `C (A⁻¹)ᵀ d_c`,
  equal to the column because `A` is symmetric ⟦HAND⟧.
* Gaps. `M` is a block matrix given as such, not the Gram matrix of a model; `ε` is a real number.
  The hub's reading "κ_g is of order 1/ε where w does not vanish" is not stated (`w` depends on
  `ε`). `L⊥` singular (the paper's Limits item 2) is outside every statement here.

Statements adjusted against the request, and why.
* H3: the measurability hypotheses above (Mathlib's `Measure.map_map` needs them).
* H10: stated twice, with `IsLUB` under the requested name and with `IsGreatest`.
* H11: `gram_block_posDef` with `[Finite k]`, as said.
Added beyond the request: `orbit_subset_fibre_of_law`, `mem_ker_stack_iff`,
`ker_le_ker_pullback_information`, `ker_pullback_information_of_posSemidef`,
`ker_pullback_information_needs_positivity`, `cond_sq_isGreatest`, `cond_eq_sqrt_inv_gram`,
`cond_sq_split_of_isUnit`, `gram_block_posDef`, `cond_sq_leak`, `bracket_null_lieBracket`, and the
two shear helpers.

Unused hypotheses: the compile reports none. What the linter cannot see:
* H3: the group laws and the action laws are not used.
* `ker_pullback_information`: of `IC.PosDef` only the sign is used, not the symmetry.
* `cond_sq_split`: of `A.PosDef` only symmetry and invertibility are used; of `L⊥.PosDef` only
  invertibility.
* `gram_block_posDef`, `cond_sq_leak`: both hypotheses are used in full (symmetry and sign).

Compiling this file does not show that a statement says what the hub's sentence says. The
readings above are the LLM's (2026-12-07); the user has not yet read the statements against the
hub.
-/
import Mathlib.MeasureTheory.Measure.Map
import Mathlib.MeasureTheory.Group.Arithmetic
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.LinearAlgebra.Pi
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.LinearAlgebra.Matrix.SchurComplement
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Data.Matrix.Block
import Mathlib.Data.Real.Sqrt
import Mathlib.Algebra.QuadraticDiscriminant
import Mathlib.Analysis.Matrix.Order
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.FDeriv.CompCLM
import Mathlib.Analysis.Calculus.VectorField

set_option autoImplicit false

namespace ReductionHub

open MeasureTheory Matrix Topology

/-! ### H3. A transformation of the data that the model follows and the statistic ignores -/

/-- **H3, one transformation.** `a` moves the data, `ā` moves the parameter, the model follows
(`Ψ (ā θ)` is the law `Ψ θ` pushed forward by `a`) and the statistic `T` does not see `a`. Then
`T` has the same law at `ā θ` as at `θ`. -/
theorem law_of_invariant_statistic_of_equivariant {Y S Θ : Type*} [MeasurableSpace Y]
    [MeasurableSpace S] (Ψ : Θ → Measure Y) (a : Y → Y) (ā : Θ → Θ) (T : Y → S)
    (ha : Measurable a) (hT : Measurable T)
    (hΨ : ∀ θ, Ψ (ā θ) = (Ψ θ).map a) (hTa : ∀ y, T (a y) = T y) (θ : Θ) :
    (Ψ (ā θ)).map T = (Ψ θ).map T := by
  have hcomp : T ∘ a = T := funext hTa
  rw [hΨ θ, Measure.map_map hT ha, hcomp]

/-- **H3, a group.** A group `G` acts on the data space `Y`, each `a • ·` measurable, and on the
parameter space `Θ`; the model is equivariant and the statistic `T` is invariant. Then the law of
`T` is the same at `a • θ` as at `θ`. -/
theorem law_of_invariant_statistic_const_on_orbit {G Y S Θ : Type*} [Group G] [MulAction G Y]
    [MulAction G Θ] [MeasurableSpace Y] [MeasurableSpace S] [MeasurableConstSMul G Y]
    (Ψ : Θ → Measure Y) (T : Y → S) (hT : Measurable T)
    (hΨ : ∀ (a : G) (θ : Θ), Ψ (a • θ) = (Ψ θ).map (a • ·))
    (hTa : ∀ (a : G) (y : Y), T (a • y) = T y) (a : G) (θ : Θ) :
    (Ψ (a • θ)).map T = (Ψ θ).map T :=
  law_of_invariant_statistic_of_equivariant Ψ (a • ·) (a • ·) T (measurable_const_smul a) hT
    (hΨ a) (hTa a) θ

/-- **H3, as the specification reads it.** The orbit of `θ` lies in the fibre through `θ` of
`θ ↦ law of T`. -/
theorem orbit_subset_fibre_of_law {G Y S Θ : Type*} [Group G] [MulAction G Y]
    [MulAction G Θ] [MeasurableSpace Y] [MeasurableSpace S] [MeasurableConstSMul G Y]
    (Ψ : Θ → Measure Y) (T : Y → S) (hT : Measurable T)
    (hΨ : ∀ (a : G) (θ : Θ), Ψ (a • θ) = (Ψ θ).map (a • ·))
    (hTa : ∀ (a : G) (y : Y), T (a • y) = T y) (θ : Θ) :
    MulAction.orbit G θ ⊆ {θ' | (Ψ θ').map T = (Ψ θ).map T} := by
  rintro _ ⟨a, rfl⟩
  exact law_of_invariant_statistic_const_on_orbit Ψ T hT hΨ hTa a θ

/-! ### H4. The binding function is constant along a curve whose velocity is null -/

/-- **H4.** `b` and `γ` differentiable everywhere. If the velocity of `γ` lies in the kernel of the
derivative of `b` at every time, `b ∘ γ` is constant. No rank hypothesis. -/
theorem const_along_null_curve {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] (b : E → F) (γ : ℝ → E)
    (hb : Differentiable ℝ b) (hγ : Differentiable ℝ γ)
    (hnull : ∀ s, fderiv ℝ b (γ s) (deriv γ s) = 0) (s t : ℝ) :
    b (γ s) = b (γ t) := by
  have hd : ∀ r, deriv (b ∘ γ) r = 0 := fun r => by
    rw [fderiv_comp_deriv r (hb (γ r)) (hγ r)]
    exact hnull r
  exact is_const_of_deriv_eq_zero (hb.comp hγ) hd s t

/-- **H4 on an open interval.** The same with every hypothesis asked only at times in `(l, u)`. -/
theorem const_along_null_curve_Ioo {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] (b : E → F) (γ : ℝ → E) (l u : ℝ)
    (hb : ∀ r ∈ Set.Ioo l u, DifferentiableAt ℝ b (γ r))
    (hγ : ∀ r ∈ Set.Ioo l u, DifferentiableAt ℝ γ r)
    (hnull : ∀ r ∈ Set.Ioo l u, fderiv ℝ b (γ r) (deriv γ r) = 0)
    {s t : ℝ} (hs : s ∈ Set.Ioo l u) (ht : t ∈ Set.Ioo l u) :
    b (γ s) = b (γ t) := by
  have hdiff : DifferentiableOn ℝ (b ∘ γ) (Set.Ioo l u) := fun r hr =>
    ((hb r hr).comp r (hγ r hr)).differentiableWithinAt
  have hd : (Set.Ioo l u).EqOn (deriv (b ∘ γ)) 0 := fun r hr => by
    rw [fderiv_comp_deriv r (hb r hr) (hγ r hr)]
    exact hnull r hr
  exact isOpen_Ioo.is_const_of_deriv_eq_zero isPreconnected_Ioo hdiff hd hs ht

/-! ### H6. The kernel of a stack is the intersection of the kernels -/

/-- **H6, the intersection.** For linear maps `f k : V → W k`, one per condition `k`, the kernel
of the stacked map `v ↦ (f k v)_k` is the intersection of the kernels. Mathlib's
`LinearMap.ker_pi`. -/
theorem ker_stack_eq_iInf {ι V : Type*} {W : ι → Type*} [AddCommGroup V] [Module ℝ V]
    [∀ k, AddCommGroup (W k)] [∀ k, Module ℝ (W k)] (f : ∀ k, V →ₗ[ℝ] W k) :
    LinearMap.ker (LinearMap.pi f) = ⨅ k, LinearMap.ker (f k) :=
  LinearMap.ker_pi f

/-- The same, pointwise: `v` is in the kernel of the stack iff every `f k` kills it. -/
theorem mem_ker_stack_iff {ι V : Type*} {W : ι → Type*} [AddCommGroup V] [Module ℝ V]
    [∀ k, AddCommGroup (W k)] [∀ k, Module ℝ (W k)] (f : ∀ k, V →ₗ[ℝ] W k) (v : V) :
    v ∈ LinearMap.ker (LinearMap.pi f) ↔ ∀ k, f k v = 0 := by
  rw [ker_stack_eq_iInf, Submodule.mem_iInf]
  simp only [LinearMap.mem_ker]

/-! ### H7. Gram forms and the pulled-back information -/

/-- **H7, Gram form.** `ker (Jᵀ J) = ker J` for a real matrix. Mathlib's
`Matrix.ker_mulVecLin_transpose_mul_self`. -/
theorem ker_gram_eq_ker {m n : Type*} [Fintype m] [Fintype n] (J : Matrix m n ℝ) :
    LinearMap.ker (Jᵀ * J).mulVecLin = LinearMap.ker J.mulVecLin :=
  Matrix.ker_mulVecLin_transpose_mul_self J

/-- **H7, the easy inclusion.** `ker R ⊆ ker (Rᵀ I_𝒞 R)` for any matrix `I_𝒞`. -/
theorem ker_le_ker_pullback_information {m n : Type*} [Fintype m] [Fintype n]
    (R : Matrix m n ℝ) (IC : Matrix m m ℝ) :
    LinearMap.ker R.mulVecLin ≤ LinearMap.ker (Rᵀ * IC * R).mulVecLin := by
  intro v hv
  rw [LinearMap.mem_ker, Matrix.mulVecLin_apply] at hv ⊢
  rw [← Matrix.mulVec_mulVec, hv, Matrix.mulVec_zero]

/-- **H7, the pulled-back information.** With `I_𝒞` positive definite,
`ker (Rᵀ I_𝒞 R) = ker R`. -/
theorem ker_pullback_information {m n : Type*} [Fintype m] [Fintype n]
    (R : Matrix m n ℝ) (IC : Matrix m m ℝ) (hIC : IC.PosDef) :
    LinearMap.ker (Rᵀ * IC * R).mulVecLin = LinearMap.ker R.mulVecLin := by
  refine le_antisymm ?_ (ker_le_ker_pullback_information R IC)
  intro v hv
  rw [LinearMap.mem_ker, Matrix.mulVecLin_apply] at hv ⊢
  by_contra hne
  have hpos := hIC.dotProduct_mulVec_pos hne
  have key : star (R *ᵥ v) ⬝ᵥ (IC *ᵥ (R *ᵥ v)) = v ⬝ᵥ ((Rᵀ * IC * R) *ᵥ v) := by
    rw [star_trivial, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec,
      Matrix.dotProduct_mulVec v Rᵀ, Matrix.vecMul_transpose]
  rw [key, hv, dotProduct_zero] at hpos
  exact lt_irrefl _ hpos

/-- **H7, in the specification's words.** With `I_𝒞` positive semidefinite (as an information
matrix is) and nonsingular, `ker (Rᵀ I_𝒞 R) = ker R`. -/
theorem ker_pullback_information_of_posSemidef {m n : Type*} [Fintype m] [Fintype n]
    [DecidableEq m] (R : Matrix m n ℝ) (IC : Matrix m m ℝ) (hIC : IC.PosSemidef)
    (hdet : IsUnit IC.det) :
    LinearMap.ker (Rᵀ * IC * R).mulVecLin = LinearMap.ker R.mulVecLin :=
  ker_pullback_information R IC
    (hIC.posDef_iff_isUnit.mpr ((Matrix.isUnit_iff_isUnit_det IC).mpr hdet))

/-- **H7 needs the sign.** Symmetric and nonsingular is not enough: for `I_𝒞 = (0, 1; 1, 0)` and
`R` the column `(1, 0)`, `Rᵀ I_𝒞 R = 0` while `ker R = 0`. -/
theorem ker_pullback_information_needs_positivity :
    ∃ (R : Matrix (Fin 2) (Fin 1) ℝ) (IC : Matrix (Fin 2) (Fin 2) ℝ),
      IC.IsSymm ∧ IsUnit IC.det ∧
        LinearMap.ker (Rᵀ * IC * R).mulVecLin ≠ LinearMap.ker R.mulVecLin := by
  refine ⟨!![1; 0], !![0, 1; 1, 0], ?_, ?_, ?_⟩
  · ext i j
    fin_cases i <;> fin_cases j <;> rfl
  · rw [Matrix.det_fin_two_of]
    norm_num
  · intro h
    have hmem : (fun _ => 1 : Fin 1 → ℝ) ∈ LinearMap.ker
        ((!![1; 0] : Matrix (Fin 2) (Fin 1) ℝ)ᵀ * (!![0, 1; 1, 0] : Matrix (Fin 2) (Fin 2) ℝ)
          * (!![1; 0] : Matrix (Fin 2) (Fin 1) ℝ)).mulVecLin := by
      rw [LinearMap.mem_ker, Matrix.mulVecLin_apply]
      ext i
      simp [Matrix.mulVec, dotProduct, Matrix.mul_apply, Fin.sum_univ_two]
    rw [h, LinearMap.mem_ker, Matrix.mulVecLin_apply] at hmem
    have h0 := congrFun hmem 0
    simp [Matrix.mulVec, dotProduct] at h0

/-! ### H10. The squared condition number is the inverse form -/

/-- **H10, with attainment.** For `M` positive definite the number `d M⁻¹ dᵀ` is the greatest
element of `{(d·v)² : vᵀ M v ≤ 1}`: an upper bound, and attained. -/
theorem cond_sq_isGreatest {n : Type*} [Fintype n] [DecidableEq n] (M : Matrix n n ℝ)
    (hM : M.PosDef) (d : n → ℝ) :
    IsGreatest {x : ℝ | ∃ v : n → ℝ, v ⬝ᵥ M *ᵥ v ≤ 1 ∧ x = (d ⬝ᵥ v) ^ 2} (d ⬝ᵥ M⁻¹ *ᵥ d) := by
  have hdet : IsUnit M.det := (Matrix.isUnit_iff_isUnit_det M).mp hM.isUnit
  have hsymm : Mᵀ = M := by
    have h := hM.isHermitian
    rwa [Matrix.IsHermitian, Matrix.conjTranspose_eq_transpose_of_trivial] at h
  have hBsymm : ∀ x y : n → ℝ, x ⬝ᵥ M *ᵥ y = y ⬝ᵥ M *ᵥ x := by
    intro x y
    rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hsymm, dotProduct_comm]
  have hnn : ∀ x : n → ℝ, 0 ≤ x ⬝ᵥ M *ᵥ x := by
    intro x
    by_cases hx : x = 0
    · simp [hx]
    · have h := hM.dotProduct_mulVec_pos hx
      rw [star_trivial] at h
      exact h.le
  have hMu : M *ᵥ (M⁻¹ *ᵥ d) = d := by
    rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _ hdet, Matrix.one_mulVec]
  -- `d·v` is the `M`-inner product of `u = M⁻¹ d` with `v`
  have hdv : ∀ v : n → ℝ, d ⬝ᵥ v = (M⁻¹ *ᵥ d) ⬝ᵥ M *ᵥ v := by
    intro v
    rw [hBsymm, dotProduct_comm, hMu]
  have hq : d ⬝ᵥ M⁻¹ *ᵥ d = (M⁻¹ *ᵥ d) ⬝ᵥ M *ᵥ (M⁻¹ *ᵥ d) := hdv _
  constructor
  · -- attained
    by_cases hd : d = 0
    · refine ⟨0, ?_, ?_⟩
      · simp
      · simp [hd]
    · have hu : M⁻¹ *ᵥ d ≠ 0 := by
        intro h0
        apply hd
        rw [← hMu, h0, Matrix.mulVec_zero]
      have hpos : 0 < d ⬝ᵥ M⁻¹ *ᵥ d := by
        have h := hM.dotProduct_mulVec_pos hu
        rw [star_trivial] at h
        rw [hq]
        exact h
      have hs2 : √(d ⬝ᵥ M⁻¹ *ᵥ d) ^ 2 = d ⬝ᵥ M⁻¹ *ᵥ d := Real.sq_sqrt hpos.le
      have hs0 : √(d ⬝ᵥ M⁻¹ *ᵥ d) ≠ 0 := (Real.sqrt_pos.mpr hpos).ne'
      refine ⟨(√(d ⬝ᵥ M⁻¹ *ᵥ d))⁻¹ • (M⁻¹ *ᵥ d), ?_, ?_⟩
      · rw [Matrix.mulVec_smul, smul_dotProduct, dotProduct_smul, ← hq, smul_eq_mul, smul_eq_mul]
        apply le_of_eq
        nth_rewrite 3 [← hs2]
        field_simp
      · rw [dotProduct_smul, smul_eq_mul]
        nth_rewrite 1 [← hs2]
        nth_rewrite 3 [← hs2]
        field_simp
  · -- an upper bound: Cauchy–Schwarz for the form of `M`
    rintro x ⟨v, hv, rfl⟩
    have hquad : ∀ t : ℝ, 0 ≤ ((M⁻¹ *ᵥ d) ⬝ᵥ M *ᵥ (M⁻¹ *ᵥ d)) * (t * t)
        + (-2 * ((M⁻¹ *ᵥ d) ⬝ᵥ M *ᵥ v)) * t + v ⬝ᵥ M *ᵥ v := by
      intro t
      have h := hnn (v - t • (M⁻¹ *ᵥ d))
      have hexp : (v - t • (M⁻¹ *ᵥ d)) ⬝ᵥ M *ᵥ (v - t • (M⁻¹ *ᵥ d))
          = ((M⁻¹ *ᵥ d) ⬝ᵥ M *ᵥ (M⁻¹ *ᵥ d)) * (t * t)
            + (-2 * ((M⁻¹ *ᵥ d) ⬝ᵥ M *ᵥ v)) * t + v ⬝ᵥ M *ᵥ v := by
        simp only [Matrix.mulVec_sub, Matrix.mulVec_smul, sub_dotProduct, dotProduct_sub,
          smul_dotProduct, dotProduct_smul, smul_eq_mul]
        rw [hBsymm v (M⁻¹ *ᵥ d)]
        ring
      rw [hexp] at h
      exact h
    have hdisc := discrim_le_zero hquad
    rw [discrim] at hdisc
    rw [hdv v, hq]
    have ha := hnn (M⁻¹ *ᵥ d)
    nlinarith [mul_le_mul_of_nonneg_left hv ha]

/-- **H10.** For `M` positive definite, `d M⁻¹ dᵀ` is the least upper bound of
`{(d·v)² : vᵀ M v ≤ 1}`. Stated with `IsLUB`; `cond_sq_isGreatest` says more (the bound is
attained). -/
theorem cond_sq_eq_inv_form {n : Type*} [Fintype n] [DecidableEq n] (M : Matrix n n ℝ)
    (hM : M.PosDef) (d : n → ℝ) :
    IsLUB {x : ℝ | ∃ v : n → ℝ, v ⬝ᵥ M *ᵥ v ≤ 1 ∧ x = (d ⬝ᵥ v) ^ 2} (d ⬝ᵥ M⁻¹ *ᵥ d) :=
  (cond_sq_isGreatest M hM d).isLUB

/-- **H10 in the paper's variables.** Where `JᵀJ` is positive definite,
`sup {|d·v| : ‖J v‖² ≤ 1} = √(d (JᵀJ)⁻¹ dᵀ)`, and the supremum is attained. `‖J v‖²` is written
`(J v)·(J v)`. -/
theorem cond_eq_sqrt_inv_gram {m n : Type*} [Fintype m] [Fintype n] [DecidableEq n]
    (J : Matrix m n ℝ) (hJ : (Jᵀ * J).PosDef) (d : n → ℝ) :
    IsGreatest {x : ℝ | ∃ v : n → ℝ, (J *ᵥ v) ⬝ᵥ (J *ᵥ v) ≤ 1 ∧ x = |d ⬝ᵥ v|}
      (√(d ⬝ᵥ (Jᵀ * J)⁻¹ *ᵥ d)) := by
  have hform : ∀ v : n → ℝ, v ⬝ᵥ (Jᵀ * J) *ᵥ v = (J *ᵥ v) ⬝ᵥ (J *ᵥ v) := by
    intro v
    rw [← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec, Matrix.vecMul_transpose]
  obtain ⟨⟨v, hv, hx⟩, hub⟩ := cond_sq_isGreatest (Jᵀ * J) hJ d
  constructor
  · refine ⟨v, ?_, ?_⟩
    · rw [← hform]
      exact hv
    · rw [hx, Real.sqrt_sq_eq_abs]
  · rintro x ⟨w, hw, rfl⟩
    apply Real.abs_le_sqrt
    refine hub ⟨w, ?_, rfl⟩
    rw [hform]
    exact hw

/-! ### H11. A leak: the block factorisation and the split of the inverse form -/

/-- A shear `(1, 0; X, 1)` is inverted by `(1, 0; −X, 1)`. -/
theorem shear_mul_shear_neg {c k : Type*} [Fintype c] [Fintype k] [DecidableEq c]
    [DecidableEq k] (X : Matrix k c ℝ) :
    fromBlocks (1 : Matrix c c ℝ) 0 X (1 : Matrix k k ℝ) * fromBlocks 1 0 (-X) 1 = 1 := by
  rw [Matrix.fromBlocks_multiply]
  simp only [Matrix.mul_one, Matrix.one_mul, Matrix.mul_zero, Matrix.zero_mul, add_zero,
    zero_add, Matrix.mul_neg, neg_zero, add_neg_cancel, Matrix.fromBlocks_one]

/-- The same in the other order. -/
theorem shear_neg_mul_shear {c k : Type*} [Fintype c] [Fintype k] [DecidableEq c]
    [DecidableEq k] (X : Matrix k c ℝ) :
    fromBlocks (1 : Matrix c c ℝ) 0 (-X) (1 : Matrix k k ℝ) * fromBlocks 1 0 X 1 = 1 := by
  rw [Matrix.fromBlocks_multiply]
  simp only [Matrix.mul_one, Matrix.one_mul, Matrix.mul_zero, Matrix.zero_mul, add_zero,
    zero_add, neg_add_cancel, Matrix.fromBlocks_one]

/-- **H11, the factorisation.** With `A` symmetric and invertible, `L⊥ = L − C A⁻¹ Cᵀ` and
`E = (1, 0; ε C A⁻¹, 1)`: `(A, ε Cᵀ; ε C, ε² L) = E · diag(A, ε² L⊥) · Eᵀ`. -/
theorem gram_block_factorisation {c k : Type*} [Fintype c] [Fintype k] [DecidableEq c]
    [DecidableEq k] (A : Matrix c c ℝ) (C : Matrix k c ℝ) (L : Matrix k k ℝ) (ε : ℝ)
    (hA : A.IsSymm) (hAdet : IsUnit A.det) :
    fromBlocks A (ε • Cᵀ) (ε • C) (ε ^ 2 • L)
      = fromBlocks 1 0 (ε • C * A⁻¹) 1
        * fromBlocks A 0 0 (ε ^ 2 • (L - C * A⁻¹ * Cᵀ))
        * (fromBlocks 1 0 (ε • C * A⁻¹) 1)ᵀ := by
  letI := A.invertibleOfIsUnitDet hAdet
  have h := Matrix.fromBlocks_eq_of_invertible₁₁ A (ε • Cᵀ) (ε • C) (ε ^ 2 • L)
  rw [Matrix.invOf_eq_nonsing_inv] at h
  have hS : ε ^ 2 • L - ε • C * A⁻¹ * (ε • Cᵀ) = ε ^ 2 • (L - C * A⁻¹ * Cᵀ) := by
    rw [Matrix.smul_mul, Matrix.smul_mul, Matrix.mul_smul, smul_smul, ← pow_two, smul_sub]
  have hT : (fromBlocks (1 : Matrix c c ℝ) 0 (ε • C * A⁻¹) (1 : Matrix k k ℝ))ᵀ
      = fromBlocks 1 (A⁻¹ * (ε • Cᵀ)) 0 1 := by
    rw [Matrix.fromBlocks_transpose, Matrix.transpose_one, Matrix.transpose_one,
      Matrix.transpose_zero, Matrix.transpose_mul, Matrix.transpose_smul,
      Matrix.transpose_nonsing_inv, hA.eq]
  rw [hT, ← hS]
  exact h

/-- **H11, the split, in its algebraic generality.** With `A` symmetric and invertible,
`L⊥ = L − C A⁻¹ Cᵀ` invertible and `ε ≠ 0`, the inverse form of the block matrix at
`d = (d_c, d_k)` is the reduced term plus `ε⁻²` times the form of `L⊥⁻¹` at
`w = d_k − ε C A⁻¹ d_c`. No positivity is assumed. -/
theorem cond_sq_split_of_isUnit {c k : Type*} [Fintype c] [Fintype k] [DecidableEq c]
    [DecidableEq k] (A : Matrix c c ℝ) (C : Matrix k c ℝ) (L : Matrix k k ℝ) (ε : ℝ)
    (hA : A.IsSymm) (hAdet : IsUnit A.det) (hL : IsUnit (L - C * A⁻¹ * Cᵀ).det) (hε : ε ≠ 0)
    (dc : c → ℝ) (dk : k → ℝ) :
    Sum.elim dc dk ⬝ᵥ (fromBlocks A (ε • Cᵀ) (ε • C) (ε ^ 2 • L))⁻¹ *ᵥ Sum.elim dc dk
      = dc ⬝ᵥ A⁻¹ *ᵥ dc
        + (ε ^ 2)⁻¹ * ((dk - ε • (C *ᵥ (A⁻¹ *ᵥ dc))) ⬝ᵥ
            (L - C * A⁻¹ * Cᵀ)⁻¹ *ᵥ (dk - ε • (C *ᵥ (A⁻¹ *ᵥ dc)))) := by
  have hε2 : ε ^ 2 ≠ 0 := pow_ne_zero 2 hε
  -- the inverse of `E`, and of the block-diagonal middle factor
  have hEE' : fromBlocks (1 : Matrix c c ℝ) 0 (ε • C * A⁻¹) (1 : Matrix k k ℝ)
      * fromBlocks 1 0 (-(ε • C * A⁻¹)) 1 = 1 := shear_mul_shear_neg _
  have hE'E : fromBlocks (1 : Matrix c c ℝ) 0 (-(ε • C * A⁻¹)) (1 : Matrix k k ℝ)
      * fromBlocks 1 0 (ε • C * A⁻¹) 1 = 1 := shear_neg_mul_shear _
  have hDD' : fromBlocks A 0 0 (ε ^ 2 • (L - C * A⁻¹ * Cᵀ))
      * fromBlocks A⁻¹ 0 0 ((ε ^ 2)⁻¹ • (L - C * A⁻¹ * Cᵀ)⁻¹) = 1 := by
    rw [Matrix.fromBlocks_multiply]
    simp only [Matrix.mul_zero, Matrix.zero_mul, add_zero, zero_add, Matrix.smul_mul,
      Matrix.mul_smul, smul_smul, smul_zero, Matrix.mul_nonsing_inv _ hAdet,
      Matrix.mul_nonsing_inv _ hL, inv_mul_cancel₀ hε2, one_smul, Matrix.fromBlocks_one]
  have hinv : (fromBlocks A (ε • Cᵀ) (ε • C) (ε ^ 2 • L))⁻¹
      = (fromBlocks (1 : Matrix c c ℝ) 0 (-(ε • C * A⁻¹)) (1 : Matrix k k ℝ))ᵀ
        * fromBlocks A⁻¹ 0 0 ((ε ^ 2)⁻¹ • (L - C * A⁻¹ * Cᵀ)⁻¹)
        * fromBlocks 1 0 (-(ε • C * A⁻¹)) 1 := by
    apply Matrix.inv_eq_right_inv
    rw [gram_block_factorisation A C L ε hA hAdet]
    have hT : (fromBlocks (1 : Matrix c c ℝ) 0 (ε • C * A⁻¹) (1 : Matrix k k ℝ))ᵀ
        * (fromBlocks (1 : Matrix c c ℝ) 0 (-(ε • C * A⁻¹)) (1 : Matrix k k ℝ))ᵀ = 1 := by
      rw [← Matrix.transpose_mul, hE'E, Matrix.transpose_one]
    calc fromBlocks (1 : Matrix c c ℝ) 0 (ε • C * A⁻¹) (1 : Matrix k k ℝ)
          * fromBlocks A 0 0 (ε ^ 2 • (L - C * A⁻¹ * Cᵀ))
          * (fromBlocks (1 : Matrix c c ℝ) 0 (ε • C * A⁻¹) (1 : Matrix k k ℝ))ᵀ
          * ((fromBlocks (1 : Matrix c c ℝ) 0 (-(ε • C * A⁻¹)) (1 : Matrix k k ℝ))ᵀ
            * fromBlocks A⁻¹ 0 0 ((ε ^ 2)⁻¹ • (L - C * A⁻¹ * Cᵀ)⁻¹)
            * fromBlocks 1 0 (-(ε • C * A⁻¹)) 1)
        = fromBlocks (1 : Matrix c c ℝ) 0 (ε • C * A⁻¹) (1 : Matrix k k ℝ)
          * (fromBlocks A 0 0 (ε ^ 2 • (L - C * A⁻¹ * Cᵀ))
            * ((fromBlocks (1 : Matrix c c ℝ) 0 (ε • C * A⁻¹) (1 : Matrix k k ℝ))ᵀ
              * (fromBlocks (1 : Matrix c c ℝ) 0 (-(ε • C * A⁻¹)) (1 : Matrix k k ℝ))ᵀ)
            * fromBlocks A⁻¹ 0 0 ((ε ^ 2)⁻¹ • (L - C * A⁻¹ * Cᵀ)⁻¹))
          * fromBlocks 1 0 (-(ε • C * A⁻¹)) 1 := by
          simp only [Matrix.mul_assoc]
      _ = 1 := by
          rw [hT, Matrix.mul_one, hDD', Matrix.mul_one, hEE']
  -- `E⁻¹ d = (d_c, w)`
  have hEd : fromBlocks (1 : Matrix c c ℝ) 0 (-(ε • C * A⁻¹)) (1 : Matrix k k ℝ)
      *ᵥ Sum.elim dc dk = Sum.elim dc (dk - ε • (C *ᵥ (A⁻¹ *ᵥ dc))) := by
    rw [Matrix.fromBlocks_mulVec, Sum.elim_comp_inl, Sum.elim_comp_inr]
    simp only [Matrix.one_mulVec, Matrix.zero_mulVec, add_zero, Matrix.neg_mulVec,
      Matrix.smul_mul, Matrix.smul_mulVec, ← Matrix.mulVec_mulVec, neg_add_eq_sub]
  rw [hinv, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec,
    Matrix.vecMul_transpose, hEd, Matrix.fromBlocks_mulVec, Sum.elim_comp_inl, Sum.elim_comp_inr,
    sumElim_dotProduct_sumElim]
  simp only [Matrix.zero_mulVec, add_zero, zero_add, Matrix.smul_mulVec, dotProduct_smul,
    smul_eq_mul]

/-- **H11, the split.** With `A` and `L⊥ = L − C A⁻¹ Cᵀ` positive definite and `ε ≠ 0`:
`d M⁻¹ dᵀ = d_c A⁻¹ d_cᵀ + ε⁻² w L⊥⁻¹ wᵀ`, `w = d_k − ε C A⁻¹ d_c`. -/
theorem cond_sq_split {c k : Type*} [Fintype c] [Fintype k] [DecidableEq c] [DecidableEq k]
    (A : Matrix c c ℝ) (C : Matrix k c ℝ) (L : Matrix k k ℝ) (ε : ℝ)
    (hA : A.PosDef) (hL : (L - C * A⁻¹ * Cᵀ).PosDef) (hε : ε ≠ 0)
    (dc : c → ℝ) (dk : k → ℝ) :
    Sum.elim dc dk ⬝ᵥ (fromBlocks A (ε • Cᵀ) (ε • C) (ε ^ 2 • L))⁻¹ *ᵥ Sum.elim dc dk
      = dc ⬝ᵥ A⁻¹ *ᵥ dc
        + (ε ^ 2)⁻¹ * ((dk - ε • (C *ᵥ (A⁻¹ *ᵥ dc))) ⬝ᵥ
            (L - C * A⁻¹ * Cᵀ)⁻¹ *ᵥ (dk - ε • (C *ᵥ (A⁻¹ *ᵥ dc)))) := by
  have hAsymm : A.IsSymm := by
    have h := hA.isHermitian
    rwa [Matrix.IsHermitian, Matrix.conjTranspose_eq_transpose_of_trivial] at h
  exact cond_sq_split_of_isUnit A C L ε hAsymm ((Matrix.isUnit_iff_isUnit_det A).mp hA.isUnit)
    ((Matrix.isUnit_iff_isUnit_det _).mp hL.isUnit) hε dc dk

/-- **H11, positivity of the block matrix.** With `A` and `L⊥` positive definite and `ε ≠ 0`,
the block matrix `(A, ε Cᵀ; ε C, ε² L)` is positive definite. -/
theorem gram_block_posDef {c k : Type*} [Fintype c] [Finite k] [DecidableEq c]
    (A : Matrix c c ℝ) (C : Matrix k c ℝ) (L : Matrix k k ℝ) (ε : ℝ)
    (hA : A.PosDef) (hL : (L - C * A⁻¹ * Cᵀ).PosDef) (hε : ε ≠ 0) :
    (fromBlocks A (ε • Cᵀ) (ε • C) (ε ^ 2 • L)).PosDef := by
  classical
  have := Fintype.ofFinite k
  have hε2 : 0 < ε ^ 2 := by positivity
  have hAsymm : A.IsSymm := by
    have h := hA.isHermitian
    rwa [Matrix.IsHermitian, Matrix.conjTranspose_eq_transpose_of_trivial] at h
  have hAdet : IsUnit A.det := (Matrix.isUnit_iff_isUnit_det A).mp hA.isUnit
  -- the block-diagonal middle factor is positive definite
  have hD : (fromBlocks A 0 0 (ε ^ 2 • (L - C * A⁻¹ * Cᵀ))).PosDef := by
    refine Matrix.PosDef.of_dotProduct_mulVec_pos ?_ ?_
    · refine Matrix.IsHermitian.fromBlocks hA.isHermitian (Matrix.conjTranspose_zero) ?_
      rw [Matrix.IsHermitian, Matrix.conjTranspose_smul, star_trivial, hL.isHermitian.eq]
    · intro x hx
      obtain ⟨xc, xk, rfl⟩ : ∃ (xc : c → ℝ) (xk : k → ℝ), x = Sum.elim xc xk :=
        ⟨x ∘ Sum.inl, x ∘ Sum.inr, (Sum.elim_comp_inl_inr x).symm⟩
      rw [star_trivial, Matrix.fromBlocks_mulVec, Sum.elim_comp_inl, Sum.elim_comp_inr,
        sumElim_dotProduct_sumElim]
      simp only [Matrix.zero_mulVec, add_zero, zero_add, Matrix.smul_mulVec, dotProduct_smul,
        smul_eq_mul]
      have hc0 : 0 ≤ xc ⬝ᵥ A *ᵥ xc := by
        have h := hA.posSemidef.dotProduct_mulVec_nonneg xc
        rwa [star_trivial] at h
      have hk0 : 0 ≤ xk ⬝ᵥ (L - C * A⁻¹ * Cᵀ) *ᵥ xk := by
        have h := hL.posSemidef.dotProduct_mulVec_nonneg xk
        rwa [star_trivial] at h
      by_cases hxc : xc = 0
      · have hxk : xk ≠ 0 := by
          intro h0
          apply hx
          rw [hxc, h0]
          funext i
          cases i <;> rfl
        have h := hL.dotProduct_mulVec_pos hxk
        rw [star_trivial] at h
        have := mul_pos hε2 h
        linarith
      · have h := hA.dotProduct_mulVec_pos hxc
        rw [star_trivial] at h
        have := mul_nonneg hε2.le hk0
        linarith
  have hinj : Function.Injective
      (fromBlocks (1 : Matrix c c ℝ) 0 (ε • C * A⁻¹) (1 : Matrix k k ℝ)).vecMul :=
    Matrix.vecMul_injective_iff_isUnit.mpr (IsUnit.of_mul_eq_one _ (shear_mul_shear_neg _))
  have h := hD.mul_mul_conjTranspose_same hinj
  rw [Matrix.conjTranspose_eq_transpose_of_trivial,
    ← gram_block_factorisation A C L ε hAsymm hAdet] at h
  exact h

/-- **H11, as a statement about the supremum.** With `A` and `L⊥` positive definite and `ε ≠ 0`,
`d_c A⁻¹ d_cᵀ + ε⁻² w L⊥⁻¹ wᵀ` is the greatest element of `{(d·v)² : vᵀ M v ≤ 1}` for the block
matrix `M = (A, ε Cᵀ; ε C, ε² L)` and `d = (d_c, d_k)`. -/
theorem cond_sq_leak {c k : Type*} [Fintype c] [Fintype k] [DecidableEq c] [DecidableEq k]
    (A : Matrix c c ℝ) (C : Matrix k c ℝ) (L : Matrix k k ℝ) (ε : ℝ)
    (hA : A.PosDef) (hL : (L - C * A⁻¹ * Cᵀ).PosDef) (hε : ε ≠ 0)
    (dc : c → ℝ) (dk : k → ℝ) :
    IsGreatest {x : ℝ | ∃ v : c ⊕ k → ℝ,
        v ⬝ᵥ fromBlocks A (ε • Cᵀ) (ε • C) (ε ^ 2 • L) *ᵥ v ≤ 1 ∧ x = (Sum.elim dc dk ⬝ᵥ v) ^ 2}
      (dc ⬝ᵥ A⁻¹ *ᵥ dc
        + (ε ^ 2)⁻¹ * ((dk - ε • (C *ᵥ (A⁻¹ *ᵥ dc))) ⬝ᵥ
            (L - C * A⁻¹ * Cᵀ)⁻¹ *ᵥ (dk - ε • (C *ᵥ (A⁻¹ *ᵥ dc))))) := by
  rw [← cond_sq_split A C L ε hA hL hε dc dk]
  exact cond_sq_isGreatest _ (gram_block_posDef A C L ε hA hL hε) _

/-! ### H8. The bracket of two null fields is null -/

/-- **H8.** `f` twice continuously differentiable at `x`; `V`, `W` differentiable at `x`; `Df·V`
and `Df·W` vanish at every point near `x`. Then `Df(x)` kills `DW(x)(V x) − DV(x)(W x)`. -/
theorem bracket_null {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] (f : E → F) (V W : E → E) (x : E)
    (hf : ContDiffAt ℝ 2 f x) (hV : DifferentiableAt ℝ V x) (hW : DifferentiableAt ℝ W x)
    (hfV : ∀ᶠ y in 𝓝 x, fderiv ℝ f y (V y) = 0)
    (hfW : ∀ᶠ y in 𝓝 x, fderiv ℝ f y (W y) = 0) :
    fderiv ℝ f x (fderiv ℝ W x (V x) - fderiv ℝ V x (W x)) = 0 := by
  have hdf : DifferentiableAt ℝ (fderiv ℝ f) x :=
    (hf.fderiv_right (m := 1) (by norm_num)).differentiableAt one_ne_zero
  have hsymm : IsSymmSndFDerivAt ℝ f x := hf.isSymmSndFDerivAt (by simp)
  -- differentiate `y ↦ Df(y)(U y) = 0` at `x` in the direction `v`
  have key : ∀ U : E → E, DifferentiableAt ℝ U x → (∀ᶠ y in 𝓝 x, fderiv ℝ f y (U y) = 0) →
      ∀ v : E, fderiv ℝ f x (fderiv ℝ U x v) + fderiv ℝ (fderiv ℝ f) x v (U x) = 0 := by
    intro U hU hfU v
    have h0 : (fun y => fderiv ℝ f y (U y)) =ᶠ[𝓝 x] fun _ => (0 : F) := hfU
    have h1 : fderiv ℝ (fun y => fderiv ℝ f y (U y)) x = 0 := by
      rw [h0.fderiv_eq, fderiv_const_apply]
    rw [fderiv_clm_apply hdf hU] at h1
    have h2 := congrArg (fun T : E →L[ℝ] F => T v) h1
    simpa using h2
  have e1 := key V hV hfV (W x)
  have e2 := key W hW hfW (V x)
  rw [map_sub, eq_neg_of_add_eq_zero_left e1, eq_neg_of_add_eq_zero_left e2,
    hsymm (V x) (W x), sub_self]

/-- **H8 with Mathlib's bracket.** `VectorField.lieBracket ℝ V W x` is by definition
`DW(x)(V x) − DV(x)(W x)`. -/
theorem bracket_null_lieBracket {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] (f : E → F) (V W : E → E) (x : E)
    (hf : ContDiffAt ℝ 2 f x) (hV : DifferentiableAt ℝ V x) (hW : DifferentiableAt ℝ W x)
    (hfV : ∀ᶠ y in 𝓝 x, fderiv ℝ f y (V y) = 0)
    (hfW : ∀ᶠ y in 𝓝 x, fderiv ℝ f y (W y) = 0) :
    fderiv ℝ f x (VectorField.lieBracket ℝ V W x) = 0 :=
  bracket_null f V W x hf hV hW hfV hfW

end ReductionHub

/-! ### Receipts: every name resolves (the compile log shows these lines), and the axioms -/

-- For printing only: the `#check` lines below then show `ᵀ`, `*ᵥ`, `𝓝` as the statements do.
open MeasureTheory Matrix Topology

#check @ReductionHub.law_of_invariant_statistic_of_equivariant
#check @ReductionHub.law_of_invariant_statistic_const_on_orbit
#check @ReductionHub.orbit_subset_fibre_of_law
#check @ReductionHub.const_along_null_curve
#check @ReductionHub.const_along_null_curve_Ioo
#check @ReductionHub.ker_stack_eq_iInf
#check @ReductionHub.mem_ker_stack_iff
#check @ReductionHub.ker_gram_eq_ker
#check @ReductionHub.ker_le_ker_pullback_information
#check @ReductionHub.ker_pullback_information
#check @ReductionHub.ker_pullback_information_of_posSemidef
#check @ReductionHub.ker_pullback_information_needs_positivity
#check @ReductionHub.cond_sq_isGreatest
#check @ReductionHub.cond_sq_eq_inv_form
#check @ReductionHub.cond_eq_sqrt_inv_gram
#check @ReductionHub.shear_mul_shear_neg
#check @ReductionHub.shear_neg_mul_shear
#check @ReductionHub.gram_block_factorisation
#check @ReductionHub.cond_sq_split_of_isUnit
#check @ReductionHub.cond_sq_split
#check @ReductionHub.gram_block_posDef
#check @ReductionHub.cond_sq_leak
#check @ReductionHub.bracket_null
#check @ReductionHub.bracket_null_lieBracket

/-- info: 'ReductionHub.law_of_invariant_statistic_of_equivariant' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms ReductionHub.law_of_invariant_statistic_of_equivariant

/-- info: 'ReductionHub.law_of_invariant_statistic_const_on_orbit' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms ReductionHub.law_of_invariant_statistic_const_on_orbit

/-- info: 'ReductionHub.orbit_subset_fibre_of_law' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms ReductionHub.orbit_subset_fibre_of_law

/-- info: 'ReductionHub.const_along_null_curve' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms ReductionHub.const_along_null_curve

/-- info: 'ReductionHub.const_along_null_curve_Ioo' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms ReductionHub.const_along_null_curve_Ioo

/-- info: 'ReductionHub.ker_stack_eq_iInf' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms ReductionHub.ker_stack_eq_iInf

/-- info: 'ReductionHub.mem_ker_stack_iff' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms ReductionHub.mem_ker_stack_iff

/-- info: 'ReductionHub.ker_gram_eq_ker' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms ReductionHub.ker_gram_eq_ker

/-- info: 'ReductionHub.ker_le_ker_pullback_information' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms ReductionHub.ker_le_ker_pullback_information

/-- info: 'ReductionHub.ker_pullback_information' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms ReductionHub.ker_pullback_information

/-- info: 'ReductionHub.ker_pullback_information_of_posSemidef' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms ReductionHub.ker_pullback_information_of_posSemidef

/-- info: 'ReductionHub.ker_pullback_information_needs_positivity' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms ReductionHub.ker_pullback_information_needs_positivity

/-- info: 'ReductionHub.cond_sq_isGreatest' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms ReductionHub.cond_sq_isGreatest

/-- info: 'ReductionHub.cond_sq_eq_inv_form' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms ReductionHub.cond_sq_eq_inv_form

/-- info: 'ReductionHub.cond_eq_sqrt_inv_gram' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms ReductionHub.cond_eq_sqrt_inv_gram

/-- info: 'ReductionHub.shear_mul_shear_neg' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms ReductionHub.shear_mul_shear_neg

/-- info: 'ReductionHub.shear_neg_mul_shear' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms ReductionHub.shear_neg_mul_shear

/-- info: 'ReductionHub.gram_block_factorisation' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms ReductionHub.gram_block_factorisation

/-- info: 'ReductionHub.cond_sq_split_of_isUnit' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms ReductionHub.cond_sq_split_of_isUnit

/-- info: 'ReductionHub.cond_sq_split' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms ReductionHub.cond_sq_split

/-- info: 'ReductionHub.gram_block_posDef' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms ReductionHub.gram_block_posDef

/-- info: 'ReductionHub.cond_sq_leak' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms ReductionHub.cond_sq_leak

/-- info: 'ReductionHub.bracket_null' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms ReductionHub.bracket_null

/-- info: 'ReductionHub.bracket_null_lieBracket' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms ReductionHub.bracket_null_lieBracket
