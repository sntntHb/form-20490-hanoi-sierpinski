# FORM-20490: Hanoi & Sierpiński Graphs in Pure Lean 4.36.0

[![Verify Lean 4 Proof & Adversarial Traces](https://github.com/sntntHb/form-20490-hanoi-sierpinski/actions/workflows/verify.yml/badge.svg)](https://github.com/sntntHb/form-20490-hanoi-sierpinski/actions/workflows/verify.yml)
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25014074.svg)](https://doi.org/10.5281/zenodo.25014074)

Self-contained **pure core Lean 4.36.0** formalization ([`Proof.lean`](Proof.lean), **49,363 lines**, **zero external imports**, **zero `sorry` / `admit` / `axiom` / `native_decide`**, **7,758 environment declarations (`2,574` non-internal)** verified using only `[propext, Classical.choice, Quot.sound]`) together with a 36-criterion adversarial trace verifier ([`verify_adversarial_traces.py`](verify_adversarial_traces.py)) addressing open problems from:

> Andreas M. Hinz, *"Open Problems for Hanoi and Sierpiński Graphs"*, *Electronic Notes in Discrete Mathematics* **63** (2017), 23–31. `doi:10.1016/j.endm.2017.10.058`

Submitted to Unsolved Science (`FORM-20490`) via [PR #3293](https://github.com/Okidoki9903/unsolved-science/pull/3293).

## Main Formalized Theorems

1. **Exact 1-Perfect Code Classification** (`exists_perfectCode_hanoi_iff`, `exists_perfectCode_sierpinski`, `perfectCode_dichotomy_hanoi_vs_sierpinski`):
   - For all $1 \le p, 1 \le n$, the Hanoi graph $H_p^n$ admits a 1-perfect code iff $p \le 3 \lor n \le 2$ (including a uniform impossibility proof `no_perfectCode_hanoi_of_ge_four_ge_three` for all $p \ge 4, n \ge 3$).
   - Every Sierpiński graph $S_p^n$ ($1 \le p, 1 \le n$) admits a 1-perfect code via the explicit block-parsing automaton `sierCode`.
2. **Strict Sphere-Packing Bound** (`hanoi_strict_sphere_packing`):
   - For all $4 \le p, 3 \le n$, any dominating list $L$ of $H_p^n$ satisfies $p^n + 1 \le |L| \cdot (1 + p(p - 1) / 2)$.
3. **Exact Domination Numbers & $\gamma(H_4^3) = 13$**:
   - `domination_sierpinski_exact`: $\gamma(S_p^n) = \lfloor (p^n + p)/(p + 1) \rfloor$ for all $1 \le p, 1 \le n$.
   - `domination_H1_exact` ($\gamma(H_p^1) = 1$), `domination_Hp1_exact` ($\gamma(H_1^n) = 1$), `domination_H2_exact` ($\gamma(H_p^2) = p$), `domination_Hp2_exact` ($\gamma(H_2^n) = 2^{n-1}$), `domination_Hp3_exact` ($\gamma(H_3^n) = \lfloor (3^n + 3)/4 \rfloor$).
   - **`domination_H43_exact`**: Exact proof of **$\gamma(H_4^3) = 13$** combining the symmetry + layer-conservation lower bound `H43_dom_lower_bound` with the kernel-checked `WTree` dominating-set witness `witL_4_3`.
4. **Complete $(p, n)$ Domination Trichotomy** (`domination_hanoi_vs_sierpinski_complete`):
   - Across ALL $1 \le p, 1 \le n$:
     - $\gamma(H_p^n) > \gamma(S_p^n)$ (`HasDomGt p n`) for $p = 2, n \ge 3$ (`domination_p2_hanoi_gt_sierpinski`);
     - $\gamma(H_p^n) = \gamma(S_p^n)$ (`HasDomEq p n`) for $p \in \{1, 3\} \lor n \in \{1, 2\} \lor (p = 4 \land n = 3)$;
     - $\gamma(H_p^n) < \gamma(S_p^n)$ (`HasDomLt p n`) for $(p = 4 \land n \ge 4) \lor (p \ge 5 \land n \ge 3)$ (`domination_strict_separation_p4_ge_four`, `domination_strict_separation_all_p_ge_five`), combining kernel-checked `WTree` witnesses (`(4,4): 49`, `(5,3): 20`, `(6,3): 28`, `(7,3): 36`, `(9,3): 62`, `(11,3): 92`) with explicit two-block constructions for $p \in \{8, 10\}$ and all $p \ge 12$.
5. **Exact Chromatic Numbers** (`chromatic_hanoi_exact`, `chromatic_sierpinski_exact`):
   - $\chi(H_p^n) = \chi(S_p^n) = p$ for all $1 \le p, 1 \le n$.
6. **Exact Sierpiński Extreme Distances, Diameter & Metric Dimension (`sierpinski_ext_dist_exact`, `sierpinski_diameter_exact`, `sierpinski_metric_dim_exact`)**:
   - $d_{S_p^n}(v, \mathrm{ext}_a) = \sum_{v_i \neq a} 2^i$, $\mathrm{diam}(S_p^n) = 2^n - 1$ for $p \ge 2, n \ge 1$, and exact metric dimension $\dim(S_p^n) = p - 1$ for all $p \ge 2, n \ge 1$.
7. **Exact Graph Isomorphism $S_3^n \cong H_3^n$, Diameter & Metric Dimension (`hanoi3_iso_sierpinski3`, `hanoi3_diameter_exact`, `hanoi3_metric_dim_exact`)**:
   - Self-inverse isomorphism `sierToHanoi3 : S_3^n -> H_3^n` yielding $\mathrm{diam}(H_3^n) = 2^n - 1$ ($n \ge 1$) and $\dim(H_3^n) = 2$ ($n \ge 1$).
8. **Complete 4-Peg Frame–Stewart Optimality (All $n \ge 1$), General $p \ge 3$ ($n \le p(p-1)/2$), & Super-Linear Hierarchy**:
   - **Complete 4-Peg Frame–Stewart Conjecture (`v5.0.0`, Section 1.21)**: Complete machine-checked formalization of Thierry Bousch's (2014) potential-function proof (`psi`, `phi4`, `hanoi4_walk_ge_psi`, Theorem 2.9), proving **`frameStewart_4_eq_phi4`** (`frameStewart 4 n = phi4 n`), **`hanoi_4_ext_dist_exact`** ($\mathrm{HasDist}(\mathrm{ext}_a, \mathrm{ext}_b, \Phi_4(n))$ in $H_4^n$), and **`hanoi_4_frame_stewart_optimal`** ($d_{H_4^n}(\mathrm{ext}_a, \mathrm{ext}_b) = \mathrm{frameStewart}(4, n)$) for **ALL $n \ge 1$**.
   - Constructive `AllowedWalk`-certified Frame–Stewart recursion upper bound `hanoi_frame_stewart_upper` plus `WalkData` disc-move splitting and peg-stack lower bound `hanoi_ext_dist_lower_ge_p` ($4n - 2p + 1 \le d$), proving exact extreme-vertex optimality `hanoi_ext_dist_exact_lt_p` ($2n - 1$ for $1 \le n < p$), `hanoi_ext_dist_exact_quadratic` ($4n - 2p + 1$ for $p \le n \le p(p-1)/2$), and `hanoi_frame_stewart_optimal_le_choose2` ($d_{H_p^n}(\mathrm{ext}_a, \mathrm{ext}_b) = \Phi(p, n)$ across the full linear + quadratic regimes $1 \le n \le p(p-1)/2$).
   - **Arbitrary-depth super-linear lower-bound hierarchy (`hanoi_ext_dist_lower_iterated`, `v4.0.0`)**: For ALL $p \ge 3$, $n \ge 1$, and EVERY recursion depth $m \ge 0$, every legal $\mathrm{ext}_a \to \mathrm{ext}_b$ walk of length $k$ satisfies $2^{m+1} n + 1 \le k + 2 \cdot \mathrm{stackConst}(p, m) + 2^{m+1}$, recovering $2n - 1$ at $m = 0$ and $4n - 2p + 1$ at $m = 1$ while achieving arbitrarily steep exponential slopes $2^{m+1}$ beyond every fixed linear slope.
9. **Exact Distances, Diameters, and Metric Dimensions of $H_p^2$, $H_4^3$, General $1 \le n < p$, & Tightened $\gamma(H_5^3) \le 19$**:
   - `hanoi_n2_dist_exact`, `hanoi_n2_diameter_exact` ($\mathrm{diam}(H_p^2) = 3$), and `hanoi_n2_metric_dim_exact` ($\dim(H_p^2) = p - 1$ for ALL $p \ge 3$).
   - **`hanoi_4_3_dist_exact`, `hanoi_4_3_diameter_exact`, and `hanoi_4_3_metric_dim_exact` (`v4.0.0`)**: Resolves the 4-peg 3-disc Hanoi graph $H_4^3$ completely via $S_4$-orbit distance tables and an 84-pair greedy hitting-set certificate: exact all-pairs distance `dist43`, exact diameter $\mathrm{diam}(H_4^3) = 5$, and exact metric dimension **$\dim(H_4^3) = 4$** (resolved by `[(0,0,1), (0,1,0), (1,2,1), (2,3,2)]`, with no 3-vertex resolving set).
   - **`hanoi_diameter_exact_lt_p` (`v7.0.0`, Section 1.23)**: Exact **two-parameter diameter theorem $\mathrm{diam}(H_p^n) = 2n - 1$ for ALL $1 \le n < p$** (constructive pointwise-pigeonhole + walk-lifting induction, with corollaries `hanoi_n3_diameter_exact` for all $p \ge 4$ and `hanoi_n4_diameter_exact` for all $p \ge 5$).
   - **`hanoi_diameter_exact_eq_p` & `hanoi_diameter_exact_le_p` (`v8.0.0`, Section 1.24)**: Exact **diagonal diameter theorem $\mathrm{diam}(H_p^p) = 2p + 1$ for ALL $p \ge 3$**, combining largest-disc freezing, multi-disc subset freezing (`insertFrozen`/`projFrozen`), the **Two-Empty-Peg Stacking Lemma** (`hanoi_stack_rank_le1_two_empty`: placing any rank-$\le 1$ subset $K$ onto an empty peg $e$ using an auxiliary empty peg $c_2$ in $\le 2|K|$ moves), and extremal pigeonhole structure — unifying the ENTIRE sub-diagonal + diagonal triangle $1 \le n \le p$ ($p \ge 3$) with corollaries `hanoi_4_4_diameter_exact` ($\mathrm{diam}(H_4^4) = 9$) and `hanoi_5_5_diameter_exact` ($\mathrm{diam}(H_5^5) = 11$).
   - **`domination_H53_le_19` (`v7.0.0`, Section 1.23)**: Kernel-verified 19-vertex dominating set `witL_5_3_19` tightening the upper bound on $H_5^3$ to $\gamma(H_5^3) \le 19$ (from 20).
10. **Complete Exact Dominator Chromatic Numbers $\chi_d(S_p^n)$ ($p, n \ge 1$), $\chi_d(H_3^n)$ ($n \ge 1$), $\chi_d(H_4^3) = 17$, & Infinite Hanoi Families $\chi_d(H_p^3) = \gamma(H_p^3) + p$**:
    - Universal bounds `dominator_chromatic_sierpinski_bounds` and `dominator_chromatic_hanoi_bounds`, exact $n = 1$ equality `dominator_chromatic_n1_exact`, sharp general lower bounds `dominator_chromatic_sierpinski_sharp_lower` and `dominator_chromatic_hanoi_3_sharp_lower`, plus exact $n = 2$ values `dominator_chromatic_sierpinski_n2_exact` and `dominator_chromatic_hanoi_n2_exact` ($\chi_d(S_p^2) = \chi_d(H_p^2) = 2p - 1$ for all $p \ge 2$).
    - **`dominator_chromatic_sierpinski_complete` & `dominator_chromatic_hanoi_3_complete` (`v4.0.0`)**: Resolves the unit-gap $n \ge 3$ regime completely by ruling out 2-element dominated classes sharing two dominators (`sierpinski_dom_class_two_unique_dom` + triple-bound arithmetic `dominator_chromatic_sierpinski_ge_three_lower`), proving exact **$\chi_d(S_p^n) = \mathrm{sierDomChi}(p, n)$** (`1` if $p=1$; $p$ if $n=1$; $2p-1$ if $n=2$; $\lfloor (p^n+p)/(p+1) \rfloor + p$ for ALL $p \ge 2, n \ge 3$) across ALL $p, n \ge 1$, and exact **$\chi_d(H_3^n) = \mathrm{sierDomChi}(3, n)$** for ALL $n \ge 1$ via `sierToHanoi3`.
    - **`dominator_chromatic_H43_exact` (`v6.0.0`, Section 1.22)**: Proves exact **$\chi_d(H_4^3) = 17$** (Hinz & Movarraei 2020) via `S_4`-layer symmetry breaking, Layer-0 singleton coverage capacity tables, and finite `Fin 64` mask elimination over the tight profiles `(2,2,2,4)`, `(2,2,3,3)`, `(2,2,3,4)`, `(2,3,3,3)`, completing the full exact $(\gamma, \dim, \chi_d) = (13, 4, 17)$ invariant triple on $H_4^3$.
    - **`dominator_chromatic_hanoi_n3_exact_of_ub`, `dominator_chromatic_hanoi_n3_exact_even_ge_50`, `dominator_chromatic_hanoi_n3_exact_odd_ge_67`, & `dominator_chromatic_hanoi_n3_exact_ge_66` (`v8.0.0–v9.0.0`, Sections 1.25 & 1.29)**: Establishes universal Hanoi structural bounds (`hanoi_nonadj_common_nb_le_two`, `hanoi_dom_class_ge_three_unique_dom`, `hanoi_dom_class_card_le_n`, `hanoi_n3_closedNb_card_le`: $|N[u]| \le 3p - 5$) and a subtraction-free triple-bound inequality proving exact **$\chi_d(H_p^3) = \gamma(H_p^3) + p$** for ALL $p \ge 3$ with $9pB + 6p^2 < 5p^3 + 16B$. Combined with the sharpened unbalanced $(k, k+1)$ odd-$p$ dominating set `sharpOddTriples` (`hanoi_H3_sharp_odd_dom`, size $2k^2 + 10k + 2$, strictly beating `twoBlockF(2k+1)` by $2k + 3$), this yields unconditional exact $\chi_d(H_p^3) = \gamma(H_p^3) + p$ for **ALL even $p \ge 50$** and **ALL $p \ge 66$**, plus explicit bounds `dominator_chromatic_hanoi_n3_explicit_lower` and **`dominator_chromatic_H53_bounds`** (**$20 \le \chi_d(H_5^3) \le 24$**).
11. **Five-Front Advances (`v9.0.0`, Sections 1.26–1.30)**:
    - **Domination Lower Bounds & Asymptotic Leading Constant (`Section 1.26`)**:
      - `hanoi_hamming_sphere_lower`: Universal Hamming sphere-packing lower bound $p^n \le |L| \cdot (n(p - 1) + 1)$ for all $p, n$ (improving $\Theta(p^{n-2})$ to $\Omega(p^{n-1}/n)$).
      - `kalbfleisch_stanton_H3_dom_lower` & `hanoi_H3_dom_quadratic_sandwich`: Pure Kalbfleisch–Stanton / Rodemich quadratic lower bound **$p^2 \le 2 \cdot \gamma(H_p^3)$** ($\gamma(H_p^3) \ge \lceil p^2 / 2 \rceil$) for ALL $p \ge 1$, pinning down the exact leading constant $\frac{1}{2}$ of $\gamma(H_p^3) = \frac{1}{2} p^2 + O(p)$.
      - `hanoi_H3_cross_layer_dom_lower`, `domination_H53_le18_every_layer_ge_three`, & `domination_H53_bounds`: Pure deductive cross-layer bound $\gamma(H_p^3) \ge \min(3p,\, p^2 - 2p + 4)$ for all $p \ge 3$, establishing **$15 \le \gamma(H_5^3) \le 19$** (and showing any $\le 18$-vertex dominating set of $H_5^3$ requires $\ge 3$ vertices in every layer).
    - **General Metric Dimension Bounds & Exact $H_5^3$ Distances (`Section 1.27`)**:
      - `hanoi_n1_metric_dim_exact`: Exact $\dim(H_p^1) = p - 1$ for all $p \ge 2$.
      - `hanoi_metric_dim_peg_swap_lower`: Universal peg-transposition lower bound **$p - 1 \le n \cdot \dim(H_p^n)$** for all $p \ge 2, n \ge 1$ (proving $\dim(H_p^n) \to \infty$ linearly in $p$ for every fixed $n$).
      - `metric_dim_diameter_entropy_lower`, `hanoi_metric_dim_lt_p_lower`, & `hanoi_metric_dim_eq_p_lower`: Universal diameter-entropy bound $p^n \le |R| + D^{|R|}$ yielding `hanoi_5_4_metric_dim_ge_four` ($4 \le \dim(H_5^4)$), `hanoi_5_5_metric_dim_ge_four` ($4 \le \dim(H_5^5)$), and `hanoi_6_3_metric_dim_ge_four` ($4 \le \dim(H_6^3)$).
      - **`hanoi_5_3_dist_exact` & `hanoi_5_3_metric_dim_bounds`**: Exact shortest-path distance between ALL $125 \times 125$ vertex pairs of $H_5^3$ via $S_5$-orbit tables (`perm120`/`norm53`/`dist53`), single-orbit 6-vertex resolving set `[(0,0,2),(1,1,4),(3,3,2),(4,4,2),(2,2,0),(1,1,3)]`, and an 81-pair 125-bit hitting-set certificate proving **$4 \le \dim(H_5^3) \le 6$**.
    - **Super-Diagonal Diameter & Exact Korf Extreme Eccentricity (`Section 1.28`)**:
      - `hanoi_walk_superdiag_le` & `hanoi_diameter_p_succ_bounds`: Universal super-diagonal diameter upper bound $\mathrm{diam}(H_p^{p+k}) \le 2^k(2p + 2) - 1$ for all $p \ge 3, k \ge 0$, giving $2p + 5 \le \mathrm{diam}(H_p^{p+1}) \le 4p + 3$ for all $p \ge 4$.
      - **`hanoi_ext_eccentricity_p_succ_exact`**: Proves **exact Korf extreme eccentricity $\varepsilon_{H_p^{p+1}}(\mathrm{ext}_a) = 2p + 5 = \Phi(p, p + 1)$ for ALL $p \ge 4$** (with corollaries `hanoi_4_5_ext_eccentricity_exact` $= 13$ and `hanoi_5_6_ext_eccentricity_exact` $= 15$).
    - **Exact Quadratic & Constructive Cubic Frame–Stewart Regime (`Section 1.30`)**:
      - `frameStewart_eq_quadratic`: Exact closed-form $\mathrm{frameStewart}(p, n) = 4n - 2p + 1$ for ALL $p \ge 3$ and $p \le n \le p(p - 1)/2$.
      - `fsRow_cubic_le`, `frameStewart_le_cubic`, `hanoi_ext_dist_cubic_sandwich`, & `hanoi_5_11_ext_dist_bounds`: Constructive upper bound $\mathrm{frameStewart}(p, n) \le 8n - 2p^2 + 1$ across the ENTIRE cubic regime $p(p - 1)/2 \le n \le (p + 1)p(p - 1)/6$ ($p \ge 3$), paired with `hanoi_ext_dist_lower_iterated` ($m = 2$) for matching slope-$8$ bounds ($8n + 10p \le d + 4p^2 + 11$ and $d \le 8n - 2p^2 + 1$, giving $27 \le d_{H_5^{11}}(\mathrm{ext}_a, \mathrm{ext}_b) \le 39$).
12. **Tighter Five-Front Advances (`v10.0.0`, Sections 1.31–1.34)**:
    - **Universal Small-Layer Inactivity, $17 \le \gamma(H_5^3) \le 19$, & $21 \le \chi_d(H_5^3) \le 24$ (`Section 1.31`)**:
      - `hanoi_H3_small_layer_inactive_ge_two`: Every layer of size $\le p - 1$ in $H_p^3$ ($p \ge 3$) contains at least $2$ inactive vertices (blocking cross-layer domination into other layers).
      - **`domination_H53_ge_17`, `domination_H53_tight_bounds`, & `dominator_chromatic_H53_tight_bounds`**: Layer-capacity conservation (`sum_layerContrib53_ge_125`, `triple_cap25_500`, `layerContrib53_le_23_of_eq_3`, `layerContrib53_le_31_of_eq_4`) proving **$17 \le \gamma(H_5^3) \le 19$** (improving $15 \to 17$) and **$21 \le \chi_d(H_5^3) \le 24$** (improving $20 \to 21$).
    - **Exact Asymptotic Metric Dimension $\dim(H_p^3) = \Theta(p)$ & Tight $5 \le \dim(H_5^3) \le 6$ (`Section 1.32`)**:
      - **`hanoi_H3_near_ext_dist_exact`**: Exact closed-form shortest-path distance `distBAA` from every state $u \in H_p^3$ ($p \ge 4$) to every near-extreme state $(b, a, a)$ ($a \neq b$).
      - **`hanoi_H3_metric_dim_upper_2p` & `hanoi_H3_metric_dim_theta_p`**: Constructive $2p$-vertex resolving set `resolvingH3_2p` proving **$\dim(H_p^3) \le 2p$** for all $p \ge 4$ and pinning down the exact asymptotic order **$\dim(H_p^3) = \Theta(p)$** ($\lceil (p - 1)/3 \rceil \le \dim(H_p^3) \le 2p$ for all $p \ge 3$).
      - **`hanoi_5_3_metric_dim_ge_five` & `hanoi_5_3_metric_dim_tight_bounds`**: 111 pair-orbit + 390-entry deduplicated 125-bit failure-mask pool proving **$5 \le \dim(H_5^3) \le 6$** (narrowing $\dim(H_5^3)$ to $\{5, 6\}$).
    - **Full Super-Diagonal Band Exact Korf Eccentricity & Linear Diameter Bounds (`Section 1.33`)**:
      - **`hanoi_ext_eccentricity_band_exact`**: Exact Korf extreme eccentricity **$\varepsilon_{H_p^n}(\mathrm{ext}_a) = 4n - 2p + 1 = \Phi(p, n)$** across the ENTIRE two-parameter super-diagonal band $p \le n \le 2p - 2$ ($p \ge 4$), with corollaries `hanoi_4_6_ext_eccentricity_exact` ($17$), `hanoi_5_7_ext_eccentricity_exact` ($19$), and `hanoi_5_8_ext_eccentricity_exact` ($23$).
      - **`hanoi_diameter_band_bounds`**: Linear super-diagonal diameter bounds **$4n - 2p + 1 \le \mathrm{diam}(H_p^n) \le 8n - 4p - 5$** for ALL $p \ge 4, p + 1 \le n \le 2p - 2$ (improving the exponential $2^{n-p}(2p + 2) - 1$ bound to linear in $n$, with corollaries `hanoi_4_6_diameter_bounds`: $17 \le \mathrm{diam}(H_4^6) \le 27$ and `hanoi_5_8_diameter_bounds`: $23 \le \mathrm{diam}(H_5^8) \le 39$).
    - **Arbitrary-Degree Simplicial Frame–Stewart Upper Bound & All-Degree Sandwich (`Section 1.34`)**:
      - **`fsRow_simplicial_le`, `frameStewart_le_simplicial`, & `hanoi_ext_dist_simplicial_sandwich`**: Constructive simplicial bound **$\mathrm{frameStewart}(p, n) \le 2^{m+1} n - 1$** for ALL $p \ge 3$, EVERY degree $m \ge 0$, and ALL $1 \le n \le \binom{p + m - 1}{m + 1}$, paired with `hanoi_ext_dist_lower_iterated` for matching slope-$2^{m+1}$ upper and lower bounds at EVERY degree $m \ge 0$ (quartic corollaries `hanoi_5_21_ext_dist_bounds`: $107 \le d_{H_5^{21}}(\mathrm{ext}_a, \mathrm{ext}_b) \le 335$ and `hanoi_5_35_ext_dist_bounds`: $179 \le d_{H_5^{35}}(\mathrm{ext}_a, \mathrm{ext}_b) \le 559$).
13. **Group A Exact Advances & Group B Classic Hinz (2017) Structural Theorems (`v11.0.0`, Sections 1.35–1.38)**:
    - **Exact Super-Diagonal Diameters $\mathrm{diam}(H_4^5) = 13$, $\mathrm{diam}(H_4^6) = 17$, & Complete $p = 4$ Quadratic Diameter (`Section 1.35`)**:
      - **`hanoi_4_5_diameter_exact`, `hanoi_4_6_diameter_exact`, & `hanoi_4_quadratic_diameter_exact`**: Peg-permutation walk transport and exact $S_4$-orbit distance-table verification establishing **$\mathrm{diam}(H_4^5) = 13$**, **$\mathrm{diam}(H_4^6) = 17$**, and unified **$\mathrm{diam}(H_4^n) = \mathrm{frameStewart}(4, n)$ for ALL $1 \le n \le 6$**.
    - **Decoupled 4-Class Pareto Proof ($18 \le \gamma(H_5^3) \le 19$, $22 \le \chi_d(H_5^3) \le 24$) & Even-$p$ Improvement ($p \ge 48$) (`Section 1.36`)**:
      - **`domination_H53_ge_18`, `domination_H53_tight_bounds_v11`, & `dominator_chromatic_H53_tight_bounds_v11`**: Decoupled active conservation and 4-class `(OFF_NZ, OFF_Z, DIAG_Z, DIAG_NZ)` Pareto frontier elimination ruling out size-17 dominating sets of $H_5^3$, narrowing **$18 \le \gamma(H_5^3) \le 19$** (improving $17 \to 18$) and **$22 \le \chi_d(H_5^3) \le 24$** (improving $21 \to 22$).
      - **`hanoi_H3_diff_even_dom` & `dominator_chromatic_hanoi_n3_exact_even_ge_48`**: Refined even-$p$ dominating set `diffTwoBlockDom` (size $2k^2 + 6k - 2$ for $k \ge 2$, dropping two redundant vertices from `twoBlockDom`), lowering the unconditional even-$p$ threshold for exact $\chi_d(H_p^3) = \gamma(H_p^3) + p$ from $p \ge 50$ down to **$p \ge 48$**.
    - **Exact Clique Numbers, Exact Edge Counts, & Complete Class-1 Chromatic Index (`Section 1.37`)**:
      - **`clique_number_sierpinski_exact` & `clique_number_hanoi_exact`**: Exact clique numbers **$\omega(S_p^n) = \omega(H_p^n) = p$** for ALL $p \ge 1, n \ge 1$.
      - **`sierpinski_edge_count_exact` & `hanoi_edge_count_exact`**: Exact edge-count formulas **$2|E(S_p^n)| = p(p^n - 1)$** and **$2|E(H_p^n)| = \binom{p}{2}(p^n - (p - 2)^n)$** for ALL $p \ge 2, n \ge 1$.
      - **`chromatic_index_sierpinski_exact`, `hanoi_chromatic_index_le_choose2`, & `hanoi_chromatic_index_exact_ge_pred`**: Complete exact chromatic index **$\chi'(S_p^n)$** (Jakovac & Klavžar 2009: $p$ for $n \ge 2$ or $p$ odd, $p - 1$ for $n = 1$ and $p$ even) and Class-1 **$\chi'(H_p^n) = \binom{p}{2}$** (upper bound $\le \binom{p}{2}$ for all $p \ge 2, n \ge 1$; exact equality for all $p \ge 2, n \ge p - 1$).
    - **Universal Hamiltonicity & Exact Total/Average Distance Formulas (`Section 1.38`)**:
      - **`sierpinski_ham_path_ext`, `sierpinski_hamiltonian`, `hanoi_ham_path_ext`, & `hanoi_hamiltonian`**: Constructive universal Hamiltonian paths between every pair of distinct extreme states and Hamiltonian cycles for BOTH **$S_p^n$** and **$H_p^n$** across ALL $p \ge 3, n \ge 1$.
      - **`sierpinski_total_ext_dist_exact`, `hanoi_n2_wiener_exact`, & `hanoi_H3_total_ext_dist_exact`**: Exact total extreme-vertex distance $\sum_{u \in S_p^n} d(u, \mathrm{ext}_a) = (p - 1) p^{n-1} (2^n - 1)$ ($p \ge 2, n \ge 1$), exact ordered Wiener index $\sum_{u, v \in H_p^2} d(u, v) = 2 p (p - 1)(p^2 + 3)$ ($p \ge 3$), and exact $H_p^3$ total extreme-vertex distance $\sum_{u \in H_p^3} d(u, \mathrm{ext}_a) = (p - 1)(3 p^2 + 7 p + 1)$ ($p \ge 4$).

## Open Frontier Beyond This Repository

The following narrowed classic open questions from Hinz (2017) remain open beyond this `v11.0.0` formalization:
- Frame–Stewart distance optimality for $p \ge 5$ pegs beyond $n \le p(p - 1)/2$ (open since Frame & Stewart 1939/1941; $p = 3$ and $p = 4$ are completely solved for all $n \ge 1$, while `hanoi_ext_dist_simplicial_sandwich` establishes matching slope-$2^{m+1}$ upper and lower bounds at every simplicial degree $m \ge 0$ for all $1 \le n \le \binom{p+m-1}{m+1}$);
- Exact general diameter $\mathrm{diam}(H_p^n)$ for $p \ge 4$ and $n > p$ outside $(4, 5)$ and $(4, 6)$ (whereas $1 \le n \le p$, $n = 2$, $p = 3$, ALL $1 \le n \le 6$ for $p = 4$, exact extreme eccentricity $\varepsilon_{H_p^n}(\mathrm{ext}_a) = 4n - 2p + 1$ across the full band $p \le n \le 2p - 2$, and linear diameter bounds $4n - 2p + 1 \le \mathrm{diam}(H_p^n) \le 8n - 4p - 5$ across $p + 1 \le n \le 2p - 2$ are completely solved);
- Closed-form $\gamma(H_p^n)$ for general $(p, n)$ with $p \ge 4, n \ge 3$ beyond $(4, 3)$ (with exact asymptotic constant $\gamma(H_p^3) = \frac{1}{2}p^2 + O(p)$ and $\gamma(H_5^3) \in \{18, 19\}$ proved here);
- General exact metric dimension $\dim(H_p^n)$ for $p \ge 4, n \ge 3$ beyond $H_4^3$ (with exact asymptotic order $\dim(H_p^3) = \Theta(p)$ via $\lceil (p - 1)/3 \rceil \le \dim(H_p^3) \le 2p$, universal $p - 1 \le n \cdot \dim(H_p^n)$ and $p^n \le |R| + D^{|R|}$, and $\dim(H_5^3) \in \{5, 6\}$ proved here);
- General exact dominator chromatic number $\chi_d(H_p^n)$ for $p \ge 4, n \ge 3$ outside the solved regimes ($H_4^3$, even $p \ge 48$ with $n = 3$, and all $p \ge 66$ with $n = 3$, plus $\chi_d(H_5^3) \in \{22, 23, 24\}$, all $S_p^n$, all $H_3^n$, and all $H_p^n$ with $n \le 2$).

## Local Verification

```bash
lean Proof.lean
python3 verify_adversarial_traces.py
```

Both checks require only standard Lean 4 (`leanprover/lean4:v4.36.0`, no Mathlib/Lake dependencies) and Python 3 standard library.

## Citation

- Version `v11.0.0` DOI: [`10.5281/zenodo.25014074`](https://doi.org/10.5281/zenodo.25014074) ([Zenodo record](https://zenodo.org/records/25014074))
- Version `v10.0.0` DOI: [`10.5281/zenodo.25009602`](https://doi.org/10.5281/zenodo.25009602) ([Zenodo record](https://zenodo.org/records/25009602))
- Version `v7.0.0` DOI: [`10.5281/zenodo.24735811`](https://doi.org/10.5281/zenodo.24735811) ([Zenodo record](https://zenodo.org/records/24735811))
- Version `v6.0.0` DOI: [`10.5281/zenodo.24734076`](https://doi.org/10.5281/zenodo.24734076) ([Zenodo record](https://zenodo.org/records/24734076))
- Version `v5.0.0` DOI: [`10.5281/zenodo.24728596`](https://doi.org/10.5281/zenodo.24728596) ([Zenodo record](https://zenodo.org/records/24728596))
- Version `v4.0.0` DOI: [`10.5281/zenodo.24722276`](https://doi.org/10.5281/zenodo.24722276) ([Zenodo record](https://zenodo.org/records/24722276))
- Version `v3.0.0` DOI: [`10.5281/zenodo.24718176`](https://doi.org/10.5281/zenodo.24718176) ([Zenodo record](https://zenodo.org/records/24718176))
- Version `v2.0.0` DOI: [`10.5281/zenodo.24713778`](https://doi.org/10.5281/zenodo.24713778) ([Zenodo record](https://zenodo.org/records/24713778))
- Version `v1.0.0` DOI: [`10.5281/zenodo.24711643`](https://doi.org/10.5281/zenodo.24711643) ([Zenodo record](https://zenodo.org/records/24711643))
- Concept DOI (all versions): [`10.5281/zenodo.24711642`](https://doi.org/10.5281/zenodo.24711642)
- See [`CITATION.cff`](CITATION.cff) for machine-readable citation metadata.
