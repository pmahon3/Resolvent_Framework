/-
# Set-valued gluing: the centre lemma and convex pair records

Source: `~/Research/Statistics/identification-through-reduction/notes/seams/SEAM_C_2026-12-03.md`,
R3.3a (centre lemma), R3.3b (its consequence on a design) and the convex scalar case of a single
loop (the round-1 §8 lemma that R3.3a contains; the request of 2026-12-05 numbers it with R2.3).
Second read: `SEAM_C_SECOND_READ_2026-12-03.md` (R3.3 CONFIRMED). Card:
`~/Research/Mathematics/Resolvent_Framework/notes/open_questions/cyclic_marginal/set_valued_gluing/LEAN_2026-12-05.md`.

No project file is imported and no definition is introduced. Every statement uses Mathlib's
objects only. "Centrally symmetric about `c`" is written inline as the one-way inclusion
`∀ x ∈ S, 2 • c - x ∈ S` (`2 •` is the ℕ-scalar, so `2 • c = c + c`). ⟦HAND⟧ Applying it
twice gives back `x`, so the inclusion is equivalent to `S = 2 • c - S` (not stated in Lean).

What is checked, and what each item backs.

* `centre_mem` (R3.3a). `K ⊆ E × F` compact, convex, nonempty; `Prod.fst '' K` symmetric about `e₀`;
  `Prod.snd '' K` symmetric about `f₀`. Then `(e₀, f₀) ∈ K`.
  - Spaces: any real normed spaces, not only finite-dimensional ones (stronger than R3.3a).
  - Proof route differs from the note's. The note reflects `K` through the centre and meets it
    with its reflection by the crossing lemma R2.1. Here: if the centre is not in `K`, a
    continuous functional `φ` separates it (Hahn–Banach, `geometric_hahn_banach_point_closed`);
    take `z ∈ K` minimising `φ (0, ·)` on the second coordinate, reflect its first coordinate
    and then the second coordinate of the point found; the two points of `K` obtained have
    `φ`-sum at most `2 φ(e₀, f₀)`, against separation. R2.1 itself is not formalised here.
* `reflect_mid_mem` (helper). In ℝ a compact convex nonempty set is symmetric about
  `(sInf S + sSup S) / 2`. The interval facts of the scalar case.
* `centre_unique` (helper for R3.3b). A nonempty bounded set in a real normed space is symmetric
  about at most one point.
* `centres_form_joint_point` (R3.3b). A design: quantities `v : V` with values in real normed
  spaces `X v`; records `i : ι`, each reading two finite blocks `A i`, `B i` of quantities, with
  `K i ⊆ (Π v ∈ A i, X v) × (Π v ∈ B i, X v)` compact, convex, nonempty, each block image
  symmetric about some point. No-disturbance is the hypothesis that, for each quantity `v`, every
  record that reads `v` has the same image `I v` in `v`. Then one global `x` restricts into every
  record. The step "centres agree by no-disturbance" IS formalised: it is `centre_unique` applied
  to `I v`.
  - Encoding. A Lean record is a set in (values of block `A i`) × (values of block `B i`). The
    note's record (STATEMENTS.md Theorem 4(b)) is a set in the product over its scope
    `S = U ∪ U′`, `U ∩ U′ = ∅`. The two agree, through the canonical identification, exactly when
    the blocks are disjoint and cover the scope; that identification is not formalised.
* `pair_records_glue` (scalar pair records on any graph; STATEMENTS.md Theorem 4, first
  consequence, attributed there to round 1 §8). Proved directly from `centre_mem`, not as an
  instance of `centres_form_joint_point`. Records
  `R i ⊆ ℝ × ℝ` read `(x (s i), x (t i))`; each compact, convex, nonempty; first image `I (s i)`
  and second image `I (t i)` for one `I : V → Set ℝ`. Then a joint point exists. The witness is
  the midpoint of each `I v`. Any graph: multiple edges and loops `s i = t i` allowed.
