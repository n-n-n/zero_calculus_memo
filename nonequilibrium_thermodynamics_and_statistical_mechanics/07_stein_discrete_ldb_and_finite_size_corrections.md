# Module 07: Rigorous Discrete LDB and Finite-Size Backaction via Stein's Identity

## Table of Contents
1. [Notation & Notation Disambiguation Table](#1-notation--notation-disambiguation-table)
2. [Single-Degree-of-Freedom Generalized Stein Identity](#2-single-degree-of-freedom-generalized-stein-identity)
3. [Telescoping Sums and the Stein Weight-Variance Theorem](#3-telescoping-sums-and-the-stein-weight-variance-theorem)
4. [Divided Difference Scaling on the Total Bath Space $\mathcal{S}_N$](#4-divided-difference-scaling-on-the-total-bath-space-mathcals_n)
5. [Adjoint Duality and the Corrected Difference Equation for $p(s)$](#5-adjoint-duality-and-the-corrected-difference-equation-for-ps)
6. [Recursive Perturbative Solution: Emergence of $1/N$ and $1/N^2$ Corrections](#6-recursive-perturbative-solution-emergence-of-1n-and-1n2-corrections)
   - 6.1 [First-Order (Gaussian) Solution](#61-first-order-gaussian-solution)
   - 6.2 [Second-Order (Skewness) Solution](#62-second-order-skewness-solution)
   - 6.3 [Shift by Microscopic Heat $\Delta Q$](#63-shift-by-microscopic-heat-delta-q)
   - 6.4 [The Final Modified LDB Condition](#64-the-final-modified-ldb-condition)
   - 6.5 [The $1/N$ Backaction as Discrete Curvature of the Submodular Base Polyhedron](#65-the-1n-backaction-as-discrete-curvature-of-the-submodular-base-polyhedron)
   - 6.6 [Connes-Kreimer Hopf Algebra Interpretation of Cumulant Corrections](#66-connes-kreimer-hopf-algebra-interpretation-of-cumulant-corrections)
7. [Extreme Behavior in Negative Temperature Regimes ($u \to E_{\max}$)](#7-extreme-behavior-in-negative-temperature-regimes-u-to-e_max)
8. [Isomorphism with Polyanskiy-Poor-Verdú (PPV) Information Theory](#8-isomorphism-with-polyanskiy-poor-verdú-ppv-information-theory)

---

## 1. Notation & Notation Disambiguation Table

To ensure mathematical precision across different scales, the symbols for energy intervals and difference operators are defined as follows:

| Symbol | Definition | Domain / Scope |
| :--- | :--- | :--- |
| $\mathcal{X} = \{x_0, x_1, \dots, x_M\}$ | Energy spectrum of a single bath element ($0 = x_0 < x_1 < \dots < x_M = E_{\max}$) | Single-particle state space |
| $\Delta x_j \equiv x_j - x_{j-1}$ | Microscopic energy gap between adjacent levels in $\mathcal{X}$ | Space $\mathcal{X}$ ($j = 1, \dots, M$) |
| $\nabla_{\mathcal{X}} g(x_j) \equiv \frac{g(x_j) - g(x_{j-1})}{\Delta x_j}$ | Divided backward difference operator on $\mathcal{X}$ | Test functions on $\mathcal{X}$ |
| $w_{\mathcal{X}}(x_j) \equiv \Delta x_j \sum_{i=j}^M (x_i - u) p_i$ | Generalized Stein weights on $\mathcal{X}$ | Space $\mathcal{X}$ ($j = 1, \dots, M$) |
| $\mathcal{S}_N = \{s_0, s_1, s_2, \dots\}$ | Discrete spectrum of total bath energy $S_N = \sum_{k=1}^N \epsilon_k$ | Total bath state space |
| $\Delta s_j \equiv s_j - s_{j-1}$ | Spacing between adjacent eigenvalues of total bath energy $S_N$ | Space $\mathcal{S}_N$ |
| $\nabla_{\mathcal{S}_N} f(s_j) \equiv \frac{f(s_j) - f(s_{j-1})}{\Delta s_j}$ | Divided backward difference operator on $\mathcal{S}_N$ | Functions on $\mathcal{S}_N$ |
| $\Delta Q \equiv \Delta E_X$ | Microscopic heat absorbed by the system from the bath | Macroscopic/microscopic heat |
| $V_N \equiv N \sigma^2$ | Variance of total bath energy $S_N$ | Extensive variance |

---

## 2. Single-Degree-of-Freedom Generalized Stein Identity

Let $\epsilon$ be a discrete random variable taking values in $\mathcal{X} = \{x_0, x_1, \dots, x_M\}$ with canonical tilted distribution $p_i = P(\epsilon = x_i) = \frac{g_i e^{-\beta x_i}}{G(e^{-\beta})}$. 
Let the mean be $u \equiv \mathbb{E}[\epsilon] = \sum_{i=0}^M x_i p_i$.

> **Zero-Calculus note**: Here $\beta$ serves as shorthand for $-\ln q$, where $q \in (0,1)$ is the formal indeterminate of the partition polynomial $G(q) = \sum g_i q^{x_i}$. The tilted distribution is $p_i = g_i q^{x_i} / G(q)$. No continuous temperature field is assumed.

For any test function $g: \mathcal{X} \to \mathbb{R}$, since $\sum_{i=0}^M (x_i - u) p_i = 0$, we have:
$$\mathbb{E}[(\epsilon - u) g(\epsilon)] = \sum_{i=0}^M (x_i - u) p_i g(x_i) = \sum_{i=1}^M (x_i - u) p_i [g(x_i) - g(x_0)]$$

Express the difference $g(x_i) - g(x_0)$ as a telescoping sum of backward divided differences:
$$g(x_i) - g(x_0) = \sum_{j=1}^i [g(x_j) - g(x_{j-1})] = \sum_{j=1}^i \Delta x_j \nabla_{\mathcal{X}} g(x_j)$$
Substituting this into the expectation:
$$\mathbb{E}[(\epsilon - u) g(\epsilon)] = \sum_{i=1}^M (x_i - u) p_i \sum_{j=1}^i \Delta x_j \nabla_{\mathcal{X}} g(x_j)$$

Interchanging the summation order (Abel summation by parts):
$$\sum_{i=1}^M \sum_{j=1}^i [\dots] = \sum_{j=1}^M \sum_{i=j}^M [\dots]$$
$$\mathbb{E}[(\epsilon - u) g(\epsilon)] = \sum_{j=1}^M \nabla_{\mathcal{X}} g(x_j) \left[ \Delta x_j \sum_{i=j}^M (x_i - u) p_i \right]$$

Defining the **Generalized Stein Weights** $w_{\mathcal{X}}(x_j) \equiv \Delta x_j \sum_{i=j}^M (x_i - u) p_i$, we obtain the **Generalized Stein Identity**:
$$\mathbb{E}[(\epsilon - u) g(\epsilon)] = \sum_{j=1}^M w_{\mathcal{X}}(x_j) \nabla_{\mathcal{X}} g(x_j) \tag{2.1}$$

---

## 3. Telescoping Sums and the Stein Weight-Variance Theorem

We now prove that the sum of Stein weights equals the variance $\sigma^2$ without approximations:

$$\sum_{j=1}^M w_{\mathcal{X}}(x_j) = \sum_{j=1}^M \Delta x_j \sum_{i=j}^M (x_i - u) p_i$$
Interchanging the summation order:
$$\sum_{j=1}^M w_{\mathcal{X}}(x_j) = \sum_{i=1}^M (x_i - u) p_i \left[ \sum_{j=1}^i \Delta x_j \right]$$
The inner sum telescopes: $\sum_{j=1}^i \Delta x_j = x_i - x_0$. Thus:
$$\sum_{j=1}^M w_{\mathcal{X}}(x_j) = \sum_{i=1}^M (x_i - u) p_i (x_i - x_0) = \sum_{i=1}^M (x_i - u) p_i x_i - x_0 \sum_{i=1}^M (x_i - u) p_i$$

Since the total mean is $u$, $\sum_{i=0}^M (x_i - u) p_i = 0 \implies \sum_{i=1}^M (x_i - u) p_i = -(x_0 - u) p_0$. Substituting this:
$$\sum_{j=1}^M w_{\mathcal{X}}(x_j) = \sum_{i=1}^M (x_i - u) p_i x_i + x_0 (x_0 - u) p_0 = \sum_{i=0}^M (x_i - u) p_i x_i = \mathbb{E}[\epsilon^2] - u^2 \equiv \sigma^2 \tag{3.1}$$

**Theorem**: On any finite discrete spectrum $\mathcal{X}$, the sum of generalized Stein weights is identically equal to the exact variance $\sigma^2$.

---

## 4. Divided Difference Scaling on the Total Bath Space $\mathcal{S}_N$

Now consider the sum of $N$ independent bath elements $S_N = \sum_{k=1}^N \epsilon_k$. Its variance is $V_N = N \sigma^2$.
Let $f(s)$ be a macroscopic test function scaling with the central limit variable $z \equiv \frac{s - Nu}{\sqrt{V_N}}$:
$$f(s) = h\left( \frac{s - Nu}{\sqrt{V_N}} \right)$$
where $h(z)$ is a smooth function with derivatives of order $\mathcal{O}(1)$.

The divided backward difference on the grid $\mathcal{S}_N$ is:
$$\nabla_{\mathcal{S}_N} f(s_j) = \frac{h(z_j) - h\left( z_j - \frac{\Delta s_j}{\sqrt{V_N}} \right)}{\Delta s_j}$$
Taylor expanding $h$ in terms of the step width $\delta z = \frac{\Delta s_j}{\sqrt{V_N}}$:
$$h(z_j) - h(z_j - \delta z) = h'(z_j) \delta z - \frac{h''(z_j)}{2} (\delta z)^2 + \mathcal{O}((\delta z)^3)$$
Dividing by $\Delta s_j$:
$$\nabla_{\mathcal{S}_N} f(s_j) = \frac{1}{\sqrt{V_N}} h'(z_j) - \frac{\Delta s_j}{2 V_N} h''(z_j) + \mathcal{O}(V_N^{-3/2})$$

Notice that the arbitrary microscopic lattice spacing $\Delta s_j$ cancels out in the leading term. Because $\Delta s_j \le x_M - x_0 < \infty$ is bounded:
$$\nabla_{\mathcal{S}_N}^k f(s) = \mathcal{O}\left( \frac{1}{V_N^{k/2}} \right) = \mathcal{O}\left( \frac{1}{N^{k/2}} \right) \tag{4.1}$$
Higher-order divided differences systematically drop by factors of $1/\sqrt{N}$.

---

## 5. Adjoint Duality and the Corrected Difference Equation for $p(s)$

For the sum $S_N$, Stein's identity for a general test function $f$ takes the form:
$$\mathbb{E}[(S_N - Nu) f(S_N)] = V_N \mathbb{E}[\nabla f(S_N)] + \frac{N \kappa_3}{2} \mathbb{E}[\nabla^2 f(S_N)] + \mathcal{O}(N \nabla^3 f) \tag{5.1}$$
where $\kappa_3 \equiv \mathbb{E}[(\epsilon - u)^3]$ is the single-particle skewness.

### 5.1 Summation by Parts & The Formal Adjoint $\nabla^*$
To obtain the equation satisfied by the probability mass function $p(s) \equiv P(S_N = s)$, we perform summation by parts on the expectation $\mathbb{E}[\nabla f(S_N)]$:
$$\mathbb{E}[\nabla f(S_N)] = \sum_s p(s) \frac{f(s) - f(s - \Delta s)}{\Delta s} = \sum_s \frac{p(s)}{\Delta s} f(s) - \sum_s \frac{p(s)}{\Delta s} f(s - \Delta s)$$
Shifting the summation index in the second term:
$$\mathbb{E}[\nabla f(S_N)] = \sum_s \left( - \frac{p(s + \Delta s) - p(s)}{\Delta s} \right) f(s) = - \sum_s (\nabla_{\text{forward}} p)(s) f(s)$$
The formal adjoint introduces a **minus sign**: $\nabla^* = -\nabla_{\text{forward}}$.

### 5.2 Pointwise Extraction via Kronecker Delta
Testing against the indicator function $f(s) = \delta_{s, s_k}$:
- Left-hand side: $\mathbb{E}[(S_N - Nu) \delta_{S_N, s_k}] = (s_k - Nu) p(s_k)$
- Right-hand side: $-V_N \nabla_{\text{forward}} p(s_k) + \frac{N \kappa_3}{2} \nabla_{\text{forward}}^2 p(s_k) + \dots$

Expressing in terms of the backward difference $\nabla p(s_k) \equiv \frac{p(s_k) - p(s_{k-1})}{\Delta s_k} \approx \nabla_{\text{forward}} p(s_{k-1})$:
$$(s_k - Nu) p(s_k) = - V_N \nabla p(s_k) + \frac{N \kappa_3}{2} \nabla^2 p(s_k) + \dots \tag{5.2}$$

Dividing by $V_N p(s_k)$ and defining the logarithmic difference quotient $R(s_k) \equiv \frac{\nabla p(s_k)}{p(s_k)}$:
$$R(s_k) = - \frac{s_k - Nu}{V_N} + \frac{\kappa_3}{2 \sigma^2 V_N} \frac{\nabla^2 p(s_k)}{p(s_k)} + \mathcal{O}(V_N^{-2}) \tag{5.3}$$

*Sign Verification*: For $s_k > Nu$, the probability mass function decreases ($p(s_k) < p(s_{k-1})$), so $\nabla p(s_k) < 0$. The negative sign in $- \frac{s_k - Nu}{V_N}$ confirms physical and mathematical consistency.

---

## 6. Recursive Perturbative Solution: Emergence of $1/N$ and $1/N^2$ Corrections

### 6.1 First-Order (Gaussian) Solution
To leading order:
$$R(s_k) = - \frac{s_k - Nu}{V_N} + \mathcal{O}(V_N^{-1})$$
Applying the difference operator yields $\frac{\nabla^2 p(s_k)}{p(s_k)} = R(s_k)^2 + \mathcal{O}(V_N^{-1}) = \left( \frac{s_k - Nu}{V_N} \right)^2 + \mathcal{O}(V_N^{-1})$.

### 6.2 Second-Order (Skewness) Solution
Substituting into (5.3):
$$R(s_k) = - \frac{s_k - Nu}{V_N} + \frac{\kappa_3}{2 N^2 \sigma^6} (s_k - Nu)^2 + \mathcal{O}(N^{-2}) \tag{6.1}$$

The ratio between adjacent discrete probabilities is:
$$\frac{p(s_{k-1})}{p(s_k)} = 1 - R(s_k) \Delta s_k = 1 + \frac{s_k - Nu}{V_N} \Delta s_k - \frac{\kappa_3}{2 N^2 \sigma^6} (s_k - Nu)^2 \Delta s_k + \dots$$

### 6.3 Shift by Microscopic Heat $\Delta Q$
When the system absorbs energy $\Delta Q = \Delta E_X$, the reservoir shifts from $Nu$ to $Nu - \Delta Q$. Writing this shift as an accumulated sum of grid steps $s_j = Nu - \sum_{l=1}^j \Delta s_l$:
$$\frac{P(S_N = Nu - \Delta Q)}{P(S_N = Nu)} = \prod_{j=1}^q \left( 1 - \frac{\sum_{l=1}^{j-1} \Delta s_l}{V_N} \Delta s_j - \frac{\kappa_3 (\sum_{l=1}^{j-1} \Delta s_l)^2}{2 N^2 \sigma^6} \Delta s_j + \dots \right)$$

Using the algebraic triangular sum identities:
$$\sum_{j=1}^q \left( \sum_{l=1}^{j-1} \Delta s_l \right) \Delta s_j = \frac{1}{2} (\Delta Q)^2 + \mathcal{O}(\Delta s_{\max})$$
$$\sum_{j=1}^q \left( \sum_{l=1}^{j-1} \Delta s_l \right)^2 \Delta s_j = \frac{1}{3} (\Delta Q)^3 + \mathcal{O}(\Delta s_{\max})$$

Applying the combinatorial Exponential Formula to evaluate the product:
$$\frac{P(S_N = Nu - \Delta Q)}{P(S_N = Nu)} = \exp\left( - \frac{(\Delta Q)^2}{2 N \sigma^2} - \frac{\kappa_3 (\Delta Q)^3}{6 N^2 \sigma^6} + \mathcal{O}\left( \frac{1}{N^3} \right) \right) \tag{6.2}$$

### 6.4 The Final Modified LDB Condition
Substituting (6.2) into the exact state-ratio relation:
$$\frac{P(x' \mid x)}{P(x \mid x')} = e^{-\beta \Delta Q} \frac{P(S_N = Nu - \Delta Q)}{P(S_N = Nu)}$$
Taking the logarithm:
$$\ln \left[ \frac{P(x' \mid x)}{P(x \mid x')} \right] = -\beta \Delta Q - \frac{(\Delta Q)^2}{2 N \sigma^2} - \frac{\kappa_3 (\Delta Q)^3}{6 N^2 \sigma^6} + \mathcal{O}\left( \frac{1}{N^3} \right) \tag{6.3}$$

In terms of the reservoir's total heat capacity $C_{\text{bath}} = \frac{N \sigma^2}{k_B T^2}$:
$$\ln \left[ \frac{P(x' \mid x)}{P(x \mid x')} \right] = -\beta \Delta Q - \frac{(\Delta Q)^2}{2 k_B T^2 C_{\text{bath}}} - \frac{\kappa_3 (\Delta Q)^3}{6 N^2 \sigma^6} + \mathcal{O}\left( \frac{1}{N^3} \right) \tag{6.4}$$

> **Zero-Calculus interpretation**: The leading term $-\beta \Delta Q$ is the discrete state-count ratio $\ln \mathcal{R}_B(E_B, \Delta Q) = \ln[\Omega_B(E_B - \Delta Q)/\Omega_B(E_B)]$ evaluated at the thermodynamic limit. The $1/N$ correction captures the finite-size deviation of $\ln \mathcal{R}_B$ from the linear chord slope $\beta_\Delta \equiv -\frac{1}{\Delta Q} \ln \mathcal{R}_B$. Together, they express the exact discrete identity without invoking a continuous derivative $\partial S/\partial E$.

### 6.5 The $1/N$ Backaction as Discrete Curvature of the Submodular Base Polyhedron
The leading finite-size correction $-\frac{(\Delta Q)^2}{2N\sigma^2}$ in equation (6.3) has a precise geometric interpretation in terms of discrete convex analysis (Module 05, §2):

1. **The bath entropy $S_B(E_B) = \ln \Omega_B(E_B)$ is a submodular (concave) function** on the energy lattice. In the Zero-Calculus framework, this concavity is not assumed via a continuous second derivative $\partial^2 S/\partial E^2 < 0$, but is a structural property of the polymatroid base polyhedron $B(S_B)$.

2. **The variance $\sigma^2$ measures the "width" of $B(S_B)$**: the base polyhedron of a submodular function has diameter proportional to the variance of the associated distribution. A large $\sigma^2$ means the polyhedron is wide (the bath can absorb energy flexibly); a small $\sigma^2$ means it is narrow (the bath is nearly rigid).

3. **The $1/N$ penalty is the discrete curvature**: In continuous convex analysis, the Hessian $\partial^2 S/\partial E^2 = -1/(N\sigma^2)$ measures curvature. In discrete convex analysis, this role is played by the **steepest descent curvature of the Lovász extension** $\hat{S}_B$ at the operating point $E_B$:
   $$-\frac{(\Delta Q)^2}{2N\sigma^2} = -\frac{1}{2} \cdot \frac{(\Delta Q)^2}{V_N} = \text{(Lovász extension curvature penalty)}$$
   This is a second-order term in the Lovász extension's piecewise-linear approximation, arising because the bath's submodular marginal returns diminish as it absorbs energy away from its modal configuration.

4. **Stein's identity as an adjoint operator on the polymatroid**: The generalized Stein identity (2.1) can be viewed as the adjoint of the divided difference operator acting on the facets of $B(S_B)$. The Stein weights $w_{\mathcal{X}}(x_j)$ are the facet widths of the base polyhedron, and their sum equaling $\sigma^2$ (Theorem 3.1) is equivalent to the statement that the total facet measure equals the polymatroid rank.

### 6.6 Connes-Kreimer Hopf Algebra Interpretation of Cumulant Corrections
From the perspective of the Connes-Kreimer Hopf algebra $\mathcal{H}_{\text{CK}}$ developed in Module 05:
1. **Cumulants as Infinitesimal Characters**:
   The parameters $\sigma^2$ and $\kappa_3$ that appear in the Stein difference equation (5.2) are the values of the **infinitesimal character $\alpha \equiv \ln_\star(\phi) \in \mathfrak{g}$** evaluated on connected 1PI cluster graphs:
   $$\sigma^2 = \alpha(\Gamma_2), \quad \kappa_3 = \alpha(\Gamma_3)$$
   Because $\alpha$ vanishes on all non-trivial products ($\alpha(\Gamma_1 \Gamma_2) = 0$), the coefficients in the LDB expansion are purely connected cluster correlations, free from disconnected vacuum bubble redundancies.
2. **Algebraic Closure via Convolution Exponential $\exp_\star$**:
   The transition from the discrete product of probability ratios in (6.2) to the exponential form is the evaluation of the **convolution exponential $\exp_\star: \mathfrak{g} \to G$**:
   $$\phi = \exp_\star(\alpha) = \epsilon + \alpha + \frac{1}{2!} \alpha \star \alpha + \frac{1}{3!} \alpha \star \alpha \star \alpha + \dots$$
   On any finite reservoir of size $N$, this expansion is strictly nilpotent beyond degree $N$, ensuring that higher-order residual terms $\mathcal{O}(1/N^3)$ terminate algebraically without convergence failure.

---

## 7. Extreme Behavior in Negative Temperature Regimes ($u \to E_{\max}$)

In bounded discrete spectra (e.g., spin systems with upper bound $E_{\max}$), population inversion can drive the system into the **negative inverse temperature regime** ($\beta < 0$):
$$\beta(u) = -\frac{1}{\epsilon_0} \ln \left( \frac{u}{E_{\max} - u} \right) < 0 \quad (\text{when } u > E_{\max}/2)$$

As the energy density saturates toward the ceiling $u \to E_{\max}$:
1. **Variance Freezes to Zero**:
   $$\sigma^2 \propto u(E_{\max} - u) \longrightarrow 0$$
   Every degree of freedom is locked into the maximal energy level $x_M$.
2. **Divergence of the Backaction Penalty**:
   Since $\sigma^2$ appears in the denominator, the $1/N$ correction term diverges to negative infinity:
   $$-\frac{(\Delta Q)^2}{2 N \sigma^2} \longrightarrow -\infty \quad (\text{for any } \Delta Q > 0)$$

**Physical Conclusion**: When a finite reservoir is already energy-saturated, any attempt by the system to inject additional heat $\Delta Q > 0$ produces an infinite thermodynamic penalty. The jump transition is suppressed to zero probability, demonstrating that the $1/N$ backaction term enforces energy boundaries without ad-hoc cutoffs.

---

## 8. Isomorphism with Polyanskiy-Poor-Verdú (PPV) Information Theory

The modified LDB expansion is structurally isomorphic to non-asymptotic channel coding theory ([Polyanskiy, Poor, Verdú 2010](https://ieeexplore.ieee.org/document/5452208)):

| Concept | PPV Information Theory (Blocklength $n$) | Zero-Calculus Thermodynamics (Bath Size $N$) | Connes-Kreimer Lie Algebra $\mathfrak{g}$ |
| :--- | :--- | :--- | :--- |
| **Leading Asymptotic Rate** | Channel Capacity $C = \max I(X; Y)$ | Standard LDB Rate $-\beta \Delta Q$ | 1-vertex evaluation $\alpha(\Gamma_1)$ |
| **First-Order Dispersion** | Channel Dispersion: $-\sqrt{\frac{V_{\text{disp}}}{n}} Q^{-1}(\epsilon)$ | Heat Capacity Backaction: $-\frac{(\Delta Q)^2}{2 N \sigma^2}$ | 2-vertex evaluation $\alpha(\Gamma_2) = \sigma^2$ |
| **Second-Order Skewness** | Third Cumulant Correction: $+\frac{\kappa_3}{6 V_{\text{disp}}^{3/2} n}$ | Non-linear Backaction: $-\frac{\kappa_3 (\Delta Q)^3}{6 N^2 \sigma^6}$ | 3-vertex evaluation $\alpha(\Gamma_3) = \kappa_3$ |
| **Underlying Mathematics** | Berry-Esseen / Edgeworth expansion | Stein's discrete identity & adjoint differences | Convolution exponential $\exp_\star(\alpha)$ |

Both fields describe the identical universal physics: **finite-sample concentration penalties on high-dimensional product measures**.

---
*Previous Module*: [`06_discrete_trajectory_thermodynamics_and_fluctuation_theorems.md`](file:///Users/naoaki/Work/math_phys_01/06_discrete_trajectory_thermodynamics_and_fluctuation_theorems.md)  
*Next Module*: [`08_phase_transitions_and_critical_scaling_breakdown.md`](file:///Users/naoaki/Work/math_phys_01/08_phase_transitions_and_critical_scaling_breakdown.md)
