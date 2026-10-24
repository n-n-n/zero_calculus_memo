# Module 10: Master Dictionary & Unified Correspondence Map

## Table of Contents
1. [Overview & Conceptual Architecture](#1-overview--conceptual-architecture)
2. [Comprehensive 1-to-1 Correspondence Dictionary](#2-comprehensive-1-to-1-correspondence-dictionary)
3. [Submodular & Discrete Convex Correspondence Map](#3-submodular--discrete-convex-correspondence-map)
4. [Deep Mathematical & Information-Theoretic Insights](#4-deep-mathematical--information-theoretic-insights)
   - 4.1 [Information Theory & PPV Channel Dispersion Isomorphism](#41-information-theory--ppv-channel-dispersion-isomorphism)
   - 4.2 [Combinatorics vs. Smooth Manifolds: Laws as Symmetries on Graphs](#42-combinatorics-vs-smooth-manifolds-laws-as-symmetries-on-graphs)
   - 4.3 [The Epistemological Nature of Temperature and Entropy](#43-the-epistemological-nature-of-temperature-and-entropy)
   - 4.4 [Algebraic Renormalization: Connes-Kreimer Hopf Algebra and Nilpotent Cumulant Termination](#44-algebraic-renormalization-connes-kreimer-hopf-algebra-and-nilpotent-cumulant-termination)
   - 4.5 [Discrete Temperature: State-Count Ratio and Indeterminate $q$](#45-discrete-temperature-state-count-ratio-and-indeterminate-q)
   - 4.6 [Extended Combinatorial Taxonomy: DS Landscapes, Bisubmodularity, and Poset Constraints](#46-extended-combinatorial-taxonomy-ds-landscapes-bisubmodularity-and-poset-constraints)
   - 4.7 [Thermodynamic Potential Transforms via Variational Infimum ($U \to F, H, G, \Phi$)](#47-thermodynamic-potential-transforms-via-variational-infimum-u-to-f-h-g-phi)
5. [Concluding Synthesis of the Series](#5-concluding-synthesis-of-the-series)

---

## 1. Overview & Conceptual Architecture

Statistical mechanics has historically been articulated in the language of mathematical analysis: differential equations, line integrals, continuous probability densities, and smooth manifold geometry.

The **Zero-Calculus Framework** proves that real-variable calculus is an effective macroscopic approximation, rather than a fundamental prerequisite. Every physical law in equilibrium and non-equilibrium statistical mechanics can be formulated rigorously using:
1. **Discrete Probability Spaces & Measures**: Kolmogorov probability triples $(\Omega, \mathcal{F}, P)$ on countable sets.
2. **Connes-Kreimer Hopf Algebra $\mathcal{H}_{\text{CK}}$**: Graded connected graph algebras where convolution exponential $\exp_\star$ and logarithm $\ln_\star$ bijectively map between disconnected partition functions and connected cumulants.
3. **Graph Symmetries & Pointing Operators**: Vertex and edge selection operators replacing continuous partial derivatives.
4. **Stein's Discrete Identities**: Finite-difference equations with exact adjoint duality replacing Taylor series truncations.
5. **Concentration Inequalities**: Finite-sample probabilistic bounds replacing $N \to \infty$ and $t \to \infty$ limits.

---

## 2. Comprehensive 1-to-1 Correspondence Dictionary

| Domain | Conventional Calculus Framework (Sagawa et al.) | Zero-Calculus Algebraic / Combinatorial Framework | Exact Mathematical Mechanism |
| :--- | :--- | :--- | :--- |
| **Time Evolution** | **Continuous-Time Master Equation**:<br>$\frac{d}{dt} P(x,t) = \sum [w(x' \to x)P(x') - w(x \to x')P(x)]$ | **Event-Driven Markov Chain**:<br>$P[\Gamma] = p_0(x_0) \prod_{k=1}^M P_{\Delta t_k}(x_k \mid x_{k-1}; \lambda_k)$ | Product measure over discrete jump events; no continuous time derivatives. |
| **Origin of Markovianity** | **Phenomenological Assumption**:<br>Memoryless bath correlation $\langle \xi(t)\xi(t') \rangle \propto \delta(t-t')$ | **Partial Exchangeability (Diaconis-Freedman 1980)**:<br>Trajectory measure depends solely on transition counts $N_{ij}$ | Permutation symmetry on discrete sequence trajectories uniquely implies Markovian mixtures. |
| **Trajectory Space** | **Continuous Path Integral**:<br>Wiener measure / Onsager-Machlup action $\int \mathcal{D}x e^{-S[x]}$ | **Skorokhod Jump Space**:<br>Direct sum of simplices $\Omega_T = \bigcup_n \Omega_T^{(n)}$ | Countable direct sum of finite-dimensional simplices; discrete Fubini reduction $\sum P = 1$. |
| **First Law ($\Delta E = W + Q$)** | **Continuous Differential Forms**:<br>$dE = dW + dQ = \frac{\partial E}{\partial \lambda} d\lambda + \frac{\partial E}{\partial x} dx$ | **Two-Step Protocol**:<br>・Work $W_k = E(x_{k-1}, \lambda_k) - E(x_{k-1}, \lambda_{k-1})$<br>・Heat $\Delta Q_k = E(x_k, \lambda_k) - E(x_{k-1}, \lambda_k)$ | Strict algebraic separation: parameter shifts (work, $Q=0$) decoupled from jump relaxation (heat, $W=0$). |
| **Microscopic Reversibility** | **Liouville Theorem / Microscopic Time Reversal**:<br>$\det\left(\frac{\partial(x',p')}{\partial(x,p)}\right) = 1$ | **Symmetric Doubly Stochastic Kernels**:<br>$P(x', y' \mid x, y) = P(x, y \mid x', y')$ | Exact algebraic symmetry of the conditional transition matrix; preserves uniform measure unconditionally. |
| **Functions $\exp$ and $\ln$** | **Analytic Limits & Power Series**:<br>$\exp(x) = \lim (1 + x/n)^n = \sum \frac{x^n}{n!}$ | **Combinatorial Exponential Formula**:<br>$G(x) = \exp(C(x)) \iff C(x) = \ln G(x)$ | Exact bijection between species of connected clusters $C(x)$ and disconnected full ensembles $G(x)$. |
| **Moments & Cumulants** | **Moment Generating Functions**:<br>$K(t) = \ln M(t) = \sum \kappa_k \frac{t^k}{k!}$ | **Connes-Kreimer Hopf Algebra $\mathcal{H}_{\text{CK}}$**:<br>$\alpha = \ln_\star(\phi) \in \mathfrak{g} \iff \phi = \exp_\star(\alpha) \in G$ | Characters $\phi$ (moments/partition function) biject to infinitesimal characters $\alpha$ (cumulants) supported only on connected graphs. |
| **Parametric Response** | **Partial Derivatives on Manifolds**:<br>$\frac{\partial \ln Z}{\partial \beta} = -u$, $\frac{\partial^2 \ln Z}{\partial \beta^2} = \sigma^2$ | **Pointing / Marking Operators**:<br>$\Theta A(x) \equiv x \frac{d}{dx} A(x)$ | Single-point marking extracts mean energy; pair-marking extracts variance $\sigma^2$ (Fisher metric). |
| **Heat / Entropy Integrals** | **Thermodynamic Line Integral**:<br>$\Delta S_{\text{bath}} = \int \frac{\delta Q}{T} = \int \beta dQ$ | **Log-Likelihood Ratio on Graphs**:<br>$\sum_{k=1}^M \ln \left[ \frac{P_{\Delta t_k}(x_k \mid x_{k-1})}{P_{\Delta t_k}(x_{k-1} \mid x_k)} \right]$ | Radon-Nikodym derivative between forward and backward measures on discrete product spaces. |
| **Fluctuation Theorems** | **Continuous Ensemble Average**:<br>$\langle e^{-\Delta s_{\text{tot}}} \rangle = \int \mathcal{D}\Gamma P[\Gamma] e^{-\Delta s} = 1$ | **Discrete Algebraic Cancellation**:<br>$\sum_\Gamma P[\Gamma] \left( \frac{\tilde{P}[\tilde{\Gamma}]}{P[\Gamma]} \right) = \sum_{\tilde{\Gamma}} \tilde{P}[\tilde{\Gamma}] = 1$ | Direct cancellation of forward probability $P[\Gamma]$ and normalization of backward measure $\tilde{P}$. |
| **Second Law of Thermodynamics** | **Inequality on Macroscopic Rates**:<br>$\frac{d S_{\text{tot}}}{dt} \ge 0$ | **Relative Entropy Non-Negativity**:<br>$\langle \Delta s_{\text{tot}} \rangle = D_{\text{KL}}(P \parallel \tilde{P}) \ge 0$ | Jensen's inequality applied to convex function $-\ln x$ on probability measures. |
| **Finite-Size Bath Effect** | **Heuristic Taylor Truncation**:<br>$S_B(E - \Delta Q) \approx S_B(E) - \beta \Delta Q + \frac{\beta'}{2} (\Delta Q)^2$ | **Stein's Identity & Adjoint Differences**:<br>$\ln \frac{P}{P} = -\beta \Delta Q - \frac{(\Delta Q)^2}{2 N \sigma^2} - \frac{\kappa_3 (\Delta Q)^3}{6 N^2 \sigma^6}$ | $1/N$ (heat capacity) and $1/N^2$ (skewness) backaction terms derived via discrete telescoping sums. |
| **Non-Asymptotic Bounds** | **Measure-Zero Asymptotic Limit** ($N, t \to \infty$):<br>Fluctuations vanish as $1/\sqrt{N}$ | **Finite-Sample Concentration Inequalities**:<br>・Merhav-Kafri: $P(\Delta s \le -\eta) \le e^{-\eta}$<br>・Hoeffding: $\langle W \rangle - \Delta F \le \frac{\beta (\Delta W)^2}{8}$ | Exact non-asymptotic bounds holding for all finite $N$ and $T$ without large-number limits. |
| **Phase Transitions ($T \to T_c$)** | **Analytic Singularities of Free Energy**:<br>Divergence of $\partial^2 F / \partial T^2$ | **Cumulant Hierarchy Inversion**:<br>Vanishing Gaussian term; non-Gaussian scaling | Breakdown of Cramér CLT; transition from $\mathcal{O}(1/N)$ to anomalous $\mathcal{O}(N^{-2/3})$ Airy scaling. |
| **Phase Coexistence** | **Maxwell Equal-Area Construction**:<br>$\int_{V_1}^{V_2} (P - P_0) dV = 0$ | **Mixture Measures & Max-Plus Algebra**:<br>$P = \alpha P_1 + (1-\alpha) P_2$ | Convex hull generated by Legendre-Fenchel duality; flat zero-backaction plateaus across latent heat. |
| **Quantum Dynamics** | **Time-Ordered Integral**:<br>$U(t) = \mathcal{T} \exp\left( -i \int_0^t H(s) ds \right)$ | **Causal Poset Operator Contractions**:<br>Oriented non-commutative DAG algebra | Discrete Schwinger-Keldysh closed-time contour on directed acyclic graphs (posets). |

---

## 3. Submodular & Discrete Convex Correspondence Map

A core achievement of the brushed-up Zero-Calculus framework is establishing **Submodular Analysis & Discrete Convex Analysis** ([Murota 2003](https://epubs.siam.org/doi/book/10.1137/1.9780898718508), [Lovász 1983](https://link.springer.com/chapter/10.1007/978-3-642-68874-4_15), [Fujishige 2005](https://link.springer.com/book/10.1007/b138883)) as the exact discrete counterpart to continuous thermodynamics and Legendre transforms:

| Continuum / Calculus Concept | Discrete Submodular / Convex Concept | Zero-Calculus Physical Role | Exact Mathematical Formulation |
| :--- | :--- | :--- | :--- |
| **Linear Extensivity** ($E = N\epsilon$) | **Submodular Set Function** | Energy / entropy with boundary & finite-size penalties | $f(A \cup B) + f(A \cap B) \le f(A) + f(B)$ (diminishing returns) |
| **Cooperativity / Aggregation** | **Supermodular Set Function** | Allostery, nucleation, ferromagnetism, negative heat capacity | $g(A \cup B) + g(A \cap B) \ge g(A) + g(B)$ (increasing returns) |
| **Continuous Convexity / Hessian** ($\nabla^2 f \succeq 0$) | **Discrete Convexity (L-/M-convexity)** | Thermodynamic stability and equilibrium uniqueness on discrete grids | Directional discrete Hessian; exchange properties |
| **Free Energy Balance** ($F = E - TS$) | **Difference-of-Submodular (DS) Function** | Competition between entropy ($f_1$) and cooperative energy ($f_2$) | $F(S) = f_1(S) - f_2(S)$; SSP / Majorization-Minimization relaxation |
| **Legendre-Fenchel Transform / Convex Hull** | **Lovász Extension $\hat{f}$** | Continuous piecewise-linear thermodynamic potentials | $\hat{f}(x) = \sum_{i=1}^n (x_{\pi(i)} - x_{\pi(i+1)}) f(\{e_{\pi(1)}, \dots, e_{\pi(i)}\})$ |
| **Potential Transform $U \to F$** | **Infimum Legendre-Fenchel Dual** | Helmholtz potential without derivatives | $F(T, V, N) = \inf_{S} [U(S, V, N) - TS]$ |
| **Potential Transforms $U \to H, G, \Phi$** | **Multi-Variable Infimum Duals** | Enthalpy, Gibbs, and Grand potentials | $H = \inf_V [U + PV]$, $G = \inf_{S,V} [U - TS + PV]$, $\Phi = \inf_{S,N} [U - TS - \mu N]$ |
| **Chemical Potential / Force** ($\mu = \frac{\partial E}{\partial N}$) | **Polymatroid Base Polyhedron $B(f)$** | Microscopic exchangeable forces / marginal valuations | $B(f) = \{x \in \mathbb{R}^\Omega \mid x(\Omega) = f(\Omega), x(S) \le f(S) \, \forall S\}$ |
| **Maxwell Equal-Area Construction** | **Fujishige Principal Partition & Flat Facets** | Coexistence plateaus without continuous $\oint P dV$ | Modularity $f(A \cup B) + f(A \cap B) = f(A) + f(B)$ implies flat face of $B(f)$ |
| **Signed Spin Systems** ($\sigma_i \in \{\pm 1\}$) | **Bisubmodular Function on $3^\Omega$** | Antiferromagnets, spin glasses, and particle-hole symmetry | $f(A^+, A^-)$ on disjoint pairs; signed Lovász extension on $[-1, 1]^N$ |
| **Kinetically Constrained Dynamics** | **Poset / Lattice Submodular Function** | Jamming, glass transitions, and steric hindrance | Submodularity on distributive lattice of order ideals $\mathcal{J}(\mathcal{P})$ |
| **Inverse Temperature** ($\beta = \frac{\partial S}{\partial E}$) | **Discrete State-Count Ratio $\mathcal{R}_B$ & Chord Slope $\beta_\Delta$** | Jump asymmetry without continuous derivatives | $\mathcal{R}_B(E_B, \Delta Q) \equiv \frac{\Omega_B(E_B - \Delta Q)}{\Omega_B(E_B)}$, $\beta_\Delta \equiv -\frac{1}{\Delta Q} \ln \mathcal{R}_B$ |
| **Partition Function** ($Z(\beta) = \sum e^{-\beta E}$) | **Partition Polynomial $Z(q) \in \mathbb{Z}[q]$** | Purely algebraic counting generating function | $Z(q) = \sum_{x} g(x) q^x$, with indeterminate $q = e^{-\beta}$ |
| **Thermodynamic Limit** ($N \to \infty$) | **BLM Self-Bounding Concentration** | Intrinsic macroscopic determinism for finite $N$ | $P(|Z - \mu| \ge t) \le e^{-\frac{t^2}{2\mu + 2t/3}}$, variance-free |

---

## 4. Deep Mathematical & Information-Theoretic Insights

### 4.1 Information Theory & PPV Channel Dispersion Isomorphism
A central discovery of this synthesis is the structural isomorphism between mesoscopic stochastic thermodynamics and finite-blocklength information theory ([Polyanskiy, Poor, Verdú 2010](https://ieeexplore.ieee.org/document/5452208)):

$$\begin{aligned}
\text{PPV Channel Coding: } \quad R(n, \epsilon) &= C - \sqrt{\frac{V_{\text{disp}}}{n}} Q^{-1}(\epsilon) + \frac{\kappa_3}{6 V_{\text{disp}}^{3/2} n} \left[(Q^{-1}(\epsilon))^2 - 1\right] + \dots \\
\text{Modified Discrete LDB: } \quad \Delta s_{\text{bath}}(\Delta Q) &= -\beta \Delta Q - \frac{(\Delta Q)^2}{2 N \sigma^2} - \frac{\kappa_3 (\Delta Q)^3}{6 N^2 \sigma^6} + \dots
\end{aligned}$$

- The **First Cumulant** ($\beta \longleftrightarrow C$) represents the infinite-capacity asymptotic exchange rate.
- The **Second Cumulant** ($\sigma^2 \longleftrightarrow V_{\text{disp}}$) represents the Gaussian dispersion penalty imposed by finite bath capacity (finite blocklength).
- The **Third Cumulant** ($\kappa_3$) captures non-linear skewness feedback.

Thermodynamic backaction and channel dispersion are manifestations of the same mathematical theorem: **the Edgeworth asymptotic expansion of discrete product measures**.

### 4.2 Combinatorics vs. Smooth Manifolds: Laws as Symmetries on Graphs
In traditional mechanics, symmetries are continuous Lie group transformations on smooth manifolds (Noether's theorem). In the Zero-Calculus framework:
- Energy conservation is an **algebraic telescoping sum cancellation**.
- Equal a priori probability is **doubly stochastic measure preservation**.
- Fluctuation theorems are **Radon-Nikodym measure cancellations**.
- Markovianity is **partial exchangeability under transition-preserving permutations**.

Physical conservation laws do not depend on the differential smoothness of spacetime; they are combinatorial invariants of finite bipartite graphs.

### 4.3 The Epistemological Nature of Temperature and Entropy
In continuous thermodynamics, temperature $T = (\partial S / \partial E)^{-1}$ is often treated as an intrinsic primitive field. 
In the Zero-Calculus framework:
- Temperature is not a mechanical property, but an **Esscher tilting parameter** $a = e^{-\beta}$ that deforms the counting measure of microstates to select a desired average energy density.
- Entropy is not a mysterious physical fluid, but the **generating function of connected component clusters** $C(x) = \ln G(x)$, isomorphic to the logarithm of the combinatorial volume of typical sets.
- Irreversibility is the **statistical distinguishability** ($D_{\text{KL}}$) between forward and reversed discrete event sequences.

### 4.4 Algebraic Renormalization: Connes-Kreimer Hopf Algebra and Nilpotent Cumulant Termination
The Connes-Kreimer Hopf algebra $\mathcal{H}_{\text{CK}}$ of rooted graphs provides the ultimate algebraic rigorous framework for non-equilibrium statistical mechanics:
1. **Characters $\phi \in G = \text{Hom}_{\text{Alg}}(\mathcal{H}, \mathbb{C})$**:
   Represent the partition function $Z$ and raw moments $\mu_k$. Being multiplicative on disjoint unions ($\phi(\Gamma_1 \Gamma_2) = \phi(\Gamma_1)\phi(\Gamma_2)$), characters capture the full statistical ensemble of disconnected microstates.
2. **Infinitesimal Characters $\alpha \in \mathfrak{g} = \text{Der}_\epsilon(\mathcal{H}, \mathbb{C})$**:
   Represent the free energy $-\beta F$ and cumulants $\kappa_k$. By the derivation property $\alpha(\Gamma_1 \Gamma_2) = \alpha(\Gamma_1)\epsilon(\Gamma_2) + \epsilon(\Gamma_1)\alpha(\Gamma_2) = 0$, infinitesimal characters vanish identically on disconnected configurations. They are supported **strictly on connected 1PI cluster graphs**.
3. **Pure Algebraic $\exp_\star$ and $\ln_\star$**:
   The transition from partition function to free energy, and from moments to cumulants, is the convolution logarithm:
   $$\alpha = \ln_\star(\phi) = \sum_{k=1}^\infty \frac{(-1)^{k-1}}{k} (\phi - \epsilon)^{\star k}$$
   Because $\mathcal{H}_{\text{CK}}$ is graded and connected, the augmentation ideal $\text{Ker}(\epsilon)$ is locally nilpotent. On any finite reservoir of size $N$, $(\phi - \epsilon)^{\star (N+1)} = 0$ vanishes identically. The cumulant series is an **exact terminating polynomial** with zero convergence radius limitations.

### 4.5 Discrete Temperature: State-Count Ratio and Indeterminate $q$
In conventional thermodynamics, the symbol $\beta = 1/(k_B T)$ is treated as an independent real parameter. In Zero-Calculus:
1. **The Primary Physical Observable is $\mathcal{R}_B$**:
   For any reservoir state $(E_B)$ and heat exchange $\Delta Q$, the exact transition ratio is the rational microstate degeneracy ratio:
   $$\mathcal{R}_B(E_B, \Delta Q) \equiv \frac{\Omega_B(E_B - \Delta Q)}{\Omega_B(E_B)} \in \mathbb{Q}$$
2. **Elimination of $\beta \in \mathbb{R}$ via Formal Polynomials**:
   The partition function is not an analytic function of a continuous real variable, but a **formal partition polynomial** in the indeterminate $q$:
   $$Z(q) = \sum_{x} g(x) q^x \in \mathbb{Z}[q]$$
   The traditional inverse temperature $\beta$ is merely a logarithmic scaling shorthand $\beta \equiv -\ln q$ or the discrete chord slope $\beta_\Delta \equiv -\frac{1}{\Delta Q} \ln \mathcal{R}_B$. All thermodynamic identities (Jarzynski, Crooks, IFT) hold as formal algebraic identities over $\mathbb{Z}[q]$ without requiring $\beta$ as an extrinsic continuum variable.

### 4.6 Extended Combinatorial Taxonomy: DS Landscapes, Bisubmodularity, and Poset Constraints
Beyond standard submodularity, the broader hierarchy of combinatorial set functions establishes a complete classification of thermodynamic phenomena without smooth manifolds:
1. **Supermodular Synergies**:
   Increasing marginal returns capture collective phenomena: allosteric transitions, droplet nucleation, ferromagnetic alignment, and astrophysical negative heat capacity. The Lovász extension of a supermodular function is concave.
2. **Difference-of-Submodular (DS) Free Energy**:
   The Helmholtz balance $F = E - TS = \text{Super} - \text{Sub} = f_1 - f_2$ proves that thermal relaxation is discrete Majorization-Minimization. High-$T$ environments smooth the landscape into polynomial submodular optimization; low-$T$ environments expose multi-modal supermodular traps (glasses, metastable states).
3. **Bisubmodular Signed States**:
   Functions on $3^\Omega$ naturally represent spins ($\sigma_i \in \{\pm 1, 0\}$), frustrated antiferromagnets, and particle-hole symmetry via signed Lovász extensions on $[-1, 1]^N$.
4. **Poset Constraints and Confluence**:
   Kinetically constrained models (KCM), jamming, and steric exclusion are defined on distributive lattices $\mathcal{J}(\mathcal{P})$, guaranteeing that relaxation cascades possess local Church-Rosser confluence without differential equations.

### 4.7 Thermodynamic Potential Transforms via Variational Infimum ($U \to F, H, G, \Phi$)
Conventional thermodynamics constructs Legendre transforms using continuous differential forms:
$$T = \frac{\partial U}{\partial S}, \quad P = -\frac{\partial U}{\partial V}, \quad \mu = \frac{\partial U}{\partial N}$$
In Zero-Calculus, differentiability is never assumed. The entire thermodynamic potential family is derived through **variational infimum / Legendre-Fenchel transformations** on discrete state lattices:
- **Helmholtz Free Energy**: $F(T, V, N) = \inf_{S} [U(S, V, N) - TS]$
- **Enthalpy**: $H(S, P, N) = \inf_{V} [U(S, V, N) + PV]$
- **Gibbs Free Energy**: $G(T, P, N) = \inf_{S, V} [U(S, V, N) - TS + PV]$
- **Grand Potential**: $\Phi(T, V, \mu) = \inf_{S, N} [U(S, V, N) - TS - \mu N]$
- **Exact Convex Inversion**: By the Fenchel-Moreau theorem, $U(S, V, N) = \sup_{T > 0} [F(T, V, N) + TS]$, which holds unconditionally on discrete spectra and naturally generates flat coexistence plateaus (Maxwell hulls) without area integrals.

---

## 5. Concluding Synthesis of the Series

Across Modules 01 through 10, the foundation of statistical mechanics has been systematically revisited:

1. **[`01`](file:///Users/naoaki/Work/math_phys_01/01_jarzynski_sagawa_ueda_history.md) - [`04`](file:///Users/naoaki/Work/math_phys_01/04_local_detailed_balance_derivation.md)** established the historical development, Szilard engine energetics, classical discrete trajectory definitions, and the initial event-driven formulation of Local Detailed Balance.
2. **[`05`](file:///Users/naoaki/Work/math_phys_01/05_zero_calculus_roadmap_and_foundations.md)** established the combinatorial foundation: the Connes-Kreimer Hopf algebra $\mathcal{H}_{\text{CK}}$, convolution exponential/logarithm, and pointing operators replacing continuous limits and derivatives.
3. **[`06`](file:///Users/naoaki/Work/math_phys_01/06_discrete_trajectory_thermodynamics_and_fluctuation_theorems.md)** established trajectory thermodynamics: the two-step protocol for work and heat, Radon-Nikodym derivatives, exact cancellation in fluctuation theorems, and the Diaconis-Freedman origin of Markovianity.
4. **[`07`](file:///Users/naoaki/Work/math_phys_01/07_stein_discrete_ldb_and_finite_size_corrections.md)** derived the exact $1/N$ and $1/N^2$ finite-size LDB backaction via Stein's identity, resolving the adjoint sign duality and establishing the PPV and Connes-Kreimer cumulant isomorphisms.
5. **[`08`](file:///Users/naoaki/Work/math_phys_01/08_phase_transitions_and_critical_scaling_breakdown.md)** investigated phase transitions: normal $1/N$ scaling vs. critical breakdown at $T=T_c$ ($\mathcal{O}(N^{-2/3})$) and first-order mixture measures.
6. **[`09`](file:///Users/naoaki/Work/math_phys_01/09_non_asymptotic_thermodynamic_inequalities.md)** derived rigorous finite-sample concentration bounds: the Merhav-Kafri bound on Second-Law violations, the Hoeffding dissipation bound, and martingale trajectory concentration.
7. **[`10`](file:///Users/naoaki/Work/math_phys_01/10_zero_calculus_master_dictionary_and_correspondence.md)** unified the entire paradigm into a comprehensive 1-to-1 conversion dictionary.

By shifting from continuous calculus to discrete probability, enumerative combinatorics, and the Connes-Kreimer Hopf algebra, thermodynamics emerges not as an empirical set of phenomenological rules, but as an exact, non-asymptotic branch of discrete probability theory and combinatorial algebra.

---
*Series Index*: [`00_zero_calculus_series_index.md`](file:///Users/naoaki/Work/math_phys_01/00_zero_calculus_series_index.md)
