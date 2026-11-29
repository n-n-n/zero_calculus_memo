import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith

/-!
# KL Divergence Non-Negativity and the Second Law (Modules 06, 12)

This module formalizes **Gibbs' inequality** (non-negativity of the Kullback-Leibler
divergence) on any finite state or trajectory space $\Omega$:
$$D_{\mathrm{KL}}(P \,\|\, Q) = \sum_{\omega \in \Omega} P(\omega) \ln \frac{P(\omega)}{Q(\omega)} \ge 0.$$
In stochastic thermodynamics, setting $Q = P_{\mathrm{rev}}$ gives the Second Law:
$$\langle \Delta s_{\mathrm{tot}} \rangle = D_{\mathrm{KL}}(P \,\|\, P_{\mathrm{rev}}) \ge 0.$$
-/

open BigOperators

namespace ZeroCalculus

section KLDivergence

variable {Ω : Type*} [Fintype Ω]

/-- Finite-space Kullback-Leibler divergence `∑ ω, P ω * Real.log (P ω / Q ω)`. -/
noncomputable def klDiv (P Q : Ω → ℝ) : ℝ :=
  ∑ ω, P ω * Real.log (P ω / Q ω)

/-- Pointwise Gibbs lower bound: `P ω - Q ω ≤ P ω * Real.log (P ω / Q ω)`
whenever `0 ≤ P ω` and `0 < Q ω`. -/
lemma klDiv_term_ge (p q : ℝ) (hp : 0 ≤ p) (hq : 0 < q) :
    p - q ≤ p * Real.log (p / q) := by
  rcases eq_or_lt_of_le hp with rfl | hp_pos
  · simp only [zero_sub, zero_mul]
    linarith [hq]
  · have hqp : 0 < q / p := div_pos hq hp_pos
    have hlog : Real.log (q / p) ≤ q / p - 1 := Real.log_le_sub_one_of_pos hqp
    have hinv : Real.log (p / q) = -Real.log (q / p) := by
      rw [← Real.log_inv, inv_div]
    have hineq : 1 - q / p ≤ Real.log (p / q) := by
      rw [hinv]
      linarith [hlog]
    have hmul := mul_le_mul_of_nonneg_left hineq hp
    have hsimp : p * (1 - q / p) = p - q := by
      rw [mul_sub, mul_one, mul_div_cancel₀ q (ne_of_gt hp_pos)]
    linarith [hmul, hsimp]

/-- **Gibbs' Inequality (KL Divergence Non-Negativity)**:
If `P` and `Q` are normalized probability distributions on `Ω` with `0 ≤ P ω` and `0 < Q ω`,
then `0 ≤ klDiv P Q`. -/
theorem klDiv_nonneg (P Q : Ω → ℝ)
    (hP_nonneg : ∀ ω, 0 ≤ P ω)
    (hP_sum : ∑ ω, P ω = 1)
    (hQ_pos : ∀ ω, 0 < Q ω)
    (hQ_sum : ∑ ω, Q ω = 1) :
    0 ≤ klDiv P Q := by
  have hsum : ∑ ω, (P ω - Q ω) ≤ ∑ ω, P ω * Real.log (P ω / Q ω) :=
    Finset.sum_le_sum (fun ω _ => klDiv_term_ge (P ω) (Q ω) (hP_nonneg ω) (hQ_pos ω))
  rw [Finset.sum_sub_distrib, hP_sum, hQ_sum, sub_self] at hsum
  exact hsum

end KLDivergence

end ZeroCalculus
