# Mathematical Interpretation of `MarkovPowerIteration.lean`

This document translates every definition, lemma, and theorem in [`MarkovPowerIteration.lean`](./MarkovPowerIteration.lean) into standard mathematical notation and derivations.

---

## Setup & Notation

Let $n$ be a finite index set (`{n : Type*} [Fintype n]`), e.g. $n = \{1, \dots, d\}$.

- A **vector** `v : n → ℚ` is a function $v : n \to \mathbb{Q}$, written componentwise as $v_i \in \mathbb{Q}$ for $i \in n$.
- A **matrix** `A : Matrix n n ℚ` is an array $A \in \mathbb{Q}^{n \times n}$ with entries $A_{i,j}$.
- **Matrix-vector multiplication** `A.mulVec v` is:
  $$(A v)_i = \sum_{j \in n} A_{i,j}\, v_j.$$

---

## Part 1: Normalized Power Iteration (`PowerIteration`)

### 1.1 Initial Vector `v0`

```lean
def v0 (n : Type*) : n → ℚ := fun _ => 1
```

$$v^{(0)}_i = 1 \quad \text{for all } i \in n.$$

---

### 1.2 One Normalized Step `step`

```lean
def step (A : Matrix n n ℚ) (v : n → ℚ) : n → ℚ :=
  let next_v := A.mulVec v
  let norm := ∑ i, next_v i
  fun i => next_v i / norm
```

Given $v \in \mathbb{Q}^n$, define the unnormalized next vector $w = A v$ and its component sum $Z = \sum_{k \in n} w_k$. Then:

$$\operatorname{step}(A, v)_i = \frac{(A v)_i}{\sum_{k \in n} (A v)_k} = \frac{\sum_{j \in n} A_{i,j}\, v_j}{\sum_{k \in n} \sum_{j \in n} A_{k,j}\, v_j}.$$

*(Note: when $A v \ge 0$, $\sum_k (A v)_k$ is the $\ell_1$ norm $\|A v\|_1$, so $\operatorname{step}(A, v)$ projects $A v$ onto the unit simplex.)*

---

### 1.3 Recursive Sequence `iter`

```lean
def iter (A : Matrix n n ℚ) : ℕ → (n → ℚ)
  | 0 => v0 n
  | k + 1 => step A (iter A k)
```

$$v^{(0)} = \mathbf{1}, \qquad v^{(k+1)} = \operatorname{step}\!\left(A,\, v^{(k)}\right) \quad (k \ge 0).$$

---

### 1.4 Non-Negativity Preservation `step_nonneg`

**Statement:** If $A_{i,j} \ge 0$ for all $i,j \in n$ and $v_j \ge 0$ for all $j \in n$, then
$$\operatorname{step}(A, v)_i \ge 0 \quad \text{for all } i \in n.$$

**Mathematical Proof:**
1. For every $k \in n$, since $A_{k,j} \ge 0$ and $v_j \ge 0$, each product $A_{k,j} v_j \ge 0$, hence:
   $$(A v)_k = \sum_{j \in n} A_{k,j}\, v_j \ge 0.$$
2. Summing over $k \in n$ gives $\sum_{k \in n} (A v)_k \ge 0$.
3. The ratio of two non-negative numbers is non-negative (in Lean/$\mathbb{Q}$, $x / 0 = 0 \ge 0$ as well):
   $$\operatorname{step}(A, v)_i = \frac{(A v)_i}{\sum_{k \in n} (A v)_k} \ge 0.$$

---

### 1.5 Normalization `step_sum_eq_one`

**Statement:** If $\sum_{i \in n} (A v)_i \ne 0$, then
$$\sum_{i \in n} \operatorname{step}(A, v)_i = 1.$$

**Mathematical Proof:**
Let $Z = \sum_{i \in n} (A v)_i \ne 0$. Factoring $Z^{-1}$ out of the finite sum:
$$\sum_{i \in n} \operatorname{step}(A, v)_i = \sum_{i \in n} (A v)_i \cdot Z^{-1} = \left(\sum_{i \in n} (A v)_i\right) Z^{-1} = Z \cdot Z^{-1} = 1.$$

---

### 1.6 Mass Conservation for Column-Stochastic Matrices `mulVec_sum_eq_of_colStochastic`

**Statement:** Suppose $A$ is **column-stochastic**, i.e.,
$$\sum_{i \in n} A_{i,j} = 1 \quad \text{for all } j \in n$$
*(In Zero-Calculus Module 11, $A_{i,j} = P(i \mid j)$ is the transition probability from state $j$ to state $i$.)*  
Then for any vector $v \in \mathbb{Q}^n$:
$$\sum_{i \in n} (A v)_i = \sum_{j \in n} v_j.$$