* `one_loop_glue` (the request's lemma 2). Records `R i ⊆ ℝ × ℝ`, `i : Fin n`, on `(x i, x (i+1))`,
  indices mod `n` (`Fin` addition wraps); each compact, convex, nonempty; no-disturbance
  `Prod.snd '' R i = Prod.fst '' R (i + 1)`. Then `∃ x, ∀ i, (x i, x (i + 1)) ∈ R i`. A corollary of
  `pair_records_glue`, so of the centre lemma. The request's suggested route (envelopes and the
  intermediate value theorem on the composite relation, or 1-D Helly) is not used.

Hypotheses added or changed against the informal statements.
* Nonemptiness is assumed everywhere. Without it every statement is false: the empty set is
  symmetric about every point, and the empty record has no point. R3.3a and the request leave it
  implicit.
* `one_loop_glue` assumes every `R i` nonempty. On a cycle one nonempty record would suffice by
  no-disturbance (⟦HAND, unverified⟧); that reduction is not formalised.
* `one_loop_glue` covers every `n ≥ 1` (`[NeZero n]`); the source says `n ≥ 3`. For `n = 1` the one
  record must contain a point `(x, x)`; for `n = 2` two records on `(x₀, x₁)` and `(x₁, x₀)`.
* "Both images are compact intervals" (the request) is a consequence of compact, convex,
  nonempty in ℝ, not a hypothesis.
* No-disturbance in R3.3b is stated per single quantity (equal images in each shared quantity),
  which is weaker than the note's equal joint images on shared sets of quantities. Weaker
  hypothesis, so the theorem is stronger. The blocks `A i`, `B i` need not be disjoint and need
  not cover anything in particular; an empty block has a one-point value space.
* Symmetry in R3.3b is a hypothesis per record and per block, with the centre existential.

Totalised operations. `sInf` and `sSup` on ℝ (in `reflect_mid_mem` and in the witness of
`pair_records_glue`) are junk (0) on empty or unbounded sets; both are excluded there by
compactness and nonemptiness. In `centres_form_joint_point` the witness uses `Classical.choose`
of the centre of `I v` and the junk value `0 : X v` for a quantity no symmetric centre exists for;
such a quantity is read by no record (every read quantity has one), so the junk value is never
checked against a record. No division by zero (only `/ 2`), no ℕ subtraction, no coercion that
changes meaning. The ℕ-scalar `2 •` is ordinary doubling.

Unused hypotheses. None reported by the linter (see the compile log on the card). Compactness is
used through closedness (separation) and through attainment of a minimum.

