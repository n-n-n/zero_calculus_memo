# Zero-Calculus Thermodynamics: Grand Architecture and Layer Map

**Location:** Repository root overview document.

---

## 1. The Five-Layer Architecture

Reconstructing non-equilibrium statistical mechanics without continuous calculus produces five interlocking conceptual layers. Every module in this series, and every reference text in the workspace, belongs to exactly one layer.

```
┌─────────────────────────────────────────────────────────────────────────────┐
│  Layer 4: Non-Asymptotic Physical Bounds                                    │
│  Merhav-Kafri, Boucheron Self-Bounding, PPV Dispersion                      │
│  Module 09                                                                  │
├─────────────────────────────────────────────────────────────────────────────┤
│  Layer 3: Dynamics, Energetics & Search                                     │
│  3A  Non-Equilibrium Energetics: LDB, Stein, Multi-Reservoirs               │
│      Modules 04, 06, 07, 13 (Secs. 2–3)                                    │
│  3B  Relaxation, Search & Sorting: Annealing, Merge Sort, Spectral Gap      │
│      Modules 11, 13 (Secs. 4–7)                                            │
│  3C  Critical Breakdown: Phase Transitions, Mixture Measures                │
│      Module 08                                                              │
├─────────────────────────────────────────────────────────────────────────────┤
│  Layer 2: Algebraic Engine & Renormalization                                │
│  Connes-Kreimer Hopf Algebra, Characters, Nilpotent Cumulants               │
│  Modules 05, 10                                                             │
├─────────────────────────────────────────────────────────────────────────────┤
│  Layer 1: The Micro-to-Macro Bridge                                         │
│  Partial Exchangeability / de Finetti, Principal Partition, Sufficient Stats │
│  Modules 01, 02, 03, 12                                                     │
├─────────────────────────────────────────────────────────────────────────────┤
│  Layer 0: Foundational Primitive                                            │
│  Submodular / Supermodular Set Functions, Polymatroids, Lovász Extension    │
│  DS Landscapes, Bisubmodularity, Poset KCM                                  │
│  Module 05 (Secs. 2.1–2.5)                                                  │
└─────────────────────────────────────────────────────────────────────────────┘
```

**Read bottom-up**: every upper layer presupposes the algebraic vocabulary of the layers below it. No layer invokes continuous derivatives, integrals, or the thermodynamic limit $N \to \infty$ as a primitive operation.

---

## 2. Module Index

