# Module 12: Exchangeability, de Finetti Representation, and Discrete Coarse-Graining

**Navigation:**
- Back to [Series Index](file:///Users/naoaki/Work/math_phys_01/zero_calculus_memo/nonequilibrium_thermodynamics_and_statistical_mechanics/00_zero_calculus_series_index.md)
- Previous: [Module 11: Discrete Spectral Dynamics and Master Operators](file:///Users/naoaki/Work/math_phys_01/zero_calculus_memo/nonequilibrium_thermodynamics_and_statistical_mechanics/11_discrete_spectral_dynamics_and_master_operators.md)
- Next: [Module 13: Multi-Reservoir Cycles and Annealing Search](file:///Users/naoaki/Work/math_phys_01/zero_calculus_memo/nonequilibrium_thermodynamics_and_statistical_mechanics/13_multi_reservoir_cycles_and_annealing_search.md)

---

## 1. Introduction: From i.i.d. to Exchangeability as the Primitive

Standard statistical mechanics assumes that the $N$ microscopic constituents of a thermal reservoir are **independent and identically distributed (i.i.d.)**. This assumption is both physically unjustified (bath particles interact) and mathematically too strong (it smuggles in the Boltzmann distribution without deriving it).

The Zero-Calculus framework replaces i.i.d. with a weaker, physically honest symmetry: **exchangeability**—the requirement that the joint probability distribution of microscopic degrees of freedom is invariant under arbitrary permutations. This minimal structural axiom, combined with the Diaconis-Freedman theorem, **derives** Markov laws and sufficient statistics rather than postulating them.

This module covers two complementary mechanisms for the micro-to-macro bridge:
1. **Exchangeability of bath microstates** (Section 2–5): The de Finetti theorem decomposes the joint law into a mixture of i.i.d. measures, from which LDB corrections and phase transitions emerge.
2. **Partial exchangeability of trajectories** (Section 6–8): The Diaconis-Freedman theorem on trajectory spaces derives Markov transition kernels, entropy production, and the Integral Fluctuation Theorem from combinatorial counting alone.

---

## 2. Exchangeability of Bath Microstates

### 2.1 Virtual Auxiliary Variables and Permutation Invariance
The $N$ microscopic energy levels of a discrete thermal bath, $X_1, X_2, \dots, X_N$, each taking values in a finite energy-level set $\mathcal{E} = \{e_0, e_1, \dots, e_M\}$ (with $0 = e_0 < e_1 < \dots < e_M$, degeneracies $g_m$), are treated as **virtual auxiliary variables**—individually unobservable and physically indistinguishable.

The fundamental symmetry axiom is **exchangeability**: for any permutation $\pi \in S_N$,
$$P(X_{\pi(1)} = v_1, \dots, X_{\pi(N)} = v_N) = P(X_1 = v_1, \dots, X_N = v_N)$$

The sole observable macroscopic quantity is the total bath energy:
$$S_N = \sum_{i=1}^N X_i \in [0, N e_M]$$

### 2.2 The de Finetti Representation
For an infinitely exchangeable sequence, de Finetti's theorem guarantees a unique decomposition as a mixture of i.i.d. distributions:
$$P(X_1 = v_1, \dots, X_N = v_N) = \int_{\Delta^M} \left( \prod_{i=1}^N q(v_i) \right) d\mu(q)$$
where $\Delta^M$ is the probability simplex over $\mathcal{E}$ and $\mu(q)$ is a mixing measure representing macro-fluctuations across sub-ensembles.

For **finite** baths ($N < \infty$) with strict conservation constraints $\sum X_i = E_{\text{tot}}$, the Diaconis-Freedman finite exchangeability bound guarantees:
$$\| p_k - \int \prod_{j=1}^k q(v_j) d\mu(q) \|_{\text{TV}} \le \mathcal{O}\left( \frac{k}{N} \right)$$

In the discrete Zero-Calculus framework, we use a finite convex combination over $K$ sub-ensembles:
$$P(X_1 = v_1, \dots, X_N = v_N) = \sum_{k=1}^K w_k \prod_{i=1}^N q^{(k)}(v_i)$$
where $w_k \ge 0$, $\sum_k w_k = 1$, and $q^{(k)} = (q_0^{(k)}, \dots, q_M^{(k)})$ is the single-particle distribution in sub-ensemble $k$.

---

## 3. Occupation Numbers, State Counts, and the Exp-Log Algebra

### 3.1 Occupation Number Representation
Let $N_m = \sum_{i=1}^N \mathbf{1}(X_i = e_m)$ be the number of particles at level $e_m$. The total energy becomes:
$$S_N = \sum_{m=0}^M N_m e_m, \qquad \sum_{m=0}^M N_m = N$$

The joint occupation probability is a mixture of multinomials:
$$P(N_0, \dots, N_M) = \frac{N!}{N_0! \cdots N_M!} \sum_{k=1}^K w_k \prod_{m=0}^M \left( g_m q_m^{(k)} \right)^{N_m}$$

### 3.2 Microstate Count via Exp-Log Structure
The microstate density $\Omega_B^{(N)}(E_B)$ is constructed through the Exp-Log algebra of connected graph topology:

1. **Single-particle generating function** (sub-ensemble $k$):
   $$G(t; q^{(k)}) = \sum_{m=0}^M g_m q_m^{(k)} t^{e_m}$$

2. **Connected cluster generator** (Log space → cumulants):
   $$\psi(t; q^{(k)}) = \ln G(t; q^{(k)})$$

3. **Full system microstate count** (Exp space → $N$-fold convolution):
   $$\Omega_B^{(N)}(E_B) = [t^{E_B}] \sum_{k=1}^K w_k \left[ G(t; q^{(k)}) \right]^N$$

This Exp-Log duality maps connected cluster moments (individual cumulants) to the macroscopic state density through polynomial multi-convolution, without any continuum integration.

### 3.3 Hopf Algebra Structure
The algebraic structure of the exchangeable bath is isomorphic to the **Hopf algebra of symmetric functions $\mathsf{Sym}$**:
- **Product $\mu: H \otimes H \to H$** (bath composition): merging two independent exchangeable baths $B_1(N_1)$ and $B_2(N_2)$ into a composite bath $B(N_1 + N_2)$ corresponds to polynomial multiplication of generating functions.
- **Coproduct $\Delta: H \to H \otimes H$** (energy exchange): system extracting heat $\Delta Q$ from bath decomposes the state density:
  $$\Delta(\Omega_B^{(N)}) = \sum_{\Delta Q} \Omega_{\text{Sys}}(\Delta Q) \otimes \Omega_B^{(N)}(E_B - \Delta Q)$$
  The coproduct enforces energy conservation algebraically.
- **Antipode $S: H \to H$** (Esscher tilting / time reversal): the canonical variational transformation $f_\beta(e_m) = e^{-\beta e_m}$ acts as a Hopf algebra character, and the antipode encodes the inversion of temperature.

---

## 4. Exchangeable Stein Identity and Emergent Covariance

### 4.1 Discrete Stein Weights
For each sub-ensemble $k$, define the discrete Stein weight function on the energy lattice $\mathcal{E}$:
$$w_{\mathcal{E}}(e_m; q^{(k)}) = \Delta e_m \sum_{j=m}^M \left( e_j - u(q^{(k)}) \right) q_j^{(k)}$$
where $\Delta e_m = e_m - e_{m-1}$ is the (possibly non-uniform) level spacing, and $u(q^{(k)}) = \sum_m e_m q_m^{(k)}$ is the mean energy in sub-ensemble $k$.

### 4.2 The Exchangeable Discrete Stein Identity
Averaging over the mixing measure yields an identity with an **emergent macroscopic covariance term**:
$$\langle (X_1 - \bar{u}) g(X_1) \rangle = \sum_{m=1}^M \bar{w}_{\mathcal{E}}(e_m) \nabla_{\mathcal{E}} g(e_m) + \mathrm{Cov}_k \left( u(q^{(k)}), g(X_1) \right)$$
where:
- $\bar{u} = \sum_k w_k u(q^{(k)})$ is the overall mean energy,
- $\bar{w}_{\mathcal{E}}(e_m) = \sum_k w_k w_{\mathcal{E}}(e_m; q^{(k)})$ is the expected Stein weight,
- $\nabla_{\mathcal{E}} g(e_m) = \frac{g(e_m) - g(e_{m-1})}{\Delta e_m}$ is the backward difference quotient,
- $\mathrm{Cov}_k(u, g)$ is the covariance arising from sub-ensemble heterogeneity.

The covariance term is absent in the i.i.d. case and represents the **emergent inter-particle correlation** generated by exchangeability.

### 4.3 Total Energy Variance Decomposition
The variance of the total bath energy decomposes into two physical components:
$$V_N = \mathrm{Var}(S_N) = \underbrace{N \sum_{k=1}^K w_k \sigma^2(q^{(k)})}_{\text{Intra-particle (thermal)}} + \underbrace{N(N-1) \mathrm{Var}_k\left( u(q^{(k)}) \right)}_{\text{Inter-particle (ensemble)}}$$

1. **Intra-particle variance**: $\mathcal{O}(N)$ scaling, representing individual thermal fluctuations.
2. **Inter-particle covariance**: potentially $\mathcal{O}(N^2)$ scaling from sub-ensemble heterogeneity, reflecting collective correlations invisible in the i.i.d. limit.

---

## 5. Exchangeability-Modified LDB Backaction and Phase Transitions

### 5.1 Modified Third Cumulant
The third central cumulant of $S_N$ under exchangeability acquires three contributions:
$$\tilde{\kappa}_3 = N \sum_k w_k \kappa_3(q^{(k)}) + 3 N^2 \mathrm{Cov}_k\left( \sigma^2(q^{(k)}), u(q^{(k)}) \right) + N^3 \kappa_{3, k}\left( u(q^{(k)}) \right)$$

### 5.2 Corrected LDB Expansion
The finite-size Local Detailed Balance ratio (cf. [Module 07](file:///Users/naoaki/Work/math_phys_01/zero_calculus_memo/nonequilibrium_thermodynamics_and_statistical_mechanics/07_stein_discrete_ldb_and_finite_size_corrections.md)) becomes:
$$\ln \left[ \frac{P(X' = x' \mid X = x)}{P(X' = x \mid X = x')} \right] = -\beta \Delta Q - \frac{(\Delta Q)^2}{2 V_N} - \frac{\tilde{\kappa}_3 (\Delta Q)^3}{6 V_N^2} + \mathcal{O}\left( \frac{1}{N^3} \right)$$

The functional structure is preserved, but all cumulant coefficients carry exchangeability corrections through the mixing measure.

### 5.3 Phase Diagram from Exchangeability
The magnitude of the inter-particle covariance $\mathrm{Var}_k(u(q^{(k)}))$ partitions the phase space:

1. **Normal Phase (Mild Exchangeability)**: $\mathrm{Var}_k(u) = \mathcal{O}(1/N)$
   - Total variance $V_N = \mathcal{O}(N)$ (standard central limit theorem holds).
   - Exponential LDB backaction structure is maintained.
   - Gaussian concentration of macroscopic observables.

2. **Critical Phase (Macroscopic Exchangeability)**: $\mathrm{Var}_k(u) = \mathcal{O}(1)$ at $\beta = \beta_c$
   - Total variance $V_N = \mathcal{O}(N^2)$ (critical opalescence).
   - Central limit theorem breaks down; fluctuations become non-Gaussian.
   - Exponential LDB backaction transitions to **power-law relaxation** (superstatistics).

3. **Frozen Phase** (near $E_{\max}^{(N)} = N e_M$):
   - Probability concentrates on the highest energy level; variance freezes ($\sigma^2 \to 0$).
   - Backaction terms diverge, algebraically blocking further transitions.

---

## 6. Partial Exchangeability of Trajectories: Deriving Markov Laws

### 6.1 Transition Count Matrix as Sufficient Statistic
On a finite state space $\mathcal{X} = \{1, 2, \dots, M\}$, a discrete trajectory of $N$ steps is:
$$\Gamma = (x_0, x_1, x_2, \dots, x_N) \in \mathcal{X}^{N+1}$$

The **transition count matrix** $\mathbf{N} = (N_{ij})$ records the number of $i \to j$ jumps:
$$N_{ij}(\Gamma) = \sum_{k=0}^{N-1} \mathbb{I}(x_k = i, \, x_{k+1} = j)$$

with the algebraic flux conservation identity:
$$N_{i\bullet} - N_{\bullet i} = \delta_{i, x_0} - \delta_{i, x_N} \quad (\forall i \in \mathcal{X})$$

### 6.2 The Diaconis-Freedman Axiom (Partial Exchangeability)
A probability measure $P$ on trajectory space is **partially exchangeable** if any two trajectories sharing the same endpoints $(x_0, x_N)$ and the same transition counts $\mathbf{N}$ have identical probability:
$$\mathbf{N}(\Gamma_1) = \mathbf{N}(\Gamma_2), \; x_0(\Gamma_1) = x_0(\Gamma_2), \; x_N(\Gamma_1) = x_N(\Gamma_2) \implies P[\Gamma_1] = P[\Gamma_2]$$

**Theorem (Diaconis-Freedman, 1980):** Every partially exchangeable measure on trajectories decomposes as a mixture of Markov chain measures:
$$P[\Gamma \mid x_0, \mathbf{P}] = \prod_{i=1}^M \prod_{j=1}^M P_{ij}^{N_{ij}(\Gamma)}$$

**Consequence:** Markov transition laws are not physical assumptions—they are the unique representation of the algebraic symmetry that "the ordering of jumps between the same state pairs does not matter, only their counts."

### 6.3 Whittle's Formula: Combinatorial Trajectory Counting
The number of distinct trajectories sharing the same $(x_0, x_N, \mathbf{N})$ is given by the BEST theorem / Whittle's formula:
$$\mathcal{N}(\mathbf{N}, x_0, x_N) = \Delta_{x_N}(\mathbf{L}) \prod_{i=1}^M \frac{N_{i\bullet}!}{\prod_{j=1}^M N_{ij}!}$$
where $\Delta_{x_N}(\mathbf{L})$ is the cofactor of the discrete graph Laplacian $L_{ij} = \delta_{ij} - N_{ij}/N_{i\bullet}$, and the multinomial coefficient counts the local orderings of departures from each state.

---

## 7. Entropy Production from Combinatorial Counting

### 7.1 Forward and Reversed Trajectory Measures
Under Markov kernel $\mathbf{P}$ with stationary distribution $\boldsymbol{\pi}$:
- **Forward**: $P[\Gamma] = \pi_{x_0} \prod_{i,j} P_{ij}^{N_{ij}}$
- **Time-reversed**: $\tilde{P}[\tilde{\Gamma}] = \pi_{x_N} \prod_{i,j} P_{ji}^{N_{ij}}$

where the time-reversed trajectory $\tilde{\Gamma} = (x_N, x_{N-1}, \dots, x_0)$ has reversed counts $\tilde{N}_{ij} = N_{ji}$.

### 7.2 Total Entropy Production
The Radon-Nikodym log-ratio decomposes exactly:
$$\Delta s_{\text{tot}}[\Gamma] = \ln \frac{P[\Gamma]}{\tilde{P}[\tilde{\Gamma}]} = \underbrace{\ln \frac{\pi_{x_0}}{\pi_{x_N}}}_{\Delta s_{\text{sys}}} + \underbrace{\sum_{i,j} N_{ij} \ln \frac{P_{ij}}{P_{ji}}}_{\Delta s_{\text{bath}}}$$

The bath entropy production is a **linear functional of the transition count sufficient statistic** $N_{ij}$, weighted by the local asymmetry $\ln(P_{ij}/P_{ji})$. No derivatives, integrals, or continuous-time limits are involved.

### 7.3 Integral Fluctuation Theorem (Algebraic Proof)
$$\langle e^{-\Delta s_{\text{tot}}} \rangle = \sum_{\Gamma} P[\Gamma] \frac{\tilde{P}[\tilde{\Gamma}]}{P[\Gamma]} = \sum_{\Gamma} \tilde{P}[\tilde{\Gamma}] = \sum_{\tilde{\Gamma}} \tilde{P}[\tilde{\Gamma}] = 1$$

The proof relies on three purely algebraic steps:
1. Substitution of the Radon-Nikodym ratio: $e^{-\Delta s_{\text{tot}}} = \tilde{P}/P$ (exact cancellation).
2. Bijection $\Gamma \leftrightarrow \tilde{\Gamma}$ (relabeling of the summation index).
3. Normalization of the reversed measure: $\sum \tilde{P} = 1$.

No thermodynamic limit, time-continuous passage, or physical approximation is required.

---

## 8. Sanov's Theorem and the Emergence of KL Divergence

The empirical transition frequency $L_{ij} = N_{ij}/N$ is a discrete random variable. By Sanov's theorem applied to the multinomial structure of Whittle's formula, the probability of observing empirical frequencies $\mathbf{L}$ under true kernel $\mathbf{P}$ satisfies:
$$P(\mathbf{L}) \sim \exp\left( -N \sum_{i,j} L_{ij} \ln \frac{L_{ij}}{L_{i\bullet} P_{ij}} \right) = \exp\left( -N D_{\text{KL}}(\mathbf{L} \| \mathbf{P}) \right)$$

The KL divergence $D_{\text{KL}}(\mathbf{L} \| \mathbf{P})$ emerges not from Taylor expansion of a continuous function, but from the **Stirling approximation of multinomial coefficients**—an intrinsically combinatorial, counting-based mechanism.

The irreversible entropy production rate is therefore the **algebraic decay exponent** of the combinatorial weight of atypical trajectory counts relative to the true Markov law.

---

## 9. Summary: The Exchangeability-Based Micro-Macro Bridge

| Conventional Assumption | Zero-Calculus Replacement | What It Derives |
| :--- | :--- | :--- |
| Bath particles are i.i.d. | Bath particles are exchangeable under $S_N$ | de Finetti mixture; modified cumulants and LDB |
| Markov property postulated | Partial exchangeability of trajectories | Markov kernel as unique representation (Diaconis-Freedman) |
| $S_N$ has Gaussian fluctuations | Variance decomposition: intra + inter | Normal phase ($V_N \sim N$) vs. critical phase ($V_N \sim N^2$) |
| Boltzmann entropy $S = k_B \ln \Omega$ | Exp-Log algebra on polynomial generating functions | Microstate count $\Omega_B^{(N)}(E_B)$ via coefficient extraction |
| Second Law assumed | $\Delta s_{\text{tot}} = \ln(P/\tilde{P})$ from counting | IFT proved by algebraic cancellation and normalization |
| KL divergence from calculus | Stirling on multinomial / Whittle counts | $D_{\text{KL}}$ as combinatorial decay exponent |
