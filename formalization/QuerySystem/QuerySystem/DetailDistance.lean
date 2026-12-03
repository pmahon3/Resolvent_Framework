/-
How far a claim is from being identified through a reduction, in the sup norm. The claims are
(F2) and (F4) of `~/Research/Statistics/identification-through-reduction/notes/CORE_SUBSTRUCTURE_2026-12-02.md`
(⟦HAND⟧, reviewed: false) and the third question under its Q2 ("Under a change of reduction: is there
an order on reductions by how much detail they absorb?"), numbered Q2a–Q2c in the request for this
file (2026-12-02). Statement-audit cards:
`~/Research/Statistics/identification-through-reduction/notes/LEAN_CARDS_q2_2026-12-02.md`.

No project file is imported and no definition is introduced. Every statement uses Mathlib's
objects only.

Notation. `ρ : Θ → C` is any function (the reduction). The fibre over `c` is `ρ ⁻¹' {c}`; it is
empty when `c` is not in the image of `ρ`. A claim is `g : Θ → ℝ`. A fibre-constant function is
`g' ∘ ρ` for some `g' : C → ℝ` (the identified algebra A_ρ of the note, written inline; it is not
tied here to `IdentifiedAlgebra.lean`). The diameter is `Metric.diam`, and
`D = ⨆ c, Metric.diam (g '' (ρ ⁻¹' {c}))` is the supremum of the fibre diameters. The sup-norm error of
`g'` is rendered as a bound: `M` is an achievable error when `∀ θ, |g θ - g' (ρ θ)| ≤ M` for some
`g'`. The real `⨆ θ, |g θ - g' (ρ θ)|` is not used, because a real `⨆` of an unbounded family is 0.

What is checked, and what each item backs.

* Q2a. (F2): "dist_∞(g, A_ρ) = ½ · sup_c diam g(ρ⁻¹(c))", and "On each fibre the best constant is
  the midpoint, and its error is half the oscillation." Nearest sentence of `paper/core.tex`: §3.7,
  "That the details make no difference to g then reads, against an allowance m,
  diam g(ρ⁻¹(ρ(θ))) ≤ m"; this file ties that allowance to a sup-norm distance m/2. No sentence of
  core.tex asserts the distance.
  - `diam_eq_sSup_sub_sInf`: in ℝ, the diameter of a set bounded above and below is sup − inf
    (Mathlib `Real.diam_eq`); the link to the oscillation.
  - `half_diam_fibre_le`: on one fibre, any constant within `M ≥ 0` of `g` has `diam / 2 ≤ M`.
  - `half_iSup_diam_le` (lower bound): every `g'` with error at most `M` everywhere has `D / 2 ≤ M`.
  - `exists_error_gt` (request (i)): for every `g'` and `η > 0` some `θ` has error `> D / 2 - η`.
  - `midpoint_error_le` (request (ii)): the per-fibre midpoint `(sSup + sInf) / 2` has error at
    most `D / 2` at every `θ`.
  - `isLeast_uniformError` (both together): `D / 2` is the least achievable error.
* Q2b. (F4): "If ‖g − g′∘ρ‖_∞ ≤ δ, then ... diam g(Θ_U(y)) ≤ diam g′(φ′*(B_{U+ε})) + 2δ", without
  the leak step (S4): the set is any `S`, or any `S` inside a tube `ρ ⁻¹' T`.
  - `diam_image_le_add`: `diam (g '' S) ≤ diam (g' '' (ρ '' S)) + 2 * δ`.
  - `diam_le_add_of_subset_preimage`: the same with `S ⊆ ρ ⁻¹' T` and `g' '' T` on the right.
  - `diam_preimage_le_add`: the instance `S = ρ ⁻¹' T` (the request's tube form).
* Q2c. The CORE note's Q2 question on an order on reductions; no claim is made there. Nearest
  sentence of core.tex: §4, "diam g(F(θ)) ≤ diam g(ρ_k⁻¹(ρ_k(θ))), so a further condition or
  constraint can only shrink it" (a joint fibre, not a factorisation; not what is checked here).
  Throughout `ρ₁ = h ∘ ρ₂`: `ρ₂` is the finer reduction.
  - `fibreConstant_mono`: every `g' ∘ ρ₁` is some `g'' ∘ ρ₂`.
  - `exists_same_error`: for every `g'₁` some `g'₂` (in the proof `g'₁ ∘ h`) has the same error at
    every `θ`.
  - `uniformErrors_mono`: the achievable errors for `ρ₁` are achievable for `ρ₂`.
  - `fibre_subset_fibre`: the `ρ₂`-fibre over `c` lies in the `ρ₁`-fibre over `h c`.
  - `diam_fibre_mono`: so the diameter of `g` over it is no larger.
  - `iSup_diam_mono`: so `D` for `ρ₂` is at most `D` for `ρ₁`.

Weakened: nothing asked for is weakened. Changed from the request:
* The sup error is a bound (above). The request's (i) is stated as `exists_error_gt`, its (ii) as
  `midpoint_error_le`, and both as `isLeast_uniformError`.
* `[Nonempty Θ]` is assumed in `half_iSup_diam_le`, `exists_error_gt` and `isLeast_uniformError`.
  For empty `Θ`, `D = 0` and every `M`, negative ones too, is an achievable error, so the three are
  false there. The per-fibre `half_diam_fibre_le` assumes `0 ≤ M` instead; that matters only for an
  empty fibre.
* Stronger than requested: `half_diam_fibre_le` needs the error bound only on the one fibre;
  `diam_image_le_add` and `diam_le_add_of_subset_preimage` need it only on `S`
  (`diam_preimage_le_add` takes it for all `θ`, as requested); `exists_error_gt` has strict `<`.
  The lower bounds need no boundedness of `g`.
* Empty fibres: `g '' ∅ = ∅`, whose diameter is 0, so they add nothing to `D`; the midpoint `g'`
  takes the value `(sSup ∅ + sInf ∅) / 2 = 0` there, which is never evaluated at any `ρ θ`.
* Added beyond the request: `diam_eq_sSup_sub_sInf`, `half_iSup_diam_le`,
  `diam_le_add_of_subset_preimage`, `uniformErrors_mono` and `iSup_diam_mono`.

Totalised operations. `Metric.diam` is 0 on an unbounded set; the paper's (eq:diam) is a sup that
can be ∞. Where boundedness carries a claim it is assumed: `g` bounded above and below in
`midpoint_error_le`, `isLeast_uniformError` and `iSup_diam_mono`; `g' '' (ρ '' S)` or `g' '' T`
bounded in Q2b; `g` bounded on the coarser fibre in `diam_fibre_mono`. The lower bounds carry no
such hypothesis: when `g` is unbounded on a fibre its diameter is the junk 0 and they say nothing
there. `⨆` on ℝ is `sSup` of the range, 0 when the range is not bounded above or is empty;
boundedness of `g` excludes the first. `sSup`/`sInf` of an empty set are 0 (the midpoint above).

What is not checked.
* Claims with values in ℝ^q (the note's Chebyshev radius); `g` is real-valued here.
* The leak: (F4) as the note writes it, with Θ_U(y) and B_{U+ε}, needs (S4), not checked here.
* (F3), the L² form; (F2) for `g` with bounded fibre diameters but unbounded range (⟦HAND,
  unverified⟧: the midpoint proof needs only that); that `D / 2` is attained by an error
  `sup_θ |g θ - g' (ρ θ)|` written as a supremum rather than as a bound.
* Q2b without the boundedness hypothesis. ⟦HAND, unverified⟧: it seems to survive only through the
  junk value, since if `g '' S` is unbounded its diameter is 0, and otherwise `g' '' (ρ '' S)` is
  within `δ` of it and bounded.

Compiling this file is not the statement audit of
`~/Research/Mathematics/Resolvent_Framework/notes/programme/WORKFLOW.md` (§ Lean as verification).
The cards are written; no one has yet read these statements against the sentences they are for.
-/
import Mathlib.Topology.Instances.ENNReal.Lemmas
import Mathlib.Topology.MetricSpace.Bounded
import Mathlib.Data.Real.Archimedean

namespace DetailDistance

open Set

/-! ### Q2a. The distance to fibre-constant functions is half the largest fibre diameter. -/

section Distance

variable {Θ C : Type*}

/-- In ℝ the diameter of a set bounded above and below is its sup minus its inf. -/
theorem diam_eq_sSup_sub_sInf (S : Set ℝ) (hA : BddAbove S) (hB : BddBelow S) :
    Metric.diam S = sSup S - sInf S :=
  Real.diam_eq (Metric.isBounded_of_bddAbove_of_bddBelow hA hB)

/-- Q2a, one fibre: a constant within `M` of `g` on the fibre over `c` forces
`diam (g '' fibre) / 2 ≤ M`. -/
theorem half_diam_fibre_le (ρ : Θ → C) (g : Θ → ℝ) (g' : C → ℝ) (c : C) (M : ℝ) (hM0 : 0 ≤ M)
    (hM : ∀ θ ∈ ρ ⁻¹' {c}, |g θ - g' c| ≤ M) :
    Metric.diam (g '' (ρ ⁻¹' {c})) / 2 ≤ M := by
  have h2 : Metric.diam (g '' (ρ ⁻¹' {c})) ≤ 2 * M := by
    refine Metric.diam_le_of_forall_dist_le (by linarith) ?_
    rintro _ ⟨θ₁, h₁, rfl⟩ _ ⟨θ₂, h₂, rfl⟩
    rw [Real.dist_eq]
    have e₁ := abs_le.mp (hM θ₁ h₁)
    have e₂ := abs_le.mp (hM θ₂ h₂)
    exact abs_le.mpr ⟨by linarith [e₁.1, e₂.2], by linarith [e₁.2, e₂.1]⟩
  linarith

/-- Q2a, lower bound: every `g'` with error at most `M` at every `θ` has `D / 2 ≤ M`. -/
theorem half_iSup_diam_le [Nonempty Θ] (ρ : Θ → C) (g : Θ → ℝ) (g' : C → ℝ) (M : ℝ)
    (hM : ∀ θ, |g θ - g' (ρ θ)| ≤ M) :
    (⨆ c, Metric.diam (g '' (ρ ⁻¹' {c}))) / 2 ≤ M := by
  have hM0 : 0 ≤ M := (abs_nonneg _).trans (hM (Classical.arbitrary Θ))
  have hD : (⨆ c, Metric.diam (g '' (ρ ⁻¹' {c}))) ≤ 2 * M := by
    refine Real.iSup_le (fun c => ?_) (by linarith)
    have hc := half_diam_fibre_le ρ g g' c M hM0 (fun θ hθ => by
      have hθ' : ρ θ = c := hθ
      simpa [hθ'] using hM θ)
    linarith
  linarith

/-- Q2a (i): for every `g'` and every `η > 0` some `θ` has error greater than `D / 2 - η`. -/
theorem exists_error_gt [Nonempty Θ] (ρ : Θ → C) (g : Θ → ℝ) (g' : C → ℝ) (η : ℝ)
    (hη : 0 < η) :
    ∃ θ, (⨆ c, Metric.diam (g '' (ρ ⁻¹' {c}))) / 2 - η < |g θ - g' (ρ θ)| := by
  by_contra h
  simp only [not_exists, not_lt] at h
  have := half_iSup_diam_le ρ g g' _ h
  linarith

/-- Q2a (ii): the per-fibre midpoint has error at most `D / 2` at every `θ`. -/
theorem midpoint_error_le (ρ : Θ → C) (g : Θ → ℝ) (hgA : BddAbove (range g))
    (hgB : BddBelow (range g)) (θ : Θ) :
    |g θ - (sSup (g '' (ρ ⁻¹' {ρ θ})) + sInf (g '' (ρ ⁻¹' {ρ θ}))) / 2|
      ≤ (⨆ c, Metric.diam (g '' (ρ ⁻¹' {c}))) / 2 := by
  have hR : Bornology.IsBounded (range g) := Metric.isBounded_of_bddAbove_of_bddBelow hgA hgB
  have hFA : BddAbove (g '' (ρ ⁻¹' {ρ θ})) := hgA.mono (image_subset_range _ _)
  have hFB : BddBelow (g '' (ρ ⁻¹' {ρ θ})) := hgB.mono (image_subset_range _ _)
  have hmem : g θ ∈ g '' (ρ ⁻¹' {ρ θ}) := mem_image_of_mem g (mem_singleton (ρ θ))
  have hup : g θ ≤ sSup (g '' (ρ ⁻¹' {ρ θ})) := le_csSup hFA hmem
  have hlo : sInf (g '' (ρ ⁻¹' {ρ θ})) ≤ g θ := csInf_le hFB hmem
  have hdiam := diam_eq_sSup_sub_sInf _ hFA hFB
  have hbdd : BddAbove (range fun c => Metric.diam (g '' (ρ ⁻¹' {c}))) := by
    refine ⟨Metric.diam (range g), ?_⟩
    rintro _ ⟨c, rfl⟩
    exact Metric.diam_mono (image_subset_range _ _) hR
  have hle : Metric.diam (g '' (ρ ⁻¹' {ρ θ})) ≤ ⨆ c, Metric.diam (g '' (ρ ⁻¹' {c})) :=
    le_ciSup hbdd (ρ θ)
  exact abs_le.mpr ⟨by linarith, by linarith⟩

/-- Q2a, (i) and (ii) together: `D / 2` is the least `M` such that some `g'` has error at most
`M` at every `θ`. -/
theorem isLeast_uniformError [Nonempty Θ] (ρ : Θ → C) (g : Θ → ℝ) (hgA : BddAbove (range g))
    (hgB : BddBelow (range g)) :
    IsLeast {M : ℝ | ∃ g' : C → ℝ, ∀ θ, |g θ - g' (ρ θ)| ≤ M}
      ((⨆ c, Metric.diam (g '' (ρ ⁻¹' {c}))) / 2) :=
  ⟨⟨fun c => (sSup (g '' (ρ ⁻¹' {c})) + sInf (g '' (ρ ⁻¹' {c}))) / 2,
      midpoint_error_le ρ g hgA hgB⟩,
    fun M ⟨g', hg'⟩ => half_iSup_diam_le ρ g g' M hg'⟩

end Distance

/-! ### Q2b. What a record leaves open splits into two terms. -/

section Split

variable {Θ C : Type*}

/-- Q2b: if `g` is within `δ` of `g' ∘ ρ` on `S`, then
`diam (g '' S) ≤ diam (g' '' (ρ '' S)) + 2 * δ`. -/
theorem diam_image_le_add (ρ : Θ → C) (g : Θ → ℝ) (g' : C → ℝ) (S : Set Θ) (δ : ℝ)
    (hδ : 0 ≤ δ) (hS : ∀ θ ∈ S, |g θ - g' (ρ θ)| ≤ δ)
    (hb : Bornology.IsBounded (g' '' (ρ '' S))) :
    Metric.diam (g '' S) ≤ Metric.diam (g' '' (ρ '' S)) + 2 * δ := by
  have hd0 : 0 ≤ Metric.diam (g' '' (ρ '' S)) := Metric.diam_nonneg
  refine Metric.diam_le_of_forall_dist_le (by linarith) ?_
  rintro _ ⟨θ₁, h₁, rfl⟩ _ ⟨θ₂, h₂, rfl⟩
  have hd := Metric.dist_le_diam_of_mem hb (mem_image_of_mem g' (mem_image_of_mem ρ h₁))
    (mem_image_of_mem g' (mem_image_of_mem ρ h₂))
  rw [Real.dist_eq] at hd ⊢
  have e₁ := abs_le.mp (hS θ₁ h₁)
  have e₂ := abs_le.mp (hS θ₂ h₂)
  have e₃ := abs_le.mp hd
  exact abs_le.mpr ⟨by linarith [e₁.1, e₂.2, e₃.1], by linarith [e₁.2, e₂.1, e₃.2]⟩

/-- Q2b, inside a tube: if `S ⊆ ρ ⁻¹' T` then `diam (g '' S) ≤ diam (g' '' T) + 2 * δ`. -/
theorem diam_le_add_of_subset_preimage (ρ : Θ → C) (g : Θ → ℝ) (g' : C → ℝ) (S : Set Θ)
    (T : Set C) (δ : ℝ) (hδ : 0 ≤ δ) (hST : S ⊆ ρ ⁻¹' T)
    (hS : ∀ θ ∈ S, |g θ - g' (ρ θ)| ≤ δ) (hT : Bornology.IsBounded (g' '' T)) :
    Metric.diam (g '' S) ≤ Metric.diam (g' '' T) + 2 * δ := by
  have hsub : g' '' (ρ '' S) ⊆ g' '' T := image_mono (image_subset_iff.mpr hST)
  have h1 := diam_image_le_add ρ g g' S δ hδ hS (hT.subset hsub)
  have h2 := Metric.diam_mono hsub hT
  linarith

/-- Q2b, the tube itself: `diam (g '' (ρ ⁻¹' T)) ≤ diam (g' '' T) + 2 * δ`. -/
theorem diam_preimage_le_add (ρ : Θ → C) (g : Θ → ℝ) (g' : C → ℝ) (T : Set C) (δ : ℝ)
    (hδ : 0 ≤ δ) (hall : ∀ θ, |g θ - g' (ρ θ)| ≤ δ) (hT : Bornology.IsBounded (g' '' T)) :
    Metric.diam (g '' (ρ ⁻¹' T)) ≤ Metric.diam (g' '' T) + 2 * δ :=
  diam_le_add_of_subset_preimage ρ g g' (ρ ⁻¹' T) T δ hδ subset_rfl (fun θ _ => hall θ) hT

end Split

/-! ### Q2c. A finer reduction is never further from a claim. -/

section Order

variable {Θ C₁ C₂ : Type*}

/-- Q2c: if `ρ₁ = h ∘ ρ₂`, every function fibre-constant for `ρ₁` is fibre-constant for `ρ₂`. -/
theorem fibreConstant_mono (ρ₁ : Θ → C₁) (ρ₂ : Θ → C₂) (h : C₂ → C₁) (hρ : ρ₁ = h ∘ ρ₂) :
    range (fun g' : C₁ → ℝ => g' ∘ ρ₁) ⊆ range (fun g' : C₂ → ℝ => g' ∘ ρ₂) := by
  subst hρ
  rintro _ ⟨g'₁, rfl⟩
  exact ⟨g'₁ ∘ h, rfl⟩

/-- Q2c: for every `g'₁` some `g'₂` has the same error at every `θ`. -/
theorem exists_same_error (ρ₁ : Θ → C₁) (ρ₂ : Θ → C₂) (h : C₂ → C₁) (hρ : ρ₁ = h ∘ ρ₂)
    (g : Θ → ℝ) (g'₁ : C₁ → ℝ) :
    ∃ g'₂ : C₂ → ℝ, ∀ θ, |g θ - g'₂ (ρ₂ θ)| = |g θ - g'₁ (ρ₁ θ)| := by
  subst hρ
  exact ⟨g'₁ ∘ h, fun _ => rfl⟩

/-- Q2c: the achievable errors for `ρ₁` are achievable for `ρ₂`. -/
theorem uniformErrors_mono (ρ₁ : Θ → C₁) (ρ₂ : Θ → C₂) (h : C₂ → C₁) (hρ : ρ₁ = h ∘ ρ₂)
    (g : Θ → ℝ) :
    {M : ℝ | ∃ g' : C₁ → ℝ, ∀ θ, |g θ - g' (ρ₁ θ)| ≤ M}
      ⊆ {M : ℝ | ∃ g' : C₂ → ℝ, ∀ θ, |g θ - g' (ρ₂ θ)| ≤ M} := by
  rintro M ⟨g'₁, hg'₁⟩
  obtain ⟨g'₂, hg'₂⟩ := exists_same_error ρ₁ ρ₂ h hρ g g'₁
  exact ⟨g'₂, fun θ => (hg'₂ θ).trans_le (hg'₁ θ)⟩

/-- Q2c, fibre form: the `ρ₂`-fibre over `c` lies in the `ρ₁`-fibre over `h c`. -/
theorem fibre_subset_fibre (ρ₁ : Θ → C₁) (ρ₂ : Θ → C₂) (h : C₂ → C₁) (hρ : ρ₁ = h ∘ ρ₂)
    (c : C₂) :
    ρ₂ ⁻¹' {c} ⊆ ρ₁ ⁻¹' {h c} := by
  intro θ hθ
  rw [mem_preimage, mem_singleton_iff] at hθ ⊢
  rw [hρ, Function.comp_apply, hθ]

/-- Q2c, fibre form: the diameter of `g` over a `ρ₂`-fibre is at most its diameter over the
`ρ₁`-fibre containing it, when `g` is bounded there. -/
theorem diam_fibre_mono (ρ₁ : Θ → C₁) (ρ₂ : Θ → C₂) (h : C₂ → C₁) (hρ : ρ₁ = h ∘ ρ₂)
    (g : Θ → ℝ) (c : C₂) (hb : Bornology.IsBounded (g '' (ρ₁ ⁻¹' {h c}))) :
    Metric.diam (g '' (ρ₂ ⁻¹' {c})) ≤ Metric.diam (g '' (ρ₁ ⁻¹' {h c})) :=
  Metric.diam_mono (image_mono (fibre_subset_fibre ρ₁ ρ₂ h hρ c)) hb

/-- Q2c: the largest fibre diameter of a bounded `g` for `ρ₂` is at most that for `ρ₁`. -/
theorem iSup_diam_mono (ρ₁ : Θ → C₁) (ρ₂ : Θ → C₂) (h : C₂ → C₁) (hρ : ρ₁ = h ∘ ρ₂)
    (g : Θ → ℝ) (hgA : BddAbove (range g)) (hgB : BddBelow (range g)) :
    (⨆ c, Metric.diam (g '' (ρ₂ ⁻¹' {c}))) ≤ ⨆ c, Metric.diam (g '' (ρ₁ ⁻¹' {c})) := by
  have hR : Bornology.IsBounded (range g) := Metric.isBounded_of_bddAbove_of_bddBelow hgA hgB
  have hbdd : BddAbove (range fun c => Metric.diam (g '' (ρ₁ ⁻¹' {c}))) := by
    refine ⟨Metric.diam (range g), ?_⟩
    rintro _ ⟨c, rfl⟩
    exact Metric.diam_mono (image_subset_range _ _) hR
  refine Real.iSup_le (fun c => ?_) (Real.iSup_nonneg fun _ => Metric.diam_nonneg)
  exact (diam_fibre_mono ρ₁ ρ₂ h hρ g c (hR.subset (image_subset_range _ _))).trans
    (le_ciSup hbdd (h c))

end Order

/-! ### Axioms, as failing tests. -/

/-- info: 'DetailDistance.diam_eq_sSup_sub_sInf' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms diam_eq_sSup_sub_sInf
/-- info: 'DetailDistance.half_diam_fibre_le' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms half_diam_fibre_le
/-- info: 'DetailDistance.half_iSup_diam_le' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms half_iSup_diam_le
/-- info: 'DetailDistance.exists_error_gt' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms exists_error_gt
/-- info: 'DetailDistance.midpoint_error_le' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms midpoint_error_le
/-- info: 'DetailDistance.isLeast_uniformError' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms isLeast_uniformError
/-- info: 'DetailDistance.diam_image_le_add' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms diam_image_le_add
/-- info: 'DetailDistance.diam_le_add_of_subset_preimage' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms diam_le_add_of_subset_preimage
/-- info: 'DetailDistance.diam_preimage_le_add' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms diam_preimage_le_add
/-- info: 'DetailDistance.fibreConstant_mono' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms fibreConstant_mono
/-- info: 'DetailDistance.exists_same_error' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms exists_same_error
/-- info: 'DetailDistance.uniformErrors_mono' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms uniformErrors_mono
/-- info: 'DetailDistance.fibre_subset_fibre' depends on axioms: [propext] -/
#guard_msgs in
#print axioms fibre_subset_fibre
/-- info: 'DetailDistance.diam_fibre_mono' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms diam_fibre_mono
/-- info: 'DetailDistance.iSup_diam_mono' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms iSup_diam_mono

end DetailDistance
