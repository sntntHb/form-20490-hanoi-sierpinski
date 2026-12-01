# FORM-20490: Hanoi & Sierpiński Graphs in Pure Lean 4.36.0

[![Verify Lean 4 Proof & Adversarial Traces](https://github.com/sntntHb/form-20490-hanoi-sierpinski/actions/workflows/verify.yml/badge.svg)](https://github.com/sntntHb/form-20490-hanoi-sierpinski/actions/workflows/verify.yml)
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24713778.svg)](https://doi.org/10.5281/zenodo.24713778)

Self-contained **pure core Lean 4.36.0** formalization ([`Proof.lean`](Proof.lean), **9,195 lines**, **zero external imports**, **zero `sorry` / `admit` / `axiom` / `native_decide`**, **1,908 declarations** verified by `leanchecker` using only `[propext, Classical.choice, Quot.sound]`) together with a 14-criterion adversarial trace verifier ([`verify_adversarial_traces.py`](verify_adversarial_traces.py)) addressing open problems from:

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
8. **Constructive Frame–Stewart Upper Bound (`hanoi_frame_stewart_upper`) & Exact $1 \le n < p$ Extreme Distances (`hanoi_ext_dist_exact_lt_p`)**:
   - Constructive `AllowedWalk`-certified Frame–Stewart recursion upper bound on $d_{H_p^n}(\mathrm{ext}_a, \mathrm{ext}_b)$ for $p \ge 3$, plus exact extreme-vertex distance $d_{H_p^n}(\mathrm{ext}_a, \mathrm{ext}_b) = 2n - 1$ for all $1 \le n < p$.
9. **Dominator Chromatic Number Bounds & Exact $n = 1$ Equality (`dominator_chromatic_sierpinski_bounds`, `dominator_chromatic_hanoi_bounds`, `dominator_chromatic_n1_exact`)**:
   - Proven lower/upper bounds $\max(p, \gamma(G)) \le \chi_d(G) \le p + \gamma(G)$ for both $S_p^n$ and $H_p^n$ (with tight witness construction `dominatorColoring_of_proper_and_dom`), and exact equality $\chi_d(S_p^1) = \chi_d(H_p^1) = p$ for all $p \ge 1$.

## Open Frontier Beyond This Repository

The following narrowed open questions from Hinz (2017) remain open beyond this formalization:
- Closed-form $\gamma(H_p^n)$ for general $(p, n)$ with $p \ge 4, n \ge 3$ beyond $(4, 3)$;
- Frame–Stewart distance optimality for general $n > p \ge 4$ (beyond the $p = 3$ and $1 \le n < p$ regimes solved here, and finite `FS` checks at $p = 4$);
- Exact metric dimension $\dim(H_p^n)$ for $p \ge 4, n \ge 3$;
- Exact dominator chromatic number $\chi_d(G)$ inside $[\max(p, \gamma(G)), p + \gamma(G)]$ for $n \ge 2$.

## Local Verification

```bash
lean Proof.lean
python3 verify_adversarial_traces.py
```

Both checks require only standard Lean 4 (`leanprover/lean4:v4.36.0`, no Mathlib/Lake dependencies) and Python 3 standard library.

## Citation

- Version `v2.0.0` DOI: [`10.5281/zenodo.24713778`](https://doi.org/10.5281/zenodo.24713778) ([Zenodo record](https://zenodo.org/records/24713778))
- Version `v1.0.0` DOI: [`10.5281/zenodo.24711643`](https://doi.org/10.5281/zenodo.24711643) ([Zenodo record](https://zenodo.org/records/24711643))
- Concept DOI (all versions): [`10.5281/zenodo.24711642`](https://doi.org/10.5281/zenodo.24711642)
- See [`CITATION.cff`](CITATION.cff) for machine-readable citation metadata.