| # | Title | Layer | Key Concepts |
|:--|:------|:-----:|:-------------|
| [00](file:///Users/naoaki/Work/math_phys_01/zero_calculus_memo/nonequilibrium_thermodynamics_and_statistical_mechanics/00_zero_calculus_series_index.md) | Series Index & Roadmap | — | Navigation, abstract summaries |
| [01](file:///Users/naoaki/Work/math_phys_01/zero_calculus_memo/nonequilibrium_thermodynamics_and_statistical_mechanics/01_jarzynski_sagawa_ueda_history.md) | Jarzynski / Sagawa-Ueda History | 1 | Historical context, information-work duality |
| [02](file:///Users/naoaki/Work/math_phys_01/zero_calculus_memo/nonequilibrium_thermodynamics_and_statistical_mechanics/02_szilard_engine_discrete_thermodynamics.md) | Szilard Engine & Discrete Thermodynamics | 1 | Landauer cost, bit erasure, sorting cost |
| [03](file:///Users/naoaki/Work/math_phys_01/zero_calculus_memo/nonequilibrium_thermodynamics_and_statistical_mechanics/03_classical_information_thermodynamics_discrete.md) | Classical Information Thermodynamics | 1 | Mutual information, feedback control |
| [04](file:///Users/naoaki/Work/math_phys_01/zero_calculus_memo/nonequilibrium_thermodynamics_and_statistical_mechanics/04_local_detailed_balance_derivation.md) | Local Detailed Balance Derivation | 3A | LDB from microstate counting, $\Omega_B$ ratio |
| [05](file:///Users/naoaki/Work/math_phys_01/zero_calculus_memo/nonequilibrium_thermodynamics_and_statistical_mechanics/05_zero_calculus_roadmap_and_foundations.md) | Zero-Calculus Roadmap & Foundations | 0, 2 | Submodularity, supermodularity, Hopf algebra, Legendre-Fenchel |
| [06](file:///Users/naoaki/Work/math_phys_01/zero_calculus_memo/nonequilibrium_thermodynamics_and_statistical_mechanics/06_discrete_trajectory_thermodynamics_and_fluctuation_theorems.md) | Discrete Trajectory Thermodynamics | 3A | Two-step protocol, Jarzynski/Crooks, IFT |
| [07](file:///Users/naoaki/Work/math_phys_01/zero_calculus_memo/nonequilibrium_thermodynamics_and_statistical_mechanics/07_stein_discrete_ldb_and_finite_size_corrections.md) | Stein Discrete LDB & Finite-Size Corrections | 3A | $1/N$ backaction, cumulant expansion |
| [08](file:///Users/naoaki/Work/math_phys_01/zero_calculus_memo/nonequilibrium_thermodynamics_and_statistical_mechanics/08_phase_transitions_and_critical_scaling_breakdown.md) | Phase Transitions & Critical Scaling | 3C | Gap shrinkage, $1/N$ curvature, mixture measures |
| [09](file:///Users/naoaki/Work/math_phys_01/zero_calculus_memo/nonequilibrium_thermodynamics_and_statistical_mechanics/09_non_asymptotic_thermodynamic_inequalities.md) | Non-Asymptotic Thermodynamic Inequalities | 4 | Self-bounding concentration, Merhav-Kafri, PPV |
| [10](file:///Users/naoaki/Work/math_phys_01/zero_calculus_memo/nonequilibrium_thermodynamics_and_statistical_mechanics/10_zero_calculus_master_dictionary_and_correspondence.md) | Master Dictionary & Correspondence | 2 | Continuous ↔ discrete mapping table |
| [11](file:///Users/naoaki/Work/math_phys_01/zero_calculus_memo/nonequilibrium_thermodynamics_and_statistical_mechanics/11_discrete_spectral_dynamics_and_master_operators.md) | Discrete Spectral Dynamics & Master Operators | 3B | Bi-orthogonal eigensystem, spectral gap, NESS |
| [12](file:///Users/naoaki/Work/math_phys_01/zero_calculus_memo/nonequilibrium_thermodynamics_and_statistical_mechanics/12_exchangeability_de_finetti_and_coarse_graining.md) | Exchangeability, de Finetti & Coarse-Graining | 1 | Partial exchangeability, Stein identity, Whittle, IFT proof |
| [13](file:///Users/naoaki/Work/math_phys_01/zero_calculus_memo/nonequilibrium_thermodynamics_and_statistical_mechanics/13_multi_reservoir_cycles_and_annealing_search.md) | Multi-Reservoir Cycles & Annealing Search | 3A, 3B | Exchange FT, annealing refrigerator, sorting network |

---

## 3. Core Principles (Invariants Across All Modules)

1. **Discrete time**: $t \in \mathbb{Z}_{\ge 0}$. No $dt$, no Itô/Stratonovich ambiguity.
2. **Finite state space**: $\mathcal{X} = \{1, \dots, N_X\}$, $|\mathcal{X}| < \infty$.
3. **No continuous $\beta$**: Temperature enters as the microstate-count ratio $\mathcal{R}_B(E_B, \Delta Q) \equiv \Omega_B(E_B - \Delta Q) / \Omega_B(E_B)$ or as the formal indeterminate $q = e^{-\beta}$ in the polynomial ring $\mathbb{Z}[q]$.
4. **Potentials via infimum, not derivatives**: $F(T, \cdot) = \inf_S [U(S, \cdot) - TS]$ (Legendre-Fenchel), not $F = U - TS$ with $\partial F/\partial T = -S$.
5. **Nilpotent algebra**: On any finite system, Hopf algebra augmentation ideals are nilpotent—cumulant expansions terminate exactly at finite depth without convergence issues.

---

## 4. Cross-Cutting Themes

### 4.1 Submodularity as the Physical Tractability Boundary
- Submodular $E(S)$: polynomial-time ground state (SFM), greedy sorting, funnel landscape.
- Supermodular $E(S)$: cooperative assembly, nucleation barriers, easy maximization / NP-hard minimization.
- Difference-of-Submodular (DS): general landscapes as $E = f - g$; free energy $\mathcal{F}[\rho] = \langle f \rangle - T \langle g \rangle$ bridges submodular energy and supermodular entropy.

### 4.2 The Spectral Gap as a Universal Diagnostic
- $\gamma > 0$ uniformly: rapid mixing, ergodic, single-phase (Module 11).
- $\gamma \sim e^{-cN}$: first-order transition, metastability (Module 08).
- $\gamma \sim N^{-z}$: second-order criticality, power-law relaxation (Module 08).
- Gap shrinkage under finite-bath backaction: Stein corrections modify the effective gap at mesoscopic scales (Module 07).

### 4.3 The Two Micro-to-Macro Mechanisms
1. **Exchangeability of states** (de Finetti / Diaconis-Freedman): derives mixture representation, modified LDB cumulants, phase transitions (Module 12).
2. **Submodular Principal Partition** (Fujishige): derives canonical hierarchical clustering of degrees of freedom, the greedy permutation, and the natural coarse-graining scale (Module 05).

### 4.4 Algorithmic–Thermodynamic Duality

| Thermodynamics | Algorithm | Module |
|:---|:---|:---|
| Thermal relaxation | Ground-state search | 13 §5 |
| Annealing cycle | Information refrigerator | 13 §4 |
| Domain coarsening | Merge Sort recursion | 13 §6 |
| Parallel tempering | Odd-Even sorting network | 13 §7 |
| Landauer cost $Nk_BT\ln 2$ | Sorting lower bound $N\log N$ | 13 §6.5 |
| Spectral gap | Mixing time / convergence rate | 11 §5 |

---

## 5. Literature Context

The Zero-Calculus framework draws on and synthesizes five research streams:

| Stream | Key Authors | Zero-Calculus Integration |
|:-------|:-----------|:--------------------------|
| Combinatorial Hopf Algebras | Connes-Kreimer, Ebrahimi-Fard, Patras, Brouder | Partition function / cumulant duality via $\exp_\star / \ln_\star$ (Module 05) |
| Quantum Resource Theories & Non-Asymptotic Thermodynamics | Brandão-Plenio, Horodecki et al., Rényi second laws | Finite-sample second law inequalities (Module 09) |
| Stein's Method & Malliavin Calculus | Nourdin-Peccati, Chatterjee-Shao | Discrete Stein identity → $1/N$ LDB backaction (Module 07) |
| Finite-Blocklength Information Theory | Polyanskiy-Poor-Verdú, Tomamichel | PPV dispersion ↔ thermodynamic work fluctuations (Module 09, 10) |
| Discrete-Event Stochastic Energetics | Sagawa-Ueda, Esposito, Van den Broeck, Seifert | Two-step protocol, trajectory FTs, LDB (Modules 01–04, 06) |

**What is unique to this synthesis**: the systematic elimination of all continuous primitives ($dt$, $\partial/\partial x$, $\int dx$, $\beta \in \mathbb{R}$) while retaining exact correspondence to every standard result—achieved by simultaneously leveraging all five streams within a single algebraic framework.

---

## 6. Provenance of External Reference Texts

The non-module reference texts in the workspace (`cli_comm/`, `gemini_web/`, `tmp/`) served as research notes and working drafts during the development of Modules 00–13. The table below maps each reference to its canonical module.

| Reference Text | Synthesized Into | Status |
|:---------------|:-----------------|:-------|
| `cli_comm/submodularity_foundations_in_zero_calculus.md` | Module 05 §2.1–2.4 | Fully integrated |
| `cli_comm/supermodularity_and_extended_set_functions.md` | Module 05 §2.5, Module 10 §4.6 | Fully integrated |
| `cli_comm/discrete_temperature_and_eliminating_beta.md` | Module 05 §2.6, Module 10 §4.7 | Fully integrated |
| `cli_comm/brush_up_plan_submodularity_and_foundations.md` | Modules 05–10 (brush-up pass) | Plan document; executed |
| `cli_comm/zero_calculus_unified_architecture_and_roadmap.md` | This document (ARCHITECTURE.md) | Fully integrated |
| `cli_comm/zero_calculus_evaluation_and_literature_survey.md` | Section 5 above | Core arguments integrated |
| `cli_comm/annealing_as_multi_reservoir_heat_cycle.md` | Module 13 §4, §7 | Fully integrated |
| `cli_comm/physical_relaxation_as_submodular_search.md` | Module 13 §5 | Fully integrated |
| `cli_comm/hierarchical_relaxation_and_divide_conquer_sorting.md` | Module 13 §6 | Fully integrated |
| `cli_comm/difference_between_db_and_ldb.md` | Module 04 (context) | Background; not duplicated |
| `cli_comm/second_order_phase_transition_update.md` | Module 08 | Fully integrated |
| `gemini_web/entropy-production-partial-exchangeability.md` | Module 12 §6–8 | Fully integrated |
| `gemini_web/ldb-stein-discrete-derivation-v6.md` | Module 07 | Superseded by module text |
| `gemini_web/sagawa-3.1-discrete-reconstruction-v3.md` | Module 04 | Superseded by module text |
| `gemini_web/thermodynamics-non-asymptotic-inequalities.md` | Module 09 | Fully integrated |
| `gemini_web/phase-transitions-1overN-scaling.md` | Module 08 | Fully integrated |
| `gemini_web/thermodynamics-zero-calculus-mapping-v3.md` | Module 10 | Fully integrated |
| `gemini_web/zero-calculus-stochastic-thermodynamics-roadmap.md` | Module 05 | Fully integrated |
| `gemini_web/fluctuation_theorem_reconstruction.md` | Module 06 | Fully integrated |
| `tmp/spectral-dynamics-summary-v3.md` | Module 11 | Fully integrated |
| `tmp/discrete-master-equation-spectral-gap.md` | Module 11 §5 | Fully integrated |
| `tmp/spectral-decomposition-ergodicity-phase-transitions.md` | Modules 08, 11 | Fully integrated |
| `tmp/Research_report_Exchangeability_and_de_Finetti_Theorem_in_Di.md` | Module 12 §2–5 | Fully integrated |
| `tmp/exchangeable-ldb-stein-derivation.md` | Module 12 §3–5 | Fully integrated |
| `tmp/multi-reservoir-thermodynamics.md` | Module 13 §2–3 | Fully integrated |
| `tmp/spectral-log-ratio-cgf-1overN-gap-shrinkage.md` | Modules 07, 08 | Fully integrated |
| `tmp/statistical_mechanics_discrete_ch3.md` | Module 05 (context) | Background; not duplicated |
| `tmp/protocol-hopf-scattering-entropy.md` | Module 05 §1.3 | Fully integrated |
| `tmp/summary-reservoir-ldb-v2.md` | Module 04 (context) | Background; superseded |
| `tmp/ldb-*`, `tmp/sagawa-*`, `tmp/old/*` | Modules 04, 07 | Earlier drafts; fully superseded |
