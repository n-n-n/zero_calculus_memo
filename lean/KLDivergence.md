# Mathematical Interpretation of `KLDivergence.lean`

This document translates the definitions and proofs in [`KLDivergence.lean`](./KLDivergence.lean) into standard mathematical notation, connecting to **Modules 06 and 12** (the Second Law of Thermodynamics as non-negativity of trajectory KL divergence).

---

## 1. Definition (`klDiv`)

Let $\Omega$ be a finite state or trajectory space (`[Fintype Ω]`), and let $P, Q : \Omega \to \mathbb{R}$. The **Kullback–Leibler divergence** from $Q$ to $P$ is:

$$D_{\mathrm{KL}}(P \,\|\, Q) = \sum_{\omega \in \Omega} P(\omega)\, \ln \frac{P(\omega)}{Q(\omega)}.$$

*(In Lean/Mathlib, `0 * Real.log 0 = 0`, matching the standard convention $0 \ln 0 = 0$.)*

---

## 2. Pointwise Gibbs Lower Bound (`klDiv_term_ge`)

For any real numbers $p \ge 0$ and $q > 0$:
$$p - q \le p \ln \frac{p}{q}.$$

### Proof
- **Case $p = 0$:** The left-hand side is $-q < 0$ (since $q > 0$), and the right-hand side is $0$, so $-q \le 0$ holds.
- **Case $p > 0$:** Apply the elementary logarithm inequality $\ln x \le x - 1$ (`Real.log_le_sub_one_of_pos`) to $x = \frac{q}{p} > 0$:
  $$\ln \frac{q}{p} \le \frac{q}{p} - 1 \quad \Longrightarrow \quad -\ln \frac{q}{p} = \ln \frac{p}{q} \ge 1 - \frac{q}{p}.$$
  Multiplying both sides by $p > 0$ yields:
  $$p \ln \frac{p}{q} \ge p\left(1 - \frac{q}{p}\right) = p - q.$$

---

## 3. Gibbs' Inequality / Second Law (`klDiv_nonneg`)

### Statement
If $P, Q : \Omega \to \mathbb{R}$ are normalized probability distributions ($\sum_\omega P(\omega) = 1$, $\sum_\omega Q(\omega) = 1$) with $P(\omega) \ge 0$ and $Q(\omega) > 0$ for all $\omega \in \Omega$, then:
$$D_{\mathrm{KL}}(P \,\|\, Q) \ge 0.$$

### Proof
Sum the pointwise bound `klDiv_term_ge` over all $\omega \in \Omega$:
$$D_{\mathrm{KL}}(P \,\|\, Q) = \sum_{\omega \in \Omega} P(\omega) \ln \frac{P(\omega)}{Q(\omega)} \ge \sum_{\omega \in \Omega} \bigl(P(\omega) - Q(\omega)\bigr) = \sum_{\omega \in \Omega} P(\omega) - \sum_{\omega \in \Omega} Q(\omega) = 1 - 1 = 0.$$

### Physical Meaning (Modules 06 & 12)
Setting $P(\omega)$ to the forward trajectory probability and $Q(\omega) = P_{\mathrm{rev}}(\omega)$ to the time-reversed trajectory probability gives:
$$\langle \Delta s_{\mathrm{tot}} \rangle = \sum_{\omega \in \Omega} P(\omega) \ln \frac{P(\omega)}{P_{\mathrm{rev}}(\omega)} = D_{\mathrm{KL}}(P \,\|\, P_{\mathrm{rev}}) \ge 0,$$
which is the **Second Law of Thermodynamics** derived directly from finite-sum algebra and convexity of $\ln$.
