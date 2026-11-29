# Mathematical Interpretation of `Submodularity.lean`

This document translates the definitions and proofs in [`Submodularity.lean`](./Submodularity.lean) into standard mathematical notation, connecting to **Modules 05, 10, and 13** (where submodularity marks the polynomial-time tractability boundary for energy landscapes and physical relaxation).

---

## 1. Definitions

Let $\Omega$ be a ground set (`α : Type*` with `[DecidableEq α]`), and let $f : 2^\Omega \to \mathbb{Q}$ (`f : Finset α → ℚ`) be a rational-valued set function.

### 1.1 Submodularity (`IsSubmodular`)

$$f(A \cup B) + f(A \cap B) \le f(A) + f(B) \quad \forall A, B \subseteq \Omega.$$

### 1.2 Diminishing Marginal Returns (`HasDiminishingReturns`)

For any $A \subseteq B \subseteq \Omega$ and any element $x \notin B$:
$$f(B \cup \{x\}) - f(B) \le f(A \cup \{x\}) - f(A).$$
*(Adding $x$ to a larger set $B$ yields a smaller or equal marginal gain than adding $x$ to a smaller set $A$.)*

---

## 2. Main Equivalence (`submodular_iff_diminishingReturns`)

$$f \text{ is submodular} \quad \Longleftrightarrow \quad f \text{ has diminishing marginal returns}.$$

### Direction ($\Rightarrow$): Submodularity $\implies$ Diminishing Marginal Returns

Given $A \subseteq B$ and $x \notin B$, set $A' = A \cup \{x\}$ and $B' = B$. Then:
- $A' \cup B' = (A \cup \{x\}) \cup B = B \cup \{x\}$ (since $A \subseteq B$),
- $A' \cap B' = (A \cup \{x\}) \cap B = A$ (since $A \subseteq B$ and $x \notin B$).

Applying submodularity to $(A', B')$:
$$f(B \cup \{x\}) + f(A) \le f(A \cup \{x\}) + f(B)$$
Rearranging gives:
$$f(B \cup \{x\}) - f(B) \le f(A \cup \{x\}) - f(A).$$

### Direction ($\Leftarrow$): Diminishing Marginal Returns $\implies$ Submodularity

1. **Helper Lemma (`marginal_gain_antitone`):**  
   For any $S \subseteq T$ and any finite set $D$ disjoint from $T$ ($T \cap D = \emptyset$), induction on $|D|$ shows:
   $$f(T \cup D) - f(T) \le f(S \cup D) - f(S).$$
   - *Base case ($D = \emptyset$):* $0 \le 0$.
   - *Inductive step ($D \to D \cup \{x\}$ with $x \notin T \cup D$):*  
     $$\begin{aligned}
     f(T \cup D \cup \{x\}) - f(T)
     &= \bigl[f((T \cup D) \cup \{x\}) - f(T \cup D)\bigr] + \bigl[f(T \cup D) - f(T)\bigr] \\
     &\le \bigl[f((S \cup D) \cup \{x\}) - f(S \cup D)\bigr] + \bigl[f(S \cup D) - f(S)\bigr] \\
     &= f(S \cup D \cup \{x\}) - f(S).
     \end{aligned}$$

2. **Main Step:**  
   For arbitrary $A, B \subseteq \Omega$, instantiate $S = A \cap B$, $T = B$, and $D = A \setminus B$:
   - $S \subseteq T$ ($A \cap B \subseteq B$),
   - $T \cap D = B \cap (A \setminus B) = \emptyset$,
   - $T \cup D = B \cup (A \setminus B) = A \cup B$,
   - $S \cup D = (A \cap B) \cup (A \setminus B) = A$.

   Substituting into `marginal_gain_antitone` gives:
   $$f(A \cup B) - f(B) \le f(A) - f(A \cap B) \quad \Longleftrightarrow \quad f(A \cup B) + f(A \cap B) \le f(A) + f(B).$$
