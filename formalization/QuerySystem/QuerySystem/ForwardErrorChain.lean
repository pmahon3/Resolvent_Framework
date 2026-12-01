/-
The chain from a residual to a forward error to a statistic, for
`~/Research/Statistics/identification-through-reduction` (its `doc/LOG.md`, 2026-11-30, 19:19: the targets were
fixed there before this file was written).

What is checked here.

* `forward_error_eq_integral_of_flow` (T1): for a curve `xh` and a function `ψ (s, ξ)` standing for the model's
  solution at a fixed final time `t` through the point `ξ` at time `s`, the curve's end minus the model's
  solution from the curve's start is the integral of `Φ s` applied to the residual `xh' s - F (xh s)`. The
  derivative of `ψ` at the points of the curve is a HYPOTHESIS: this Mathlib has no theorem on the derivative of
  a solution with respect to its starting state. Countably many corners of the curve are allowed.
* `flow_time_derivative_of_invariance` (T1b): the time-derivative that T1 assumes, `-(Φ (F ξ))`, follows from
  the other partial derivative and from `ψ` not changing, to first order, along a solution.
* `linear_forward_error` (T1c): T1 for `dx/dt = θ x` on the line, with no hypothesis on a flow. It shows that
  the hypotheses of T1 hold together.
* `hidden_update_sensitivity`, `recorded_mean_sensitivity` (T2): one step of a discretised model with one
  parameter. The first is the step of the sensitivity of a variable updated by `z + dt • f (θ, z)`; the second
  is the derivative of the mean `x + dt • f (θ, z θ)` of a recorded step, through the sensitivity `δ` of `z`.
* `gaussian_step_score` (T2c): the derivative in the parameter of the exponent of a Gaussian step with mean
  `m θ` and variance `v`.
* `exampleA_relabelling_transient` (T2e): Example A, the relabelling direction with the hidden start not
  rescaled.
* `fit_condition_lower_bound` (T3): a lower bound on the constant `c` of a lower bound `c ‖u‖ ≤ ‖J u‖` by the
  product of three operator norms, for `J = Q ∘ Dφ ∘ G ∘ dF ∘ ι` with `‖Q‖ ≤ 1` and `‖ι‖ ≤ 1`.

Not checked here: that a solution of a differential equation is differentiable in its starting state; anything in
continuous time with noise (this Mathlib has no Brownian motion, stochastic integral or Girsanov theorem); the
identity "derivative of a mean = covariance with the score" for a discretised model.

Compiling this file is not the statement audit of
`~/Research/Mathematics/Resolvent_Framework/notes/programme/WORKFLOW.md` (§ Lean as verification). No card has
been written and no one has read these statements against the sentences they are for.
-/
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.FDeriv.Prod
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.MeasureTheory.Integral.DivergenceTheorem
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Normed.Operator.Basic

open Set MeasureTheory

namespace ForwardErrorChain

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Chain rule along a curve `x`, for a function `ψ` of time and state whose derivative at `(s, x s)` is
`(ds, dξ) ↦ ds • a + Φ dξ`. A step of the proofs below; it is `HasFDerivAt.comp_hasDerivAt` unfolded. -/
theorem along_curve_hasDerivAt {G : Type*} [NormedAddCommGroup G] [NormedSpace ℝ G]
    (ψ : ℝ × E → G) (x : ℝ → E) (v : E) (a : G) (Φ : E →L[ℝ] G) (s : ℝ)
    (hψ : HasFDerivAt ψ ((ContinuousLinearMap.toSpanSingleton ℝ a).coprod Φ) (s, x s))
    (hx : HasDerivAt x v s) :
    HasDerivAt (fun u => ψ (u, x u)) (a + Φ v) s := by
  have h1 : HasDerivAt (fun u : ℝ => (u, x u)) ((1 : ℝ), v) s := (hasDerivAt_id s).prodMk hx
  have h2 := HasFDerivAt.comp_hasDerivAt (f := fun u : ℝ => (u, x u)) s hψ h1
  simpa [Function.comp_def, ContinuousLinearMap.coprod_apply,
    ContinuousLinearMap.toSpanSingleton_apply] using h2

/-- **T1b.** If `ψ` has derivative `(ds, dξ) ↦ ds • a + Φ dξ` at a point `(s, x s)` of a solution `x` of
`dx/dt = F x`, and `u ↦ ψ (u, x u)` has derivative `0` there, then `a = -(Φ (F (x s)))`. -/
theorem flow_time_derivative_of_invariance (ψ : ℝ × E → E) (F : E → E) (x : ℝ → E)
    (a : E) (Φ : E →L[ℝ] E) (s : ℝ)
    (hψ : HasFDerivAt ψ ((ContinuousLinearMap.toSpanSingleton ℝ a).coprod Φ) (s, x s))
    (hx : HasDerivAt x (F (x s)) s)
    (hinv : HasDerivAt (fun u => ψ (u, x u)) 0 s) :
    a = -(Φ (F (x s))) := by
  have h := (along_curve_hasDerivAt ψ x (F (x s)) a Φ s hψ hx).unique hinv
  exact eq_neg_of_add_eq_zero_left h

/-- **T1.** The end of a curve `xh` minus `ψ (0, xh 0)` is the integral over `[0, t]` of `Φ s` applied to the
residual `xh' s - F (xh s)`. Hypotheses: off a countable set `c`, `ψ` has derivative
`(ds, dξ) ↦ ds • (-(Φ s (F (xh s)))) + Φ s dξ` at `(s, xh s)` and `xh` has derivative `xh' s`;
`s ↦ ψ (s, xh s)` is continuous on `[0, t]`; `ψ (t, xh t) = xh t`; the integrand is interval-integrable. -/
theorem forward_error_eq_integral_of_flow [CompleteSpace E]
    (ψ : ℝ × E → E) (F : E → E) (xh xh' : ℝ → E) (Φ : ℝ → E →L[ℝ] E) (t : ℝ) (ht : 0 ≤ t)
    (c : Set ℝ) (hc : c.Countable)
    (hψ : ∀ s ∈ Ioo 0 t \ c, HasFDerivAt ψ
      ((ContinuousLinearMap.toSpanSingleton ℝ (-(Φ s (F (xh s))))).coprod (Φ s)) (s, xh s))
    (hx : ∀ s ∈ Ioo 0 t \ c, HasDerivAt xh (xh' s) s)
    (hcont : ContinuousOn (fun s => ψ (s, xh s)) (Icc 0 t))
    (hend : ψ (t, xh t) = xh t)
    (hint : IntervalIntegrable (fun s => Φ s (xh' s - F (xh s))) volume 0 t) :
    xh t - ψ (0, xh 0) = ∫ s in (0 : ℝ)..t, Φ s (xh' s - F (xh s)) := by
  have hd : ∀ s ∈ Ioo 0 t \ c,
      HasDerivAt (fun s => ψ (s, xh s)) (Φ s (xh' s - F (xh s))) s := by
    intro s hs
    have h := along_curve_hasDerivAt ψ xh (xh' s) (-(Φ s (F (xh s)))) (Φ s) s (hψ s hs) (hx s hs)
    have e : -(Φ s (F (xh s))) + Φ s (xh' s) = Φ s (xh' s - F (xh s)) := by
      rw [map_sub]; abel
    rwa [e] at h
  have h := integral_eq_of_hasDerivAt_off_countable_of_le
    (fun s => ψ (s, xh s)) (fun s => Φ s (xh' s - F (xh s))) ht hc hcont hd hint
  have h' : ∫ s in (0 : ℝ)..t, Φ s (xh' s - F (xh s)) = ψ (t, xh t) - ψ (0, xh 0) := h
  rw [h', hend]

/-- **T1c.** For `dx/dt = θ x` on the line and a curve `xh` with continuous derivative `xh'`:
`xh t - exp (θ t) * xh 0 = ∫₀ᵗ exp (θ (t - s)) * (xh' s - θ * xh s) ds`. Proved from T1 with
`ψ (s, ξ) = exp (θ (t - s)) * ξ`; no hypothesis on a flow remains. -/
theorem linear_forward_error (θ t : ℝ) (ht : 0 ≤ t) (xh xh' : ℝ → ℝ)
    (hx : ∀ s, HasDerivAt xh (xh' s) s) (hx' : Continuous xh') :
    xh t - Real.exp (θ * t) * xh 0
      = ∫ s in (0 : ℝ)..t, Real.exp (θ * (t - s)) * (xh' s - θ * xh s) := by
  have hxc : Continuous xh := continuous_iff_continuousAt.2 fun s => (hx s).continuousAt
  have hψ : ∀ s : ℝ, HasFDerivAt (fun p : ℝ × ℝ => Real.exp (θ * (t - p.1)) * p.2)
      ((ContinuousLinearMap.toSpanSingleton ℝ
          (-((Real.exp (θ * (t - s)) • ContinuousLinearMap.id ℝ ℝ) (θ * xh s)))).coprod
        (Real.exp (θ * (t - s)) • ContinuousLinearMap.id ℝ ℝ)) (s, xh s) := by
    intro s
    have h1 : HasFDerivAt (fun p : ℝ × ℝ => Real.exp (θ * (t - p.1)))
        (Real.exp (θ * (t - s)) • (θ • -(ContinuousLinearMap.fst ℝ ℝ ℝ))) (s, xh s) := by
      have h0 : HasFDerivAt (fun p : ℝ × ℝ => p.1) (ContinuousLinearMap.fst ℝ ℝ ℝ) (s, xh s) :=
        hasFDerivAt_fst
      exact ((h0.const_sub t).const_mul θ).exp
    have h2 : HasFDerivAt (fun p : ℝ × ℝ => p.2) (ContinuousLinearMap.snd ℝ ℝ ℝ) (s, xh s) :=
      hasFDerivAt_snd
    have h3 := h1.mul h2
    convert h3 using 1
    apply ContinuousLinearMap.ext
    rintro ⟨u, w⟩
    simp [ContinuousLinearMap.coprod_apply, ContinuousLinearMap.toSpanSingleton_apply]
    ring
  have hcont : ContinuousOn (fun s => (fun p : ℝ × ℝ => Real.exp (θ * (t - p.1)) * p.2) (s, xh s))
      (Icc 0 t) := by
    have : Continuous fun s => Real.exp (θ * (t - s)) * xh s := by fun_prop
    exact this.continuousOn
  have hint : IntervalIntegrable
      (fun s => (Real.exp (θ * (t - s)) • ContinuousLinearMap.id ℝ ℝ) (xh' s - (fun ξ => θ * ξ) (xh s)))
      volume 0 t := by
    have : Continuous fun s => Real.exp (θ * (t - s)) * (xh' s - θ * xh s) := by fun_prop
    simpa using this.intervalIntegrable 0 t
  have key := forward_error_eq_integral_of_flow (fun p : ℝ × ℝ => Real.exp (θ * (t - p.1)) * p.2)
    (fun ξ => θ * ξ) xh xh' (fun s => Real.exp (θ * (t - s)) • ContinuousLinearMap.id ℝ ℝ) t ht ∅
    countable_empty (fun s _ => hψ s) (fun s _ => hx s) hcont (by simp) hint
  simpa using key

/-- One step, one parameter: if `z` has derivative `δ` at `θ` and `f` has derivative
`(dθ, dz) ↦ dθ • A + B dz` at `(θ, z θ)`, then `θ' ↦ f (θ', z θ')` has derivative `A + B δ`. -/
theorem step_sensitivity {G : Type*} [NormedAddCommGroup G] [NormedSpace ℝ G]
    (f : ℝ × E → G) (z : ℝ → E) (δ : E) (A : G) (B : E →L[ℝ] G) (θ : ℝ)
    (hz : HasDerivAt z δ θ)
    (hf : HasFDerivAt f ((ContinuousLinearMap.toSpanSingleton ℝ A).coprod B) (θ, z θ)) :
    HasDerivAt (fun θ' => f (θ', z θ')) (A + B δ) θ :=
  along_curve_hasDerivAt f z δ A B θ hf hz

/-- **T2, the update of a variable.** The step `z + dt • f (θ, z)` carries the sensitivity `δ` to
`δ + dt • (A + B δ)`, with `A` and `B` the partial derivatives of `f` in the parameter and in `z`. -/
theorem hidden_update_sensitivity (f : ℝ × E → E) (z : ℝ → E) (δ A : E) (B : E →L[ℝ] E)
    (θ dt : ℝ) (hz : HasDerivAt z δ θ)
    (hf : HasFDerivAt f ((ContinuousLinearMap.toSpanSingleton ℝ A).coprod B) (θ, z θ)) :
    HasDerivAt (fun θ' => z θ' + dt • f (θ', z θ')) (δ + dt • (A + B δ)) θ :=
  hz.add ((step_sensitivity f z δ A B θ hz hf).const_smul dt)

/-- **T2, the mean of a recorded step.** With the recorded value `x` held fixed, the mean
`x + dt • f (θ, z θ)` has derivative `dt • (A + B δ)` in the parameter. -/
theorem recorded_mean_sensitivity {G : Type*} [NormedAddCommGroup G] [NormedSpace ℝ G]
    (f : ℝ × E → G) (z : ℝ → E) (δ : E) (A : G) (B : E →L[ℝ] G) (θ dt : ℝ) (x : G)
    (hz : HasDerivAt z δ θ)
    (hf : HasFDerivAt f ((ContinuousLinearMap.toSpanSingleton ℝ A).coprod B) (θ, z θ)) :
    HasDerivAt (fun θ' => x + dt • f (θ', z θ')) (dt • (A + B δ)) θ :=
  ((step_sensitivity f z δ A B θ hz hf).const_smul dt).const_add x

/-- **T2c.** The exponent `-(x' - m θ)² / (2 v)` of a Gaussian step with mean `m θ` and variance `v ≠ 0` has
derivative `(x' - m θ) / v * m'` in the parameter. -/
theorem gaussian_step_score (m : ℝ → ℝ) (m' θ x' v : ℝ) (hv : v ≠ 0) (hm : HasDerivAt m m' θ) :
    HasDerivAt (fun θ' => -(x' - m θ') ^ 2 / (2 * v)) ((x' - m θ) / v * m') θ := by
  have h := (((hm.const_sub x').pow 2).neg).div_const (2 * v)
  convert h using 1
  field_simp
  ring

/-- **T2e, Example A.** Let `z` solve `dz/dt = -γ (z - a x²)` at `t`. Then `δ = z - z0 exp (-γ t)` solves
`dδ/dt = -γ δ + γ a x²` at `t`, `b x z + (-(b x)) δ = b x z0 exp (-γ t)`, and `δ 0 = z 0 - z0` (zero when
`z0 = z 0`). That `δ` is the only solution with that start is not stated. -/
theorem exampleA_relabelling_transient (a b γ z0 : ℝ) (x z : ℝ → ℝ) (t : ℝ)
    (hz : HasDerivAt z (-(γ * (z t - a * x t ^ 2))) t) :
    HasDerivAt (fun s => z s - z0 * Real.exp (-(γ * s)))
        (-(γ * (z t - z0 * Real.exp (-(γ * t)))) + γ * (a * x t ^ 2)) t ∧
      b * x t * z t + -(b * x t) * (z t - z0 * Real.exp (-(γ * t)))
        = b * x t * z0 * Real.exp (-(γ * t)) ∧
      (fun s => z s - z0 * Real.exp (-(γ * s))) 0 = z 0 - z0 := by
  refine ⟨?_, by ring, by simp⟩
  have h1 : HasDerivAt (fun s : ℝ => -(γ * s)) (-γ) t := by
    simpa using ((hasDerivAt_id t).const_mul γ).neg
  have h2 := (h1.exp.const_mul z0)
  convert hz.sub h2 using 1
  ring

/-- **T3.** If `c ‖u‖ ≤ ‖Q (Dφ (G (dF (ι u))))‖` for one nonzero `u`, with `‖Q‖ ≤ 1` and `‖ι‖ ≤ 1`, then
`c ≤ ‖Dφ‖ ‖G‖ ‖dF‖`; and for `c > 0`, `1 / (‖Dφ‖ ‖G‖ ‖dF‖) ≤ 1 / c`. -/
theorem fit_condition_lower_bound {P R X Y W : Type*}
    [NormedAddCommGroup P] [NormedSpace ℝ P] [NormedAddCommGroup R] [NormedSpace ℝ R]
    [NormedAddCommGroup X] [NormedSpace ℝ X] [NormedAddCommGroup Y] [NormedSpace ℝ Y]
    [NormedAddCommGroup W] [NormedSpace ℝ W]
    (dF : P →L[ℝ] R) (G : R →L[ℝ] X) (Dφ : X →L[ℝ] Y) (ι : W →L[ℝ] P) (Q : Y →L[ℝ] Y)
    (hι : ‖ι‖ ≤ 1) (hQ : ‖Q‖ ≤ 1) (c : ℝ) (u : W) (hu : u ≠ 0)
    (hc : c * ‖u‖ ≤ ‖Q (Dφ (G (dF (ι u))))‖) :
    c ≤ ‖Dφ‖ * ‖G‖ * ‖dF‖ ∧ (0 < c → 1 / (‖Dφ‖ * ‖G‖ * ‖dF‖) ≤ 1 / c) := by
  have hpos : 0 < ‖u‖ := norm_pos_iff.mpr hu
  have h1 : ‖Q (Dφ (G (dF (ι u))))‖ ≤ ‖Dφ‖ * ‖G‖ * ‖dF‖ * ‖u‖ := by
    calc ‖Q (Dφ (G (dF (ι u))))‖ ≤ ‖Q‖ * ‖Dφ (G (dF (ι u)))‖ := Q.le_opNorm _
      _ ≤ 1 * ‖Dφ (G (dF (ι u)))‖ := by gcongr
      _ = ‖Dφ (G (dF (ι u)))‖ := one_mul _
      _ ≤ ‖Dφ‖ * ‖G (dF (ι u))‖ := Dφ.le_opNorm _
      _ ≤ ‖Dφ‖ * (‖G‖ * ‖dF (ι u)‖) := by gcongr; exact G.le_opNorm _
      _ ≤ ‖Dφ‖ * (‖G‖ * (‖dF‖ * ‖ι u‖)) := by gcongr; exact dF.le_opNorm _
      _ ≤ ‖Dφ‖ * (‖G‖ * (‖dF‖ * (‖ι‖ * ‖u‖))) := by gcongr; exact ι.le_opNorm _
      _ ≤ ‖Dφ‖ * (‖G‖ * (‖dF‖ * (1 * ‖u‖))) := by gcongr
      _ = ‖Dφ‖ * ‖G‖ * ‖dF‖ * ‖u‖ := by ring
  have h2 : c ≤ ‖Dφ‖ * ‖G‖ * ‖dF‖ := le_of_mul_le_mul_right (hc.trans h1) hpos
  exact ⟨h2, fun h0 => one_div_le_one_div_of_le h0 h2⟩

/-! ### Axioms, as a failing test -/

/-- info: 'ForwardErrorChain.flow_time_derivative_of_invariance' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms flow_time_derivative_of_invariance
/-- info: 'ForwardErrorChain.forward_error_eq_integral_of_flow' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms forward_error_eq_integral_of_flow
/-- info: 'ForwardErrorChain.linear_forward_error' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms linear_forward_error
/-- info: 'ForwardErrorChain.hidden_update_sensitivity' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms hidden_update_sensitivity
/-- info: 'ForwardErrorChain.recorded_mean_sensitivity' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms recorded_mean_sensitivity
/-- info: 'ForwardErrorChain.gaussian_step_score' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms gaussian_step_score
/-- info: 'ForwardErrorChain.exampleA_relabelling_transient' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms exampleA_relabelling_transient
/-- info: 'ForwardErrorChain.fit_condition_lower_bound' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms fit_condition_lower_bound

end ForwardErrorChain
