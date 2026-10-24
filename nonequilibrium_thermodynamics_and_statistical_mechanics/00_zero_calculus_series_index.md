# Zero-Calculus Stochastic Thermodynamics: Master Series Index

This research repository formulates non-equilibrium stochastic thermodynamics and statistical mechanics from the ground up without relying on continuous real-variable calculus (continuous time derivatives, line integrals, continuous Taylor expansions, Dirac deltas, or saddle-point complex integrals). 

Instead of adopting the unexamined conventional postulate of linear extensivity ($E(A \cup B) = E(A) + E(B)$), the framework establishes an exact algebraic, combinatorial, and discrete measure-theoretic foundation anchored on **Submodularity (Discrete Concavity / Diminishing Returns)**, **Discrete Convex Analysis (Murota's L-/M-convexity and the Lovász Extension)**, **Kolmogorov discrete probability spaces**, the **Connes-Kreimer Hopf algebra of graphs ($\mathcal{H}_{\text{CK}}$)**, algebraic pointing operators, Stein's discrete identity, and non-asymptotic concentration inequalities.

---

## The 5-Layer Unified Architecture

The entire framework is organized into five vertical layers, establishing an exact bridge from microscopic combinatorial states to macroscopic physical observables:

```
[ Layer 4: Non-Asymptotic Physical Bounds ]  (Merhav-Kafri, Boucheron Self-Bounding, PPV Dispersion)
                    ▲
[ Layer 3: Dynamics, Energetics & Search ]   (Discrete LDB, Multi-Reservoirs, Annealing Sorting Cycle, Spectral Gap)
                    ▲
[ Layer 2: Algebraic Engine & Renorm ]       (Connes-Kreimer Hopf Algebra, Characters, Nilpotent Cumulants)
                    ▲
[ Layer 1: The Micro-to-Macro Bridge ]       (Partial Exchangeability / de Finetti, Principal Partition, Sufficient Stats)
                    ▲
[ Layer 0: Foundational Primitive ]          (Submodular Set Functions on Posets, Discrete Convexity / Lovász Extension)
```

---

## Complete Series Index

### Part I: Historical Foundations & Classical Formulation
- **[`01_jarzynski_sagawa_ueda_history.md`](file:///Users/naoaki/Work/math_phys_01/01_jarzynski_sagawa_ueda_history.md)**  
  *Historical Overview*: Maxwell's demon, Szilard engine, Landauer's principle, Jarzynski equality, Crooks fluctuation theorem, Sagawa-Ueda relations, and thermodynamic uncertainty relations (TUR).
- **[`02_szilard_engine_discrete_thermodynamics.md`](file:///Users/naoaki/Work/math_phys_01/02_szilard_engine_discrete_thermodynamics.md)**  
  *Szilard Engine & Discrete States*: $1/N$ and asymmetric partitioning, memory erasure costs, discrete state spaces, and Sekimoto energetics.
- **[`03_classical_information_thermodynamics_discrete.md`](file:///Users/naoaki/Work/math_phys_01/03_classical_information_thermodynamics_discrete.md)**  
  *Discrete Jump Processes*: Markov jump processes, trajectory energetics, entropy production, event-driven formulation, and classical vs. quantum distinctions.
- **[`04_local_detailed_balance_derivation.md`](file:///Users/naoaki/Work/math_phys_01/04_local_detailed_balance_derivation.md)**  
  *Detailed Balance (DB) vs. Local Detailed Balance (LDB)*: Conceptual hierarchy, conditions for global DB (vanishing net probability flux $J=0$, zero entropy production $\dot{S}_{\text{tot}}=0$, Kolmogorov cycle criterion) vs. non-equilibrium LDB (constrained transition ratios $e^{-\beta \Delta Q}$), event-driven derivation from microscopic reversibility, large-deviation limits, and five physical breakdown mechanisms (magnetic fields, active matter, strong coupling, non-Markovian memory, chiral boundaries).

---

### Part II: The Zero-Calculus Framework (Brushed-Up, Corrected & Reinforced Modules)
- **[`05_zero_calculus_roadmap_and_foundations.md`](file:///Users/naoaki/Work/math_phys_01/05_zero_calculus_roadmap_and_foundations.md)**  
  *Foundational Paradigm, Submodularity & Hopf Algebra*: Epistemological critique of continuum assumptions and linear extensivity, **Submodularity and Discrete Convex Analysis (Murota's L-/M-convexity, Lovász extension, and Polymatroid Base Polyhedra)** as Axiom 0, extended combinatorial taxonomy (**supermodular cooperativity, Difference-of-Submodular (DS) free energy landscapes, bisubmodular spin systems, and poset-constrained jamming**), **variational infimum Legendre-Fenchel transformations of thermodynamic potentials ($U \to F, H, G, \Phi$)**, pure discrete temperature eliminating continuous $\beta$ via state-count ratios $\mathcal{R}_B$ and formal partition polynomials $Z(q) \in \mathbb{Z}[q]$, the **Connes-Kreimer Hopf algebra ($\mathcal{H}_{\text{CK}}$)**, the Lie group of characters $G$ (partition functions/moments) and Lie algebra of infinitesimal characters $\mathfrak{g}$ (free energies/cumulants), the purely algebraic convolution exponential $\exp_\star$ and logarithm $\ln_\star$, finite graph nilpotency eliminating convergence issues, parametric derivatives as algebraic pointing/marking operators ($\Theta = x \frac{d}{dx}$), and discrete sample spaces.
- **[`06_discrete_trajectory_thermodynamics_and_fluctuation_theorems.md`](file:///Users/naoaki/Work/math_phys_01/06_discrete_trajectory_thermodynamics_and_fluctuation_theorems.md)**  
  *Trajectory Thermodynamics & Exact Fluctuation Theorems*: Measure-theoretic formulation on Skorokhod jump spaces, two-step protocol for exact separation of mechanical work $W_k$ and dissipative heat $Q_k$, trajectory entropy production as Radon-Nikodym derivative, exact algebraic cancellation of the Integral Fluctuation Theorem (IFT) and Jarzynski equality, Second Law as relative entropy $D_{\text{KL}}(P \parallel \tilde{P}) \ge 0$, and partial exchangeability (Diaconis-Freedman) as the mathematical genesis of Markovianity.
- **[`07_stein_discrete_ldb_and_finite_size_corrections.md`](file:///Users/naoaki/Work/math_phys_01/07_stein_discrete_ldb_and_finite_size_corrections.md)**  
  *Rigorous Discrete LDB & Finite-Size Backaction*: Generalized Stein identity on bounded discrete spectra, telescoping sums and the weight-variance theorem ($\sum w_{\mathcal{X}} = \sigma^2$), exact adjoint difference equation on probability mass functions with sign duality resolved, systematic recursive perturbation yielding $1/N$ (Gaussian/heat capacity) and $1/N^2$ (skewness) backaction corrections, **Connes-Kreimer cumulant interpretation**, extreme behavior in negative temperature regimes, and exact isomorphism with Polyanskiy-Poor-Verdú (PPV) finite-blocklength channel dispersion theory.
- **[`08_phase_transitions_and_critical_scaling_breakdown.md`](file:///Users/naoaki/Work/math_phys_01/08_phase_transitions_and_critical_scaling_breakdown.md)**  
  *Phase Transitions & Scaling Regimes*: Discrete Ehrenfest classification, continuous/second-order phase transitions, order parameters, spontaneous symmetry breaking, Connes-Kreimer character bifurcation and cumulant divergence ($\sigma^2 \to \infty$), normal bath central-limit scaling ($\mathcal{O}(1/N)$) vs. critical breakdown at $T = T_c$ (diverging specific heat, collapse of naive Gaussian penalty, explosion of higher cumulants, anomalous non-Gaussian $\mathcal{O}(N^{-2/3})$ scaling), and first-order transitions via mixture measures and Maxwell convex hulls.
- **[`09_non_asymptotic_thermodynamic_inequalities.md`](file:///Users/naoaki/Work/math_phys_01/09_non_asymptotic_thermodynamic_inequalities.md)**  
  *Non-Asymptotic Bounds*: Finite-time and finite-size thermodynamic constraints without infinite limits: Merhav-Kafri exponential bound on Second-Law violations ($P(\Delta s_{\text{tot}} \le -\eta) \le e^{-\eta}$), Hoeffding-Jarzynski upper bound on dissipative work, Azuma-Hoeffding martingale trajectory concentration, and systemic multi-channel failure risk via the union bound.
- **[`10_zero_calculus_master_dictionary_and_correspondence.md`](file:///Users/naoaki/Work/math_phys_01/10_zero_calculus_master_dictionary_and_correspondence.md)**  
  *Master Conversion Dictionary*: Exhaustive 1-to-1 correspondence dictionary translating conventional calculus-based statistical mechanics (differential equations, path integrals, continuous Legendre transforms) into the Zero-Calculus algebraic/combinatorial framework, with dedicated correspondence maps for submodular/discrete convex analysis and extended set-function taxonomies (supermodular, DS landscapes, bisubmodular, poset constraints), and deep mathematical insights on PPV theory, algebraic renormalization, and Connes-Kreimer Hopf algebra.
