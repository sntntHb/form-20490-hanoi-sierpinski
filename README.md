# FORM-20490: Hanoi & Sierpiński Graphs in Pure Lean 4.36.0

[![Verify Lean 4 Proof & Adversarial Traces](https://github.com/sntntHb/form-20490-hanoi-sierpinski/actions/workflows/verify.yml/badge.svg)](https://github.com/sntntHb/form-20490-hanoi-sierpinski/actions/workflows/verify.yml)
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24735811.svg)](https://doi.org/10.5281/zenodo.24735811)

Self-contained **pure core Lean 4.36.0** formalization ([`Proof.lean`](Proof.lean), **22,415 lines**, **zero external imports**, **zero `sorry` / `admit` / `axiom` / `native_decide`**, **4,131 environment declarations (`1,717` non-internal)** verified by `leanchecker` using only `[propext, Classical.choice, Quot.sound]`) together with a 21-criterion adversarial trace verifier ([`verify_adversarial_traces.py`](verify_adversarial_traces.py)) addressing open problems from:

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
   - **`domination_H53_le_19` (`v7.0.0`, Section 1.23)**: Kernel-verified 19-vertex dominating set `witL_5_3_19` tightening the upper bound on $H_5^3$ to $\gamma(H_5^3) \le 19$ (from 20).
10. **Complete Exact Dominator Chromatic Numbers $\chi_d(S_p^n)$ ($p, n \ge 1$), $\chi_d(H_3^n)$ ($n \ge 1$), and $\chi_d(H_4^3) = 17$**:
    - Universal bounds `dominator_chromatic_sierpinski_bounds` and `dominator_chromatic_hanoi_bounds`, exact $n = 1$ equality `dominator_chromatic_n1_exact`, sharp general lower bounds `dominator_chromatic_sierpinski_sharp_lower` and `dominator_chromatic_hanoi_3_sharp_lower`, plus exact $n = 2$ values `dominator_chromatic_sierpinski_n2_exact` and `dominator_chromatic_hanoi_n2_exact` ($\chi_d(S_p^2) = \chi_d(H_p^2) = 2p - 1$ for all $p \ge 2$).
    - **`dominator_chromatic_sierpinski_complete` & `dominator_chromatic_hanoi_3_complete` (`v4.0.0`)**: Resolves the unit-gap $n \ge 3$ regime completely by ruling out 2-element dominated classes sharing two dominators (`sierpinski_dom_class_two_unique_dom` + triple-bound arithmetic `dominator_chromatic_sierpinski_ge_three_lower`), proving exact **$\chi_d(S_p^n) = \mathrm{sierDomChi}(p, n)$** (`1` if $p=1$; $p$ if $n=1$; $2p-1$ if $n=2$; $\lfloor (p^n+p)/(p+1) \rfloor + p$ for ALL $p \ge 2, n \ge 3$) across ALL $p, n \ge 1$, and exact **$\chi_d(H_3^n) = \mathrm{sierDomChi}(3, n)$** for ALL $n \ge 1$ via `sierToHanoi3`.
    - **`dominator_chromatic_H43_exact` (`v6.0.0`, Section 1.22)**: Proves exact **$\chi_d(H_4^3) = 17$** (Hinz & Movarraei 2020) via `S_4`-layer symmetry breaking, Layer-0 singleton coverage capacity tables, and finite `Fin 64` mask elimination over the tight profiles `(2,2,2,4)`, `(2,2,3,3)`, `(2,2,3,4)`, `(2,3,3,3)`, completing the full exact $(\gamma, \dim, \chi_d) = (13, 4, 17)$ invariant triple on $H_4^3$.

## Open Frontier Beyond This Repository

The following narrowed classic open questions from Hinz (2017) remain open beyond this `v7.0.0` formalization:
- Frame–Stewart distance optimality for $p \ge 5$ pegs beyond $n \le p(p - 1)/2$ (open since Frame & Stewart 1939/1941; $p = 3$ and $p = 4$ are completely solved for all $n \ge 1$, while `hanoi_ext_dist_lower_iterated` here establishes arbitrary super-linear exponential lower bounds for all $p \ge 3$);
- General diameter $\mathrm{diam}(H_p^n)$ for $p \ge 5$ and $n \ge p$ (whereas $1 \le n < p$, $n = 2$, $p = 3$, and $H_4^3$ are completely solved);
- Closed-form $\gamma(H_p^n)$ for general $(p, n)$ with $p \ge 4, n \ge 3$ beyond $(4, 3)$ (with $\gamma(H_5^3) \le 19$ proved here);
- General exact metric dimension $\dim(H_p^n)$ for $p \ge 4, n \ge 3$ beyond $H_4^3$;
- General exact dominator chromatic number $\chi_d(H_p^n)$ inside $[\gamma + p - 1, p + |D|]$ for $p \ge 4, n \ge 3$ beyond $H_4^3$ (with $\chi_d(S_p^n)$ completely solved for all $p, n \ge 1$, $\chi_d(H_3^n)$ completely solved for all $n \ge 1$, $\chi_d(H_p^n)$ solved for $n \le 2$, and $\chi_d(H_4^3) = 17$ completely solved here).

## Local Verification

```bash
lean Proof.lean
python3 verify_adversarial_traces.py
```

Both checks require only standard Lean 4 (`leanprover/lean4:v4.36.0`, no Mathlib/Lake dependencies) and Python 3 standard library.

## Citation

- Version `v7.0.0` DOI: [`10.5281/zenodo.24735811`](https://doi.org/10.5281/zenodo.24735811) ([Zenodo record](https://zenodo.org/records/24735811))
- Version `v6.0.0` DOI: [`10.5281/zenodo.24734076`](https://doi.org/10.5281/zenodo.24734076) ([Zenodo record](https://zenodo.org/records/24734076))
- Version `v5.0.0` DOI: [`10.5281/zenodo.24728596`](https://doi.org/10.5281/zenodo.24728596) ([Zenodo record](https://zenodo.org/records/24728596))
- Version `v4.0.0` DOI: [`10.5281/zenodo.24722276`](https://doi.org/10.5281/zenodo.24722276) ([Zenodo record](https://zenodo.org/records/24722276))
- Version `v3.0.0` DOI: [`10.5281/zenodo.24718176`](https://doi.org/10.5281/zenodo.24718176) ([Zenodo record](https://zenodo.org/records/24718176))
- Version `v2.0.0` DOI: [`10.5281/zenodo.24713778`](https://doi.org/10.5281/zenodo.24713778) ([Zenodo record](https://zenodo.org/records/24713778))
- Version `v1.0.0` DOI: [`10.5281/zenodo.24711643`](https://doi.org/10.5281/zenodo.24711643) ([Zenodo record](https://zenodo.org/records/24711643))
- Concept DOI (all versions): [`10.5281/zenodo.24711642`](https://doi.org/10.5281/zenodo.24711642)
- See [`CITATION.cff`](CITATION.cff) for machine-readable citation metadata.
