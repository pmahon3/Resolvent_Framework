/-
The dual structure of the compatible set and of the condition number of a claim in
`~/Research/Statistics/identification-through-reduction/paper/core.tex` (Definition 1,
`eq:beta`; §2.2, `eq:tube`; Definition 2, `eq:condg`; Lemma 1(b), `lem:bound`). Written against the
paper of 2026-12-02; the places named below were brought up to the paper of 2026-12-08, in which
Lemma 1 has three parts and the sentences this file backs are in its part (b). The labels are unchanged.
The claims are the hand claims of that project's `doc/LOG.md`, entry 2026-12-02 ("the dual
structure"), numbered D1–D6 in the request for this file. Statement-audit cards:
`~/Research/Statistics/identification-through-reduction/notes/LEAN_CARDS_dual_2026-12-02.md`.

No project file is imported and no definition is introduced. Every statement uses Mathlib's
objects only. Representability of `ℓ` through `J` is written inline as
`∃ w, ∀ v, ℓ v = inner ℝ w (J v)`.

Paper notation. The binding function F = φ ∘ Ψ is any map `F : Θ → V` into a pseudo-metric space
`V` (ℝᵏ with its norm); `z : V` is the data value φ(y); `U : ℝ` is the data uncertainty; `ρ` is
the reduction and `φ'` the reduced observable. In D5–D6, `J : E →L[ℝ] F` plays the Jacobian of the
binding function at a point and `ℓ : E →L[ℝ] ℝ` the differential Dg of a scalar claim; `E` and `F`
are real inner product spaces (Definition 2: "Let the norms come from inner products").

What is checked, and what each item backs. "No sentence" means no sentence of core.tex asserts it;
the item then backs only the LOG's hand claim, quoted.

* D1. No sentence. LOG: "image and preimage are adjoint, f₊A ⊆ B ⟺ A ⊆ f*B, so Θ_U(y) is the
  largest set of models whose predictions all lie in the disc".
  - `image_subset_iff_subset_preimage` (Mathlib `Set.image_subset_iff`).
  - `galoisConnection_image_preimage` (Mathlib `Set.image_preimage`).
  - `preimage_isGreatest`: `f ⁻¹' B` is the greatest `A` with `f '' A ⊆ B`.
  - `compatible_isGreatest` (D1 with D3): `{θ | dist (F θ) z ≤ U}` is the greatest `A` with
    `F '' A ⊆ closedBall z U`; the LOG's "largest set" sentence.
* D2. `eq:tube`, and the diagram after it, "with each set in the bottom row the inverse image of
  the next".
  - `preimage_comp_eq` (Mathlib `Set.preimage_comp`).
  - `tube_eq`: `{θ | dist ((φ' ∘ ρ) θ) z ≤ U} = ρ ⁻¹' (φ' ⁻¹' closedBall z U)`.
* D3. `eq:beta`, its second equality, and "The level set gives way to the inverse image of the
  ball about the data."
  - `compatible_eq_preimage`: metric form.
  - `compatible_eq_preimage_norm`: norm form `‖F θ - z‖ ≤ U`, as `eq:beta` writes it.