What is not checked.
* The crossing lemma R2.1 as a statement.
* Connected (non-convex) records, R2.3a and R2.3c: not in scope.
* "Tight: the centre can sit on the boundary" (the second read's smallest case): not checked.
* Face records with one symmetric pair image (R3.3b's second bullet): not separately stated.
  ⟦HAND, unverified⟧ It is an instance of `centres_form_joint_point` with blocks that pair and
  the remaining single quantity, after the identification above.
-/

import Mathlib.Analysis.LocallyConvex.Separation
import Mathlib.Analysis.LocallyConvex.WithSeminorms
import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Analysis.Convex.Basic
import Mathlib.Topology.Order.Compact
import Mathlib.Data.Real.Archimedean

namespace SetValuedGluing

open Set

section Centre

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- **Centre lemma (R3.3a).** A compact convex nonempty `K ⊆ E × F` whose image on `E` is
centrally symmetric about `e₀` and whose image on `F` is centrally symmetric about `f₀` contains
`(e₀, f₀)`. -/
theorem centre_mem {K : Set (E × F)} (hKc : IsCompact K) (hKv : Convex ℝ K) (hKn : K.Nonempty)
    {e₀ : E} {f₀ : F}
    (hE : ∀ x ∈ Prod.fst '' K, 2 • e₀ - x ∈ Prod.fst '' K)
    (hF : ∀ y ∈ Prod.snd '' K, 2 • f₀ - y ∈ Prod.snd '' K) :
    (e₀, f₀) ∈ K := by
  by_contra hc
  obtain ⟨φ, u, hφc, hφK⟩ := geometric_hahn_banach_point_closed hKv hKc.isClosed hc
  have hsplit : ∀ p : E × F, φ p = φ (p.1, 0) + φ (0, p.2) := fun p => by
    rw [← map_add]; simp
  have hcont : ContinuousOn (fun p : E × F => φ (0, p.2)) K := by fun_prop
  obtain ⟨z, hzK, hzmin⟩ := hKc.exists_isMinOn hKn hcont
  obtain ⟨z', hz'K, hz'1⟩ := hE z.1 ⟨z, hzK, rfl⟩
  obtain ⟨z'', hz''K, hz''2⟩ := hF z'.2 ⟨z', hz'K, rfl⟩
  have hmin : φ (0, z.2) ≤ φ (0, z''.2) := hzmin hz''K
  have h1 : φ (z'.1, 0) = 2 * φ (e₀, 0) - φ (z.1, 0) := by
    rw [hz'1, show ((2 • e₀ - z.1, (0 : F)) : E × F) = 2 • (e₀, (0 : F)) - (z.1, 0) by
      ext <;> simp]
    rw [map_sub, map_nsmul, nsmul_eq_mul]
    norm_num
  have h2 : φ (0, z''.2) = 2 * φ (0, f₀) - φ (0, z'.2) := by
    rw [hz''2, show (((0 : E), 2 • f₀ - z'.2) : E × F) = 2 • ((0 : E), f₀) - (0, z'.2) by
      ext <;> simp]
    rw [map_sub, map_nsmul, nsmul_eq_mul]
    norm_num
  have hz := hφK z hzK
  have hz' := hφK z' hz'K
  rw [hsplit] at hz hz' hφc
  simp only at hz hz' hφc
  linarith

end Centre

section Uniqueness

variable {W : Type*} [NormedAddCommGroup W] [NormedSpace ℝ W]

/-- A nonempty bounded set is centrally symmetric about at most one point. -/
theorem centre_unique {S : Set W} (hn : S.Nonempty) (hb : Bornology.IsBounded S) {c c' : W}
    (hc : ∀ x ∈ S, 2 • c - x ∈ S) (hc' : ∀ x ∈ S, 2 • c' - x ∈ S) : c = c' := by
  obtain ⟨p, hp⟩ := hn
  obtain ⟨M, hM⟩ := isBounded_iff_forall_norm_le.1 hb
  set d : W := 2 • (c' - c) with hd
  have hstep : ∀ x ∈ S, x + d ∈ S := fun x hx => by
    have := hc' _ (hc x hx)
    convert this using 1
    rw [hd]; module
  have hiter : ∀ k : ℕ, p + k • d ∈ S := by
    intro k
    induction k with
    | zero => simpa using hp
    | succ k ih =>
      have := hstep _ ih
      rwa [add_smul, one_smul, ← add_assoc]
  have hbound : ∀ k : ℕ, (k : ℝ) * ‖d‖ ≤ M + ‖p‖ := by
    intro k
    have h1 := hM _ (hiter k)
    have h2 : ‖k • d‖ ≤ ‖p + k • d‖ + ‖p‖ := by
      have := norm_sub_le (p + k • d) p
      simpa [add_sub_cancel_left] using this
    have h3 : ‖k • d‖ = (k : ℝ) * ‖d‖ := by
      rw [← Nat.cast_smul_eq_nsmul ℝ, norm_smul, Real.norm_natCast]
    linarith
  have hd0 : ‖d‖ = 0 := by
    by_contra hne
    have hpos : 0 < ‖d‖ := lt_of_le_of_ne (norm_nonneg _) (Ne.symm hne)
    obtain ⟨k, hk⟩ := exists_nat_gt ((M + ‖p‖) / ‖d‖)
    have := hbound k
    rw [div_lt_iff₀ hpos] at hk
    linarith
  rw [norm_eq_zero, hd, ← Nat.cast_smul_eq_nsmul ℝ, smul_eq_zero] at hd0
  rcases hd0 with h | h
  · exact absurd h (by norm_num)
  · exact (sub_eq_zero.1 h).symm

end Uniqueness

section Scalar

/-- In ℝ a compact convex nonempty set is centrally symmetric about the midpoint of its
`sInf` and `sSup`. -/
theorem reflect_mid_mem {S : Set ℝ} (hc : IsCompact S) (hv : Convex ℝ S) (hn : S.Nonempty) :
    ∀ t ∈ S, 2 • ((sInf S + sSup S) / 2) - t ∈ S := by
  intro t ht
  have hm := hc.sInf_mem hn
  have hM := hc.sSup_mem hn
  have h1 : sInf S ≤ t := csInf_le hc.bddBelow ht
  have h2 : t ≤ sSup S := le_csSup hc.bddAbove ht
  have heq : 2 • ((sInf S + sSup S) / 2) - t = sInf S + sSup S - t := by
    rw [two_nsmul]; ring
  rw [heq]
  exact hv.ordConnected.out hm hM ⟨by linarith, by linarith⟩

/-- **Scalar pair records on any graph** (the scalar case of R3.3b). Records `R i ⊆ ℝ × ℝ` read
`(x (s i), x (t i))`. Each is compact, convex, nonempty, and its two images are `I (s i)` and
`I (t i)` for one assignment `I` of a set to each quantity (no-disturbance). Then a joint point
exists. -/
theorem pair_records_glue {V ι : Type*} (s t : ι → V) (R : ι → Set (ℝ × ℝ)) (I : V → Set ℝ)
    (hRc : ∀ i, IsCompact (R i)) (hRv : ∀ i, Convex ℝ (R i)) (hRn : ∀ i, (R i).Nonempty)
    (hfst : ∀ i, Prod.fst '' R i = I (s i)) (hsnd : ∀ i, Prod.snd '' R i = I (t i)) :
    ∃ x : V → ℝ, ∀ i, (x (s i), x (t i)) ∈ R i := by
  refine ⟨fun v => (sInf (I v) + sSup (I v)) / 2, fun i => ?_⟩
  refine centre_mem (hRc i) (hRv i) (hRn i) ?_ ?_
  · rw [hfst i]
    refine reflect_mid_mem ?_ ?_ ?_
    · rw [← hfst i]; exact (hRc i).image continuous_fst
    · rw [← hfst i]; simpa using (hRv i).linear_image (LinearMap.fst ℝ ℝ ℝ)
    · rw [← hfst i]; exact (hRn i).image _
  · rw [hsnd i]
    refine reflect_mid_mem ?_ ?_ ?_
    · rw [← hsnd i]; exact (hRc i).image continuous_snd
    · rw [← hsnd i]; simpa using (hRv i).linear_image (LinearMap.snd ℝ ℝ ℝ)
    · rw [← hsnd i]; exact (hRn i).image _

/-- **One loop of convex scalar records.** Records `R i ⊆ ℝ × ℝ` on `(x i, x (i + 1))`, indices
mod `n`, each compact, convex, nonempty, with no-disturbance
`Prod.snd '' R i = Prod.fst '' R (i + 1)`. Then a joint point exists. -/
theorem one_loop_glue {n : ℕ} [NeZero n] (R : Fin n → Set (ℝ × ℝ))
    (hRc : ∀ i, IsCompact (R i)) (hRv : ∀ i, Convex ℝ (R i)) (hRn : ∀ i, (R i).Nonempty)
    (hnd : ∀ i, Prod.snd '' R i = Prod.fst '' R (i + 1)) :
    ∃ x : Fin n → ℝ, ∀ i, (x i, x (i + 1)) ∈ R i :=
  pair_records_glue id (· + 1) R (fun i => Prod.fst '' R i) hRc hRv hRn (fun _ => rfl) hnd

end Scalar

section Design

variable {V ι : Type*} {X : V → Type*} [∀ v, NormedAddCommGroup (X v)] [∀ v, NormedSpace ℝ (X v)]

/-- **Centres form a joint point (R3.3b).** Each record `i` reads two finite blocks `A i`, `B i`
of quantities; `K i` is compact, convex, nonempty, with each block image centrally symmetric about
some point. No-disturbance: every record reading `v` (in either block) has image `I v` in `v`.
Then one global assignment `x` restricts into every record. -/
theorem centres_form_joint_point (A B : ι → Finset V)
    (K : ∀ i, Set ((∀ v : A i, X v) × (∀ v : B i, X v))) (I : ∀ v, Set (X v))
    (hKc : ∀ i, IsCompact (K i)) (hKv : ∀ i, Convex ℝ (K i)) (hKn : ∀ i, (K i).Nonempty)
    (hA : ∀ i, ∃ a, ∀ p ∈ Prod.fst '' K i, 2 • a - p ∈ Prod.fst '' K i)
    (hB : ∀ i, ∃ b, ∀ q ∈ Prod.snd '' K i, 2 • b - q ∈ Prod.snd '' K i)
    (hIA : ∀ i (v : A i), (fun p => p.1 v) '' K i = I v)
    (hIB : ∀ i (v : B i), (fun p => p.2 v) '' K i = I v) :
    ∃ x : ∀ v, X v, ∀ i, ((fun v : A i => x v), (fun v : B i => x v)) ∈ K i := by
  classical
  let x : ∀ v, X v := fun v =>
    if h : ∃ c : X v, ∀ y ∈ I v, 2 • c - y ∈ I v then h.choose else 0
  -- if `I v` is nonempty, bounded and symmetric about `c`, then `x v = c`
  have hx : ∀ v (c : X v), (I v).Nonempty → Bornology.IsBounded (I v) →
      (∀ y ∈ I v, 2 • c - y ∈ I v) → x v = c := by
    intro v c hn hb hc
    have h : ∃ c : X v, ∀ y ∈ I v, 2 • c - y ∈ I v := ⟨c, hc⟩
    simp only [x, dif_pos h]
    exact centre_unique hn hb h.choose_spec hc
  refine ⟨x, fun i => ?_⟩
  obtain ⟨a, ha⟩ := hA i
  obtain ⟨b, hb⟩ := hB i
  have hxa : (fun v : A i => x v) = a := by
    funext v
    have hcont : Continuous (fun p : (∀ v : A i, X v) × (∀ v : B i, X v) => p.1 v) := by
      fun_prop
    refine hx v (a v) ?_ ?_ ?_
    · rw [← hIA i v]; exact (hKn i).image _
    · rw [← hIA i v]; exact ((hKc i).image hcont).isBounded
    · rw [← hIA i v]
      rintro _ ⟨p, hp, rfl⟩
      obtain ⟨q, hq, hq1⟩ := ha p.1 ⟨p, hp, rfl⟩
      exact ⟨q, hq, by simp [hq1]⟩
  have hxb : (fun v : B i => x v) = b := by
    funext v
    have hcont : Continuous (fun p : (∀ v : A i, X v) × (∀ v : B i, X v) => p.2 v) := by
      fun_prop
    refine hx v (b v) ?_ ?_ ?_
    · rw [← hIB i v]; exact (hKn i).image _
    · rw [← hIB i v]; exact ((hKc i).image hcont).isBounded
    · rw [← hIB i v]
      rintro _ ⟨p, hp, rfl⟩
      obtain ⟨q, hq, hq2⟩ := hb p.2 ⟨p, hp, rfl⟩
      exact ⟨q, hq, by simp [hq2]⟩
  rw [hxa, hxb]
  exact centre_mem (hKc i) (hKv i) (hKn i) ha hb

end Design

/-! ### Names resolve (WORKFLOW item 1) and axioms (item 5) -/

#check @centre_mem
#check @centre_unique
#check @reflect_mid_mem
#check @pair_records_glue
#check @one_loop_glue
#check @centres_form_joint_point

/-- info: 'SetValuedGluing.centre_mem' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms centre_mem
/-- info: 'SetValuedGluing.centre_unique' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms centre_unique
/-- info: 'SetValuedGluing.reflect_mid_mem' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms reflect_mid_mem
/-- info: 'SetValuedGluing.pair_records_glue' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms pair_records_glue
/-- info: 'SetValuedGluing.one_loop_glue' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms one_loop_glue
/-- info: 'SetValuedGluing.centres_form_joint_point' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms centres_form_joint_point

end SetValuedGluing
