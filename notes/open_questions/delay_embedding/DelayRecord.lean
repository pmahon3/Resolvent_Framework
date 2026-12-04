/-
Machine check of the record-equality statement of `backward_error_explication_log.md` (2026-11-27).

Setting. `X` is a set of states, `T : X → X` the lag map, `h : X → O` the observable. The observed
sequence from `x` is `n ↦ h (T^[n] x)`; the record is the set of observed sequences.

This file is not part of any Lean project. It was compiled against the shared project's Lean 4.29 and
Mathlib v4.29.0 with that project's build options. It proves one elementary fact, by the hand proof
in the log. Whether the statement says what the log's sentence says is read from the card there.
-/
import Mathlib.Logic.Function.Iterate
import Mathlib.Logic.Equiv.Defs
import Mathlib.Data.Set.Image

namespace DelayRecord

variable {X X' O : Type*}

/-- The observed sequence started at `x`. -/
def seq (T : X → X) (h : X → O) (x : X) : ℕ → O := fun n => h (T^[n] x)

/-- The record: the set of observed sequences. -/
def record (T : X → X) (h : X → O) : Set (ℕ → O) := Set.range (seq T h)

/-- Applying the lag map shifts the observed sequence. -/
theorem seq_map (T : X → X) (h : X → O) (x : X) (n : ℕ) :
    seq T h (T x) n = seq T h x (n + 1) := by
  show h (T^[n] (T x)) = h (T^[n + 1] x)
  rw [Function.iterate_succ_apply]

/-- A correspondence of states that respects the lag maps and the observables gives equal records.
No assumption is needed for this direction. -/
theorem record_eq_of_conj (T : X → X) (h : X → O) (T' : X' → X') (h' : X' → O) (c : X ≃ X')
    (hc : ∀ x, c (T x) = T' (c x)) (hh : ∀ x, h' (c x) = h x) :
    record T h = record T' h' := by
  have iter : ∀ n x, T'^[n] (c x) = c (T^[n] x) := by
    intro n
    induction n with
    | zero => intro x; rfl
    | succ n ih =>
      intro x
      rw [Function.iterate_succ_apply, Function.iterate_succ_apply, ← hc, ih]
  have key : ∀ x, seq T' h' (c x) = seq T h x := by
    intro x
    funext n
    show h' (T'^[n] (c x)) = h (T^[n] x)
    rw [iter, hh]
  ext s
  constructor
  · rintro ⟨x, rfl⟩
    exact ⟨c x, key x⟩
  · rintro ⟨x', rfl⟩
    exact ⟨c.symm x', by rw [← key (c.symm x'), c.apply_symm_apply]⟩

/-- If every state is determined by its observed sequence in both systems, equal records give such
a correspondence. -/
theorem exists_conj_of_record_eq (T : X → X) (h : X → O) (T' : X' → X') (h' : X' → O)
    (hS : Function.Injective (seq T h)) (hS' : Function.Injective (seq T' h'))
    (hR : record T h = record T' h') :
    ∃ c : X ≃ X', (∀ x, c (T x) = T' (c x)) ∧ ∀ x, h' (c x) = h x := by
  have hex : ∀ x, ∃ x', seq T' h' x' = seq T h x := by
    intro x
    have hx : seq T h x ∈ record T' h' := by rw [← hR]; exact ⟨x, rfl⟩
    exact hx
  have hex' : ∀ x', ∃ x, seq T h x = seq T' h' x' := by
    intro x'
    have hx : seq T' h' x' ∈ record T h := by rw [hR]; exact ⟨x', rfl⟩
    exact hx
  choose c hcS using hex
  choose d hdS using hex'
  have hdc : ∀ x, d (c x) = x := fun x => hS (by rw [hdS, hcS])
  have hcd : ∀ x', c (d x') = x' := fun x' => hS' (by rw [hcS, hdS])
  refine ⟨⟨c, d, hdc, hcd⟩, ?_, ?_⟩
  · intro x
    apply hS'
    funext n
    show seq T' h' (c (T x)) n = seq T' h' (T' (c x)) n
    rw [hcS (T x), seq_map T h, seq_map T' h', hcS x]
  · intro x
    exact congrFun (hcS x) 0

/-- **Record equality.** When states are determined by their observed sequences, two records are
equal exactly when the lag maps are conjugate by a correspondence that carries one observable to the
other. -/
theorem record_eq_iff (T : X → X) (h : X → O) (T' : X' → X') (h' : X' → O)
    (hS : Function.Injective (seq T h)) (hS' : Function.Injective (seq T' h')) :
    record T h = record T' h' ↔ ∃ c : X ≃ X', (∀ x, c (T x) = T' (c x)) ∧ ∀ x, h' (c x) = h x :=
  ⟨exists_conj_of_record_eq T h T' h' hS hS', fun ⟨c, hc, hh⟩ => record_eq_of_conj T h T' h' c hc hh⟩

/-- **The one-sided form, with no assumption.** A set `R` of sequences is the record of the system
`T` through *some* observable exactly when there is a map `π` from states onto `R` under which
applying `T` shifts the sequence. -/
theorem exists_observable_iff (T : X → X) (R : Set (ℕ → O)) :
    (∃ h : X → O, record T h = R) ↔
      ∃ π : X → (ℕ → O), Set.range π = R ∧ ∀ x n, π (T x) n = π x (n + 1) := by
  constructor
  · rintro ⟨h, rfl⟩
    exact ⟨seq T h, rfl, fun x n => seq_map T h x n⟩
  · rintro ⟨π, rfl, hπ⟩
    refine ⟨fun x => π x 0, ?_⟩
    have key : seq T (fun x => π x 0) = π := by
      funext x n
      show π (T^[n] x) 0 = π x n
      induction n generalizing x with
      | zero => rfl
      | succ n ih => rw [Function.iterate_succ_apply, ih (T x), hπ]
    show Set.range (seq T fun x => π x 0) = Set.range π
    rw [key]

/-! ## Checks on the statement -/

/-- The assumption does work: two states that never move, seen through a constant observable, have
the record of a single state, and there is no correspondence between two states and one. -/
example : record (id : Bool → Bool) (fun _ => ()) = record (id : Unit → Unit) (fun _ => ()) ∧
    ¬ Nonempty (Bool ≃ Unit) := by
  constructor
  · ext s
    constructor
    · rintro ⟨_, rfl⟩; exact ⟨(), rfl⟩
    · rintro ⟨_, rfl⟩; exact ⟨true, rfl⟩
  · rintro ⟨e⟩
    exact absurd (e.injective (Subsingleton.elim (e true) (e false))) (by decide)

/-- The hypotheses can hold together: the identity observable on any system. -/
example (T : X → X) : Function.Injective (seq T (id : X → X)) := by
  intro x y hxy
  exact congrFun hxy 0

end DelayRecord

#check @DelayRecord.record_eq_iff
#check @DelayRecord.exists_observable_iff
/-- info: 'DelayRecord.exists_observable_iff' depends on axioms: [Quot.sound] -/
#guard_msgs in
#print axioms DelayRecord.exists_observable_iff
/-- info: 'DelayRecord.record_eq_iff' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms DelayRecord.record_eq_iff