**Mathematical Proof:**
Swap the finite double sum (`Finset.sum_comm`):
$$\sum_{i \in n} (A v)_i = \sum_{i \in n} \sum_{j \in n} A_{i,j}\, v_j = \sum_{j \in n} \left(\sum_{i \in n} A_{i,j}\right) v_j = \sum_{j \in n} 1 \cdot v_j = \sum_{j \in n} v_j.$$

---

### 1.7 Normalization Is Redundant on the Simplex `step_eq_mulVec_of_colStochastic`

**Statement:** If $A$ is column-stochastic and $\sum_{j \in n} v_j = 1$, then
$$\operatorname{step}(A, v) = A v.$$

**Mathematical Proof:**
By `mulVec_sum_eq_of_colStochastic`,
$$\sum_{i \in n} (A v)_i = \sum_{j \in n} v_j = 1.$$
Hence for every $i \in n$:
$$\operatorname{step}(A, v)_i = \frac{(A v)_i}{1} = (A v)_i.$$

---

### 1.8 Simplex Invariance for All Iterates `iter_on_simplex`

**Statement:** Suppose $n \neq \emptyset$ (`[Nonempty n]`), $A_{i,j} \ge 0$, and $\sum_{i \in n} A_{i,j} = 1$ for all $j \in n$. Then for every $k \ge 1$:
$$v^{(k)}_i \ge 0 \quad (\forall i \in n) \qquad \text{and} \qquad \sum_{i \in n} v^{(k)}_i = 1.$$
That is, $v^{(k)} \in \Delta^{|n|-1}$ (the probability simplex) for all $k \ge 1$.

**Mathematical Proof (by induction on $k \ge 1$):**
- **Base case ($k = 1$):** $v^{(1)} = \operatorname{step}(A, v^{(0)})$ where $v^{(0)}_j = 1 \ge 0$. Since $n \neq \emptyset$, $|n| \ge 1$, so by mass conservation:
  $$\sum_{i \in n} (A v^{(0)})_i = \sum_{j \in n} 1 = |n| \neq 0.$$
  Applying `step_nonneg` and `step_sum_eq_one` yields $v^{(1)}_i \ge 0$ and $\sum_i v^{(1)}_i = 1$.
- **Inductive step ($k = m + 1 \to m + 2$, with $m + 1 \ge 1$):** Assume $v^{(m+1)}_i \ge 0$ and $\sum_j v^{(m+1)}_j = 1$. By mass conservation,
  $$\sum_{i \in n} \left(A v^{(m+1)}\right)_i = \sum_{j \in n} v^{(m+1)}_j = 1 \neq 0.$$
  Applying `step_nonneg` and `step_sum_eq_one` to $v^{(m+1)}$ yields $v^{(m+2)}_i \ge 0$ and $\sum_i v^{(m+2)}_i = 1$.

---

## Part 2: Algebraic Integral Fluctuation Theorem (`IntegralFluctuationTheorem`)

### 2.1 `ift_algebraic`

**Statement:** Let $\Omega$ be a finite trajectory space (`[Fintype Ω]`). Let $P, P_{\mathrm{rev}} : \Omega \to \mathbb{Q}$ satisfy:
1. $P(\omega) > 0$ for all $\omega \in \Omega$,
2. $\sum_{\omega \in \Omega} P_{\mathrm{rev}}(\omega) = 1$.

Then:
$$\sum_{\omega \in \Omega} P(\omega) \cdot \frac{P_{\mathrm{rev}}(\omega)}{P(\omega)} = 1.$$

**Physics & Proof:**
In stochastic thermodynamics (Modules 06 and 12), the total trajectory entropy production is
$$\Delta s_{\mathrm{tot}}(\omega) = \ln \frac{P(\omega)}{P_{\mathrm{rev}}(\omega)} \quad \Longleftrightarrow \quad e^{-\Delta s_{\mathrm{tot}}(\omega)} = \frac{P_{\mathrm{rev}}(\omega)}{P(\omega)}.$$
In Zero-Calculus, we work directly with the algebraic ratio $P_{\mathrm{rev}}(\omega) / P(\omega) \in \mathbb{Q}$ without needing $\exp$ or $\ln$. Since $P(\omega) > 0 \implies P(\omega) \neq 0$, each term cancels pointwise:
$$P(\omega) \cdot \frac{P_{\mathrm{rev}}(\omega)}{P(\omega)} = P_{\mathrm{rev}}(\omega).$$
Summing over $\omega \in \Omega$ immediately gives:
$$\left\langle e^{-\Delta s_{\mathrm{tot}}} \right\rangle = \sum_{\omega \in \Omega} P_{\mathrm{rev}}(\omega) = 1.$$
