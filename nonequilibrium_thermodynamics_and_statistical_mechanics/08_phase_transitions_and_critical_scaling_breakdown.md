# Module 08: Phase Transitions and Critical Scaling Breakdown

## Table of Contents
1. [Finite Environments Across Phase Transitions](#1-finite-environments-across-phase-transitions)
2. [Regime I: Normal Bath ($T \neq T_c$) and Smooth $1/N$ Persistence](#2-regime-i-normal-bath-t-neq-t_c-and-smooth-1n-persistence)
3. [Second-Order (Continuous) Phase Transitions: Definitions and Structure](#3-second-order-continuous-phase-transitions-definitions-and-structure)
4. [Regime II: Critical Bath ($T = T_c$) and the Breakdown of Gaussian Scaling](#4-regime-ii-critical-bath-t--t_c-and-the-breakdown-of-gaussian-scaling)
5. [Regime III: First-Order Phase Transitions, Mixture Measures, and Convex Hulls](#5-regime-iii-first-order-phase-transitions-mixture-measures-and-convex-hulls)
   - 5.1 [Representation as a Bimodal Mixture Measure](#51-representation-as-a-bimodal-mixture-measure)
   - 5.2 [Maxwell-Like Flat Backaction Plateaus](#52-maxwell-like-flat-backaction-plateaus)
   - 5.3 [Submodular Origin of Maxwell Plateaus: The Lovász Extension and Principal Partition](#53-submodular-origin-of-maxwell-plateaus-the-lovász-extension-and-principal-partition)
6. [Summary Matrix: LDB Scaling Behavior Across Regimes](#6-summary-matrix-ldb-scaling-behavior-across-regimes)
7. [Physical Interpretation & Experimental Implications](#7-physical-interpretation--experimental-implications)

---

## 1. Finite Environments Across Phase Transitions

In Module 07, the modified Local Detailed Balance (LDB) relation was derived for a finite reservoir of size $N$:
$$\ln \left[ \frac{P(x' \mid x)}{P(x \mid x')} \right] = -\beta \Delta Q - \frac{(\Delta Q)^2}{2 N \sigma^2(\beta)} - \frac{\kappa_3 (\Delta Q)^3}{6 N^2 \sigma^6(\beta)} + \mathcal{O}\left( \frac{1}{N^3} \right)$$
where:
- $\sigma^2(\beta) = \frac{k_B T^2 C_B}{N}$ is the single-particle energy variance (heat capacity density).
- $\kappa_3$ is the third cumulant (skewness) of the reservoir's energy fluctuations.

This module addresses a fundamental question: **What happens to this finite-size scaling when the reservoir itself undergoes a thermodynamic phase transition?**

We examine three distinct regimes:
1. **Normal Baths ($T \neq T_c$)**: Smooth central-limit scaling persists.
2. **Critical Baths ($T = T_c$)**: Diverging correlation length and heat capacity cause the standard $1/N$ expansion to break down, shifting to anomalous $\mathcal{O}(N^{-2/3})$ scaling.
3. **First-Order Transitions**: Latent heat leads to bimodal mixture measures and flat Maxwell-like backaction plateaus.

---

## 2. Regime I: Normal Bath ($T \neq T_c$) and Smooth $1/N$ Persistence

Away from critical points, the microscopic degrees of freedom within the reservoir exhibit short-range correlations:
$$\langle \epsilon_i \epsilon_j \rangle - \langle \epsilon_i \rangle \langle \epsilon_j \rangle \propto e^{-|i-j|/\xi} \quad (\xi < \infty)$$
where $\xi$ is the finite spatial correlation length.

### 2.1 Validity of the Central Limit Theorem
Under finite $\xi$:
1. **Finite Variance**: The variance density remains strictly bounded:
   $$0 < \sigma^2(\beta) < \infty$$
2. **Finite Higher Cumulants**: All cumulant densities satisfy $|\kappa_k| < \infty$ for all $k \ge 3$.
3. **Smooth Asymptotic Decay**:
   - The Gaussian backaction term scales strictly as $\mathcal{O}(1/N)$.
   - The skewness term scales as $\mathcal{O}(1/N^2)$.
   - As $N \to \infty$, the backaction vanishes smoothly, recovering standard LDB: $e^{-\beta \Delta Q}$.

### 2.2 Physical Meaning
In normal mesoscopic reservoirs (e.g., small metallic islands, quantum dots, nanoparticles away from structural transitions), absorbing heat $\Delta Q$ causes a small, deterministic temperature drift $\delta T \propto \Delta Q / (N c_B)$. The quadratic penalty $-\frac{(\Delta Q)^2}{2 k_B T^2 C_{\text{bath}}}$ precisely captures this thermal backaction.

---

## 3. Second-Order (Continuous) Phase Transitions: Definitions and Structure

A **second-order phase transition** (also called a **continuous phase transition** or, in the older Ehrenfest classification, a *second-class transition*) is characterised by the **continuous change of the free energy and its first derivatives**, coupled with a **divergence or discontinuity of the second derivatives**.

### 3.1 Ehrenfest Classification in Zero-Calculus Language

Let $F(\beta, N)$ denote the discrete free energy functional of the system at inverse temperature $\beta$ and system size $N$:
$$F(\beta, N) = -\frac{1}{\beta} \ln Z(\beta, N), \qquad Z(\beta, N) = \sum_{i} g_i \, e^{-\beta x_i}$$
> **Zero-Calculus note**: In purely discrete notation (Module 05, §2.4), $Z(q, N) = \sum_i g_i q^{x_i} \in \mathbb{Z}[q]$ is the partition polynomial in indeterminate $q = e^{-\beta}$. The parameter $\beta \equiv -\ln q$ serves as convenient notation for the logarithmic scale, avoiding continuous temperature fields.

The Ehrenfest hierarchy of transitions is defined by the lowest-order derivative of $F$ that is **discontinuous** at the transition point $\beta_c = 1/(k_B T_c)$:

| Ehrenfest Order | Condition | Thermodynamic Implication |
| :--- | :--- | :--- |
| **First-order** | $\partial F / \partial \beta$ discontinuous | Entropy $S = -\partial F/\partial T$ jumps → latent heat |
| **Second-order** | $\partial F/\partial \beta$ continuous; $\partial^2 F/\partial \beta^2$ diverges | $S$ continuous; heat capacity $C = -T\,\partial^2 F/\partial T^2$ diverges |
| **Third-order (rare)** | $\partial^2 F/\partial \beta^2$ continuous; third derivative diverges | $C$ continuous; derivative of $C$ diverges |

In Zero-Calculus, derivatives are replaced by **finite differences** over the discrete temperature grid $\{\beta_k\}$:
$$\Delta_\beta F = F(\beta_{k+1}, N) - F(\beta_k, N) \approx -S(\beta_k) \cdot \Delta\beta$$

A **second-order transition** in discrete language satisfies:
- $\Delta_\beta F$ and $\Delta_\beta^{(1)} F$ are continuous (no entropy jump between adjacent $\beta$-grid points),
- $\Delta_\beta^{(2)} F$ (the discrete second difference, proportional to $C_V$) undergoes a sharp anomaly — either a finite jump or a large-$N$ divergence.

### 3.2 Order Parameter and Spontaneous Symmetry Breaking

Every second-order transition is associated with an **order parameter** $m$: a collective observable that is **zero in the disordered phase** ($T > T_c$) and **grows continuously from zero** as $T$ drops below $T_c$.

**Prototype — Ising-type discrete spin system:**  
Let the reservoir consist of $N$ binary spin degrees of freedom $s_i \in \{-1, +1\}$ with exchange coupling $J > 0$. The microscopic state space is $\Omega = \{-1,+1\}^N$, and the canonical measure is:
$$p(s;\beta) = \frac{e^{\beta J \sum_{\langle ij\rangle} s_i s_j}}{Z(\beta)}$$

The **magnetisation** $m = \frac{1}{N}\sum_i \langle s_i \rangle$ serves as the order parameter:
$$m(\beta) = \begin{cases} 0 & \text{if } \beta < \beta_c \text{ (disordered, symmetric phase)} \\ \neq 0 & \text{if } \beta > \beta_c \text{ (ordered, symmetry-broken phase)} \end{cases}$$

Near $\beta_c$, mean-field theory (valid above the upper critical dimension $d \ge 4$) gives:
$$m \propto |\beta - \beta_c|^{1/2}$$
In general dimensions, $m \propto |\beta - \beta_c|^\delta$ with critical exponent $\delta \approx 0.326$ (3D Ising universality class).

**Key distinction from first-order transitions:** The order parameter grows *continuously* from zero. There is no discontinuous jump, no coexistence of two competing macrostates, and no latent heat.

### 3.3 Zero-Calculus and Cumulant Interpretation

In the Zero-Calculus framework, the canonical measure $p_i = g_i e^{-\beta x_i}/Z(\beta)$ defines a **character** $\phi: \mathcal{H}_{\text{CK}} \to \mathbb{R}$ on the Connes-Kreimer Hopf algebra (see Module 05, Section 4; Module 10, Section 3.4). The **infinitesimal character** (log-character) $\alpha = \ln_\star(\phi)$ carries the connected cumulant information.

The **second cumulant** $\kappa_2 = \sigma^2 = \alpha(\Gamma_2)$ — where $\Gamma_2$ is the connected 2-vertex 1PI graph — equals the energy variance of the bath:
$$\sigma^2(\beta) = \langle (x - \langle x \rangle)^2 \rangle_\beta = -\frac{1}{N}\frac{\partial^2 \ln Z}{\partial \beta^2} = \frac{C_V(\beta)}{N \beta^2}$$

The behaviour of $\sigma^2$ across transition types:

| Transition Type | $\sigma^2$ near $T_c$ | Cumulant Interpretation |
| :--- | :--- | :--- |
| **Normal (away from $T_c$)** | Finite, smooth | $\alpha(\Gamma_2)$ finite; Gaussian LDB valid |
| **Second-order at $T_c$** | Diverges: $\sigma^2 \to \infty$ | $\alpha(\Gamma_2) \to \infty$; Gaussian term collapses; higher $\alpha(\Gamma_k)$ surge |
| **First-order coexistence** | Bimodal; mixture measure | $\phi$ decomposes into convex sum $\alpha\phi_1 + (1-\alpha)\phi_2$; no single log-character |

**Symmetry breaking and character bifurcation:**  
Above $T_c$, the character $\phi$ is unique (single canonical measure). Below $T_c$, the symmetry of the system (e.g., $\mathbb{Z}_2$ spin-flip symmetry) is **spontaneously broken**: the character branches into two degenerate minima $\phi^+, \phi^-$ (corresponding to $m > 0$ and $m < 0$). In the large-$N$ limit, the system localises on one branch.

In finite-$N$ language, these two minima are connected by tunnelling, but the tunnelling amplitude is exponentially small:
$$\text{Tunnel rate} \propto e^{-N \cdot \text{(free energy barrier)}} \longrightarrow 0 \text{ as } N \to \infty$$
This exponential suppression is precisely captured by the **nilpotency** of the Connes-Kreimer Hopf algebra on the finite-$N$ state space: the convolution series $\ln_\star \phi$ terminates at finite depth, and the difference between $\phi^+$ and $\phi^-$ is non-perturbative (outside the reach of the perturbative $\alpha$-expansion).

### 3.4 Landau Discrete Analog

Landau's phenomenological theory expands the free energy in powers of the order parameter $m$:
$$F(m, T) = F_0(T) + a(T)\,m^2 + b\,m^4 + \mathcal{O}(m^6)$$

with $a(T) = a_0(T - T_c)$, $b > 0$ (stability). In Zero-Calculus, $m$ is a discrete collective variable (e.g., $m = k/N$, $k \in \{0, 1, \dots, N\}$), and the free energy landscape is a **discrete function on a lattice of values** rather than a smooth potential.

| Temperature | $a(T)$ sign | Free energy shape | Order parameter |
| :--- | :--- | :--- | :--- |
| $T > T_c$ | $a > 0$ | Single minimum at $m=0$ | $m = 0$ (disordered) |
| $T = T_c$ | $a = 0$ | Flat quartic bottom | $m \to 0^+$ (critical fluctuations) |
| $T < T_c$ | $a < 0$ | Double-well; two minima at $m = \pm\sqrt{-a/2b}$ | $m \neq 0$ (ordered) |

The **continuous evolution** of the minimum from $m=0$ to $m \neq 0$ is the defining signature of the second-order transition, sharply contrasting with the first-order case where the minimum jumps discontinuously.

### 3.5 Comparison: Second-Order vs. First-Order Transitions

| Property | Second-Order Transition | First-Order Transition |
| :--- | :--- | :--- |
| **Order parameter** | Grows continuously from 0 | Jumps discontinuously |
| **Latent heat** | None | $\Delta H_{\text{lat}} \neq 0$ |
| **Entropy at $T_c$** | Continuous | Discontinuous |
| **Heat capacity** | Diverges (power law $C_V \sim |T-T_c|^{-\alpha}$) | $\delta$-function peak at $T_m$ |
| **Correlation length** | Diverges ($\xi \to \infty$) | Remains finite |
| **Measure structure** | Single measure, continuous deformation | Bimodal mixture $\alpha P_1 + (1-\alpha)P_2$ |
| **LDB backaction** | Anomalous $\mathcal{O}(N^{-2/3})$ | Flat Maxwell plateau |
| **Connes-Kreimer character** | $\phi$ unique above $T_c$; bifurcates below | $\phi$ decomposes as convex mixture |
| **Examples** | Ising ferromagnet, superfluid $^4$He, superconductor | Melting, boiling, solid-solid allotropy |

---

## 4. Regime II: Critical Bath ($T = T_c$) and the Breakdown of Gaussian Scaling

At a second-order (continuous) phase transition ($T = T_c$), spatial correlations diverge across the entire reservoir ($\xi \to \infty$). The microscopic elements no longer act independently, violating the foundational assumption of Cramér's Central Limit Theorem.

### 4.1 Divergence of Heat Capacity and Variance
Near the critical point, the specific heat density diverges with the critical exponent $\alpha$:
$$C_B(T) \propto |T - T_c|^{-\alpha} \implies \sigma^2(T) \to \infty \quad \text{as } T \to T_c$$
For systems with $\alpha \le 0$ (such as the 2D Ising model with $\alpha=0$), $C_B$ diverges logarithmically: $C_B \sim \ln |T - T_c|$.

### 4.2 The Paradoxical Vanishing of the $1/N$ Term
Consider the denominator of the leading backaction term:
$$\text{Penalty}_{\text{Gaussian}} = \frac{(\Delta Q)^2}{2 N \sigma^2(T)} = \frac{(\Delta Q)^2}{2 k_B T^2 C_{\text{total}}}$$
Because total heat capacity $C_{\text{total}} = N C_B \to \infty$ diverges at $T_c$, the naive $1/N$ Gaussian term **collapses toward zero**:
$$\lim_{T \to T_c} \frac{(\Delta Q)^2}{2 N \sigma^2(T)} = 0$$

### 4.3 Explosion of Higher-Order Cumulants (Non-Gaussian Scaling)
Although the Gaussian term vanishes, higher-order cumulants diverge significantly faster than the variance:
$$\frac{\kappa_k}{\sigma^k} \propto N^{(k-2)\nu / d} \longrightarrow \infty$$
where $\nu$ is the correlation length critical exponent and $d$ is the spatial dimension.

Consequently:
- The standard Edgeworth / Taylor series expansion fails.
- The energy distribution transitions from Gaussian to non-Gaussian critical distributions (**Airy / Tracy-Widom / non-standard stable laws**).
- The backaction correction shifts from $\mathcal{O}(1/N)$ to an **anomalous fractional power law**:
  $$\text{LDB Critical Correction} \sim \mathcal{O}\left( \frac{1}{N^{2/3}} \right) \quad \text{or} \quad \mathcal{O}\left( \frac{1}{N^{\alpha/(2-\alpha)}} \right) \tag{4.1}$$

At criticality, the environment cannot be modeled as an ideal thermal bath; it acts as a strongly correlated critical medium where heat exchange induces non-Gaussian, non-local fluctuations.

---

## 5. Regime III: First-Order Phase Transitions, Mixture Measures, and Convex Hulls

At a first-order phase transition (e.g., solid-liquid melting or liquid-gas condensation), the system absorbs or releases **latent heat** $\Delta H_{\text{lat}}$ at a constant transition temperature $T_m$.

### 5.1 Representation as a Bimodal Mixture Measure
In the coexistence region, the reservoir state space does not form a single homogeneous canonical distribution. Instead, it is rigorously represented as a **convex mixture of two distinct phase measures**:
$$P_{\text{bath}} = \alpha P_{\text{phase 1}} + (1 - \alpha) P_{\text{phase 2}} \quad (\alpha \in [0, 1])$$
where $\alpha$ is the volume fraction of phase 1.

### 5.2 Maxwell-Like Flat Backaction Plateaus
Because latent heat is absorbed at constant temperature $T_m$:
$$\frac{\partial T}{\partial E_B} = 0 \quad (\text{inside the coexistence plateau})$$
If the microscopic heat exchange $\Delta Q$ falls within the latent heat capacity of the reservoir ($\Delta Q \le \alpha N \Delta H_{\text{lat}}$):
1. Heat is absorbed solely by shifting the phase fraction $\alpha \to \alpha - \frac{\Delta Q}{N \Delta H_{\text{lat}}}$.
2. The bath temperature remains pinned at $T_m = 1/(k_B \beta_m)$.
3. The finite-size backaction penalty is **flat (zero slope)**:
   $$\ln \left[ \frac{P(x' \mid x)}{P(x \mid x')} \right] = -\beta_m \Delta Q + 0 \quad (\text{no quadratic } (\Delta Q)^2 \text{ penalty})$$

In the language of Zero-Calculus convex geometry, this flat response corresponds to the **Convex Hull** formed by Legendre-Fenchel duality under Max-Plus algebra, reproducing the Maxwell equal-area construction without continuous integration.

### 5.3 Submodular Origin of Maxwell Plateaus: The Lovász Extension and Principal Partition
In conventional thermodynamics, the horizontal coexistence plateau is patched into non-monotonic $P-V$ isotherms via Maxwell's *ad-hoc* "equal-area construction" ($\int P dV$), an artificial continuum repair of a failed mean-field equation.

In the Zero-Calculus framework, this coexistence plateau is an **exact theorem of Discrete Convex Analysis**:
1. **The Lovász Extension of Non-Strictly Submodular Functions**:
   Let the microstate energy be a submodular function $f: 2^\Omega \to \mathbb{R}$. The Lovász extension $\hat{f}: [0, 1]^\Omega \to \mathbb{R}$ is the canonical convex continuation of $f$. When a system undergoes phase separation into two macroscopic phases $A$ and $B$, the set function satisfies modularity along the coexistence chain:
   $$f(A \cup B) + f(A \cap B) = f(A) + f(B)$$
   Consequently, the Lovász extension is strictly **affine (flat, zero curvature)** along the line segment connecting the indicator vectors $\mathbf{1}_A$ and $\mathbf{1}_B$. This flat segment is the Maxwell coexistence plateau.
2. **The Fujishige Principal Partition**:
   In combinatorial optimization ([Fujishige 1980](https://www.sciencedirect.org/science/article/pii/0095895680900450)), every submodular system possesses a canonical structural decomposition known as the **Principal Partition**. As the chemical potential (or inverse temperature) parameter sweeps through critical thresholds, the ground state set jumps between nested minimizers. The flat coexistence region corresponds to the critical threshold where the minimizer set is non-unique, forming a lattice of equivalent minimizers.
3. **No Continuous Integration Required**:
   The Maxwell equal-area rule is thus rederived without evaluating any continuous integrals $\oint P dV$: it is simply the **base polyhedron face structure** $B(f)$ of the submodular energy function exhibiting a flat facet of dimension $> 0$.

---

## 6. Summary Matrix: LDB Scaling Behavior Across Regimes

| Physical Regime | Specific Heat $C_B$ | Energy Variance $\sigma^2$ | Leading LDB Backaction | Scaling Law | Microscopic Mechanism |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Normal Bath ($T \neq T_c$)** | Finite ($C_B < \infty$) | Finite ($0 < \sigma^2 < \infty$) | $-\frac{(\Delta Q)^2}{2 N \sigma^2}$ | $\mathcal{O}(1/N)$ | Cramér CLT; linear temperature backaction |
| **Second-Order Transition ($T \to T_c^-$)** | Diverges ($C_B \to \infty$) | Diverges ($\sigma^2 \to \infty$) | Non-Gaussian cumulants; character bifurcates | $\mathcal{O}(N^{-2/3})$ | CLT breakdown; $\xi \to \infty$; spontaneous symmetry breaking |
| **Critical Bath ($T = T_c$)** | Diverges maximally | Diverges maximally | Anomalous stable law | $\mathcal{O}(N^{-\alpha/(2-\alpha)})$ | Airy/Tracy-Widom statistics |
| **First-Order Coexistence** | Effective $\infty$ (Latent heat) | Bimodal | Zero quadratic penalty | Flat Plateau | Latent heat buffering; mixture measures |
| **Saturated Ceiling ($u \to E_{\max}$)** | Vanishes ($C_B \to 0$) | Vanishes ($\sigma^2 \to 0$) | $-\frac{(\Delta Q)^2}{2 N \sigma^2} \to -\infty$ | Divergent | Negative temperature; state ceiling trapping |

---

## 7. Physical Interpretation & Experimental Implications

### 7.1 Nanoscale Calorimetry and Thermal Buffering
A nanoscale system coupled to a finite reservoir undergoing a first-order transition experiences **near-ideal thermal buffering**: because the reservoir absorbs heat via phase fraction shifts rather than temperature rise, finite-size backaction is eliminated within the coexistence window.

### 7.2 Critical Sensing and Amplification
Coupling a nanoscale sensor to a critical reservoir ($T \approx T_c$) amplifies sensitivity to tiny heat exchanges: because the Gaussian damping term vanishes while non-Gaussian cumulants surge, transition rates become sensitive to high-order fluctuations, exhibiting anomalous power-law scaling $\mathcal{O}(N^{-2/3})$.

### 7.3 Symmetry-Breaking and Order-Parameter Detection
Below $T_c$ (second-order side), the character $\phi$ bifurcates. A finite probe system coupled to such a bath can, in principle, **detect which branch** the bath has settled into via asymmetric fluctuation statistics: the skewness $\kappa_3 / \sigma^3$ changes sign across the two degenerate minima. This is a purely combinatorial / Zero-Calculus observable requiring no continuous integral.

---
*Previous Module*: [`07_stein_discrete_ldb_and_finite_size_corrections.md`](file:///Users/naoaki/Work/math_phys_01/07_stein_discrete_ldb_and_finite_size_corrections.md)  
*Next Module*: [`09_non_asymptotic_thermodynamic_inequalities.md`](file:///Users/naoaki/Work/math_phys_01/09_non_asymptotic_thermodynamic_inequalities.md)
