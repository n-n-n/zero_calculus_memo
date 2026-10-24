# Module 06: Discrete Trajectory Thermodynamics and Fluctuation Theorems

## Table of Contents
1. [Discrete Trajectory Space & Skorokhod Decomposition](#1-discrete-trajectory-space--skorokhod-decomposition)
2. [The Two-Step Protocol: Exact Algebraic Separation of Work and Heat](#2-the-two-step-protocol-exact-algebraic-separation-of-work-and-heat)
   - 2.4 [Submodular Interpretation of Work and Heat](#24-submodular-interpretation-of-work-and-heat)
3. [Trajectory Probability Measures & Time-Reversed Dynamics](#3-trajectory-probability-measures--time-reversed-dynamics)
4. [Entropy Production as a Radon-Nikodym Derivative](#4-entropy-production-as-a-radon-nikodym-derivative)
5. [Exact Algebraic Cancellation in the Integral Fluctuation Theorem (IFT)](#5-exact-algebraic-cancellation-in-the-integral-fluctuation-theorem-ift)
6. [Connection to the Jarzynski Equality and Crooks Relation](#6-connection-to-the-jarzynski-equality-and-crooks-relation)
   - 6.3 [Zero-Calculus Interpretation: Eliminating Continuous $\beta$](#63-zero-calculus-interpretation-eliminating-continuous-beta)
7. [The Second Law as Relative Entropy $D_{\text{KL}}(P \parallel \tilde{P}) \ge 0$](#7-the-second-law-as-relative-entropy-d_textklp-parallel-tildep-ge-0)
8. [Genesis of Markov Kernels from Partial Exchangeability (Diaconis-Freedman)](#8-genesis-of-markov-kernels-from-partial-exchangeability-diaconis-freedman)
   - 8.2 [Connection to Submodular Clustering](#82-connection-to-submodular-clustering)

---

## 1. Discrete Trajectory Space & Skorokhod Decomposition

Conventional non-equilibrium statistical mechanics models stochastic trajectories via continuous-time differential equations:
$$\frac{d}{dt} p_t(x) = \sum_{x' \neq x} [w_t(x' \to x) p_t(x') - w_t(x \to x') p_t(x)]$$
In the Zero-Calculus framework, time evolution is treated directly on the space of piecewise-constant cadlag trajectories (the **Skorokhod space** $\Omega_T$) over an observation interval $[0, T]$:

### 1.1 Direct Sum Decomposition
Any trajectory $\omega$ with $n$ jumps decomposes into:
$$\Omega_T = \bigcup_{n=0}^\infty \Omega_T^{(n)}$$
where $\Omega_T^{(n)}$ is the space of trajectories having exactly $n$ jumps. An individual trajectory $\omega \in \Omega_T^{(n)}$ is uniquely specified by:
$$\omega = (x_0, x_1, \dots, x_n; t_1, t_2, \dots, t_n)$$
where:
- $(x_0, x_1, \dots, x_n) \in \mathcal{X}^{n+1}$ is the sequence of visited discrete states.
- $(t_1, t_2, \dots, t_n)$ is the sequence of jump times residing on the simplex:
  $$\Delta_T^{(n)} \equiv \{ (t_1, \dots, t_n) \in \mathbb{R}^n \mid 0 < t_1 < t_2 < \dots < t_n < T \}$$

### 1.2 Irregular Discrete Time Chain
For a discrete sequence of observation checkpoints $0 = t_0 < t_1 < \dots < t_M = T$ with durations $\Delta t_k = t_k - t_{k-1} > 0$, the trajectory is given by the discrete chain:
$$\Gamma = ((x_0, t_0), (x_1, t_1), \dots, (x_M, t_M))$$
No continuous limit $\Delta t_k \to 0$ is required.

---

## 2. The Two-Step Protocol: Exact Algebraic Separation of Work and Heat

In continuous stochastic energetics (Sekimoto mechanics), work and heat are written using Stratonovich differentials:
$$dE = \frac{\partial E}{\partial \lambda} \circ d\lambda + \frac{\partial E}{\partial x} \circ dx \equiv dW + dQ$$
In the Zero-Calculus framework, this distinction is replaced by a **Two-Step Discrete Protocol**, where mechanical driving and thermal relaxation are completely separated into alternating algebraic steps:

```
[State x_{k-1}, Protocol \lambda_{k-1}]
            |
            |  Step 1: Protocol Update (\lambda_{k-1} -> \lambda_k)
            |          State x_{k-1} is frozen
            v
[State x_{k-1}, Protocol \lambda_k]  ===> Mechanical Work: W_k = E_X(x_{k-1}, \lambda_k) - E_X(x_{k-1}, \lambda_{k-1})
            |                                             Heat: Q_k = 0
            |  Step 2: Thermal Relaxation Jump (x_{k-1} -> x_k)
            |          Protocol \lambda_k is frozen
            v
[State x_k, Protocol \lambda_k]      ===> Heat Exchange: \Delta Q_k = E_X(x_k, \lambda_k) - E_X(x_{k-1}, \lambda_k)
                                                          Work: W_k = 0
```

### 2.1 Step 1: Protocol Update (Mechanical Work $W_k$)
The external agent updates the control parameter from $\lambda_{k-1}$ to $\lambda_k$ while the system state $x_{k-1}$ remains fixed:
- **Work Performed**:
  $$W_k \equiv E_X(x_{k-1}, \lambda_k) - E_X(x_{k-1}, \lambda_{k-1})$$
- **Heat Exchange**:
  $$Q_k \equiv 0$$
*Combinatorial Meaning*: An update of the scalar potential weights assigned to the vertices of the state graph.

### 2.2 Step 2: Thermal Relaxation Jump (Dissipative Heat $\Delta Q_k$)
The system transitions from $x_{k-1}$ to $x_k$ via thermal coupling to reservoir $B_k$, while the protocol $\lambda_k$ remains fixed:
- **Work Performed**:
  $$W_{\text{jump}} \equiv 0$$
- **Heat Absorbed from Reservoir $B_k$**:
  $$\Delta Q_k \equiv E_X(x_k, \lambda_k) - E_X(x_{k-1}, \lambda_k) = -\Delta E_{B, k}$$
*Combinatorial Meaning*: Directed energy transfer across an edge in the transition graph.

### 2.3 The First Law of Thermodynamics
Summing across all $M$ steps:
$$\Delta E_X = E_X(x_M, \lambda_M) - E_X(x_0, \lambda_0) = \sum_{k=1}^M W_k + \sum_{k=1}^M \Delta Q_k \equiv W[\Gamma] + Q[\Gamma]$$
The First Law is an **exact algebraic telescoping identity** requiring no differentials.

### 2.4 Submodular Interpretation of Work and Heat
The Two-Step Protocol acquires a natural interpretation in terms of submodular set functions (Module 05, §2):
- **Work $W_k$**: The protocol update $\lambda_{k-1} \to \lambda_k$ changes the energy function on the same state $x_{k-1}$. This is a deterministic revaluation of the set function, not a marginal gain from adding elements.
- **Heat $\Delta Q_k$**: The thermal relaxation jump $x_{k-1} \to x_k$ at fixed $\lambda_k$ is the **marginal valuation** of the bath's submodular energy function. For a bath with submodular entropy $S_B: 2^\Omega \to \mathbb{R}$, the heat exchanged is the discrete marginal:
  $$\Delta Q_k = E_B(\mathcal{C}_B \cup \{e_k\}) - E_B(\mathcal{C}_B)$$
  where $\mathcal{C}_B$ is the current bath configuration and $e_k$ is the exchanged degree of freedom. By submodularity, this marginal gain exhibits **diminishing returns** as the bath absorbs more energy.
- **First Law as telescoping on the Boolean lattice**: The exact algebraic identity $\Delta E_X = W[\Gamma] + Q[\Gamma]$ is a telescoping sum on the product lattice $\mathcal{X} \times \Lambda$, where each step moves along exactly one axis (state or protocol).

---

## 3. Trajectory Probability Measures & Time-Reversed Dynamics

### 3.1 Forward Trajectory Measure
Given an initial probability distribution $p_0(x_0)$ and discrete transition kernels $P_{\Delta t_k}(x_k \mid x_{k-1}; \lambda_k)$, the forward trajectory probability is the direct product measure:
$$P[\Gamma] = p_0(x_0) \prod_{k=1}^M P_{\Delta t_k}(x_k \mid x_{k-1}; \lambda_k) \tag{3.1}$$
The total measure of the trajectory space $\Omega_T$ is identically 1 by discrete Fubini reduction:
$$\sum_{\Gamma \in \Omega_T} P[\Gamma] = \sum_{x_0} p_0(x_0) \sum_{x_1} P(x_1 \mid x_0) \dots \sum_{x_M} P(x_M \mid x_{M-1}) = 1$$

### 3.2 Time-Reversed Protocol and Trajectory
Let the time-reversed protocol be defined by $\tilde{\lambda}_k \equiv \lambda_{M-k+1}$. The reversed trajectory $\tilde{\Gamma}$ is:
$$\tilde{\Gamma} \equiv ((x_M, t_0), (x_{M-1}, t_1), \dots, (x_0, t_M))$$
The probability measure of $\tilde{\Gamma}$ under the backward protocol is:
$$\tilde{P}[\tilde{\Gamma}] = p_T(x_M) \prod_{k=1}^M P_{\Delta t_k}(x_{k-1} \mid x_k; \tilde{\lambda}_{M-k+1}) \tag{3.2}$$
where $p_T(x_M)$ is the target distribution at time $T$.

---

## 4. Entropy Production as a Radon-Nikodym Derivative

Rather than postulating thermodynamic entropy as an extensive continuous variable, trajectory entropy production $\Delta s_{\text{tot}}[\Gamma]$ is defined measure-theoretically as the **Radon-Nikodym derivative** (log-likelihood ratio) between the forward and backward probability measures:

$$\Delta s_{\text{tot}}[\Gamma] \equiv \ln \left[ \frac{d\mathbb{P}[\Gamma]}{d\tilde{\mathbb{P}}[\tilde{\Gamma}]} \right] = \ln \left[ \frac{P[\Gamma]}{\tilde{P}[\tilde{\Gamma}]} \right] \tag{4.1}$$

Substituting the product measures (3.1) and (3.2):
$$\Delta s_{\text{tot}}[\Gamma] = \ln \left[ \frac{p_0(x_0)}{p_T(x_M)} \right] + \sum_{k=1}^M \ln \left[ \frac{P_{\Delta t_k}(x_k \mid x_{k-1}; \lambda_k)}{P_{\Delta t_k}(x_{k-1} \mid x_k; \tilde{\lambda}_{M-k+1})} \right]$$

### 4.1 Decomposition into System and Reservoir Entropy
Using the Local Detailed Balance relation for each jump step (Module 04 and Module 07):
$$\ln \left[ \frac{P_{\Delta t_k}(x_k \mid x_{k-1}; \lambda_k)}{P_{\Delta t_k}(x_{k-1} \mid x_k; \tilde{\lambda}_{M-k+1})} \right] = \beta_k \Delta Q_k + \mathcal{O}(1/N_k)$$
The total entropy production separates cleanly:
$$\Delta s_{\text{tot}}[\Gamma] = \Delta s_{\text{sys}}[\Gamma] + \Delta s_{\text{bath}}[\Gamma]$$
where:
- $\Delta s_{\text{sys}}[\Gamma] \equiv -\ln p_T(x_M) - (-\ln p_0(x_0))$ is the stochastic system entropy change.
- $\Delta s_{\text{bath}}[\Gamma] \equiv \sum_{k=1}^M \beta_k \Delta Q_k$ is the entropy exchanged with the reservoirs.

---

## 5. Exact Algebraic Cancellation in the Integral Fluctuation Theorem (IFT)

The Integral Fluctuation Theorem is proved through exact algebraic cancellation without path integrals or master equation solutions:

$$\langle e^{-\Delta s_{\text{tot}}} \rangle \equiv \sum_{\Gamma \in \Omega_T} P[\Gamma] \exp\left( -\ln \left[ \frac{P[\Gamma]}{\tilde{P}[\tilde{\Gamma}]} \right] \right) = \sum_{\Gamma \in \Omega_T} P[\Gamma] \left( \frac{\tilde{P}[\tilde{\Gamma}]}{P[\Gamma]} \right)$$

The forward measure $P[\Gamma]$ in the numerator and denominator cancels algebraically:
$$\langle e^{-\Delta s_{\text{tot}}} \rangle = \sum_{\tilde{\Gamma} \in \Omega_T} \tilde{P}[\tilde{\Gamma}]$$
Since $\tilde{P}$ is a normalized probability measure on $\Omega_T$, the sum equals 1 identically:
$$\langle e^{-\Delta s_{\text{tot}}} \rangle = 1 \quad (\text{Exact Algebraic Identity}) \tag{5.1}$$

---

## 6. Connection to the Jarzynski Equality and Crooks Relation

### 6.1 Derivation of the Jarzynski Equality
Assume the system is initially in canonical equilibrium at inverse temperature $\beta$:
$$p_0(x_0) = \frac{e^{-\beta E_X(x_0, \lambda_0)}}{Z(\lambda_0)} = \exp\left( -\beta [E_X(x_0, \lambda_0) - F(\lambda_0)] \right)$$
Choose the final reference distribution $p_T(x_M)$ to be the canonical distribution corresponding to parameter $\lambda_M$:
$$p_T(x_M) = \frac{e^{-\beta E_X(x_M, \lambda_M)}}{Z(\lambda_M)} = \exp\left( -\beta [E_X(x_M, \lambda_M) - F(\lambda_M)] \right)$$
The stochastic system entropy change is:
$$\Delta s_{\text{sys}}[\Gamma] = -\ln p_T(x_M) + \ln p_0(x_0) = \beta [E_X(x_M, \lambda_M) - E_X(x_0, \lambda_0) - \Delta F]$$
Adding the reservoir entropy change $\Delta s_{\text{bath}}[\Gamma] = -\beta Q[\Gamma]$ and applying the First Law ($W[\Gamma] = \Delta E_X - Q[\Gamma]$):
$$\Delta s_{\text{tot}}[\Gamma] = \beta (\Delta E_X - \Delta F) - \beta Q[\Gamma] = \beta (W[\Gamma] - \Delta F)$$
Substituting this into the IFT (5.1):
$$\langle e^{-\beta (W - \Delta F)} \rangle = 1 \implies \langle e^{-\beta W} \rangle = e^{-\beta \Delta F} \tag{6.1}$$
The Jarzynski equality is an algebraic consequence of the Radon-Nikodym derivative between forward and backward measures.

### 6.2 The Crooks Fluctuation Theorem
Let $P_F(W)$ be the work distribution under the forward protocol and $P_R(-W)$ be the distribution under the reversed protocol. From the definition of the Radon-Nikodym derivative:
$$\frac{P_F(W)}{P_R(-W)} = e^{\beta (W - \Delta F)} \tag{6.2}$$

### 6.3 Zero-Calculus Interpretation: Eliminating Continuous $\beta$
In the expressions above, $\beta$ enters as the inverse temperature parameter of the initial canonical distribution. In the Zero-Calculus framework (Module 05, §2.4), we interpret:
- The Boltzmann factor $e^{-\beta E}$ as evaluation of the partition polynomial at $q = e^{-\beta}$: the formal indeterminate $q$ is the primary object, with $\beta \equiv -\ln q$ as derived shorthand.
- The free energy difference $\Delta F$ as the difference of logarithms of partition polynomials: $\Delta F = -\frac{1}{\beta}[\ln Z(q, \lambda_M) - \ln Z(q, \lambda_0)]$.
- The Jarzynski equality $\langle e^{-\beta W} \rangle = e^{-\beta \Delta F}$ remains algebraically exact — it is a statement about the convolution exponential $\exp_\star$ in the Connes-Kreimer Hopf algebra, valid for any formal indeterminate $q$ without requiring $\beta \in \mathbb{R}$.

---

## 7. The Second Law as Relative Entropy $D_{\text{KL}}(P \parallel \tilde{P}) \ge 0$

Applying Jensen's inequality to the convex function $f(u) = -\ln u$:
$$\langle \Delta s_{\text{tot}} \rangle = \left\langle \ln \frac{P[\Gamma]}{\tilde{P}[\tilde{\Gamma}]} \right\rangle \ge -\ln \left\langle \frac{\tilde{P}[\tilde{\Gamma}]}{P[\Gamma]} \right\rangle = -\ln(1) = 0$$
Equivalently, the average entropy production is the **Kullback-Leibler divergence** between the forward and backward trajectory measures:
$$\langle \Delta s_{\text{tot}} \rangle = D_{\text{KL}}(P[\Gamma] \parallel \tilde{P}[\tilde{\Gamma}]) \equiv \sum_{\Gamma} P[\Gamma] \ln \frac{P[\Gamma]}{\tilde{P}[\tilde{\Gamma}]} \ge 0 \tag{7.1}$$

### Thermodynamic Meaning of Irreversibility:
Irreversibility is not a breakdown of mechanics, but the **statistical distinguishability** between forward trajectories and their time-reversed counterparts. By Sanov's theorem, $D_{\text{KL}}$ governs the rate at which an observer can distinguish the true direction of time.

---

## 8. Genesis of Markov Kernels from Partial Exchangeability (Diaconis-Freedman)

Why do physical jump processes follow Markovian dynamics? In conventional physics, the Markov property is introduced as a phenomenological assumption.

In the Zero-Calculus framework, Markovianity emerges from **Partial Exchangeability** ([Diaconis & Freedman 1980](https://projecteuclid.org/journals/annals-of-statistics/volume-8/issue-4/de-Finetti-s-Theorem-for-Markov-Chains/10.1214/aos/1176345070.full)):

### 8.1 The Diaconis-Freedman Theorem
Consider a sequence of discrete states $X_0, X_1, X_2, \dots, X_M$. 
The transition count matrix $\mathbf{N} = (N_{ij})_{i,j \in \mathcal{X}}$ is defined by:
$$N_{ij} \equiv \sum_{k=1}^M \mathbb{I}(X_{k-1} = i, X_k = j)$$
A trajectory probability law $P$ is called **partially exchangeable** if for any two trajectories $\Gamma_1$ and $\Gamma_2$ starting at the same initial state $x_0$ and having the identical transition count matrix $\mathbf{N}$, their probabilities are equal:
$$P[\Gamma_1] = P[\Gamma_2]$$

**Theorem (Diaconis-Freedman 1980)**: 
Any partially exchangeable distribution on finite discrete trajectories is uniquely representable as a mixture of stationary Markov chains:
$$P[\Gamma] = \int_{\mathcal{M}} \left( p_0(x_0) \prod_{i,j} P_{ij}^{N_{ij}} \right) d\mu(\mathbf{P})$$
where $\mathcal{M}$ is the compact manifold of stochastic matrices and $\mu$ is a unique mixing measure.

**Physical Conclusion**: Assuming a system is Markovian is mathematically equivalent to asserting that the physical law depends only on the net transition counts $N_{ij}$ between states, rather than on their microscopic order of occurrence.

### 8.2 Connection to Submodular Clustering
The Diaconis-Freedman representation connects to the submodular framework of Module 05:
- The transition count matrix $N_{ij}$ is a **sufficient statistic** — a linear functional on the trajectory space that captures all thermodynamically relevant information.
- The mixing measure $\mu(\mathbf{P})$ over Markov kernels defines a **hierarchy of independent subsystems** (ergodic components), each with its own submodular energy function. This decomposition is the probabilistic analog of the disjoint union structure in the Connes-Kreimer Hopf algebra (Module 05, §7).
- The exchangeability condition ("the law depends only on $N_{ij}$") is the discrete, finite-$N$ mechanism that replaces the thermodynamic limit $N \to \infty$ in justifying why macroscopic observables are deterministic.

---
*Previous Module*: [`05_zero_calculus_roadmap_and_foundations.md`](file:///Users/naoaki/Work/math_phys_01/05_zero_calculus_roadmap_and_foundations.md)  
*Next Module*: [`07_stein_discrete_ldb_and_finite_size_corrections.md`](file:///Users/naoaki/Work/math_phys_01/07_stein_discrete_ldb_and_finite_size_corrections.md)
