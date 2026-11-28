# Module 11: Discrete Spectral Dynamics, Bi-Orthogonal Master Operators, and Spectral Gap Shrinkage

**Navigation:**
- Back to [Series Index](file:///Users/naoaki/Work/math_phys_01/zero_calculus_memo/nonequilibrium_thermodynamics_and_statistical_mechanics/00_zero_calculus_series_index.md)
- Previous: [Module 10: Zero-Calculus Master Dictionary and Correspondence](file:///Users/naoaki/Work/math_phys_01/zero_calculus_memo/nonequilibrium_thermodynamics_and_statistical_mechanics/10_zero_calculus_master_dictionary_and_correspondence.md)
- Next: [Module 12: Exchangeability, de Finetti Representation, and Discrete Coarse-Graining](file:///Users/naoaki/Work/math_phys_01/zero_calculus_memo/nonequilibrium_thermodynamics_and_statistical_mechanics/12_exchangeability_de_finetti_and_coarse_graining.md)

---

## 1. Introduction: Dynamics Without Differential Generators

Standard continuous stochastic thermodynamics describes non-equilibrium dynamics using Fokker-Planck partial differential equations or continuous-time master equations:
$$\frac{\partial p(x, t)}{\partial t} = \sum_{z} \left[ W(x \mid z) p(z, t) - W(z \mid x) p(x, t) \right]$$
which rely on continuous time $t \in \mathbb{R}$ and differential rates $W(x \mid z) = \lim_{\Delta t \to 0} P(x, t + \Delta t \mid z, t) / \Delta t$.

In the **Zero-Calculus framework**, time is strictly a discrete count of clock steps $t \in \mathbb{Z}_{\ge 0}$, and state transformations are governed by a discrete transition matrix:
$$P(x \mid z) \equiv \mathbb{P}(X_{t+1} = x \mid X_t = z)$$
on a finite microscopic configuration space $\mathcal{X} = \{1, 2, \dots, N_X\}$.

When detailed balance is broken by external driving or non-conservative forces, the matrix $P$ is generally **non-self-adjoint** ($P \neq P^\top$). Consequently, Hermitian spectral theorems do not apply, and the operator must be diagonalized using a **bi-orthogonal system** of left and right eigenvectors.

This module formalizes:
1. The bi-orthogonal decomposition of non-equilibrium transition operators $P(x \mid z)$.
2. The exact collapse to a symmetric spectrum under Detailed Balance (DB) versus complex eigenvalues and spiral currents in Non-Equilibrium Steady States (NESS).
3. Instantaneous bi-orthogonal expansions under non-autonomous protocol driving $\mu_t$ and the three-way entropy decomposition ($\Delta S_{\text{st}} + Y + Q_{\text{hk}}$).
4. Non-asymptotic spectral gap bounds, mixing times, and gap shrinkage $\gamma \to 0$ near critical transitions.

---

## 2. Bi-Orthogonal Spectral Decomposition of $P(x \mid z)$

### 2.1 Left and Right Eigen-Systems
Let $P$ be a real $N_X \times N_X$ row-stochastic or column-stochastic transition matrix. In statistical physics conventions, we write $P_{xz} = P(x \mid z)$, representing transition from column state $z$ to row state $x$.

The dual eigen-systems are defined as follows:

1. **Right Eigenvectors ($r_k$)**:
   $$\sum_{z \in \mathcal{X}} P(x \mid z) r_k(z) = \lambda_k r_k(x) \quad \Longleftrightarrow \quad P r_k = \lambda_k r_k$$
   Each right eigenvector $r_k(x)$ represents a spatial probability mode or distribution pattern across microstates.

2. **Left Eigenvectors ($l_k$)**:
   $$\sum_{x \in \mathcal{X}} l_k(x) P(x \mid z) = \lambda_k l_k(z) \quad \Longleftrightarrow \quad l_k^\top P = \lambda_k l_k^\top \quad (P^\top l_k = \lambda_k l_k)$$
   Each left eigenvector $l_k(z)$ defines a linear functional or observable that assigns relaxation weights to initial states $z$.

### 2.2 Bi-Orthogonality Condition
Let $\lambda_i \neq \lambda_j$ be two distinct eigenvalues of $P$. Evaluating the bilinear form $l_i^\top P r_j$ in two alternative ways:
$$l_i^\top (P r_j) = \lambda_j (l_i^\top r_j), \qquad (l_i^\top P) r_j = \lambda_i (l_i^\top r_j)$$
Subtracting the two equations yields:
$$(\lambda_i - \lambda_j) \langle l_i, r_j \rangle = 0 \implies \langle l_i, r_j \rangle = 0 \quad (\forall i \neq j)$$
where the standard discrete inner product is defined by:
$$\langle l_i, r_j \rangle \equiv \sum_{x \in \mathcal{X}} l_i(x) r_j(x)$$

Choosing the canonical normalization $\langle l_k, r_k \rangle = 1$, we establish the **bi-orthogonality relation**:
$$\langle l_i, r_j \rangle = \sum_{x \in \mathcal{X}} l_i(x) r_j(x) = \delta_{ij}$$

### 2.3 Resolution of Identity and Operator Diagonalization
Assuming $P$ is non-defective (diagonalizable), the set of dual vectors forms a complete basis of $\mathbb{R}^{N_X}$ (or $\mathbb{C}^{N_X}$). The **resolution of the identity** takes the discrete dyadic form:
$$\sum_{k=1}^{N_X} r_k l_k^\top = I_{N_X} \quad \Longleftrightarrow \quad \sum_{k=1}^{N_X} r_k(x) l_k(z) = \delta(x, z)$$

Applying this completeness to the transition operator $P = P I = \sum_k P r_k l_k^\top$ yields the **spectral resolution**:
$$P(x \mid z) = \sum_{k=1}^{N_X} \lambda_k r_k(x) l_k(z)$$

For any discrete number of steps $t \in \mathbb{Z}_{\ge 0}$, the $t$-step propagator is computed directly by matrix power without differential integration:
$$P^t(x \mid z) = \sum_{k=1}^{N_X} \lambda_k^t r_k(x) l_k(z)$$

### 2.4 Separation of Stationary and Transient Modes
By the Perron-Frobenius theorem for irreducible, aperiodic discrete Markov chains:
1. The leading eigenvalue is strictly isolated and unit:
   $$\lambda_1 = 1, \qquad |\lambda_k| < 1 \quad (\forall k \ge 2)$$
2. **Stationary Mode ($k = 1$)**:
   - The leading right eigenvector is the stationary probability distribution:
     $$r_1(x) = p_{\text{st}}(x) \quad \left(p_{\text{ness}}(x)\right), \quad \sum_{x \in \mathcal{X}} p_{\text{st}}(x) = 1$$
   - The leading left eigenvector is the constant indicator vector:
     $$l_1(z) = 1 \quad (\forall z \in \mathcal{X})$$
     which expresses total probability conservation: $\sum_{x} P(x \mid z) = 1$.
   - Normalization check: $\langle l_1, r_1 \rangle = \sum_x 1 \cdot p_{\text{st}}(x) = 1$.

3. **Transient Relaxation Modes ($k \ge 2$)**:
   - Probability zero-sum constraint:
     $$\langle l_1, r_k \rangle = \sum_{x \in \mathcal{X}} r_k(x) = 0 \quad (\forall k \ge 2)$$
     Every transient right mode redistributes probability without creating or destroying net mass.
   - Observability zero-sum constraint:
     $$\langle l_k, r_1 \rangle = \sum_{x \in \mathcal{X}} l_k(x) p_{\text{st}}(x) = 0 \quad (\forall k \ge 2)$$
     The steady-state expectation of every transient observable is identically zero.

Rewriting the propagator isolates the stationary attractor from transient decay:
$$P^t(x \mid z) = p_{\text{st}}(x) + \sum_{k=2}^{N_X} \lambda_k^t r_k(x) l_k(z)$$

---

## 3. Detailed Balance vs. Non-Equilibrium Steady States (NESS)

### 3.1 Symmetric Collapse under Detailed Balance
A transition operator satisfies **Detailed Balance (DB)** with respect to an equilibrium distribution $p_{\text{eq}}$ if:
$$P(x \mid z) p_{\text{eq}}(z) = P(z \mid x) p_{\text{eq}}(x) \quad (\forall x, z \in \mathcal{X})$$

Under DB, $P$ is symmetrizable via the similarity transformation $S \equiv D_{p_{\text{eq}}}^{-1/2} P D_{p_{\text{eq}}}^{1/2}$:
$$S(x, z) = \frac{1}{\sqrt{p_{\text{eq}}(x)}} P(x \mid z) \sqrt{p_{\text{eq}}(z)} = \frac{P(x \mid z) p_{\text{eq}}(z)}{\sqrt{p_{\text{eq}}(x) p_{\text{eq}}(z)}} = S(z, x)$$

Because $S$ is real and symmetric ($S = S^\top$):
1. **Real Spectrum**: All eigenvalues are strictly real:
   $$\lambda_k \in [-1, 1] \subset \mathbb{R}$$
2. **Orthonormal Eigenbasis $\{\psi_k\}$**: $S \psi_k = \lambda_k \psi_k$ with $\sum_x \psi_i(x) \psi_j(x) = \delta_{ij}$.
3. **Relation Between Left and Right Vectors**:
   $$r_k(x) = \sqrt{p_{\text{eq}}(x)} \psi_k(x), \qquad l_k(z) = \frac{\psi_k(z)}{\sqrt{p_{\text{eq}}(z)}}$$
   Consequently, the left and right eigenvectors are scalar duals weighted by the equilibrium measure:
   $$l_k(x) = \frac{r_k(x)}{p_{\text{eq}}(x)}$$
   The bi-orthogonality product reduces to weighted $L^2(p_{\text{eq}})$ orthogonality:
   $$\langle l_i, r_j \rangle = \sum_{x \in \mathcal{X}} \frac{r_i(x) r_j(x)}{p_{\text{eq}}(x)} = \delta_{ij}$$

### 3.2 Spectral Breakdown in NESS: Complex Conjugate Pairs & Probability Currents
In a genuinely driven system (NESS), detailed balance is broken:
$$J_{\text{st}}(x, z) \equiv P(x \mid z) p_{\text{st}}(z) - P(z \mid x) p_{\text{st}}(x) \neq 0$$
where $J_{\text{st}}(x, z)$ is the non-vanishing stationary probability current.

Consequences for the spectral decomposition:
1. **Complex Eigenvalues**: Eigenvalues $\lambda_k$ can become genuinely complex, appearing in conjugate pairs $\lambda_k, \bar{\lambda}_k = |\lambda_k| e^{\pm i \theta_k}$.
2. **Oscillatory Relaxation**: The transient modes do not relax monotonically, but spiral toward the steady state:
   $$\lambda_k^t = |\lambda_k|^t \left[ \cos(\theta_k t) + i \sin(\theta_k t) \right]$$
   The phase angle $\theta_k$ reflects the frequency of macroscopic cycles in the state network.
3. **Current-Carrying Modes**: Left and right eigenvectors are no longer connected by simple local scaling $l_k(x) \neq r_k(x) / p_{\text{st}}(x)$. The discrepancy between left and right spaces encodes the non-conservative cyclic forces driving entropy production.

---

## 4. Non-Autonomous Dynamics with Protocols $\mu_t$ and Triple Entropy Decomposition

### 4.1 Instantaneous Bi-Orthogonal Expansion
Consider a system driven by a time-dependent protocol sequence $\boldsymbol{\mu} = (\mu_1, \mu_2, \dots, \mu_T)$.
At each step $t$, the transition operator $P(\mu_t)$ has instantaneous eigenvalues $\lambda_k(\mu_t)$, instantaneous left eigenvectors $l_k(\cdot; \mu_t)$, and instantaneous right eigenvectors $r_k(\cdot; \mu_t)$, with $r_1(x; \mu_t) = p_{\text{st}}(x; \mu_t)$ and $l_1(z; \mu_t) = 1$.

The instantaneous bi-orthogonal expansion is:
$$P(x_t \mid x_{t-1}; \mu_t) = p_{\text{st}}(x_t; \mu_t) \left[ 1 + \sum_{k=2}^{N_X} \lambda_k(\mu_t) \frac{r_k(x_t; \mu_t)}{p_{\text{st}}(x_t; \mu_t)} l_k(x_{t-1}; \mu_t) \right]$$

The $T$-step propagator is the ordered operator product:
$$U(x_T \mid x_0; \boldsymbol{\mu}) = \sum_{x_1, \dots, x_{T-1}} \prod_{t=1}^T P(x_t \mid x_{t-1}; \mu_t)$$

### 4.2 Trajectory Log-Ratio and Triple Entropy Decomposition
Along a realization trajectory $\chi = (x_0, x_1, \dots, x_T)$ under protocol $\boldsymbol{\mu}$, the ratio of forward path probability to time-reversed path probability under the reversed protocol $\tilde{\boldsymbol{\mu}} = (\mu_T, \dots, \mu_1)$ partitions into three exact, non-overlapping terms:
$$\sigma(\chi) \equiv \ln \frac{P(\chi; \boldsymbol{\mu})}{\tilde{P}(\tilde{\chi}; \tilde{\boldsymbol{\mu}})} = \Delta S_{\text{st}} + Y + Q_{\text{hk}}$$

1. **Boundary State Information Difference ($\Delta S_{\text{st}}$)**:
   $$\Delta S_{\text{st}} \equiv \ln p_{\text{st}}(x_T; \mu_T) - \ln p_{\text{st}}(x_0; \mu_0)$$
   Reflects the change in the system's instantaneous stationary information content.

2. **Hatano-Sasa Excess Entropy / Non-Adiabatic Transition ($Y$)**:
   $$Y \equiv \sum_{t=1}^T \ln \frac{p_{\text{st}}(x_{t-1}; \mu_t)}{p_{\text{st}}(x_{t-1}; \mu_{t-1})}$$
   Measures the dissipation caused purely by the protocol moving before the system can relax. If the protocol is static ($\mu_t = \mu$), $Y = 0$.

3. **Housekeeping Entropy Production ($Q_{\text{hk}}$)**:
   $$Q_{\text{hk}} \equiv \sum_{t=1}^T \ln \frac{P(x_t \mid x_{t-1}; \mu_t) p_{\text{st}}(x_{t-1}; \mu_t)}{P(x_{t-1} \mid x_t; \mu_t) p_{\text{st}}(x_t; \mu_t)}$$
   Measures the dissipation sustained by steady-state circulating currents even at frozen protocol values. Under Detailed Balance, $Q_{\text{hk}} = 0$ identically.

---

## 5. Spectral Gap, Mixing Times, and Finite-Size Gap Shrinkage

### 5.1 The Spectral Gap
Sort the eigenvalues by modulus in descending order:
$$1 = \lambda_1 > |\lambda_2| \ge |\lambda_3| \ge \dots \ge |\lambda_{N_X}| \ge 0$$
The **spectral gap** $\gamma$ is defined by:
$$\gamma \equiv 1 - |\lambda_2|$$

For any initial probability distribution $p_0$, the total variation distance to stationarity after $t$ steps is bounded by:
$$\| p_t - p_{\text{st}} \|_{\text{TV}} \equiv \frac{1}{2} \sum_{x \in \mathcal{X}} |p_t(x) - p_{\text{st}}(x)| \le C \cdot (1 - \gamma)^t \le C e^{-\gamma t}$$
The **mixing time** to reach within $\epsilon$ total variation distance is:
$$t_{\text{mix}}(\epsilon) \le \frac{1}{\gamma} \left( \ln \frac{1}{\epsilon} + \ln C \right)$$

### 5.2 Gap Shrinkage near Phase Transitions
When a macroscopic system consists of $N$ microscopic components, the state space size is $|\mathcal{X}| = 2^N$ (or $d^N$). As discussed in [Module 08](file:///Users/naoaki/Work/math_phys_01/zero_calculus_memo/nonequilibrium_thermodynamics_and_statistical_mechanics/08_phase_transitions_and_critical_scaling_breakdown.md), physical phase transitions correspond to the asymptotic closing of the spectral gap:

1. **First-Order Transitions (Bistability / Metastability)**:
   The gap shrinks exponentially with system size $N$:
   $$\gamma_N \sim \exp\left( - c N \Delta f \right)$$
   where $\Delta f$ is the free-energy barrier between phases. Mixing time grows as $t_{\text{mix}} \sim e^{+ c N}$, representing ergodic trap breakdown.

2. **Second-Order Critical Points**:
   The gap shrinks as a power law with system size $N$:
   $$\gamma_N \sim N^{-z}$$
   where $z$ is the dynamic critical exponent. This algebraic vanishing of $\gamma_N$ produces critical slowing down.

---

## 6. Summary: Spectral Zero-Calculus Dictionary

| Continuous Spectral Formulation | Discrete Zero-Calculus Bi-Orthogonal Formulation | Physical Interpretation |
| :--- | :--- | :--- |
| $\partial_t p = \mathcal{L} p$ | $p_{t+1} = P p_t$ | Discrete step transition dynamics |
| $\mathcal{L} \psi_k = -\mu_k \psi_k$ | $P r_k = \lambda_k r_k, \quad l_k^\top P = \lambda_k l_k^\top$ | Dual right/left eigensystem |
| $\int \psi_i(x) \phi_j(x) dx = \delta_{ij}$ | $\sum_x l_i(x) r_j(x) = \delta_{ij}$ | Exact bi-orthogonality |
| $e^{\mathcal{L} t} = \sum_k e^{-\mu_k t} |\psi_k\rangle \langle \phi_k|$ | $P^t(x \mid z) = \sum_k \lambda_k^t r_k(x) l_k(z)$ | Non-asymptotic $t$-step propagator |
| Self-adjoint $\mathcal{L} = \mathcal{L}^\dagger$ | $P(x \mid z) p_{\text{eq}}(z) = P(z \mid x) p_{\text{eq}}(x)$ | Detailed Balance ($l_k = r_k / p_{\text{eq}}$) |
| Non-Hermitian current | $\lambda_k = |\lambda_k| e^{i \theta_k} \in \mathbb{C}$ | NESS cyclic circulation |
| Spectral gap $\Delta = \mathrm{Re}(\mu_2)$ | $\gamma = 1 - |\lambda_2|$ | Relaxation rate / algorithmic mixing |
