# Mathematical Interpretation of `SpectralAndBalance.lean`

This document translates every theorem in [`SpectralAndBalance.lean`](./SpectralAndBalance.lean) into standard mathematical notation and step-by-step derivations, connecting directly to **Module 04** (Detailed Balance) and **Module 11** (Bi-Orthogonal Spectral Dynamics).

---

## 1. Detailed Balance Implies Stationarity (`stationary_of_detailedBalance`)

### Lean Statement
```lean
theorem stationary_of_detailedBalance (A : Matrix n n ℚ) (π : n → ℚ)
    (hcol : ∀ j, ∑ i, A i j = 1)
    (hdb : ∀ i j, A i j * π j = A j i * π i) :
    A.mulVec π = π
```

### Mathematical Translation
Let $A \in \mathbb{Q}^{n \times n}$ be a **column-stochastic** transition matrix, where $A_{i,j} = P(i \mid j)$ is the probability of transitioning from state $j$ to state $i$:
$$\sum_{i \in n} A_{i,j} = 1 \quad \text{for all } j \in n.$$

Suppose $\pi : n \to \mathbb{Q}$ satisfies **Detailed Balance** with $A$:
$$A_{i,j}\, \pi_j = A_{j,i}\, \pi_i \quad \text{for all } i, j \in n.$$
*(Physically, the probability flux $j \to i$ equals the reverse flux $i \to j$ for every pair of states.)*

Then $\pi$ is automatically a **stationary distribution** of $A$:
$$(A \pi)_i = \pi_i \quad \text{for all } i \in n.$$

### Mathematical Proof
For any state $i \in n$:
$$(A \pi)_i = \sum_{j \in n} A_{i,j}\, \pi_j = \sum_{j \in n} A_{j,i}\, \pi_i = \left(\sum_{j \in n} A_{j,i}\right) \pi_i = 1 \cdot \pi_i = \pi_i.$$

### Lean Proof Notes
- `ext i` reduces vector equality `A.mulVec π = π` to componentwise equality `(A.mulVec π) i = π i`.
- `Finset.sum_congr rfl (fun j _ => hdb i j)` replaces each term `A i j * π j` inside the sum with `A j i * π i`.
- `← Finset.sum_mul` factors out `π i` from the sum, and `hcol i` simplifies `∑ j, A j i` to `1`.

---

## 2. Bi-Orthogonality of Left and Right Eigenvectors (`biorthogonal_of_distinct_eigenvalues`)

### Lean Statement
```lean
theorem biorthogonal_of_distinct_eigenvalues (A : Matrix n n ℚ)
    (l r : n → ℚ) (μ ν : ℚ)
    (hl : A.vecMul l = μ • l)
    (hr : A.mulVec r = ν • r)
    (hne : μ ≠ ν) :
    dotProduct l r = 0
```

### Mathematical Translation
In Non-Equilibrium Steady States (NESS, **Module 11**), detailed balance breaks down and the transition matrix $A$ is **not symmetric** ($A^\top \neq A$). Consequently, its left and right eigenvectors differ:

- $l \in \mathbb{Q}^n$ is a **left eigenvector** with eigenvalue $\mu$ (`A.vecMul l = μ • l`):
  $$l^\top A = \mu\, l^\top, \qquad \text{i.e.,} \quad \sum_{i \in n} l_i\, A_{i,j} = \mu\, l_j.$$
- $r \in \mathbb{Q}^n$ is a **right eigenvector** with eigenvalue $\nu$ (`A.mulVec r = ν • r`):
  $$A r = \nu\, r, \qquad \text{i.e.,} \quad \sum_{j \in n} A_{i,j}\, r_j = \nu\, r_i.$$

If $\mu \neq \nu$, then $l$ and $r$ are **bi-orthogonal**:
$$\langle l, r \rangle = \sum_{i \in n} l_i\, r_i = 0.$$

### Mathematical Proof
Evaluate the bilinear form $l^\top A r$ in two ways (associativity of matrix multiplication, `Matrix.dotProduct_mulVec`):

1. Acting $A$ on the left (`hl`):
   $$\langle l^\top A,\, r \rangle = \langle \mu l,\, r \rangle = \mu\, \langle l, r \rangle.$$
2. Acting $A$ on the right (`hr`):
   $$\langle l,\, A r \rangle = \langle l,\, \nu r \rangle = \nu\, \langle l, r \rangle.$$

Since $\langle l^\top A, r \rangle = \langle l, A r \rangle$, we have:
$$\mu\, \langle l, r \rangle = \nu\, \langle l, r \rangle \quad \Longrightarrow \quad (\mu - \nu)\, \langle l, r \rangle = 0.$$
Because $\mu \neq \nu$ ($\mu - \nu \neq 0$), we conclude:
$$\langle l, r \rangle = 0.$$

### Lean Proof Notes
- `Matrix.dotProduct_mulVec` is Mathlib's lemma that `dotProduct (A.vecMul l) r = dotProduct l (A.mulVec r)` (associativity $l^\top (A r) = (l^\top A) r$).
- `rw [sub_mul, ← h1, ← h2, hassoc, sub_self]` expands `(μ - ν) * dotProduct l r` into `μ * dotProduct l r - ν * dotProduct l r`, rewrites both terms using `h1` and `h2`, equates them via `hassoc`, and closes `x - x = 0` with `sub_self`.
- `rcases mul_eq_zero.mp hdiff with hμν | hdot` splits $a \cdot b = 0$ into $a = 0$ or $b = 0$; the first case contradicts `hne : μ ≠ ν` (`absurd`), leaving `dotProduct l r = 0`.
