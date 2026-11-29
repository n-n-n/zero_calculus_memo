# Zero-Calculus Lean 4 Formalization Guide

This directory contains Lean 4 formalizations of core discrete results from the Zero-Calculus framework, starting with [`MarkovPowerIteration.lean`](./MarkovPowerIteration.lean).

If you are new to Lean 4, this guide explains both **how to run the file** and **what every piece of Lean syntax and proof tactic means**.

---

## 1. How to Run / Typecheck

Because `MarkovPowerIteration.lean` uses **Mathlib** (Lean's mathematics library), it needs an environment where Mathlib is already built. You can typecheck it using the `mathematics_in_lean` workspace:

```bash
cd /Users/naoaki/Work/math_phys_01/mathematics_in_lean
lake env lean /Users/naoaki/Work/math_phys_01/zero_calculus_memo/lean/MarkovPowerIteration.lean
```

- If the command exits with **no output** (exit code `0`), every definition and proof in the file is **100% mathematically verified** by Lean's kernel.
- If there is an error or a `sorry` (an unfinished proof), Lean will print the exact line number and remaining proof goal.

---

## 2. Lean 4 Basics Used in `MarkovPowerIteration.lean`

### 2.1 Functions as Vectors (`n → ℚ` vs. `Vector ℚ n`)

In Python or C, a vector of length $N$ is an array `v[0], ..., v[N-1]`.  
In Lean 4 + Mathlib, a finite-dimensional vector over the rationals `ℚ` is usually written as a **function type**:

```lean
v : n → ℚ
```

Here:
- `n : Type*` is the index type (for example, `Fin 3 = {0, 1, 2}`), **not** a natural number `ℕ`.
- `[Fintype n]` is a **typeclass** telling Lean that `n` has finitely many elements (so we can sum over all `i : n` using `∑ i, ...`).
- `[Nonempty n]` is a typeclass guaranteeing `n` has at least one element (so `|n| ≠ 0`).

> **Why not `Vector ℚ n`?**  
> In `Vector ℚ n`, `n` must be a natural number (`n : ℕ`), whereas Mathlib's `Matrix n n ℚ` expects `n` to be a `Type*` with `[Fintype n]`. Using `n → ℚ` makes `A.mulVec v` ($A v$) work seamlessly with all Mathlib matrix and sum lemmas.

### 2.2 `def` vs. `lemma` / `theorem`

- **`def`** defines a mathematical object or computation (e.g., `v0`, `step`, `iter`).
- **`lemma` / `theorem`** states a proposition (the type) and proves it (the value after `:= by`). In Lean, proving a theorem means constructing a valid proof object of that type.

### 2.3 Sections, Variables, and Namespaces

- `namespace ZeroCalculus ... end ZeroCalculus`: groups all names under `ZeroCalculus.*` (e.g., `ZeroCalculus.step`).
- `section PowerIteration ... end PowerIteration`: scopes `variable` declarations so we don't have to repeat `{n : Type*} [Fintype n]` on every lemma.
- `open BigOperators`: enables the mathematical summation notation `∑ i, f i`.

---

## 3. Guide to Proof Tactics (`by ...`)

When you write `:= by`, you enter **tactic mode**, where you transform the proof goal step by step until no goals remain. Here are all the tactics used in `MarkovPowerIteration.lean`:

| Tactic | What it does | Example |
| :--- | :--- | :--- |
| `intro x` | Assumes a `∀` variable or implication hypothesis `→` and names it `x`. | For goal `∀ i, 0 ≤ step A v i`, `intro i` gives `i : n` and changes the goal to `0 ≤ step A v i`. |
| `simp only [a, b]` | Simplifies the goal using *only* the listed definitions or lemmas (safer and faster than bare `simp`). | `simp only [step]` unfolds the definition of `step`. |
| `rw [h]` | Rewrites the goal using an equality `h : X = Y` (replaces `X` with `Y`). Use `rw [← h]` to rewrite right-to-left (`Y` → `X`). | `rw [Finset.sum_comm]` swaps $\sum_i \sum_j$ into $\sum_j \sum_i$. |
| `exact e` | Closes the goal immediately by providing a proof term `e` whose type matches the goal. | `exact div_self hnorm` closes `x / x = 1` when `hnorm : x ≠ 0`. |
| `have h : T := by ...` | Introduces a local helper fact `h` of type `T` inside a proof. | `have hnorm : ∑ i, A.mulVec v i = 1 := by ...` |
| `ext i` | **Function extensionality**: to prove two functions `f = g` are equal, prove `f i = g i` for an arbitrary `i`. | Used in `step_eq_mulVec_of_colStochastic` to prove `step A v = A.mulVec v`. |
| `refine ...` | Like `exact`, but allows leaving subgoals as `?_` to be proved afterward. | `refine Finset.sum_congr rfl (fun j _ => ?_)` reduces equality of sums to equality of each term. |
| `induction k with ...` | Proof by mathematical induction on `k : ℕ` (`zero` case and `succ m ih` case). | Used in `iter_on_simplex` to prove the property for all `k ≥ 1`. |
| `cases m with ...` | Case split on an inductive value (e.g., `m = 0` vs. `m = m' + 1`). | Separates `k = 1` (base case) from `k = m' + 2` (inductive step). |
| `obtain ⟨a, b⟩ := h` | Unpacks a conjunction (`A ∧ B`) or existential (`∃ x, P x`) hypothesis into its parts. | `obtain ⟨hnonneg, hsum⟩ := ih hm` extracts both non-negativity and sum-to-1 from the induction hypothesis. |
| `omega` | Automatically solves linear integer/natural-number arithmetic goals (including contradictions like `0 ≥ 1`). | Closes the unreachable `k = 0` case when `hk : k ≥ 1`. |

---

## 4. Walkthrough of `MarkovPowerIteration.lean`

### Part 1: Normalized Power Iteration (`PowerIteration`)

In **Module 11**, discrete master-equation dynamics evolves a probability distribution $p_t(z)$ via a transition matrix $P(x \mid z) = A_{x,z}$:
$$p_{t+1}(x) = \sum_z A_{x,z}\, p_t(z) = (A p_t)(x).$$

1. **`v0`** — Initial uniform vector `(1, 1, ..., 1)`.
2. **`step A v`** — Computes `next_v = A.mulVec v`, divides by `norm = ∑ i, next_v i`, and returns `fun i => next_v i / norm`.
3. **`iter A k`** — Applies `step A` recursively `k` times starting from `v0 n`.
4. **`step_nonneg`** — Shows that if `A` and `v` are entrywise `≥ 0`, then `A.mulVec v` is `≥ 0` (`Finset.sum_nonneg` + `mul_nonneg`), so dividing by its sum stays `≥ 0` (`div_nonneg`).
5. **`step_sum_eq_one`** — Uses `div_eq_mul_inv` and `← Finset.sum_mul` to factor out `norm⁻¹`, then `mul_inv_cancel₀ hnorm` proves `(∑ i, next_v i) * (∑ i, next_v i)⁻¹ = 1`.
6. **`mulVec_sum_eq_of_colStochastic`** — Assumes `∀ j, ∑ i, A i j = 1` (each column sums to `1`, i.e., $\sum_x P(x \mid z) = 1$). Swapping the double sum (`Finset.sum_comm`) proves $\sum_i (Av)_i = \sum_j v_j$ (total probability mass is conserved).
7. **`step_eq_mulVec_of_colStochastic`** — If `A` is column-stochastic and `∑ j, v j = 1`, then `norm = 1`, so `step A v = A.mulVec v` (normalization is a no-op once on the simplex).
8. **`iter_on_simplex`** — Combines the lemmas by induction on `k` to prove that for all `k ≥ 1`, `iter A k` is non-negative and sums to `1` (lies on the probability simplex).

### Part 2: Algebraic Integral Fluctuation Theorem (`IntegralFluctuationTheorem`)

In **Modules 06 and 12**, the Integral Fluctuation Theorem (IFT) states that:
$$\left\langle e^{-\Delta s_{\text{tot}}} \right\rangle = \sum_{\omega \in \Omega} P(\omega)\, \frac{P_{\mathrm{rev}}(\omega)}{P(\omega)} = 1.$$

In **`ift_algebraic`**:
- `hP_pos : ∀ ω, 0 < P ω` ensures `P ω ≠ 0` (`ne_of_gt`).
- `mul_div_cancel₀` cancels `P ω * (P_rev ω / P ω)` to `P_rev ω` for every trajectory `ω`.
- `hPrev_sum : ∑ ω, P_rev ω = 1` finishes the proof in two lines—no integrals, no limits, no measure theory required.