* D4. No sentence. LOG: "preimage preserves intersections and image does not".
  - D4a `preimage_iInter_eq`, `preimage_iUnion_eq`, `preimage_compl_eq` (Mathlib
    `Set.preimage_iInter`, `Set.preimage_iUnion`, `Set.preimage_compl`).
  - D4b `image_inter_subset_inter` (Mathlib `Set.image_inter_subset`);
    `image_inter_ssubset_example`: strict (`⊂`) for the constant map `Bool → Unit` on `{true}`
    and `{false}`; `image_iUnion_eq` (Mathlib `Set.image_iUnion`): image does keep unions.
  - D4c `admitted_iInter`: the same statement as `preimage_iInter_eq`, named for its reading.
    `admitted_together_eq_preimage_pi` (§3, "the models the records admit together are
    Θ_adm ∩ ⋂_k Θ_{U_k}(y_k)", without Θ_adm): with a binding function `F i` per condition,
    `⋂ i, F i ⁻¹' B i` is the preimage of the box `univ.pi B` under `θ ↦ (F i θ)_i`.
* D5. Definition 2 (`eq:condg`) for a scalar claim. Lemma 1(b), first sentence, "At a point. κ_g is
  finite exactly when Dg vanishes on ker J", and its proof step "If Dg v ≠ 0 for some v ∈ ker J
  ... κ_g = ∞". LOG: "κ_g = sup{|Dg v| : ‖Jv‖ ≤ 1} = min{‖w‖ : Jᵀw = Dgᵀ}, ∞ when no w" and
  "local identification is Dg in the image of Jᵀ".
  - D5a `weak_duality`.
  - D5b `attainment`; `w₀` is the orthogonal projection of `w` onto `range J`, and `w₀ = 0` is
    handled as its own case.
  - `sup_eq_min` (D5a with D5b): one number is the greatest element of `{|ℓ v| : ‖J v‖ ≤ 1}` and
    the least element of `{‖w‖ : w represents ℓ}`.
  - D5c `unbounded_of_ker`.
  - D5d `ker_of_representable` (→) and `representable_iff_ker` (↔), with the helper
    `riesz_on_submodule`. The matrix form of the same fact is
    `LocalIdentification.ker_le_iff_mem_rowspan`.
  - `bddAbove_iff_ker` (D5a, c, d): `{|ℓ v| : ‖J v‖ ≤ 1}` is bounded above iff `ℓ` vanishes on
    `ker J`; the scalar case of Lemma 1(b)'s first sentence.
* D6. No sentence; request D6 (the pulled-back metric). Nearest text: the convention
  "let ‖JΔθ‖² = Δθᵀ I₁ Δθ" at the end of §1.4 and in §4.3. It sets more than this item has (the form
  is I₁, a Fisher information), and that is not checked. The display `eq:jointmetric`, which this
  item also named, was removed from the paper on 2026-12-06.
  - `norm_sq_eq_inner_adjoint_comp`: `‖J v‖ ^ 2 = ⟪v, (J† ∘ J) v⟫`.

D1–D4 and D6 restate Mathlib lemmas or follow from them in a line; nothing in them is new.

What is not checked.
* Claims with values in ℝ^q, q > 1: D5 is for a scalar claim only; the form for q > 1 is not
  stated.
* From the LOG: κ_g² = Dg (JᵀJ)⁺ Dgᵀ (for JᵀJ invertible, the second sentence of Lemma 1(b), see
  `ReductionHub.cond_sq_eq_inv_form`); "A_ρ is the image of the pullback ρ*". From the paper: the
  bounds of Lemma 1(c) (`eq:settled`, `eq:forward`, `eq:forwardg`, `eq:forwardrho`), the sorting
  statement of Lemma 1(a) (see `LocalFibres.lean`), and anything "to first order".
* Nothing ties `J` and `ℓ` to derivatives; they are abstract continuous linear maps. Nothing ties
  the inner product of `F` to I₁ or to a Fisher information: D6 holds for whatever inner products
  `E` and `F` carry.
* ε = 0 is built into D2: the binding function is exactly `φ' ∘ ρ`.

Weakened: nothing; D5d is proved in both directions. Route changed for D5d: Riesz on the subspace
`range J` itself (`InnerProductSpace.toDual ℝ K`) failed to synthesise `CompleteSpace ↥K` under
`lake env lean` with its default options (not tried with the `lakefile.toml` options), so
`riesz_on_submodule` extends the functional to `F` through the orthogonal projection onto `K` and
applies Riesz on `F`.
Stronger than requested: `E` need not be finite-dimensional anywhere. `F` is assumed
finite-dimensional only in `attainment`, `sup_eq_min`, `riesz_on_submodule`,
`representable_iff_ker` and `bddAbove_iff_ker`; D6 assumes only that `E` and `F` are complete.
Added beyond the request: `galoisConnection_image_preimage`, `compatible_isGreatest`,
`compatible_eq_preimage_norm`, `image_iUnion_eq`, `admitted_together_eq_preimage_pi`, `sup_eq_min`,
`bddAbove_iff_ker`, and the helper `riesz_on_submodule`.

Compiling this file is not the statement audit of
`~/Research/Mathematics/Resolvent_Framework/notes/programme/WORKFLOW.md` (§ Lean as verification).
The cards are written; no one has yet read these statements against the sentences they are for.
-/
import Mathlib.Data.Set.Lattice.Image
import Mathlib.Topology.MetricSpace.Pseudo.Defs
import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Analysis.InnerProductSpace.Projection.Basic
import Mathlib.Analysis.Normed.Module.FiniteDimension

namespace DualStructure

open Set

section Sets

variable {α β γ : Type*}

/-! ### D1. Image and preimage form a Galois connection. -/

/-- D1: `f '' A ⊆ B ↔ A ⊆ f ⁻¹' B`. -/
theorem image_subset_iff_subset_preimage (f : α → β) (A : Set α) (B : Set β) :
    f '' A ⊆ B ↔ A ⊆ f ⁻¹' B :=
  Set.image_subset_iff

/-- D1, bundled: image is left adjoint to preimage. -/
theorem galoisConnection_image_preimage (f : α → β) :
    GaloisConnection (Set.image f) (Set.preimage f) :=
  Set.image_preimage

/-- D1: `f ⁻¹' B` is the greatest `A` with `f '' A ⊆ B`. -/
theorem preimage_isGreatest (f : α → β) (B : Set β) :
    IsGreatest {A : Set α | f '' A ⊆ B} (f ⁻¹' B) :=
  ⟨Set.image_preimage_subset f B, fun _ hA => Set.image_subset_iff.mp hA⟩

/-! ### D2. Preimage is contravariant. -/

/-- D2: `(g ∘ f) ⁻¹' B = f ⁻¹' (g ⁻¹' B)`. -/
theorem preimage_comp_eq (f : α → β) (g : β → γ) (B : Set γ) :
    (g ∘ f) ⁻¹' B = f ⁻¹' (g ⁻¹' B) :=
  Set.preimage_comp

/-- D2, paper instance (eq:tube): with binding function `φ' ∘ ρ`, the models within `U` of the
data value `z` are the preimage under `ρ` of the preimage under `φ'` of the closed ball. -/
theorem tube_eq {Θ C V : Type*} [PseudoMetricSpace V] (ρ : Θ → C) (φ' : C → V) (z : V)
    (U : ℝ) :
    {θ | dist ((φ' ∘ ρ) θ) z ≤ U} = ρ ⁻¹' (φ' ⁻¹' Metric.closedBall z U) := by
  ext θ
  simp [Metric.mem_closedBall]

/-! ### D3. The compatible set is a preimage. -/

/-- D3 (eq:beta), metric form. -/
theorem compatible_eq_preimage {Θ V : Type*} [PseudoMetricSpace V] (F : Θ → V) (z : V) (U : ℝ) :
    {θ | dist (F θ) z ≤ U} = F ⁻¹' Metric.closedBall z U := by
  ext θ
  simp [Metric.mem_closedBall]

/-- D3 (eq:beta), norm form, as the paper writes it: `‖Δφ(θ)‖ ≤ U` with
`Δφ(θ) = F θ - z`. -/
theorem compatible_eq_preimage_norm {Θ V : Type*} [SeminormedAddCommGroup V] (F : Θ → V) (z : V)
    (U : ℝ) :
    {θ | ‖F θ - z‖ ≤ U} = F ⁻¹' Metric.closedBall z U := by
  ext θ
  simp [Metric.mem_closedBall, dist_eq_norm]

/-- D1 with D3: the compatible set is the largest set of models whose predictions all lie in
the ball. -/
theorem compatible_isGreatest {Θ V : Type*} [PseudoMetricSpace V] (F : Θ → V) (z : V) (U : ℝ) :
    IsGreatest {A : Set Θ | F '' A ⊆ Metric.closedBall z U} {θ | dist (F θ) z ≤ U} := by
  rw [compatible_eq_preimage]
  exact preimage_isGreatest F (Metric.closedBall z U)

/-! ### D4. Preimage is a complete Boolean-algebra homomorphism; image is not. -/

/-- D4a: preimage commutes with arbitrary intersections. -/
theorem preimage_iInter_eq {ι : Sort*} (f : α → β) (B : ι → Set β) :
    f ⁻¹' (⋂ i, B i) = ⋂ i, f ⁻¹' (B i) :=
  Set.preimage_iInter

/-- D4a: preimage commutes with arbitrary unions. -/
theorem preimage_iUnion_eq {ι : Sort*} (f : α → β) (B : ι → Set β) :
    f ⁻¹' (⋃ i, B i) = ⋃ i, f ⁻¹' (B i) :=
  Set.preimage_iUnion

/-- D4a: preimage commutes with complement. -/
theorem preimage_compl_eq (f : α → β) (B : Set β) :
    f ⁻¹' Bᶜ = (f ⁻¹' B)ᶜ :=
  Set.preimage_compl

/-- D4b: the image of an intersection lies in the intersection of the images. -/
theorem image_inter_subset_inter (f : α → β) (A A' : Set α) :
    f '' (A ∩ A') ⊆ f '' A ∩ f '' A' :=
  Set.image_inter_subset f A A'

/-- D4b: image does commute with arbitrary unions (it is a left adjoint). -/
theorem image_iUnion_eq {ι : Sort*} (f : α → β) (A : ι → Set α) :
    f '' (⋃ i, A i) = ⋃ i, f '' (A i) :=
  Set.image_iUnion

/-- D4b: the inclusion can be strict. The constant map on `Bool` sends the disjoint sets
`{true}` and `{false}` to the same point. -/
theorem image_inter_ssubset_example :
    (fun _ : Bool => ()) '' ({true} ∩ {false}) ⊂
      (fun _ : Bool => ()) '' {true} ∩ (fun _ : Bool => ()) '' {false} := by
  refine ⟨Set.image_inter_subset _ _ _, fun h => ?_⟩
  have hmem : () ∈ (fun _ : Bool => ()) '' ({true} ∩ {false} : Set Bool) :=
    h ⟨⟨true, rfl, rfl⟩, ⟨false, rfl, rfl⟩⟩
  obtain ⟨b, ⟨h1, h2⟩, -⟩ := hmem
  rw [Set.mem_singleton_iff] at h1 h2
  exact Bool.noConfusion (h1.symm.trans h2)

/-- D4c: intersecting admitted sets is pulling back the intersection of the constraints. -/
theorem admitted_iInter {ι : Sort*} (f : α → β) (B : ι → Set β) :
    f ⁻¹' (⋂ i, B i) = ⋂ i, f ⁻¹' (B i) :=
  Set.preimage_iInter

/-- D4c, family form (§3, "the models the records admit together"): with a binding function
`F i` per condition, the intersection of the admitted sets is the preimage of the box
`∏ i, B i` under the joint binding function `θ ↦ (F i θ)_i`. -/
theorem admitted_together_eq_preimage_pi {ι Θ : Type*} {V : ι → Type*} (F : ∀ i, Θ → V i)
    (B : ∀ i, Set (V i)) :
    ⋂ i, F i ⁻¹' B i = (fun θ i => F i θ) ⁻¹' Set.univ.pi B := by
  ext θ
  simp

end Sets

/-! ### D5, D6. Duality for the condition number of a scalar claim. -/

section Duality

variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F]

/-- D5a, weak duality. -/
theorem weak_duality (J : E →L[ℝ] F) (ℓ : E →L[ℝ] ℝ) (w : F)
    (hw : ∀ v, ℓ v = inner ℝ w (J v)) :
    ∀ v, ‖J v‖ ≤ 1 → |ℓ v| ≤ ‖w‖ := by
  intro v hv
  rw [hw v]
  calc |inner ℝ w (J v)| ≤ ‖w‖ * ‖J v‖ := abs_real_inner_le_norm _ _
    _ ≤ ‖w‖ * 1 := mul_le_mul_of_nonneg_left hv (norm_nonneg _)
    _ = ‖w‖ := mul_one _

/-- D5b, attainment. -/
theorem attainment [FiniteDimensional ℝ F] (J : E →L[ℝ] F) (ℓ : E →L[ℝ] ℝ) (w : F)
    (hw : ∀ v, ℓ v = inner ℝ w (J v)) :
    ∃ w₀ : F, (∀ v, ℓ v = inner ℝ w₀ (J v)) ∧
      ∃ v₀ : E, ‖J v₀‖ ≤ 1 ∧ |ℓ v₀| = ‖w₀‖ := by
  set K : Submodule ℝ F := LinearMap.range (J : E →ₗ[ℝ] F) with hK
  set w₀ : F := K.starProjection w with hw₀
  have hrep : ∀ v, ℓ v = inner ℝ w₀ (J v) := by
    intro v
    rw [hw v]
    have h1 : w - w₀ ∈ Kᗮ := K.sub_starProjection_mem_orthogonal w
    have h2 : J v ∈ K := LinearMap.mem_range_self (J : E →ₗ[ℝ] F) v
    have h3 : inner ℝ (J v) (w - w₀) = (0 : ℝ) := Submodule.inner_right_of_mem_orthogonal h2 h1
    rw [inner_sub_right, sub_eq_zero] at h3
    rw [real_inner_comm, h3, real_inner_comm]
  refine ⟨w₀, hrep, ?_⟩
  by_cases h0 : w₀ = 0
  · exact ⟨0, by simp, by simp [h0]⟩
  · obtain ⟨u, hu'⟩ : w₀ ∈ K := K.starProjection_apply_mem w
    have hu : J u = w₀ := hu'
    have hn : 0 < ‖w₀‖ := norm_pos_iff.mpr h0
    refine ⟨‖w₀‖⁻¹ • u, ?_, ?_⟩
    · rw [map_smul, hu, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hn.ne']
    · rw [hrep, map_smul, hu, real_inner_smul_right, real_inner_self_eq_norm_sq,
        abs_of_nonneg (by positivity)]
      field_simp

/-- D5a + D5b together: the supremum `sup {|ℓ v| : ‖J v‖ ≤ 1}` is attained, and equals the
least norm of a representing `w`. -/
theorem sup_eq_min [FiniteDimensional ℝ F] (J : E →L[ℝ] F) (ℓ : E →L[ℝ] ℝ) (w : F)
    (hw : ∀ v, ℓ v = inner ℝ w (J v)) :
    ∃ m : ℝ, IsGreatest {r | ∃ v, ‖J v‖ ≤ 1 ∧ r = |ℓ v|} m ∧
      IsLeast {r | ∃ w' : F, (∀ v, ℓ v = inner ℝ w' (J v)) ∧ r = ‖w'‖} m := by
  obtain ⟨w₀, hrep, v₀, hv₀, heq⟩ := attainment J ℓ w hw
  refine ⟨‖w₀‖, ⟨⟨v₀, hv₀, heq.symm⟩, ?_⟩, ⟨⟨w₀, hrep, rfl⟩, ?_⟩⟩
  · rintro r ⟨v, hv, rfl⟩
    exact weak_duality J ℓ w₀ hrep v hv
  · rintro r ⟨w', hw', rfl⟩
    rw [← heq]
    exact weak_duality J ℓ w' hw' v₀ hv₀

/-- D5c: a kernel direction on which `ℓ` is nonzero makes the supremum unbounded. -/
theorem unbounded_of_ker (J : E →L[ℝ] F) (ℓ : E →L[ℝ] ℝ) (v : E) (hJ : J v = 0)
    (hℓ : ℓ v ≠ 0) :
    ∀ M : ℝ, ∃ v' : E, ‖J v'‖ ≤ 1 ∧ M < |ℓ v'| := by
  intro M
  have hpos : 0 < |ℓ v| := abs_pos.mpr hℓ
  refine ⟨((|M| + 1) / |ℓ v|) • v, ?_, ?_⟩
  · simp [hJ]
  · rw [map_smul, smul_eq_mul, abs_mul, abs_div, abs_abs, div_mul_cancel₀ _ hpos.ne',
      abs_of_pos (by positivity)]
    linarith [le_abs_self M]

/-- D5d, easy direction: a representable `ℓ` vanishes on `ker J`. -/
theorem ker_of_representable (J : E →L[ℝ] F) (ℓ : E →L[ℝ] ℝ)
    (h : ∃ w : F, ∀ v, ℓ v = inner ℝ w (J v)) :
    ∀ v, J v = 0 → ℓ v = 0 := by
  obtain ⟨w, hw⟩ := h
  intro v hv
  rw [hw v, hv, inner_zero_right]

/-- Helper for D5d: a linear functional on a subspace `K` of a finite-dimensional `F` is
`y ↦ ⟪u, y⟫` for some `u : F` (Riesz on `F`, after extending through the projection onto `K`). -/
theorem riesz_on_submodule [FiniteDimensional ℝ F] (K : Submodule ℝ F) (f : K →ₗ[ℝ] ℝ) :
    ∃ u : F, ∀ y : K, f y = inner ℝ u (y : F) := by
  -- extend `f` to `F` through the orthogonal projection onto `K`, then Riesz on `F`
  let f' : StrongDual ℝ F :=
    LinearMap.toContinuousLinearMap (f.comp (K.orthogonalProjection : F →ₗ[ℝ] K))
  refine ⟨(InnerProductSpace.toDual ℝ F).symm f', fun y => ?_⟩
  rw [InnerProductSpace.toDual_symm_apply]
  simp [f', Submodule.orthogonalProjection_mem_subspace_eq_self]

/-- D5d: `ℓ` is representable through `J` iff it vanishes on `ker J`. -/
theorem representable_iff_ker [FiniteDimensional ℝ F] (J : E →L[ℝ] F) (ℓ : E →L[ℝ] ℝ) :
    (∃ w : F, ∀ v, ℓ v = inner ℝ w (J v)) ↔ ∀ v, J v = 0 → ℓ v = 0 := by
  refine ⟨ker_of_representable J ℓ, fun hker => ?_⟩
  set K : Submodule ℝ F := LinearMap.range (J : E →ₗ[ℝ] F) with hK
  -- `J` onto its range, as a linear map
  let Jr : E →ₗ[ℝ] K := (J : E →ₗ[ℝ] F).rangeRestrict
  have hJr : LinearMap.range Jr = ⊤ := LinearMap.range_rangeRestrict _
  obtain ⟨s, hs⟩ := LinearMap.exists_rightInverse_of_surjective Jr hJr
  -- `ℓ` factored through the range: `f (J v) = ℓ v`
  let f : K →ₗ[ℝ] ℝ := (ℓ : E →ₗ[ℝ] ℝ).comp s
  have hf : ∀ v, f (Jr v) = ℓ v := by
    intro v
    have hJs : J (s (Jr v) - v) = 0 := by
      have : Jr (s (Jr v)) = Jr v := by
        simpa using LinearMap.congr_fun hs (Jr v)
      have h' : (Jr (s (Jr v)) : F) = (Jr v : F) := by rw [this]
      simpa [Jr, sub_eq_zero] using h'
    have := hker _ hJs
    simpa [f, sub_eq_zero] using this
  -- Riesz on the range
  obtain ⟨u, hu⟩ := riesz_on_submodule K f
  refine ⟨u, fun v => ?_⟩
  rw [← hf v, hu]
  rfl

/-- D5a–d together, as Lemma 1(b) states it for a scalar claim: the supremum is bounded iff `ℓ`
vanishes on `ker J`. -/
theorem bddAbove_iff_ker [FiniteDimensional ℝ F] (J : E →L[ℝ] F) (ℓ : E →L[ℝ] ℝ) :
    BddAbove {r | ∃ v, ‖J v‖ ≤ 1 ∧ r = |ℓ v|} ↔ ∀ v, J v = 0 → ℓ v = 0 := by
  constructor
  · rintro ⟨M, hM⟩ v hJ
    by_contra hℓ
    obtain ⟨v', hv', hlt⟩ := unbounded_of_ker J ℓ v hJ hℓ M
    exact absurd (hM ⟨v', hv', rfl⟩) (not_le.mpr hlt)
  · intro hker
    obtain ⟨w, hw⟩ := (representable_iff_ker J ℓ).mpr hker
    exact ⟨‖w‖, by rintro r ⟨v, hv, rfl⟩; exact weak_duality J ℓ w hw v hv⟩

/-- D6: the pulled-back metric. -/
theorem norm_sq_eq_inner_adjoint_comp [CompleteSpace E] [CompleteSpace F] (J : E →L[ℝ] F)
    (v : E) :
    ‖J v‖ ^ 2 = inner ℝ v (((ContinuousLinearMap.adjoint J).comp J) v) := by
  rw [ContinuousLinearMap.comp_apply, ContinuousLinearMap.adjoint_inner_right,
    real_inner_self_eq_norm_sq]

end Duality

/-! ### Axioms, as failing tests. -/

/-- info: 'DualStructure.image_subset_iff_subset_preimage' depends on axioms: [propext, Quot.sound] -/
#guard_msgs in
#print axioms image_subset_iff_subset_preimage
/-- info: 'DualStructure.galoisConnection_image_preimage' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms galoisConnection_image_preimage
/-- info: 'DualStructure.preimage_isGreatest' depends on axioms: [propext, Quot.sound] -/
#guard_msgs in
#print axioms preimage_isGreatest
/-- info: 'DualStructure.preimage_comp_eq' does not depend on any axioms -/
#guard_msgs in
#print axioms preimage_comp_eq
/-- info: 'DualStructure.tube_eq' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms tube_eq
/-- info: 'DualStructure.compatible_eq_preimage' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms compatible_eq_preimage
/-- info: 'DualStructure.compatible_eq_preimage_norm' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms compatible_eq_preimage_norm
/-- info: 'DualStructure.compatible_isGreatest' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms compatible_isGreatest
/-- info: 'DualStructure.preimage_iInter_eq' depends on axioms: [propext, Quot.sound] -/
#guard_msgs in
#print axioms preimage_iInter_eq
/-- info: 'DualStructure.preimage_iUnion_eq' depends on axioms: [propext, Quot.sound] -/
#guard_msgs in
#print axioms preimage_iUnion_eq
/-- info: 'DualStructure.preimage_compl_eq' does not depend on any axioms -/
#guard_msgs in
#print axioms preimage_compl_eq
/-- info: 'DualStructure.image_inter_subset_inter' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms image_inter_subset_inter
/-- info: 'DualStructure.image_iUnion_eq' depends on axioms: [propext, Quot.sound] -/
#guard_msgs in
#print axioms image_iUnion_eq
/-- info: 'DualStructure.image_inter_ssubset_example' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms image_inter_ssubset_example
/-- info: 'DualStructure.admitted_iInter' depends on axioms: [propext, Quot.sound] -/
#guard_msgs in
#print axioms admitted_iInter
/-- info: 'DualStructure.admitted_together_eq_preimage_pi' depends on axioms: [propext, Quot.sound] -/
#guard_msgs in
#print axioms admitted_together_eq_preimage_pi
/-- info: 'DualStructure.weak_duality' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms weak_duality
/-- info: 'DualStructure.attainment' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms attainment
/-- info: 'DualStructure.sup_eq_min' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms sup_eq_min
/-- info: 'DualStructure.unbounded_of_ker' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms unbounded_of_ker
/-- info: 'DualStructure.ker_of_representable' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms ker_of_representable
/-- info: 'DualStructure.riesz_on_submodule' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms riesz_on_submodule
/-- info: 'DualStructure.representable_iff_ker' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms representable_iff_ker
/-- info: 'DualStructure.bddAbove_iff_ker' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms bddAbove_iff_ker
/-- info: 'DualStructure.norm_sq_eq_inner_adjoint_comp' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms norm_sq_eq_inner_adjoint_comp

end DualStructure
