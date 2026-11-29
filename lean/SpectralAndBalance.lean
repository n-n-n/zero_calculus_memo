import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# Detailed Balance and Bi-Orthogonal Eigensystems (Module 11)

This module formalizes two foundational algebraic results from discrete spectral dynamics:
1. **Detailed Balance implies Stationarity**:
   If a column-stochastic matrix $A$ ($A_{i,j} = P(i \mid j)$) satisfies detailed balance
   with respect to $\pi$, i.e., $A_{i,j} \pi_j = A_{j,i} \pi_i$ for all $i, j$, then
   $\pi$ is a stationary distribution: $A \pi = \pi$.
2. **Bi-Orthogonality of Left and Right Eigenvectors**:
   For any square matrix $A$ (even non-symmetric, as in Non-Equilibrium Steady States),
   a left eigenvector $l_i$ with eigenvalue $\lambda_i$ and a right eigenvector $r_j$
   with eigenvalue $\lambda_j \neq \lambda_i$ are orthogonal: $\langle l_i, r_j \rangle = 0$.
-/

open BigOperators

namespace ZeroCalculus

section DetailedBalance

variable {n : Type*} [Fintype n]

/-- **Detailed Balance implies Stationarity**:
If `A` is column-stochastic (`∀ j, ∑ i, A i j = 1`) and satisfies detailed balance
`A i j * π j = A j i * π i` for all `i, j`, then `A.mulVec π = π`. -/
theorem stationary_of_detailedBalance (A : Matrix n n ℚ) (π : n → ℚ)
    (hcol : ∀ j, ∑ i, A i j = 1)
    (hdb : ∀ i j, A i j * π j = A j i * π i) :
    A.mulVec π = π := by
  ext i
  simp only [Matrix.mulVec, dotProduct]
  have hswap : ∑ j, A i j * π j = ∑ j, A j i * π i :=
    Finset.sum_congr rfl (fun j _ => hdb i j)
  rw [hswap, ← Finset.sum_mul, hcol i, one_mul]

end DetailedBalance

section BiOrthogonality

variable {n : Type*} [Fintype n]

/-- **Bi-Orthogonality of Left and Right Eigenvectors**:
If `A.vecMul l = μ • l` (i.e. `lᵀ A = μ lᵀ`), `A.mulVec r = ν • r` (i.e. `A r = ν r`),
and `μ ≠ ν`, then `dotProduct l r = 0`. -/
theorem biorthogonal_of_distinct_eigenvalues (A : Matrix n n ℚ)
    (l r : n → ℚ) (μ ν : ℚ)
    (hl : A.vecMul l = μ • l)
    (hr : A.mulVec r = ν • r)
    (hne : μ ≠ ν) :
    dotProduct l r = 0 := by
  have h1 : dotProduct (A.vecMul l) r = μ * dotProduct l r := by
    rw [hl, smul_dotProduct, smul_eq_mul]
  have h2 : dotProduct l (A.mulVec r) = ν * dotProduct l r := by
    rw [hr, dotProduct_smul, smul_eq_mul]
  have hassoc : dotProduct (A.vecMul l) r = dotProduct l (A.mulVec r) := by
    rw [Matrix.dotProduct_mulVec]
  have hdiff : (μ - ν) * dotProduct l r = 0 := by
    rw [sub_mul, ← h1, ← h2, hassoc, sub_self]
  rcases mul_eq_zero.mp hdiff with hμν | hdot
  · exact absurd (sub_eq_zero.mp hμν) hne
  · exact hdot

end BiOrthogonality

end ZeroCalculus
