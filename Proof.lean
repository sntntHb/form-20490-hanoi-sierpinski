/-!
# FORM-20490: Complete Classification of 1-Perfect Codes, Domination Trichotomy, and Chromatic Numbers for Hanoi and Sierpiński Graphs

Self-contained pure Lean 4.36.0 core formalization (zero external imports, zero `sorry`,
zero `native_decide`, standard axioms `[propext, Classical.choice, Quot.sound]` only)
resolving core open problems listed in Andreas M. Hinz,
*"Open Problems for Hanoi and Sierpiński Graphs"*,
*Electronic Notes in Discrete Mathematics* 63 (2017), 23–31 (`doi:10.1016/j.endm.2017.10.058`):

1. **Exact 1-Perfect Code Classification for Hanoi Graphs (`exists_perfectCode_hanoi_iff`):**
   For every `1 ≤ p` and `1 ≤ n`, `H_p^n` admits a 1-perfect code iff `p ≤ 3 ∨ n ≤ 2`.
   - Positive cases: `p = 1`, `p = 2` (smallest disc on peg 0), `p = 3` (Cull–Nelson parity code),
     `n = 1` (`K_p`), and `n = 2` (extreme states, proved unique for `p ≥ 3`).
   - Impossibility (`no_perfectCode_hanoi_of_ge_four_ge_three`): universal proof for ALL `p ≥ 4, n ≥ 3`.
2. **Universal 1-Perfect Codes for Sierpiński Graphs (`exists_perfectCode_sierpinski`):**
   Every `S_p^n` (`1 ≤ p, 1 ≤ n`) admits a 1-perfect code (`sierCode`), yielding the dichotomy
   `perfectCode_dichotomy_hanoi_vs_sierpinski` (`4 ≤ p, 3 ≤ n`).
3. **Strict Sphere-Packing Bound (`hanoi_strict_sphere_packing`):**
   For ALL `4 ≤ p` and `3 ≤ n`, any dominating list `L` of `H_p^n` satisfies
   `p^n + 1 ≤ L.length * (1 + p * (p - 1) / 2)`.
4. **Exact Domination Numbers for `S_p^n` and Small `H_p^n`:**
   - `domination_sierpinski_exact`: `γ(S_p^n) = (p^n + p) / (p + 1)` for all `1 ≤ p, 1 ≤ n`.
   - `domination_H1_exact` (`γ(H_p^1) = 1`), `domination_Hp1_exact` (`γ(H_1^n) = 1`),
     `domination_H2_exact` (`γ(H_p^2) = p`), `domination_Hp2_exact` (`γ(H_2^n) = 2^(n-1)`),
     `domination_Hp3_exact` (`γ(H_3^n) = (3^n + 3) / 4`), and
     `domination_p2_hanoi_gt_sierpinski` (`γ(H_2^n) > γ(S_2^n)` for `n ≥ 3`).
5. **Exact Domination Number `γ(H_4^3) = 13` (`domination_H43_exact`):**
   Lower bound `13 ≤ L.length` (`H43_dom_lower_bound`) via `swapPeg` symmetry, fast kernel layer-0
   reductions, and global layer conservation; upper bound via kernel-checked `WTree` witness `witL_4_3`.
6. **Complete `(p, n)` Domination Trichotomy (`domination_hanoi_vs_sierpinski_complete`):**
   For ALL `1 ≤ p` and `1 ≤ n`:
   - `γ(H_p^n) > γ(S_p^n)` (`HasDomGt p n`) for `p = 2, n ≥ 3`;
   - `γ(H_p^n) = γ(S_p^n)` (`HasDomEq p n`) for `p ∈ {1, 3} ∨ n ∈ {1, 2} ∨ (p = 4 ∧ n = 3)`;
   - `γ(H_p^n) < γ(S_p^n)` (`HasDomLt p n`) for `(p = 4 ∧ n ≥ 4) ∨ (p ≥ 5 ∧ n ≥ 3)`
     (`domination_strict_separation_p4_ge_four`, `domination_strict_separation_all_p_ge_five`,
     combining kernel-checked `WTree` witnesses for `4_4, 5_3, 6_3, 7_3, 9_3, 11_3` with explicit
     two-block constructions for `p ∈ {8, 10}` and all `p ≥ 12`).
7. **Exact Chromatic Numbers (`chromatic_hanoi_exact`, `chromatic_sierpinski_exact`):**
   `χ(H_p^n) = χ(S_p^n) = p` for ALL `1 ≤ p` and `1 ≤ n` (mod-`p` sum coloring for `H_p^n`,
   smallest-disc coloring for `S_p^n`, and disc-0 `p`-clique pigeonhole lower bound).
8. **Exact Sierpiński Extreme Distances & Diameter (`sierpinski_ext_dist_exact`, `sierpinski_diameter_exact`):**
   Explicit bitmask potential `sierPhi a v` equals exact graph distance `HasDist SierpinskiAdj v (extState a) (sierPhi a v)`
   for all `p, n`, yielding `diam(S_p^n) = 2^n - 1` for all `2 ≤ p, 1 ≤ n`.
9. **Exact Metric Dimension of `S_p^n` (`sierpinski_metric_dim_exact`):**
   Proves `dim(S_p^n) = p - 1` for ALL `2 ≤ p` and `1 ≤ n` (upper bound from `p - 1` extreme vertices;
   lower bound via twin-state equidistance `sierpinski_twin_equidist`).
10. **Self-Inverse `S_3^n ≅ H_3^n` Isomorphism, Frame–Stewart Optimality (`p = 4` Complete for All `n ≥ 1`), & Super-Linear Hierarchy:**
    - `hanoi3_iso_sierpinski3`: explicit top-down parity involution `sierToHanoi3 : S_3^n ≅ H_3^n`,
      giving `hanoi3_diameter_exact` (`diam(H_3^n) = 2^n - 1`) and `hanoi3_metric_dim_exact` (`dim(H_3^n) = 2`).
    - `hanoi_frame_stewart_upper`: every pair of distinct extreme vertices of `H_p^n` (`3 ≤ p`)
      is joined by a legal walk of exact length `frameStewart p n`.
    - `hanoi_ext_dist_exact_lt_p`: exact extreme-state distance `2 * n - 1` for all `1 ≤ n < p`.
    - `hanoi_ext_dist_exact_quadratic` & `hanoi_frame_stewart_optimal_le_choose2` (`v3.0.0`):
      exact optimality `HasDist HanoiAdj (extState a) (extState b) (4 * n - 2 * p + 1)` and
      `HasDist HanoiAdj (extState a) (extState b) (frameStewart p n)` for ALL `3 ≤ p` and `p ≤ n ≤ p*(p-1)/2`
      (completing `1 ≤ n ≤ p*(p-1)/2` via `hanoi_peg_stack_moves_lower`).
    - `hanoi_ext_dist_lower_iterated` (`v4.0.0`): arbitrary-depth super-linear lower-bound hierarchy
      `2^(m+1)*n + 1 ≤ k + 2*stackConst p m + 2^(m+1)` for ALL `p ≥ 3, n ≥ 1, m ≥ 0`.
    - **Complete 4-Peg Frame–Stewart Resolution (`v5.0.0`, Section 1.21):** formalizes Bousch's (2014)
      potential-function proof (`psi`, `phi4`, `hanoi4_walk_ge_psi`, Theorem 2.9), establishing
      `frameStewart_4_eq_phi4` (`frameStewart 4 n = phi4 n`), `hanoi_4_ext_dist_exact` (`HasDist HanoiAdj (extState a) (extState b) (phi4 n)`),
      and `hanoi_4_frame_stewart_optimal` (`HasDist HanoiAdj (extState a) (extState b) (frameStewart 4 n)`) for ALL `n ≥ 1`.
11. **Exact `H_p^2` and `H_4^3` Distances, Diameters & Metric Dimensions:**
    - `hanoi_n2_dist_exact`, `hanoi_n2_diameter_exact` (`diam(H_p^2) = 3`), and
      `hanoi_n2_metric_dim_exact` (`dim(H_p^2) = p - 1` for ALL `3 ≤ p`, `v3.0.0`).
    - `hanoi_4_3_dist_exact`, `hanoi_4_3_diameter_exact` (`diam(H_4^3) = 5`), and
      `hanoi_4_3_metric_dim_exact` (`dim(H_4^3) = 4`, `v4.0.0`, resolving the `H_4^3` 4-peg 3-disc barrier
      via exact `S_4`-orbit distances and 84-pair hitting-set certificate).
12. **Complete Exact Dominator Chromatic Number `χ_d(S_p^n)` & `χ_d(H_3^n)` (`v4.0.0`):**
    - `dominator_chromatic_sierpinski_complete`: exact `χ_d(S_p^n) = sierDomChi p n` for ALL `p ≥ 1, n ≥ 1`
      (`1` for `p = 1`; `p` for `n = 1`; `2 * p - 1` for `n = 2`; `(p^n + p)/(p + 1) + p` for ALL `p ≥ 2, n ≥ 3`).
    - `dominator_chromatic_hanoi_3_complete`: exact `χ_d(H_3^n) = sierDomChi 3 n` for ALL `n ≥ 1`.
    - `dominator_chromatic_hanoi_n2_exact` (`χ_d(H_p^2) = 2 * p - 1` for ALL `2 ≤ p`) and
      `dominator_chromatic_n1_exact` (`χ_d(H_p^1) = p`).

Open frontier in Hinz (2017) beyond this `v5.0.0` file: Frame–Stewart optimality for `p ≥ 5` beyond
`n ≤ p*(p - 1)/2` (open since Frame & Stewart 1939/1941), closed-form `γ(H_p^n)` for general `p ≥ 4, n ≥ 3`
beyond `(4, 3)`, general `dim(H_p^n)` for `p ≥ 4, n ≥ 3` beyond `(4, 3)`, and exact `χ_d(H_p^n)` inside
`[γ + p - 1, p + |D|]` for `p ≥ 4, n ≥ 3`.
-/

namespace HanoiSierpinski

/-! ## Section 1.1: Core Graph Definitions and Combinatorial Helpers -/

/-- A vertex (state) of `H_p^n` or `S_p^n` maps each disc `i : Fin n` (`0` = smallest)
    to its peg `Fin p`. -/
abbrev State (p n : Nat) := Fin n → Fin p

/-- Constructive decidable equality on `State p n`. -/
def stateEqb {p n : Nat} (u v : State p n) : Bool :=
  (List.finRange n).all (fun i => u i == v i)

theorem stateEqb_eq_true_iff {p n : Nat} (u v : State p n) :
    stateEqb u v = true ↔ u = v := by
  simp only [stateEqb, List.all_eq_true, List.mem_finRange, beq_iff_eq]
  constructor
  · intro h; funext i; exact h i trivial
  · intro h i _; rw [h]

instance {p n : Nat} : DecidableEq (State p n) := fun u v =>
  if h : stateEqb u v = true then isTrue ((stateEqb_eq_true_iff u v).mp h)
  else isFalse (fun heq => h ((stateEqb_eq_true_iff u v).mpr heq))

/-- Adjacency in the Hanoi graph `H_p^n`: a legal single-disc move of disc `d`. -/
def HanoiAdj {p n : Nat} (u v : State p n) : Prop :=
  ∃ d : Fin n,
    u d ≠ v d ∧
    (∀ i : Fin n, i ≠ d → u i = v i) ∧
    (∀ j : Fin n, j.val < d.val → u j ≠ u d ∧ u j ≠ v d)

/-- Adjacency in the Sierpiński graph `S_p^n`. -/
def SierpinskiAdj {p n : Nat} (u v : State p n) : Prop :=
  ∃ h : Fin n,
    u h ≠ v h ∧
    (∀ i : Fin n, h.val < i.val → u i = v i) ∧
    (∀ j : Fin n, j.val < h.val → u j = v h ∧ v j = u h)

/-- Closed neighborhood relation in a graph `Adj`. -/
def ClosedNb {α : Type} (Adj : α → α → Prop) (u v : α) : Prop :=
  u = v ∨ Adj u v

/-- Predicate dominating set. -/
def IsDominatingSet {α : Type} (Adj : α → α → Prop) (D : α → Prop) : Prop :=
  ∀ v, ∃ c, D c ∧ ClosedNb Adj c v

/-- Finite list dominating set. -/
def IsDomList {α : Type} (Adj : α → α → Prop) (L : List α) : Prop :=
  ∀ v, ∃ c ∈ L, ClosedNb Adj c v

/-- 1-perfect code (efficient dominating set): closed neighborhoods of `C` partition the graph. -/
def IsPerfectCode {α : Type} (Adj : α → α → Prop) (C : α → Prop) : Prop :=
  ∀ v, (∃ c, C c ∧ ClosedNb Adj c v) ∧
       (∀ c₁ c₂, C c₁ → ClosedNb Adj c₁ v → C c₂ → ClosedNb Adj c₂ v → c₁ = c₂)

theorem hanoiAdj_symm {p n : Nat} {u v : State p n} (h : HanoiAdj u v) : HanoiAdj v u := by
  obtain ⟨d, hne, heq, htop⟩ := h
  refine ⟨d, hne.symm, fun i hi => (heq i hi).symm, fun j hj => ?_⟩
  have hij : j ≠ d := fun hjd => by rw [hjd] at hj; exact Nat.lt_irrefl _ hj
  rw [← heq j hij]
  exact ⟨(htop j hj).2, (htop j hj).1⟩

theorem hanoiAdj_irrefl {p n : Nat} (u : State p n) : ¬ HanoiAdj u u := by
  rintro ⟨d, hne, _⟩
  exact hne rfl

theorem sierpinskiAdj_symm {p n : Nat} {u v : State p n} (h : SierpinskiAdj u v) :
    SierpinskiAdj v u := by
  obtain ⟨k, hne, hout, hin⟩ := h
  refine ⟨k, hne.symm, fun i hi => (hout i hi).symm, fun j hj => ⟨(hin j hj).2, (hin j hj).1⟩⟩

theorem sierpinskiAdj_irrefl {p n : Nat} (u : State p n) : ¬ SierpinskiAdj u u := by
  rintro ⟨k, hne, _⟩
  exact hne rfl

theorem closedNb_refl {α : Type} (Adj : α → α → Prop) (u : α) : ClosedNb Adj u u :=
  Or.inl rfl

theorem closedNb_symm {α : Type} {Adj : α → α → Prop}
    (hsym : ∀ {x y}, Adj x y → Adj y x) {u v : α} (h : ClosedNb Adj u v) : ClosedNb Adj v u :=
  match h with
  | Or.inl heq => Or.inl heq.symm
  | Or.inr hadj => Or.inr (hsym hadj)

/-- Replace disc `d`'s peg in state `v` with `b`. -/
def setDisc {p n : Nat} (v : State p n) (d : Fin n) (b : Fin p) : State p n :=
  fun i => if i = d then b else v i

theorem setDisc_self {p n : Nat} (v : State p n) (d : Fin n) (b : Fin p) :
    setDisc v d b d = b := by
  simp [setDisc]

theorem setDisc_ne {p n : Nat} (v : State p n) {d i : Fin n} (hi : i ≠ d) (b : Fin p) :
    setDisc v d b i = v i := by
  simp [setDisc, hi]

theorem hanoiAdj_setDisc {p n : Nat} {v : State p n} {d : Fin n} {b : Fin p}
    (hne : v d ≠ b) (htop : ∀ j : Fin n, j.val < d.val → v j ≠ v d ∧ v j ≠ b) :
    HanoiAdj v (setDisc v d b) := by
  refine ⟨d, ?_, ?_, ?_⟩
  · simpa [setDisc] using hne
  · intro i hi; simp [setDisc, hi]
  · intro j hj; simpa [setDisc] using htop j hj

theorem closedNb_setDisc {p n : Nat} (v : State p n) {d : Fin n} {b : Fin p}
    (htop : ∀ j : Fin n, j.val < d.val → v j ≠ v d ∧ v j ≠ b) :
    ClosedNb (HanoiAdj (p := p) (n := n)) v (setDisc v d b) := by
  by_cases h : v d = b
  · left
    funext i
    by_cases hi : i = d
    · subst hi; simp [setDisc, h]
    · simp [setDisc, hi]
  · right; exact hanoiAdj_setDisc h htop

/-- Isolation Lemma: if all discs `≥ k` sit on peg `z` and some disc `< k` also sits on `z`,
    no legal Hanoi move can move any disc `≥ k`. -/
theorem hanoiAdj_tail_preserved {p n k : Nat} {u v : State p n} {z : Fin p}
    (htail : ∀ i : Fin n, k ≤ i.val → v i = z)
    (hblock : ∃ j : Fin n, j.val < k ∧ v j = z)
    (hclosed : ClosedNb (HanoiAdj (p := p) (n := n)) u v) :
    ∀ i : Fin n, k ≤ i.val → u i = z := by
  intro i hi
  cases hclosed with
  | inl heq => rw [heq]; exact htail i hi
  | inr hadj =>
      obtain ⟨d, _, heq, htop⟩ := hadj
      by_cases hid : i = d
      · subst hid
        obtain ⟨j, hjlt, hjz⟩ := hblock
        have hjd : j.val < i.val := Nat.lt_of_lt_of_le hjlt hi
        have hne := (htop j hjd).2
        have heq_j : u j = v j := heq j (fun he => by rw [he] at hjd; exact Nat.lt_irrefl _ hjd)
        rw [heq_j, hjz, htail i hi] at hne
        exact absurd rfl hne
      · rw [heq i hid]; exact htail i hi

/-- List of all `p ^ n` states in `Fin n → Fin p`, indexed with disc `0` = head. -/
def prependState {p n : Nat} (a : Fin p) (v : State p n) : State p (n + 1) :=
  fun i => Fin.cases a v i

theorem prependState_zero {p n : Nat} (a : Fin p) (v : State p n) :
    prependState a v ⟨0, Nat.zero_lt_succ n⟩ = a := rfl

theorem prependState_succ {p n : Nat} (a : Fin p) (v : State p n) (i : Fin n) :
    prependState a v i.succ = v i := rfl

theorem prependState_inj {p n : Nat} {a₁ a₂ : Fin p} {v₁ v₂ : State p n}
    (h : prependState a₁ v₁ = prependState a₂ v₂) : a₁ = a₂ ∧ v₁ = v₂ := by
  constructor
  · have := congrFun h ⟨0, Nat.zero_lt_succ n⟩
    simpa [prependState] using this
  · funext i
    have := congrFun h i.succ
    simpa [prependState] using this

def allStates (p : Nat) : (n : Nat) → List (State p n)
  | 0 => [Fin.elim0]
  | n + 1 => (List.finRange p).flatMap (fun a => (allStates p n).map (prependState a))

theorem allStates_complete {p : Nat} : ∀ (n : Nat) (v : State p n), v ∈ allStates p n
  | 0, v => by
      simp only [allStates, List.mem_singleton]
      funext i; exact Fin.elim0 i
  | n + 1, v => by
      simp only [allStates, List.mem_flatMap, List.mem_finRange, true_and, List.mem_map]
      refine ⟨v ⟨0, Nat.zero_lt_succ n⟩, fun i => v i.succ, allStates_complete n _, ?_⟩
      funext i
      cases i using Fin.cases with
      | zero => rfl
      | succ j => rfl

theorem nodup_map_inj {α β : Type} (f : α → β) (hf : ∀ x y, f x = f y → x = y)
    {l : List α} (hl : l.Nodup) : (l.map f).Nodup := by
  induction hl with
  | nil => exact List.nodup_nil
  | @cons x xs hnx hxs ih =>
      simp only [List.map_cons, List.nodup_cons]
      refine ⟨?_, ih⟩
      intro hmem
      obtain ⟨y, hy, hyx⟩ := List.mem_map.mp hmem
      have heq := hf y x hyx
      subst heq
      exact hnx y hy rfl

theorem nodup_flatMap_disj {α β : Type} {l : List α} (hl : l.Nodup) (f : α → List β)
    (hf : ∀ a ∈ l, (f a).Nodup)
    (hdisj : ∀ a₁ a₂ b, a₁ ∈ l → a₂ ∈ l → b ∈ f a₁ → b ∈ f a₂ → a₁ = a₂) :
    (l.flatMap f).Nodup := by
  induction hl with
  | nil => exact List.nodup_nil
  | @cons a as hna has ih =>
      simp only [List.flatMap_cons]
      refine List.nodup_append.mpr ⟨hf a (List.mem_cons_self ..), ?_, ?_⟩
      · exact ih (fun x hx => hf x (List.mem_cons_of_mem _ hx))
          (fun a₁ a₂ b h1 h2 hb1 hb2 =>
            hdisj a₁ a₂ b (List.mem_cons_of_mem _ h1) (List.mem_cons_of_mem _ h2) hb1 hb2)
      · intro b hb1 c hc2 heq
        subst heq
        obtain ⟨a₂, ha₂, hba₂⟩ := List.mem_flatMap.mp hc2
        have haeq := hdisj a a₂ b (List.mem_cons_self ..) (List.mem_cons_of_mem _ ha₂) hb1 hba₂
        exact hna a₂ ha₂ haeq

theorem allStates_nodup {p : Nat} : ∀ (n : Nat), (allStates p n).Nodup
  | 0 => by simp [allStates]
  | n + 1 => by
      simp only [allStates]
      refine nodup_flatMap_disj (List.nodup_finRange p) _ ?_ ?_
      · intro a _
        exact nodup_map_inj (prependState a) (fun _ _ h => (prependState_inj h).2) (allStates_nodup n)
      · intro a₁ a₂ b _ _ hb₁ hb₂
        obtain ⟨v₁, _, hv₁⟩ := List.mem_map.mp hb₁
        obtain ⟨v₂, _, hv₂⟩ := List.mem_map.mp hb₂
        exact (prependState_inj (hv₁.trans hv₂.symm)).1

theorem length_flatMap_const {α β : Type} (l : List α) (f : α → List β) (k : Nat)
    (hk : ∀ a ∈ l, (f a).length = k) : (l.flatMap f).length = l.length * k := by
  induction l with
  | nil => simp
  | cons a as ih =>
      simp only [List.flatMap_cons, List.length_append, List.length_cons, Nat.succ_mul]
      rw [hk a (List.mem_cons_self ..), ih (fun x hx => hk x (List.mem_cons_of_mem _ hx))]
      omega

theorem allStates_length {p : Nat} : ∀ (n : Nat), (allStates p n).length = p ^ n
  | 0 => by simp [allStates]
  | n + 1 => by
      simp only [allStates]
      rw [length_flatMap_const _ _ (p ^ n)]
      · rw [List.length_finRange, Nat.pow_succ, Nat.mul_comm]
      · intro a _
        rw [List.length_map, allStates_length n]

/-! ## General Counting and Pigeonhole Covering Lemmas -/

theorem mem_erase_of_ne {β : Type} [DecidableEq β] {x y : β} {l : List β}
    (hx : x ∈ l) (hne : x ≠ y) : x ∈ l.erase y := by
  induction l with
  | nil => cases hx
  | cons z zs ih =>
      simp only [List.erase_cons]
      by_cases hzy : z == y
      · simp only [hzy, ↓reduceIte]
        have hzeq : z = y := beq_iff_eq.mp hzy
        cases List.mem_cons.mp hx with
        | inl hxz => exact absurd (hxz.trans hzeq) hne
        | inr hxzs => exact hxzs
      · simp only [hzy, Bool.false_eq_true, ↓reduceIte, List.mem_cons]
        cases List.mem_cons.mp hx with
        | inl hxz => exact Or.inl hxz
        | inr hxzs => exact Or.inr (ih hxzs)

theorem erase_length_of_mem {β : Type} [DecidableEq β] {x : β} {l : List β} (hx : x ∈ l) :
    (l.erase x).length + 1 = l.length := by
  induction l with
  | nil => cases hx
  | cons z zs ih =>
      simp only [List.erase_cons]
      by_cases hzx : z == x
      · simp [hzx]
      · simp only [hzx, Bool.false_eq_true, ↓reduceIte, List.length_cons]
        have hzx' : z ≠ x := fun h => hzx (beq_iff_eq.mpr h)
        cases List.mem_cons.mp hx with
        | inl hxz => exact absurd hxz.symm hzx'
        | inr hxzs => have := ih hxzs; omega

theorem nodup_erase_of_nodup {β : Type} [DecidableEq β] {x : β} {l : List β}
    (hnd : l.Nodup) : (l.erase x).Nodup := by
  induction l with
  | nil => simp
  | cons z zs ih =>
      simp only [List.erase_cons]
      have hcons := List.nodup_cons.mp hnd
      by_cases hzx : z == x
      · simp [hzx, hcons.2]
      · simp only [hzx, Bool.false_eq_true, ↓reduceIte, List.nodup_cons]
        refine ⟨fun hm => hcons.1 (List.mem_of_mem_erase hm), ih hcons.2⟩

theorem nodup_length_le_of_subset {β : Type} [DecidableEq β] :
    ∀ (u v : List β), u.Nodup → (∀ x ∈ u, x ∈ v) → u.length ≤ v.length
  | [], _, _, _ => Nat.zero_le _
  | a :: as, v, hnd, hsub => by
      have hcons := List.nodup_cons.mp hnd
      have hav : a ∈ v := hsub a (List.mem_cons_self ..)
      have has_sub : ∀ x ∈ as, x ∈ v.erase a := fun x hx =>
        mem_erase_of_ne (hsub x (List.mem_cons_of_mem _ hx)) (fun heq => hcons.1 (heq ▸ hx))
      have ih := nodup_length_le_of_subset as (v.erase a) hcons.2 has_sub
      have her := erase_length_of_mem hav
      simp only [List.length_cons]
      omega

theorem nodup_length_lt_of_strict_subset {β : Type} [DecidableEq β]
    {u v : List β} (hnd : u.Nodup) (hsub : ∀ x ∈ u, x ∈ v) {y : β} (hyv : y ∈ v) (hyu : y ∉ u) :
    u.length + 1 ≤ v.length := by
  have hnd' : (y :: u).Nodup := List.nodup_cons.mpr ⟨hyu, hnd⟩
  have hsub' : ∀ x ∈ (y :: u), x ∈ v := fun x hx =>
    match List.mem_cons.mp hx with
    | Or.inl hxy => hxy ▸ hyv
    | Or.inr hxu => hsub x hxu
  exact nodup_length_le_of_subset (y :: u) v hnd' hsub'

/-- Pigeonhole on `Fin p`: any list shorter than `p` misses at least one element of `Fin p`. -/
theorem exists_not_mem_of_length_lt {p : Nat} (l : List (Fin p)) (hl : l.length < p) :
    ∃ x : Fin p, x ∉ l := by
  apply Classical.byContradiction
  intro hno
  have hall : ∀ x ∈ List.finRange p, x ∈ l := fun x _ =>
    Classical.byContradiction (fun hnx => hno ⟨x, hnx⟩)
  have hle := nodup_length_le_of_subset (List.finRange p) l (List.nodup_finRange p) hall
  rw [List.length_finRange] at hle
  omega

theorem mem_erase_append_both {β : Type} [DecidableEq β]
    (l₁ l₂ : List β) {x : β} (h1 : x ∈ l₁) (h2 : x ∈ l₂) :
    x ∈ (l₁ ++ l₂).erase x := by
  induction l₁ with
  | nil => cases h1
  | cons z zs ih =>
      simp only [List.cons_append, List.erase_cons]
      by_cases hzx : z == x
      · simp only [hzx, ↓reduceIte, List.mem_append]; exact Or.inr h2
      · simp only [hzx, Bool.false_eq_true, ↓reduceIte, List.mem_cons]
        have hzne : z ≠ x := fun h => hzx (beq_iff_eq.mpr h)
        cases List.mem_cons.mp h1 with
        | inl hxz => exact absurd hxz.symm hzne
        | inr hxzs => exact Or.inr (ih hxzs)

theorem mem_erase_append_right_erase {β : Type} [DecidableEq β]
    (l₁ l₂ : List β) {x : β} (h2 : x ∈ l₂.erase x) :
    x ∈ (l₁ ++ l₂).erase x := by
  induction l₁ with
  | nil => exact h2
  | cons z zs ih =>
      simp only [List.cons_append, List.erase_cons]
      by_cases hzx : z == x
      · simp only [hzx, ↓reduceIte, List.mem_append]; exact Or.inr (List.mem_of_mem_erase h2)
      · simp only [hzx, Bool.false_eq_true, ↓reduceIte, List.mem_cons]; exact Or.inr ih

theorem sum_map_le_mul {α : Type} (l : List α) (f : α → Nat) (B : Nat)
    (hB : ∀ c ∈ l, f c ≤ B) : (l.map f).sum ≤ l.length * B := by
  induction l with
  | nil => simp
  | cons a as ih =>
      simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.succ_mul]
      have ha := hB a (List.mem_cons_self ..)
      have hrest := ih (fun c hc => hB c (List.mem_cons_of_mem _ hc))
      omega

theorem card_le_of_cover {α β : Type} [DecidableEq β]
    (U : List β) (hU : U.Nodup) (L : List α) (nb : α → List β)
    (hcov : ∀ v ∈ U, ∃ c ∈ L, v ∈ nb c) (B : Nat) (hB : ∀ c ∈ L, (nb c).length ≤ B) :
    U.length ≤ L.length * B := by
  have hsub : ∀ v ∈ U, v ∈ L.flatMap nb := fun v hv => by
    obtain ⟨c, hcL, hvc⟩ := hcov v hv
    exact List.mem_flatMap.mpr ⟨c, hcL, hvc⟩
  have h1 := nodup_length_le_of_subset U (L.flatMap nb) hU hsub
  have h2 : (L.flatMap nb).length = (L.map (fun c => (nb c).length)).sum := by
    rw [List.length_flatMap]
  have h3 := sum_map_le_mul L (fun c => (nb c).length) B hB
  omega

/-- Strict sphere-packing bound: if some `v₀ ∈ U` is covered by two distinct elements of `L`,
    `U.length + 1 ≤ L.length * B`. -/
theorem card_lt_of_double_cover {α β : Type} [DecidableEq α] [DecidableEq β]
    (U : List β) (hU : U.Nodup) (L : List α) (hL : L.Nodup) (nb : α → List β)
    (hcov : ∀ v ∈ U, ∃ c ∈ L, v ∈ nb c)
    (v₀ : β) (_hv₀ : v₀ ∈ U) (c₁ c₂ : α) (hc₁ : c₁ ∈ L) (hc₂ : c₂ ∈ L) (hne : c₁ ≠ c₂)
    (hv1 : v₀ ∈ nb c₁) (hv2 : v₀ ∈ nb c₂) (B : Nat) (hB : ∀ c ∈ L, (nb c).length ≤ B) :
    U.length + 1 ≤ L.length * B := by
  have htwice : ∀ x ∈ U, x ∈ (L.flatMap nb).erase v₀ := by
    intro x hx
    by_cases hxv : x = v₀
    · subst hxv
      clear hx hU hcov _hv₀ B hB
      induction L with
      | nil => cases hc₁
      | cons a as ih =>
          simp only [List.flatMap_cons]
          have hcons := List.nodup_cons.mp hL
          by_cases ha1 : a = c₁
          · subst ha1
            have hc2_as : c₂ ∈ as := (List.mem_cons.mp hc₂).resolve_left hne.symm
            exact mem_erase_append_both (nb a) (as.flatMap nb) hv1
              (List.mem_flatMap.mpr ⟨c₂, hc2_as, hv2⟩)
          · by_cases ha2 : a = c₂
            · subst ha2
              have hc1_as : c₁ ∈ as := (List.mem_cons.mp hc₁).resolve_left hne
              exact mem_erase_append_both (nb a) (as.flatMap nb) hv2
                (List.mem_flatMap.mpr ⟨c₁, hc1_as, hv1⟩)
            · have hc1_as : c₁ ∈ as := (List.mem_cons.mp hc₁).resolve_left (fun e => ha1 e.symm)
              have hc2_as : c₂ ∈ as := (List.mem_cons.mp hc₂).resolve_left (fun e => ha2 e.symm)
              exact mem_erase_append_right_erase (nb a) (as.flatMap nb) (ih hcons.2 hc1_as hc2_as)
    · obtain ⟨c, hcL, hxc⟩ := hcov x hx
      exact mem_erase_of_ne (List.mem_flatMap.mpr ⟨c, hcL, hxc⟩) hxv
  have hv_flat : v₀ ∈ L.flatMap nb := List.mem_flatMap.mpr ⟨c₁, hc₁, hv1⟩
  have h1 := nodup_length_le_of_subset U ((L.flatMap nb).erase v₀) hU htwice
  have her := erase_length_of_mem hv_flat
  have h2 : (L.flatMap nb).length = (L.map (fun c => (nb c).length)).sum := by
    rw [List.length_flatMap]
  have h3 := sum_map_le_mul L (fun c => (nb c).length) B hB
  omega


/-! ## Section 1.2: Positive 1-Perfect Codes in `H_p^n` for `p ≤ 3 ∨ n ≤ 2` -/

/-- `H_1^n`: single vertex, trivial 1-perfect code. -/
theorem hanoi_perfectCode_p1 (n : Nat) :
    ∃ C : State 1 n → Prop, IsPerfectCode (HanoiAdj (p := 1) (n := n)) C := by
  refine ⟨fun _ => True, fun v => ⟨⟨v, trivial, closedNb_refl _ _⟩, fun c₁ c₂ _ _ _ _ => ?_⟩⟩
  funext i; exact Fin.eq_of_val_eq (by omega)

/-- `H_2^n` (`n ≥ 1`): states with smallest disc `0` on peg `0` form a 1-perfect code. -/
theorem hanoi_perfectCode_p2 {n : Nat} (hn : 1 ≤ n) :
    ∃ C : State 2 n → Prop, IsPerfectCode (HanoiAdj (p := 2) (n := n)) C := by
  let d0 : Fin n := ⟨0, hn⟩
  let z0 : Fin 2 := ⟨0, by omega⟩
  let z1 : Fin 2 := ⟨1, by omega⟩
  let C : State 2 n → Prop := fun v => v d0 = z0
  refine ⟨C, fun v => ⟨?_, ?_⟩⟩
  · by_cases hv : v d0 = z0
    · exact ⟨v, hv, closedNb_refl _ _⟩
    · refine ⟨setDisc v d0 z0, setDisc_self v d0 z0, Or.inr (hanoiAdj_symm ?_)⟩
      exact hanoiAdj_setDisc hv (fun j hj => absurd hj (Nat.not_lt_zero _))
  · intro c₁ c₂ hc1 h1 hc2 h2
    -- In `H_2^n`, only disc 0 can ever move because `Fin 2` has only 2 values
    have only_d0 : ∀ {x y : State 2 n}, ClosedNb HanoiAdj x y → ∀ i : Fin n, i ≠ d0 → x i = y i := by
      intro x y hxy i hi
      cases hxy with
      | inl heq => rw [heq]
      | inr hadj =>
          obtain ⟨d, hdne, heq, htop⟩ := hadj
          by_cases hd0 : d = d0
          · subst hd0; exact heq i hi
          · have h0lt : d0.val < d.val := Nat.pos_of_ne_zero (fun hz => hd0 (Fin.ext hz))
            have hnt := htop d0 h0lt
            have hx0 : (x d0).val < 2 := (x d0).isLt
            have hxd : (x d).val < 2 := (x d).isLt
            have hyd : (y d).val < 2 := (y d).isLt
            exfalso
            have h1' : (x d0).val ≠ (x d).val := fun e => hnt.1 (Fin.eq_of_val_eq e)
            have h2' : (x d0).val ≠ (y d).val := fun e => hnt.2 (Fin.eq_of_val_eq e)
            have h3' : (x d).val ≠ (y d).val := fun e => hdne (Fin.eq_of_val_eq e)
            omega
    funext i
    by_cases hi : i = d0
    · subst hi; exact hc1.trans hc2.symm
    · exact (only_d0 h1 i hi).trans (only_d0 h2 i hi).symm

/-- Prefix parity of occurrences of peg `k : Fin 3` among discs `0 .. m - 1`. -/
def parityPrefix {n : Nat} (k : Fin 3) (v : State 3 n) : (m : Nat) → m ≤ n → Bool
  | 0, _ => false
  | m + 1, hm =>
      let prev := parityPrefix k v m (Nat.le_of_lt hm)
      if v ⟨m, hm⟩ = k then !prev else prev

def parity3 {n : Nat} (k : Fin 3) (v : State 3 n) : Bool :=
  parityPrefix k v n (Nat.le_refl n)

theorem parityPrefix_congr {n : Nat} (k : Fin 3) (u v : State 3 n) (m : Nat) (hm : m ≤ n)
    (h : ∀ j : Fin n, j.val < m → u j = v j) :
    parityPrefix k u m hm = parityPrefix k v m hm := by
  induction m with
  | zero => rfl
  | succ m ih =>
      simp only [parityPrefix]
      rw [ih (Nat.le_of_lt hm) (fun j hj => h j (Nat.lt_succ_of_lt hj))]
      rw [h ⟨m, hm⟩ (Nat.lt_succ_self m)]

theorem parityPrefix_setDisc_same {n : Nat} (k : Fin 3) (v : State 3 n) (d : Fin n) (b : Fin 3)
    (hk1 : k ≠ v d) (hk2 : k ≠ b) :
    ∀ m (hm : m ≤ n), parityPrefix k (setDisc v d b) m hm = parityPrefix k v m hm := by
  intro m
  induction m with
  | zero => intro _; rfl
  | succ m ih =>
      intro hm
      simp only [parityPrefix]
      rw [ih (Nat.le_of_lt hm)]
      by_cases hmd : ⟨m, hm⟩ = d
      · have hne1 : setDisc v d b ⟨m, hm⟩ ≠ k := by
          rw [hmd, setDisc_self]; exact hk2.symm
        have hne2 : v ⟨m, hm⟩ ≠ k := by
          rw [hmd]; exact hk1.symm
        simp [hne1, hne2]
      · rw [setDisc_ne v hmd b]

theorem parityPrefix_setDisc_diff {n : Nat} (k : Fin 3) (v : State 3 n) (d : Fin n) (b : Fin 3)
    (hvb : v d ≠ b) (hk : k = v d ∨ k = b) :
    ∀ m (hm : m ≤ n),
      parityPrefix k (setDisc v d b) m hm =
        if d.val < m then !(parityPrefix k v m hm) else parityPrefix k v m hm := by
  intro m
  induction m with
  | zero => intro _; simp [parityPrefix]
  | succ m ih =>
      intro hm
      simp only [parityPrefix]
      have ih' := ih (Nat.le_of_lt hm)
      by_cases hmd : ⟨m, hm⟩ = d
      · have hd_eq : d.val = m := by rw [← hmd]
        have hnlt : ¬ d.val < m := by omega
        have hlt : d.val < m + 1 := by omega
        simp only [hnlt, ↓reduceIte] at ih'
        simp only [hlt, ↓reduceIte, ih']
        rw [hmd, setDisc_self]
        cases hk with
        | inl hkd =>
            have hkb : b ≠ k := by rw [hkd]; exact hvb.symm
            simp [hkd.symm, hkb]
        | inr hkb =>
            have hkd : v d ≠ k := by rw [hkb]; exact hvb
            simp [hkb.symm, hkd]
      · have hne_val : d.val ≠ m := fun e => hmd (Fin.eq_of_val_eq e.symm)
        have hlt_iff : d.val < m + 1 ↔ d.val < m := by omega
        rw [setDisc_ne v hmd b, ih']
        by_cases hlt : d.val < m
        · have hlt' : d.val < m + 1 := hlt_iff.mpr hlt
          simp only [hlt, hlt', ↓reduceIte]
          by_cases hvk : v ⟨m, hm⟩ = k <;> simp [hvk]
        · have hlt' : ¬ d.val < m + 1 := fun h => hlt (hlt_iff.mp h)
          simp [hlt, hlt']

theorem exists_of_parityPrefix_true {n : Nat} (k : Fin 3) (v : State 3 n) :
    ∀ m (hm : m ≤ n), parityPrefix k v m hm = true → ∃ i : Fin n, i.val < m ∧ v i = k := by
  intro m
  induction m with
  | zero => intro _ h; cases h
  | succ m ih =>
      intro hm htrue
      simp only [parityPrefix] at htrue
      by_cases hcur : v ⟨m, hm⟩ = k
      · exact ⟨⟨m, hm⟩, Nat.lt_succ_self m, hcur⟩
      · simp only [hcur, ↓reduceIte] at htrue
        obtain ⟨i, hi, hiv⟩ := ih (Nat.le_of_lt hm) htrue
        exact ⟨i, Nat.lt_succ_of_lt hi, hiv⟩

/-- Minimum disc on pegs `a` or `b`. -/
theorem min_disc_on_pair {n : Nat} (a b : Fin 3) (v : State 3 n)
    (hex : ∃ i : Fin n, v i = a ∨ v i = b) :
    ∃ d : Fin n, (v d = a ∨ v d = b) ∧ ∀ j : Fin n, j.val < d.val → v j ≠ a ∧ v j ≠ b := by
  have aux : ∀ k : Nat, (∃ i : Fin n, i.val < k ∧ (v i = a ∨ v i = b)) →
      ∃ d : Fin n, (v d = a ∨ v d = b) ∧ ∀ j : Fin n, j.val < d.val → v j ≠ a ∧ v j ≠ b := by
    intro k
    induction k with
    | zero => intro ⟨i, hi, _⟩; exact absurd hi (Nat.not_lt_zero _)
    | succ k ih =>
        intro hk
        by_cases hprev : ∃ i : Fin n, i.val < k ∧ (v i = a ∨ v i = b)
        · exact ih hprev
        · obtain ⟨i, hik, hiv⟩ := hk
          have hieq : i.val = k := by
            by_cases h : i.val < k
            · exact absurd ⟨i, h, hiv⟩ hprev
            · omega
          refine ⟨i, hiv, fun j hj => ?_⟩
          have hjk : j.val < k := by omega
          constructor <;> intro heq
          · exact hprev ⟨j, hjk, Or.inl heq⟩
          · exact hprev ⟨j, hjk, Or.inr heq⟩
  obtain ⟨i, hi⟩ := hex
  exact aux n ⟨i, i.isLt, hi⟩

/-- Cull–Nelson 1-perfect code for `H_3^n`: even parity on pegs `1` and `2`. -/
def hanoiCode3 {n : Nat} (v : State 3 n) : Prop :=
  parity3 ⟨1, by omega⟩ v = false ∧ parity3 ⟨2, by omega⟩ v = false

theorem hanoiCode3_perfect (n : Nat) :
    IsPerfectCode (HanoiAdj (p := 3) (n := n)) hanoiCode3 := by
  let p0 : Fin 3 := ⟨0, by omega⟩
  let p1 : Fin 3 := ⟨1, by omega⟩
  let p2 : Fin 3 := ⟨2, by omega⟩
  have fin3_pair : ∀ x₁ y₁ x₂ y₂ : Fin 3, x₁ ≠ y₁ → x₂ ≠ y₂ →
      ((x₁ = p1 ∨ y₁ = p1) ↔ (x₂ = p1 ∨ y₂ = p1)) →
      ((x₁ = p2 ∨ y₁ = p2) ↔ (x₂ = p2 ∨ y₂ = p2)) →
      (x₁ = x₂ ∧ y₁ = y₂) ∨ (x₁ = y₂ ∧ y₁ = x₂) := by
    rintro ⟨a, ha⟩ ⟨b, hb⟩ ⟨c, hc⟩ ⟨d, hd⟩ hne1 hne2 hb1 hb2
    have h1 : (a = 1 ∨ b = 1) ↔ (c = 1 ∨ d = 1) := by
      simpa [Fin.ext_iff, p1] using hb1
    have h2 : (a = 2 ∨ b = 2) ↔ (c = 2 ∨ d = 2) := by
      simpa [Fin.ext_iff, p2] using hb2
    have hne1' : a ≠ b := fun e => hne1 (Fin.eq_of_val_eq e)
    have hne2' : c ≠ d := fun e => hne2 (Fin.eq_of_val_eq e)
    simp only [Fin.ext_iff]
    omega
  intro v
  refine ⟨?_, ?_⟩
  · -- Existence of codeword in closed neighborhood of `v`
    cases h1 : parity3 p1 v <;> cases h2 : parity3 p2 v
    · exact ⟨v, ⟨h1, h2⟩, closedNb_refl _ _⟩
    · -- (false, true): move smallest disc on `{p0, p2}`
      obtain ⟨i, _, hi2⟩ := exists_of_parityPrefix_true p2 v n (Nat.le_refl n) h2
      obtain ⟨d, hd, hmin⟩ := min_disc_on_pair p0 p2 v ⟨i, Or.inr hi2⟩
      let target := if v d = p0 then p2 else p0
      have hne : v d ≠ target := by
        cases hd with
        | inl h => simp [target, h]; decide
        | inr h => simp [target, h]; decide
      have hadj : HanoiAdj v (setDisc v d target) := hanoiAdj_setDisc hne (fun j hj => by
        have hm := hmin j hj
        cases hd with
        | inl h => simp [target, h]; exact ⟨hm.1, hm.2⟩
        | inr h => simp [target, h]; exact ⟨hm.2, hm.1⟩)
      have hc1 : parity3 p1 (setDisc v d target) = false := by
        unfold parity3
        have hk1 : p1 ≠ v d := by
          cases hd with
          | inl h => rw [h]; decide
          | inr h => rw [h]; decide
        have hk2 : p1 ≠ target := by
          cases hd with
          | inl h => simp [target, h]; decide
          | inr h => simp [target, h]; decide
        rw [parityPrefix_setDisc_same p1 v d target hk1 hk2 n (Nat.le_refl n)]
        exact h1
      have hc2 : parity3 p2 (setDisc v d target) = false := by
        unfold parity3
        have hk : p2 = v d ∨ p2 = target := by
          cases hd with
          | inl h => right; simp [target, h]
          | inr h => left; exact h.symm
        rw [parityPrefix_setDisc_diff p2 v d target hne hk n (Nat.le_refl n)]
        simp [d.isLt, parity3] at *
        exact h2
      exact ⟨setDisc v d target, ⟨hc1, hc2⟩, Or.inr (hanoiAdj_symm hadj)⟩
    · -- (true, false): move smallest disc on `{p0, p1}`
      obtain ⟨i, _, hi1⟩ := exists_of_parityPrefix_true p1 v n (Nat.le_refl n) h1
      obtain ⟨d, hd, hmin⟩ := min_disc_on_pair p0 p1 v ⟨i, Or.inr hi1⟩
      let target := if v d = p0 then p1 else p0
      have hne : v d ≠ target := by
        cases hd with
        | inl h => simp [target, h]; decide
        | inr h => simp [target, h]; decide
      have hadj : HanoiAdj v (setDisc v d target) := hanoiAdj_setDisc hne (fun j hj => by
        have hm := hmin j hj
        cases hd with
        | inl h => simp [target, h]; exact ⟨hm.1, hm.2⟩
        | inr h => simp [target, h]; exact ⟨hm.2, hm.1⟩)
      have hc1 : parity3 p1 (setDisc v d target) = false := by
        unfold parity3
        have hk : p1 = v d ∨ p1 = target := by
          cases hd with
          | inl h => right; simp [target, h]
          | inr h => left; exact h.symm
        rw [parityPrefix_setDisc_diff p1 v d target hne hk n (Nat.le_refl n)]
        simp [d.isLt, parity3] at *
        exact h1
      have hc2 : parity3 p2 (setDisc v d target) = false := by
        unfold parity3
        have hk1 : p2 ≠ v d := by
          cases hd with
          | inl h => rw [h]; decide
          | inr h => rw [h]; decide
        have hk2 : p2 ≠ target := by
          cases hd with
          | inl h => simp [target, h]; decide
          | inr h => simp [target, h]; decide
        rw [parityPrefix_setDisc_same p2 v d target hk1 hk2 n (Nat.le_refl n)]
        exact h2
      exact ⟨setDisc v d target, ⟨hc1, hc2⟩, Or.inr (hanoiAdj_symm hadj)⟩
    · -- (true, true): move smallest disc on `{p1, p2}`
      obtain ⟨i, _, hi1⟩ := exists_of_parityPrefix_true p1 v n (Nat.le_refl n) h1
      obtain ⟨d, hd, hmin⟩ := min_disc_on_pair p1 p2 v ⟨i, Or.inl hi1⟩
      let target := if v d = p1 then p2 else p1
      have hne : v d ≠ target := by
        cases hd with
        | inl h => simp only [target, h, ↓reduceIte]; decide
        | inr h =>
            have hne12 : p2 ≠ p1 := by decide
            simp only [target, h, hne12, ↓reduceIte]; decide
      have hadj : HanoiAdj v (setDisc v d target) := hanoiAdj_setDisc hne (fun j hj => by
        have hm := hmin j hj
        cases hd with
        | inl h => simp only [target, h, ↓reduceIte]; exact ⟨hm.1, hm.2⟩
        | inr h =>
            have hne12 : p2 ≠ p1 := by decide
            simp only [target, h, hne12, ↓reduceIte]; exact ⟨hm.2, hm.1⟩)
      have hc1 : parity3 p1 (setDisc v d target) = false := by
        unfold parity3
        have hk : p1 = v d ∨ p1 = target := by
          cases hd with
          | inl h => left; exact h.symm
          | inr h =>
              have hne12 : p2 ≠ p1 := by decide
              right; simp only [target, h, hne12, ↓reduceIte]
        rw [parityPrefix_setDisc_diff p1 v d target hne hk n (Nat.le_refl n)]
        simp [d.isLt, parity3] at *
        exact h1
      have hc2 : parity3 p2 (setDisc v d target) = false := by
        unfold parity3
        have hk : p2 = v d ∨ p2 = target := by
          cases hd with
          | inl h => right; simp only [target, h, ↓reduceIte]
          | inr h => left; exact h.symm
        rw [parityPrefix_setDisc_diff p2 v d target hne hk n (Nat.le_refl n)]
        simp [d.isLt, parity3] at *
        exact h2
      exact ⟨setDisc v d target, ⟨hc1, hc2⟩, Or.inr (hanoiAdj_symm hadj)⟩
  · -- Uniqueness of codeword in closed neighborhood of `v`
    have adj_parity : ∀ {x c : State 3 n}, hanoiCode3 c →
        ∀ {d}, x d ≠ c d → (∀ i, i ≠ d → x i = c i) →
        (parity3 p1 x = (if (x d = p1 ∨ c d = p1) then true else false) ∧
         parity3 p2 x = (if (x d = p2 ∨ c d = p2) then true else false)) := by
      intro x c ⟨hc1, hc2⟩ d hne heq
      have hset : c = setDisc x d (c d) := by
        funext i
        by_cases hi : i = d
        · subst hi; simp [setDisc]
        · rw [setDisc_ne x hi (c d)]; exact (heq i hi).symm
      rw [hset] at hc1 hc2
      constructor
      · by_cases hmem : x d = p1 ∨ c d = p1
        · have hk : p1 = x d ∨ p1 = c d := Or.elim hmem (fun e => Or.inl e.symm) (fun e => Or.inr e.symm)
          have := parityPrefix_setDisc_diff p1 x d (c d) hne hk n (Nat.le_refl n)
          simp only [d.isLt, ↓reduceIte] at this
          unfold parity3 at hc1 ⊢
          rw [this] at hc1
          simp [hmem]; cases hp1v : parityPrefix p1 x n (Nat.le_refl n) <;> simp [hp1v] at hc1 ⊢
        · have h1a : p1 ≠ x d := fun e => hmem (Or.inl e.symm)
          have h1b : p1 ≠ c d := fun e => hmem (Or.inr e.symm)
          have := parityPrefix_setDisc_same p1 x d (c d) h1a h1b n (Nat.le_refl n)
          unfold parity3 at hc1 ⊢
          rw [this] at hc1; simp [hmem, hc1]
      · by_cases hmem : x d = p2 ∨ c d = p2
        · have hk : p2 = x d ∨ p2 = c d := Or.elim hmem (fun e => Or.inl e.symm) (fun e => Or.inr e.symm)
          have := parityPrefix_setDisc_diff p2 x d (c d) hne hk n (Nat.le_refl n)
          simp only [d.isLt, ↓reduceIte] at this
          unfold parity3 at hc2 ⊢
          rw [this] at hc2
          simp [hmem]; cases hp2v : parityPrefix p2 x n (Nat.le_refl n) <;> simp [hp2v] at hc2 ⊢
        · have h2a : p2 ≠ x d := fun e => hmem (Or.inl e.symm)
          have h2b : p2 ≠ c d := fun e => hmem (Or.inr e.symm)
          have := parityPrefix_setDisc_same p2 x d (c d) h2a h2b n (Nat.le_refl n)
          unfold parity3 at hc2 ⊢
          rw [this] at hc2; simp [hmem, hc2]
    have not_adj_code3 : ∀ {x y : State 3 n}, hanoiCode3 x → hanoiCode3 y → ¬ HanoiAdj x y := by
      intro x y hx hy hadj
      obtain ⟨d, hdne, hdeq, _⟩ := hadj
      have hp := adj_parity hy hdne hdeq
      have h1f := hx.1
      have h2f := hx.2
      rw [h1f, h2f] at hp
      have hx_ne1 : x d ≠ p1 := by intro h; simp [h] at hp
      have hx_ne2 : x d ≠ p2 := by intro h; simp [h] at hp
      have hy_ne1 : y d ≠ p1 := by intro h; simp [h] at hp
      have hy_ne2 : y d ≠ p2 := by intro h; simp [h] at hp
      have hxv : (x d).val < 3 := (x d).isLt
      have hyv : (y d).val < 3 := (y d).isLt
      have hx1 : (x d).val ≠ 1 := fun e => hx_ne1 (Fin.ext e)
      have hx2 : (x d).val ≠ 2 := fun e => hx_ne2 (Fin.ext e)
      have hy1 : (y d).val ≠ 1 := fun e => hy_ne1 (Fin.ext e)
      have hy2 : (y d).val ≠ 2 := fun e => hy_ne2 (Fin.ext e)
      exact hdne (Fin.ext (by omega))
    intro c₁ c₂ hc₁ hnb1 hc₂ hnb2
    cases hnb1 with
    | inl e1 =>
        cases hnb2 with
        | inl e2 => exact e1.trans e2.symm
        | inr hadj2 =>
            rw [← e1] at hadj2
            exact absurd (hanoiAdj_symm hadj2) (not_adj_code3 hc₁ hc₂)
    | inr hadj1 =>
        cases hnb2 with
        | inl e2 =>
            rw [← e2] at hadj1
            exact absurd (hanoiAdj_symm hadj1) (not_adj_code3 hc₂ hc₁)
        | inr hadj2 =>
            obtain ⟨d₁, hd1ne, hd1eq, hd1top⟩ := hanoiAdj_symm hadj1
            obtain ⟨d₂, hd2ne, hd2eq, hd2top⟩ := hanoiAdj_symm hadj2
            have hp1 := adj_parity hc₁ hd1ne hd1eq
            have hp2 := adj_parity hc₂ hd2ne hd2eq
            have b1 : (v d₁ = p1 ∨ c₁ d₁ = p1) ↔ (v d₂ = p1 ∨ c₂ d₂ = p1) := by
              have e := hp1.1.symm.trans hp2.1
              by_cases p : v d₁ = p1 ∨ c₁ d₁ = p1 <;> by_cases q : v d₂ = p1 ∨ c₂ d₂ = p1 <;> simp [p, q] at e ⊢
            have b2 : (v d₁ = p2 ∨ c₁ d₁ = p2) ↔ (v d₂ = p2 ∨ c₂ d₂ = p2) := by
              have e := hp1.2.symm.trans hp2.2
              by_cases p : v d₁ = p2 ∨ c₁ d₁ = p2 <;> by_cases q : v d₂ = p2 ∨ c₂ d₂ = p2 <;> simp [p, q] at e ⊢
            have same_pair := fin3_pair (v d₁) (c₁ d₁) (v d₂) (c₂ d₂) hd1ne hd2ne b1 b2
            have hd_eq : d₁ = d₂ := by
              by_cases hlt1 : d₁.val < d₂.val
              · have ht := hd2top d₁ hlt1
                cases same_pair with
                | inl h => exact absurd h.1 ht.1
                | inr h => exact absurd h.1 ht.2
              · by_cases hlt2 : d₂.val < d₁.val
                · have ht := hd1top d₂ hlt2
                  cases same_pair with
                  | inl h => exact absurd h.1.symm ht.1
                  | inr h => exact absurd h.2.symm ht.2
                · exact Fin.eq_of_val_eq (by omega)
            subst hd_eq
            have hc_val : c₁ d₁ = c₂ d₁ := by
              cases same_pair with
              | inl h => exact h.2
              | inr h => exact h.2.trans h.1
            funext i
            by_cases hi : i = d₁
            · subst hi; exact hc_val
            · exact (hd1eq i hi).symm.trans (hd2eq i hi)

theorem hanoi_perfectCode_p3 (n : Nat) :
    ∃ C : State 3 n → Prop, IsPerfectCode (HanoiAdj (p := 3) (n := n)) C :=
  ⟨hanoiCode3, hanoiCode3_perfect n⟩

/-- `H_p^1` (`1 ≤ p`) is complete graph `K_p`, so any singleton state is a 1-perfect code. -/
theorem hanoi_perfectCode_n1 {p : Nat} (hp : 1 ≤ p) :
    ∃ C : State p 1 → Prop, IsPerfectCode (HanoiAdj (p := p) (n := 1)) C := by
  let z0 : Fin p := ⟨0, hp⟩
  let C : State p 1 → Prop := fun v => v ⟨0, by omega⟩ = z0
  refine ⟨C, fun v => ⟨?_, ?_⟩⟩
  · by_cases hv : v ⟨0, by omega⟩ = z0
    · exact ⟨v, hv, closedNb_refl _ _⟩
    · refine ⟨fun _ => z0, rfl, Or.inr ⟨⟨0, by omega⟩, fun h => hv h.symm, ?_, ?_⟩⟩
      · intro i hi; exfalso; exact hi (Fin.ext (by have := i.isLt; omega))
      · intro j hj; exact absurd hj (Nat.not_lt_zero _)
  · intro c₁ c₂ hc1 _ hc2 _
    funext i
    have hi : i = (⟨0, Nat.zero_lt_one⟩ : Fin 1) :=
      Fin.ext (Nat.eq_zero_of_le_zero (Nat.le_of_lt_succ i.isLt))
    rw [hi]
    exact hc1.trans hc2.symm

/-- `H_p^2` (`1 ≤ p`): the `p` extreme states `fun _ => a` form a 1-perfect code. -/
theorem hanoi_perfectCode_n2 {p : Nat} (_hp : 1 ≤ p) :
    ∃ C : State p 2 → Prop, IsPerfectCode (HanoiAdj (p := p) (n := 2)) C := by
  let d0 : Fin 2 := ⟨0, by omega⟩
  let d1 : Fin 2 := ⟨1, by omega⟩
  let C : State p 2 → Prop := fun v => v d0 = v d1
  refine ⟨C, fun v => ⟨?_, ?_⟩⟩
  · by_cases hv : v d0 = v d1
    · exact ⟨v, hv, closedNb_refl _ _⟩
    · refine ⟨setDisc v d0 (v d1), ?_, Or.inr (hanoiAdj_symm ?_)⟩
      · change setDisc v d0 (v d1) d0 = setDisc v d0 (v d1) d1
        rw [setDisc_self, setDisc_ne v (by simp [d0, d1, Fin.ext_iff] : d1 ≠ d0)]
      · exact hanoiAdj_setDisc hv (fun j hj => absurd hj (Nat.not_lt_zero _))
  · have ext_nb : ∀ {c v : State p 2}, c d0 = c d1 → ClosedNb HanoiAdj c v → c d1 = v d1 := by
      intro c v hc hnb
      cases hnb with
      | inl heq => rw [heq]
      | inr hadj =>
          obtain ⟨d, hdne, heq, htop⟩ := hadj
          by_cases hd : d = d1
          · subst hd
            have hnt := (htop d0 (by simp [d0, d1])).1
            exact absurd hc hnt
          · exact heq d1 (Ne.symm hd)
    intro c₁ c₂ hc1 hnb1 hc2 hnb2
    have h1 := ext_nb hc1 hnb1
    have h2 := ext_nb hc2 hnb2
    funext i
    have : i = d0 ∨ i = d1 := by rcases i with ⟨iv, hi⟩; simp [d0, d1, Fin.ext_iff]; omega
    cases this with
    | inl hi => subst hi; exact hc1.trans (h1.trans h2.symm |>.trans hc2.symm)
    | inr hi => subst hi; exact h1.trans h2.symm

/-- Uniqueness for `H_p^2` (`p ≥ 3`): every 1-perfect code consists of the extreme states. -/
theorem hanoi_perfectCode_n2_unique {p : Nat} (hp : 3 ≤ p)
    {C : State p 2 → Prop} (hC : IsPerfectCode (HanoiAdj (p := p) (n := 2)) C) :
    ∀ v : State p 2, C v → v ⟨0, by omega⟩ = v ⟨1, by omega⟩ := by
  let d0 : Fin 2 := ⟨0, by omega⟩
  let d1 : Fin 2 := ⟨1, by omega⟩
  intro v hvC
  apply Classical.byContradiction
  intro hne
  obtain ⟨c, hcn⟩ := exists_not_mem_of_length_lt [v d0, v d1] (by simp; omega)
  have hc0 : c ≠ v d0 := fun h => hcn (by simp [h])
  have hc1 : c ≠ v d1 := fun h => hcn (by simp [h])
  let w_cc : State p 2 := fun _ => c
  obtain ⟨u, huC, huc⟩ := (hC w_cc).1
  have hu1 : u d1 = c := by
    cases huc with
    | inl e => rw [e]
    | inr hadj =>
        obtain ⟨d, _, heq, htop⟩ := hadj
        by_cases hd : d = d1
        · subst hd
          have h0eq : u d0 = w_cc d0 := heq d0 (by simp [d0, d1, Fin.ext_iff])
          have hnt := (htop d0 (by simp [d0, d1])).2
          exact absurd (h0eq.trans rfl) hnt
        · rw [heq d1 (Ne.symm hd)]
  let bridge : State p 2 := setDisc v d1 c
  have hbridge_v : ClosedNb (HanoiAdj (p := p) (n := 2)) v bridge := Or.inr <|
    hanoiAdj_setDisc hc1.symm (fun j hj => by
      have hjv : j.val < 1 := by dsimp [d1] at hj; exact hj
      have hj0 : j = d0 := Fin.ext (by dsimp [d0]; omega)
      rw [hj0]; exact ⟨hne, hc0.symm⟩)
  have hbridge_u : ClosedNb (HanoiAdj (p := p) (n := 2)) u bridge := by
    by_cases hu0 : u d0 = v d0
    · left
      funext i
      have : i = d0 ∨ i = d1 := by rcases i with ⟨iv, hi⟩; simp [d0, d1, Fin.ext_iff]; omega
      cases this with
      | inl hi => subst hi; rw [hu0]; simp [bridge, setDisc_ne _ (by simp [d0, d1, Fin.ext_iff] : d0 ≠ d1)]
      | inr hi => subst hi; rw [hu1]; simp [bridge, setDisc_self]
    · right
      refine ⟨d0, ?_, ?_, fun j hj => absurd hj (Nat.not_lt_zero _)⟩
      · simpa [bridge, setDisc, d0, d1] using hu0
      · intro i hi
        have hid1 : i = d1 := by rcases i with ⟨iv, hii⟩; simp [d0, d1, Fin.ext_iff] at hi ⊢; omega
        subst hid1; simp [bridge, setDisc, hu1]
  have huv := (hC bridge).2 v u hvC hbridge_v huC hbridge_u
  rw [← huv] at hu1
  exact hc1 hu1.symm

/-! ## Section 1.3: Universal Impossibility of 1-Perfect Codes in `H_p^n` (`p ≥ 4, n ≥ 3`) -/

def constState {p n : Nat} (z : Fin p) : State p n := fun _ => z

def st3 {p n : Nat} (a b c z : Fin p) : State p n :=
  fun i => if i.val = 0 then a else if i.val = 1 then b else if i.val = 2 then c else z

def st4 {p n : Nat} (a b c d z : Fin p) : State p n :=
  fun i => if i.val = 0 then a else if i.val = 1 then b else if i.val = 2 then c else if i.val = 3 then d else z

theorem st3_at_0 {p n : Nat} {i : Fin n} (hi : i.val = 0) (a b c z : Fin p) :
    st3 a b c z i = a := by simp [st3, hi]
theorem st3_at_1 {p n : Nat} {i : Fin n} (hi : i.val = 1) (a b c z : Fin p) :
    st3 a b c z i = b := by simp [st3, hi]
theorem st3_at_2 {p n : Nat} {i : Fin n} (hi : i.val = 2) (a b c z : Fin p) :
    st3 a b c z i = c := by simp [st3, hi]
theorem st3_tail {p n : Nat} (a b c z : Fin p) {i : Fin n} (hi : 3 ≤ i.val) :
    st3 a b c z i = z := by
  have h0 : i.val ≠ 0 := by omega
  have h1 : i.val ≠ 1 := by omega
  have h2 : i.val ≠ 2 := by omega
  simp [st3, h0, h1, h2]

theorem st3_ext {p n : Nat} (hn : 3 ≤ n) {u : State p n} {a b c z : Fin p}
    (h0 : u ⟨0, Nat.lt_of_lt_of_le (by decide) hn⟩ = a)
    (h1 : u ⟨1, Nat.lt_of_lt_of_le (by decide) hn⟩ = b)
    (h2 : u ⟨2, Nat.lt_of_lt_of_le (by decide) hn⟩ = c)
    (ht : ∀ i : Fin n, 3 ≤ i.val → u i = z) : u = st3 a b c z := by
  funext i
  by_cases i0 : i.val = 0
  · have hi : i = ⟨0, Nat.lt_of_lt_of_le (by decide) hn⟩ := Fin.ext i0
    rw [hi, h0, st3_at_0 rfl]
  · by_cases i1 : i.val = 1
    · have hi : i = ⟨1, Nat.lt_of_lt_of_le (by decide) hn⟩ := Fin.ext i1
      rw [hi, h1, st3_at_1 rfl]
    · by_cases i2 : i.val = 2
      · have hi : i = ⟨2, Nat.lt_of_lt_of_le (by decide) hn⟩ := Fin.ext i2
        rw [hi, h2, st3_at_2 rfl]
      · rw [ht i (by omega), st3_tail a b c z (by omega)]

theorem st4_at_0 {p n : Nat} {i : Fin n} (hi : i.val = 0) (a b c d z : Fin p) :
    st4 a b c d z i = a := by simp [st4, hi]
theorem st4_at_1 {p n : Nat} {i : Fin n} (hi : i.val = 1) (a b c d z : Fin p) :
    st4 a b c d z i = b := by simp [st4, hi]
theorem st4_at_2 {p n : Nat} {i : Fin n} (hi : i.val = 2) (a b c d z : Fin p) :
    st4 a b c d z i = c := by simp [st4, hi]
theorem st4_at_3 {p n : Nat} {i : Fin n} (hi : i.val = 3) (a b c d z : Fin p) :
    st4 a b c d z i = d := by simp [st4, hi]
theorem st4_tail {p n : Nat} (a b c d z : Fin p) {i : Fin n} (hi : 4 ≤ i.val) :
    st4 a b c d z i = z := by
  have h0 : i.val ≠ 0 := by omega
  have h1 : i.val ≠ 1 := by omega
  have h2 : i.val ≠ 2 := by omega
  have h3 : i.val ≠ 3 := by omega
  simp [st4, h0, h1, h2, h3]

theorem st4_ext {p n : Nat} (hn : 4 ≤ n) {u : State p n} {a b c d z : Fin p}
    (h0 : u ⟨0, Nat.lt_of_lt_of_le (by decide) hn⟩ = a)
    (h1 : u ⟨1, Nat.lt_of_lt_of_le (by decide) hn⟩ = b)
    (h2 : u ⟨2, Nat.lt_of_lt_of_le (by decide) hn⟩ = c)
    (h3 : u ⟨3, Nat.lt_of_lt_of_le (by decide) hn⟩ = d)
    (ht : ∀ i : Fin n, 4 ≤ i.val → u i = z) : u = st4 a b c d z := by
  funext i
  by_cases i0 : i.val = 0
  · have hi : i = ⟨0, Nat.lt_of_lt_of_le (by decide) hn⟩ := Fin.ext i0
    rw [hi, h0, st4_at_0 rfl]
  · by_cases i1 : i.val = 1
    · have hi : i = ⟨1, Nat.lt_of_lt_of_le (by decide) hn⟩ := Fin.ext i1
      rw [hi, h1, st4_at_1 rfl]
    · by_cases i2 : i.val = 2
      · have hi : i = ⟨2, Nat.lt_of_lt_of_le (by decide) hn⟩ := Fin.ext i2
        rw [hi, h2, st4_at_2 rfl]
      · by_cases i3 : i.val = 3
        · have hi : i = ⟨3, Nat.lt_of_lt_of_le (by decide) hn⟩ := Fin.ext i3
          rw [hi, h3, st4_at_3 rfl]
        · rw [ht i (by omega), st4_tail a b c d z (by omega)]

theorem st3_closedNb_d0 {p n : Nat} (hn : 3 ≤ n) (a b c z x : Fin p) :
    ClosedNb (HanoiAdj (p := p) (n := n)) (st3 a b c z) (st3 x b c z) := by
  let d0 : Fin n := ⟨0, Nat.lt_of_lt_of_le (by decide) hn⟩
  have heq : st3 x b c z = setDisc (st3 a b c z) d0 x := by
    symm; apply st3_ext hn
    · exact setDisc_self (st3 a b c z) d0 x
    · rw [setDisc_ne _ (by simp [d0, Fin.ext_iff]), st3_at_1 rfl]
    · rw [setDisc_ne _ (by simp [d0, Fin.ext_iff]), st3_at_2 rfl]
    · intro i hi; rw [setDisc_ne _ (by simp [d0, Fin.ext_iff]; omega), st3_tail a b c z hi]
  rw [heq]
  exact closedNb_setDisc (st3 a b c z) (fun j hj => absurd hj (Nat.not_lt_zero _))

theorem st3_closedNb_d1 {p n : Nat} (hn : 3 ≤ n) {a b c z y : Fin p} (hab : a ≠ b) (hay : a ≠ y) :
    ClosedNb (HanoiAdj (p := p) (n := n)) (st3 a b c z) (st3 a y c z) := by
  let d1 : Fin n := ⟨1, Nat.lt_of_lt_of_le (by decide) hn⟩
  have heq : st3 a y c z = setDisc (st3 a b c z) d1 y := by
    symm; apply st3_ext hn
    · rw [setDisc_ne _ (by simp [d1, Fin.ext_iff]), st3_at_0 rfl]
    · exact setDisc_self (st3 a b c z) d1 y
    · rw [setDisc_ne _ (by simp [d1, Fin.ext_iff]), st3_at_2 rfl]
    · intro i hi; rw [setDisc_ne _ (by simp [d1, Fin.ext_iff]; omega), st3_tail a b c z hi]
  rw [heq]
  exact closedNb_setDisc (st3 a b c z) (fun j hj => by
    have hj0 : j.val = 0 := by dsimp [d1] at hj; omega
    rw [st3_at_0 hj0, st3_at_1 rfl]; exact ⟨hab, hay⟩)

theorem st3_closedNb_d2 {p n : Nat} (hn : 3 ≤ n) {a b c z w : Fin p}
    (hac : a ≠ c) (hbc : b ≠ c) (haw : a ≠ w) (hbw : b ≠ w) :
    ClosedNb (HanoiAdj (p := p) (n := n)) (st3 a b c z) (st3 a b w z) := by
  let d2 : Fin n := ⟨2, Nat.lt_of_lt_of_le (by decide) hn⟩
  have heq : st3 a b w z = setDisc (st3 a b c z) d2 w := by
    symm; apply st3_ext hn
    · rw [setDisc_ne _ (by simp [d2, Fin.ext_iff]), st3_at_0 rfl]
    · rw [setDisc_ne _ (by simp [d2, Fin.ext_iff]), st3_at_1 rfl]
    · exact setDisc_self (st3 a b c z) d2 w
    · intro i hi; rw [setDisc_ne _ (by simp [d2, Fin.ext_iff]; omega), st3_tail a b c z hi]
  rw [heq]
  exact closedNb_setDisc (st3 a b c z) (fun j hj => by
    have hjlt : j.val < 2 := by dsimp [d2] at hj; exact hj
    by_cases j0 : j.val = 0
    · rw [st3_at_0 j0, st3_at_2 rfl]; exact ⟨hac, haw⟩
    · have j1 : j.val = 1 := by omega
      rw [st3_at_1 j1, st3_at_2 rfl]; exact ⟨hbc, hbw⟩)

theorem st4_closedNb_d0 {p n : Nat} (hn : 4 ≤ n) (a b c d z x : Fin p) :
    ClosedNb (HanoiAdj (p := p) (n := n)) (st4 a b c d z) (st4 x b c d z) := by
  let d0 : Fin n := ⟨0, Nat.lt_of_lt_of_le (by decide) hn⟩
  have heq : st4 x b c d z = setDisc (st4 a b c d z) d0 x := by
    symm; apply st4_ext hn
    · exact setDisc_self (st4 a b c d z) d0 x
    · rw [setDisc_ne _ (by simp [d0, Fin.ext_iff]), st4_at_1 rfl]
    · rw [setDisc_ne _ (by simp [d0, Fin.ext_iff]), st4_at_2 rfl]
    · rw [setDisc_ne _ (by simp [d0, Fin.ext_iff]), st4_at_3 rfl]
    · intro i hi; rw [setDisc_ne _ (by simp [d0, Fin.ext_iff]; omega), st4_tail a b c d z hi]
  rw [heq]
  exact closedNb_setDisc (st4 a b c d z) (fun j hj => absurd hj (Nat.not_lt_zero _))

theorem st4_closedNb_d1 {p n : Nat} (hn : 4 ≤ n) {a b c d z y : Fin p} (hab : a ≠ b) (hay : a ≠ y) :
    ClosedNb (HanoiAdj (p := p) (n := n)) (st4 a b c d z) (st4 a y c d z) := by
  let d1 : Fin n := ⟨1, Nat.lt_of_lt_of_le (by decide) hn⟩
  have heq : st4 a y c d z = setDisc (st4 a b c d z) d1 y := by
    symm; apply st4_ext hn
    · rw [setDisc_ne _ (by simp [d1, Fin.ext_iff]), st4_at_0 rfl]
    · exact setDisc_self (st4 a b c d z) d1 y
    · rw [setDisc_ne _ (by simp [d1, Fin.ext_iff]), st4_at_2 rfl]
    · rw [setDisc_ne _ (by simp [d1, Fin.ext_iff]), st4_at_3 rfl]
    · intro i hi; rw [setDisc_ne _ (by simp [d1, Fin.ext_iff]; omega), st4_tail a b c d z hi]
  rw [heq]
  exact closedNb_setDisc (st4 a b c d z) (fun j hj => by
    have hj0 : j.val = 0 := by dsimp [d1] at hj; omega
    rw [st4_at_0 hj0, st4_at_1 rfl]; exact ⟨hab, hay⟩)

theorem st4_closedNb_d2 {p n : Nat} (hn : 4 ≤ n) {a b c d z w : Fin p}
    (hac : a ≠ c) (hbc : b ≠ c) (haw : a ≠ w) (hbw : b ≠ w) :
    ClosedNb (HanoiAdj (p := p) (n := n)) (st4 a b c d z) (st4 a b w d z) := by
  let d2 : Fin n := ⟨2, Nat.lt_of_lt_of_le (by decide) hn⟩
  have heq : st4 a b w d z = setDisc (st4 a b c d z) d2 w := by
    symm; apply st4_ext hn
    · rw [setDisc_ne _ (by simp [d2, Fin.ext_iff]), st4_at_0 rfl]
    · rw [setDisc_ne _ (by simp [d2, Fin.ext_iff]), st4_at_1 rfl]
    · exact setDisc_self (st4 a b c d z) d2 w
    · rw [setDisc_ne _ (by simp [d2, Fin.ext_iff]), st4_at_3 rfl]
    · intro i hi; rw [setDisc_ne _ (by simp [d2, Fin.ext_iff]; omega), st4_tail a b c d z hi]
  rw [heq]
  exact closedNb_setDisc (st4 a b c d z) (fun j hj => by
    have hjlt : j.val < 2 := by dsimp [d2] at hj; exact hj
    by_cases j0 : j.val = 0
    · rw [st4_at_0 j0, st4_at_2 rfl]; exact ⟨hac, haw⟩
    · have j1 : j.val = 1 := by omega
      rw [st4_at_1 j1, st4_at_2 rfl]; exact ⟨hbc, hbw⟩)

theorem st4_closedNb_d3 {p n : Nat} (hn : 4 ≤ n) {a b c d z w : Fin p}
    (had : a ≠ d) (hbd : b ≠ d) (hcd : c ≠ d) (haw : a ≠ w) (hbw : b ≠ w) (hcw : c ≠ w) :
    ClosedNb (HanoiAdj (p := p) (n := n)) (st4 a b c d z) (st4 a b c w z) := by
  let d3 : Fin n := ⟨3, Nat.lt_of_lt_of_le (by decide) hn⟩
  have heq : st4 a b c w z = setDisc (st4 a b c d z) d3 w := by
    symm; apply st4_ext hn
    · rw [setDisc_ne _ (by simp [d3, Fin.ext_iff]), st4_at_0 rfl]
    · rw [setDisc_ne _ (by simp [d3, Fin.ext_iff]), st4_at_1 rfl]
    · rw [setDisc_ne _ (by simp [d3, Fin.ext_iff]), st4_at_2 rfl]
    · exact setDisc_self (st4 a b c d z) d3 w
    · intro i hi; rw [setDisc_ne _ (by simp [d3, Fin.ext_iff]; omega), st4_tail a b c d z hi]
  rw [heq]
  exact closedNb_setDisc (st4 a b c d z) (fun j hj => by
    have hjlt : j.val < 3 := by dsimp [d3] at hj; exact hj
    by_cases j0 : j.val = 0
    · rw [st4_at_0 j0, st4_at_3 rfl]; exact ⟨had, haw⟩
    · by_cases j1 : j.val = 1
      · rw [st4_at_1 j1, st4_at_3 rfl]; exact ⟨hbd, hbw⟩
      · have j2 : j.val = 2 := by omega
        rw [st4_at_2 j2, st4_at_3 rfl]; exact ⟨hcd, hcw⟩)

theorem closedNb_st3_decomp {p n : Nat} (hn : 3 ≤ n) {u : State p n} {a b c z : Fin p}
    (hblock : a = z ∨ b = z ∨ c = z)
    (hclosed : ClosedNb (HanoiAdj (p := p) (n := n)) u (st3 a b c z)) :
    (u = st3 a b c z) ∨
    (∃ x, x ≠ a ∧ u = st3 x b c z) ∨
    (∃ y, y ≠ b ∧ a ≠ b ∧ a ≠ y ∧ u = st3 a y c z) ∨
    (∃ w, w ≠ c ∧ a ≠ c ∧ b ≠ c ∧ a ≠ w ∧ b ≠ w ∧ u = st3 a b w z) := by
  let f0 : Fin n := ⟨0, Nat.lt_of_lt_of_le (by decide) hn⟩
  let f1 : Fin n := ⟨1, Nat.lt_of_lt_of_le (by decide) hn⟩
  let f2 : Fin n := ⟨2, Nat.lt_of_lt_of_le (by decide) hn⟩
  have htail : ∀ i : Fin n, 3 ≤ i.val → u i = z := by
    refine hanoiAdj_tail_preserved (k := 3) (fun i hi => st3_tail a b c z hi) ?_ hclosed
    rcases hblock with rfl | rfl | rfl
    · exact ⟨f0, by dsimp [f0]; decide, st3_at_0 rfl _ b c _⟩
    · exact ⟨f1, by dsimp [f1]; decide, st3_at_1 rfl a _ c _⟩
    · exact ⟨f2, by dsimp [f2]; decide, st3_at_2 rfl a b _ _⟩
  cases hclosed with
  | inl heq => exact Or.inl heq
  | inr hadj =>
      obtain ⟨d, hne, heq, htop⟩ := hadj
      have hdlt : d.val < 3 := by
        apply Classical.byContradiction; intro hge
        exact hne ((htail d (by omega)).trans (st3_tail a b c z (by omega)).symm)
      by_cases d0 : d.val = 0
      · have hd : d = f0 := Fin.ext d0
        have hne0 : u d ≠ a := by
          have h := hne; rw [hd, st3_at_0 rfl] at h; rw [hd]; exact h
        have hne_10 : f1 ≠ d := Fin.ne_of_val_ne (by dsimp [f1]; omega)
        have hne_20 : f2 ≠ d := Fin.ne_of_val_ne (by dsimp [f2]; omega)
        right; left; refine ⟨u d, hne0, ?_⟩
        apply st3_ext hn
        · exact congrArg u hd.symm
        · rw [heq f1 hne_10, st3_at_1 rfl]
        · rw [heq f2 hne_20, st3_at_2 rfl]
        · exact htail
      · by_cases d1 : d.val = 1
        · have hd : d = f1 := Fin.ext d1
          have h0lt : f0.val < d.val := by dsimp [f0]; omega
          have ht0 := htop f0 h0lt
          have hne_01 : f0 ≠ d := Fin.ne_of_val_ne (by dsimp [f0]; omega)
          have hne_21 : f2 ≠ d := Fin.ne_of_val_ne (by dsimp [f2]; omega)
          have hud0 : u f0 = a := by rw [heq f0 hne_01, st3_at_0 rfl]
          have hwd1 : st3 a b c z d = b := by rw [hd, st3_at_1 rfl]
          rw [hud0, hwd1] at ht0
          have hne1 : u d ≠ b := by
            have h := hne; rw [hd, st3_at_1 rfl] at h; rw [hd]; exact h
          right; right; left; refine ⟨u d, hne1, ht0.2, ht0.1, ?_⟩
          apply st3_ext hn
          · exact hud0
          · exact congrArg u hd.symm
          · rw [heq f2 hne_21, st3_at_2 rfl]
          · exact htail
        · have d2 : d.val = 2 := by omega
          have hd : d = f2 := Fin.ext d2
          have h0lt : f0.val < d.val := by dsimp [f0]; omega
          have h1lt : f1.val < d.val := by dsimp [f1]; omega
          have ht0 := htop f0 h0lt
          have ht1 := htop f1 h1lt
          have hne_02 : f0 ≠ d := Fin.ne_of_val_ne (by dsimp [f0]; omega)
          have hne_12 : f1 ≠ d := Fin.ne_of_val_ne (by dsimp [f1]; omega)
          have hud0 : u f0 = a := by rw [heq f0 hne_02, st3_at_0 rfl]
          have hud1 : u f1 = b := by rw [heq f1 hne_12, st3_at_1 rfl]
          have hwd2 : st3 a b c z d = c := by rw [hd, st3_at_2 rfl]
          rw [hud0, hwd2] at ht0; rw [hud1, hwd2] at ht1
          have hne2 : u d ≠ c := by
            have h := hne; rw [hd, st3_at_2 rfl] at h; rw [hd]; exact h
          right; right; right
          refine ⟨u d, hne2, ht0.2, ht1.2, ht0.1, ht1.1, ?_⟩
          apply st3_ext hn
          · exact hud0
          · exact hud1
          · exact congrArg u hd.symm
          · exact htail

theorem constState_eq_st3 {p n : Nat} (hn : 3 ≤ n) (z : Fin p) :
    (constState z : State p n) = st3 z z z z := by
  apply st3_ext hn
  · rfl
  · rfl
  · rfl
  · intro _ _; rfl

theorem constState_closedNb_decomp {p n : Nat} (hn : 3 ≤ n) {u : State p n} {z : Fin p}
    (hclosed : ClosedNb (HanoiAdj (p := p) (n := n)) u (constState z)) :
    ∃ x : Fin p, u = st3 x z z z := by
  rw [constState_eq_st3 hn] at hclosed
  rcases closedNb_st3_decomp hn (Or.inl rfl) hclosed with heq | ⟨x, _, heq⟩ | ⟨y, _, h, _, _⟩ | ⟨w, _, h, _⟩
  · exact ⟨z, heq⟩
  · exact ⟨x, heq⟩
  · exact absurd rfl h
  · exact absurd rfl h

/-- Lemma 1: No state `(a, b, c | z, ..., z)` with pairwise distinct `z, a, b, c` can be a codeword. -/
theorem no_distinct_triple_const_tail {p n : Nat} (hn : 3 ≤ n)
    {C : State p n → Prop} (hC : IsPerfectCode (HanoiAdj (p := p) (n := n)) C)
    {z a b c : Fin p} (hza : z ≠ a) (hzb : z ≠ b) (_hzc : z ≠ c)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    ¬ C (st3 a b c z) := by
  intro hmem
  let w : State p n := st3 z c c z
  obtain ⟨u, huC, huc⟩ := (hC w).1
  have kill : ∀ (bridge : State p n),
      ClosedNb (HanoiAdj (p := p) (n := n)) u bridge →
      ClosedNb (HanoiAdj (p := p) (n := n)) (st3 a b c z) bridge → False := by
    intro bridge hb_u hb_abc
    have heq := (hC bridge).2 u (st3 a b c z) huC hb_u hmem hb_abc
    rw [heq] at huc
    rcases closedNb_st3_decomp hn (Or.inl rfl) huc with h0 | ⟨x, _, h0⟩ | ⟨y, _, _, hzy, h0⟩ | ⟨t, _, _, hcc, _⟩
    · have := congrFun h0 ⟨0, Nat.lt_of_lt_of_le (by decide) hn⟩
      rw [st3_at_0 rfl, st3_at_0 rfl] at this; exact hza this.symm
    · have := congrFun h0 ⟨1, Nat.lt_of_lt_of_le (by decide) hn⟩
      rw [st3_at_1 rfl, st3_at_1 rfl] at this; exact hbc this
    · have := congrFun h0 ⟨0, Nat.lt_of_lt_of_le (by decide) hn⟩
      rw [st3_at_0 rfl, st3_at_0 rfl] at this; exact hza this.symm
    · exact hcc rfl
  rcases closedNb_st3_decomp hn (Or.inl rfl) huc with rfl | ⟨x, _, rfl⟩ | ⟨y, _, _, hzy, rfl⟩ | ⟨t, _, _, hcc, _⟩
  · exact kill (st3 a c c z) (st3_closedNb_d0 hn z c c z a) (st3_closedNb_d1 hn hab hac)
  · exact kill (st3 a c c z) (st3_closedNb_d0 hn x c c z a) (st3_closedNb_d1 hn hab hac)
  · exact kill (st3 z b c z) (st3_closedNb_d1 hn hzy hzb) (st3_closedNb_d0 hn a b c z z)
  · exact hcc rfl

/-- Lemma 2: For `4 ≤ p, 3 ≤ n`, every extreme state `constState z` belongs to `C`. -/
theorem extreme_mem_of_perfectCode {p n : Nat} (hp : 4 ≤ p) (hn : 3 ≤ n)
    {C : State p n → Prop} (hC : IsPerfectCode (HanoiAdj (p := p) (n := n)) C)
    (z : Fin p) : C (constState z) := by
  obtain ⟨u, huC, huc⟩ := (hC (constState z)).1
  obtain ⟨a, ha_eq⟩ := constState_closedNb_decomp hn huc
  subst ha_eq
  by_cases haz : a = z
  · subst haz
    have hc : (st3 a a a a : State p n) = constState a := (constState_eq_st3 hn a).symm
    rw [hc] at huC; exact huC
  · exfalso
    obtain ⟨b, hbn⟩ := exists_not_mem_of_length_lt [z, a] (by simp; omega)
    have hzb : z ≠ b := fun e => hbn (by simp [e])
    have hab : a ≠ b := fun e => hbn (by simp [e])
    obtain ⟨c, hcn⟩ := exists_not_mem_of_length_lt [z, a, b] (by simp; omega)
    have hzc : z ≠ c := fun e => hcn (by simp [e])
    have hac : a ≠ c := fun e => hcn (by simp [e])
    have hbc : b ≠ c := fun e => hcn (by simp [e])
    let wb : State p n := st3 z b z z
    obtain ⟨v, hvC, hvb⟩ := (hC wb).1
    have hv_eq : v = st3 z a z z := by
      have kill_u : ∀ (br : State p n),
          ClosedNb (HanoiAdj (p := p) (n := n)) v br →
          ClosedNb (HanoiAdj (p := p) (n := n)) (st3 a z z z) br → v = st3 a z z z :=
        fun br h1 h2 => (hC br).2 v (st3 a z z z) hvC h1 huC h2
      rcases closedNb_st3_decomp hn (Or.inl rfl) hvb with rfl | ⟨x, _, rfl⟩ | ⟨y, _, _, _, rfl⟩ | ⟨t, _, hzz, _⟩
      · have heq := kill_u (st3 a b z z)
          (st3_closedNb_d0 hn z b z z a)
          (st3_closedNb_d1 hn haz hab)
        have := congrFun heq ⟨0, Nat.lt_of_lt_of_le (by decide) hn⟩
        rw [st3_at_0 rfl, st3_at_0 rfl] at this; exact absurd this (Ne.symm haz)
      · have heq := kill_u (st3 a b z z)
          (st3_closedNb_d0 hn x b z z a)
          (st3_closedNb_d1 hn haz hab)
        have := congrFun heq ⟨1, Nat.lt_of_lt_of_le (by decide) hn⟩
        rw [st3_at_1 rfl, st3_at_1 rfl] at this; exact absurd this hzb.symm
      · by_cases hya : y = a
        · subst hya; rfl
        · have heq := kill_u (st3 a y z z)
            (st3_closedNb_d0 hn z y z z a)
            (st3_closedNb_d1 hn haz (Ne.symm hya))
          have := congrFun heq ⟨0, Nat.lt_of_lt_of_le (by decide) hn⟩
          rw [st3_at_0 rfl, st3_at_0 rfl] at this; exact absurd this (Ne.symm haz)
      · exact absurd rfl hzz
    rw [hv_eq] at hvC
    let wc : State p n := st3 b c z z
    obtain ⟨s, hsC, hsc⟩ := (hC wc).1
    have kill_a : ∀ (br : State p n),
        ClosedNb (HanoiAdj (p := p) (n := n)) s br →
        ClosedNb (HanoiAdj (p := p) (n := n)) (st3 a z z z) br → False := by
      intro br h1 h2
      have heq := (hC br).2 s (st3 a z z z) hsC h1 huC h2
      rw [heq] at hsc
      rcases closedNb_st3_decomp hn (Or.inr (Or.inr rfl)) hsc with h0 | ⟨x, _, h0⟩ | ⟨y, _, _, _, h0⟩ | ⟨t, _, _, _, _, _, h0⟩
      · have := congrFun h0 ⟨1, Nat.lt_of_lt_of_le (by decide) hn⟩; rw [st3_at_1 rfl, st3_at_1 rfl] at this; exact hzc this
      · have := congrFun h0 ⟨1, Nat.lt_of_lt_of_le (by decide) hn⟩; rw [st3_at_1 rfl, st3_at_1 rfl] at this; exact hzc this
      · have := congrFun h0 ⟨0, Nat.lt_of_lt_of_le (by decide) hn⟩; rw [st3_at_0 rfl, st3_at_0 rfl] at this; exact hab this
      · have := congrFun h0 ⟨0, Nat.lt_of_lt_of_le (by decide) hn⟩; rw [st3_at_0 rfl, st3_at_0 rfl] at this; exact hab this
    have kill_za : ∀ (br : State p n),
        ClosedNb (HanoiAdj (p := p) (n := n)) s br →
        ClosedNb (HanoiAdj (p := p) (n := n)) (st3 z a z z) br → False := by
      intro br h1 h2
      have heq := (hC br).2 s (st3 z a z z) hsC h1 hvC h2
      rw [heq] at hsc
      rcases closedNb_st3_decomp hn (Or.inr (Or.inr rfl)) hsc with h0 | ⟨x, _, h0⟩ | ⟨y, _, _, _, h0⟩ | ⟨t, _, _, _, _, _, h0⟩
      · have := congrFun h0 ⟨0, Nat.lt_of_lt_of_le (by decide) hn⟩; rw [st3_at_0 rfl, st3_at_0 rfl] at this; exact hzb this
      · have := congrFun h0 ⟨1, Nat.lt_of_lt_of_le (by decide) hn⟩; rw [st3_at_1 rfl, st3_at_1 rfl] at this; exact hac this
      · have := congrFun h0 ⟨0, Nat.lt_of_lt_of_le (by decide) hn⟩; rw [st3_at_0 rfl, st3_at_0 rfl] at this; exact hzb this
      · have := congrFun h0 ⟨0, Nat.lt_of_lt_of_le (by decide) hn⟩; rw [st3_at_0 rfl, st3_at_0 rfl] at this; exact hzb this
    rcases closedNb_st3_decomp hn (Or.inr (Or.inr rfl)) hsc with rfl | ⟨x, _, rfl⟩ | ⟨y, _, _, _, rfl⟩ | ⟨d, hdz, _, _, hbd', hcd', rfl⟩
    · exact kill_za (st3 z c z z) (st3_closedNb_d0 hn b c z z z) (st3_closedNb_d1 hn (Ne.symm haz) hzc)
    · exact kill_za (st3 z c z z) (st3_closedNb_d0 hn x c z z z) (st3_closedNb_d1 hn (Ne.symm haz) hzc)
    · by_cases hya : y = a
      · subst hya
        exact kill_za (st3 z y z z) (st3_closedNb_d0 hn b y z z z) (closedNb_refl _ _)
      · exact kill_a (st3 a y z z) (st3_closedNb_d0 hn b y z z a) (st3_closedNb_d1 hn haz (Ne.symm hya))
    · exact no_distinct_triple_const_tail hn hC hzb hzc hdz.symm hbc hbd' hcd' hsC

/-- Lemma 3: For `4 ≤ p, 3 ≤ n`, every `st3 b b z z` and `st3 z b b z` (`z ≠ b`) belongs to `C`. -/
theorem forced_bbz_and_zbb {p n : Nat} (hp : 4 ≤ p) (hn : 3 ≤ n)
    {C : State p n → Prop} (hC : IsPerfectCode (HanoiAdj (p := p) (n := n)) C) :
    (∀ {z b : Fin p}, z ≠ b → C (st3 b b z z)) ∧
    (∀ {z b : Fin p}, z ≠ b → C (st3 z b b z)) := by
  have hbb : ∀ {z b : Fin p}, z ≠ b → C (st3 b b z z) := by
    intro z b hzb
    obtain ⟨a, han⟩ := exists_not_mem_of_length_lt [z, b] (by simp; omega)
    have hza : z ≠ a := fun e => han (by simp [e])
    have hba : b ≠ a := fun e => han (by simp [e])
    have hab : a ≠ b := hba.symm
    obtain ⟨u, huC, huc⟩ := (hC (st3 a b z z)).1
    have h_not_x : ∀ x : Fin p, x ≠ z → x ≠ b → ¬ C (st3 x b z z) := by
      intro x hxz hxb hmem
      have hc0 := extreme_mem_of_perfectCode hp hn hC z
      have hbr1 : ClosedNb (HanoiAdj (p := p) (n := n)) (st3 x b z z) (st3 x z z z) :=
        st3_closedNb_d1 hn hxb hxz
      have hbr2 : ClosedNb (HanoiAdj (p := p) (n := n)) (constState z) (st3 x z z z) := by
        rw [constState_eq_st3 hn]; exact st3_closedNb_d0 hn z z z z x
      have heq := (hC (st3 x z z z)).2 _ _ hmem hbr1 hc0 hbr2
      have := congrFun heq ⟨1, Nat.lt_of_lt_of_le (by decide) hn⟩
      rw [st3_at_1 rfl, constState] at this; exact hzb this.symm
    have h_not_y : ∀ y : Fin p, y ≠ z → a ≠ y → ¬ C (st3 a y z z) := by
      intro y hyz hay hmem
      have hc0 := extreme_mem_of_perfectCode hp hn hC z
      have hbr1 : ClosedNb (HanoiAdj (p := p) (n := n)) (st3 a y z z) (st3 a z z z) :=
        st3_closedNb_d1 hn hay (Ne.symm hza)
      have hbr2 : ClosedNb (HanoiAdj (p := p) (n := n)) (constState z) (st3 a z z z) := by
        rw [constState_eq_st3 hn]; exact st3_closedNb_d0 hn z z z z a
      have heq := (hC (st3 a z z z)).2 _ _ hmem hbr1 hc0 hbr2
      have := congrFun heq ⟨0, Nat.lt_of_lt_of_le (by decide) hn⟩
      rw [st3_at_0 rfl, constState] at this; exact hza this.symm
    have h_not_zbz : ¬ C (st3 z b z z) := by
      intro hzbz
      obtain ⟨c, hcn⟩ := exists_not_mem_of_length_lt [z, a, b] (by simp; omega)
      have hzc : z ≠ c := fun e => hcn (by simp [e])
      have hac : a ≠ c := fun e => hcn (by simp [e])
      have hbc : b ≠ c := fun e => hcn (by simp [e])
      obtain ⟨s, hsC, hsc⟩ := (hC (st3 a c z z)).1
      rcases closedNb_st3_decomp hn (Or.inr (Or.inr rfl)) hsc with rfl | ⟨x, _, rfl⟩ | ⟨y, _, _, hay, rfl⟩ | ⟨t, htz, _, _, hat', hct', rfl⟩
      · have hc0 := extreme_mem_of_perfectCode hp hn hC z
        have heq := (hC (st3 a z z z)).2 _ _ hsC (st3_closedNb_d1 hn hac (Ne.symm hza)) hc0
          (by rw [constState_eq_st3 hn]; exact st3_closedNb_d0 hn z z z z a)
        have := congrFun heq ⟨0, Nat.lt_of_lt_of_le (by decide) hn⟩
        rw [st3_at_0 rfl, constState] at this; exact hza this.symm
      · by_cases hxz : x = z
        · rw [hxz] at hsC
          have heq := (hC (st3 z c z z)).2 _ _ hsC (closedNb_refl _ _) hzbz
            (st3_closedNb_d1 hn hzb hzc)
          have := congrFun heq ⟨1, Nat.lt_of_lt_of_le (by decide) hn⟩
          rw [st3_at_1 rfl, st3_at_1 rfl] at this; exact hbc this.symm
        · by_cases hxc : x = c
          · rw [hxc] at hsC
            have heq := (hC (st3 z c z z)).2 _ _ hsC (st3_closedNb_d0 hn c c z z z) hzbz
              (st3_closedNb_d1 hn hzb hzc)
            have := congrFun heq ⟨0, Nat.lt_of_lt_of_le (by decide) hn⟩
            rw [st3_at_0 rfl, st3_at_0 rfl] at this; exact hzc this.symm
          · have hc0 := extreme_mem_of_perfectCode hp hn hC z
            have heq := (hC (st3 x z z z)).2 _ _ hsC
              (st3_closedNb_d1 hn hxc hxz) hc0
              (by rw [constState_eq_st3 hn]; exact st3_closedNb_d0 hn z z z z x)
            have := congrFun heq ⟨0, Nat.lt_of_lt_of_le (by decide) hn⟩
            rw [st3_at_0 rfl, constState] at this; exact hxz this
      · by_cases hyz : y = z
        · rw [hyz] at hsC
          have hc0 := extreme_mem_of_perfectCode hp hn hC z
          have heq := (hC (st3 a z z z)).2 _ _ hsC (closedNb_refl _ _) hc0
            (by rw [constState_eq_st3 hn]; exact st3_closedNb_d0 hn z z z z a)
          have := congrFun heq ⟨0, Nat.lt_of_lt_of_le (by decide) hn⟩
          rw [st3_at_0 rfl, constState] at this; exact hza this.symm
        · have hc0 := extreme_mem_of_perfectCode hp hn hC z
          have heq := (hC (st3 a z z z)).2 _ _ hsC
            (st3_closedNb_d1 hn hay (Ne.symm hza)) hc0
            (by rw [constState_eq_st3 hn]; exact st3_closedNb_d0 hn z z z z a)
          have := congrFun heq ⟨0, Nat.lt_of_lt_of_le (by decide) hn⟩
          rw [st3_at_0 rfl, constState] at this; exact hza this.symm
      · exact no_distinct_triple_const_tail hn hC hza hzc htz.symm hac hat' hct' hsC
    rcases closedNb_st3_decomp hn (Or.inr (Or.inr rfl)) huc with rfl | ⟨x, _, rfl⟩ | ⟨y, _, _, hay, rfl⟩ | ⟨t, htz, _, _, hat', hbt', rfl⟩
    · exact absurd huC (h_not_x a hza.symm hab)
    · by_cases hxz : x = z
      · rw [hxz] at huC; exact absurd huC h_not_zbz
      · by_cases hxb : x = b
        · rw [hxb] at huC; exact huC
        · exact absurd huC (h_not_x x hxz hxb)
    · by_cases hyz : y = z
      · rw [hyz] at huC
        have hc0 := extreme_mem_of_perfectCode hp hn hC z
        have heq := (hC (st3 a z z z)).2 _ _ huC (closedNb_refl _ _) hc0
          (by rw [constState_eq_st3 hn]; exact st3_closedNb_d0 hn z z z z a)
        have := congrFun heq ⟨0, Nat.lt_of_lt_of_le (by decide) hn⟩
        rw [st3_at_0 rfl, constState] at this; exact absurd this.symm hza
      · exact absurd huC (h_not_y y hyz hay)
    · exact absurd huC (no_distinct_triple_const_tail hn hC hza hzb htz.symm hab hat' hbt')
  refine ⟨hbb, ?_⟩
  intro z b hzb
  obtain ⟨a, han⟩ := exists_not_mem_of_length_lt [z, b] (by simp; omega)
  have hza : z ≠ a := fun e => han (by simp [e])
  have hba : b ≠ a := fun e => han (by simp [e])
  have hab : a ≠ b := hba.symm
  obtain ⟨u, huC, huc⟩ := (hC (st3 z a b z)).1
  rcases closedNb_st3_decomp hn (Or.inl rfl) huc with rfl | ⟨x, _, rfl⟩ | ⟨y, _, _, hzy, rfl⟩ | ⟨t, _, hzb', _, hzt, hat, rfl⟩
  · have haa := hbb hza
    have heq := (hC (st3 a a b z)).2 _ _ huC (st3_closedNb_d0 hn z a b z a) haa
      (st3_closedNb_d2 hn hza.symm hza.symm hab hab)
    have := congrFun heq ⟨0, Nat.lt_of_lt_of_le (by decide) hn⟩
    rw [st3_at_0 rfl, st3_at_0 rfl] at this; exact absurd this hza
  · have haa := hbb hza
    have heq := (hC (st3 a a b z)).2 _ _ huC (st3_closedNb_d0 hn x a b z a) haa
      (st3_closedNb_d2 hn hza.symm hza.symm hab hab)
    have := congrFun heq ⟨2, Nat.lt_of_lt_of_le (by decide) hn⟩
    rw [st3_at_2 rfl, st3_at_2 rfl] at this; exact absurd this hzb.symm
  · by_cases hyb : y = b
    · rcases hyb with rfl; exact huC
    · have hyy := hbb hzy
      have heq := (hC (st3 y y b z)).2 _ _ huC (st3_closedNb_d0 hn z y b z y) hyy
        (st3_closedNb_d2 hn hzy.symm hzy.symm hyb hyb)
      have := congrFun heq ⟨0, Nat.lt_of_lt_of_le (by decide) hn⟩
      rw [st3_at_0 rfl, st3_at_0 rfl] at this; exact absurd this hzy
  · have haa := hbb hza
    have heq := (hC (st3 a a t z)).2 _ _ huC (st3_closedNb_d0 hn z a t z a) haa
      (st3_closedNb_d2 hn hza.symm hza.symm hat hat)
    have := congrFun heq ⟨0, Nat.lt_of_lt_of_le (by decide) hn⟩
    rw [st3_at_0 rfl, st3_at_0 rfl] at this; exact absurd this hza

/-- Lemma 4: For `4 ≤ p, 3 ≤ n`, covering `st3 a b c z` (pairwise distinct `z, a, b, c`)
    blocks `n = 3` outright and forces `∃ d ∉ {z, a, b, c}, C (st4 a b c d z)` when `4 ≤ n`. -/
theorem forced_four_tuple {p n : Nat} (hp : 4 ≤ p) (hn : 3 ≤ n)
    {C : State p n → Prop} (hC : IsPerfectCode (HanoiAdj (p := p) (n := n)) C)
    {z a b c : Fin p} (hza : z ≠ a) (hzb : z ≠ b) (hzc : z ≠ c)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    ∃ (_ : 4 ≤ n) (d : Fin p), d ≠ z ∧ d ≠ a ∧ d ≠ b ∧ d ≠ c ∧ C (st4 a b c d z) := by
  have ⟨hbb, hzbb⟩ := forced_bbz_and_zbb hp hn hC
  let w : State p n := st3 a b c z
  let f0 : Fin n := ⟨0, Nat.lt_of_lt_of_le (by decide) hn⟩
  let f1 : Fin n := ⟨1, Nat.lt_of_lt_of_le (by decide) hn⟩
  let f2 : Fin n := ⟨2, Nat.lt_of_lt_of_le (by decide) hn⟩
  obtain ⟨u, huC, huc⟩ := (hC w).1
  have hu_tail : ∀ i : Fin n, 4 ≤ i.val → u i = z := by
    cases huc with
    | inl e => intro i hi; rw [e]; exact st3_tail a b c z (by omega)
    | inr hadj =>
        obtain ⟨d, _, heq, htop⟩ := hadj
        by_cases h4 : d.val < 4
        · intro i hi
          have hwi : w i = z := st3_tail a b c z (by omega)
          exact (heq i (by omega)).trans hwi
        · exfalso
          have hn4 : 4 ≤ n := by have := d.isLt; omega
          let f3 : Fin n := ⟨3, hn4⟩
          have h3lt : f3.val < d.val := by dsimp [f3]; omega
          have ht3 := htop f3 h3lt
          have hu3 : u f3 = w f3 := heq f3 (Fin.ne_of_val_ne (by dsimp [f3]; omega))
          have hw3 : w f3 = z := st3_tail a b c z (by dsimp [f3]; decide)
          have hwd : w d = z := st3_tail a b c z (by omega)
          rw [hu3, hw3, hwd] at ht3
          exact ht3.2 rfl
  have no_tail3_agree : (∀ i : Fin n, 3 ≤ i.val → u i = z) → False := by
    intro hut3
    have hu_cases : (u = st3 a b c z) ∨ (∃ x, u = st3 x b c z) ∨
        (∃ y, y ≠ a ∧ y ≠ b ∧ u = st3 a y c z) ∨ (∃ t, t ≠ a ∧ t ≠ b ∧ u = st3 a b t z) := by
      cases huc with
      | inl e => exact Or.inl e
      | inr hadj =>
          obtain ⟨d, hne, heq, htop⟩ := hadj
          have hd3 : d.val < 3 := by
            apply Classical.byContradiction; intro hge
            exact hne ((hut3 d (by omega)).trans (st3_tail a b c z (by omega)).symm)
          by_cases d0 : d.val = 0
          · have hde : d = f0 := Fin.ext d0
            have hne_10 : f1 ≠ d := Fin.ne_of_val_ne (by dsimp [f1]; omega)
            have hne_20 : f2 ≠ d := Fin.ne_of_val_ne (by dsimp [f2]; omega)
            have hw1 : w f1 = b := st3_at_1 rfl a b c z
            have hw2 : w f2 = c := st3_at_2 rfl a b c z
            right; left; refine ⟨u d, st3_ext hn (congrArg u hde.symm) ?_ ?_ hut3⟩
            · exact (heq f1 hne_10).trans hw1
            · exact (heq f2 hne_20).trans hw2
          · by_cases d1 : d.val = 1
            · have hde : d = f1 := Fin.ext d1
              have h0lt : f0.val < d.val := by dsimp [f0]; omega
              have ht := htop f0 h0lt
              have hne_01 : f0 ≠ d := Fin.ne_of_val_ne (by dsimp [f0]; omega)
              have hne_21 : f2 ≠ d := Fin.ne_of_val_ne (by dsimp [f2]; omega)
              have hw0 : w f0 = a := st3_at_0 rfl a b c z
              have hw2 : w f2 = c := st3_at_2 rfl a b c z
              have hu0 : u f0 = a := by exact (heq f0 hne_01).trans hw0
              have hwd : w d = b := by rw [hde]; exact st3_at_1 rfl a b c z
              rw [hu0, hwd] at ht
              right; right; left; refine ⟨u d, ht.1.symm, (fun e => hne (e.trans hwd.symm)), st3_ext hn hu0 (congrArg u hde.symm) ?_ hut3⟩
              · exact (heq f2 hne_21).trans hw2
            · have d2 : d.val = 2 := by omega
              have hde : d = f2 := Fin.ext d2
              have h0lt : f0.val < d.val := by dsimp [f0]; omega
              have h1lt : f1.val < d.val := by dsimp [f1]; omega
              have ht0 := htop f0 h0lt
              have ht1 := htop f1 h1lt
              have hne_02 : f0 ≠ d := Fin.ne_of_val_ne (by dsimp [f0]; omega)
              have hne_12 : f1 ≠ d := Fin.ne_of_val_ne (by dsimp [f1]; omega)
              have hw0 : w f0 = a := st3_at_0 rfl a b c z
              have hw1 : w f1 = b := st3_at_1 rfl a b c z
              have hu0 : u f0 = a := by exact (heq f0 hne_02).trans hw0
              have hu1 : u f1 = b := by exact (heq f1 hne_12).trans hw1
              have hwd : w d = c := by rw [hde]; exact st3_at_2 rfl a b c z
              rw [hu0, hwd] at ht0; rw [hu1, hwd] at ht1
              right; right; right; refine ⟨u d, ht0.1.symm, ht1.1.symm, st3_ext hn hu0 hu1 (congrArg u hde.symm) hut3⟩
    have kill_x : ∀ x, u = st3 x b c z → False := by
      intro x rfl
      have hmem_bb := hbb hzb
      have heq := (hC (st3 b b c z)).2 _ _ huC (st3_closedNb_d0 hn x b c z b) hmem_bb
        (st3_closedNb_d2 hn hzb.symm hzb.symm hbc hbc)
      have := congrFun heq f2
      rw [st3_at_2 rfl, st3_at_2 rfl] at this; exact hzc.symm this
    have kill_y : ∀ y, y ≠ a → y ≠ b → u = st3 a y c z → False := by
      intro y hya hyb rfl
      by_cases hyz : y = z
      · subst hyz
        have hmem_zcc := hzbb hzc
        have heq := (hC (st3 a c c y)).2 _ _ huC
          (st3_closedNb_d1 hn hya.symm hac) hmem_zcc
          (st3_closedNb_d0 hn y c c y a)
        have := congrFun heq f0
        rw [st3_at_0 rfl, st3_at_0 rfl] at this; exact hza.symm this
      · by_cases hyc : y = c
        · subst hyc
          have hmem_zcc := hzbb hzc
          have heq := (hC (st3 z y y z)).2 _ _ huC
            (st3_closedNb_d0 hn a y y z z) hmem_zcc (closedNb_refl _ _)
          have := congrFun heq f0
          rw [st3_at_0 rfl, st3_at_0 rfl] at this; exact hza.symm this
        · have hmem_yyz := hbb (Ne.symm hyz)
          have heq := (hC (st3 y y c z)).2 _ _ huC
            (st3_closedNb_d0 hn a y c z y) hmem_yyz
            (st3_closedNb_d2 hn hyz hyz hyc hyc)
          have := congrFun heq f2
          rw [st3_at_2 rfl, st3_at_2 rfl] at this; exact hzc this.symm
    have kill_t : ∀ t, t ≠ a → t ≠ b → u = st3 a b t z → False := by
      intro t hta htb rfl
      by_cases htz : t = z
      · subst htz
        have hmem_bb := hbb hzb
        have heq := (hC (st3 b b t t)).2 _ _ huC
          (st3_closedNb_d0 hn a b t t b) hmem_bb (closedNb_refl _ _)
        have := congrFun heq f0
        rw [st3_at_0 rfl, st3_at_0 rfl] at this; exact hab this
      · exact no_distinct_triple_const_tail hn hC hza hzb (Ne.symm htz) hab hta.symm htb.symm huC
    rcases hu_cases with rfl | ⟨x, rfl⟩ | ⟨y, hya, hyb, rfl⟩ | ⟨t, hta, htb, rfl⟩
    · exact kill_x a rfl
    · exact kill_x x rfl
    · exact kill_y y hya hyb rfl
    · exact kill_t t hta htb rfl
  cases huc with
  | inl e =>
      exact absurd (fun i hi => by rw [e]; exact st3_tail a b c z hi) no_tail3_agree
  | inr hadj =>
      obtain ⟨d_mv, hdne, heq, htop⟩ := hanoiAdj_symm hadj
      have hd3 : d_mv.val = 3 := by
        by_cases hlt : d_mv.val < 3
        · exfalso
          apply no_tail3_agree
          intro i hi
          rw [← heq i (by omega)]
          exact st3_tail a b c z hi
        · by_cases hgt : 3 < d_mv.val
          · exfalso
            have hn4 : 4 ≤ n := by have := d_mv.isLt; omega
            let f3 : Fin n := ⟨3, hn4⟩
            have h3lt : f3.val < d_mv.val := by dsimp [f3]; omega
            have ht3 := htop f3 h3lt
            have hw3 : w f3 = z := st3_tail a b c z (by dsimp [f3]; decide)
            have hwd : w d_mv = z := st3_tail a b c z (by omega)
            rw [hw3, hwd] at ht3
            exact ht3.1 rfl
          · omega
      have hn4 : 4 ≤ n := by have := d_mv.isLt; omega
      let f3 : Fin n := ⟨3, hn4⟩
      have hdm : d_mv = f3 := Fin.ext hd3
      let d_val := u f3
      have hdz : d_val ≠ z := by
        intro hz
        have heq_w : w f3 = z := st3_tail a b c z (by dsimp [f3]; decide)
        change u f3 = z at hz
        rw [← hdm] at hz heq_w
        exact hdne (heq_w.trans hz.symm)
      have h0lt3 : f0.val < d_mv.val := by dsimp [f0]; omega
      have h1lt3 : f1.val < d_mv.val := by dsimp [f1]; omega
      have h2lt3 : f2.val < d_mv.val := by dsimp [f2]; omega
      have hda : d_val ≠ a := by
        have ht0 := htop f0 h0lt3
        have hw0 : w f0 = a := st3_at_0 rfl a b c z
        rw [hw0, hdm] at ht0; exact ht0.2.symm
      have hdb : d_val ≠ b := by
        have ht1 := htop f1 h1lt3
        have hw1 : w f1 = b := st3_at_1 rfl a b c z
        rw [hw1, hdm] at ht1; exact ht1.2.symm
      have hdc : d_val ≠ c := by
        have ht2 := htop f2 h2lt3
        have hw2 : w f2 = c := st3_at_2 rfl a b c z
        rw [hw2, hdm] at ht2; exact ht2.2.symm
      have hne_03 : f0 ≠ d_mv := Fin.ne_of_val_ne (by dsimp [f0]; omega)
      have hne_13 : f1 ≠ d_mv := Fin.ne_of_val_ne (by dsimp [f1]; omega)
      have hne_23 : f2 ≠ d_mv := Fin.ne_of_val_ne (by dsimp [f2]; omega)
      have hu_st4 : u = st4 a b c d_val z := by
        apply st4_ext hn4
        · rw [← heq f0 hne_03]; exact st3_at_0 rfl a b c z
        · rw [← heq f1 hne_13]; exact st3_at_1 rfl a b c z
        · rw [← heq f2 hne_23]; exact st3_at_2 rfl a b c z
        · rfl
        · exact hu_tail
      exact ⟨hn4, d_val, hdz, hda, hdb, hdc, hu_st4 ▸ huC⟩

/-- Clean helper for `p = 5, 4 ≤ n` impossibility (small local context, fast elaboration). -/
theorem no_perfectCode_hanoi_p5 {n : Nat} (hn : 3 ≤ n)
    {C : State 5 n → Prop} (hC : IsPerfectCode (HanoiAdj (p := 5) (n := n)) C) : False := by
  let z0 : Fin 5 := ⟨0, by decide⟩
  let a1 : Fin 5 := ⟨1, by decide⟩
  let b2 : Fin 5 := ⟨2, by decide⟩
  let c3 : Fin 5 := ⟨3, by decide⟩
  let c4 : Fin 5 := ⟨4, by decide⟩
  have h01 : z0 ≠ a1 := by decide
  have h02 : z0 ≠ b2 := by decide
  have h03 : z0 ≠ c3 := by decide
  have h04 : z0 ≠ c4 := by decide
  have h12 : a1 ≠ b2 := by decide
  have h13 : a1 ≠ c3 := by decide
  have h14 : a1 ≠ c4 := by decide
  have h23 : b2 ≠ c3 := by decide
  have h24 : b2 ≠ c4 := by decide
  have h34 : c3 ≠ c4 := by decide
  obtain ⟨hn4, d1, hd1z, hd13, hd14, hd1a, hCd1⟩ :=
    forced_four_tuple (by decide) hn hC h03 h04 h01 h34 h13.symm h14.symm
  have hd1_eq : d1 = b2 := by
    have : d1.val < 5 := d1.isLt
    have v0 : d1.val ≠ 0 := fun e => hd1z (Fin.ext e)
    have v1 : d1.val ≠ 1 := fun e => hd1a (Fin.ext e)
    have v3 : d1.val ≠ 3 := fun e => hd13 (Fin.ext e)
    have v4 : d1.val ≠ 4 := fun e => hd14 (Fin.ext e)
    exact Fin.ext (by omega)
  rw [hd1_eq] at hCd1
  obtain ⟨_, d2, hd2z, hd22, hd24, hd2a, hCd2⟩ :=
    forced_four_tuple (by decide) hn hC h02 h04 h01 h24 h12.symm h14.symm
  have hd2_eq : d2 = c3 := by
    have : d2.val < 5 := d2.isLt
    have v0 : d2.val ≠ 0 := fun e => hd2z (Fin.ext e)
    have v1 : d2.val ≠ 1 := fun e => hd2a (Fin.ext e)
    have v2 : d2.val ≠ 2 := fun e => hd22 (Fin.ext e)
    have v4 : d2.val ≠ 4 := fun e => hd24 (Fin.ext e)
    exact Fin.ext (by omega)
  rw [hd2_eq] at hCd2
  obtain ⟨_, d3, hd3z, hd32, hd33, hd3a, hCd3⟩ :=
    forced_four_tuple (by decide) hn hC h02 h03 h01 h23 h12.symm h13.symm
  have hd3_eq : d3 = c4 := by
    have : d3.val < 5 := d3.isLt
    have v0 : d3.val ≠ 0 := fun e => hd3z (Fin.ext e)
    have v1 : d3.val ≠ 1 := fun e => hd3a (Fin.ext e)
    have v2 : d3.val ≠ 2 := fun e => hd32 (Fin.ext e)
    have v3 : d3.val ≠ 3 := fun e => hd33 (Fin.ext e)
    exact Fin.ext (by omega)
  rw [hd3_eq] at hCd3
  obtain ⟨_, d4, hd4z, hd43', hd42', hd4a', hCd4⟩ :=
    forced_four_tuple (by decide) hn hC h04 h03 h01 h34.symm h14.symm h13.symm
  have hd4_eq : d4 = b2 := by
    have : d4.val < 5 := d4.isLt
    have v0 : d4.val ≠ 0 := fun e => hd4z (Fin.ext e)
    have v1 : d4.val ≠ 1 := fun e => hd4a' (Fin.ext e)
    have v3 : d4.val ≠ 3 := fun e => hd42' (Fin.ext e)
    have v4 : d4.val ≠ 4 := fun e => hd43' (Fin.ext e)
    exact Fin.ext (by omega)
  rw [hd4_eq] at hCd4
  let f0 : Fin n := ⟨0, Nat.lt_of_lt_of_le (by decide) hn4⟩
  let f1 : Fin n := ⟨1, Nat.lt_of_lt_of_le (by decide) hn4⟩
  let f2 : Fin n := ⟨2, Nat.lt_of_lt_of_le (by decide) hn4⟩
  let f3 : Fin n := ⟨3, hn4⟩
  let w : State 5 n := st4 z0 a1 a1 b2 z0
  obtain ⟨u, huC, huc⟩ := (hC w).1
  have h_utail : ∀ i : Fin n, 4 ≤ i.val → u i = z0 := by
    refine hanoiAdj_tail_preserved (k := 4) (fun i hi => st4_tail z0 a1 a1 b2 z0 hi) ?_ huc
    exact ⟨f0, by dsimp [f0]; decide, st4_at_0 rfl z0 a1 a1 b2 z0⟩
  have kill_d0 : ∀ x : Fin 5, u = st4 x a1 a1 b2 z0 → False := by
    intro x rfl
    by_cases hxb : x = b2
    · subst hxb
      have heq := (hC (st4 b2 c4 a1 b2 z0)).2 _ _ huC
        (st4_closedNb_d1 hn4 h12.symm h24) hCd1
        (st4_closedNb_d0 hn4 c3 c4 a1 b2 z0 b2)
      have := congrFun heq f0
      rw [st4_at_0 rfl, st4_at_0 rfl] at this; exact h23 this
    · have heq := (hC (st4 c3 a1 a1 b2 z0)).2 _ _ huC
        (st4_closedNb_d0 hn4 x a1 a1 b2 z0 c3) hCd1
        (st4_closedNb_d1 hn4 h34 h13.symm)
      have := congrFun heq f1
      rw [st4_at_1 rfl, st4_at_1 rfl] at this; exact h14 this
  cases huc with
  | inl e => exact kill_d0 z0 e
  | inr hadj =>
      obtain ⟨dmv, hdne, heq, htop⟩ := hadj
      have hdmv4 : dmv.val < 4 := by
        apply Classical.byContradiction; intro hge
        have h1 := h_utail dmv (by omega)
        have h2 : w dmv = z0 := st4_tail z0 a1 a1 b2 z0 (by omega)
        exact hdne (h1.trans h2.symm)
      by_cases d0 : dmv.val = 0
      · have hdm : dmv = f0 := Fin.ext d0
        have hne1 : f1 ≠ dmv := Fin.ne_of_val_ne (by dsimp [f1]; omega)
        have hne2 : f2 ≠ dmv := Fin.ne_of_val_ne (by dsimp [f2]; omega)
        have hne3 : f3 ≠ dmv := Fin.ne_of_val_ne (by dsimp [f3]; omega)
        apply kill_d0 (u dmv)
        apply st4_ext hn4 (congrArg u hdm.symm)
        · exact (heq f1 hne1).trans (st4_at_1 rfl z0 a1 a1 b2 z0)
        · exact (heq f2 hne2).trans (st4_at_2 rfl z0 a1 a1 b2 z0)
        · exact (heq f3 hne3).trans (st4_at_3 rfl z0 a1 a1 b2 z0)
        · exact h_utail
      · by_cases d1_eq : dmv.val = 1
        · have hdm : dmv = f1 := Fin.ext d1_eq
          have h0lt : f0.val < dmv.val := by dsimp [f0]; omega
          have ht0 := htop f0 h0lt
          have hne0 : f0 ≠ dmv := Fin.ne_of_val_ne (by dsimp [f0]; omega)
          have hne2 : f2 ≠ dmv := Fin.ne_of_val_ne (by dsimp [f2]; omega)
          have hne3 : f3 ≠ dmv := Fin.ne_of_val_ne (by dsimp [f3]; omega)
          have hu0 : u f0 = z0 := by exact (heq f0 hne0).trans (st4_at_0 rfl z0 a1 a1 b2 z0)
          have hw1 : w dmv = a1 := by rw [hdm]; exact st4_at_1 rfl z0 a1 a1 b2 z0
          rw [hu0, hw1] at ht0
          let y := u dmv
          have hy0 : y ≠ z0 := ht0.1.symm
          have hy1 : y ≠ a1 := by
            have h := hdne; rw [hw1] at h; exact h
          have hu_eq : u = st4 z0 y a1 b2 z0 := by
            apply st4_ext hn4 hu0 (congrArg u hdm.symm)
            · exact (heq f2 hne2).trans (st4_at_2 rfl z0 a1 a1 b2 z0)
            · exact (heq f3 hne3).trans (st4_at_3 rfl z0 a1 a1 b2 z0)
            · exact h_utail
          rw [hu_eq] at huC
          by_cases hy2 : y = b2
          · rw [hy2] at huC
            have heq' := (hC (st4 c3 b2 a1 b2 z0)).2 _ _ huC
              (st4_closedNb_d0 hn4 z0 b2 a1 b2 z0 c3) hCd1
              (st4_closedNb_d1 hn4 h34 h23.symm)
            have := congrFun heq' f0
            rw [st4_at_0 rfl, st4_at_0 rfl] at this; exact h03 this
          · by_cases hy3 : y = c3
            · rw [hy3] at huC
              have heq' := (hC (st4 z0 c3 a1 b2 z0)).2 _ _ huC (closedNb_refl _ _) hCd4
                (st4_closedNb_d0 hn4 c4 c3 a1 b2 z0 z0)
              have := congrFun heq' f0
              rw [st4_at_0 rfl, st4_at_0 rfl] at this; exact h04 this
            · have hy4 : y = c4 := by
                have := y.isLt
                have v0 : y.val ≠ 0 := fun e => hy0 (Fin.ext e)
                have v1 : y.val ≠ 1 := fun e => hy1 (Fin.ext e)
                have v2 : y.val ≠ 2 := fun e => hy2 (Fin.ext e)
                have v3 : y.val ≠ 3 := fun e => hy3 (Fin.ext e)
                exact Fin.ext (by omega)
              rw [hy4] at huC
              have heq' := (hC (st4 z0 c4 a1 b2 z0)).2 _ _ huC (closedNb_refl _ _) hCd1
                (st4_closedNb_d0 hn4 c3 c4 a1 b2 z0 z0)
              have := congrFun heq' f0
              rw [st4_at_0 rfl, st4_at_0 rfl] at this; exact h03 this
        · by_cases d2_eq : dmv.val = 2
          · have hdm : dmv = f2 := Fin.ext d2_eq
            have h1lt : f1.val < dmv.val := by dsimp [f1]; omega
            have ht1 := htop f1 h1lt
            have hu1 : u f1 = a1 := (heq f1 (Fin.ne_of_val_ne (by dsimp [f1]; omega))).trans (st4_at_1 rfl z0 a1 a1 b2 z0)
            have hw2 : w dmv = a1 := by rw [hdm]; exact st4_at_2 rfl z0 a1 a1 b2 z0
            rw [hu1, hw2] at ht1
            exact ht1.2 rfl
          · have d3_eq : dmv.val = 3 := by omega
            have hdm : dmv = f3 := Fin.ext d3_eq
            have h0lt : f0.val < dmv.val := by dsimp [f0]; omega
            have h1lt : f1.val < dmv.val := by dsimp [f1]; omega
            have ht0 := htop f0 h0lt
            have ht1 := htop f1 h1lt
            have hne0 : f0 ≠ dmv := Fin.ne_of_val_ne (by dsimp [f0]; omega)
            have hne1 : f1 ≠ dmv := Fin.ne_of_val_ne (by dsimp [f1]; omega)
            have hne2 : f2 ≠ dmv := Fin.ne_of_val_ne (by dsimp [f2]; omega)
            have hu0 : u f0 = z0 := by exact (heq f0 hne0).trans (st4_at_0 rfl z0 a1 a1 b2 z0)
            have hu1 : u f1 = a1 := by exact (heq f1 hne1).trans (st4_at_1 rfl z0 a1 a1 b2 z0)
            have hw3 : w dmv = b2 := by rw [hdm]; exact st4_at_3 rfl z0 a1 a1 b2 z0
            rw [hu0, hw3] at ht0
            rw [hu1, hw3] at ht1
            let dv := u dmv
            have hdz' : dv ≠ z0 := ht0.1.symm
            have hda' : dv ≠ a1 := ht1.1.symm
            have hdb' : dv ≠ b2 := by
              have h := hdne; rw [hw3] at h; exact h
            have hu_eq : u = st4 z0 a1 a1 dv z0 := by
              apply st4_ext hn4 hu0 hu1
              · exact (heq f2 hne2).trans (st4_at_2 rfl z0 a1 a1 b2 z0)
              · exact congrArg u hdm.symm
              · exact h_utail
            rw [hu_eq] at huC
            by_cases hdc3 : dv = c3
            · rw [hdc3] at huC
              have heq' := (hC (st4 b2 a1 a1 c3 z0)).2 _ _ huC
                (st4_closedNb_d0 hn4 z0 a1 a1 c3 z0 b2) hCd2
                (st4_closedNb_d1 hn4 h24 h12.symm)
              have := congrFun heq' f0
              rw [st4_at_0 rfl, st4_at_0 rfl] at this; exact h02 this
            · have hdc4 : dv = c4 := by
                have := dv.isLt
                have v0 : dv.val ≠ 0 := fun e => hdz' (Fin.ext e)
                have v1 : dv.val ≠ 1 := fun e => hda' (Fin.ext e)
                have v2 : dv.val ≠ 2 := fun e => hdb' (Fin.ext e)
                have v3 : dv.val ≠ 3 := fun e => hdc3 (Fin.ext e)
                exact Fin.ext (by omega)
              rw [hdc4] at huC
              have heq' := (hC (st4 b2 a1 a1 c4 z0)).2 _ _ huC
                (st4_closedNb_d0 hn4 z0 a1 a1 c4 z0 b2) hCd3
                (st4_closedNb_d1 hn4 h23 h12.symm)
              have := congrFun heq' f0
              rw [st4_at_0 rfl, st4_at_0 rfl] at this; exact h02 this

/-- Main Impossibility Theorem: No Hanoi graph `H_p^n` with `4 ≤ p` and `3 ≤ n` admits a 1-perfect code. -/
theorem no_perfectCode_hanoi_of_ge_four_ge_three {p n : Nat} (hp : 4 ≤ p) (hn : 3 ≤ n) :
    ¬ ∃ C : State p n → Prop, IsPerfectCode (HanoiAdj (p := p) (n := n)) C := by
  rintro ⟨C, hC⟩
  let z0 : Fin p := ⟨0, by omega⟩
  let a1 : Fin p := ⟨1, by omega⟩
  let b2 : Fin p := ⟨2, by omega⟩
  let c3 : Fin p := ⟨3, by omega⟩
  have h01 : z0 ≠ a1 := by simp [z0, a1, Fin.ext_iff]
  have h02 : z0 ≠ b2 := by simp [z0, b2, Fin.ext_iff]
  have h03 : z0 ≠ c3 := by simp [z0, c3, Fin.ext_iff]
  have h12 : a1 ≠ b2 := by simp [a1, b2, Fin.ext_iff]
  have h13 : a1 ≠ c3 := by simp [a1, c3, Fin.ext_iff]
  have h23 : b2 ≠ c3 := by simp [b2, c3, Fin.ext_iff]
  obtain ⟨hn4, d, hdz, hda, hdb, hdc, hC_d⟩ :=
    forced_four_tuple hp hn hC h01 h02 h03 h12 h13 h23
  by_cases hp4 : p = 4
  · subst hp4
    have hlt := d.isLt
    have d0 : d.val ≠ 0 := fun e => hdz (Fin.ext (by dsimp [z0]; exact e))
    have d1 : d.val ≠ 1 := fun e => hda (Fin.ext (by dsimp [a1]; exact e))
    have d2 : d.val ≠ 2 := fun e => hdb (Fin.ext (by dsimp [b2]; exact e))
    have d3 : d.val ≠ 3 := fun e => hdc (Fin.ext (by dsimp [c3]; exact e))
    omega
  · by_cases hp6 : 6 ≤ p
    · obtain ⟨e, hen⟩ := exists_not_mem_of_length_lt [z0, a1, b2, c3, d] (by simp; omega)
      have he0 : z0 ≠ e := fun h => hen (by simp [h])
      have he1 : a1 ≠ e := fun h => hen (by simp [h])
      have he2 : b2 ≠ e := fun h => hen (by simp [h])
      have he3 : c3 ≠ e := fun h => hen (by simp [h])
      have hed : d ≠ e := fun h => hen (by simp [h])
      obtain ⟨_, f, _, hfa, hfb, hfe, hC_f⟩ :=
        forced_four_tuple hp hn hC h01 h02 he0 h12 he1 he2
      let br : State p n := st4 a1 b2 e d z0
      have hbr1 : ClosedNb (HanoiAdj (p := p) (n := n)) (st4 a1 b2 c3 d z0) br :=
        st4_closedNb_d2 hn4 h13 h23 he1 he2
      have hbr2 : ClosedNb (HanoiAdj (p := p) (n := n)) (st4 a1 b2 e f z0) br :=
        st4_closedNb_d3 hn4 hfa.symm hfb.symm hfe.symm hda.symm hdb.symm hed.symm
      have heq := (hC br).2 _ _ hC_d hbr1 hC_f hbr2
      have h2eq := congrFun heq ⟨2, Nat.lt_of_lt_of_le (by decide) hn4⟩
      rw [st4_at_2 rfl, st4_at_2 rfl] at h2eq
      exact he3 h2eq
    · have hp5 : p = 5 := by omega
      subst hp5
      exact no_perfectCode_hanoi_p5 hn hC

/-- Complete characterization of 1-perfect code existence in Hanoi graphs `H_p^n` (`p ≥ 1, n ≥ 1`). -/
theorem exists_perfectCode_hanoi_iff (p n : Nat) (hp : 1 ≤ p) (hn : 1 ≤ n) :
    (∃ C : State p n → Prop, IsPerfectCode (HanoiAdj (p := p) (n := n)) C) ↔ p ≤ 3 ∨ n ≤ 2 := by
  constructor
  · intro hex
    by_cases h : p ≤ 3 ∨ n ≤ 2
    · exact h
    · exfalso
      have hp4 : 4 ≤ p := by omega
      have hn3 : 3 ≤ n := by omega
      exact no_perfectCode_hanoi_of_ge_four_ge_three hp4 hn3 hex
  · intro h
    cases h with
    | inl hp3 =>
        by_cases h1 : p = 1
        · subst h1; exact hanoi_perfectCode_p1 n
        · by_cases h2 : p = 2
          · subst h2; exact hanoi_perfectCode_p2 hn
          · have h3 : p = 3 := by omega
            subst h3; exact hanoi_perfectCode_p3 n
    | inr hn2 =>
        by_cases h1 : n = 1
        · subst h1; exact hanoi_perfectCode_n1 hp
        · have h2 : n = 2 := by omega
          subst h2; exact hanoi_perfectCode_n2 hp

/-! ## Section 1.4: Universal 1-Perfect Codes in Sierpiński Graphs `S_p^n`

The code is described by a block-parsing automaton reading the discs from the largest
(`n - 1`) down to the smallest (`0`). State `none` = no open block, `some c` = an open block
started by peg `c`; reading `c` again closes the block. A state is a codeword iff the word
(prefixed by a virtual peg `z` when `n` is odd) splits completely into blocks `c (≠c)* c`. -/

def sstep {p : Nat} (s : Option (Fin p)) (x : Fin p) : Option (Fin p) :=
  match s with
  | none => some x
  | some c => if x = c then none else some c

theorem sstep_sstep {p : Nat} (s : Option (Fin p)) (x : Fin p) : sstep (sstep s x) x = s := by
  cases s with
  | none => simp [sstep]
  | some c =>
    by_cases h : x = c
    · subst h; simp [sstep]
    · simp [sstep, h]

theorem sstep_eq_none {p : Nat} {s : Option (Fin p)} {x : Fin p} (h : sstep s x = none) :
    s = some x := by
  cases s with
  | none => simp [sstep] at h
  | some c =>
    by_cases hc : x = c
    · rw [hc]
    · simp [sstep, hc] at h

def iterStep {p : Nat} (s : Option (Fin p)) (x : Fin p) : Nat → Option (Fin p)
  | 0 => s
  | t + 1 => sstep (iterStep s x t) x

theorem iterStep_eq {p : Nat} (s : Option (Fin p)) (x : Fin p) (t : Nat) :
    iterStep s x t = if t % 2 = 0 then s else sstep s x := by
  induction t with
  | zero =>
    show s = if 0 % 2 = 0 then s else sstep s x
    rw [ite_eq_left (show 0 % 2 = 0 by decide)]
  | succ t ih =>
    show sstep (iterStep s x t) x = _
    rw [ih]
    by_cases ht : t % 2 = 0
    · have h1 : ¬ (t + 1) % 2 = 0 := by omega
      rw [ite_eq_left ht, ite_eq_right h1]
    · have h1 : (t + 1) % 2 = 0 := by omega
      rw [ite_eq_right ht, ite_eq_left h1, sstep_sstep]

/-- Key automaton identity behind the Sierpiński bridge edges `W i j^h ~ W j i^h`. -/
theorem sier_key {p : Nat} (s : Option (Fin p)) {i j : Fin p} (hij : i ≠ j) {h : Nat}
    (hh : 1 ≤ h) :
    iterStep (sstep s j) i h = none ↔ iterStep (sstep s i) j (h - 1) = none := by
  rw [iterStep_eq, iterStep_eq]
  by_cases he : h % 2 = 0
  · have ho : ¬ (h - 1) % 2 = 0 := by omega
    rw [ite_eq_left he, ite_eq_right ho]
    cases s with
    | none => simp [sstep, Ne.symm hij]
    | some c =>
      by_cases hic : i = c
      · subst hic; simp [sstep, Ne.symm hij]
      · by_cases hjc : j = c
        · subst hjc; simp [sstep, hic]
        · simp [sstep, hic, hjc]
  · have ho : (h - 1) % 2 = 0 := by omega
    rw [ite_eq_right he, ite_eq_left ho]
    cases s with
    | none => simp [sstep, hij]
    | some c =>
      by_cases hic : i = c
      · subst hic; simp [sstep, Ne.symm hij]
      · by_cases hjc : j = c
        · subst hjc; simp [sstep, hic]
        · simp [sstep, hic, hjc]

/-- State of the automaton after reading the `m` largest discs of `u`. -/
def sscan {p n : Nat} (s0 : Option (Fin p)) (u : State p n) : Nat → Option (Fin p)
  | 0 => s0
  | m + 1 => if hm : m < n then sstep (sscan s0 u m) (u ⟨n - 1 - m, by omega⟩) else sscan s0 u m

theorem sscan_succ {p n : Nat} (s0 : Option (Fin p)) (u : State p n) {m : Nat} (hm : m < n) :
    sscan s0 u (m + 1) = sstep (sscan s0 u m) (u ⟨n - 1 - m, by omega⟩) := by
  show (if hm' : m < n then sstep (sscan s0 u m) (u ⟨n - 1 - m, by omega⟩) else sscan s0 u m) =
    sstep (sscan s0 u m) (u ⟨n - 1 - m, by omega⟩)
  rw [dite_eq_left hm]

theorem sscan_succ_ge {p n : Nat} (s0 : Option (Fin p)) (u : State p n) {m : Nat}
    (hm : ¬ m < n) : sscan s0 u (m + 1) = sscan s0 u m := by
  show (if hm' : m < n then sstep (sscan s0 u m) (u ⟨n - 1 - m, by omega⟩) else sscan s0 u m) =
    sscan s0 u m
  rw [dite_eq_right hm]

theorem sscan_congr {p n : Nat} (s0 : Option (Fin p)) {u v : State p n} :
    ∀ m : Nat, (∀ i : Fin n, n - m ≤ i.val → u i = v i) → sscan s0 u m = sscan s0 v m
  | 0, _ => rfl
  | m + 1, h => by
    by_cases hm : m < n
    · rw [sscan_succ s0 u hm, sscan_succ s0 v hm,
        sscan_congr s0 m (fun i hi => h i (by omega)),
        h ⟨n - 1 - m, by omega⟩ (by show n - (m + 1) ≤ n - 1 - m; omega)]
    · rw [sscan_succ_ge s0 u hm, sscan_succ_ge s0 v hm]
      exact sscan_congr s0 m (fun i hi => h i (by omega))

theorem sscan_block {p n : Nat} (s0 : Option (Fin p)) (u : State p n) (j : Fin p) (m : Nat) :
    ∀ t : Nat, m + t ≤ n → (∀ k : Fin n, n - (m + t) ≤ k.val → k.val < n - m → u k = j) →
      sscan s0 u (m + t) = iterStep (sscan s0 u m) j t
  | 0, _, _ => rfl
  | t + 1, hle, hj => by
    have hlt : m + t < n := by omega
    show sscan s0 u (m + (t + 1)) = sstep (iterStep (sscan s0 u m) j t) j
    rw [show m + (t + 1) = (m + t) + 1 by omega, sscan_succ s0 u hlt,
      sscan_block s0 u j m t (by omega) (fun k hk1 hk2 => hj k (by omega) hk2),
      hj ⟨n - 1 - (m + t), by omega⟩ (by show n - (m + (t + 1)) ≤ n - 1 - (m + t); omega)
        (by show n - 1 - (m + t) < n - m; omega)]

def sierStart {p : Nat} (z : Fin p) (n : Nat) : Option (Fin p) :=
  if n % 2 = 0 then none else some z

/-- The explicit Sierpiński 1-perfect code. -/
def sierCode {p n : Nat} (z : Fin p) (u : State p n) : Prop :=
  sscan (sierStart z n) u n = none

theorem sier_const_lettered {p n : Nat} (z : Fin p) (hn : 1 ≤ n) (v : State p n) (j : Fin p)
    (hv : ∀ k : Fin n, v k = j) : sscan (sierStart z n) v (n - 1) ≠ none := by
  have hb := sscan_block (sierStart z n) v j 0 (n - 1) (by omega) (fun k _ _ => hv k)
  rw [Nat.zero_add] at hb
  rw [hb, iterStep_eq]
  show (if (n - 1) % 2 = 0 then sierStart z n else sstep (sierStart z n) j) ≠ none
  unfold sierStart
  by_cases he : n % 2 = 0
  · have ho : ¬ (n - 1) % 2 = 0 := by omega
    rw [ite_eq_right ho, ite_eq_left he]; simp [sstep]
  · have ho : (n - 1) % 2 = 0 := by omega
    rw [ite_eq_left ho, ite_eq_right he]; simp

theorem sier_extra_iff {p n : Nat} (s0 : Option (Fin p)) {c v : State p n} (hn : 1 ≤ n)
    (h : Fin n) (hh : 1 ≤ h.val) (hne : c h ≠ v h)
    (habove : ∀ i : Fin n, h.val < i.val → c i = v i)
    (hbelow : ∀ k : Fin n, k.val < h.val → c k = v h ∧ v k = c h) :
    sscan s0 c n = none ↔ sscan s0 v (n - 1) = none := by
  have hlt := h.isLt
  obtain ⟨m0, hm0def⟩ : ∃ m0, m0 = n - 1 - h.val := ⟨_, rfl⟩
  have hs : sscan s0 c m0 = sscan s0 v m0 :=
    sscan_congr s0 m0 (fun i hi => habove i (by omega))
  have hm0 : m0 < n := by omega
  have hidx : (⟨n - 1 - m0, by omega⟩ : Fin n) = h :=
    Fin.ext (by show n - 1 - m0 = h.val; omega)
  have hc1 : sscan s0 c (m0 + 1) = sstep (sscan s0 v m0) (c h) := by
    rw [sscan_succ s0 c hm0, hs, hidx]
  have hv1 : sscan s0 v (m0 + 1) = sstep (sscan s0 v m0) (v h) := by
    rw [sscan_succ s0 v hm0, hidx]
  have hcb := sscan_block s0 c (v h) (m0 + 1) h.val (by omega)
    (fun k _ hk2 => (hbelow k (by omega)).1)
  have hvb := sscan_block s0 v (c h) (m0 + 1) (h.val - 1) (by omega)
    (fun k _ hk2 => (hbelow k (by omega)).2)
  rw [hc1] at hcb
  rw [hv1] at hvb
  have e1 : m0 + 1 + h.val = n := by omega
  have e2 : m0 + 1 + (h.val - 1) = n - 1 := by omega
  rw [e1] at hcb
  rw [e2] at hvb
  rw [hcb, hvb]
  exact sier_key (sscan s0 v m0) (Ne.symm hne) hh

theorem exists_min_nat (P : Nat → Prop) :
    ∀ N k, k < N → P k → ∃ m, P m ∧ ∀ j, j < m → ¬ P j := by
  intro N
  induction N with
  | zero => intro k hk; exact absurd hk (Nat.not_lt_zero _)
  | succ N ih =>
    intro k hk hPk
    by_cases h : ∃ j, j < k ∧ P j
    · obtain ⟨j, hj, hPj⟩ := h
      exact ih j (by omega) hPj
    · exact ⟨k, hPk, fun j hj hPj => h ⟨j, hj, hPj⟩⟩

theorem sier_extra_exists {p n : Nat} (v : State p n) (h : Fin n) (j : Fin p)
    (hbelow : ∀ k : Fin n, k.val < h.val → v k = j) :
    ∃ e : State p n, e h = j ∧ (∀ i : Fin n, h.val < i.val → e i = v i) ∧
      (∀ k : Fin n, k.val < h.val → e k = v h ∧ v k = e h) := by
  refine ⟨fun k => if h.val < k.val then v k else if k.val = h.val then j else v h, ?_, ?_, ?_⟩
  · show (if h.val < h.val then v h else if h.val = h.val then j else v h) = j
    rw [ite_eq_right (Nat.lt_irrefl _), ite_eq_left rfl]
  · intro i hi
    show (if h.val < i.val then v i else if i.val = h.val then j else v h) = v i
    rw [ite_eq_left hi]
  · intro k hk
    have h1 : ¬ h.val < k.val := by omega
    have h2 : ¬ k.val = h.val := by omega
    refine ⟨?_, ?_⟩
    · show (if h.val < k.val then v k else if k.val = h.val then j else v h) = v h
      rw [ite_eq_right h1, ite_eq_right h2]
    · show v k = (if h.val < h.val then v h else if h.val = h.val then j else v h)
      rw [ite_eq_right (Nat.lt_irrefl _), ite_eq_left rfl]; exact hbelow k hk

theorem sier_nb_cases {p n : Nat} {c v : State p n}
    (hcv : ClosedNb (SierpinskiAdj (p := p) (n := n)) c v) :
    (∀ i : Fin n, 1 ≤ i.val → c i = v i) ∨
    (∃ h : Fin n, 1 ≤ h.val ∧ c h ≠ v h ∧ (∀ i : Fin n, h.val < i.val → c i = v i) ∧
      (∀ k : Fin n, k.val < h.val → c k = v h ∧ v k = c h)) := by
  rcases hcv with heq | ⟨h, hne, habove, hbelow⟩
  · left; intro i _; rw [heq]
  · by_cases h0 : h.val = 0
    · left; intro i hi; exact habove i (by omega)
    · right; exact ⟨h, by omega, hne, habove, hbelow⟩

theorem sier_extra_unique {p n : Nat} {c₁ c₂ v : State p n} (hn : 1 ≤ n)
    {h₁ h₂ : Fin n} (hh₁ : 1 ≤ h₁.val) (hh₂ : 1 ≤ h₂.val)
    (hne₁ : c₁ h₁ ≠ v h₁) (ha₁ : ∀ i : Fin n, h₁.val < i.val → c₁ i = v i)
    (hb₁ : ∀ k : Fin n, k.val < h₁.val → c₁ k = v h₁ ∧ v k = c₁ h₁)
    (hne₂ : c₂ h₂ ≠ v h₂) (ha₂ : ∀ i : Fin n, h₂.val < i.val → c₂ i = v i)
    (hb₂ : ∀ k : Fin n, k.val < h₂.val → c₂ k = v h₂ ∧ v k = c₂ h₂) : c₁ = c₂ := by
  have f0lt : 0 < n := by omega
  have e₁ : v ⟨0, f0lt⟩ = c₁ h₁ := (hb₁ ⟨0, f0lt⟩ (by show 0 < h₁.val; omega)).2
  have e₂ : v ⟨0, f0lt⟩ = c₂ h₂ := (hb₂ ⟨0, f0lt⟩ (by show 0 < h₂.val; omega)).2
  have hval : h₁.val = h₂.val := by
    apply Classical.byContradiction; intro hne
    by_cases hl : h₁.val < h₂.val
    · have h3 := (hb₂ h₁ hl).2
      exact hne₁ (by rw [h3, ← e₂, e₁])
    · have hl' : h₂.val < h₁.val := by omega
      have h3 := (hb₁ h₂ hl').2
      exact hne₂ (by rw [h3, ← e₁, e₂])
  have hh : h₁ = h₂ := Fin.ext hval
  rw [← hh] at ha₂ hb₂ e₂
  funext i
  by_cases hi : h₁.val < i.val
  · rw [ha₁ i hi, ha₂ i hi]
  · by_cases hi' : i.val = h₁.val
    · have hih : i = h₁ := Fin.ext hi'
      rw [hih, ← e₁, ← e₂]
    · have hk : i.val < h₁.val := by omega
      rw [(hb₁ i hk).1, (hb₂ i hk).1]

/-- Main Sierpiński theorem: `sierCode z` is a 1-perfect code of `S_p^n` for every `n ≥ 1`. -/
theorem sierCode_perfect {p n : Nat} (z : Fin p) (hn : 1 ≤ n) :
    IsPerfectCode (SierpinskiAdj (p := p) (n := n)) (sierCode z) := by
  intro v
  obtain ⟨f0, hf0⟩ : ∃ f : Fin n, f.val = 0 := ⟨⟨0, by omega⟩, rfl⟩
  have hsucc : ∀ u : State p n, sscan (sierStart z n) u n =
      sstep (sscan (sierStart z n) u (n - 1)) (u f0) := by
    intro u
    have h1 : n - 1 < n := by omega
    have hs := sscan_succ (sierStart z n) u h1
    rw [show n - 1 + 1 = n by omega] at hs
    rw [hs]
    have hidx : (⟨n - 1 - (n - 1), by omega⟩ : Fin n) = f0 :=
      Fin.ext (by show n - 1 - (n - 1) = f0.val; omega)
    rw [hidx]
  constructor
  · cases hs1 : sscan (sierStart z n) v (n - 1) with
    | some x =>
      refine ⟨setDisc v f0 x, ?_, ?_⟩
      · show sscan (sierStart z n) (setDisc v f0 x) n = none
        rw [hsucc, setDisc_self,
          sscan_congr (sierStart z n) (n - 1) (u := setDisc v f0 x) (v := v)
            (fun i hi => setDisc_ne v (Fin.ne_of_val_ne (by omega)) x), hs1]
        simp [sstep]
      · by_cases hx : x = v f0
        · left; funext i
          by_cases hi : i = f0
          · rw [hi, setDisc_self, hx]
          · exact setDisc_ne v hi x
        · right
          refine ⟨f0, ?_, ?_, ?_⟩
          · rw [setDisc_self]; exact hx
          · intro i hi; exact setDisc_ne v (Fin.ne_of_val_ne (by omega)) x
          · intro j hj; exact absurd hj (by omega)
    | none =>
      have hnc : ¬ ∀ k : Fin n, v k = v f0 := fun hall =>
        sier_const_lettered z hn v (v f0) hall hs1
      obtain ⟨k0, hk0⟩ : ∃ k : Fin n, v k ≠ v f0 :=
        Classical.byContradiction fun hno => hnc fun k =>
          Classical.byContradiction fun hk => hno ⟨k, hk⟩
      obtain ⟨hN, ⟨hlt, hneq⟩, hmin⟩ := exists_min_nat
        (fun k => ∃ hk : k < n, v ⟨k, hk⟩ ≠ v f0) (k0.val + 1) k0.val (by omega) ⟨k0.isLt, hk0⟩
      have hN1 : 1 ≤ hN := by
        apply Classical.byContradiction; intro h0
        have hF : (⟨hN, hlt⟩ : Fin n) = f0 := Fin.ext (by show hN = f0.val; omega)
        exact hneq (by rw [hF])
      have hbelow : ∀ k : Fin n, k.val < hN → v k = v f0 := fun k hk =>
        Classical.byContradiction fun hne => hmin k.val hk ⟨k.isLt, hne⟩
      obtain ⟨e, he_h, he_above, he_below⟩ :=
        sier_extra_exists v ⟨hN, hlt⟩ (v f0) hbelow
      have hne' : e ⟨hN, hlt⟩ ≠ v ⟨hN, hlt⟩ := by rw [he_h]; exact Ne.symm hneq
      refine ⟨e, ?_, Or.inr ⟨⟨hN, hlt⟩, hne', he_above, he_below⟩⟩
      exact (sier_extra_iff (sierStart z n) hn ⟨hN, hlt⟩ hN1 hne' he_above he_below).2 hs1
  · intro c₁ c₂ hc₁ hn₁ hc₂ hn₂
    have hagree0 : ∀ c : State p n, (∀ i : Fin n, 1 ≤ i.val → c i = v i) → sierCode z c →
        sscan (sierStart z n) v (n - 1) = some (c f0) := by
      intro c hag hc
      have h := hc
      unfold sierCode at h
      rw [hsucc, sscan_congr (sierStart z n) (n - 1) (u := c) (v := v)
        (fun i hi => hag i (by omega))] at h
      exact sstep_eq_none h
    rcases sier_nb_cases hn₁ with hq₁ | ⟨h₁, hh₁, hne₁, ha₁, hb₁⟩ <;>
    rcases sier_nb_cases hn₂ with hq₂ | ⟨h₂, hh₂, hne₂, ha₂, hb₂⟩
    · have e1 := hagree0 c₁ hq₁ hc₁
      have e2 := hagree0 c₂ hq₂ hc₂
      have h0 : c₁ f0 = c₂ f0 := Option.some.inj (e1.symm.trans e2)
      funext i
      by_cases hi : i = f0
      · rw [hi]; exact h0
      · have hi1 : 1 ≤ i.val := by
          apply Classical.byContradiction; intro hlt1
          exact hi (Fin.ext (by omega))
        rw [hq₁ i hi1, hq₂ i hi1]
    · have e1 := hagree0 c₁ hq₁ hc₁
      have e2 := (sier_extra_iff (sierStart z n) hn h₂ hh₂ hne₂ ha₂ hb₂).1 hc₂
      cases e1.symm.trans e2
    · have e2 := hagree0 c₂ hq₂ hc₂
      have e1 := (sier_extra_iff (sierStart z n) hn h₁ hh₁ hne₁ ha₁ hb₁).1 hc₁
      cases e2.symm.trans e1
    · exact sier_extra_unique hn hh₁ hh₂ hne₁ ha₁ hb₁ hne₂ ha₂ hb₂

/-- Every Sierpiński graph `S_p^n` (`p ≥ 1, n ≥ 1`) admits a 1-perfect code. -/
theorem exists_perfectCode_sierpinski (p n : Nat) (hp : 1 ≤ p) (hn : 1 ≤ n) :
    ∃ C : State p n → Prop, IsPerfectCode (SierpinskiAdj (p := p) (n := n)) C :=
  ⟨sierCode ⟨0, hp⟩, sierCode_perfect ⟨0, hp⟩ hn⟩

/-- Dichotomy: for `p ≥ 4, n ≥ 3`, `H_p^n` has no 1-perfect code while `S_p^n` has one. -/
theorem perfectCode_dichotomy_hanoi_vs_sierpinski {p n : Nat} (hp : 4 ≤ p) (hn : 3 ≤ n) :
    (¬ ∃ C : State p n → Prop, IsPerfectCode (HanoiAdj (p := p) (n := n)) C) ∧
    (∃ C : State p n → Prop, IsPerfectCode (SierpinskiAdj (p := p) (n := n)) C) :=
  ⟨no_perfectCode_hanoi_of_ge_four_ge_three hp hn,
   exists_perfectCode_sierpinski p n (by omega) (by omega)⟩

/-- `w` is the (unique) non-clique neighbour of `c` in `S_p^n`. -/
def sierIsExtra {p n : Nat} (c w : State p n) : Prop :=
  ∃ h : Fin n, 1 ≤ h.val ∧ w h ≠ c h ∧ (∀ i : Fin n, h.val < i.val → w i = c i) ∧
    (∀ k : Fin n, k.val < h.val → w k = c h ∧ c k = w h)

noncomputable def sierExtra {p n : Nat} (c : State p n) : State p n :=
  haveI := Classical.propDecidable (∃ w, sierIsExtra c w)
  if h : ∃ w, sierIsExtra c w then Classical.choose h else c

theorem sierExtra_eq {p n : Nat} (hn : 1 ≤ n) {c w : State p n} (hw : sierIsExtra c w) :
    w = sierExtra c := by
  have hex : ∃ w, sierIsExtra c w := ⟨w, hw⟩
  unfold sierExtra
  rw [dite_eq_left hex]
  obtain ⟨h₁, hh₁, hne₁, ha₁, hb₁⟩ := hw
  obtain ⟨h₂, hh₂, hne₂, ha₂, hb₂⟩ := Classical.choose_spec hex
  exact sier_extra_unique hn hh₁ hh₂ hne₁ ha₁ hb₁ hne₂ ha₂ hb₂

/-- Closed neighbourhood list of `c` in `S_p^n` (length `p + 1`). -/
noncomputable def sierNb {p n : Nat} (f0 : Fin n) (c : State p n) : List (State p n) :=
  (List.finRange p).map (fun y => setDisc c f0 y) ++ [sierExtra c]

/-- Sphere-packing lower bound for domination in `S_p^n`: `p^n ≤ |L| · (p + 1)`. -/
theorem sierpinski_dom_lower_bound {p n : Nat} (hn : 1 ≤ n) (L : List (State p n))
    (hL : IsDomList (SierpinskiAdj (p := p) (n := n)) L) : p ^ n ≤ L.length * (p + 1) := by
  obtain ⟨f0, hf0⟩ : ∃ f : Fin n, f.val = 0 := ⟨⟨0, by omega⟩, rfl⟩
  have h := card_le_of_cover (allStates p n) (allStates_nodup n) L (sierNb f0)
    (fun v _ => by
      obtain ⟨c, hcL, hcv⟩ := hL v
      refine ⟨c, hcL, ?_⟩
      show v ∈ (List.finRange p).map (fun y => setDisc c f0 y) ++ [sierExtra c]
      rcases sier_nb_cases hcv with hq | ⟨h, hh, hne, ha, hb⟩
      · apply List.mem_append_left
        apply List.mem_map.mpr
        refine ⟨v f0, List.mem_finRange _, ?_⟩
        show setDisc c f0 (v f0) = v
        funext i
        by_cases hi : i = f0
        · rw [hi, setDisc_self]
        · rw [setDisc_ne c hi]
          exact hq i (by
            apply Classical.byContradiction; intro h0
            exact hi (Fin.ext (by omega)))
      · apply List.mem_append_right
        rw [← sierExtra_eq hn (c := c) (w := v)
          ⟨h, hh, Ne.symm hne, fun i hi => (ha i hi).symm,
            fun k hk => ⟨(hb k hk).2, (hb k hk).1⟩⟩]
        exact List.mem_singleton_self v)
    (p + 1) (fun c _ => by simp [sierNb])
  rw [allStates_length] at h
  exact h

/-! ## Section 1.5: Exact Domination Number of `H_p^2` -/

theorem hanoi2_extreme_dom {p : Nat} {c : State p 2} {a : Fin p}
    (h : ClosedNb (HanoiAdj (p := p) (n := 2)) c (constState a)) : c ⟨1, by decide⟩ = a := by
  rcases h with heq | ⟨d, _, heq, htop⟩
  · subst heq; rfl
  · by_cases hd : d.val = 1
    · have h0 : (⟨0, by decide⟩ : Fin 2).val < d.val := by show 0 < d.val; omega
      have ht := htop ⟨0, by decide⟩ h0
      have hc0 : c ⟨0, by decide⟩ = a :=
        heq ⟨0, by decide⟩ (Fin.ne_of_val_ne (by show 0 ≠ d.val; omega))
      exact absurd hc0 ht.2
    · exact heq ⟨1, by decide⟩ (Fin.ne_of_val_ne (by show 1 ≠ d.val; omega))

/-- `γ(H_p^2) = p`: the `p` extreme states dominate, and every dominating list has `≥ p` entries. -/
theorem domination_H2_exact {p : Nat} :
    (∃ L : List (State p 2), L.length = p ∧ IsDomList (HanoiAdj (p := p) (n := 2)) L) ∧
    (∀ L : List (State p 2), IsDomList (HanoiAdj (p := p) (n := 2)) L → p ≤ L.length) := by
  constructor
  · refine ⟨(List.finRange p).map (fun a => constState a), by simp, ?_⟩
    intro v
    refine ⟨constState (v ⟨1, by decide⟩), List.mem_map.mpr ⟨_, List.mem_finRange _, rfl⟩, ?_⟩
    have hv : v = setDisc (constState (v ⟨1, by decide⟩)) ⟨0, by decide⟩ (v ⟨0, by decide⟩) := by
      funext i
      by_cases hi : i.val = 0
      · have hi0 : i = ⟨0, by decide⟩ := Fin.ext hi
        rw [hi0, setDisc_self]
      · have hi1 : i = ⟨1, by decide⟩ := Fin.ext (by have := i.isLt; show i.val = 1; omega)
        rw [setDisc_ne _ (Fin.ne_of_val_ne (by show i.val ≠ 0; exact hi))]
        show v i = v ⟨1, by decide⟩
        rw [hi1]
    rw [hv]
    exact closedNb_setDisc _ (fun j hj => absurd hj (Nat.not_lt_zero _))
  · intro L hL
    have h := card_le_of_cover ((List.finRange p).map (fun a => (constState a : State p 2)))
      (nodup_map_inj _ (fun x y hxy => by
        have hx := congrFun hxy ⟨0, by decide⟩; exact hx) (List.nodup_finRange p))
      L (fun c => [constState (c ⟨1, by decide⟩)])
      (fun v hv => by
        obtain ⟨a, _, rfl⟩ := List.mem_map.mp hv
        obtain ⟨c, hcL, hcv⟩ := hL (constState a)
        refine ⟨c, hcL, ?_⟩
        rw [hanoi2_extreme_dom hcv]
        exact List.mem_singleton_self _)
      1 (fun c _ => by simp)
    simpa using h

/-! ## Section 1.6: Two-Block Dominating Sets and `γ(H_p^n) < γ(S_p^n)`

Pegs are split into the blocks `X = [0, k)` and `Y = [k, 2k)` (`k = p / 2`) plus at most one
extra peg `2k`. The explicit list `twoBlockTriples p` of `twoBlockF p` triples dominates `H_p^3`
(`hanoi_H3_two_block_dom`, all `p ≥ 4`), and lifts to `H_p^n` (`twoBlockDom_isDom`). -/

def addm (k i j : Nat) : Nat := if i + j < k then i + j else i + j - k
def subm (k t i : Nat) : Nat := if i ≤ t then t - i else t + k - i

theorem addm_comm (k i j : Nat) : addm k i j = addm k j i := by
  unfold addm; rw [Nat.add_comm i j]

theorem subm_spec {k t i : Nat} (ht : t < k) (hi : i < k) :
    subm k t i < k ∧ addm k i (subm k t i) = t := by
  unfold subm
  by_cases h : i ≤ t
  · rw [ite_eq_left h]
    unfold addm
    rw [ite_eq_left (show i + (t - i) < k by omega)]
    omega
  · rw [ite_eq_right h]
    unfold addm
    rw [ite_eq_right (show ¬ i + (t + k - i) < k by omega)]
    omega

def sv (x : Nat) : Nat := if x = 0 then 1 else 0

theorem sv_ne (x : Nat) : sv x ≠ x := by
  unfold sv
  by_cases h : x = 0
  · rw [ite_eq_left h]; omega
  · rw [ite_eq_right h]; omega

theorem sv_le (x : Nat) : sv x ≤ 1 := by
  unfold sv
  by_cases h : x = 0
  · rw [ite_eq_left h]; exact Nat.le_refl 1
  · rw [ite_eq_right h]; omega

def tbT1X (p : Nat) : List (Nat × Nat × Nat) :=
  (List.range (p / 2)).flatMap (fun i => (List.range (p / 2)).map
    (fun j => (p / 2 + addm (p / 2) i j, i, j)))
def tbT1Y (p : Nat) : List (Nat × Nat × Nat) :=
  (List.range (p / 2)).flatMap (fun i => (List.range (p / 2)).map
    (fun j => (addm (p / 2) i j, p / 2 + i, p / 2 + j)))
def tbT2 (p : Nat) : List (Nat × Nat × Nat) := (List.range p).map (fun x => (x, x, sv x))
def tbT3 (p : Nat) : List (Nat × Nat × Nat) := (List.range p).map (fun x => (x, sv x, x))
def tbT4X (p : Nat) : List (Nat × Nat × Nat) :=
  (List.range (p / 2)).map (fun i => (p / 2 + addm (p / 2) i i, i, sv i))
def tbT4Y (p : Nat) : List (Nat × Nat × Nat) :=
  (List.range (p / 2)).map (fun i => (addm (p / 2) i i, p / 2 + i, p / 2 + sv i))
def tbE1 (p : Nat) : List (Nat × Nat × Nat) :=
  (List.range (p - 2 * (p / 2))).flatMap (fun r => (List.range p).map
    (fun c => (0, 2 * (p / 2) + r, c)))
def tbE2 (p : Nat) : List (Nat × Nat × Nat) :=
  (List.range (p - 2 * (p / 2))).flatMap (fun r => (List.range p).map
    (fun c => (0, c, 2 * (p / 2) + r)))
def tbE3 (p : Nat) : List (Nat × Nat × Nat) :=
  (List.range (p - 2 * (p / 2))).flatMap (fun r => (List.range p).map
    (fun b => (2 * (p / 2) + r, b, sv b)))

/-- The two-block index triples `(disc 0, disc 1, disc 2)` of the dominating set of `H_p^3`. -/
def twoBlockTriples (p : Nat) : List (Nat × Nat × Nat) :=
  tbT1X p ++ tbT1Y p ++ tbT2 p ++ tbT3 p ++ tbT4X p ++ tbT4Y p ++ tbE1 p ++ tbE2 p ++ tbE3 p

/-- Size of the two-block dominating set of `H_p^3`. -/
def twoBlockF (p : Nat) : Nat :=
  2 * ((p / 2) * (p / 2)) + 2 * p + 2 * (p / 2) + 3 * ((p - 2 * (p / 2)) * p)

theorem tb_len_sq (k : Nat) (f : Nat → Nat → Nat × Nat × Nat) :
    ((List.range k).flatMap (fun i => (List.range k).map (f i))).length = k * k := by
  rw [length_flatMap_const _ _ k]
  · rw [List.length_range]
  · intro a _; rw [List.length_map, List.length_range]

theorem tb_len_rect (m k : Nat) (f : Nat → Nat → Nat × Nat × Nat) :
    ((List.range m).flatMap (fun i => (List.range k).map (f i))).length = m * k := by
  rw [length_flatMap_const _ _ k]
  · rw [List.length_range]
  · intro a _; rw [List.length_map, List.length_range]

theorem twoBlockTriples_length (p : Nat) : (twoBlockTriples p).length = twoBlockF p := by
  unfold twoBlockTriples tbT1X tbT1Y tbT2 tbT3 tbT4X tbT4Y tbE1 tbE2 tbE3 twoBlockF
  simp only [List.length_append, List.length_map, List.length_range, tb_len_sq, tb_len_rect]
  omega

theorem mem_tbT1X {p i j : Nat} (hi : i < p / 2) (hj : j < p / 2) :
    (p / 2 + addm (p / 2) i j, i, j) ∈ tbT1X p :=
  List.mem_flatMap.mpr ⟨i, List.mem_range.mpr hi, List.mem_map.mpr ⟨j, List.mem_range.mpr hj, rfl⟩⟩
theorem mem_tbT1Y {p i j : Nat} (hi : i < p / 2) (hj : j < p / 2) :
    (addm (p / 2) i j, p / 2 + i, p / 2 + j) ∈ tbT1Y p :=
  List.mem_flatMap.mpr ⟨i, List.mem_range.mpr hi, List.mem_map.mpr ⟨j, List.mem_range.mpr hj, rfl⟩⟩
theorem mem_tbT2 {p x : Nat} (hx : x < p) : (x, x, sv x) ∈ tbT2 p :=
  List.mem_map.mpr ⟨x, List.mem_range.mpr hx, rfl⟩
theorem mem_tbT3 {p x : Nat} (hx : x < p) : (x, sv x, x) ∈ tbT3 p :=
  List.mem_map.mpr ⟨x, List.mem_range.mpr hx, rfl⟩
theorem mem_tbT4X {p i : Nat} (hi : i < p / 2) : (p / 2 + addm (p / 2) i i, i, sv i) ∈ tbT4X p :=
  List.mem_map.mpr ⟨i, List.mem_range.mpr hi, rfl⟩
theorem mem_tbT4Y {p i : Nat} (hi : i < p / 2) :
    (addm (p / 2) i i, p / 2 + i, p / 2 + sv i) ∈ tbT4Y p :=
  List.mem_map.mpr ⟨i, List.mem_range.mpr hi, rfl⟩
theorem mem_tbE1 {p r c : Nat} (hr : r < p - 2 * (p / 2)) (hc : c < p) :
    (0, 2 * (p / 2) + r, c) ∈ tbE1 p :=
  List.mem_flatMap.mpr ⟨r, List.mem_range.mpr hr, List.mem_map.mpr ⟨c, List.mem_range.mpr hc, rfl⟩⟩
theorem mem_tbE2 {p r c : Nat} (hr : r < p - 2 * (p / 2)) (hc : c < p) :
    (0, c, 2 * (p / 2) + r) ∈ tbE2 p :=
  List.mem_flatMap.mpr ⟨r, List.mem_range.mpr hr, List.mem_map.mpr ⟨c, List.mem_range.mpr hc, rfl⟩⟩
theorem mem_tbE3 {p r b : Nat} (hr : r < p - 2 * (p / 2)) (hb : b < p) :
    (2 * (p / 2) + r, b, sv b) ∈ tbE3 p :=
  List.mem_flatMap.mpr ⟨r, List.mem_range.mpr hr, List.mem_map.mpr ⟨b, List.mem_range.mpr hb, rfl⟩⟩

theorem tb_mem_T1X {p : Nat} {t : Nat × Nat × Nat} (h : t ∈ tbT1X p) : t ∈ twoBlockTriples p := by
  unfold twoBlockTriples; simp [h]
theorem tb_mem_T1Y {p : Nat} {t : Nat × Nat × Nat} (h : t ∈ tbT1Y p) : t ∈ twoBlockTriples p := by
  unfold twoBlockTriples; simp [h]
theorem tb_mem_T2 {p : Nat} {t : Nat × Nat × Nat} (h : t ∈ tbT2 p) : t ∈ twoBlockTriples p := by
  unfold twoBlockTriples; simp [h]
theorem tb_mem_T3 {p : Nat} {t : Nat × Nat × Nat} (h : t ∈ tbT3 p) : t ∈ twoBlockTriples p := by
  unfold twoBlockTriples; simp [h]
theorem tb_mem_T4X {p : Nat} {t : Nat × Nat × Nat} (h : t ∈ tbT4X p) : t ∈ twoBlockTriples p := by
  unfold twoBlockTriples; simp [h]
theorem tb_mem_T4Y {p : Nat} {t : Nat × Nat × Nat} (h : t ∈ tbT4Y p) : t ∈ twoBlockTriples p := by
  unfold twoBlockTriples; simp [h]
theorem tb_mem_E1 {p : Nat} {t : Nat × Nat × Nat} (h : t ∈ tbE1 p) : t ∈ twoBlockTriples p := by
  unfold twoBlockTriples; simp [h]
theorem tb_mem_E2 {p : Nat} {t : Nat × Nat × Nat} (h : t ∈ tbE2 p) : t ∈ twoBlockTriples p := by
  unfold twoBlockTriples; simp [h]
theorem tb_mem_E3 {p : Nat} {t : Nat × Nat × Nat} (h : t ∈ tbE3 p) : t ∈ twoBlockTriples p := by
  unfold twoBlockTriples; simp [h]

def fp {p : Nat} (hp : 0 < p) (x : Nat) : Fin p := ⟨x % p, Nat.mod_lt _ hp⟩

theorem fp_val {p : Nat} (hp : 0 < p) {x : Nat} (hx : x < p) : (fp hp x).val = x :=
  Nat.mod_eq_of_lt hx

theorem fp_fin {p : Nat} (hp : 0 < p) (y : Fin p) : fp hp y.val = y :=
  Fin.ext (Nat.mod_eq_of_lt y.isLt)

/-- Realise an index triple `(disc 0, disc 1, disc 2)` as a state of `H_p^3`. -/
def mk3 {p : Nat} (hp : 0 < p) (t : Nat × Nat × Nat) : State p 3 :=
  st3 (fp hp t.1) (fp hp t.2.1) (fp hp t.2.2) (fp hp t.1)

theorem mk3_eq {p : Nat} (hp : 0 < p) (a b c : Nat) :
    mk3 hp (a, b, c) = st3 (fp hp a) (fp hp b) (fp hp c) (fp hp a) := rfl

theorem state3_eq {p : Nat} (v : State p 3) (z : Fin p) :
    v = st3 (v ⟨0, by decide⟩) (v ⟨1, by decide⟩) (v ⟨2, by decide⟩) z :=
  st3_ext (by decide) rfl rfl rfl (fun i hi => absurd i.isLt (by omega))

theorem mk3_cover_d0 {p : Nat} (hp : 0 < p) (a : Nat) (v : State p 3) :
    ClosedNb (HanoiAdj (p := p) (n := 3))
      (mk3 hp (a, (v ⟨1, by decide⟩).val, (v ⟨2, by decide⟩).val)) v := by
  have key := st3_closedNb_d0 (p := p) (n := 3) (by decide) (fp hp a) (v ⟨1, by decide⟩)
    (v ⟨2, by decide⟩) (fp hp a) (v ⟨0, by decide⟩)
  rw [← state3_eq v (fp hp a)] at key
  rw [mk3_eq, fp_fin, fp_fin]
  exact key

theorem mk3_cover_d1 {p : Nat} (hp : 0 < p) (b : Nat) (hb : b < p) (v : State p 3)
    (h0b : (v ⟨0, by decide⟩).val ≠ b)
    (h01 : (v ⟨0, by decide⟩).val ≠ (v ⟨1, by decide⟩).val) :
    ClosedNb (HanoiAdj (p := p) (n := 3))
      (mk3 hp ((v ⟨0, by decide⟩).val, b, (v ⟨2, by decide⟩).val)) v := by
  have hab : v ⟨0, by decide⟩ ≠ fp hp b := fun h => h0b (by rw [h, fp_val hp hb])
  have hay : v ⟨0, by decide⟩ ≠ v ⟨1, by decide⟩ := fun h => h01 (by rw [h])
  have key := st3_closedNb_d1 (p := p) (n := 3) (by decide) (c := v ⟨2, by decide⟩)
    (z := v ⟨0, by decide⟩) hab hay
  rw [← state3_eq v (v ⟨0, by decide⟩)] at key
  rw [mk3_eq, fp_fin, fp_fin]
  exact key

theorem mk3_cover_d2 {p : Nat} (hp : 0 < p) (c : Nat) (hc : c < p) (v : State p 3)
    (h0c : (v ⟨0, by decide⟩).val ≠ c) (h1c : (v ⟨1, by decide⟩).val ≠ c)
    (h02 : (v ⟨0, by decide⟩).val ≠ (v ⟨2, by decide⟩).val)
    (h12 : (v ⟨1, by decide⟩).val ≠ (v ⟨2, by decide⟩).val) :
    ClosedNb (HanoiAdj (p := p) (n := 3))
      (mk3 hp ((v ⟨0, by decide⟩).val, (v ⟨1, by decide⟩).val, c)) v := by
  have hac : v ⟨0, by decide⟩ ≠ fp hp c := fun h => h0c (by rw [h, fp_val hp hc])
  have hbc : v ⟨1, by decide⟩ ≠ fp hp c := fun h => h1c (by rw [h, fp_val hp hc])
  have haw : v ⟨0, by decide⟩ ≠ v ⟨2, by decide⟩ := fun h => h02 (by rw [h])
  have hbw : v ⟨1, by decide⟩ ≠ v ⟨2, by decide⟩ := fun h => h12 (by rw [h])
  have key := st3_closedNb_d2 (p := p) (n := 3) (by decide) (z := v ⟨0, by decide⟩)
    hac hbc haw hbw
  rw [← state3_eq v (v ⟨0, by decide⟩)] at key
  rw [mk3_eq, fp_fin, fp_fin]
  exact key

/-- The two-block list dominates `H_p^3` for every `p ≥ 4`. -/
theorem hanoi_H3_two_block_dom {p : Nat} (hp : 0 < p) (hp4 : 4 ≤ p) :
    IsDomList (HanoiAdj (p := p) (n := 3)) ((twoBlockTriples p).map (mk3 hp)) := by
  intro v
  suffices h : ∃ t ∈ twoBlockTriples p, ClosedNb (HanoiAdj (p := p) (n := 3)) (mk3 hp t) v by
    obtain ⟨t, ht, hc⟩ := h
    exact ⟨mk3 hp t, List.mem_map.mpr ⟨t, ht, rfl⟩, hc⟩
  obtain ⟨x0, hx0⟩ : ∃ x, (v ⟨0, by decide⟩).val = x := ⟨_, rfl⟩
  obtain ⟨x1, hx1⟩ : ∃ x, (v ⟨1, by decide⟩).val = x := ⟨_, rfl⟩
  obtain ⟨x2, hx2⟩ : ∃ x, (v ⟨2, by decide⟩).val = x := ⟨_, rfl⟩
  have h0p : x0 < p := by rw [← hx0]; exact (v ⟨0, by decide⟩).isLt
  have h1p : x1 < p := by rw [← hx1]; exact (v ⟨1, by decide⟩).isLt
  have h2p : x2 < p := by rw [← hx2]; exact (v ⟨2, by decide⟩).isLt
  have D0 : ∀ a : Nat, ClosedNb (HanoiAdj (p := p) (n := 3)) (mk3 hp (a, x1, x2)) v := by
    intro a; have h := mk3_cover_d0 hp a v; rw [hx1, hx2] at h; exact h
  have D1 : ∀ b : Nat, b < p → x0 ≠ b → x0 ≠ x1 →
      ClosedNb (HanoiAdj (p := p) (n := 3)) (mk3 hp (x0, b, x2)) v := by
    intro b hb h0b h01
    have h := mk3_cover_d1 hp b hb v (by rw [hx0]; exact h0b) (by rw [hx0, hx1]; exact h01)
    rw [hx0, hx2] at h; exact h
  have D2 : ∀ c : Nat, c < p → x0 ≠ c → x1 ≠ c → x0 ≠ x2 → x1 ≠ x2 →
      ClosedNb (HanoiAdj (p := p) (n := 3)) (mk3 hp (x0, x1, c)) v := by
    intro c hc h0c h1c h02 h12
    have h := mk3_cover_d2 hp c hc v (by rw [hx0]; exact h0c) (by rw [hx1]; exact h1c)
      (by rw [hx0, hx2]; exact h02) (by rw [hx1, hx2]; exact h12)
    rw [hx0, hx1] at h; exact h
  have hk2 : 2 ≤ p / 2 := by omega
  by_cases cA : 2 * (p / 2) ≤ x1
  · have hm := mem_tbE1 (p := p) (r := x1 - 2 * (p / 2)) (c := x2) (by omega) h2p
    rw [show 2 * (p / 2) + (x1 - 2 * (p / 2)) = x1 by omega] at hm
    exact ⟨_, tb_mem_E1 hm, D0 0⟩
  by_cases cB : 2 * (p / 2) ≤ x2
  · have hm := mem_tbE2 (p := p) (r := x2 - 2 * (p / 2)) (c := x1) (by omega) h1p
    rw [show 2 * (p / 2) + (x2 - 2 * (p / 2)) = x2 by omega] at hm
    exact ⟨_, tb_mem_E2 hm, D0 0⟩
  by_cases cX : x1 < p / 2 ∧ x2 < p / 2
  · exact ⟨_, tb_mem_T1X (mem_tbT1X cX.1 cX.2), D0 _⟩
  by_cases cY : p / 2 ≤ x1 ∧ p / 2 ≤ x2
  · have hm := mem_tbT1Y (p := p) (i := x1 - p / 2) (j := x2 - p / 2) (by omega) (by omega)
    rw [show p / 2 + (x1 - p / 2) = x1 by omega, show p / 2 + (x2 - p / 2) = x2 by omega] at hm
    exact ⟨_, tb_mem_T1Y hm, D0 _⟩
  have h12 : x1 ≠ x2 := by omega
  by_cases c01 : x0 = x1
  · have s1 := sv_ne x0; have s2 := sv_le x0
    refine ⟨(x0, x1, sv x0), ?_, D2 (sv x0) (by omega) (by omega) (by omega) (by omega) h12⟩
    rw [← c01]; exact tb_mem_T2 (mem_tbT2 h0p)
  by_cases c02 : x0 = x2
  · have s1 := sv_ne x0; have s2 := sv_le x0
    refine ⟨(x0, sv x0, x2), ?_, D1 (sv x0) (by omega) (by omega) c01⟩
    rw [← c02]; exact tb_mem_T3 (mem_tbT3 h0p)
  by_cases cE : 2 * (p / 2) ≤ x0
  · have s1 := sv_ne x1; have s2 := sv_le x1
    have hm := mem_tbE3 (p := p) (r := x0 - 2 * (p / 2)) (b := x1) (by omega) h1p
    rw [show 2 * (p / 2) + (x0 - 2 * (p / 2)) = x0 by omega] at hm
    exact ⟨_, tb_mem_E3 hm, D2 (sv x1) (by omega) (by omega) (by omega) c02 h12⟩
  by_cases cx1 : x1 < p / 2
  · have hx2Y : p / 2 ≤ x2 := by omega
    by_cases cx0 : x0 < p / 2
    · obtain ⟨hblt, hbeq⟩ := subm_spec (k := p / 2) (t := x0) (i := x2 - p / 2) cx0 (by omega)
      have hm := mem_tbT1Y (p := p) (i := subm (p / 2) x0 (x2 - p / 2)) (j := x2 - p / 2)
        hblt (by omega)
      rw [addm_comm, hbeq, show p / 2 + (x2 - p / 2) = x2 by omega] at hm
      exact ⟨_, tb_mem_T1Y hm, D1 _ (by omega) (by omega) c01⟩
    · have ht : x0 - p / 2 < p / 2 := by omega
      obtain ⟨hclt, hceq⟩ := subm_spec (k := p / 2) (t := x0 - p / 2) (i := x1) ht cx1
      by_cases hcx : subm (p / 2) (x0 - p / 2) x1 = x1
      · have hm := mem_tbT4X (p := p) (i := x1) cx1
        rw [hcx] at hceq
        rw [hceq, show p / 2 + (x0 - p / 2) = x0 by omega] at hm
        have s1 := sv_ne x1; have s2 := sv_le x1
        exact ⟨_, tb_mem_T4X hm, D2 (sv x1) (by omega) (by omega) (by omega) c02 h12⟩
      · have hm := mem_tbT1X (p := p) (i := x1) (j := subm (p / 2) (x0 - p / 2) x1) cx1 hclt
        rw [hceq, show p / 2 + (x0 - p / 2) = x0 by omega] at hm
        exact ⟨_, tb_mem_T1X hm, D2 _ (by omega) (by omega) (Ne.symm hcx) c02 h12⟩
  · have hx1Y : p / 2 ≤ x1 := by omega
    have hx2X : x2 < p / 2 := by omega
    by_cases cx0 : p / 2 ≤ x0
    · have ht : x0 - p / 2 < p / 2 := by omega
      obtain ⟨hblt, hbeq⟩ := subm_spec (k := p / 2) (t := x0 - p / 2) (i := x2) ht hx2X
      have hm := mem_tbT1X (p := p) (i := subm (p / 2) (x0 - p / 2) x2) (j := x2) hblt hx2X
      rw [addm_comm, hbeq, show p / 2 + (x0 - p / 2) = x0 by omega] at hm
      exact ⟨_, tb_mem_T1X hm, D1 _ (by omega) (by omega) c01⟩
    · have hx0X : x0 < p / 2 := by omega
      obtain ⟨hclt, hceq⟩ :=
        subm_spec (k := p / 2) (t := x0) (i := x1 - p / 2) hx0X (by omega)
      by_cases hcx : subm (p / 2) x0 (x1 - p / 2) = x1 - p / 2
      · have hm := mem_tbT4Y (p := p) (i := x1 - p / 2) (by omega)
        rw [hcx] at hceq
        rw [hceq, show p / 2 + (x1 - p / 2) = x1 by omega] at hm
        have s1 := sv_ne (x1 - p / 2); have s2 := sv_le (x1 - p / 2)
        exact ⟨_, tb_mem_T4Y hm, D2 _ (by omega) (by omega) (by omega) c02 h12⟩
      · have hm := mem_tbT1Y (p := p) (i := x1 - p / 2) (j := subm (p / 2) x0 (x1 - p / 2))
          (by omega) hclt
        rw [hceq, show p / 2 + (x1 - p / 2) = x1 by omega] at hm
        exact ⟨_, tb_mem_T1Y hm, D2 _ (by omega) (by omega) (by omega) c02 h12⟩

/-- Glue a state of the three smallest discs with a state of the `n - 3` largest discs. -/
def combine3 {p n : Nat} (c3 : State p 3) (w : State p (n - 3)) : State p n :=
  fun i => if h : i.val < 3 then c3 ⟨i.val, h⟩ else w ⟨i.val - 3, by have := i.isLt; omega⟩

theorem combine3_closedNb {p n : Nat} (hn : 3 ≤ n) {c3 v3 : State p 3} {w : State p (n - 3)}
    {v : State p n}
    (hv3 : ∀ (j : Fin 3) (hj : j.val < n), v3 j = v ⟨j.val, hj⟩)
    (hw : ∀ (j : Fin (n - 3)) (hj : j.val + 3 < n), w j = v ⟨j.val + 3, hj⟩)
    (h : ClosedNb (HanoiAdj (p := p) (n := 3)) c3 v3) :
    ClosedNb (HanoiAdj (p := p) (n := n)) (combine3 c3 w) v := by
  have hlow : ∀ (i : Fin n) (hi : i.val < 3), combine3 c3 w i = c3 ⟨i.val, hi⟩ :=
    fun i hi => dite_eq_left hi
  have hhigh : ∀ (i : Fin n), ¬ i.val < 3 → combine3 c3 w i = v i := by
    intro i hi
    have e : combine3 c3 w i = w ⟨i.val - 3, by have := i.isLt; omega⟩ := dite_eq_right hi
    rw [e, hw _ (by have := i.isLt; show i.val - 3 + 3 < n; omega)]
    exact congrArg v (Fin.ext (by show i.val - 3 + 3 = i.val; omega))
  have hvlow : ∀ (i : Fin n) (hi : i.val < 3), v i = v3 ⟨i.val, hi⟩ :=
    fun i hi => (hv3 ⟨i.val, hi⟩ i.isLt).symm
  rcases h with heq | ⟨d, hne, hsame, htop⟩
  · left; funext i
    by_cases hi : i.val < 3
    · rw [hlow i hi, hvlow i hi, heq]
    · exact hhigh i hi
  · right
    obtain ⟨D, hD⟩ : ∃ D : Fin n, D.val = d.val :=
      ⟨⟨d.val, by have := d.isLt; omega⟩, rfl⟩
    have hD3 : D.val < 3 := by rw [hD]; exact d.isLt
    have hDd : (⟨D.val, hD3⟩ : Fin 3) = d := Fin.ext hD
    refine ⟨D, ?_, ?_, ?_⟩
    · rw [hlow D hD3, hvlow D hD3, hDd]; exact hne
    · intro i hi
      by_cases h3 : i.val < 3
      · rw [hlow i h3, hvlow i h3]
        exact hsame ⟨i.val, h3⟩ (fun e => hi (Fin.ext (by
          have := congrArg Fin.val e; rw [hD]; exact this)))
      · exact hhigh i h3
    · intro j hj
      have hj3 : j.val < 3 := by have := d.isLt; omega
      rw [hlow j hj3, hlow D hD3, hvlow D hD3, hDd]
      exact htop ⟨j.val, hj3⟩ (by show j.val < d.val; omega)

/-- Two-block dominating list of `H_p^n` (`n ≥ 3`): the `H_p^3` list on the three smallest
    discs, combined with every configuration of the `n - 3` largest discs. -/
def twoBlockDom {p : Nat} (hp : 0 < p) (n : Nat) : List (State p n) :=
  (allStates p (n - 3)).flatMap
    (fun w => ((twoBlockTriples p).map (mk3 hp)).map (fun c => combine3 c w))

theorem twoBlockDom_isDom {p n : Nat} (hp : 0 < p) (hp4 : 4 ≤ p) (hn : 3 ≤ n) :
    IsDomList (HanoiAdj (p := p) (n := n)) (twoBlockDom hp n) := by
  intro v
  let v3 : State p 3 := fun j => v ⟨j.val, by have := j.isLt; omega⟩
  let w : State p (n - 3) := fun j => v ⟨j.val + 3, by have := j.isLt; omega⟩
  obtain ⟨c3, hc3, hcl⟩ := hanoi_H3_two_block_dom hp hp4 v3
  refine ⟨combine3 c3 w, List.mem_flatMap.mpr
    ⟨w, allStates_complete (n - 3) w, List.mem_map.mpr ⟨c3, hc3, rfl⟩⟩, ?_⟩
  exact combine3_closedNb hn (fun _ _ => rfl) (fun _ _ => rfl) hcl

theorem twoBlockDom_length {p : Nat} (hp : 0 < p) (n : Nat) :
    (twoBlockDom hp n).length = p ^ (n - 3) * twoBlockF p := by
  unfold twoBlockDom
  rw [length_flatMap_const _ _ (twoBlockF p)]
  · rw [allStates_length]
  · intro w _; rw [List.length_map, List.length_map, twoBlockTriples_length]

/-- Size inequality `(p + 1) · |L₃(p)| < p³` for all `p ≥ 12`. -/
theorem twoBlock_ineq (p : Nat) (hp : 12 ≤ p) : (p + 1) * twoBlockF p < p ^ 3 := by
  unfold twoBlockF
  obtain ⟨k, hk | hk⟩ : ∃ k, p = 2 * k ∨ p = 2 * k + 1 := ⟨p / 2, by omega⟩
  · subst hk
    have hd : 2 * k / 2 = k := by omega
    have hk6 : 6 ≤ k := by omega
    rw [hd, Nat.sub_self, Nat.zero_mul, Nat.mul_zero, Nat.add_zero,
      Nat.pow_succ, Nat.pow_succ, Nat.pow_one]
    have h2 : 6 * k ≤ k * k := Nat.mul_le_mul_right k hk6
    have h3 : 6 * (k * k) ≤ k * (k * k) := Nat.mul_le_mul_right (k * k) hk6
    simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_assoc,
      Nat.mul_left_comm k 2]
    omega
  · subst hk
    have hd : (2 * k + 1) / 2 = k := by omega
    have hk6 : 6 ≤ k := by omega
    rw [hd, show 2 * k + 1 - 2 * k = 1 by omega, Nat.one_mul,
      Nat.pow_succ, Nat.pow_succ, Nat.pow_one]
    have h2 : 6 * k ≤ k * k := Nat.mul_le_mul_right k hk6
    have h3 : 6 * (k * k) ≤ k * (k * k) := Nat.mul_le_mul_right (k * k) hk6
    simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one, Nat.mul_assoc,
      Nat.mul_left_comm k 2, Nat.mul_left_comm k 3]
    omega

/-- Generic separation: if `(p + 1) · |L₃(p)| < p³` then for every `n ≥ 3` there is a dominating
    list of `H_p^n` strictly shorter than every dominating list of `S_p^n`. -/
theorem domination_strict_separation_of_size {p n : Nat} (hp4 : 4 ≤ p) (hn : 3 ≤ n)
    (hsize : (p + 1) * twoBlockF p < p ^ 3) :
    ∃ LH : List (State p n), IsDomList (HanoiAdj (p := p) (n := n)) LH ∧
      ∀ LS : List (State p n), IsDomList (SierpinskiAdj (p := p) (n := n)) LS →
        LH.length < LS.length := by
  have hp : 0 < p := by omega
  refine ⟨twoBlockDom hp n, twoBlockDom_isDom hp hp4 hn, fun LS hLS => ?_⟩
  have hlb := sierpinski_dom_lower_bound (by omega) LS hLS
  rw [twoBlockDom_length]
  have hX : 0 < p ^ (n - 3) := Nat.pow_pos hp
  have h1 := Nat.mul_lt_mul_of_pos_right hsize hX
  rw [← Nat.pow_add, show 3 + (n - 3) = n by omega] at h1
  apply Nat.lt_of_mul_lt_mul_left (a := p + 1)
  calc (p + 1) * (p ^ (n - 3) * twoBlockF p) = (p + 1) * twoBlockF p * p ^ (n - 3) := by
        rw [Nat.mul_comm (p ^ (n - 3)) (twoBlockF p), Nat.mul_assoc]
    _ < p ^ n := h1
    _ ≤ LS.length * (p + 1) := hlb
    _ = (p + 1) * LS.length := Nat.mul_comm _ _

/-- `γ(H_p^n) < γ(S_p^n)` for ALL `p ≥ 12` and `n ≥ 3`. -/
theorem domination_strict_separation_all_p_ge_twelve {p n : Nat} (hp : 12 ≤ p) (hn : 3 ≤ n) :
    ∃ LH : List (State p n), IsDomList (HanoiAdj (p := p) (n := n)) LH ∧
      ∀ LS : List (State p n), IsDomList (SierpinskiAdj (p := p) (n := n)) LS →
        LH.length < LS.length :=
  domination_strict_separation_of_size (by omega) hn (twoBlock_ineq p hp)

/-- `γ(H_8^n) < γ(S_8^n)` for all `n ≥ 3` (`9 · 56 = 504 < 512`). -/
theorem domination_strict_separation_p8 {n : Nat} (hn : 3 ≤ n) :
    ∃ LH : List (State 8 n), IsDomList (HanoiAdj (p := 8) (n := n)) LH ∧
      ∀ LS : List (State 8 n), IsDomList (SierpinskiAdj (p := 8) (n := n)) LS →
        LH.length < LS.length :=
  domination_strict_separation_of_size (by decide) hn (by decide)

/-- `γ(H_10^n) < γ(S_10^n)` for all `n ≥ 3` (`11 · 80 = 880 < 1000`). -/
theorem domination_strict_separation_p10 {n : Nat} (hn : 3 ≤ n) :
    ∃ LH : List (State 10 n), IsDomList (HanoiAdj (p := 10) (n := n)) LH ∧
      ∀ LS : List (State 10 n), IsDomList (SierpinskiAdj (p := 10) (n := n)) LS →
        LH.length < LS.length :=
  domination_strict_separation_of_size (by decide) hn (by decide)

/-! ## Section 1.7: Strict Sphere-Packing Lower Bound for `H_p^n` (`p ≥ 4, n ≥ 3`) -/

def dedupList {α : Type} [DecidableEq α] : List α → List α
  | [] => []
  | x :: xs => if x ∈ dedupList xs then dedupList xs else x :: dedupList xs

theorem dedupList_nodup {α : Type} [DecidableEq α] (l : List α) : (dedupList l).Nodup := by
  induction l with
  | nil => exact List.nodup_nil
  | cons x xs ih =>
      unfold dedupList
      by_cases hx : x ∈ dedupList xs
      · rw [ite_eq_left hx]; exact ih
      · rw [ite_eq_right hx]; exact List.nodup_cons.mpr ⟨hx, ih⟩

theorem mem_dedupList {α : Type} [DecidableEq α] (l : List α) (x : α) :
    x ∈ dedupList l ↔ x ∈ l := by
  induction l with
  | nil => simp [dedupList]
  | cons y ys ih =>
      unfold dedupList
      by_cases hy : y ∈ dedupList ys
      · rw [ite_eq_left hy, ih]
        constructor
        · intro hx; exact List.mem_cons_of_mem y hx
        · intro hx
          rcases List.mem_cons.mp hx with rfl | hmem
          · exact ih.mp hy
          · exact hmem
      · rw [ite_eq_right hy, List.mem_cons, List.mem_cons, ih]

theorem dedupList_length_le {α : Type} [DecidableEq α] (l : List α) :
    (dedupList l).length ≤ l.length := by
  induction l with
  | nil => simp [dedupList]
  | cons y ys ih =>
      unfold dedupList
      by_cases hy : y ∈ dedupList ys
      · rw [ite_eq_left hy]; simp only [List.length_cons]; omega
      · rw [ite_eq_right hy]; simp only [List.length_cons]; omega

/-- All ordered pairs `(a, b)` of pegs in `Fin p` with `a.val < b.val`. -/
def ltPairs : (p : Nat) → List (Fin p × Fin p)
  | 0 => []
  | p + 1 =>
      (ltPairs p).map (fun ab => (⟨ab.1.val, Nat.lt_succ_of_lt ab.1.isLt⟩,
        ⟨ab.2.val, Nat.lt_succ_of_lt ab.2.isLt⟩)) ++
      (List.finRange p).map (fun a => (⟨a.val, Nat.lt_succ_of_lt a.isLt⟩,
        ⟨p, Nat.lt_succ_self p⟩))

theorem ltPairs_double_length : ∀ p : Nat, 2 * (ltPairs p).length = p * (p - 1)
  | 0 => rfl
  | p + 1 => by
      simp only [ltPairs, List.length_append, List.length_map, List.length_finRange]
      have ih := ltPairs_double_length p
      cases p with
      | zero => simp [ltPairs]
      | succ m =>
          have : (m + 1) * (m + 1 - 1) = (m + 1) * m := by simp
          rw [this] at ih
          have h1 : (m + 1 + 1) * (m + 1 + 1 - 1) = (m + 1) * m + 2 * (m + 1) := by
            simp only [Nat.add_sub_cancel, Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
            omega
          omega

theorem ltPairs_length (p : Nat) : (ltPairs p).length = p * (p - 1) / 2 := by
  have h := ltPairs_double_length p
  omega

theorem mem_ltPairs_iff : ∀ {p : Nat} {a b : Fin p},
    (a, b) ∈ ltPairs p ↔ a.val < b.val
  | 0, a, _ => Fin.elim0 a
  | p + 1, a, b => by
      simp only [ltPairs, List.mem_append, List.mem_map, List.mem_finRange]
      constructor
      · intro h
        rcases h with ⟨⟨a', b'⟩, hab, heq⟩ | ⟨a', _, heq⟩
        · have hlt := (mem_ltPairs_iff (p := p)).mp hab
          have ha : a.val = a'.val := (congrArg (fun x => x.1.val) heq).symm
          have hb : b.val = b'.val := (congrArg (fun x => x.2.val) heq).symm
          omega
        · have ha : a.val = a'.val := (congrArg (fun x => x.1.val) heq).symm
          have hb : b.val = p := (congrArg (fun x => x.2.val) heq).symm
          have := a'.isLt
          omega
      · intro hlt
        by_cases hb : b.val = p
        · right
          have ha : a.val < p := by omega
          refine ⟨⟨a.val, ha⟩, trivial, Prod.ext (Fin.ext rfl) (Fin.ext hb.symm)⟩
        · left
          have hbp : b.val < p := by have := b.isLt; omega
          have hap : a.val < p := by omega
          refine ⟨(⟨a.val, hap⟩, ⟨b.val, hbp⟩),
            (mem_ltPairs_iff (p := p)).mpr (by show a.val < b.val; exact hlt),
            Prod.ext (Fin.ext rfl) (Fin.ext rfl)⟩

/-- Smallest disc `< m` of state `v` lying on peg `a` or peg `b`. -/
def topDiscAux {p n : Nat} (v : State p n) (a b : Fin p) : (m : Nat) → m ≤ n → Option (Fin n)
  | 0, _ => none
  | m + 1, hm =>
      match topDiscAux v a b m (Nat.le_of_lt hm) with
      | some d => some d
      | none => if v ⟨m, hm⟩ == a || v ⟨m, hm⟩ == b then some ⟨m, hm⟩ else none

theorem topDiscAux_none_iff {p n : Nat} (v : State p n) (a b : Fin p) :
    ∀ (m : Nat) (hm : m ≤ n),
      topDiscAux v a b m hm = none ↔ ∀ j : Fin n, j.val < m → v j ≠ a ∧ v j ≠ b
  | 0, _ => ⟨fun _ j hj => absurd hj (Nat.not_lt_zero _), fun _ => rfl⟩
  | m + 1, hm => by
      unfold topDiscAux
      have ih := topDiscAux_none_iff v a b m (Nat.le_of_lt hm)
      cases h : topDiscAux v a b m (Nat.le_of_lt hm) with
      | some d =>
          constructor
          · intro h0; cases h0
          · intro hall
            have hn := ih.mpr (fun j hj => hall j (by omega))
            rw [h] at hn; cases hn
      | none =>
          have hallm := ih.mp h
          by_cases hc : (v ⟨m, hm⟩ == a || v ⟨m, hm⟩ == b) = true
          · simp only [hc, ↓reduceIte]
            constructor
            · intro h0; cases h0
            · intro hall
              have hpm := hall ⟨m, hm⟩ (by show m < m + 1; omega)
              rcases Bool.or_eq_true _ _ |>.mp hc with ha | hb
              · exact absurd (beq_iff_eq.mp ha) hpm.1
              · exact absurd (beq_iff_eq.mp hb) hpm.2
          · simp only [hc, Bool.false_eq_true, ↓reduceIte]
            constructor
            · intro _ j hj
              by_cases hjm : j.val = m
              · have hj' : j = ⟨m, hm⟩ := Fin.ext hjm
                rw [hj']
                exact ⟨fun ha => hc (Bool.or_eq_true _ _ |>.mpr (Or.inl (beq_iff_eq.mpr ha))),
                       fun hb => hc (Bool.or_eq_true _ _ |>.mpr (Or.inr (beq_iff_eq.mpr hb)))⟩
              · exact hallm j (by omega)
            · intro _; trivial

theorem topDiscAux_mono {p n : Nat} (v : State p n) (a b : Fin p) (d : Fin n) :
    ∀ (m : Nat) (hm : m ≤ n), d.val < m →
      topDiscAux v a b (d.val + 1) (by omega) = some d →
      topDiscAux v a b m hm = some d
  | 0, _, hdm, _ => absurd hdm (Nat.not_lt_zero _)
  | m + 1, hm, hdm, hd => by
      by_cases hmeq : m = d.val
      · subst hmeq; exact hd
      · have ih := topDiscAux_mono v a b d m (Nat.le_of_lt hm) (by omega) hd
        unfold topDiscAux
        rw [ih]

theorem topDiscAux_eq_some {p n : Nat} (v : State p n) (a b : Fin p) (d : Fin n)
    (htop : ∀ j : Fin n, j.val < d.val → v j ≠ a ∧ v j ≠ b)
    (hd : v d = a ∨ v d = b) :
    topDiscAux v a b n (Nat.le_refl n) = some d := by
  apply topDiscAux_mono v a b d n (Nat.le_refl n) d.isLt
  unfold topDiscAux
  rw [(topDiscAux_none_iff v a b d.val (Nat.le_of_lt d.isLt)).mpr htop]
  have hf : (⟨d.val, d.isLt⟩ : Fin n) = d := Fin.ext rfl
  have hc : (v ⟨d.val, d.isLt⟩ == a || v ⟨d.val, d.isLt⟩ == b) = true := by
    rw [hf]
    rcases hd with rfl | rfl
    · simp
    · simp
  simp only [hc, ↓reduceIte, hf]

/-- Move the unique smallest disc among pegs `a, b` from one to the other (or keep `v`). -/
def moveBetween {p n : Nat} (v : State p n) (a b : Fin p) : State p n :=
  match topDiscAux v a b n (Nat.le_refl n) with
  | none => v
  | some d => if v d == a then setDisc v d b else setDisc v d a

/-- Explicit closed neighbourhood list of `v` in `H_p^n` of size `1 + p(p - 1)/2`. -/
def hanoiNb {p n : Nat} (v : State p n) : List (State p n) :=
  v :: (ltPairs p).map (fun ab => moveBetween v ab.1 ab.2)

theorem hanoiNb_length {p n : Nat} (v : State p n) :
    (hanoiNb v).length = 1 + p * (p - 1) / 2 := by
  simp only [hanoiNb, List.length_cons, List.length_map, ltPairs_length]
  omega

theorem mem_hanoiNb_of_closedNb {p n : Nat} {u v : State p n}
    (h : ClosedNb (HanoiAdj (p := p) (n := n)) u v) : v ∈ hanoiNb u := by
  rcases h with rfl | ⟨d, hne, heq, htop⟩
  · exact List.mem_cons_self ..
  · apply List.mem_cons_of_mem
    apply List.mem_map.mpr
    have hext_v : ∀ x : Fin p, v d = x → setDisc u d x = v := by
      intro x hx; funext i
      by_cases hi : i = d
      · rw [hi, setDisc_self, hx]
      · rw [setDisc_ne u hi, heq i hi]
    rcases Nat.lt_trichotomy (u d).val (v d).val with hlt | heqv | hgt
    · refine ⟨(u d, v d), mem_ltPairs_iff.mpr hlt, ?_⟩
      dsimp only [moveBetween]
      rw [topDiscAux_eq_some u (u d) (v d) d htop (Or.inl rfl)]
      simp only [beq_self_eq_true, ↓reduceIte]
      exact hext_v (v d) rfl
    · exact absurd (Fin.ext heqv) hne
    · refine ⟨(v d, u d), mem_ltPairs_iff.mpr hgt, ?_⟩
      dsimp only [moveBetween]
      rw [topDiscAux_eq_some u (v d) (u d) d (fun j hj => ⟨(htop j hj).2, (htop j hj).1⟩) (Or.inr rfl)]
      have hne' : (u d == v d) = false := beq_false_of_ne hne
      simp only [hne', Bool.false_eq_true, ↓reduceIte]
      exact hext_v (v d) rfl

/-- Strict sphere-packing lower bound for `H_p^n` (`p ≥ 4, n ≥ 3`):
    every dominating list `L` satisfies `p^n + 1 ≤ L.length * (1 + p * (p - 1) / 2)`. -/
theorem hanoi_strict_sphere_packing {p n : Nat} (hp : 4 ≤ p) (hn : 3 ≤ n)
    (L : List (State p n)) (hL : IsDomList (HanoiAdj (p := p) (n := n)) L) :
    p ^ n + 1 ≤ L.length * (1 + p * (p - 1) / 2) := by
  let L' := dedupList L
  have hL'_dom : IsDomList (HanoiAdj (p := p) (n := n)) L' := fun v => by
    obtain ⟨c, hc, hcv⟩ := hL v
    exact ⟨c, (mem_dedupList L c).mpr hc, hcv⟩
  have hdouble : ∃ v₀ : State p n, ∃ c₁ ∈ L', ∃ c₂ ∈ L',
      c₁ ≠ c₂ ∧ ClosedNb (HanoiAdj (p := p) (n := n)) c₁ v₀ ∧
      ClosedNb (HanoiAdj (p := p) (n := n)) c₂ v₀ := by
    apply Classical.byContradiction
    intro hno
    apply no_perfectCode_hanoi_of_ge_four_ge_three hp hn
    refine ⟨fun x => x ∈ L', fun v => ⟨hL'_dom v, fun c₁ c₂ hc₁ h1 hc₂ h2 => ?_⟩⟩
    apply Classical.byContradiction
    intro hne
    exact hno ⟨v, c₁, hc₁, c₂, hc₂, hne, h1, h2⟩
  obtain ⟨v₀, c₁, hc₁, c₂, hc₂, hne, h1, h2⟩ := hdouble
  have hcov : ∀ v ∈ allStates p n, ∃ c ∈ L', v ∈ hanoiNb c := fun v _ => by
    obtain ⟨c, hc, hcv⟩ := hL'_dom v
    exact ⟨c, hc, mem_hanoiNb_of_closedNb hcv⟩
  have hlt := card_lt_of_double_cover (allStates p n) (allStates_nodup n) L' (dedupList_nodup L)
    hanoiNb hcov v₀ (allStates_complete n v₀) c₁ c₂ hc₁ hc₂ hne
    (mem_hanoiNb_of_closedNb h1) (mem_hanoiNb_of_closedNb h2)
    (1 + p * (p - 1) / 2) (fun c _ => Nat.le_of_eq (hanoiNb_length c))
  rw [allStates_length] at hlt
  have hlen := Nat.mul_le_mul_right (1 + p * (p - 1) / 2) (dedupList_length_le L)
  exact Nat.le_trans hlt hlen

/-! ## Section 1.8: Exact Domination Numbers of `S_p^n`, `H_p^1`, `H_1^n`, `H_2^n`, and `H_3^n` -/

theorem nodup_filter {α : Type} (p : α → Bool) : ∀ {l : List α}, l.Nodup → (l.filter p).Nodup
  | [], _ => List.nodup_nil
  | x :: xs, h => by
      have hc := List.nodup_cons.mp h
      have ih := nodup_filter p hc.2
      simp only [List.filter_cons]
      cases hx : p x
      · exact ih
      · exact List.nodup_cons.mpr ⟨fun hm => hc.1 (List.mem_filter.mp hm).1, ih⟩

/-- Exact cardinality identity for any 1-perfect code list `C` covering universe `U`. -/
theorem card_eq_sum_of_perfectCode {α β : Type} [DecidableEq β]
    (U : List β) (hU : U.Nodup) (C : List α) (hC : C.Nodup) (nb : α → List β)
    (hnb_nd : ∀ c ∈ C, (nb c).Nodup)
    (hsub : ∀ c ∈ C, ∀ v ∈ nb c, v ∈ U)
    (hcov : ∀ v ∈ U, ∃ c ∈ C, v ∈ nb c)
    (hdisj : ∀ c₁ ∈ C, ∀ c₂ ∈ C, ∀ v, v ∈ nb c₁ → v ∈ nb c₂ → c₁ = c₂) :
    U.length = (C.map (fun c => (nb c).length)).sum := by
  have hflat_nd : (C.flatMap nb).Nodup :=
    nodup_flatMap_disj hC nb hnb_nd (fun c₁ c₂ v hc₁ hc₂ hv1 hv2 =>
      hdisj c₁ hc₁ c₂ hc₂ v hv1 hv2)
  have h1 := nodup_length_le_of_subset U (C.flatMap nb) hU
    (fun v hv => let ⟨c, hc, hvc⟩ := hcov v hv; List.mem_flatMap.mpr ⟨c, hc, hvc⟩)
  have h2 := nodup_length_le_of_subset (C.flatMap nb) U hflat_nd
    (fun v hv => by obtain ⟨c, hc, hvc⟩ := List.mem_flatMap.mp hv; exact hsub c hc v hvc)
  have h3 : (C.flatMap nb).length = (C.map (fun c => (nb c).length)).sum := by
    rw [List.length_flatMap]
  omega

theorem sum_ite_plus_filter {α : Type} (l : List α) (q : α → Bool) (p : Nat) :
    (l.map (fun c => if q c then p else p + 1)).sum + (l.filter q).length =
    l.length * (p + 1) := by
  induction l with
  | nil => simp
  | cons c cs ih =>
      simp only [List.map_cons, List.sum_cons, List.filter_cons, List.length_cons, Nat.succ_mul]
      cases hq : q c <;> simp <;> omega

theorem exact_code_size_from_extremes {α : Type} [DecidableEq α]
    (C : List α) (hC : C.Nodup) (ext : List α) (q : α → Bool)
    (p sum : Nat) (_hp : 1 ≤ p) (hlen : ext.length = p)
    (hmap : (C.map (fun c => if q c then p else p + 1)).sum = sum)
    (hq_ext : ∀ c ∈ C, q c = true → c ∈ ext)
    (hex : ∃ c₀ ∈ C, q c₀ = true) :
    C.length = (sum + p) / (p + 1) := by
  have hbal := sum_ite_plus_filter C q p
  rw [hmap] at hbal
  have hf_nd : (C.filter q).Nodup := nodup_filter q hC
  have hle : (C.filter q).length ≤ p := by
    rw [← hlen]
    exact nodup_length_le_of_subset (C.filter q) ext hf_nd
      (fun c hc => let ⟨hcC, hqc⟩ := List.mem_filter.mp hc; hq_ext c hcC hqc)
  have hge : 1 ≤ (C.filter q).length := by
    obtain ⟨c₀, hc₀, hq₀⟩ := hex
    have hm : c₀ ∈ C.filter q := List.mem_filter.mpr ⟨hc₀, hq₀⟩
    cases h : C.filter q with
    | nil => rw [h] at hm; cases hm
    | cons _ _ => simp
  have hadd : (C.length + 1) * (p + 1) = C.length * (p + 1) + p + 1 := by
    simp [Nat.add_mul, Nat.one_mul]; omega
  apply Eq.symm
  apply Nat.div_eq_of_lt_le <;> omega

theorem sierCode_constZero {p n : Nat} (hp : 1 ≤ p) :
    sierCode (⟨0, hp⟩ : Fin p) (constState (⟨0, hp⟩ : Fin p) : State p n) := by
  unfold sierCode
  have hb := sscan_block (sierStart (⟨0, hp⟩ : Fin p) n)
    (constState (⟨0, hp⟩ : Fin p) : State p n) ⟨0, hp⟩ 0 n (by omega) (fun _ _ _ => rfl)
  rw [Nat.zero_add] at hb
  rw [hb, iterStep_eq]
  have hs0 : sscan (sierStart (⟨0, hp⟩ : Fin p) n) (constState (⟨0, hp⟩ : Fin p) : State p n) 0 =
      sierStart (⟨0, hp⟩ : Fin p) n := rfl
  rw [hs0]
  unfold sierStart
  by_cases he : n % 2 = 0
  · rw [ite_eq_left he, ite_eq_left he]
  · have ho : ¬ n % 2 = 0 := he
    rw [ite_eq_right ho, ite_eq_right ho]
    simp [sstep]

def isConstBool {p n : Nat} (hn : 1 ≤ n) (c : State p n) : Bool :=
  (List.finRange n).all (fun i => c i == c ⟨0, hn⟩)

theorem isConstBool_true_iff {p n : Nat} (hn : 1 ≤ n) (c : State p n) :
    isConstBool hn c = true ↔ c = constState (c ⟨0, hn⟩) := by
  simp only [isConstBool, List.all_eq_true, List.mem_finRange, beq_iff_eq]
  constructor
  · intro h; funext i; exact h i trivial
  · intro h i _; rw [h]; rfl

theorem sier_extra_none_of_const {p n : Nat} (hn : 1 ≤ n) (a : Fin p) (w : State p n) :
    ¬ sierIsExtra (constState a) w := by
  rintro ⟨h, hh, hne, _, hb⟩
  have f0lt : 0 < n := by omega
  have h1 := (hb ⟨0, f0lt⟩ (by show 0 < h.val; omega)).2
  exact hne (h1.symm.trans rfl)

theorem nodup_append_singleton {α : Type} {l : List α} {x : α}
    (hl : l.Nodup) (hx : x ∉ l) : (l ++ [x]).Nodup :=
  List.nodup_append.mpr ⟨hl, List.nodup_cons.mpr ⟨by simp, List.nodup_nil⟩,
    fun _ ha b hb => by obtain rfl := List.mem_singleton.mp hb; exact fun e => hx (e ▸ ha)⟩

theorem sier_extra_exists_of_nonconst {p n : Nat} (hn : 1 ≤ n) (c : State p n)
    (hnc : c ≠ constState (c ⟨0, hn⟩)) : ∃ w : State p n, sierIsExtra c w := by
  let f0 : Fin n := ⟨0, hn⟩
  obtain ⟨k0, hk0⟩ : ∃ k : Fin n, c k ≠ c f0 := Classical.byContradiction fun hno =>
    hnc (funext fun k => Classical.byContradiction fun hk => hno ⟨k, hk⟩)
  obtain ⟨hN, ⟨hlt, hneq⟩, hmin⟩ := exists_min_nat
    (fun k => ∃ hk : k < n, c ⟨k, hk⟩ ≠ c f0) (k0.val + 1) k0.val (by omega) ⟨k0.isLt, hk0⟩
  have hN1 : 1 ≤ hN := by
    apply Classical.byContradiction; intro h0
    have hF : (⟨hN, hlt⟩ : Fin n) = f0 := Fin.ext (by dsimp [f0]; omega)
    exact hneq (by rw [hF])
  have hbelow : ∀ k : Fin n, k.val < hN → c k = c f0 := fun k hk =>
    Classical.byContradiction fun hne => hmin k.val hk ⟨k.isLt, hne⟩
  obtain ⟨e, he_h, he_above, he_below⟩ := sier_extra_exists c ⟨hN, hlt⟩ (c f0) hbelow
  exact ⟨e, ⟨hN, hlt⟩, hN1, by rw [he_h]; exact Ne.symm hneq, he_above, he_below⟩

noncomputable def sierNbExact {p n : Nat} (hn : 1 ≤ n) (c : State p n) : List (State p n) :=
  let clique := (List.finRange p).map (fun y => setDisc c ⟨0, hn⟩ y)
  if isConstBool hn c then clique else clique ++ [sierExtra c]

theorem sierNbExact_spec {p n : Nat} (hn : 1 ≤ n) (c : State p n) :
    (sierNbExact hn c).Nodup ∧
    (sierNbExact hn c).length = (if isConstBool hn c then p else p + 1) ∧
    (∀ v, v ∈ sierNbExact hn c ↔ ClosedNb (SierpinskiAdj (p := p) (n := n)) c v) := by
  let f0 : Fin n := ⟨0, hn⟩
  let clique := (List.finRange p).map (fun y => setDisc c f0 y)
  have hclique_nd : clique.Nodup := nodup_map_inj _ (fun x y hxy => by
    have h := congrFun hxy f0
    simpa [setDisc_self] using h) (List.nodup_finRange p)
  have hclique_len : clique.length = p := by simp [clique]
  have hmem_clique : ∀ v, v ∈ clique ↔ ∀ i : Fin n, 1 ≤ i.val → v i = c i := fun v => by
    constructor
    · intro hv i hi
      obtain ⟨y, _, rfl⟩ := List.mem_map.mp hv
      exact setDisc_ne c (Fin.ne_of_val_ne (by show i.val ≠ 0; omega)) y
    · intro hall
      apply List.mem_map.mpr
      refine ⟨v f0, List.mem_finRange _, ?_⟩
      funext i
      by_cases hi : i = f0
      · rw [hi, setDisc_self]
      · rw [setDisc_ne c hi]
        exact (hall i (by
          apply Classical.byContradiction; intro hlt
          exact hi (Fin.ext (by show i.val = 0; omega)))).symm
  have hextra_mem : ∀ {v}, sierIsExtra c v → v = sierExtra c :=
    fun hw => sierExtra_eq hn hw
  have hclosed_iff : ∀ v, ClosedNb (SierpinskiAdj (p := p) (n := n)) c v ↔
      (∀ i : Fin n, 1 ≤ i.val → v i = c i) ∨ sierIsExtra c v := fun v => by
    constructor
    · intro hcv
      rcases sier_nb_cases hcv with hq | ⟨h, hh, hne, ha, hb⟩
      · exact Or.inl (fun i hi => (hq i hi).symm)
      · exact Or.inr ⟨h, hh, Ne.symm hne, fun i hi => (ha i hi).symm,
          fun k hk => ⟨(hb k hk).2, (hb k hk).1⟩⟩
    · intro h
      rcases h with hq | ⟨h, _, hne, ha, hb⟩
      · by_cases h0 : v f0 = c f0
        · left; funext i
          by_cases hi : i = f0
          · rw [hi, h0]
          · exact (hq i (by apply Classical.byContradiction; intro hl; exact hi (Fin.ext (by show i.val = 0; omega)))).symm
        · right; refine ⟨f0, Ne.symm h0, fun i hi => (hq i hi).symm, fun j hj => absurd hj (by show ¬ j.val < 0; omega)⟩
      · right; exact ⟨h, Ne.symm hne, fun i hi => (ha i hi).symm, fun k hk => ⟨(hb k hk).2, (hb k hk).1⟩⟩
  by_cases hc : isConstBool hn c = true
  · have hcc : c = constState (c f0) := (isConstBool_true_iff hn c).mp hc
    have heq_nb : sierNbExact hn c = clique := by
      unfold sierNbExact; rw [ite_eq_left hc]
    rw [heq_nb, ite_eq_left hc]
    refine ⟨hclique_nd, hclique_len, fun v => ?_⟩
    rw [hclosed_iff, hmem_clique]
    constructor
    · intro h; exact Or.inl h
    · rintro (h | hw)
      · exact h
      · exact absurd (by rw [← hcc]; exact hw) (sier_extra_none_of_const hn (c f0) v)
  · have hnc : c ≠ constState (c f0) := fun h => hc ((isConstBool_true_iff hn c).mpr h)
    obtain ⟨w₀, hw₀⟩ := sier_extra_exists_of_nonconst hn c hnc
    have hext_eq : w₀ = sierExtra c := hextra_mem hw₀
    have hw_ex : sierIsExtra c (sierExtra c) := hext_eq ▸ hw₀
    have heq_nb : sierNbExact hn c = clique ++ [sierExtra c] := by
      unfold sierNbExact; rw [ite_eq_right hc]
    rw [heq_nb, ite_eq_right hc]
    have hnot_in : sierExtra c ∉ clique := by
      intro hm
      obtain ⟨h, hh, hne, _⟩ := hw_ex
      exact hne ((hmem_clique _).mp hm h hh)
    refine ⟨?_, ?_, fun v => ?_⟩
    · exact nodup_append_singleton hclique_nd hnot_in
    · simp [hclique_len]
    · rw [List.mem_append, List.mem_singleton, hclosed_iff, hmem_clique]
      constructor
      · rintro (h | rfl)
        · exact Or.inl h
        · exact Or.inr hw_ex
      · rintro (h | hw)
        · exact Or.inl h
        · exact Or.inr (hextra_mem hw)

/-- Exact domination number of every Sierpiński graph `S_p^n` (`p ≥ 1, n ≥ 1`):
    `γ(S_p^n) = (p ^ n + p) / (p + 1) = ⌈p^n / (p + 1)⌉`. -/
theorem domination_sierpinski_exact {p n : Nat} (hp : 1 ≤ p) (hn : 1 ≤ n) :
    (∃ L : List (State p n), L.length = (p ^ n + p) / (p + 1) ∧
      IsDomList (SierpinskiAdj (p := p) (n := n)) L) ∧
    (∀ L : List (State p n), IsDomList (SierpinskiAdj (p := p) (n := n)) L →
      (p ^ n + p) / (p + 1) ≤ L.length) := by
  let z0 : Fin p := ⟨0, hp⟩
  let C : List (State p n) :=
    (allStates p n).filter (fun u => decide (sscan (sierStart z0 n) u n = none))
  have hC_nd : C.Nodup := nodup_filter _ (allStates_nodup n)
  have hC_mem : ∀ u, u ∈ C ↔ sierCode z0 u := fun u => by
    simp only [C, List.mem_filter, decide_eq_true_eq, sierCode]
    exact ⟨fun h => h.2, fun h => ⟨allStates_complete n u, h⟩⟩
  have hperf := sierCode_perfect z0 hn
  have hC_dom : IsDomList (SierpinskiAdj (p := p) (n := n)) C := fun v => by
    obtain ⟨c, hc, hcv⟩ := (hperf v).1
    exact ⟨c, (hC_mem c).mpr hc, hcv⟩
  have hsum_eq := card_eq_sum_of_perfectCode (allStates p n) (allStates_nodup n) C hC_nd
    (sierNbExact hn)
    (fun c _ => (sierNbExact_spec hn c).1)
    (fun c _ v _ => allStates_complete n v)
    (fun v _ => by
      obtain ⟨c, hc, hcv⟩ := hC_dom v
      exact ⟨c, hc, ((sierNbExact_spec hn c).2.2 v).mpr hcv⟩)
    (fun c₁ hc₁ c₂ hc₂ v hv1 hv2 =>
      (hperf v).2 c₁ c₂ ((hC_mem c₁).mp hc₁) (((sierNbExact_spec hn c₁).2.2 v).mp hv1)
        ((hC_mem c₂).mp hc₂) (((sierNbExact_spec hn c₂).2.2 v).mp hv2))
  rw [allStates_length] at hsum_eq
  have hmap : (C.map (fun c => if isConstBool hn c then p else p + 1)).sum = p ^ n := by
    rw [hsum_eq]
    congr 1
    apply List.map_congr_left
    intro c _
    exact (sierNbExact_spec hn c).2.1.symm
  let ext : List (State p n) := (List.finRange p).map constState
  have hClen := exact_code_size_from_extremes C hC_nd ext (isConstBool hn) p (p ^ n) hp
    (by simp [ext]) hmap
    (fun c _ hq => by
      rw [(isConstBool_true_iff hn c).mp hq]
      exact List.mem_map.mpr ⟨_, List.mem_finRange _, rfl⟩)
    ⟨constState z0, (hC_mem _).mpr (sierCode_constZero hp),
      (isConstBool_true_iff hn _).mpr rfl⟩
  constructor
  · exact ⟨C, hClen, hC_dom⟩
  · intro L hL
    have hlb := sierpinski_dom_lower_bound hn L hL
    have hdiv : (p ^ n + p) / (p + 1) * (p + 1) ≤ p ^ n + p := Nat.div_mul_le_self _ _
    have hlt : (p ^ n + p) / (p + 1) * (p + 1) < (L.length + 1) * (p + 1) := by
      have hsucc : (L.length + 1) * (p + 1) = L.length * (p + 1) + p + 1 := by
        simp [Nat.add_mul, Nat.one_mul]; omega
      omega
    have hlt2 : (p ^ n + p) / (p + 1) < L.length + 1 :=
      Nat.lt_of_mul_lt_mul_right hlt
    omega

/-- Exact domination number of `H_p^1` (`p ≥ 1`): `γ(H_p^1) = 1`. -/
theorem domination_H1_exact {p : Nat} (hp : 1 ≤ p) :
    (∃ L : List (State p 1), L.length = 1 ∧ IsDomList (HanoiAdj (p := p) (n := 1)) L) ∧
    (∀ L : List (State p 1), IsDomList (HanoiAdj (p := p) (n := 1)) L → 1 ≤ L.length) := by
  constructor
  · refine ⟨[constState ⟨0, hp⟩], rfl, fun v => ⟨constState ⟨0, hp⟩, List.mem_cons_self .., ?_⟩⟩
    have hv : v = setDisc (constState ⟨0, hp⟩) ⟨0, by decide⟩ (v ⟨0, by decide⟩) := by
      funext i; have hi : i = ⟨0, by decide⟩ := Fin.ext (by have := i.isLt; omega)
      rw [hi, setDisc_self]
    rw [hv]
    exact closedNb_setDisc _ (fun j hj => absurd hj (Nat.not_lt_zero _))
  · intro L hL
    obtain ⟨c, hc, _⟩ := hL (constState ⟨0, hp⟩)
    cases L with
    | nil => cases hc
    | cons _ _ => simp

/-- Exact domination number of `H_1^n` (`n ≥ 1`): `γ(H_1^n) = 1`. -/
theorem domination_Hp1_exact {n : Nat} (_hn : 1 ≤ n) :
    (∃ L : List (State 1 n), L.length = 1 ∧ IsDomList (HanoiAdj (p := 1) (n := n)) L) ∧
    (∀ L : List (State 1 n), IsDomList (HanoiAdj (p := 1) (n := n)) L → 1 ≤ L.length) := by
  constructor
  · refine ⟨[constState ⟨0, by decide⟩], rfl, fun v => ⟨constState ⟨0, by decide⟩, List.mem_cons_self .., Or.inl ?_⟩⟩
    funext i; exact Fin.ext (by have := (v i).isLt; omega)
  · intro L hL
    obtain ⟨c, hc, _⟩ := hL (constState ⟨0, by decide⟩)
    cases L with
    | nil => cases hc
    | cons _ _ => simp

/-- Exact domination number of `H_2^n` (`n ≥ 1`): `γ(H_2^n) = 2 ^ (n - 1)`. -/
theorem domination_Hp2_exact {n : Nat} (hn : 1 ≤ n) :
    (∃ L : List (State 2 n), L.length = 2 ^ (n - 1) ∧ IsDomList (HanoiAdj (p := 2) (n := n)) L) ∧
    (∀ L : List (State 2 n), IsDomList (HanoiAdj (p := 2) (n := n)) L → 2 ^ (n - 1) ≤ L.length) := by
  constructor
  · obtain ⟨m, hm⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    subst hm
    let z0 : Fin 2 := ⟨0, by decide⟩
    refine ⟨(allStates 2 m).map (prependState z0), by rw [List.length_map, allStates_length]; rfl, fun v => ?_⟩
    let tail : State 2 m := fun i => v i.succ
    refine ⟨prependState z0 tail, List.mem_map.mpr ⟨tail, allStates_complete m tail, rfl⟩, ?_⟩
    have hv : v = setDisc (prependState z0 tail) ⟨0, Nat.zero_lt_succ m⟩ (v ⟨0, Nat.zero_lt_succ m⟩) := by
      funext i
      by_cases hi : i.val = 0
      · have hi0 : i = ⟨0, Nat.zero_lt_succ m⟩ := Fin.ext hi
        rw [hi0, setDisc_self]
      · obtain ⟨k, hk⟩ : ∃ k : Fin m, i = k.succ :=
          ⟨⟨i.val - 1, by have := i.isLt; omega⟩, Fin.ext (by show i.val = i.val - 1 + 1; omega)⟩
        rw [hk, setDisc_ne _ (Fin.ne_of_val_ne (by show k.succ.val ≠ 0; omega))]
        exact (prependState_succ z0 tail k).symm
    rw [hv]
    exact closedNb_setDisc _ (fun j hj => absurd hj (Nat.not_lt_zero _))
  · intro L hL
    have hcov := card_le_of_cover (allStates 2 n) (allStates_nodup n) L hanoiNb
      (fun v _ => let ⟨c, hc, hcv⟩ := hL v; ⟨c, hc, mem_hanoiNb_of_closedNb hcv⟩)
      2 (fun c _ => Nat.le_of_eq (hanoiNb_length c))
    rw [allStates_length] at hcov
    let m := n - 1
    have hpow : 2 ^ n = 2 ^ m * 2 := by
      have hm : n = m + 1 := by omega
      rw [hm, Nat.pow_succ]
    rw [hpow] at hcov
    exact Nat.le_of_mul_le_mul_right hcov (by decide)

/-- Strict reverse separation for `p = 2, n ≥ 3`: `γ(S_2^n) < γ(H_2^n)`. -/
theorem domination_p2_hanoi_gt_sierpinski {n : Nat} (hn : 3 ≤ n) :
    ∃ LS : List (State 2 n), IsDomList (SierpinskiAdj (p := 2) (n := n)) LS ∧
      ∀ LH : List (State 2 n), IsDomList (HanoiAdj (p := 2) (n := n)) LH →
        LS.length < LH.length := by
  obtain ⟨LS, hLS_len, hLS_dom⟩ := (domination_sierpinski_exact (p := 2) (n := n) (by decide) (by omega)).1
  refine ⟨LS, hLS_dom, fun LH hLH => ?_⟩
  have hLH_lb := (domination_Hp2_exact (by omega)).2 LH hLH
  rw [hLS_len]
  let m := n - 1
  change 2 ^ m ≤ LH.length at hLH_lb
  have hpow : 4 ≤ 2 ^ m := by
    have : 2 ^ 2 ≤ 2 ^ m := Nat.pow_le_pow_right (by decide) (by omega)
    omega
  have h2n : 2 ^ n = 2 * 2 ^ m := by
    have hm : n = m + 1 := by omega
    rw [hm, Nat.pow_succ, Nat.mul_comm]
  have hdiv : (2 ^ n + 2) / 3 * 3 ≤ 2 ^ n + 2 := Nat.div_mul_le_self _ _
  have hlt : (2 ^ n + 2) / 3 * 3 < 2 ^ m * 3 := by omega
  have hlt2 : (2 ^ n + 2) / 3 < 2 ^ m := Nat.lt_of_mul_lt_mul_right hlt
  omega

/-- Unique third peg in `Fin 3` distinct from `a` and `b`. -/
def thirdPeg3 (a b : Fin 3) : Fin 3 :=
  ⟨(3 - a.val - b.val) % 3, Nat.mod_lt _ (by decide)⟩

theorem thirdPeg3_ne {a b : Fin 3} (hab : a ≠ b) : thirdPeg3 a b ≠ a ∧ thirdPeg3 a b ≠ b := by
  have ha := a.isLt; have hb := b.isLt
  have hne : a.val ≠ b.val := fun e => hab (Fin.ext e)
  have hlt : 3 - a.val - b.val < 3 := by omega
  have hval : (thirdPeg3 a b).val = 3 - a.val - b.val := Nat.mod_eq_of_lt hlt
  constructor <;> intro h <;> have := congrArg Fin.val h <;> omega

theorem thirdPeg3_unique {a b x : Fin 3} (hab : a ≠ b) (hxa : x ≠ a) (hxb : x ≠ b) :
    x = thirdPeg3 a b := by
  have ha := a.isLt; have hb := b.isLt; have hx := x.isLt
  have h1 : a.val ≠ b.val := fun e => hab (Fin.ext e)
  have h2 : x.val ≠ a.val := fun e => hxa (Fin.ext e)
  have h3 : x.val ≠ b.val := fun e => hxb (Fin.ext e)
  have hlt : 3 - a.val - b.val < 3 := by omega
  apply Fin.ext
  show x.val = (3 - a.val - b.val) % 3
  rw [Nat.mod_eq_of_lt hlt]
  omega

theorem nonconstMinDisc_ex {p n : Nat} (hn : 1 ≤ n) (c : State p n)
    (hc : ¬ isConstBool hn c = true) :
    ∃ d : Fin n, c d ≠ c ⟨0, hn⟩ ∧ ∀ j : Fin n, j.val < d.val → c j = c ⟨0, hn⟩ := by
  let f0 : Fin n := ⟨0, hn⟩
  obtain ⟨k0, hk0⟩ : ∃ k : Fin n, c k ≠ c f0 := Classical.byContradiction fun hno =>
    hc ((isConstBool_true_iff hn c).mpr (funext fun k => Classical.byContradiction fun hk => hno ⟨k, hk⟩))
  obtain ⟨hN, ⟨hlt, hneq⟩, hm⟩ := exists_min_nat
    (fun k => ∃ hk : k < n, c ⟨k, hk⟩ ≠ c f0) (k0.val + 1) k0.val (by omega) ⟨k0.isLt, hk0⟩
  exact ⟨⟨hN, hlt⟩, hneq, fun j hj => Classical.byContradiction fun hne => hm j.val hj ⟨j.isLt, hne⟩⟩

noncomputable def nonconstMinDisc {p n : Nat} (hn : 1 ≤ n) (c : State p n)
    (h : ¬ isConstBool hn c = true) : Fin n :=
  Classical.choose (nonconstMinDisc_ex hn c h)

noncomputable def hanoi3NbExact {n : Nat} (hn : 1 ≤ n) (c : State 3 n) : List (State 3 n) :=
  let clique := (List.finRange 3).map (fun y => setDisc c ⟨0, hn⟩ y)
  if h : isConstBool hn c = true then clique
  else
    let d := nonconstMinDisc hn c h
    clique ++ [setDisc c d (thirdPeg3 (c ⟨0, hn⟩) (c d))]

theorem hanoi3NbExact_spec {n : Nat} (hn : 1 ≤ n) (c : State 3 n) :
    (hanoi3NbExact hn c).Nodup ∧
    (hanoi3NbExact hn c).length = (if isConstBool hn c then 3 else 4) ∧
    (∀ v, v ∈ hanoi3NbExact hn c ↔ ClosedNb (HanoiAdj (p := 3) (n := n)) c v) := by
  let f0 : Fin n := ⟨0, hn⟩
  let clique := (List.finRange 3).map (fun y => setDisc c f0 y)
  have hclique_nd : clique.Nodup := nodup_map_inj _ (fun x y hxy => by
    have h := congrFun hxy f0; simpa [setDisc_self] using h) (List.nodup_finRange 3)
  have hclique_len : clique.length = 3 := by simp [clique]
  have hmem_clique : ∀ v, v ∈ clique ↔ ∃ y : Fin 3, v = setDisc c f0 y := fun v => by
    simp only [clique, List.mem_map, List.mem_finRange, true_and, eq_comm]
  by_cases hc : isConstBool hn c = true
  · have hcc : c = constState (c f0) := (isConstBool_true_iff hn c).mp hc
    have heq_nb : hanoi3NbExact hn c = clique := by
      unfold hanoi3NbExact; rw [dite_eq_left hc]
    rw [heq_nb, ite_eq_left hc]
    refine ⟨hclique_nd, hclique_len, fun v => ?_⟩
    rw [hmem_clique]
    constructor
    · rintro ⟨y, rfl⟩; exact closedNb_setDisc c (fun j hj => absurd hj (Nat.not_lt_zero _))
    · rintro (rfl | ⟨d, hne, heq, htop⟩)
      · refine ⟨c f0, funext fun i => ?_⟩
        by_cases hi : i = f0
        · rw [hi, setDisc_self]
        · rw [setDisc_ne c hi]
      · by_cases hd : d.val = 0
        · have hd0 : d = f0 := Fin.ext hd
          rw [hd0] at hne heq
          refine ⟨v f0, funext fun i => ?_⟩
          by_cases hi : i = f0
          · rw [hi, setDisc_self]
          · rw [setDisc_ne c hi, heq i hi]
        · have h0lt : f0.val < d.val := by dsimp [f0]; omega
          have ht := htop f0 h0lt
          have hc0 : c f0 = c d := by rw [hcc]; rfl
          exact absurd hc0 ht.1
  · let d := nonconstMinDisc hn c hc
    have hspec := Classical.choose_spec (nonconstMinDisc_ex hn c hc)
    have hdne : c d ≠ c f0 := hspec.1
    have hmin : ∀ j : Fin n, j.val < d.val → c j = c f0 := hspec.2
    let q := thirdPeg3 (c f0) (c d)
    have hq_ne : q ≠ c f0 ∧ q ≠ c d := thirdPeg3_ne hdne.symm
    have hd0 : d ≠ f0 := fun e => hdne (by rw [e])
    have heq_nb : hanoi3NbExact hn c = clique ++ [setDisc c d q] := by
      unfold hanoi3NbExact; rw [dite_eq_right hc]
    rw [heq_nb, ite_eq_right hc]
    have hnot_in : setDisc c d q ∉ clique := by
      intro hm
      obtain ⟨y, hy⟩ := (hmem_clique _).mp hm
      have h1 := congrFun hy d
      rw [setDisc_self, setDisc_ne c hd0] at h1
      exact hq_ne.2 h1
    refine ⟨nodup_append_singleton hclique_nd hnot_in, by simp [hclique_len], fun v => ?_⟩
    rw [List.mem_append, List.mem_singleton, hmem_clique]
    constructor
    · rintro (⟨y, rfl⟩ | rfl)
      · exact closedNb_setDisc c (fun j hj => absurd hj (Nat.not_lt_zero _))
      · exact closedNb_setDisc c (fun j hj => by rw [hmin j hj]; exact ⟨hdne.symm, hq_ne.1.symm⟩)
    · rintro (rfl | ⟨d', hd'ne, heq', htop'⟩)
      · left; refine ⟨c f0, funext fun i => ?_⟩
        by_cases hi : i = f0
        · rw [hi, setDisc_self]
        · rw [setDisc_ne c hi]
      · by_cases h0 : d'.val = 0
        · have hd0' : d' = f0 := Fin.ext h0
          rw [hd0'] at hd'ne heq'
          left; refine ⟨v f0, funext fun i => ?_⟩
          by_cases hi : i = f0
          · rw [hi, setDisc_self]
          · rw [setDisc_ne c hi, heq' i hi]
        · right
          have hf0lt : f0.val < d'.val := by dsimp [f0]; omega
          have hd'd : d' = d := by
            apply Fin.ext
            apply Classical.byContradiction; intro hne
            by_cases hl : d'.val < d.val
            · have hc_eq := hmin d' hl
              have ht0 := htop' f0 hf0lt
              exact ht0.1 (by rw [hc_eq])
            · have hl' : d.val < d'.val := by omega
              have ht := htop' d hl'
              have ht0 := htop' f0 hf0lt
              have e1 := thirdPeg3_unique hdne.symm ht0.1.symm ht.1.symm
              have e2 := thirdPeg3_unique hdne.symm ht0.2.symm ht.2.symm
              exact hd'ne (e1.trans e2.symm)
          subst hd'd
          have h0 := htop' f0 hf0lt
          have hv_eq : v d = q := thirdPeg3_unique hdne.symm h0.2.symm hd'ne.symm
          funext i
          by_cases hi : i = d
          · rw [hi, hv_eq, setDisc_self]
          · rw [setDisc_ne c hi, heq' i hi]

theorem hanoiCode3_constZero (n : Nat) :
    hanoiCode3 (constState (⟨0, by decide⟩ : Fin 3) : State 3 n) := by
  have aux : ∀ (k : Fin 3) (hk : k.val ≠ 0) (m : Nat) (hm : m ≤ n),
      parityPrefix k (constState (⟨0, by decide⟩ : Fin 3) : State 3 n) m hm = false := by
    intro k hk m
    induction m with
    | zero => intro _; rfl
    | succ m ih =>
        intro hm
        unfold parityPrefix
        have hne : (constState (⟨0, by decide⟩ : Fin 3) : State 3 n) ⟨m, hm⟩ ≠ k := by
          intro h; apply hk; exact (congrArg Fin.val h).symm
        dsimp only
        rw [ite_eq_right hne, ih (Nat.le_of_lt hm)]
  exact ⟨aux ⟨1, by decide⟩ (by decide) n (Nat.le_refl n),
         aux ⟨2, by decide⟩ (by decide) n (Nat.le_refl n)⟩

/-- Exact domination number of `H_3^n` (`n ≥ 1`): `γ(H_3^n) = (3 ^ n + 3) / 4`. -/
theorem domination_Hp3_exact {n : Nat} (hn : 1 ≤ n) :
    (∃ L : List (State 3 n), L.length = (3 ^ n + 3) / 4 ∧ IsDomList (HanoiAdj (p := 3) (n := n)) L) ∧
    (∀ L : List (State 3 n), IsDomList (HanoiAdj (p := 3) (n := n)) L → (3 ^ n + 3) / 4 ≤ L.length) := by
  let C : List (State 3 n) :=
    (allStates 3 n).filter (fun u => !parity3 ⟨1, by decide⟩ u && !parity3 ⟨2, by decide⟩ u)
  have hC_nd : C.Nodup := nodup_filter _ (allStates_nodup n)
  have hC_mem : ∀ u, u ∈ C ↔ hanoiCode3 u := fun u => by
    simp only [C, List.mem_filter, Bool.and_eq_true, Bool.not_eq_true', hanoiCode3]
    exact ⟨fun h => h.2, fun h => ⟨allStates_complete n u, h⟩⟩
  have hperf := hanoiCode3_perfect n
  have hC_dom : IsDomList (HanoiAdj (p := 3) (n := n)) C := fun v => by
    obtain ⟨c, hc, hcv⟩ := (hperf v).1
    exact ⟨c, (hC_mem c).mpr hc, hcv⟩
  have hsum_eq := card_eq_sum_of_perfectCode (allStates 3 n) (allStates_nodup n) C hC_nd
    (hanoi3NbExact hn)
    (fun c _ => (hanoi3NbExact_spec hn c).1)
    (fun c _ v _ => allStates_complete n v)
    (fun v _ => by
      obtain ⟨c, hc, hcv⟩ := hC_dom v
      exact ⟨c, hc, ((hanoi3NbExact_spec hn c).2.2 v).mpr hcv⟩)
    (fun c₁ hc₁ c₂ hc₂ v hv1 hv2 =>
      (hperf v).2 c₁ c₂ ((hC_mem c₁).mp hc₁) (((hanoi3NbExact_spec hn c₁).2.2 v).mp hv1)
        ((hC_mem c₂).mp hc₂) (((hanoi3NbExact_spec hn c₂).2.2 v).mp hv2))
  rw [allStates_length] at hsum_eq
  have hmap : (C.map (fun c => if isConstBool hn c then 3 else 4)).sum = 3 ^ n := by
    rw [hsum_eq]
    congr 1
    apply List.map_congr_left
    intro c _
    exact (hanoi3NbExact_spec hn c).2.1.symm
  let ext : List (State 3 n) := (List.finRange 3).map constState
  have hClen := exact_code_size_from_extremes C hC_nd ext (isConstBool hn) 3 (3 ^ n) (by decide)
    (by simp [ext]) hmap
    (fun c _ hq => by
      rw [(isConstBool_true_iff hn c).mp hq]
      exact List.mem_map.mpr ⟨_, List.mem_finRange _, rfl⟩)
    ⟨constState ⟨0, by decide⟩, (hC_mem _).mpr (hanoiCode3_constZero n),
      (isConstBool_true_iff hn _).mpr rfl⟩
  constructor
  · exact ⟨C, hClen, hC_dom⟩
  · intro L hL
    have hcov := card_le_of_cover (allStates 3 n) (allStates_nodup n) L hanoiNb
      (fun v _ => let ⟨c, hc, hcv⟩ := hL v; ⟨c, hc, mem_hanoiNb_of_closedNb hcv⟩)
      4 (fun c _ => Nat.le_of_eq (hanoiNb_length c))
    rw [allStates_length] at hcov
    apply Nat.le_of_mul_le_mul_right _ (by decide : 0 < 4)
    have hdiv := Nat.div_mul_le_self (3 ^ n + 3) 4
    have hrem := Nat.div_add_mod (3 ^ n + 3) 4
    rw [Nat.mul_comm 4] at hrem
    have hm := Nat.mod_lt (3 ^ n + 3) (by decide : 0 < 4)
    omega

/-! ## Section 1.9: Exact Domination Number `γ(H_4^3) = 13` -/

/-- Swap two pegs `a` and `b` in `Fin p`. -/
def swapPeg {p : Nat} (a b x : Fin p) : Fin p :=
  if x = a then b else if x = b then a else x

theorem swapPeg_a {p : Nat} (a b : Fin p) : swapPeg a b a = b := by
  unfold swapPeg; rw [ite_eq_left rfl]

theorem swapPeg_b {p : Nat} (a b : Fin p) : swapPeg a b b = a := by
  unfold swapPeg
  by_cases h : b = a
  · rw [ite_eq_left h, h]
  · rw [ite_eq_right h, ite_eq_left rfl]

theorem swapPeg_invol {p : Nat} (a b x : Fin p) : swapPeg a b (swapPeg a b x) = x := by
  unfold swapPeg
  by_cases hxa : x = a
  · rw [ite_eq_left hxa, hxa]
    by_cases hab : a = b
    · rw [ite_eq_left hab.symm, hab]
    · rw [ite_eq_right (Ne.symm hab), ite_eq_left rfl]
  · rw [ite_eq_right hxa]
    by_cases hxb : x = b
    · rw [ite_eq_left hxb, ite_eq_left rfl, hxb]
    · rw [ite_eq_right hxb, ite_eq_right hxa, ite_eq_right hxb]

theorem swapPeg_inj {p : Nat} (a b : Fin p) {x y : Fin p}
    (h : swapPeg a b x = swapPeg a b y) : x = y := by
  have h1 := congrArg (swapPeg a b) h
  rwa [swapPeg_invol, swapPeg_invol] at h1

/-- Apply a peg map uniformly to all discs of a state. -/
def mapPeg {p n : Nat} (f : Fin p → Fin p) (v : State p n) : State p n :=
  fun i => f (v i)

theorem mapPeg_closedNb_iff {p n : Nat} (f : Fin p → Fin p)
    (hf : ∀ x y, f x = f y → x = y) (u v : State p n) :
    ClosedNb (HanoiAdj (p := p) (n := n)) (mapPeg f u) (mapPeg f v) ↔
    ClosedNb (HanoiAdj (p := p) (n := n)) u v := by
  constructor
  · rintro (heq | ⟨d, hne, hsame, htop⟩)
    · left; funext i; exact hf _ _ (congrFun heq i)
    · right; refine ⟨d, fun h => hne (by show f (u d) = f (v d); rw [h]),
        fun i hi => hf _ _ (hsame i hi), fun j hj => ?_⟩
      have ht := htop j hj
      exact ⟨fun h => ht.1 (by show f (u j) = f (u d); rw [h]),
             fun h => ht.2 (by show f (u j) = f (v d); rw [h])⟩
  · rintro (rfl | ⟨d, hne, hsame, htop⟩)
    · exact closedNb_refl _ _
    · right; refine ⟨d, fun h => hne (hf _ _ h),
        fun i hi => by show f (u i) = f (v i); rw [hsame i hi], fun j hj => ?_⟩
      have ht := htop j hj
      exact ⟨fun h => ht.1 (hf _ _ h), fun h => ht.2 (hf _ _ h)⟩

theorem mapPeg_swap_invol {p n : Nat} (a b : Fin p) (v : State p n) :
    mapPeg (swapPeg a b) (mapPeg (swapPeg a b) v) = v := by
  funext i; exact swapPeg_invol a b (v i)

theorem mapPeg_swap_inj {p n : Nat} (a b : Fin p) {u v : State p n}
    (h : mapPeg (swapPeg a b) u = mapPeg (swapPeg a b) v) : u = v := by
  have h1 := congrArg (mapPeg (swapPeg a b)) h
  rwa [mapPeg_swap_invol, mapPeg_swap_invol] at h1

theorem mapPeg_swap_isDomList {p n : Nat} (a b : Fin p) {L : List (State p n)}
    (hL : IsDomList (HanoiAdj (p := p) (n := n)) L) :
    IsDomList (HanoiAdj (p := p) (n := n)) (L.map (mapPeg (swapPeg a b))) := by
  intro v
  obtain ⟨c, hcL, hcv⟩ := hL (mapPeg (swapPeg a b) v)
  refine ⟨mapPeg (swapPeg a b) c, List.mem_map.mpr ⟨c, hcL, rfl⟩, ?_⟩
  rw [← mapPeg_swap_invol a b v]
  exact (mapPeg_closedNb_iff _ (fun _ _ => swapPeg_inj a b) c _).mpr hcv

/-- Boolean closed-neighbourhood predicate for `H_4^3`. -/
def closedNb43b (u v : State 4 3) : Bool :=
  (u ⟨0, by decide⟩ == v ⟨0, by decide⟩ &&
   u ⟨1, by decide⟩ == v ⟨1, by decide⟩ &&
   u ⟨2, by decide⟩ == v ⟨2, by decide⟩) ||
  (u ⟨0, by decide⟩ != v ⟨0, by decide⟩ &&
   u ⟨1, by decide⟩ == v ⟨1, by decide⟩ &&
   u ⟨2, by decide⟩ == v ⟨2, by decide⟩) ||
  (u ⟨1, by decide⟩ != v ⟨1, by decide⟩ &&
   u ⟨0, by decide⟩ == v ⟨0, by decide⟩ &&
   u ⟨2, by decide⟩ == v ⟨2, by decide⟩ &&
   u ⟨0, by decide⟩ != u ⟨1, by decide⟩ &&
   u ⟨0, by decide⟩ != v ⟨1, by decide⟩) ||
  (u ⟨2, by decide⟩ != v ⟨2, by decide⟩ &&
   u ⟨0, by decide⟩ == v ⟨0, by decide⟩ &&
   u ⟨1, by decide⟩ == v ⟨1, by decide⟩ &&
   u ⟨0, by decide⟩ != u ⟨2, by decide⟩ &&
   u ⟨1, by decide⟩ != u ⟨2, by decide⟩ &&
   u ⟨0, by decide⟩ != v ⟨2, by decide⟩ &&
   u ⟨1, by decide⟩ != v ⟨2, by decide⟩)

theorem closedNb43b_iff (u v : State 4 3) :
    closedNb43b u v = true ↔ ClosedNb (HanoiAdj (p := 4) (n := 3)) u v := by
  let f0 : Fin 3 := ⟨0, by decide⟩
  let f1 : Fin 3 := ⟨1, by decide⟩
  let f2 : Fin 3 := ⟨2, by decide⟩
  constructor
  · intro h
    simp only [closedNb43b, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, bne_iff_ne] at h
    rcases h with (((⟨⟨h0, h1⟩, h2⟩ | ⟨⟨h0, h1⟩, h2⟩) | ⟨⟨⟨⟨h1, h0⟩, h2⟩, h01⟩, h0v⟩) |
        ⟨⟨⟨⟨⟨⟨h2, h0⟩, h1⟩, hu02⟩, hu12⟩, hv02⟩, hv12⟩)
    · left; funext i
      by_cases i0 : i.val = 0
      · rw [(Fin.ext i0 : i = f0)]; exact h0
      · by_cases i1 : i.val = 1
        · rw [(Fin.ext i1 : i = f1)]; exact h1
        · have i2 : i.val = 2 := by have := i.isLt; omega
          rw [(Fin.ext i2 : i = f2)]; exact h2
    · right; refine ⟨f0, h0, fun i hi => ?_, fun j hj => absurd hj (by dsimp [f0]; omega)⟩
      have hne0 : i.val ≠ 0 := by intro e; exact hi (Fin.ext (by dsimp [f0]; exact e))
      have hi' : i.val = 1 ∨ i.val = 2 := by have := i.isLt; omega
      rcases hi' with h' | h'
      · have hif : i = f1 := Fin.ext h'; rw [hif]; exact h1
      · have hif : i = f2 := Fin.ext h'; rw [hif]; exact h2
    · right; refine ⟨f1, h1, fun i hi => ?_, fun j hj => ?_⟩
      · have hne1 : i.val ≠ 1 := by intro e; exact hi (Fin.ext (by dsimp [f1]; exact e))
        have hi' : i.val = 0 ∨ i.val = 2 := by have := i.isLt; omega
        rcases hi' with h' | h'
        · have hif : i = f0 := Fin.ext h'; rw [hif]; exact h0
        · have hif : i = f2 := Fin.ext h'; rw [hif]; exact h2
      · have hj0 : j = f0 := Fin.ext (by dsimp [f1] at hj; dsimp [f0]; omega)
        rw [hj0]; exact ⟨h01, h0v⟩
    · right; refine ⟨f2, h2, fun i hi => ?_, fun j hj => ?_⟩
      · have hne2 : i.val ≠ 2 := by intro e; exact hi (Fin.ext (by dsimp [f2]; exact e))
        have hi' : i.val = 0 ∨ i.val = 1 := by have := i.isLt; omega
        rcases hi' with h' | h'
        · have hif : i = f0 := Fin.ext h'; rw [hif]; exact h0
        · have hif : i = f1 := Fin.ext h'; rw [hif]; exact h1
      · have hj' : j.val = 0 ∨ j.val = 1 := by dsimp [f2] at hj; omega
        rcases hj' with h' | h'
        · have hjf : j = f0 := Fin.ext h'; rw [hjf]; exact ⟨hu02, hv02⟩
        · have hjf : j = f1 := Fin.ext h'; rw [hjf]; exact ⟨hu12, hv12⟩
  · rintro (rfl | ⟨d, hne, heq, htop⟩)
    · simp [closedNb43b]
    · by_cases d0 : d.val = 0
      · have hd : d = f0 := Fin.ext d0; subst hd
        have h1 := heq f1 (by decide)
        have h2 := heq f2 (by decide)
        simp only [closedNb43b, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, bne_iff_ne]
        left; left; right; exact ⟨⟨hne, h1⟩, h2⟩
      · by_cases d1 : d.val = 1
        · have hd : d = f1 := Fin.ext d1; subst hd
          have h0 := heq f0 (by decide)
          have h2 := heq f2 (by decide)
          have ht0 := htop f0 (by dsimp [f0, f1]; decide)
          simp only [closedNb43b, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, bne_iff_ne]
          left; right; exact ⟨⟨⟨⟨hne, h0⟩, h2⟩, ht0.1⟩, ht0.2⟩
        · have d2 : d.val = 2 := by have := d.isLt; omega
          have hd : d = f2 := Fin.ext d2; subst hd
          have h0 := heq f0 (by decide)
          have h1 := heq f1 (by decide)
          have ht0 := htop f0 (by dsimp [f0, f2]; decide)
          have ht1 := htop f1 (by dsimp [f1, f2]; decide)
          simp only [closedNb43b, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, bne_iff_ne]
          right; exact ⟨⟨⟨⟨⟨⟨hne, h0⟩, h1⟩, ht0.1⟩, ht1.1⟩, ht0.2⟩, ht1.2⟩

theorem closedNb43b_mapPeg_swap (a b : Fin 4) (u v : State 4 3) :
    closedNb43b (mapPeg (swapPeg a b) u) (mapPeg (swapPeg a b) v) = closedNb43b u v := by
  apply Bool.eq_iff_iff.mpr
  rw [closedNb43b_iff, closedNb43b_iff]
  exact mapPeg_closedNb_iff (swapPeg a b) (fun _ _ => swapPeg_inj a b) u v

def layerVerts4 (z : Fin 4) : List (State 4 3) :=
  (allStates 4 3).filter (fun v => v ⟨2, by decide⟩ == z)

def isDiag4 (v : State 4 3) : Bool :=
  v ⟨0, by decide⟩ == v ⟨1, by decide⟩ && v ⟨0, by decide⟩ != v ⟨2, by decide⟩

def isOff4 (v : State 4 3) : Bool :=
  v ⟨0, by decide⟩ != v ⟨1, by decide⟩ &&
  v ⟨0, by decide⟩ != v ⟨2, by decide⟩ &&
  v ⟨1, by decide⟩ != v ⟨2, by decide⟩

def diagVerts4 (z : Fin 4) : List (State 4 3) := (layerVerts4 z).filter isDiag4
def offVerts4  (z : Fin 4) : List (State 4 3) := (layerVerts4 z).filter isOff4

def isCov4 (S : List (State 4 3)) (v : State 4 3) : Bool := S.any (fun c => closedNb43b c v)
def uncDiag4 (z : Fin 4) (S : List (State 4 3)) : Nat := ((diagVerts4 z).filter (fun v => !isCov4 S v)).length
def uncOff4  (z : Fin 4) (S : List (State 4 3)) : Nat := ((offVerts4  z).filter (fun v => !isCov4 S v)).length
def cDiagTo4 (w : Fin 4) (S : List (State 4 3)) : Nat := ((diagVerts4 w).filter (isCov4 S)).length
def cOffTo4  (w : Fin 4) (S : List (State 4 3)) : Nat := ((offVerts4  w).filter (isCov4 S)).length
def cTo4     (w : Fin 4) (S : List (State 4 3)) : Nat := cDiagTo4 w S + cOffTo4 w S
def outDiag4 (z : Fin 4) (S : List (State 4 3)) : Nat :=
  (((List.finRange 4).filter (fun w => w != z)).map (fun w => cDiagTo4 w S)).sum
def outOff4  (z : Fin 4) (S : List (State 4 3)) : Nat :=
  (((List.finRange 4).filter (fun w => w != z)).map (fun w => cOffTo4 w S)).sum

theorem mem_layerVerts4 (z : Fin 4) (v : State 4 3) :
    v ∈ layerVerts4 z ↔ v ⟨2, by decide⟩ = z := by
  simp only [layerVerts4, List.mem_filter, beq_iff_eq]
  exact ⟨fun h => h.2, fun h => ⟨allStates_complete 3 v, h⟩⟩

theorem diagVerts4_nodup (z : Fin 4) : (diagVerts4 z).Nodup :=
  nodup_filter _ (nodup_filter _ (allStates_nodup 3))
theorem offVerts4_nodup (z : Fin 4) : (offVerts4 z).Nodup :=
  nodup_filter _ (nodup_filter _ (allStates_nodup 3))

theorem list_any_congr {α : Type} {S₁ S₂ : List α} (h : ∀ x, x ∈ S₁ ↔ x ∈ S₂) (p : α → Bool) :
    S₁.any p = S₂.any p := by
  apply Bool.eq_iff_iff.mpr
  simp only [List.any_eq_true]
  constructor
  · rintro ⟨x, hx, hpx⟩; exact ⟨x, (h x).mp hx, hpx⟩
  · rintro ⟨x, hx, hpx⟩; exact ⟨x, (h x).mpr hx, hpx⟩

theorem nodup_eq_subset_of_length_le {α : Type} [DecidableEq α] {S T : List α}
    (hT : T.Nodup) (hsub : ∀ t ∈ T, t ∈ S) (hlen : S.length ≤ T.length) :
    ∀ s ∈ S, s ∈ T := by
  intro s hs
  apply Classical.byContradiction
  intro hns
  have h1 := nodup_length_le_of_subset (s :: T) S (List.nodup_cons.mpr ⟨hns, hT⟩) (fun x hx => by
    rcases List.mem_cons.mp hx with rfl | hxT
    · exact hs
    · exact hsub x hxT)
  simp only [List.length_cons] at h1
  omega

theorem isCov4_eq_true_iff (S : List (State 4 3)) (v : State 4 3) :
    isCov4 S v = true ↔ ∃ c ∈ S, ClosedNb (HanoiAdj (p := 4) (n := 3)) c v := by
  simp only [isCov4, List.any_eq_true, closedNb43b_iff]

-- Pure Nat×Nat layer-0 evaluator (fast kernel rfl)
def ptCov0 (c : Nat × Nat) (a b : Nat) : Bool :=
  (c.1 == a && c.2 == b) || (c.2 == b) || (c.1 == a && c.1 != c.2 && c.1 != b)

def cov0 (S : List (Nat × Nat)) (a b : Nat) : Bool := S.any (fun c => ptCov0 c a b)
def diagPairs0 : List (Nat × Nat) := [(1, 1), (2, 2), (3, 3)]
def offPairs0  : List (Nat × Nat) := [(1, 2), (1, 3), (2, 1), (2, 3), (3, 1), (3, 2)]
def uncDiag0 (S : List (Nat × Nat)) : Nat := (diagPairs0.filter (fun p => !cov0 S p.1 p.2)).length
def uncOff0  (S : List (Nat × Nat)) : Nat := (offPairs0.filter (fun p => !cov0 S p.1 p.2)).length
def cDiagTo0 (w : Nat) (S : List (Nat × Nat)) : Nat :=
  (diagPairs0.filter (fun d => d.1 != w && S.any (fun c => c.1 == d.1 && c.2 == d.2))).length
def cOffTo0 (w : Nat) (S : List (Nat × Nat)) : Nat :=
  (offPairs0.filter (fun o => o.1 != w && o.2 != w && S.any (fun c => c.1 == o.1 && c.2 == o.2))).length
def outDiag0 (S : List (Nat × Nat)) : Nat := cDiagTo0 1 S + cDiagTo0 2 S + cDiagTo0 3 S
def outOff0  (S : List (Nat × Nat)) : Nat := cOffTo0 1 S + cOffTo0 2 S + cOffTo0 3 S

theorem ptCov0_iff_closedNb43b {c v : State 4 3} (hc : c ⟨2, by decide⟩ = ⟨0, by decide⟩)
    (hv : v ⟨2, by decide⟩ = ⟨0, by decide⟩) :
    ptCov0 ((c ⟨0, by decide⟩).val, (c ⟨1, by decide⟩).val)
      (v ⟨0, by decide⟩).val (v ⟨1, by decide⟩).val = closedNb43b c v := by
  apply Bool.eq_iff_iff.mpr
  simp only [ptCov0, closedNb43b, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, bne_iff_ne]
  have h2 : c ⟨2, by decide⟩ = v ⟨2, by decide⟩ := hc.trans hv.symm
  have hv0 : c ⟨0, by decide⟩ = v ⟨0, by decide⟩ ↔ (c ⟨0, by decide⟩).val = (v ⟨0, by decide⟩).val :=
    Fin.ext_iff
  have hv1 : c ⟨1, by decide⟩ = v ⟨1, by decide⟩ ↔ (c ⟨1, by decide⟩).val = (v ⟨1, by decide⟩).val :=
    Fin.ext_iff
  have hc01 : c ⟨0, by decide⟩ = c ⟨1, by decide⟩ ↔ (c ⟨0, by decide⟩).val = (c ⟨1, by decide⟩).val :=
    Fin.ext_iff
  have hc0v1 : c ⟨0, by decide⟩ = v ⟨1, by decide⟩ ↔ (c ⟨0, by decide⟩).val = (v ⟨1, by decide⟩).val :=
    Fin.ext_iff
  constructor
  · rintro ((⟨h0, h1⟩ | h1) | ⟨⟨h0, h01⟩, h0v⟩)
    · left; left; left; exact ⟨⟨hv0.mpr h0, hv1.mpr h1⟩, h2⟩
    · left; left; by_cases h0 : c ⟨0, by decide⟩ = v ⟨0, by decide⟩
      · left; exact ⟨⟨h0, hv1.mpr h1⟩, h2⟩
      · right; exact ⟨⟨h0, hv1.mpr h1⟩, h2⟩
    · by_cases h1eq : (c ⟨1, by decide⟩).val = (v ⟨1, by decide⟩).val
      · left; left; left; exact ⟨⟨hv0.mpr h0, hv1.mpr h1eq⟩, h2⟩
      · left; right; exact ⟨⟨⟨⟨fun e => h1eq (hv1.mp e), hv0.mpr h0⟩, h2⟩,
          fun e => h01 (hc01.mp e)⟩, fun e => h0v (hc0v1.mp e)⟩
  · rintro (((⟨⟨_, h1⟩, _⟩ | ⟨⟨_, h1⟩, _⟩) | ⟨⟨⟨⟨_, h0⟩, _⟩, h01⟩, h0v⟩) | hlast)
    · left; right; exact hv1.mp h1
    · left; right; exact hv1.mp h1
    · right; exact ⟨⟨hv0.mp h0, fun e => h01 (hc01.mpr e)⟩, fun e => h0v (hc0v1.mpr e)⟩
    · exact absurd h2 hlast.1.1.1.1.1.1

theorem fast_k2 :
    (List.finRange 4).all (fun ca =>
      (List.finRange 3).all (fun cb =>
        let S := [(ca.val, 0), (0, cb.val + 1)]
        let od := outDiag0 S; let oo := outOff0 S
        let ud := uncDiag0 S; let uo := uncOff0 S
        (od == 0) && (oo == 0) && (ud == 2) && (2 ≤ uo) &&
        (!(ud + uo == 4) ||
          ([1, 2, 3].any (fun w =>
            offPairs0.all (fun p => cov0 S p.1 p.2 ||
              (p.1 != w && p.2 != w &&
               [1, 2, 3].all (fun w2 => w2 == w || !(p.1 != w2 && p.2 != w2))))))))) = true := by rfl

theorem fast_k3 :
    (List.finRange 4).all (fun ca =>
      (List.finRange 3).all (fun cb =>
        (List.finRange 4).all (fun x =>
          (List.finRange 4).all (fun y =>
            let S := [(ca.val, 0), (0, cb.val + 1), (x.val, y.val)]
            let od := outDiag0 S; let oo := outOff0 S
            let ud := uncDiag0 S; let uo := uncOff0 S
            (od + oo ≤ ud + uo) &&
            ([1, 2, 3].all (fun w => cDiagTo0 w S + cOffTo0 w S ≤ 1)) &&
            (!(od + oo == ud + uo) ||
              ((od == 0 && oo == 1 && uo == 0 && ud == 1 &&
                [1, 2, 3].any (fun w => cOffTo0 w S == 1 && !cov0 S w w)) ||
               (od == 2 && oo == 0 && ud == 1 && uo == 1))))))) = true := by rfl

theorem fast_k4_noB :
    (List.finRange 4).all (fun ca =>
      (List.finRange 3).all (fun u1 =>
        (List.finRange 3).all (fun u2 =>
          (List.finRange 3).all (fun u3 =>
            let S := [(ca.val, 0), (u1.val + 1, 1), (u2.val + 1, 2), (u3.val + 1, 3)]
            let od := outDiag0 S; let oo := outOff0 S
            let ud := uncDiag0 S; let uo := uncOff0 S
            (od + oo ≤ 6 + ud + uo) &&
            ([1, 2, 3].all (fun w =>
              let ct := cDiagTo0 w S + cOffTo0 w S
              (ct ≤ 2) &&
              (!(cOffTo0 w S == 2) || (cDiagTo0 w S == 0 && od + oo ≤ 4 + ud + uo &&
                (!(od + oo == 4 + ud + uo) || oo == 2))))) &&
            ([1, 2, 3].all (fun w1 => [1, 2, 3].all (fun w2 =>
              !(w1 != w2) ||
                (let c1 := cDiagTo0 w1 S + cOffTo0 w1 S
                 let c2 := cDiagTo0 w2 S + cOffTo0 w2 S
                 (c1 + c2 ≤ 4) &&
                 (!(c1 + c2 == 4) || (cOffTo0 w1 S ≤ 1 && cOffTo0 w2 S ≤ 1)))))))))) = true := by rfl
theorem filter_length_eq_of_equiv {α : Type} [DecidableEq α] {l₁ l₂ : List α}
    (h1 : l₁.Nodup) (h2 : l₂.Nodup) (heq : ∀ x, x ∈ l₁ ↔ x ∈ l₂) (p : α → Bool) :
    (l₁.filter p).length = (l₂.filter p).length := by
  have e1 := nodup_length_le_of_subset (l₁.filter p) (l₂.filter p) (nodup_filter p h1)
    (fun x hx => let ⟨hx1, hpx⟩ := List.mem_filter.mp hx; List.mem_filter.mpr ⟨(heq x).mp hx1, hpx⟩)
  have e2 := nodup_length_le_of_subset (l₂.filter p) (l₁.filter p) (nodup_filter p h2)
    (fun x hx => let ⟨hx2, hpx⟩ := List.mem_filter.mp hx; List.mem_filter.mpr ⟨(heq x).mpr hx2, hpx⟩)
  omega

theorem length_eq_of_equiv {α : Type} [DecidableEq α] {l₁ l₂ : List α}
    (h1 : l₁.Nodup) (h2 : l₂.Nodup) (heq : ∀ x, x ∈ l₁ ↔ x ∈ l₂) :
    l₁.length = l₂.length := by
  have e1 := nodup_length_le_of_subset l₁ l₂ h1 (fun x hx => (heq x).mp hx)
  have e2 := nodup_length_le_of_subset l₂ l₁ h2 (fun x hx => (heq x).mpr hx)
  omega

theorem length_map_filter_inj {α β : Type} (l : List α) (f : α → β)
    (p : β → Bool) (q : α → Bool) (hpq : ∀ x ∈ l, p (f x) = q x) :
    ((l.map f).filter p).length = (l.filter q).length := by
  induction l with
  | nil => simp
  | cons x xs ih =>
      simp only [List.map_cons, List.filter_cons, hpq x (List.mem_cons_self ..)]
      have ih' := ih (fun y hy => hpq y (List.mem_cons_of_mem _ hy))
      cases hq : q x <;> simp [ih']

theorem nodup_map_inj_mem {α β : Type} {l : List α} (hl : l.Nodup) (f : α → β)
    (hf : ∀ x ∈ l, ∀ y ∈ l, f x = f y → x = y) : (l.map f).Nodup := by
  induction hl with
  | nil => exact List.nodup_nil
  | @cons x xs hnx hxs ih =>
      simp only [List.map_cons, List.nodup_cons]
      refine ⟨fun hm => ?_, ih (fun a ha b hb => hf a (List.mem_cons_of_mem _ ha) b (List.mem_cons_of_mem _ hb))⟩
      obtain ⟨y, hy, hyx⟩ := List.mem_map.mp hm
      have hxy := hf y (List.mem_cons_of_mem _ hy) x (List.mem_cons_self ..) hyx
      subst hxy
      exact hnx y hy rfl

theorem sum_map_erase {α : Type} [DecidableEq α] (l : List α) (x : α) (hx : x ∈ l) (g : α → Nat) :
    ((l.erase x).map g).sum + g x = (l.map g).sum := by
  induction l with
  | nil => cases hx
  | cons y ys ih =>
      simp only [List.erase_cons, List.map_cons, List.sum_cons]
      by_cases hyx : (y == x) = true
      · rw [ite_eq_left hyx, beq_iff_eq.mp hyx]; omega
      · rw [ite_eq_right hyx]
        have hne : y ≠ x := fun e => hyx (beq_iff_eq.mpr e)
        have hx' : x ∈ ys := (List.mem_cons.mp hx).resolve_left hne.symm
        have := ih hx'
        simp only [List.map_cons, List.sum_cons]; omega

theorem not_mem_erase_of_nodup {α : Type} [DecidableEq α] :
    ∀ {x : α} {l : List α}, l.Nodup → x ∉ l.erase x
  | x, [], _, h => by simp at h
  | x, z :: zs, hnd, h => by
      have ⟨hzs, ndz⟩ := List.nodup_cons.mp hnd
      by_cases hzx : z = x
      · subst hzx; rw [List.erase_cons_head] at h; exact hzs h
      · have hne : ¬((z == x) = true) := fun e => hzx (beq_iff_eq.mp e)
        rw [List.erase_cons_tail (h := hne)] at h
        exact (List.mem_cons.mp h).elim (fun e => hzx e.symm) (not_mem_erase_of_nodup ndz)

theorem sum_map_perm {α : Type} [DecidableEq α] {l₁ l₂ : List α}
    (nd1 : l₁.Nodup) (nd2 : l₂.Nodup) (h : ∀ x, x ∈ l₁ ↔ x ∈ l₂) (g : α → Nat) :
    (l₁.map g).sum = (l₂.map g).sum := by
  induction l₁ generalizing l₂ with
  | nil =>
      cases l₂ with
      | nil => rfl
      | cons y _ => exact absurd ((h y).mpr (List.mem_cons_self ..)) (by simp)
  | cons x xs ih =>
      have hnd := List.nodup_cons.mp nd1
      have hx2 : x ∈ l₂ := (h x).mp (List.mem_cons_self ..)
      have nd_er : (l₂.erase x).Nodup := nodup_erase_of_nodup nd2
      have hxs : ∀ y, y ∈ xs ↔ y ∈ l₂.erase x := fun y => by
        by_cases hyx : y = x
        · subst hyx
          constructor
          · intro h1; exact absurd h1 hnd.1
          · intro h1
            exact absurd h1 (not_mem_erase_of_nodup nd2)
        · constructor
          · intro hy; exact mem_erase_of_ne ((h y).mp (List.mem_cons_of_mem _ hy)) hyx
          · intro hy
            exact (List.mem_cons.mp ((h y).mpr (List.mem_of_mem_erase hy))).resolve_left hyx
      have hs := ih hnd.2 nd_er hxs
      have he := sum_map_erase l₂ x hx2 g
      simp only [List.map_cons, List.sum_cons]
      omega

theorem isCov4_mapPeg_swap (a b : Fin 4) (S : List (State 4 3)) (v : State 4 3) :
    isCov4 (S.map (mapPeg (swapPeg a b))) (mapPeg (swapPeg a b) v) = isCov4 S v := by
  induction S with
  | nil => rfl
  | cons c cs ih =>
      simp only [isCov4, List.map_cons, List.any_cons] at *
      rw [closedNb43b_mapPeg_swap, ih]

theorem isDiag4_mapPeg_swap (a b : Fin 4) (v : State 4 3) :
    isDiag4 (mapPeg (swapPeg a b) v) = isDiag4 v := by
  apply Bool.eq_iff_iff.mpr
  simp only [isDiag4, Bool.and_eq_true, beq_iff_eq, bne_iff_ne, mapPeg]
  exact ⟨fun ⟨h1, h2⟩ => ⟨swapPeg_inj a b h1, fun e => h2 (by rw [e])⟩,
         fun ⟨h1, h2⟩ => ⟨by rw [h1], fun e => h2 (swapPeg_inj a b e)⟩⟩

theorem isOff4_mapPeg_swap (a b : Fin 4) (v : State 4 3) :
    isOff4 (mapPeg (swapPeg a b) v) = isOff4 v := by
  apply Bool.eq_iff_iff.mpr
  simp only [isOff4, Bool.and_eq_true, bne_iff_ne, mapPeg]
  exact ⟨fun ⟨⟨h1, h2⟩, h3⟩ =>
           ⟨⟨fun e => h1 (by rw [e]), fun e => h2 (by rw [e])⟩, fun e => h3 (by rw [e])⟩,
         fun ⟨⟨h1, h2⟩, h3⟩ =>
           ⟨⟨fun e => h1 (swapPeg_inj a b e), fun e => h2 (swapPeg_inj a b e)⟩,
             fun e => h3 (swapPeg_inj a b e)⟩⟩

theorem layerVerts4_mapPeg_swap (a b z : Fin 4) :
    ∀ v, v ∈ layerVerts4 (swapPeg a b z) ↔
         v ∈ (layerVerts4 z).map (mapPeg (swapPeg a b)) := fun v => by
  rw [mem_layerVerts4, List.mem_map]
  constructor
  · intro hv
    refine ⟨mapPeg (swapPeg a b) v, (mem_layerVerts4 z _).mpr ?_, mapPeg_swap_invol a b v⟩
    show swapPeg a b (v ⟨2, by decide⟩) = z
    rw [hv, swapPeg_invol]
  · rintro ⟨u, hu, rfl⟩
    exact congrArg (swapPeg a b) ((mem_layerVerts4 z u).mp hu)

theorem diagVerts4_mapPeg_swap (a b z : Fin 4) :
    ∀ v, v ∈ diagVerts4 (swapPeg a b z) ↔
         v ∈ (diagVerts4 z).map (mapPeg (swapPeg a b)) := fun v => by
  simp only [diagVerts4, List.mem_filter, List.mem_map]
  constructor
  · rintro ⟨hv, hd⟩
    obtain ⟨u, hu, rfl⟩ := List.mem_map.mp ((layerVerts4_mapPeg_swap a b z v).mp hv)
    exact ⟨u, ⟨hu, by rwa [isDiag4_mapPeg_swap] at hd⟩, rfl⟩
  · rintro ⟨u, ⟨hu, hd⟩, rfl⟩
    exact ⟨(layerVerts4_mapPeg_swap a b z _).mpr (List.mem_map.mpr ⟨u, hu, rfl⟩),
      by rwa [isDiag4_mapPeg_swap]⟩

theorem offVerts4_mapPeg_swap (a b z : Fin 4) :
    ∀ v, v ∈ offVerts4 (swapPeg a b z) ↔
         v ∈ (offVerts4 z).map (mapPeg (swapPeg a b)) := fun v => by
  simp only [offVerts4, List.mem_filter, List.mem_map]
  constructor
  · rintro ⟨hv, ho⟩
    obtain ⟨u, hu, rfl⟩ := List.mem_map.mp ((layerVerts4_mapPeg_swap a b z v).mp hv)
    exact ⟨u, ⟨hu, by rwa [isOff4_mapPeg_swap] at ho⟩, rfl⟩
  · rintro ⟨u, ⟨hu, ho⟩, rfl⟩
    exact ⟨(layerVerts4_mapPeg_swap a b z _).mpr (List.mem_map.mpr ⟨u, hu, rfl⟩),
      by rwa [isOff4_mapPeg_swap]⟩

theorem uncDiag4_swap (a b z : Fin 4) (S : List (State 4 3)) :
    uncDiag4 (swapPeg a b z) (S.map (mapPeg (swapPeg a b))) = uncDiag4 z S := by
  unfold uncDiag4
  rw [filter_length_eq_of_equiv (diagVerts4_nodup _)
    (nodup_map_inj _ (fun _ _ => mapPeg_swap_inj a b) (diagVerts4_nodup z))
    (diagVerts4_mapPeg_swap a b z)]
  exact length_map_filter_inj (diagVerts4 z) (mapPeg (swapPeg a b)) _ _
    (fun v _ => by simp [isCov4_mapPeg_swap])

theorem uncOff4_swap (a b z : Fin 4) (S : List (State 4 3)) :
    uncOff4 (swapPeg a b z) (S.map (mapPeg (swapPeg a b))) = uncOff4 z S := by
  unfold uncOff4
  rw [filter_length_eq_of_equiv (offVerts4_nodup _)
    (nodup_map_inj _ (fun _ _ => mapPeg_swap_inj a b) (offVerts4_nodup z))
    (offVerts4_mapPeg_swap a b z)]
  exact length_map_filter_inj (offVerts4 z) (mapPeg (swapPeg a b)) _ _
    (fun v _ => by simp [isCov4_mapPeg_swap])

theorem cDiagTo4_swap (a b w : Fin 4) (S : List (State 4 3)) :
    cDiagTo4 (swapPeg a b w) (S.map (mapPeg (swapPeg a b))) = cDiagTo4 w S := by
  unfold cDiagTo4
  rw [filter_length_eq_of_equiv (diagVerts4_nodup _)
    (nodup_map_inj _ (fun _ _ => mapPeg_swap_inj a b) (diagVerts4_nodup w))
    (diagVerts4_mapPeg_swap a b w)]
  exact length_map_filter_inj (diagVerts4 w) (mapPeg (swapPeg a b)) _ _
    (fun v _ => isCov4_mapPeg_swap a b S v)

theorem cOffTo4_swap (a b w : Fin 4) (S : List (State 4 3)) :
    cOffTo4 (swapPeg a b w) (S.map (mapPeg (swapPeg a b))) = cOffTo4 w S := by
  unfold cOffTo4
  rw [filter_length_eq_of_equiv (offVerts4_nodup _)
    (nodup_map_inj _ (fun _ _ => mapPeg_swap_inj a b) (offVerts4_nodup w))
    (offVerts4_mapPeg_swap a b w)]
  exact length_map_filter_inj (offVerts4 w) (mapPeg (swapPeg a b)) _ _
    (fun v _ => isCov4_mapPeg_swap a b S v)

theorem sum_map_filter_swap_ne (a b z : Fin 4) (g : Fin 4 → Nat) :
    (((List.finRange 4).filter (fun w => w != swapPeg a b z)).map g).sum =
    (((List.finRange 4).filter (fun w => w != z)).map (fun w => g (swapPeg a b w))).sum := by
  have heq : ∀ x, x ∈ (List.finRange 4).filter (fun w => w != swapPeg a b z) ↔
      x ∈ ((List.finRange 4).filter (fun w => w != z)).map (swapPeg a b) := fun x => by
    simp only [List.mem_filter, List.mem_finRange, bne_iff_ne, true_and, List.mem_map]
    constructor
    · intro hne
      refine ⟨swapPeg a b x, fun e => hne (by rw [← e, swapPeg_invol]), swapPeg_invol a b x⟩
    · rintro ⟨w, hne, rfl⟩
      exact fun e => hne (swapPeg_inj a b e)
  have h1 := nodup_filter (fun w => w != swapPeg a b z) (List.nodup_finRange 4)
  have h2 := nodup_map_inj (swapPeg a b) (fun _ _ => swapPeg_inj a b)
    (nodup_filter (fun w => w != z) (List.nodup_finRange 4))
  rw [sum_map_perm h1 h2 heq g, List.map_map]
  rfl

theorem outDiag4_swap (a b z : Fin 4) (S : List (State 4 3)) :
    outDiag4 (swapPeg a b z) (S.map (mapPeg (swapPeg a b))) = outDiag4 z S := by
  unfold outDiag4
  rw [sum_map_filter_swap_ne]
  congr 1
  apply List.map_congr_left
  intro w _
  exact cDiagTo4_swap a b w S

theorem outOff4_swap (a b z : Fin 4) (S : List (State 4 3)) :
    outOff4 (swapPeg a b z) (S.map (mapPeg (swapPeg a b))) = outOff4 z S := by
  unfold outOff4
  rw [sum_map_filter_swap_ne]
  congr 1
  apply List.map_congr_left
  intro w _
  exact cOffTo4_swap a b w S

-- Connection between layer-0 `List (State 4 3)` and `List (Nat × Nat)`
def mkStW (w : Fin 4) (p : Nat × Nat) : State 4 3 :=
  st3 ⟨p.1 % 4, Nat.mod_lt _ (by decide)⟩ ⟨p.2 % 4, Nat.mod_lt _ (by decide)⟩ w w

def mkSt0 (p : Nat × Nat) : State 4 3 := mkStW ⟨0, by decide⟩ p

def toPairs0 (S : List (State 4 3)) : List (Nat × Nat) :=
  S.map (fun c => ((c ⟨0, by decide⟩).val, (c ⟨1, by decide⟩).val))

theorem toPairs0_congr {S₁ S₂ : List (State 4 3)} (h : ∀ c, c ∈ S₁ ↔ c ∈ S₂) :
    ∀ p, p ∈ toPairs0 S₁ ↔ p ∈ toPairs0 S₂ := fun p => by
  simp only [toPairs0, List.mem_map]
  exact ⟨fun ⟨c, hc, heq⟩ => ⟨c, (h c).mp hc, heq⟩, fun ⟨c, hc, heq⟩ => ⟨c, (h c).mpr hc, heq⟩⟩

theorem cov0_congr {P₁ P₂ : List (Nat × Nat)} (h : ∀ p, p ∈ P₁ ↔ p ∈ P₂) (a b : Nat) :
    cov0 P₁ a b = cov0 P₂ a b := by
  apply Bool.eq_iff_iff.mpr
  simp only [cov0, List.any_eq_true]
  exact ⟨fun ⟨p, hp, ht⟩ => ⟨p, (h p).mp hp, ht⟩, fun ⟨p, hp, ht⟩ => ⟨p, (h p).mpr hp, ht⟩⟩

theorem any_pair_congr {P₁ P₂ : List (Nat × Nat)} (h : ∀ p, p ∈ P₁ ↔ p ∈ P₂)
    (f : Nat × Nat → Bool) : P₁.any f = P₂.any f := by
  apply Bool.eq_iff_iff.mpr
  simp only [List.any_eq_true]
  exact ⟨fun ⟨p, hp, ht⟩ => ⟨p, (h p).mp hp, ht⟩, fun ⟨p, hp, ht⟩ => ⟨p, (h p).mpr hp, ht⟩⟩

theorem uncDiag0_congr {P₁ P₂ : List (Nat × Nat)} (h : ∀ p, p ∈ P₁ ↔ p ∈ P₂) :
    uncDiag0 P₁ = uncDiag0 P₂ := by
  unfold uncDiag0; congr 1; apply List.filter_congr; intro p _; rw [cov0_congr h]
theorem uncOff0_congr {P₁ P₂ : List (Nat × Nat)} (h : ∀ p, p ∈ P₁ ↔ p ∈ P₂) :
    uncOff0 P₁ = uncOff0 P₂ := by
  unfold uncOff0; congr 1; apply List.filter_congr; intro p _; rw [cov0_congr h]
theorem cDiagTo0_congr (w : Nat) {P₁ P₂ : List (Nat × Nat)} (h : ∀ p, p ∈ P₁ ↔ p ∈ P₂) :
    cDiagTo0 w P₁ = cDiagTo0 w P₂ := by
  unfold cDiagTo0; congr 1; apply List.filter_congr; intro p _; rw [any_pair_congr h]
theorem cOffTo0_congr (w : Nat) {P₁ P₂ : List (Nat × Nat)} (h : ∀ p, p ∈ P₁ ↔ p ∈ P₂) :
    cOffTo0 w P₁ = cOffTo0 w P₂ := by
  unfold cOffTo0; congr 1; apply List.filter_congr; intro p _; rw [any_pair_congr h]
theorem outDiag0_congr {P₁ P₂ : List (Nat × Nat)} (h : ∀ p, p ∈ P₁ ↔ p ∈ P₂) :
    outDiag0 P₁ = outDiag0 P₂ := by
  unfold outDiag0; rw [cDiagTo0_congr 1 h, cDiagTo0_congr 2 h, cDiagTo0_congr 3 h]
theorem outOff0_congr {P₁ P₂ : List (Nat × Nat)} (h : ∀ p, p ∈ P₁ ↔ p ∈ P₂) :
    outOff0 P₁ = outOff0 P₂ := by
  unfold outOff0; rw [cOffTo0_congr 1 h, cOffTo0_congr 2 h, cOffTo0_congr 3 h]

theorem cov0_toPairs0 {S : List (State 4 3)} (hS : ∀ c ∈ S, c ⟨2, by decide⟩ = ⟨0, by decide⟩)
    {v : State 4 3} (hv : v ⟨2, by decide⟩ = ⟨0, by decide⟩) :
    cov0 (toPairs0 S) (v ⟨0, by decide⟩).val (v ⟨1, by decide⟩).val = isCov4 S v := by
  induction S with
  | nil => rfl
  | cons c cs ih =>
      simp only [toPairs0, List.map_cons, cov0, List.any_cons, isCov4] at *
      rw [ptCov0_iff_closedNb43b (hS c (List.mem_cons_self ..)) hv,
          ih (fun x hx => hS x (List.mem_cons_of_mem _ hx))]

theorem diagPairs0_nodup : diagPairs0.Nodup := by decide
theorem offPairs0_nodup  : offPairs0.Nodup  := by decide

theorem mkStW_inj (w : Fin 4) {p q : Nat × Nat} (hp1 : p.1 < 4) (hp2 : p.2 < 4)
    (hq1 : q.1 < 4) (hq2 : q.2 < 4) (heq : mkStW w p = mkStW w q) : p = q := by
  have h0 := congrArg Fin.val (congrFun heq ⟨0, by decide⟩)
  have h1 := congrArg Fin.val (congrFun heq ⟨1, by decide⟩)
  simp only [mkStW, st3, Nat.mod_eq_of_lt hp1, Nat.mod_eq_of_lt hp2,
    Nat.mod_eq_of_lt hq1, Nat.mod_eq_of_lt hq2] at h0 h1
  exact Prod.ext h0 h1

theorem mkStW_ext (w : Fin 4) {p : Nat × Nat} {v : State 4 3}
    (hp1 : p.1 < 4) (hp2 : p.2 < 4)
    (h0 : (v ⟨0, by decide⟩).val = p.1) (h1 : (v ⟨1, by decide⟩).val = p.2)
    (h2 : v ⟨2, by decide⟩ = w) : mkStW w p = v := by
  symm
  refine st3_ext (by decide)
    (Fin.ext (by change (v ⟨0, by decide⟩).val = p.1 % 4; rw [h0, Nat.mod_eq_of_lt hp1]))
    (Fin.ext (by change (v ⟨1, by decide⟩).val = p.2 % 4; rw [h1, Nat.mod_eq_of_lt hp2]))
    h2 (fun i hi => absurd i.isLt (by omega))

theorem diagVerts4_0_equiv (v : State 4 3) :
    v ∈ diagVerts4 ⟨0, by decide⟩ ↔ v ∈ diagPairs0.map mkSt0 := by
  simp only [diagVerts4, List.mem_filter, mem_layerVerts4, isDiag4, Bool.and_eq_true,
    beq_iff_eq, bne_iff_ne, diagPairs0, List.mem_map, List.mem_cons, List.not_mem_nil, or_false]
  constructor
  · rintro ⟨hv2, hv01, hv02⟩
    rw [hv2] at hv02
    have h0lt := (v ⟨0, by decide⟩).isLt
    have hne : (v ⟨0, by decide⟩).val ≠ 0 := fun e => hv02 (Fin.ext e)
    have h01v : (v ⟨0, by decide⟩).val = (v ⟨1, by decide⟩).val := congrArg Fin.val hv01
    have h0v : (v ⟨0, by decide⟩).val = 1 ∨ (v ⟨0, by decide⟩).val = 2 ∨ (v ⟨0, by decide⟩).val = 3 := by omega
    rcases h0v with h1 | h1 | h1
    · exact ⟨(1, 1), Or.inl rfl, mkStW_ext ⟨0, by decide⟩ (by decide) (by decide) h1 (h01v.symm.trans h1) hv2⟩
    · exact ⟨(2, 2), Or.inr (Or.inl rfl), mkStW_ext ⟨0, by decide⟩ (by decide) (by decide) h1 (h01v.symm.trans h1) hv2⟩
    · exact ⟨(3, 3), Or.inr (Or.inr rfl), mkStW_ext ⟨0, by decide⟩ (by decide) (by decide) h1 (h01v.symm.trans h1) hv2⟩
  · rintro ⟨p, (rfl | rfl | rfl), rfl⟩ <;> simp [mkSt0, mkStW, st3_at_0, st3_at_1, st3_at_2] <;> decide

theorem offVerts4_0_equiv (v : State 4 3) :
    v ∈ offVerts4 ⟨0, by decide⟩ ↔ v ∈ offPairs0.map mkSt0 := by
  simp only [offVerts4, List.mem_filter, mem_layerVerts4, isOff4, Bool.and_eq_true,
    bne_iff_ne, offPairs0, List.mem_map, List.mem_cons, List.not_mem_nil, or_false]
  constructor
  · rintro ⟨hv2, ⟨hv01, hv02⟩, hv12⟩
    rw [hv2] at hv02 hv12
    have h0 := (v ⟨0, by decide⟩).isLt; have h1 := (v ⟨1, by decide⟩).isLt
    have h0n : (v ⟨0, by decide⟩).val ≠ 0 := fun e => hv02 (Fin.ext e)
    have h1n : (v ⟨1, by decide⟩).val ≠ 0 := fun e => hv12 (Fin.ext e)
    have h01n : (v ⟨0, by decide⟩).val ≠ (v ⟨1, by decide⟩).val := fun e => hv01 (Fin.ext e)
    have h0v : (v ⟨0, by decide⟩).val = 1 ∨ (v ⟨0, by decide⟩).val = 2 ∨ (v ⟨0, by decide⟩).val = 3 := by omega
    have h1v : (v ⟨1, by decide⟩).val = 1 ∨ (v ⟨1, by decide⟩).val = 2 ∨ (v ⟨1, by decide⟩).val = 3 := by omega
    rcases h0v with ha | ha | ha <;> rcases h1v with hb | hb | hb
    · exact absurd (ha.trans hb.symm) h01n
    · exact ⟨(1, 2), Or.inl rfl, mkStW_ext ⟨0, by decide⟩ (by decide) (by decide) ha hb hv2⟩
    · exact ⟨(1, 3), Or.inr (Or.inl rfl), mkStW_ext ⟨0, by decide⟩ (by decide) (by decide) ha hb hv2⟩
    · exact ⟨(2, 1), Or.inr (Or.inr (Or.inl rfl)), mkStW_ext ⟨0, by decide⟩ (by decide) (by decide) ha hb hv2⟩
    · exact absurd (ha.trans hb.symm) h01n
    · exact ⟨(2, 3), Or.inr (Or.inr (Or.inr (Or.inl rfl))), mkStW_ext ⟨0, by decide⟩ (by decide) (by decide) ha hb hv2⟩
    · exact ⟨(3, 1), Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))), mkStW_ext ⟨0, by decide⟩ (by decide) (by decide) ha hb hv2⟩
    · exact ⟨(3, 2), Or.inr (Or.inr (Or.inr (Or.inr (Or.inr rfl)))), mkStW_ext ⟨0, by decide⟩ (by decide) (by decide) ha hb hv2⟩
    · exact absurd (ha.trans hb.symm) h01n
  · rintro ⟨p, (rfl | rfl | rfl | rfl | rfl | rfl), rfl⟩ <;>
      simp [mkSt0, mkStW, st3_at_0, st3_at_1, st3_at_2] <;> decide

theorem uncDiag4_0_eq {S : List (State 4 3)} (hS : ∀ c ∈ S, c ⟨2, by decide⟩ = ⟨0, by decide⟩) :
    uncDiag4 ⟨0, by decide⟩ S = uncDiag0 (toPairs0 S) := by
  unfold uncDiag4 uncDiag0
  have hlt : ∀ q ∈ diagPairs0, q.1 < 4 ∧ q.2 < 4 := by decide
  have hnd : (diagPairs0.map mkSt0).Nodup := nodup_map_inj_mem diagPairs0_nodup mkSt0
    (fun x hx y hy h => mkStW_inj ⟨0, by decide⟩ (hlt x hx).1 (hlt x hx).2 (hlt y hy).1 (hlt y hy).2 h)
  rw [filter_length_eq_of_equiv (diagVerts4_nodup _) hnd diagVerts4_0_equiv]
  refine length_map_filter_inj diagPairs0 mkSt0 _ _ (fun p hp => ?_)
  have hmk : (mkSt0 p ⟨0, by decide⟩).val = p.1 ∧ (mkSt0 p ⟨1, by decide⟩).val = p.2 := by
    simp [mkSt0, mkStW, st3_at_0, st3_at_1, Nat.mod_eq_of_lt (hlt p hp).1, Nat.mod_eq_of_lt (hlt p hp).2]
  rw [← cov0_toPairs0 hS (rfl : mkSt0 p ⟨2, by decide⟩ = ⟨0, by decide⟩), hmk.1, hmk.2]

theorem uncOff4_0_eq {S : List (State 4 3)} (hS : ∀ c ∈ S, c ⟨2, by decide⟩ = ⟨0, by decide⟩) :
    uncOff4 ⟨0, by decide⟩ S = uncOff0 (toPairs0 S) := by
  unfold uncOff4 uncOff0
  have hlt : ∀ q ∈ offPairs0, q.1 < 4 ∧ q.2 < 4 := by decide
  have hnd : (offPairs0.map mkSt0).Nodup := nodup_map_inj_mem offPairs0_nodup mkSt0
    (fun x hx y hy h => mkStW_inj ⟨0, by decide⟩ (hlt x hx).1 (hlt x hx).2 (hlt y hy).1 (hlt y hy).2 h)
  rw [filter_length_eq_of_equiv (offVerts4_nodup _) hnd offVerts4_0_equiv]
  refine length_map_filter_inj offPairs0 mkSt0 _ _ (fun p hp => ?_)
  have hmk : (mkSt0 p ⟨0, by decide⟩).val = p.1 ∧ (mkSt0 p ⟨1, by decide⟩).val = p.2 := by
    simp [mkSt0, mkStW, st3_at_0, st3_at_1, Nat.mod_eq_of_lt (hlt p hp).1, Nat.mod_eq_of_lt (hlt p hp).2]
  rw [← cov0_toPairs0 hS (rfl : mkSt0 p ⟨2, by decide⟩ = ⟨0, by decide⟩), hmk.1, hmk.2]

theorem closedNb43b_layer0_to_other {c v : State 4 3} (hc : c ⟨2, by decide⟩ = ⟨0, by decide⟩)
    {w : Fin 4} (hw0 : w ≠ ⟨0, by decide⟩) (hv : v ⟨2, by decide⟩ = w) :
    closedNb43b c v = true ↔
      c ⟨0, by decide⟩ = v ⟨0, by decide⟩ ∧ c ⟨1, by decide⟩ = v ⟨1, by decide⟩ ∧
      v ⟨0, by decide⟩ ≠ ⟨0, by decide⟩ ∧ v ⟨1, by decide⟩ ≠ ⟨0, by decide⟩ ∧
      v ⟨0, by decide⟩ ≠ w ∧ v ⟨1, by decide⟩ ≠ w := by
  have h2ne : c ⟨2, by decide⟩ ≠ v ⟨2, by decide⟩ := by rw [hc, hv]; exact hw0.symm
  simp only [closedNb43b, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, bne_iff_ne]
  constructor
  · rintro (((⟨⟨_, _⟩, h2⟩ | ⟨⟨_, _⟩, h2⟩) | ⟨⟨⟨⟨_, _⟩, h2⟩, _⟩, _⟩) | ⟨⟨⟨⟨⟨⟨_, h0⟩, h1⟩, hc02⟩, hc12⟩, hv02⟩, hv12⟩)
    · exact absurd h2 h2ne
    · exact absurd h2 h2ne
    · exact absurd h2 h2ne
    · rw [h0] at hc02 hv02; rw [h1] at hc12 hv12; rw [hc] at hc02 hc12; rw [hv] at hv02 hv12
      exact ⟨h0, h1, hc02, hc12, hv02, hv12⟩
  · rintro ⟨h0, h1, hv0, hv1, hvw0, hvw1⟩
    right; refine ⟨⟨⟨⟨⟨⟨h2ne, h0⟩, h1⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩
    · rw [h0, hc]; exact hv0
    · rw [h1, hc]; exact hv1
    · rw [h0, hv]; exact hvw0
    · rw [h1, hv]; exact hvw1

theorem cDiagTo4_0_eq {S : List (State 4 3)} (hS : ∀ c ∈ S, c ⟨2, by decide⟩ = ⟨0, by decide⟩)
    {w : Fin 4} (hw0 : w ≠ ⟨0, by decide⟩) :
    cDiagTo4 w S = cDiagTo0 w.val (toPairs0 S) := by
  unfold cDiagTo4 cDiagTo0
  let pF := diagPairs0.filter (fun d => d.1 != w.val && (toPairs0 S).any (fun c => c.1 == d.1 && c.2 == d.2))
  have hlt : ∀ q ∈ diagPairs0, q.1 < 4 ∧ q.2 < 4 := by decide
  have hdp : ∀ q ∈ diagPairs0, q.1 = q.2 ∧ q.1 ≠ 0 := by decide
  have hpF_nd : (pF.map (mkStW w)).Nodup := nodup_map_inj_mem (nodup_filter _ diagPairs0_nodup) (mkStW w)
    (fun x hx y hy h => by
      have hx' := (List.mem_filter.mp hx).1; have hy' := (List.mem_filter.mp hy).1
      exact mkStW_inj w (hlt x hx').1 (hlt x hx').2 (hlt y hy').1 (hlt y hy').2 h)
  have heq : ∀ v, v ∈ (diagVerts4 w).filter (isCov4 S) ↔ v ∈ pF.map (mkStW w) := fun v => by
    constructor
    · intro hv
      obtain ⟨hv_diag, hv_cov⟩ := List.mem_filter.mp hv
      obtain ⟨hv2, hv_isd⟩ := List.mem_filter.mp hv_diag
      rw [mem_layerVerts4] at hv2
      simp only [isDiag4, Bool.and_eq_true, beq_iff_eq, bne_iff_ne] at hv_isd
      obtain ⟨c, hcS, hcv⟩ := List.any_eq_true.mp (by simpa [isCov4] using hv_cov)
      obtain ⟨h0, h1, hv0, _, hvw0, _⟩ :=
        (closedNb43b_layer0_to_other (hS c hcS) hw0 hv2).mp hcv
      have h0lt := (v ⟨0, by decide⟩).isLt; have h1lt := (v ⟨1, by decide⟩).isLt
      have hv0n : (v ⟨0, by decide⟩).val ≠ 0 := fun e => hv0 (Fin.ext e)
      have hv01v : (v ⟨0, by decide⟩).val = (v ⟨1, by decide⟩).val := congrArg Fin.val hv_isd.1
      have hv0v : (v ⟨0, by decide⟩).val = 1 ∨ (v ⟨0, by decide⟩).val = 2 ∨ (v ⟨0, by decide⟩).val = 3 := by omega
      let q : Nat × Nat := ((v ⟨0, by decide⟩).val, (v ⟨1, by decide⟩).val)
      have hd_mem : q ∈ diagPairs0 := by
        rcases hv0v with hq | hq | hq
        · have hqp : q = (1, 1) := Prod.ext hq (hv01v.symm.trans hq)
          rw [hqp]; decide
        · have hqp : q = (2, 2) := Prod.ext hq (hv01v.symm.trans hq)
          rw [hqp]; decide
        · have hqp : q = (3, 3) := Prod.ext hq (hv01v.symm.trans hq)
          rw [hqp]; decide
      have hne_w : (q.1 != w.val) = true := bne_iff_ne.mpr (fun e => hvw0 (Fin.ext e))
      have h_any : ((toPairs0 S).any fun p => p.1 == q.1 && p.2 == q.2) = true :=
        List.any_eq_true.mpr ⟨((c ⟨0, by decide⟩).val, (c ⟨1, by decide⟩).val),
          List.mem_map.mpr ⟨c, hcS, rfl⟩,
          (Bool.and_eq_true _ _).mpr ⟨Nat.beq_eq.mpr (congrArg Fin.val h0), Nat.beq_eq.mpr (congrArg Fin.val h1)⟩⟩
      exact List.mem_map.mpr ⟨q, List.mem_filter.mpr ⟨hd_mem, (Bool.and_eq_true _ _).mpr ⟨hne_w, h_any⟩⟩,
        mkStW_ext w h0lt h1lt rfl rfl hv2⟩
    · intro hv
      obtain ⟨p, hpF, rfl⟩ := List.mem_map.mp hv
      obtain ⟨hp, hcond⟩ := List.mem_filter.mp hpF
      obtain ⟨hpw_b, hany⟩ := (Bool.and_eq_true _ _).mp hcond
      have hpw : p.1 ≠ w.val := bne_iff_ne.mp hpw_b
      obtain ⟨cp, hcp_map, hcp_eq⟩ := List.any_eq_true.mp hany
      obtain ⟨c, hcS, rfl⟩ := List.mem_map.mp hcp_map
      obtain ⟨hc0, hc1⟩ := (Bool.and_eq_true _ _).mp hcp_eq
      have hplt := hlt p hp; have hpd := hdp p hp
      have hmk0 : (mkStW w p ⟨0, by decide⟩).val = p.1 := by simp [mkStW, st3_at_0, Nat.mod_eq_of_lt hplt.1]
      have hmk1 : (mkStW w p ⟨1, by decide⟩).val = p.2 := by simp [mkStW, st3_at_1, Nat.mod_eq_of_lt hplt.2]
      have hmk2 : mkStW w p ⟨2, by decide⟩ = w := rfl
      refine List.mem_filter.mpr ⟨List.mem_filter.mpr ⟨(mem_layerVerts4 w _).mpr hmk2,
          (Bool.and_eq_true _ _).mpr ⟨beq_iff_eq.mpr (Fin.ext (by rw [hmk0, hmk1, hpd.1])),
            bne_iff_ne.mpr (fun e => hpw (by have := congrArg Fin.val e; rw [hmk0, hmk2] at this; exact this))⟩⟩,
        by simpa [isCov4] using List.any_eq_true.mpr ⟨c, hcS,
          (closedNb43b_layer0_to_other (hS c hcS) hw0 hmk2).mpr
            ⟨Fin.ext ((Nat.beq_eq.mp hc0).trans hmk0.symm), Fin.ext ((Nat.beq_eq.mp hc1).trans hmk1.symm),
             fun e => hpd.2 (by rw [← hmk0]; exact congrArg Fin.val e),
             fun e => hpd.2 (by rw [hpd.1, ← hmk1]; exact congrArg Fin.val e),
             fun e => hpw (by rw [← hmk0]; exact congrArg Fin.val e),
             fun e => hpw (by rw [hpd.1, ← hmk1]; exact congrArg Fin.val e)⟩⟩⟩
  rw [length_eq_of_equiv (nodup_filter _ (diagVerts4_nodup w)) hpF_nd heq, List.length_map]

theorem cOffTo4_0_eq {S : List (State 4 3)} (hS : ∀ c ∈ S, c ⟨2, by decide⟩ = ⟨0, by decide⟩)
    {w : Fin 4} (hw0 : w ≠ ⟨0, by decide⟩) :
    cOffTo4 w S = cOffTo0 w.val (toPairs0 S) := by
  unfold cOffTo4 cOffTo0
  let pF := offPairs0.filter (fun o => o.1 != w.val && o.2 != w.val &&
    (toPairs0 S).any (fun c => c.1 == o.1 && c.2 == o.2))
  have hlt : ∀ q ∈ offPairs0, q.1 < 4 ∧ q.2 < 4 := by decide
  have hop : ∀ q ∈ offPairs0, q.1 ≠ q.2 ∧ q.1 ≠ 0 ∧ q.2 ≠ 0 := by decide
  have hpF_nd : (pF.map (mkStW w)).Nodup := nodup_map_inj_mem (nodup_filter _ offPairs0_nodup) (mkStW w)
    (fun x hx y hy h => by
      have hx' := (List.mem_filter.mp hx).1; have hy' := (List.mem_filter.mp hy).1
      exact mkStW_inj w (hlt x hx').1 (hlt x hx').2 (hlt y hy').1 (hlt y hy').2 h)
  have heq : ∀ v, v ∈ (offVerts4 w).filter (isCov4 S) ↔ v ∈ pF.map (mkStW w) := fun v => by
    constructor
    · intro hv
      obtain ⟨hv_off, hv_cov⟩ := List.mem_filter.mp hv
      obtain ⟨hv2, hv_iso⟩ := List.mem_filter.mp hv_off
      rw [mem_layerVerts4] at hv2
      simp only [isOff4, Bool.and_eq_true, bne_iff_ne] at hv_iso
      obtain ⟨⟨hv01, _⟩, _⟩ := hv_iso
      obtain ⟨c, hcS, hcv⟩ := List.any_eq_true.mp (by simpa [isCov4] using hv_cov)
      obtain ⟨h0, h1, hv0, hv1, hvw0, hvw1⟩ :=
        (closedNb43b_layer0_to_other (hS c hcS) hw0 hv2).mp hcv
      have h0lt := (v ⟨0, by decide⟩).isLt; have h1lt := (v ⟨1, by decide⟩).isLt
      have hv0n : (v ⟨0, by decide⟩).val ≠ 0 := fun e => hv0 (Fin.ext e)
      have hv1n : (v ⟨1, by decide⟩).val ≠ 0 := fun e => hv1 (Fin.ext e)
      have hv01n : (v ⟨0, by decide⟩).val ≠ (v ⟨1, by decide⟩).val := fun e => hv01 (Fin.ext e)
      have h0v : (v ⟨0, by decide⟩).val = 1 ∨ (v ⟨0, by decide⟩).val = 2 ∨ (v ⟨0, by decide⟩).val = 3 := by omega
      have h1v : (v ⟨1, by decide⟩).val = 1 ∨ (v ⟨1, by decide⟩).val = 2 ∨ (v ⟨1, by decide⟩).val = 3 := by omega
      let q : Nat × Nat := ((v ⟨0, by decide⟩).val, (v ⟨1, by decide⟩).val)
      have ho_mem : q ∈ offPairs0 := by
        rcases h0v with ha | ha | ha <;> rcases h1v with hb | hb | hb
        · exact absurd (ha.trans hb.symm) hv01n
        · rw [show q = (1, 2) from Prod.ext ha hb]; decide
        · rw [show q = (1, 3) from Prod.ext ha hb]; decide
        · rw [show q = (2, 1) from Prod.ext ha hb]; decide
        · exact absurd (ha.trans hb.symm) hv01n
        · rw [show q = (2, 3) from Prod.ext ha hb]; decide
        · rw [show q = (3, 1) from Prod.ext ha hb]; decide
        · rw [show q = (3, 2) from Prod.ext ha hb]; decide
        · exact absurd (ha.trans hb.symm) hv01n
      have hw1 : (q.1 != w.val) = true := bne_iff_ne.mpr (fun e => hvw0 (Fin.ext e))
      have hw2 : (q.2 != w.val) = true := bne_iff_ne.mpr (fun e => hvw1 (Fin.ext e))
      have h_any : ((toPairs0 S).any fun p => p.1 == q.1 && p.2 == q.2) = true :=
        List.any_eq_true.mpr ⟨((c ⟨0, by decide⟩).val, (c ⟨1, by decide⟩).val),
          List.mem_map.mpr ⟨c, hcS, rfl⟩,
          (Bool.and_eq_true _ _).mpr ⟨Nat.beq_eq.mpr (congrArg Fin.val h0), Nat.beq_eq.mpr (congrArg Fin.val h1)⟩⟩
      exact List.mem_map.mpr ⟨q, List.mem_filter.mpr ⟨ho_mem,
          (Bool.and_eq_true _ _).mpr ⟨(Bool.and_eq_true _ _).mpr ⟨hw1, hw2⟩, h_any⟩⟩,
        mkStW_ext w h0lt h1lt rfl rfl hv2⟩
    · intro hv
      obtain ⟨p, hpF, rfl⟩ := List.mem_map.mp hv
      obtain ⟨hp, hcond⟩ := List.mem_filter.mp hpF
      obtain ⟨hw12, hany⟩ := (Bool.and_eq_true _ _).mp hcond
      obtain ⟨hpw1_b, hpw2_b⟩ := (Bool.and_eq_true _ _).mp hw12
      have hpw1 : p.1 ≠ w.val := bne_iff_ne.mp hpw1_b
      have hpw2 : p.2 ≠ w.val := bne_iff_ne.mp hpw2_b
      obtain ⟨cp, hcp_map, hcp_eq⟩ := List.any_eq_true.mp hany
      obtain ⟨c, hcS, rfl⟩ := List.mem_map.mp hcp_map
      obtain ⟨hc0, hc1⟩ := (Bool.and_eq_true _ _).mp hcp_eq
      have hplt := hlt p hp; have hprop := hop p hp
      have hmk0 : (mkStW w p ⟨0, by decide⟩).val = p.1 := by simp [mkStW, st3_at_0, Nat.mod_eq_of_lt hplt.1]
      have hmk1 : (mkStW w p ⟨1, by decide⟩).val = p.2 := by simp [mkStW, st3_at_1, Nat.mod_eq_of_lt hplt.2]
      have hmk2 : mkStW w p ⟨2, by decide⟩ = w := rfl
      refine List.mem_filter.mpr ⟨List.mem_filter.mpr ⟨(mem_layerVerts4 w _).mpr hmk2,
          (Bool.and_eq_true _ _).mpr ⟨(Bool.and_eq_true _ _).mpr ⟨
            bne_iff_ne.mpr (fun e => hprop.1 (by have he := congrArg Fin.val e; rw [hmk0, hmk1] at he; exact he)),
            bne_iff_ne.mpr (fun e => hpw1 (by have he := congrArg Fin.val e; rw [hmk0, hmk2] at he; exact he))⟩,
            bne_iff_ne.mpr (fun e => hpw2 (by have he := congrArg Fin.val e; rw [hmk1, hmk2] at he; exact he))⟩⟩,
        by simpa [isCov4] using List.any_eq_true.mpr ⟨c, hcS,
          (closedNb43b_layer0_to_other (hS c hcS) hw0 hmk2).mpr
            ⟨Fin.ext ((Nat.beq_eq.mp hc0).trans hmk0.symm), Fin.ext ((Nat.beq_eq.mp hc1).trans hmk1.symm),
             fun e => hprop.2.1 (by rw [← hmk0]; exact congrArg Fin.val e),
             fun e => hprop.2.2 (by rw [← hmk1]; exact congrArg Fin.val e),
             fun e => hpw1 (by rw [← hmk0]; exact congrArg Fin.val e),
             fun e => hpw2 (by rw [← hmk1]; exact congrArg Fin.val e)⟩⟩⟩
  rw [length_eq_of_equiv (nodup_filter _ (offVerts4_nodup w)) hpF_nd heq, List.length_map]

theorem outDiag4_0_eq {S : List (State 4 3)} (hS : ∀ c ∈ S, c ⟨2, by decide⟩ = ⟨0, by decide⟩) :
    outDiag4 ⟨0, by decide⟩ S = outDiag0 (toPairs0 S) := by
  unfold outDiag4 outDiag0
  have hflt : (List.finRange 4).filter (fun w => w != ⟨0, by decide⟩) =
      [⟨1, by decide⟩, ⟨2, by decide⟩, ⟨3, by decide⟩] := rfl
  rw [hflt, List.map_cons, List.map_cons, List.map_cons, List.map_nil, List.sum_cons, List.sum_cons,
      List.sum_cons, List.sum_nil, cDiagTo4_0_eq hS (by decide), cDiagTo4_0_eq hS (by decide),
      cDiagTo4_0_eq hS (by decide)]
  simp [Nat.add_assoc]

theorem outOff4_0_eq {S : List (State 4 3)} (hS : ∀ c ∈ S, c ⟨2, by decide⟩ = ⟨0, by decide⟩) :
    outOff4 ⟨0, by decide⟩ S = outOff0 (toPairs0 S) := by
  unfold outOff4 outOff0
  have hflt : (List.finRange 4).filter (fun w => w != ⟨0, by decide⟩) =
      [⟨1, by decide⟩, ⟨2, by decide⟩, ⟨3, by decide⟩] := rfl
  rw [hflt, List.map_cons, List.map_cons, List.map_cons, List.map_nil, List.sum_cons, List.sum_cons,
      List.sum_cons, List.sum_nil, cOffTo4_0_eq hS (by decide), cOffTo4_0_eq hS (by decide),
      cOffTo4_0_eq hS (by decide)]
  simp [Nat.add_assoc]

/-! ### 1.9c Lower bound `γ(H_4^3) ≥ 13` via layer conservation -/

def layerOf (L : List (State 4 3)) (z : Fin 4) : List (State 4 3) :=
  L.filter (fun c => c ⟨2, by decide⟩ == z)

theorem layerOf_nodup {L : List (State 4 3)} (hnd : L.Nodup) (z : Fin 4) :
    (layerOf L z).Nodup :=
  nodup_filter _ hnd

theorem mem_layerOf_iff {L : List (State 4 3)} {z : Fin 4} {c : State 4 3} :
    c ∈ layerOf L z ↔ c ∈ L ∧ c ⟨2, by decide⟩ = z := by
  simp [layerOf, beq_iff_eq]

theorem layerOf_mem_z {L : List (State 4 3)} (z : Fin 4) {c : State 4 3}
    (hc : c ∈ layerOf L z) : c ⟨2, by decide⟩ = z :=
  (mem_layerOf_iff.mp hc).2

theorem layerOf_mapPeg_swap (a b w : Fin 4) (L : List (State 4 3)) :
    layerOf (L.map (mapPeg (swapPeg a b))) (swapPeg a b w) =
      (layerOf L w).map (mapPeg (swapPeg a b)) := by
  induction L with
  | nil => rfl
  | cons c cs ih =>
      simp only [layerOf, List.map_cons, List.filter_cons]
      have hiff : (mapPeg (swapPeg a b) c ⟨2, by decide⟩ == swapPeg a b w) =
          (c ⟨2, by decide⟩ == w) := by
        apply Bool.eq_iff_iff.mpr
        simp only [beq_iff_eq]
        exact ⟨fun e => swapPeg_inj a b e, fun e => congrArg (swapPeg a b) e⟩
      rw [hiff]
      cases hc : (c ⟨2, by decide⟩ == w)
      · exact ih
      · exact congrArg (List.cons (mapPeg (swapPeg a b) c)) ih

theorem layerOf_sum_length (L : List (State 4 3)) :
    ((List.finRange 4).map (fun z => (layerOf L z).length)).sum = L.length := by
  have hfr : List.finRange 4 = [⟨0, by decide⟩, ⟨1, by decide⟩, ⟨2, by decide⟩, ⟨3, by decide⟩] := rfl
  rw [hfr, List.map_cons, List.map_cons, List.map_cons, List.map_cons, List.map_nil,
      List.sum_cons, List.sum_cons, List.sum_cons, List.sum_cons, List.sum_nil, Nat.add_zero]
  induction L with
  | nil => rfl
  | cons c cs ih =>
      simp only [layerOf, List.filter_cons, List.length_cons] at ih ⊢
      have h0123 : (c ⟨2, by decide⟩).val = 0 ∨ (c ⟨2, by decide⟩).val = 1 ∨
          (c ⟨2, by decide⟩).val = 2 ∨ (c ⟨2, by decide⟩).val = 3 := by
        have hv := (c ⟨2, by decide⟩).isLt; omega
      rcases h0123 with h | h | h | h
      · have hc : c ⟨2, by decide⟩ = ⟨0, by decide⟩ := Fin.ext h
        rw [hc]
        have h0 : (⟨0, by decide⟩ == (⟨0, by decide⟩ : Fin 4)) = true := rfl
        have h1 : (⟨0, by decide⟩ == (⟨1, by decide⟩ : Fin 4)) = false := rfl
        have h2 : (⟨0, by decide⟩ == (⟨2, by decide⟩ : Fin 4)) = false := rfl
        have h3 : (⟨0, by decide⟩ == (⟨3, by decide⟩ : Fin 4)) = false := rfl
        rw [h0, h1, h2, h3]; simp only [↓reduceIte, Bool.false_eq_true, List.length_cons]; omega
      · have hc : c ⟨2, by decide⟩ = ⟨1, by decide⟩ := Fin.ext h
        rw [hc]
        have h0 : (⟨1, by decide⟩ == (⟨0, by decide⟩ : Fin 4)) = false := rfl
        have h1 : (⟨1, by decide⟩ == (⟨1, by decide⟩ : Fin 4)) = true := rfl
        have h2 : (⟨1, by decide⟩ == (⟨2, by decide⟩ : Fin 4)) = false := rfl
        have h3 : (⟨1, by decide⟩ == (⟨3, by decide⟩ : Fin 4)) = false := rfl
        rw [h0, h1, h2, h3]; simp only [↓reduceIte, Bool.false_eq_true, List.length_cons]; omega
      · have hc : c ⟨2, by decide⟩ = ⟨2, by decide⟩ := Fin.ext h
        rw [hc]
        have h0 : (⟨2, by decide⟩ == (⟨0, by decide⟩ : Fin 4)) = false := rfl
        have h1 : (⟨2, by decide⟩ == (⟨1, by decide⟩ : Fin 4)) = false := rfl
        have h2 : (⟨2, by decide⟩ == (⟨2, by decide⟩ : Fin 4)) = true := rfl
        have h3 : (⟨2, by decide⟩ == (⟨3, by decide⟩ : Fin 4)) = false := rfl
        rw [h0, h1, h2, h3]; simp only [↓reduceIte, Bool.false_eq_true, List.length_cons]; omega
      · have hc : c ⟨2, by decide⟩ = ⟨3, by decide⟩ := Fin.ext h
        rw [hc]
        have h0 : (⟨3, by decide⟩ == (⟨0, by decide⟩ : Fin 4)) = false := rfl
        have h1 : (⟨3, by decide⟩ == (⟨1, by decide⟩ : Fin 4)) = false := rfl
        have h2 : (⟨3, by decide⟩ == (⟨2, by decide⟩ : Fin 4)) = false := rfl
        have h3 : (⟨3, by decide⟩ == (⟨3, by decide⟩ : Fin 4)) = true := rfl
        rw [h0, h1, h2, h3]; simp only [↓reduceIte, Bool.false_eq_true, List.length_cons]; omega

theorem H43_dom_covers_closedNb43b {L : List (State 4 3)}
    (hL : IsDomList (HanoiAdj (p := 4) (n := 3)) L) :
    ∀ v : State 4 3, ∃ c ∈ dedupList L, closedNb43b c v = true := by
  intro v
  obtain ⟨c, hcL, hcv⟩ := hL v
  exact ⟨c, (mem_dedupList _ _).mpr hcL, (closedNb43b_iff c v).mpr hcv⟩

theorem closedNb43b_corner0 {c : State 4 3}
    (hc : closedNb43b c (st3 ⟨0, by decide⟩ ⟨0, by decide⟩ ⟨0, by decide⟩ ⟨0, by decide⟩) = true) :
    c ⟨2, by decide⟩ = ⟨0, by decide⟩ ∧ c ⟨1, by decide⟩ = ⟨0, by decide⟩ := by
  simp only [closedNb43b, st3_at_0 (n := 3) (i := ⟨0, by decide⟩) rfl,
    st3_at_1 (n := 3) (i := ⟨1, by decide⟩) rfl, st3_at_2 (n := 3) (i := ⟨2, by decide⟩) rfl,
    Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, bne_iff_ne] at hc
  rcases hc with (((⟨⟨_, h1⟩, h2⟩ | ⟨⟨_, h1⟩, h2⟩) | ⟨⟨⟨⟨_, h0⟩, _⟩, _⟩, h0v⟩) |
      ⟨⟨⟨⟨⟨⟨_, h0⟩, _⟩, _⟩, _⟩, hv0⟩, _⟩)
  · exact ⟨h2, h1⟩
  · exact ⟨h2, h1⟩
  · exact absurd h0 h0v
  · exact absurd h0 hv0

theorem closedNb43b_zero_b {c : State 4 3} {b : Fin 4} (_hb : b ≠ ⟨0, by decide⟩)
    (hc : closedNb43b c (st3 ⟨0, by decide⟩ b ⟨0, by decide⟩ ⟨0, by decide⟩) = true) :
    c ⟨2, by decide⟩ = ⟨0, by decide⟩ ∧
      (c ⟨1, by decide⟩ = b ∨ (c ⟨0, by decide⟩ = ⟨0, by decide⟩ ∧ c ⟨1, by decide⟩ ≠ ⟨0, by decide⟩)) := by
  simp only [closedNb43b, st3_at_0 (n := 3) (i := ⟨0, by decide⟩) rfl,
    st3_at_1 (n := 3) (i := ⟨1, by decide⟩) rfl, st3_at_2 (n := 3) (i := ⟨2, by decide⟩) rfl,
    Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, bne_iff_ne] at hc
  rcases hc with (((⟨⟨_, h1⟩, h2⟩ | ⟨⟨_, h1⟩, h2⟩) | ⟨⟨⟨⟨_, h0⟩, h2⟩, h01⟩, _⟩) |
      ⟨⟨⟨⟨⟨⟨_, h0⟩, _⟩, _⟩, _⟩, hv0⟩, _⟩)
  · exact ⟨h2, Or.inl h1⟩
  · exact ⟨h2, Or.inl h1⟩
  · refine ⟨h2, Or.inr ⟨h0, fun e => h01 (h0.trans e.symm)⟩⟩
  · exact absurd h0 hv0

theorem nodup_two {α : Type} {a b : α} (hab : a ≠ b) : [a, b].Nodup :=
  List.nodup_cons.mpr ⟨fun h => hab (List.mem_singleton.mp h), List.nodup_cons.mpr ⟨by simp, List.nodup_nil⟩⟩

theorem nodup_four {α : Type} {a b c d : α}
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d) : [a, b, c, d].Nodup := by
  simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false]
  exact ⟨fun h => by rcases h with rfl | rfl | rfl <;> contradiction,
    fun h => by rcases h with rfl | rfl <;> contradiction, hcd, not_false, List.nodup_nil⟩

theorem mem_iff_of_nodup_subset_eq_length {α : Type} [DecidableEq α] {l₁ l₂ : List α}
    (_nd1 : l₁.Nodup) (nd2 : l₂.Nodup) (hle : l₁.length ≤ l₂.length)
    (hsub : ∀ x, x ∈ l₂ → x ∈ l₁) : ∀ x, x ∈ l₁ ↔ x ∈ l₂ := by
  intro x
  constructor
  · intro hx
    apply Classical.byContradiction
    intro hnx
    have hnd : (x :: l₂).Nodup := List.nodup_cons.mpr ⟨hnx, nd2⟩
    have hsub' : ∀ y, y ∈ x :: l₂ → y ∈ l₁ := fun y hy => by
      rcases List.mem_cons.mp hy with rfl | hy2
      · exact hx
      · exact hsub y hy2
    have hlt := nodup_length_le_of_subset (x :: l₂) l₁ hnd hsub'
    simp only [List.length_cons] at hlt
    omega
  · exact hsub x

theorem H43_Az_nonempty_0 {L : List (State 4 3)}
    (hcov : ∀ v : State 4 3, ∃ c ∈ L, closedNb43b c v = true) :
    ∃ cA ∈ layerOf L ⟨0, by decide⟩, cA ⟨1, by decide⟩ = ⟨0, by decide⟩ := by
  obtain ⟨c, hcL, hc⟩ := hcov (st3 ⟨0, by decide⟩ ⟨0, by decide⟩ ⟨0, by decide⟩ ⟨0, by decide⟩)
  obtain ⟨h2, h1⟩ := closedNb43b_corner0 hc
  exact ⟨c, mem_layerOf_iff.mpr ⟨hcL, h2⟩, h1⟩

theorem H43_Bz_cover_0 {L : List (State 4 3)} (_hnd : L.Nodup)
    (hcov : ∀ v : State 4 3, ∃ c ∈ L, closedNb43b c v = true) :
    (∃ cB ∈ layerOf L ⟨0, by decide⟩,
      cB ⟨0, by decide⟩ = ⟨0, by decide⟩ ∧ cB ⟨1, by decide⟩ ≠ ⟨0, by decide⟩) ∨
    (4 ≤ (layerOf L ⟨0, by decide⟩).length ∧
      ∃ c1 c2 c3, c1 ∈ layerOf L ⟨0, by decide⟩ ∧ c2 ∈ layerOf L ⟨0, by decide⟩ ∧
        c3 ∈ layerOf L ⟨0, by decide⟩ ∧
        c1 ⟨1, by decide⟩ = ⟨1, by decide⟩ ∧ c1 ⟨0, by decide⟩ ≠ ⟨0, by decide⟩ ∧
        c2 ⟨1, by decide⟩ = ⟨2, by decide⟩ ∧ c2 ⟨0, by decide⟩ ≠ ⟨0, by decide⟩ ∧
        c3 ⟨1, by decide⟩ = ⟨3, by decide⟩ ∧ c3 ⟨0, by decide⟩ ≠ ⟨0, by decide⟩) := by
  let S0 := layerOf L ⟨0, by decide⟩
  by_cases hB : ∃ cB ∈ S0, cB ⟨0, by decide⟩ = ⟨0, by decide⟩ ∧ cB ⟨1, by decide⟩ ≠ ⟨0, by decide⟩
  · exact Or.inl hB
  · right
    have getb : ∀ b : Fin 4, b ≠ ⟨0, by decide⟩ →
        ∃ c ∈ S0, c ⟨1, by decide⟩ = b ∧ c ⟨0, by decide⟩ ≠ ⟨0, by decide⟩ := by
      intro b hb
      obtain ⟨c, hcL, hc⟩ := hcov (st3 ⟨0, by decide⟩ b ⟨0, by decide⟩ ⟨0, by decide⟩)
      obtain ⟨h2, hdisj⟩ := closedNb43b_zero_b hb hc
      have hcS : c ∈ S0 := mem_layerOf_iff.mpr ⟨hcL, h2⟩
      rcases hdisj with h1 | ⟨h0, h1⟩
      · exact ⟨c, hcS, h1, fun h0 => hB ⟨c, hcS, h0, by rw [h1]; exact hb⟩⟩
      · exact absurd ⟨c, hcS, h0, h1⟩ hB
    obtain ⟨cA, hcA, hA1⟩ := H43_Az_nonempty_0 hcov
    obtain ⟨c1, hc1, h1_1, h1_0⟩ := getb ⟨1, by decide⟩ (by decide)
    obtain ⟨c2, hc2, h2_1, h2_0⟩ := getb ⟨2, by decide⟩ (by decide)
    obtain ⟨c3, hc3, h3_1, h3_0⟩ := getb ⟨3, by decide⟩ (by decide)
    have hnd4 : [cA, c1, c2, c3].Nodup :=
      nodup_four
        (fun e => by have := congrArg (fun u : State 4 3 => u ⟨1, by decide⟩) e; rw [hA1, h1_1] at this; exact absurd this (by decide))
        (fun e => by have := congrArg (fun u : State 4 3 => u ⟨1, by decide⟩) e; rw [hA1, h2_1] at this; exact absurd this (by decide))
        (fun e => by have := congrArg (fun u : State 4 3 => u ⟨1, by decide⟩) e; rw [hA1, h3_1] at this; exact absurd this (by decide))
        (fun e => by have := congrArg (fun u : State 4 3 => u ⟨1, by decide⟩) e; rw [h1_1, h2_1] at this; exact absurd this (by decide))
        (fun e => by have := congrArg (fun u : State 4 3 => u ⟨1, by decide⟩) e; rw [h1_1, h3_1] at this; exact absurd this (by decide))
        (fun e => by have := congrArg (fun u : State 4 3 => u ⟨1, by decide⟩) e; rw [h2_1, h3_1] at this; exact absurd this (by decide))
    have hlen : 4 ≤ S0.length := by
      have hsub : ∀ x, x ∈ [cA, c1, c2, c3] → x ∈ S0 := fun x hx => by
        rcases List.mem_cons.mp hx with rfl | hx
        · exact hcA
        · rcases List.mem_cons.mp hx with rfl | hx
          · exact hc1
          · rcases List.mem_cons.mp hx with rfl | hx
            · exact hc2
            · rcases List.mem_cons.mp hx with rfl | hx
              · exact hc3
              · cases hx
      have hle := nodup_length_le_of_subset [cA, c1, c2, c3] S0 hnd4 hsub
      simp only [List.length_cons, List.length_nil] at hle; exact hle
    exact ⟨hlen, c1, c2, c3, hc1, hc2, hc3, h1_1, h1_0, h2_1, h2_0, h3_1, h3_0⟩

theorem H43_layer0_ge_two {L : List (State 4 3)} (hnd : L.Nodup)
    (hcov : ∀ v : State 4 3, ∃ c ∈ L, closedNb43b c v = true) :
    2 ≤ (layerOf L ⟨0, by decide⟩).length := by
  obtain ⟨cA, hcA, hA1⟩ := H43_Az_nonempty_0 hcov
  rcases H43_Bz_cover_0 hnd hcov with ⟨cB, hcB, _, hB1⟩ | ⟨hlen, _⟩
  · have hne : cA ≠ cB := fun e => hB1 (by rw [← e, hA1])
    have hnd2 : [cA, cB].Nodup := nodup_two hne
    have hsub : ∀ x, x ∈ [cA, cB] → x ∈ layerOf L ⟨0, by decide⟩ := fun x hx => by
      rcases List.mem_cons.mp hx with rfl | hx
      · exact hcA
      · rw [List.mem_singleton.mp hx]; exact hcB
    have hle := nodup_length_le_of_subset [cA, cB] (layerOf L ⟨0, by decide⟩) hnd2 hsub
    simp only [List.length_cons, List.length_nil] at hle; exact hle
  · omega

theorem H43_layer0_k2_props {L : List (State 4 3)} (hnd : L.Nodup)
    (hcov : ∀ v : State 4 3, ∃ c ∈ L, closedNb43b c v = true)
    (hk2 : (layerOf L ⟨0, by decide⟩).length = 2) :
    let S0 := layerOf L ⟨0, by decide⟩
    outDiag4 ⟨0, by decide⟩ S0 = 0 ∧ outOff4 ⟨0, by decide⟩ S0 = 0 ∧
    uncDiag4 ⟨0, by decide⟩ S0 = 2 ∧ 2 ≤ uncOff4 ⟨0, by decide⟩ S0 ∧
    (uncDiag4 ⟨0, by decide⟩ S0 + uncOff4 ⟨0, by decide⟩ S0 = 4 →
      ∃ w : Fin 4, w ≠ ⟨0, by decide⟩ ∧
        ∀ v ∈ offVerts4 ⟨0, by decide⟩, isCov4 S0 v = false →
          v ⟨0, by decide⟩ ≠ w ∧ v ⟨1, by decide⟩ ≠ w ∧
          ∀ w2 : Fin 4, w2 ≠ ⟨0, by decide⟩ → w2 ≠ w →
            ¬(v ⟨0, by decide⟩ ≠ w2 ∧ v ⟨1, by decide⟩ ≠ w2)) := by
  intro S0
  obtain ⟨cA, hcA, hA1⟩ := H43_Az_nonempty_0 hcov
  rcases H43_Bz_cover_0 hnd hcov with ⟨cB, hcB, hB0, hB1⟩ | ⟨hlen, _⟩
  · have hne : cA ≠ cB := fun e => hB1 (by rw [← e, hA1])
    have hnd2 : [cA, cB].Nodup := nodup_two hne
    have hsub2 : ∀ x, x ∈ [cA, cB] → x ∈ S0 := fun x hx => by
      rcases List.mem_cons.mp hx with rfl | hx
      · exact hcA
      · rw [List.mem_singleton.mp hx]; exact hcB
    have heqS : ∀ x, x ∈ S0 ↔ x ∈ [cA, cB] :=
      mem_iff_of_nodup_subset_eq_length (layerOf_nodup hnd _) hnd2 (Nat.le_of_eq hk2) hsub2
    have hS0z : ∀ c ∈ S0, c ⟨2, by decide⟩ = ⟨0, by decide⟩ := fun c hc => layerOf_mem_z _ hc
    have hB1lt : (cB ⟨1, by decide⟩).val < 4 := (cB ⟨1, by decide⟩).isLt
    have hB1ne0 : (cB ⟨1, by decide⟩).val ≠ 0 := fun e => hB1 (Fin.ext e)
    let ca : Fin 4 := cA ⟨0, by decide⟩
    let cb : Fin 3 := ⟨(cB ⟨1, by decide⟩).val - 1, by omega⟩
    let Ps : List (Nat × Nat) := [(ca.val, 0), (0, cb.val + 1)]
    have heqP : ∀ p, p ∈ toPairs0 S0 ↔ p ∈ Ps := fun p => by
      simp only [toPairs0, List.mem_map, heqS, List.mem_cons, List.not_mem_nil, or_false, Ps]
      constructor
      · rintro ⟨c, hc_mem, rfl⟩
        rcases hc_mem with hc | hc <;> rw [hc]
        · exact Or.inl (Prod.ext rfl (congrArg Fin.val hA1))
        · exact Or.inr (Prod.ext (congrArg Fin.val hB0) (by change (cB ⟨1, by decide⟩).val = (cB ⟨1, by decide⟩).val - 1 + 1; omega))
      · rintro (rfl | rfl)
        · exact ⟨cA, Or.inl rfl, Prod.ext rfl (congrArg Fin.val hA1)⟩
        · exact ⟨cB, Or.inr rfl, Prod.ext (congrArg Fin.val hB0) (by change (cB ⟨1, by decide⟩).val = (cB ⟨1, by decide⟩).val - 1 + 1; omega)⟩
    have hk := List.all_eq_true.mp (List.all_eq_true.mp fast_k2 ca (List.mem_finRange _)) cb (List.mem_finRange _)
    simp only [Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true', beq_iff_eq, decide_eq_true_eq] at hk
    have hed : outDiag4 ⟨0, by decide⟩ S0 = outDiag0 Ps :=
      (outDiag4_0_eq hS0z).trans (outDiag0_congr heqP)
    have heo : outOff4 ⟨0, by decide⟩ S0 = outOff0 Ps :=
      (outOff4_0_eq hS0z).trans (outOff0_congr heqP)
    have hud : uncDiag4 ⟨0, by decide⟩ S0 = uncDiag0 Ps :=
      (uncDiag4_0_eq hS0z).trans (uncDiag0_congr heqP)
    have huo : uncOff4 ⟨0, by decide⟩ S0 = uncOff0 Ps :=
      (uncOff4_0_eq hS0z).trans (uncOff0_congr heqP)
    rcases hk with ⟨⟨⟨⟨hod, hoo⟩, hud0⟩, huo0⟩, hor⟩
    rw [hed, heo, hud, huo]
    refine ⟨hod, hoo, hud0, by simpa using huo0, ?_⟩
    intro hsum
    have hor' : ([1, 2, 3].any (fun w =>
        offPairs0.all (fun p => cov0 Ps p.1 p.2 ||
          (p.1 != w && p.2 != w &&
           [1, 2, 3].all (fun w2 => w2 == w || !(p.1 != w2 && p.2 != w2)))))) = true := by
      rcases hor with hne | hany
      · have hb_t := beq_iff_eq.mpr hsum; rw [hb_t] at hne; cases hne
      · exact hany
    obtain ⟨wNat, hw_mem, hw_all⟩ := List.any_eq_true.mp hor'
    have hw_bounds : wNat ≠ 0 ∧ wNat < 4 := by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hw_mem
      omega
    refine ⟨⟨wNat, hw_bounds.2⟩, fun e => hw_bounds.1 (congrArg Fin.val e), ?_⟩
    intro v hv_off hv_unc
    obtain ⟨hv2, _⟩ := List.mem_filter.mp hv_off
    rw [mem_layerVerts4] at hv2
    have hv_pairs : ((v ⟨0, by decide⟩).val, (v ⟨1, by decide⟩).val) ∈ offPairs0 := by
      have := (offVerts4_0_equiv v).mp hv_off
      obtain ⟨p, hp, hpv⟩ := List.mem_map.mp this
      have hplt : p.1 < 4 ∧ p.2 < 4 := by
        simp only [offPairs0, List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl | rfl | rfl | rfl | rfl <;> omega
      rw [← hpv]
      simp [mkSt0, mkStW, st3_at_0, st3_at_1, Nat.mod_eq_of_lt hplt.1, Nat.mod_eq_of_lt hplt.2, hp]
    have hcov_f : cov0 Ps (v ⟨0, by decide⟩).val (v ⟨1, by decide⟩).val = false := by
      rw [← cov0_congr heqP, cov0_toPairs0 hS0z hv2]; exact hv_unc
    have hall_v := List.all_eq_true.mp hw_all _ hv_pairs
    rw [hcov_f, Bool.false_or] at hall_v
    simp only [Bool.and_eq_true, bne_iff_ne, List.all_eq_true, List.mem_cons,
      List.not_mem_nil, or_false] at hall_v
    rcases hall_v with ⟨⟨hvw0, hvw1⟩, hall_w2⟩
    refine ⟨fun e => hvw0 (congrArg Fin.val e), fun e => hvw1 (congrArg Fin.val e), ?_⟩
    intro w2 hw20 hw2w ⟨h1, h2⟩
    have hw2_mem : w2.val = 1 ∨ w2.val = 2 ∨ w2.val = 3 := by
      have := w2.isLt; have hn : w2.val ≠ 0 := fun e => hw20 (Fin.ext e); omega
    have hw2_all := hall_w2 w2.val hw2_mem
    rcases (Bool.or_eq_true _ _).mp hw2_all with heqw | hnot
    · exact hw2w (Fin.ext (beq_iff_eq.mp heqw))
    · have hb1 : ((v ⟨0, by decide⟩).val != w2.val) = true := bne_iff_ne.mpr (fun e => h1 (Fin.ext e))
      have hb2 : ((v ⟨1, by decide⟩).val != w2.val) = true := bne_iff_ne.mpr (fun e => h2 (Fin.ext e))
      rw [hb1, hb2] at hnot; cases hnot
  · omega

theorem H43_layer0_k3_props {L : List (State 4 3)} (hnd : L.Nodup)
    (hcov : ∀ v : State 4 3, ∃ c ∈ L, closedNb43b c v = true)
    (hk3 : (layerOf L ⟨0, by decide⟩).length = 3) :
    let S0 := layerOf L ⟨0, by decide⟩
    outDiag4 ⟨0, by decide⟩ S0 + outOff4 ⟨0, by decide⟩ S0 ≤
      uncDiag4 ⟨0, by decide⟩ S0 + uncOff4 ⟨0, by decide⟩ S0 ∧
    (∀ w : Fin 4, w ≠ ⟨0, by decide⟩ → cDiagTo4 w S0 + cOffTo4 w S0 ≤ 1) ∧
    (outDiag4 ⟨0, by decide⟩ S0 + outOff4 ⟨0, by decide⟩ S0 =
      uncDiag4 ⟨0, by decide⟩ S0 + uncOff4 ⟨0, by decide⟩ S0 →
      (outDiag4 ⟨0, by decide⟩ S0 = 0 ∧ outOff4 ⟨0, by decide⟩ S0 = 1 ∧
       uncDiag4 ⟨0, by decide⟩ S0 = 1 ∧ uncOff4 ⟨0, by decide⟩ S0 = 0 ∧
       ∃ w : Fin 4, w ≠ ⟨0, by decide⟩ ∧ cOffTo4 w S0 = 1 ∧
         isCov4 S0 (st3 w w ⟨0, by decide⟩ ⟨0, by decide⟩) = false) ∨
      (outDiag4 ⟨0, by decide⟩ S0 = 2 ∧ outOff4 ⟨0, by decide⟩ S0 = 0 ∧
       uncDiag4 ⟨0, by decide⟩ S0 = 1 ∧ uncOff4 ⟨0, by decide⟩ S0 = 1)) := by
  intro S0
  obtain ⟨cA, hcA, hA1⟩ := H43_Az_nonempty_0 hcov
  rcases H43_Bz_cover_0 hnd hcov with ⟨cB, hcB, hB0, hB1⟩ | ⟨hlen, _⟩
  · have hAB : cA ≠ cB := fun e => hB1 (by rw [← e, hA1])
    have hnd2 : [cA, cB].Nodup := nodup_two hAB
    have hex3 : ∃ c3 ∈ S0, c3 ≠ cA ∧ c3 ≠ cB := by
      apply Classical.byContradiction
      intro hno
      have hsub : ∀ x, x ∈ S0 → x ∈ [cA, cB] := fun x hx => by
        by_cases ha : x = cA
        · simp [ha]
        · by_cases hb : x = cB
          · simp [hb]
          · exact absurd ⟨x, hx, ha, hb⟩ hno
      have hle := nodup_length_le_of_subset S0 [cA, cB] (layerOf_nodup hnd _) hsub
      change S0.length = 3 at hk3
      simp only [List.length_cons, List.length_nil] at hle; omega
    obtain ⟨c3, hc3, h3A, h3B⟩ := hex3
    have hnd3 : [cA, cB, c3].Nodup := by
      simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false]
      exact ⟨fun h => by rcases h with rfl | rfl <;> contradiction, h3B.symm, not_false, List.nodup_nil⟩
    have hsub3 : ∀ x, x ∈ [cA, cB, c3] → x ∈ S0 := fun x hx => by
      rcases List.mem_cons.mp hx with rfl | hx
      · exact hcA
      · rcases List.mem_cons.mp hx with rfl | hx
        · exact hcB
        · rw [List.mem_singleton.mp hx]; exact hc3
    have heqS : ∀ x, x ∈ S0 ↔ x ∈ [cA, cB, c3] :=
      mem_iff_of_nodup_subset_eq_length (layerOf_nodup hnd _) hnd3 (Nat.le_of_eq hk3) hsub3
    have hS0z : ∀ c ∈ S0, c ⟨2, by decide⟩ = ⟨0, by decide⟩ := fun c hc => layerOf_mem_z _ hc
    have hB1lt : (cB ⟨1, by decide⟩).val < 4 := (cB ⟨1, by decide⟩).isLt
    have hB1ne0 : (cB ⟨1, by decide⟩).val ≠ 0 := fun e => hB1 (Fin.ext e)
    let ca : Fin 4 := cA ⟨0, by decide⟩
    let cb : Fin 3 := ⟨(cB ⟨1, by decide⟩).val - 1, by omega⟩
    let fx : Fin 4 := c3 ⟨0, by decide⟩
    let fy : Fin 4 := c3 ⟨1, by decide⟩
    let Ps : List (Nat × Nat) := [(ca.val, 0), (0, cb.val + 1), (fx.val, fy.val)]
    have heqP : ∀ p, p ∈ toPairs0 S0 ↔ p ∈ Ps := fun p => by
      simp only [toPairs0, List.mem_map, heqS, List.mem_cons, List.not_mem_nil, or_false, Ps]
      constructor
      · rintro ⟨c, hc_mem, rfl⟩
        rcases hc_mem with hc | hc | hc <;> rw [hc]
        · exact Or.inl (Prod.ext rfl (congrArg Fin.val hA1))
        · exact Or.inr (Or.inl (Prod.ext (congrArg Fin.val hB0) (by change (cB ⟨1, by decide⟩).val = (cB ⟨1, by decide⟩).val - 1 + 1; omega)))
        · exact Or.inr (Or.inr rfl)
      · rintro (rfl | rfl | rfl)
        · exact ⟨cA, Or.inl rfl, Prod.ext rfl (congrArg Fin.val hA1)⟩
        · exact ⟨cB, Or.inr (Or.inl rfl), Prod.ext (congrArg Fin.val hB0) (by change (cB ⟨1, by decide⟩).val = (cB ⟨1, by decide⟩).val - 1 + 1; omega)⟩
        · exact ⟨c3, Or.inr (Or.inr rfl), rfl⟩
    have hk := List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp
      fast_k3 ca (List.mem_finRange _)) cb (List.mem_finRange _)) fx (List.mem_finRange _)) fy (List.mem_finRange _)
    simp only [Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true', decide_eq_true_eq, beq_iff_eq,
      List.any_eq_true, List.mem_cons, List.not_mem_nil, or_false] at hk
    have hed : outDiag4 ⟨0, by decide⟩ S0 = outDiag0 Ps :=
      (outDiag4_0_eq hS0z).trans (outDiag0_congr heqP)
    have heo : outOff4 ⟨0, by decide⟩ S0 = outOff0 Ps :=
      (outOff4_0_eq hS0z).trans (outOff0_congr heqP)
    have hud : uncDiag4 ⟨0, by decide⟩ S0 = uncDiag0 Ps :=
      (uncDiag4_0_eq hS0z).trans (uncDiag0_congr heqP)
    have huo : uncOff4 ⟨0, by decide⟩ S0 = uncOff0 Ps :=
      (uncOff4_0_eq hS0z).trans (uncOff0_congr heqP)
    rw [hed, heo, hud, huo]
    rcases hk with ⟨⟨hle, hall_w⟩, hor⟩
    refine ⟨hle, ?_, ?_⟩
    · intro w hw0
      rw [cDiagTo4_0_eq hS0z hw0, cOffTo4_0_eq hS0z hw0, cDiagTo0_congr w.val heqP,
          cOffTo0_congr w.val heqP]
      have hw_mem : w.val ∈ [1, 2, 3] := by
        have := w.isLt; have hn : w.val ≠ 0 := fun e => hw0 (Fin.ext e)
        simp only [List.mem_cons, List.not_mem_nil, or_false]; omega
      exact of_decide_eq_true (List.all_eq_true.mp hall_w w.val hw_mem)
    · intro hsum
      have hor' : (outDiag0 Ps = 0 ∧ outOff0 Ps = 1 ∧ uncOff0 Ps = 0 ∧ uncDiag0 Ps = 1 ∧
          ∃ w ∈ [1, 2, 3], cOffTo0 w Ps = 1 ∧ cov0 Ps w w = false) ∨
          (outDiag0 Ps = 2 ∧ outOff0 Ps = 0 ∧ uncDiag0 Ps = 1 ∧ uncOff0 Ps = 1) := by
        rcases hor with hne | ⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, w, hw, hco, hcv⟩ | ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩⟩
        · have hb_t := beq_iff_eq.mpr hsum; rw [hb_t] at hne; cases hne
        · have hw_mem : w ∈ [1, 2, 3] := by
            simp only [List.mem_cons, List.not_mem_nil, or_false]; exact hw
          exact Or.inl ⟨h1, h2, h3, h4, w, hw_mem, hco, hcv⟩
        · exact Or.inr ⟨h1, h2, h3, h4⟩
      rcases hor' with ⟨h1, h2, h3, h4, wNat, hw_mem, hco, hcv⟩ | ⟨h1, h2, h3, h4⟩
      · left
        have hw_bounds : wNat ≠ 0 ∧ wNat < 4 := by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hw_mem; omega
        let w : Fin 4 := ⟨wNat, hw_bounds.2⟩
        have hw0 : w ≠ ⟨0, by decide⟩ := fun e => hw_bounds.1 (congrArg Fin.val e)
        have hcv_S : isCov4 S0 (st3 w w ⟨0, by decide⟩ ⟨0, by decide⟩) = false := by
          have := cov0_toPairs0 hS0z (rfl : st3 w w ⟨0, by decide⟩ ⟨0, by decide⟩ ⟨2, by decide⟩ = ⟨0, by decide⟩)
          rw [st3_at_0 (n := 3) (i := ⟨0, by decide⟩) rfl,
              st3_at_1 (n := 3) (i := ⟨1, by decide⟩) rfl, cov0_congr heqP] at this
          rw [← this]; exact hcv
        refine ⟨h1, h2, h4, h3, w, hw0, ?_, hcv_S⟩
        rw [cOffTo4_0_eq hS0z hw0, cOffTo0_congr w.val heqP]; exact hco
      · right; exact ⟨h1, h2, h3, h4⟩
  · omega

theorem outDiag0_eq_two_mul (P : List (Nat × Nat)) :
    outDiag0 P = 2 * (diagPairs0.filter (fun d => P.any (fun c => c.1 == d.1 && c.2 == d.2))).length := by
  unfold outDiag0 cDiagTo0 diagPairs0
  cases h1 : P.any (fun c => c.1 == 1 && c.2 == 1) <;>
  cases h2 : P.any (fun c => c.1 == 2 && c.2 == 2) <;>
  cases h3 : P.any (fun c => c.1 == 3 && c.2 == 3) <;>
  simp [h1, h2, h3] <;> decide

theorem outOff0_eq_length (P : List (Nat × Nat)) :
    outOff0 P = (offPairs0.filter (fun o => P.any (fun c => c.1 == o.1 && c.2 == o.2))).length := by
  unfold outOff0 cOffTo0 offPairs0
  cases h12 : P.any (fun c => c.1 == 1 && c.2 == 2) <;>
  cases h13 : P.any (fun c => c.1 == 1 && c.2 == 3) <;>
  cases h21 : P.any (fun c => c.1 == 2 && c.2 == 1) <;>
  cases h23 : P.any (fun c => c.1 == 2 && c.2 == 3) <;>
  cases h31 : P.any (fun c => c.1 == 3 && c.2 == 1) <;>
  cases h32 : P.any (fun c => c.1 == 3 && c.2 == 2) <;>
  simp [h12, h13, h21, h23, h31, h32] <;> decide

theorem nonZero_count_bounds_0 {S : List (State 4 3)} (_hnd : S.Nodup)
    (hS : ∀ c ∈ S, c ⟨2, by decide⟩ = ⟨0, by decide⟩) :
    let P := toPairs0 S
    let Pd := diagPairs0.filter (fun d => P.any (fun c => c.1 == d.1 && c.2 == d.2))
    let Po := offPairs0.filter (fun o => P.any (fun c => c.1 == o.1 && c.2 == o.2))
    let nz := S.filter (fun c => c ⟨0, by decide⟩ != ⟨0, by decide⟩ && c ⟨1, by decide⟩ != ⟨0, by decide⟩)
    Pd.length ≤ 3 ∧ Pd.length + Po.length ≤ nz.length ∧
    (∀ w ∈ [1, 2, 3], cDiagTo0 w P ≤ Pd.length) ∧
    (cOffTo0 1 P + cOffTo0 2 P + cOffTo0 3 P = Po.length) ∧
    (∀ w ∈ [1, 2, 3], cOffTo0 w P ≤ Po.length) := by
  intro P Pd Po nz
  have hPd3 : Pd.length ≤ 3 := by
    have h := nodup_length_le_of_subset Pd diagPairs0 (nodup_filter _ diagPairs0_nodup)
      (fun x hx => (List.mem_filter.mp hx).1)
    exact Nat.le_trans h (by decide)
  have hsub_both : ∀ v, v ∈ Pd.map mkSt0 ++ Po.map mkSt0 → v ∈ nz := by
    intro v hv
    rcases List.mem_append.mp hv with h | h
    · obtain ⟨p, hp, rfl⟩ := List.mem_map.mp h
      obtain ⟨hp_d, hp_any⟩ := List.mem_filter.mp hp
      obtain ⟨cp, hcp, hceq⟩ := List.any_eq_true.mp hp_any
      obtain ⟨c, hcS, rfl⟩ := List.mem_map.mp hcp
      have hplt : p.1 < 4 ∧ p.2 < 4 ∧ p.1 = p.2 ∧ p.1 ≠ 0 := by
        simp only [diagPairs0, List.mem_cons, List.not_mem_nil, or_false] at hp_d
        rcases hp_d with rfl | rfl | rfl <;> omega
      have hc0 : (c ⟨0, by decide⟩).val = p.1 := Nat.beq_eq.mp ((Bool.and_eq_true _ _).mp hceq).1
      have hc1 : (c ⟨1, by decide⟩).val = p.2 := Nat.beq_eq.mp ((Bool.and_eq_true _ _).mp hceq).2
      have hmk : mkSt0 p = c := mkStW_ext ⟨0, by decide⟩ hplt.1 hplt.2.1 hc0 hc1 (hS c hcS)
      rw [hmk]
      refine List.mem_filter.mpr ⟨hcS, (Bool.and_eq_true _ _).mpr ⟨
        bne_iff_ne.mpr (fun e => hplt.2.2.2 (by rw [← hc0]; exact congrArg Fin.val e)),
        bne_iff_ne.mpr (fun e => hplt.2.2.2 (by rw [hplt.2.2.1, ← hc1]; exact congrArg Fin.val e))⟩⟩
    · obtain ⟨p, hp, rfl⟩ := List.mem_map.mp h
      obtain ⟨hp_o, hp_any⟩ := List.mem_filter.mp hp
      obtain ⟨cp, hcp, hceq⟩ := List.any_eq_true.mp hp_any
      obtain ⟨c, hcS, rfl⟩ := List.mem_map.mp hcp
      have hplt : p.1 < 4 ∧ p.2 < 4 ∧ p.1 ≠ 0 ∧ p.2 ≠ 0 := by
        simp only [offPairs0, List.mem_cons, List.not_mem_nil, or_false] at hp_o
        rcases hp_o with rfl | rfl | rfl | rfl | rfl | rfl <;> omega
      have hc0 : (c ⟨0, by decide⟩).val = p.1 := Nat.beq_eq.mp ((Bool.and_eq_true _ _).mp hceq).1
      have hc1 : (c ⟨1, by decide⟩).val = p.2 := Nat.beq_eq.mp ((Bool.and_eq_true _ _).mp hceq).2
      have hmk : mkSt0 p = c := mkStW_ext ⟨0, by decide⟩ hplt.1 hplt.2.1 hc0 hc1 (hS c hcS)
      rw [hmk]
      refine List.mem_filter.mpr ⟨hcS, (Bool.and_eq_true _ _).mpr ⟨
        bne_iff_ne.mpr (fun e => hplt.2.2.1 (by rw [← hc0]; exact congrArg Fin.val e)),
        bne_iff_ne.mpr (fun e => hplt.2.2.2 (by rw [← hc1]; exact congrArg Fin.val e))⟩⟩
  have hd_lt : ∀ p ∈ Pd, p.1 < 4 ∧ p.2 < 4 ∧ p.1 = p.2 := fun p hp => by
    have := (List.mem_filter.mp hp).1
    simp only [diagPairs0, List.mem_cons, List.not_mem_nil, or_false] at this
    rcases this with rfl | rfl | rfl <;> omega
  have ho_lt : ∀ p ∈ Po, p.1 < 4 ∧ p.2 < 4 ∧ p.1 ≠ p.2 := fun p hp => by
    have := (List.mem_filter.mp hp).1
    simp only [offPairs0, List.mem_cons, List.not_mem_nil, or_false] at this
    rcases this with rfl | rfl | rfl | rfl | rfl | rfl <;> omega
  have hnd_d : (Pd.map mkSt0).Nodup := nodup_map_inj_mem (nodup_filter _ diagPairs0_nodup) mkSt0
    (fun x hx y hy h => mkStW_inj ⟨0, by decide⟩ (hd_lt x hx).1 (hd_lt x hx).2.1
      (hd_lt y hy).1 (hd_lt y hy).2.1 h)
  have hnd_o : (Po.map mkSt0).Nodup := nodup_map_inj_mem (nodup_filter _ offPairs0_nodup) mkSt0
    (fun x hx y hy h => mkStW_inj ⟨0, by decide⟩ (ho_lt x hx).1 (ho_lt x hx).2.1
      (ho_lt y hy).1 (ho_lt y hy).2.1 h)
  have hdisj : ∀ v ∈ Pd.map mkSt0, v ∉ Po.map mkSt0 := by
    intro v hvd hvo
    obtain ⟨p, hp, rfl⟩ := List.mem_map.mp hvd
    obtain ⟨q, hq, hqp⟩ := List.mem_map.mp hvo
    have heq := mkStW_inj ⟨0, by decide⟩ (ho_lt q hq).1 (ho_lt q hq).2.1
      (hd_lt p hp).1 (hd_lt p hp).2.1 hqp
    exact (ho_lt q hq).2.2 (by rw [heq]; exact (hd_lt p hp).2.2)
  have hnd_both : (Pd.map mkSt0 ++ Po.map mkSt0).Nodup := by
    rw [List.nodup_append]
    exact ⟨hnd_d, hnd_o, fun v h1 w h2 hvw => hdisj v h1 (by rwa [hvw])⟩
  have hlen_nz : Pd.length + Po.length ≤ nz.length := by
    have hle := nodup_length_le_of_subset (Pd.map mkSt0 ++ Po.map mkSt0) nz hnd_both hsub_both
    simpa [List.length_append, List.length_map] using hle
  have hcd_le : ∀ w ∈ [1, 2, 3], cDiagTo0 w P ≤ Pd.length := fun w _ =>
    nodup_length_le_of_subset _ _ (nodup_filter _ diagPairs0_nodup) (fun d hd => by
      obtain ⟨hd1, hc⟩ := List.mem_filter.mp hd
      exact List.mem_filter.mpr ⟨hd1, ((Bool.and_eq_true _ _).mp hc).2⟩)
  have hsum_off : cOffTo0 1 P + cOffTo0 2 P + cOffTo0 3 P = Po.length := by
    rw [← outOff0_eq_length P]; rfl
  have hco_le : ∀ w ∈ [1, 2, 3], cOffTo0 w P ≤ Po.length := fun w _ =>
    nodup_length_le_of_subset _ _ (nodup_filter _ offPairs0_nodup) (fun o ho => by
      obtain ⟨ho1, hc⟩ := List.mem_filter.mp ho
      exact List.mem_filter.mpr ⟨ho1, ((Bool.and_eq_true _ _).mp hc).2⟩)
  exact ⟨hPd3, hlen_nz, hcd_le, hsum_off, hco_le⟩

theorem nz_length_le_sub1 {S : List (State 4 3)} (hnd : S.Nodup)
    (hcA : ∃ cA ∈ S, cA ⟨1, by decide⟩ = ⟨0, by decide⟩) :
    (S.filter (fun c => c ⟨0, by decide⟩ != ⟨0, by decide⟩ && c ⟨1, by decide⟩ != ⟨0, by decide⟩)).length + 1 ≤ S.length := by
  obtain ⟨cA, hcA_mem, hA1⟩ := hcA
  let nz := S.filter (fun c => c ⟨0, by decide⟩ != ⟨0, by decide⟩ && c ⟨1, by decide⟩ != ⟨0, by decide⟩)
  have hcA_not : cA ∉ nz := fun h => by
    have hcond := (List.mem_filter.mp h).2
    have h1 := bne_iff_ne.mp ((Bool.and_eq_true _ _).mp hcond).2
    exact h1 hA1
  have hle := nodup_length_le_of_subset (cA :: nz) S
    (List.nodup_cons.mpr ⟨hcA_not, nodup_filter _ hnd⟩)
    (fun x hx => by
      rcases List.mem_cons.mp hx with rfl | hx
      · exact hcA_mem
      · exact (List.mem_filter.mp hx).1)
  simp only [List.length_cons] at hle; omega

theorem nz_length_le_sub2 {S : List (State 4 3)} (hnd : S.Nodup)
    (hcA : ∃ cA ∈ S, cA ⟨1, by decide⟩ = ⟨0, by decide⟩)
    (hcB : ∃ cB ∈ S, cB ⟨0, by decide⟩ = ⟨0, by decide⟩ ∧ cB ⟨1, by decide⟩ ≠ ⟨0, by decide⟩) :
    (S.filter (fun c => c ⟨0, by decide⟩ != ⟨0, by decide⟩ && c ⟨1, by decide⟩ != ⟨0, by decide⟩)).length + 2 ≤ S.length := by
  obtain ⟨cA, hcA_mem, hA1⟩ := hcA
  obtain ⟨cB, hcB_mem, hB0, hB1⟩ := hcB
  have hAB : cA ≠ cB := fun e => hB1 (by rw [← e, hA1])
  let nz := S.filter (fun c => c ⟨0, by decide⟩ != ⟨0, by decide⟩ && c ⟨1, by decide⟩ != ⟨0, by decide⟩)
  have hcA_not : cA ∉ nz := fun h =>
    bne_iff_ne.mp ((Bool.and_eq_true _ _).mp (List.mem_filter.mp h).2).2 hA1
  have hcB_not : cB ∉ nz := fun h =>
    bne_iff_ne.mp ((Bool.and_eq_true _ _).mp (List.mem_filter.mp h).2).1 hB0
  have hnd' : (cA :: cB :: nz).Nodup :=
    List.nodup_cons.mpr ⟨fun h => (List.mem_cons.mp h).elim hAB hcA_not,
      List.nodup_cons.mpr ⟨hcB_not, nodup_filter _ hnd⟩⟩
  have hle := nodup_length_le_of_subset (cA :: cB :: nz) S hnd' (fun x hx => by
    rcases List.mem_cons.mp hx with rfl | hx
    · exact hcA_mem
    · rcases List.mem_cons.mp hx with rfl | hx
      · exact hcB_mem
      · exact (List.mem_filter.mp hx).1)
  simp only [List.length_cons] at hle; omega

theorem H43_layer0_ge5_bound {L : List (State 4 3)} (hnd : L.Nodup)
    (hcov : ∀ v : State 4 3, ∃ c ∈ L, closedNb43b c v = true) :
    let S0 := layerOf L ⟨0, by decide⟩
    outDiag4 ⟨0, by decide⟩ S0 + outOff4 ⟨0, by decide⟩ S0 ≤ S0.length + 2 := by
  intro S0
  have hS0z : ∀ c ∈ S0, c ⟨2, by decide⟩ = ⟨0, by decide⟩ := fun c hc => layerOf_mem_z _ hc
  have ⟨hPd3, hlen_nz, _⟩ := nonZero_count_bounds_0 (S := S0) (layerOf_nodup hnd _) hS0z
  have hsub1 := nz_length_le_sub1 (layerOf_nodup hnd _) (H43_Az_nonempty_0 hcov)
  change (S0.filter (fun c => c ⟨0, by decide⟩ != ⟨0, by decide⟩ && c ⟨1, by decide⟩ != ⟨0, by decide⟩)).length + 1 ≤ S0.length at hsub1
  rw [outDiag4_0_eq hS0z, outOff4_0_eq hS0z, outDiag0_eq_two_mul, outOff0_eq_length]
  omega

theorem H43_layer0_k4_props {L : List (State 4 3)} (hnd : L.Nodup)
    (hcov : ∀ v : State 4 3, ∃ c ∈ L, closedNb43b c v = true)
    (hk4 : (layerOf L ⟨0, by decide⟩).length = 4) :
    let S0 := layerOf L ⟨0, by decide⟩
    outDiag4 ⟨0, by decide⟩ S0 + outOff4 ⟨0, by decide⟩ S0 ≤
      6 + uncDiag4 ⟨0, by decide⟩ S0 + uncOff4 ⟨0, by decide⟩ S0 ∧
    (∀ w : Fin 4, w ≠ ⟨0, by decide⟩ → cDiagTo4 w S0 + cOffTo4 w S0 ≤ 2) ∧
    (∀ w1 w2 : Fin 4, w1 ≠ ⟨0, by decide⟩ → w2 ≠ ⟨0, by decide⟩ → w1 ≠ w2 →
      (cDiagTo4 w1 S0 + cOffTo4 w1 S0) + (cDiagTo4 w2 S0 + cOffTo4 w2 S0) ≤ 4 ∧
      ((cDiagTo4 w1 S0 + cOffTo4 w1 S0) + (cDiagTo4 w2 S0 + cOffTo4 w2 S0) = 4 →
        cOffTo4 w1 S0 ≤ 1 ∧ cOffTo4 w2 S0 ≤ 1)) ∧
    (∀ w : Fin 4, w ≠ ⟨0, by decide⟩ → cOffTo4 w S0 = 2 →
      cDiagTo4 w S0 = 0 ∧
      outDiag4 ⟨0, by decide⟩ S0 + outOff4 ⟨0, by decide⟩ S0 ≤
        4 + uncDiag4 ⟨0, by decide⟩ S0 + uncOff4 ⟨0, by decide⟩ S0 ∧
      (outDiag4 ⟨0, by decide⟩ S0 + outOff4 ⟨0, by decide⟩ S0 =
        4 + uncDiag4 ⟨0, by decide⟩ S0 + uncOff4 ⟨0, by decide⟩ S0 →
        outOff4 ⟨0, by decide⟩ S0 = 2)) := by
  intro S0
  have hS0z : ∀ c ∈ S0, c ⟨2, by decide⟩ = ⟨0, by decide⟩ := fun c hc => layerOf_mem_z _ hc
  rcases H43_Bz_cover_0 hnd hcov with hB | ⟨_, c1, c2, c3, hc1, hc2, hc3, h1_1, h1_0, h2_1, h2_0, h3_1, h3_0⟩
  · have ⟨hPd3, hlen_nz, hcd_le, hsum_off, hco_le⟩ :=
      nonZero_count_bounds_0 (S := S0) (layerOf_nodup hnd _) hS0z
    have hsub2 := nz_length_le_sub2 (layerOf_nodup hnd _) (H43_Az_nonempty_0 hcov) hB
    change (S0.filter (fun c => c ⟨0, by decide⟩ != ⟨0, by decide⟩ && c ⟨1, by decide⟩ != ⟨0, by decide⟩)).length + 2 ≤ S0.length at hsub2
    change S0.length = 4 at hk4
    have hdo_le : (diagPairs0.filter (fun d => (toPairs0 S0).any (fun c => c.1 == d.1 && c.2 == d.2))).length +
        (offPairs0.filter (fun o => (toPairs0 S0).any (fun c => c.1 == o.1 && c.2 == o.2))).length ≤ 2 := by
      omega
    have hed := outDiag4_0_eq hS0z; have heo := outOff4_0_eq hS0z
    have hod_eq := outDiag0_eq_two_mul (toPairs0 S0)
    have hoo_eq := outOff0_eq_length (toPairs0 S0)
    change outDiag4 ⟨0, by decide⟩ S0 = outDiag0 (toPairs0 S0) at hed
    change outOff4 ⟨0, by decide⟩ S0 = outOff0 (toPairs0 S0) at heo
    refine ⟨by omega, ?_, ?_, ?_⟩
    · intro w hw0
      rw [cDiagTo4_0_eq hS0z hw0, cOffTo4_0_eq hS0z hw0]
      have hw_mem : w.val ∈ [1, 2, 3] := by
        have := w.isLt; have hn : w.val ≠ 0 := fun e => hw0 (Fin.ext e)
        simp only [List.mem_cons, List.not_mem_nil, or_false]; omega
      have h1 : cDiagTo0 w.val (toPairs0 S0) ≤ (diagPairs0.filter (fun d => (toPairs0 S0).any (fun c => c.1 == d.1 && c.2 == d.2))).length := hcd_le w.val hw_mem
      have h2 : cOffTo0 w.val (toPairs0 S0) ≤ (offPairs0.filter (fun o => (toPairs0 S0).any (fun c => c.1 == o.1 && c.2 == o.2))).length := hco_le w.val hw_mem
      omega
    · intro w1 w2 hw10 hw20 hw12
      rw [cDiagTo4_0_eq hS0z hw10, cOffTo4_0_eq hS0z hw10,
          cDiagTo4_0_eq hS0z hw20, cOffTo4_0_eq hS0z hw20]
      have hw1_mem : w1.val ∈ [1, 2, 3] := by
        have := w1.isLt; have hn : w1.val ≠ 0 := fun e => hw10 (Fin.ext e)
        simp only [List.mem_cons, List.not_mem_nil, or_false]; omega
      have hw2_mem : w2.val ∈ [1, 2, 3] := by
        have := w2.isLt; have hn : w2.val ≠ 0 := fun e => hw20 (Fin.ext e)
        simp only [List.mem_cons, List.not_mem_nil, or_false]; omega
      have h12v : w1.val ≠ w2.val := fun e => hw12 (Fin.ext e)
      have hco_sum : cOffTo0 w1.val (toPairs0 S0) + cOffTo0 w2.val (toPairs0 S0) ≤
          (offPairs0.filter (fun o => (toPairs0 S0).any (fun c => c.1 == o.1 && c.2 == o.2))).length := by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hw1_mem hw2_mem
        rcases hw1_mem with h1 | h1 | h1 <;> rcases hw2_mem with h2 | h2 | h2 <;>
          first | exact absurd (h1.trans h2.symm) h12v | (rw [h1, h2]; change cOffTo0 _ (toPairs0 S0) + cOffTo0 _ (toPairs0 S0) ≤ _; omega)
      have hd1 : cDiagTo0 w1.val (toPairs0 S0) ≤ (diagPairs0.filter (fun d => (toPairs0 S0).any (fun c => c.1 == d.1 && c.2 == d.2))).length := hcd_le w1.val hw1_mem
      have hd2 : cDiagTo0 w2.val (toPairs0 S0) ≤ (diagPairs0.filter (fun d => (toPairs0 S0).any (fun c => c.1 == d.1 && c.2 == d.2))).length := hcd_le w2.val hw2_mem
      exact ⟨by omega, fun heq4 => ⟨by omega, by omega⟩⟩
    · intro w hw0 hc2
      rw [cOffTo4_0_eq hS0z hw0] at hc2
      rw [cDiagTo4_0_eq hS0z hw0, hed, heo]
      have hw_mem : w.val ∈ [1, 2, 3] := by
        have := w.isLt; have hn : w.val ≠ 0 := fun e => hw0 (Fin.ext e)
        simp only [List.mem_cons, List.not_mem_nil, or_false]; omega
      have hd_le : cDiagTo0 w.val (toPairs0 S0) ≤ (diagPairs0.filter (fun d => (toPairs0 S0).any (fun c => c.1 == d.1 && c.2 == d.2))).length := hcd_le w.val hw_mem
      have ho_le : cOffTo0 w.val (toPairs0 S0) ≤ (offPairs0.filter (fun o => (toPairs0 S0).any (fun c => c.1 == o.1 && c.2 == o.2))).length := hco_le w.val hw_mem
      change cOffTo0 w.val (toPairs0 S0) = 2 at hc2
      refine ⟨by omega, by omega, fun heq => by omega⟩
  · obtain ⟨cA, hcA, hA1⟩ := H43_Az_nonempty_0 hcov
    have hnd4 : [cA, c1, c2, c3].Nodup :=
      nodup_four
        (fun e => by have := congrArg (fun u : State 4 3 => u ⟨1, by decide⟩) e; rw [hA1, h1_1] at this; exact absurd this (by decide))
        (fun e => by have := congrArg (fun u : State 4 3 => u ⟨1, by decide⟩) e; rw [hA1, h2_1] at this; exact absurd this (by decide))
        (fun e => by have := congrArg (fun u : State 4 3 => u ⟨1, by decide⟩) e; rw [hA1, h3_1] at this; exact absurd this (by decide))
        (fun e => by have := congrArg (fun u : State 4 3 => u ⟨1, by decide⟩) e; rw [h1_1, h2_1] at this; exact absurd this (by decide))
        (fun e => by have := congrArg (fun u : State 4 3 => u ⟨1, by decide⟩) e; rw [h1_1, h3_1] at this; exact absurd this (by decide))
        (fun e => by have := congrArg (fun u : State 4 3 => u ⟨1, by decide⟩) e; rw [h2_1, h3_1] at this; exact absurd this (by decide))
    have hsub4 : ∀ x, x ∈ [cA, c1, c2, c3] → x ∈ S0 := fun x hx => by
      rcases List.mem_cons.mp hx with rfl | hx
      · exact hcA
      · rcases List.mem_cons.mp hx with rfl | hx
        · exact hc1
        · rcases List.mem_cons.mp hx with rfl | hx
          · exact hc2
          · rw [List.mem_singleton.mp hx]; exact hc3
    have heqS : ∀ x, x ∈ S0 ↔ x ∈ [cA, c1, c2, c3] :=
      mem_iff_of_nodup_subset_eq_length (layerOf_nodup hnd _) hnd4 (Nat.le_of_eq hk4) hsub4
    have h1lt := (c1 ⟨0, by decide⟩).isLt; have h1n : (c1 ⟨0, by decide⟩).val ≠ 0 := fun e => h1_0 (Fin.ext e)
    have h2lt := (c2 ⟨0, by decide⟩).isLt; have h2n : (c2 ⟨0, by decide⟩).val ≠ 0 := fun e => h2_0 (Fin.ext e)
    have h3lt := (c3 ⟨0, by decide⟩).isLt; have h3n : (c3 ⟨0, by decide⟩).val ≠ 0 := fun e => h3_0 (Fin.ext e)
    let ca : Fin 4 := cA ⟨0, by decide⟩
    let u1 : Fin 3 := ⟨(c1 ⟨0, by decide⟩).val - 1, by omega⟩
    let u2 : Fin 3 := ⟨(c2 ⟨0, by decide⟩).val - 1, by omega⟩
    let u3 : Fin 3 := ⟨(c3 ⟨0, by decide⟩).val - 1, by omega⟩
    let Ps : List (Nat × Nat) := [(ca.val, 0), (u1.val + 1, 1), (u2.val + 1, 2), (u3.val + 1, 3)]
    have heqP : ∀ p, p ∈ toPairs0 S0 ↔ p ∈ Ps := fun p => by
      simp only [toPairs0, List.mem_map, heqS, List.mem_cons, List.not_mem_nil, or_false, Ps]
      constructor
      · rintro ⟨c, hc_mem, rfl⟩
        rcases hc_mem with hc | hc | hc | hc <;> rw [hc]
        · exact Or.inl (Prod.ext rfl (congrArg Fin.val hA1))
        · exact Or.inr (Or.inl (Prod.ext (by change (c1 ⟨0, by decide⟩).val = (c1 ⟨0, by decide⟩).val - 1 + 1; omega) (congrArg Fin.val h1_1)))
        · exact Or.inr (Or.inr (Or.inl (Prod.ext (by change (c2 ⟨0, by decide⟩).val = (c2 ⟨0, by decide⟩).val - 1 + 1; omega) (congrArg Fin.val h2_1))))
        · exact Or.inr (Or.inr (Or.inr (Prod.ext (by change (c3 ⟨0, by decide⟩).val = (c3 ⟨0, by decide⟩).val - 1 + 1; omega) (congrArg Fin.val h3_1))))
      · rintro (rfl | rfl | rfl | rfl)
        · exact ⟨cA, Or.inl rfl, Prod.ext rfl (congrArg Fin.val hA1)⟩
        · exact ⟨c1, Or.inr (Or.inl rfl), Prod.ext (by change (c1 ⟨0, by decide⟩).val = (c1 ⟨0, by decide⟩).val - 1 + 1; omega) (congrArg Fin.val h1_1)⟩
        · exact ⟨c2, Or.inr (Or.inr (Or.inl rfl)), Prod.ext (by change (c2 ⟨0, by decide⟩).val = (c2 ⟨0, by decide⟩).val - 1 + 1; omega) (congrArg Fin.val h2_1)⟩
        · exact ⟨c3, Or.inr (Or.inr (Or.inr rfl)), Prod.ext (by change (c3 ⟨0, by decide⟩).val = (c3 ⟨0, by decide⟩).val - 1 + 1; omega) (congrArg Fin.val h3_1)⟩
    have hk := List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp
      fast_k4_noB ca (List.mem_finRange _)) u1 (List.mem_finRange _)) u2 (List.mem_finRange _)) u3 (List.mem_finRange _)
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hk
    rcases hk with ⟨⟨hle6, hall_w⟩, hall_pair⟩
    have hed : outDiag4 ⟨0, by decide⟩ S0 = outDiag0 Ps :=
      (outDiag4_0_eq hS0z).trans (outDiag0_congr heqP)
    have heo : outOff4 ⟨0, by decide⟩ S0 = outOff0 Ps :=
      (outOff4_0_eq hS0z).trans (outOff0_congr heqP)
    have hud : uncDiag4 ⟨0, by decide⟩ S0 = uncDiag0 Ps :=
      (uncDiag4_0_eq hS0z).trans (uncDiag0_congr heqP)
    have huo : uncOff4 ⟨0, by decide⟩ S0 = uncOff0 Ps :=
      (uncOff4_0_eq hS0z).trans (uncOff0_congr heqP)
    rw [hed, heo, hud, huo]
    refine ⟨hle6, ?_, ?_, ?_⟩
    · intro w hw0
      rw [cDiagTo4_0_eq hS0z hw0, cOffTo4_0_eq hS0z hw0, cDiagTo0_congr w.val heqP,
          cOffTo0_congr w.val heqP]
      have hw_mem : w.val ∈ [1, 2, 3] := by
        have := w.isLt; have hn : w.val ≠ 0 := fun e => hw0 (Fin.ext e)
        simp only [List.mem_cons, List.not_mem_nil, or_false]; omega
      have hw := List.all_eq_true.mp hall_w w.val hw_mem
      simp only [Bool.and_eq_true, decide_eq_true_eq] at hw
      exact hw.1
    · intro w1 w2 hw10 hw20 hw12
      rw [cDiagTo4_0_eq hS0z hw10, cOffTo4_0_eq hS0z hw10,
          cDiagTo4_0_eq hS0z hw20, cOffTo4_0_eq hS0z hw20,
          cDiagTo0_congr w1.val heqP, cOffTo0_congr w1.val heqP,
          cDiagTo0_congr w2.val heqP, cOffTo0_congr w2.val heqP]
      have hw1_mem : w1.val ∈ [1, 2, 3] := by
        have := w1.isLt; have hn : w1.val ≠ 0 := fun e => hw10 (Fin.ext e)
        simp only [List.mem_cons, List.not_mem_nil, or_false]; omega
      have hw2_mem : w2.val ∈ [1, 2, 3] := by
        have := w2.isLt; have hn : w2.val ≠ 0 := fun e => hw20 (Fin.ext e)
        simp only [List.mem_cons, List.not_mem_nil, or_false]; omega
      have hp := List.all_eq_true.mp (List.all_eq_true.mp hall_pair w1.val hw1_mem) w2.val hw2_mem
      have hne_b : (w1.val != w2.val) = true := bne_iff_ne.mpr (fun e => hw12 (Fin.ext e))
      rw [hne_b] at hp
      simp only [Bool.not_true, Bool.false_or, Bool.and_eq_true, Bool.or_eq_true,
        Bool.not_eq_true', decide_eq_true_eq] at hp
      refine ⟨hp.1, fun hsum => ?_⟩
      rcases hp.2 with hneq | ⟨ha, hb⟩
      · have hb_t := beq_iff_eq.mpr hsum; rw [hb_t] at hneq; cases hneq
      · exact ⟨ha, hb⟩
    · intro w hw0 hc2
      rw [cOffTo4_0_eq hS0z hw0, cOffTo0_congr w.val heqP] at hc2
      rw [cDiagTo4_0_eq hS0z hw0, cDiagTo0_congr w.val heqP]
      have hw_mem : w.val ∈ [1, 2, 3] := by
        have := w.isLt; have hn : w.val ≠ 0 := fun e => hw0 (Fin.ext e)
        simp only [List.mem_cons, List.not_mem_nil, or_false]; omega
      have hw := List.all_eq_true.mp hall_w w.val hw_mem
      simp only [Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
        beq_iff_eq, decide_eq_true_eq] at hw
      rcases hw.2 with hneq | ⟨⟨hcd0, hle4⟩, heq4⟩
      · rw [hc2] at hneq; cases hneq
      · refine ⟨hcd0, by omega, fun heq => ?_⟩
        rcases heq4 with hne | hoo2
        · have hb_t := beq_iff_eq.mpr heq; rw [hb_t] at hne; cases hne
        · exact hoo2

theorem closedNb43b_ne_layer {c v : State 4 3} (hne : c ⟨2, by decide⟩ ≠ v ⟨2, by decide⟩)
    (hc : closedNb43b c v = true) :
    c ⟨0, by decide⟩ = v ⟨0, by decide⟩ ∧ c ⟨1, by decide⟩ = v ⟨1, by decide⟩ ∧
    v ⟨0, by decide⟩ ≠ c ⟨2, by decide⟩ ∧ v ⟨1, by decide⟩ ≠ c ⟨2, by decide⟩ := by
  simp only [closedNb43b, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, bne_iff_ne] at hc
  rcases hc with (((⟨⟨_, _⟩, h2⟩ | ⟨⟨_, _⟩, h2⟩) | ⟨⟨⟨⟨_, _⟩, h2⟩, _⟩, _⟩) |
      ⟨⟨⟨⟨⟨⟨_, h0⟩, h1⟩, hc02⟩, hc12⟩, _⟩, _⟩)
  · exact absurd h2 hne
  · exact absurd h2 hne
  · exact absurd h2 hne
  · refine ⟨h0, h1, ?_, ?_⟩
    · rw [← h0]; exact hc02
    · rw [← h1]; exact hc12

theorem H43_diag_at_eq_zero_0 {S0 : List (State 4 3)}
    (hS0z : ∀ c ∈ S0, c ⟨2, by decide⟩ = ⟨0, by decide⟩)
    (hod : outDiag4 ⟨0, by decide⟩ S0 ≤ 2)
    {x : Fin 4} (hx : x ≠ ⟨0, by decide⟩)
    (hmem : st3 x x ⟨0, by decide⟩ ⟨0, by decide⟩ ∈ S0) :
    cDiagTo4 x S0 = 0 := by
  let P := toPairs0 S0
  let Pd := diagPairs0.filter (fun d => P.any (fun c => c.1 == d.1 && c.2 == d.2))
  have hod' : 2 * Pd.length ≤ 2 := by
    rw [outDiag4_0_eq hS0z, outDiag0_eq_two_mul] at hod; exact hod
  have hx_mem : (x.val, x.val) ∈ Pd := by
    have hx_d : (x.val, x.val) ∈ diagPairs0 := by
      have hxlt := x.isLt; have hxn : x.val ≠ 0 := fun e => hx (Fin.ext e)
      have h123 : x.val = 1 ∨ x.val = 2 ∨ x.val = 3 := by omega
      rcases h123 with h | h | h <;> simp [diagPairs0, h]
    refine List.mem_filter.mpr ⟨hx_d, List.any_eq_true.mpr ⟨(x.val, x.val),
      List.mem_map.mpr ⟨st3 (n := 3) x x ⟨0, by decide⟩ ⟨0, by decide⟩, hmem, by
        rw [st3_at_0 (n := 3) (i := ⟨0, by decide⟩) rfl,
            st3_at_1 (n := 3) (i := ⟨1, by decide⟩) rfl]⟩, by simp⟩⟩
  rw [cDiagTo4_0_eq hS0z hx]
  apply Classical.byContradiction
  intro hnz
  unfold cDiagTo0 at hnz
  match hflt : diagPairs0.filter (fun d => d.1 != x.val && P.any (fun c => c.1 == d.1 && c.2 == d.2)) with
  | [] => rw [hflt] at hnz; exact hnz rfl
  | d :: _ =>
      have hd_mem : d ∈ diagPairs0.filter (fun d => d.1 != x.val && P.any (fun c => c.1 == d.1 && c.2 == d.2)) := by
        rw [hflt]; exact List.mem_cons_self ..
      obtain ⟨hd_dp, hd_cond⟩ := List.mem_filter.mp hd_mem
      obtain ⟨hd_ne, hd_any⟩ := (Bool.and_eq_true _ _).mp hd_cond
      have hd_pd : d ∈ Pd := List.mem_filter.mpr ⟨hd_dp, hd_any⟩
      have hd_neq : d ≠ (x.val, x.val) := fun e => by
        have h1 := bne_iff_ne.mp hd_ne
        rw [e] at h1; exact h1 rfl
      have hnd2 : [d, (x.val, x.val)].Nodup := nodup_two hd_neq
      have hle := nodup_length_le_of_subset [d, (x.val, x.val)] Pd hnd2 (fun y hy => by
        rcases List.mem_cons.mp hy with rfl | hy
        · exact hd_pd
        · rw [List.mem_singleton.mp hy]; exact hx_mem)
      simp only [List.length_cons, List.length_nil] at hle; omega

theorem H43_cov_swap (a b : Fin 4) {L : List (State 4 3)}
    (hcov : ∀ v : State 4 3, ∃ c ∈ L, closedNb43b c v = true) :
    ∀ v : State 4 3, ∃ c ∈ L.map (mapPeg (swapPeg a b)), closedNb43b c v = true := by
  intro v
  obtain ⟨c, hcL, hcv⟩ := hcov (mapPeg (swapPeg a b) v)
  refine ⟨mapPeg (swapPeg a b) c, List.mem_map.mpr ⟨c, hcL, rfl⟩, ?_⟩
  rw [← mapPeg_swap_invol a b v]
  exact Eq.mpr (congrArg (· = true) (closedNb43b_mapPeg_swap a b c (mapPeg (swapPeg a b) v))) hcv

theorem H43_diag_at_eq_zero {z : Fin 4} {S : List (State 4 3)}
    (hSz : ∀ c ∈ S, c ⟨2, by decide⟩ = z)
    (hod : outDiag4 z S ≤ 2) {x : Fin 4} (hx : x ≠ z)
    (hmem : st3 x x z z ∈ S) : cDiagTo4 x S = 0 := by
  let sw := swapPeg ⟨0, by decide⟩ z
  have h0 : sw z = ⟨0, by decide⟩ := swapPeg_b _ _
  have hS0 : ∀ c ∈ S.map (mapPeg sw), c ⟨2, by decide⟩ = ⟨0, by decide⟩ := by
    intro c hc
    obtain ⟨c0, hc0, rfl⟩ := List.mem_map.mp hc
    show sw (c0 ⟨2, by decide⟩) = ⟨0, by decide⟩
    rw [hSz c0 hc0, h0]
  have hod0 : outDiag4 ⟨0, by decide⟩ (S.map (mapPeg sw)) ≤ 2 := by
    rw [← h0, outDiag4_swap]; exact hod
  have hsx : sw x ≠ ⟨0, by decide⟩ := fun e => hx (swapPeg_inj ⟨0, by decide⟩ z (e.trans h0.symm))
  have hmem0 : st3 (n := 3) (sw x) (sw x) ⟨0, by decide⟩ ⟨0, by decide⟩ ∈ S.map (mapPeg sw) := by
    refine List.mem_map.mpr ⟨st3 (n := 3) x x z z, hmem, ?_⟩
    exact @st3_ext 4 3 (by decide) (mapPeg sw (st3 (n := 3) x x z z)) (sw x) (sw x) ⟨0, by decide⟩ ⟨0, by decide⟩
      (by change sw (st3 (n := 3) x x z z ⟨0, by decide⟩) = sw x
          rw [st3_at_0 (n := 3) (i := ⟨0, by decide⟩) rfl])
      (by change sw (st3 (n := 3) x x z z ⟨1, by decide⟩) = sw x
          rw [st3_at_1 (n := 3) (i := ⟨1, by decide⟩) rfl])
      (by change sw (st3 (n := 3) x x z z ⟨2, by decide⟩) = ⟨0, by decide⟩
          rw [st3_at_2 (n := 3) (i := ⟨2, by decide⟩) rfl, h0])
      (fun i hi => absurd i.isLt (by omega))
  have hzero := H43_diag_at_eq_zero_0 hS0 hod0 hsx hmem0
  have heq : cDiagTo4 x S = cDiagTo4 (sw x) (S.map (mapPeg sw)) :=
    (cDiagTo4_swap ⟨0, by decide⟩ z x S).symm
  rw [heq]; exact hzero

theorem H43_layer_ge_two {L : List (State 4 3)} (hnd : L.Nodup)
    (hcov : ∀ v : State 4 3, ∃ c ∈ L, closedNb43b c v = true) (z : Fin 4) :
    2 ≤ (layerOf L z).length := by
  let sw := swapPeg ⟨0, by decide⟩ z
  let L' := L.map (mapPeg sw)
  have hnd' : L'.Nodup := nodup_map_inj _ (fun _ _ => mapPeg_swap_inj ⟨0, by decide⟩ z) hnd
  have hcov' := H43_cov_swap ⟨0, by decide⟩ z hcov
  have hge := H43_layer0_ge_two hnd' hcov'
  have hlay : layerOf L' ⟨0, by decide⟩ = (layerOf L z).map (mapPeg sw) := by
    have := layerOf_mapPeg_swap ⟨0, by decide⟩ z z L
    rwa [swapPeg_b] at this
  rw [hlay, List.length_map] at hge
  exact hge

theorem H43_layer_k2 {L : List (State 4 3)} (hnd : L.Nodup)
    (hcov : ∀ v : State 4 3, ∃ c ∈ L, closedNb43b c v = true) (z : Fin 4)
    (hk2 : (layerOf L z).length = 2) :
    let Sz := layerOf L z
    outDiag4 z Sz = 0 ∧ outOff4 z Sz = 0 ∧
    uncDiag4 z Sz = 2 ∧ 2 ≤ uncOff4 z Sz ∧
    (uncDiag4 z Sz + uncOff4 z Sz = 4 →
      ∃ w : Fin 4, w ≠ z ∧ 2 ≤ cOffTo4 z (layerOf L w)) := by
  intro Sz
  let sw := swapPeg ⟨0, by decide⟩ z
  let L' := L.map (mapPeg sw)
  have hnd' : L'.Nodup := nodup_map_inj _ (fun _ _ => mapPeg_swap_inj ⟨0, by decide⟩ z) hnd
  have hcov' := H43_cov_swap ⟨0, by decide⟩ z hcov
  have hlay : layerOf L' ⟨0, by decide⟩ = Sz.map (mapPeg sw) := by
    have := layerOf_mapPeg_swap ⟨0, by decide⟩ z z L
    rwa [swapPeg_b] at this
  have hk2' : (layerOf L' ⟨0, by decide⟩).length = 2 := by rw [hlay, List.length_map]; exact hk2
  obtain ⟨hod, hoo, hud, huo, himp⟩ := H43_layer0_k2_props hnd' hcov' hk2'
  have h0z : sw z = ⟨0, by decide⟩ := swapPeg_b _ _
  rw [hlay] at hod hoo hud huo himp
  have hed : outDiag4 z Sz = outDiag4 ⟨0, by decide⟩ (Sz.map (mapPeg sw)) := by
    rw [← h0z, outDiag4_swap]
  have heo : outOff4 z Sz = outOff4 ⟨0, by decide⟩ (Sz.map (mapPeg sw)) := by
    rw [← h0z, outOff4_swap]
  have hud' : uncDiag4 z Sz = uncDiag4 ⟨0, by decide⟩ (Sz.map (mapPeg sw)) := by
    rw [← h0z, uncDiag4_swap]
  have huo' : uncOff4 z Sz = uncOff4 ⟨0, by decide⟩ (Sz.map (mapPeg sw)) := by
    rw [← h0z, uncOff4_swap]
  rw [hed, heo, hud', huo']
  refine ⟨hod, hoo, hud, huo, ?_⟩
  intro hsum
  obtain ⟨w0, hw0_ne, hw0_prop⟩ := himp hsum
  let w := sw w0
  have hwz : w ≠ z := by
    intro e
    have h1 : sw w = sw z := congrArg sw e
    have h2 : sw w = w0 := swapPeg_invol ⟨0, by decide⟩ z w0
    rw [h2, h0z] at h1
    exact hw0_ne h1
  refine ⟨w, hwz, ?_⟩
  have hsub : ∀ v, v ∈ (offVerts4 ⟨0, by decide⟩).filter (fun u => !isCov4 (Sz.map (mapPeg sw)) u) →
      v ∈ (offVerts4 ⟨0, by decide⟩).filter (isCov4 (layerOf L' w0)) := by
    intro v hv
    obtain ⟨hv_off, hv_unc⟩ := List.mem_filter.mp hv
    have hv_unc' : isCov4 (Sz.map (mapPeg sw)) v = false := by
      simpa using hv_unc
    obtain ⟨hv2, _⟩ := List.mem_filter.mp hv_off
    rw [mem_layerVerts4] at hv2
    obtain ⟨c, hcL', hcv⟩ := hcov' v
    have hcu : c ⟨2, by decide⟩ ≠ ⟨0, by decide⟩ := fun e => by
      have hcS' : c ∈ Sz.map (mapPeg sw) := by
        rw [← hlay]; exact mem_layerOf_iff.mpr ⟨hcL', e⟩
      have hcov_t : isCov4 (Sz.map (mapPeg sw)) v = true :=
        List.any_eq_true.mpr ⟨c, hcS', hcv⟩
      rw [hcov_t] at hv_unc'; cases hv_unc'
    have hcv' := closedNb43b_ne_layer (by rw [hv2]; exact hcu) hcv
    have h12 := hw0_prop v hv_off hv_unc'
    have hcw0 : c ⟨2, by decide⟩ = w0 := by
      apply Classical.byContradiction
      intro hne
      exact h12.2.2 (c ⟨2, by decide⟩) hcu hne ⟨hcv'.2.2.1, hcv'.2.2.2⟩
    refine List.mem_filter.mpr ⟨hv_off, List.any_eq_true.mpr
      ⟨c, mem_layerOf_iff.mpr ⟨hcL', hcw0⟩, hcv⟩⟩
  have hle := nodup_length_le_of_subset _ _
    (nodup_filter _ (offVerts4_nodup ⟨0, by decide⟩)) hsub
  change uncOff4 ⟨0, by decide⟩ (Sz.map (mapPeg sw)) ≤ cOffTo4 ⟨0, by decide⟩ (layerOf L' w0) at hle
  have htr : cOffTo4 ⟨0, by decide⟩ (layerOf L' w0) = cOffTo4 z (layerOf L w) := by
    have h1 : layerOf (L.map (mapPeg sw)) (sw w) = (layerOf L w).map (mapPeg sw) :=
      layerOf_mapPeg_swap ⟨0, by decide⟩ z w L
    have h2 : sw w = w0 := swapPeg_invol ⟨0, by decide⟩ z w0
    rw [h2] at h1
    change layerOf L' w0 = (layerOf L w).map (mapPeg sw) at h1
    rw [h1, ← h0z, cOffTo4_swap]
  omega

theorem H43_layer_k3 {L : List (State 4 3)} (hnd : L.Nodup)
    (hcov : ∀ v : State 4 3, ∃ c ∈ L, closedNb43b c v = true) (z : Fin 4)
    (hk3 : (layerOf L z).length = 3) :
    let Sz := layerOf L z
    outDiag4 z Sz + outOff4 z Sz ≤ uncDiag4 z Sz + uncOff4 z Sz ∧
    (∀ w : Fin 4, w ≠ z → cDiagTo4 w Sz + cOffTo4 w Sz ≤ 1) ∧
    (outDiag4 z Sz + outOff4 z Sz = uncDiag4 z Sz + uncOff4 z Sz →
      (outDiag4 z Sz = 0 ∧ outOff4 z Sz = 1 ∧ uncDiag4 z Sz = 1 ∧ uncOff4 z Sz = 0 ∧
       ∃ w : Fin 4, w ≠ z ∧ cOffTo4 w Sz = 1 ∧ isCov4 Sz (st3 w w z z) = false) ∨
      (outDiag4 z Sz = 2 ∧ outOff4 z Sz = 0 ∧ uncDiag4 z Sz = 1 ∧ uncOff4 z Sz = 1)) := by
  intro Sz
  let sw := swapPeg ⟨0, by decide⟩ z
  let L' := L.map (mapPeg sw)
  have hnd' : L'.Nodup := nodup_map_inj _ (fun _ _ => mapPeg_swap_inj ⟨0, by decide⟩ z) hnd
  have hcov' := H43_cov_swap ⟨0, by decide⟩ z hcov
  have hlay : layerOf L' ⟨0, by decide⟩ = Sz.map (mapPeg sw) := by
    have := layerOf_mapPeg_swap ⟨0, by decide⟩ z z L; rwa [swapPeg_b] at this
  have hk3' : (layerOf L' ⟨0, by decide⟩).length = 3 := by rw [hlay, List.length_map]; exact hk3
  obtain ⟨hle, hall, heq⟩ := H43_layer0_k3_props hnd' hcov' hk3'
  have h0z : sw z = ⟨0, by decide⟩ := swapPeg_b _ _
  rw [hlay] at hle hall heq
  have hed : outDiag4 z Sz = outDiag4 ⟨0, by decide⟩ (Sz.map (mapPeg sw)) := by rw [← h0z, outDiag4_swap]
  have heo : outOff4 z Sz = outOff4 ⟨0, by decide⟩ (Sz.map (mapPeg sw)) := by rw [← h0z, outOff4_swap]
  have hud : uncDiag4 z Sz = uncDiag4 ⟨0, by decide⟩ (Sz.map (mapPeg sw)) := by rw [← h0z, uncDiag4_swap]
  have huo : uncOff4 z Sz = uncOff4 ⟨0, by decide⟩ (Sz.map (mapPeg sw)) := by rw [← h0z, uncOff4_swap]
  rw [hed, heo, hud, huo]
  refine ⟨hle, ?_, ?_⟩
  · intro w hwz
    have hsw : sw w ≠ ⟨0, by decide⟩ := fun e => hwz (swapPeg_inj ⟨0, by decide⟩ z (e.trans h0z.symm))
    rw [← cDiagTo4_swap ⟨0, by decide⟩ z w Sz, ← cOffTo4_swap ⟨0, by decide⟩ z w Sz]
    exact hall (sw w) hsw
  · intro hsum
    rcases heq hsum with ⟨h1, h2, h3, h4, w0, hw0_ne, hco, hcv⟩ | ⟨h1, h2, h3, h4⟩
    · left
      let w := sw w0
      have hwz : w ≠ z := by
        intro e
        have h1 : sw w = sw z := congrArg sw e
        have h2 : sw w = w0 := swapPeg_invol ⟨0, by decide⟩ z w0
        rw [h2, h0z] at h1
        exact hw0_ne h1
      have hsw_eq : sw w = w0 := swapPeg_invol ⟨0, by decide⟩ z w0
      have hco' : cOffTo4 w Sz = 1 := by
        have := cOffTo4_swap ⟨0, by decide⟩ z w Sz
        change cOffTo4 (sw w) (Sz.map (mapPeg sw)) = cOffTo4 w Sz at this
        rw [hsw_eq] at this
        exact this.symm.trans hco
      have hcv' : isCov4 Sz (st3 (n := 3) w w z z) = false := by
        have hst : mapPeg sw (st3 (n := 3) w w z z) = st3 (n := 3) w0 w0 ⟨0, by decide⟩ ⟨0, by decide⟩ :=
          st3_ext (by decide)
            (by show sw (st3 (n := 3) w w z z ⟨0, by decide⟩) = w0; rw [st3_at_0 (n := 3) (i := ⟨0, by decide⟩) rfl, hsw_eq])
            (by show sw (st3 (n := 3) w w z z ⟨1, by decide⟩) = w0; rw [st3_at_1 (n := 3) (i := ⟨1, by decide⟩) rfl, hsw_eq])
            (by show sw (st3 (n := 3) w w z z ⟨2, by decide⟩) = ⟨0, by decide⟩; rw [st3_at_2 (n := 3) (i := ⟨2, by decide⟩) rfl, h0z])
            (fun i hi => absurd i.isLt (by omega))
        rw [← isCov4_mapPeg_swap ⟨0, by decide⟩ z Sz (st3 (n := 3) w w z z), hst]; exact hcv
      exact ⟨h1, h2, h3, h4, w, hwz, hco', hcv'⟩
    · right; exact ⟨h1, h2, h3, h4⟩

theorem H43_layer_k4 {L : List (State 4 3)} (hnd : L.Nodup)
    (hcov : ∀ v : State 4 3, ∃ c ∈ L, closedNb43b c v = true) (z : Fin 4)
    (hk4 : (layerOf L z).length = 4) :
    let Sz := layerOf L z
    outDiag4 z Sz + outOff4 z Sz ≤ 6 + uncDiag4 z Sz + uncOff4 z Sz ∧
    (∀ w : Fin 4, w ≠ z → cDiagTo4 w Sz + cOffTo4 w Sz ≤ 2) ∧
    (∀ w1 w2 : Fin 4, w1 ≠ z → w2 ≠ z → w1 ≠ w2 →
      (cDiagTo4 w1 Sz + cOffTo4 w1 Sz) + (cDiagTo4 w2 Sz + cOffTo4 w2 Sz) ≤ 4 ∧
      ((cDiagTo4 w1 Sz + cOffTo4 w1 Sz) + (cDiagTo4 w2 Sz + cOffTo4 w2 Sz) = 4 →
        cOffTo4 w1 Sz ≤ 1 ∧ cOffTo4 w2 Sz ≤ 1)) ∧
    (∀ w : Fin 4, w ≠ z → cOffTo4 w Sz = 2 →
      cDiagTo4 w Sz = 0 ∧
      outDiag4 z Sz + outOff4 z Sz ≤ 4 + uncDiag4 z Sz + uncOff4 z Sz ∧
      (outDiag4 z Sz + outOff4 z Sz = 4 + uncDiag4 z Sz + uncOff4 z Sz → outOff4 z Sz = 2)) := by
  intro Sz
  let sw := swapPeg ⟨0, by decide⟩ z
  let L' := L.map (mapPeg sw)
  have hnd' : L'.Nodup := nodup_map_inj _ (fun _ _ => mapPeg_swap_inj ⟨0, by decide⟩ z) hnd
  have hcov' := H43_cov_swap ⟨0, by decide⟩ z hcov
  have hlay : layerOf L' ⟨0, by decide⟩ = Sz.map (mapPeg sw) := by
    have := layerOf_mapPeg_swap ⟨0, by decide⟩ z z L; rwa [swapPeg_b] at this
  have hk4' : (layerOf L' ⟨0, by decide⟩).length = 4 := by rw [hlay, List.length_map]; exact hk4
  obtain ⟨hle6, hall_w, hall_pair, hall_c2⟩ := H43_layer0_k4_props hnd' hcov' hk4'
  have h0z : sw z = ⟨0, by decide⟩ := swapPeg_b _ _
  rw [hlay] at hle6 hall_w hall_pair hall_c2
  have hed : outDiag4 z Sz = outDiag4 ⟨0, by decide⟩ (Sz.map (mapPeg sw)) := by rw [← h0z, outDiag4_swap]
  have heo : outOff4 z Sz = outOff4 ⟨0, by decide⟩ (Sz.map (mapPeg sw)) := by rw [← h0z, outOff4_swap]
  have hud : uncDiag4 z Sz = uncDiag4 ⟨0, by decide⟩ (Sz.map (mapPeg sw)) := by rw [← h0z, uncDiag4_swap]
  have huo : uncOff4 z Sz = uncOff4 ⟨0, by decide⟩ (Sz.map (mapPeg sw)) := by rw [← h0z, uncOff4_swap]
  rw [hed, heo, hud, huo]
  refine ⟨hle6, ?_, ?_, ?_⟩
  · intro w hwz
    have hsw : sw w ≠ ⟨0, by decide⟩ := fun e => hwz (swapPeg_inj ⟨0, by decide⟩ z (e.trans h0z.symm))
    rw [← cDiagTo4_swap ⟨0, by decide⟩ z w Sz, ← cOffTo4_swap ⟨0, by decide⟩ z w Sz]
    exact hall_w (sw w) hsw
  · intro w1 w2 hw1 hw2 hw12
    have hsw1 : sw w1 ≠ ⟨0, by decide⟩ := fun e => hw1 (swapPeg_inj ⟨0, by decide⟩ z (e.trans h0z.symm))
    have hsw2 : sw w2 ≠ ⟨0, by decide⟩ := fun e => hw2 (swapPeg_inj ⟨0, by decide⟩ z (e.trans h0z.symm))
    have hsw12 : sw w1 ≠ sw w2 := fun e => hw12 (swapPeg_inj ⟨0, by decide⟩ z e)
    rw [← cDiagTo4_swap ⟨0, by decide⟩ z w1 Sz, ← cOffTo4_swap ⟨0, by decide⟩ z w1 Sz,
        ← cDiagTo4_swap ⟨0, by decide⟩ z w2 Sz, ← cOffTo4_swap ⟨0, by decide⟩ z w2 Sz]
    exact hall_pair (sw w1) (sw w2) hsw1 hsw2 hsw12
  · intro w hwz hc2
    have hsw : sw w ≠ ⟨0, by decide⟩ := fun e => hwz (swapPeg_inj ⟨0, by decide⟩ z (e.trans h0z.symm))
    rw [← cOffTo4_swap ⟨0, by decide⟩ z w Sz] at hc2
    rw [← cDiagTo4_swap ⟨0, by decide⟩ z w Sz]
    exact hall_c2 (sw w) hsw hc2

theorem H43_layer_ge5 {L : List (State 4 3)} (hnd : L.Nodup)
    (hcov : ∀ v : State 4 3, ∃ c ∈ L, closedNb43b c v = true) (z : Fin 4) :
    outDiag4 z (layerOf L z) + outOff4 z (layerOf L z) ≤ (layerOf L z).length + 2 := by
  let sw := swapPeg ⟨0, by decide⟩ z
  let L' := L.map (mapPeg sw)
  have hnd' : L'.Nodup := nodup_map_inj _ (fun _ _ => mapPeg_swap_inj ⟨0, by decide⟩ z) hnd
  have hcov' := H43_cov_swap ⟨0, by decide⟩ z hcov
  have hlay : layerOf L' ⟨0, by decide⟩ = (layerOf L z).map (mapPeg sw) := by
    have := layerOf_mapPeg_swap ⟨0, by decide⟩ z z L; rwa [swapPeg_b] at this
  have hgb := H43_layer0_ge5_bound hnd' hcov'
  have h0z : sw z = ⟨0, by decide⟩ := swapPeg_b _ _
  change outDiag4 ⟨0, by decide⟩ (layerOf L' ⟨0, by decide⟩) +
      outOff4 ⟨0, by decide⟩ (layerOf L' ⟨0, by decide⟩) ≤
      (layerOf L' ⟨0, by decide⟩).length + 2 at hgb
  rw [hlay, List.length_map] at hgb
  have hs1 : outDiag4 z (layerOf L z) = outDiag4 ⟨0, by decide⟩ ((layerOf L z).map (mapPeg sw)) := by
    rw [← h0z, outDiag4_swap]
  have hs2 : outOff4 z (layerOf L z) = outOff4 ⟨0, by decide⟩ ((layerOf L z).map (mapPeg sw)) := by
    rw [← h0z, outOff4_swap]
  rw [hs1, hs2]
  exact hgb

theorem nodup_filter_le_sum_mem {α : Type} [DecidableEq α] {l : List α} (hnd : l.Nodup) :
    ∀ (ws : List (Fin 4)) (f : Fin 4 → α → Bool),
      (∀ x ∈ l, ∃ w ∈ ws, f w x = true) →
      l.length ≤ (ws.map (fun w => (l.filter (f w)).length)).sum := by
  intro ws f
  induction ws generalizing l with
  | nil =>
      intro hcov
      cases l with
      | nil => simp
      | cons x xs =>
          obtain ⟨w, hw, _⟩ := hcov x (List.mem_cons_self ..)
          cases hw
  | cons w ws ih =>
      intro hcov
      let l_hit := l.filter (f w)
      let l_rem := l.filter (fun x => !(f w x))
      have hpart : ∀ m : List α, m.length = (m.filter (f w)).length + (m.filter (fun x => !(f w x))).length := by
        intro m
        induction m with
        | nil => simp
        | cons x xs ih_l =>
            simp only [List.filter_cons, List.length_cons] at ih_l ⊢
            cases hfw : f w x
            · simp only [Bool.false_eq_true, ↓reduceIte, Bool.not_false, List.length_cons]
              omega
            · simp only [↓reduceIte, Bool.not_true, Bool.false_eq_true, List.length_cons]
              omega
      have hpart_l := hpart l
      have hcov_rem : ∀ x ∈ l_rem, ∃ u ∈ ws, f u x = true := fun x hx => by
        obtain ⟨hx_l, hx_f⟩ := List.mem_filter.mp hx
        obtain ⟨u, hu_mem, hfu⟩ := hcov x hx_l
        rcases List.mem_cons.mp hu_mem with rfl | hu_ws
        · rw [hfu] at hx_f; cases hx_f
        · exact ⟨u, hu_ws, hfu⟩
      have hrem_le := ih (nodup_filter _ hnd) hcov_rem
      have hsub : ∀ u ∈ ws, ((l_rem.filter (f u)).length) ≤ ((l.filter (f u)).length) :=
        fun u _ => nodup_length_le_of_subset _ _ (nodup_filter _ (nodup_filter _ hnd))
          (fun x hx => by
            obtain ⟨hx1, hx2⟩ := List.mem_filter.mp hx
            exact List.mem_filter.mpr ⟨(List.mem_filter.mp hx1).1, hx2⟩)
      have hsum_le : (ws.map (fun u => (l_rem.filter (f u)).length)).sum ≤
          (ws.map (fun u => (l.filter (f u)).length)).sum := by
        clear ih hpart_l hpart hcov_rem hrem_le hcov
        induction ws with
        | nil => simp
        | cons u us ih_w =>
            simp only [List.map_cons, List.sum_cons]
            have h1 := hsub u (List.mem_cons_self ..)
            have h2 := ih_w (fun v hv => hsub v (List.mem_cons_of_mem _ hv))
            omega
      dsimp only [l_hit, l_rem] at hrem_le hsum_le
      simp only [List.map_cons, List.sum_cons]
      omega

theorem H43_uncDiag_le_sum {L : List (State 4 3)}
    (hcov : ∀ v : State 4 3, ∃ c ∈ L, closedNb43b c v = true) (z : Fin 4) :
    uncDiag4 z (layerOf L z) ≤
      (((List.finRange 4).filter (fun w => w != z)).map (fun w => cDiagTo4 z (layerOf L w))).sum := by
  let l := (diagVerts4 z).filter (fun v => !(isCov4 (layerOf L z) v))
  have hnd : l.Nodup := nodup_filter _ (diagVerts4_nodup z)
  have hcov_l : ∀ v ∈ l, ∃ w ∈ (List.finRange 4).filter (fun w => w != z),
      isCov4 (layerOf L w) v = true := fun v hv => by
    obtain ⟨hv_diag, hv_unc⟩ := List.mem_filter.mp hv
    have hv_unc' : isCov4 (layerOf L z) v = false := by simpa using hv_unc
    obtain ⟨c, hcL, hcv⟩ := hcov v
    have hcz : c ⟨2, by decide⟩ ≠ z := fun e => by
      have hcS : c ∈ layerOf L z := mem_layerOf_iff.mpr ⟨hcL, e⟩
      have hct : isCov4 (layerOf L z) v = true :=
        (List.any_eq_true (p := fun c => closedNb43b c v)).mpr ⟨c, hcS, hcv⟩
      rw [hct] at hv_unc'; cases hv_unc'
    refine ⟨c ⟨2, by decide⟩, List.mem_filter.mpr ⟨List.mem_finRange _, bne_iff_ne.mpr hcz⟩,
      (List.any_eq_true (p := fun c => closedNb43b c v)).mpr ⟨c, mem_layerOf_iff.mpr ⟨hcL, rfl⟩, hcv⟩⟩
  have hle := nodup_filter_le_sum_mem hnd ((List.finRange 4).filter (fun w => w != z))
    (fun w => isCov4 (layerOf L w)) hcov_l
  have hsum_le : (((List.finRange 4).filter (fun w => w != z)).map
      (fun w => (l.filter (isCov4 (layerOf L w))).length)).sum ≤
      (((List.finRange 4).filter (fun w => w != z)).map (fun w => cDiagTo4 z (layerOf L w))).sum := by
    have hpt : ∀ w, (l.filter (isCov4 (layerOf L w))).length ≤ cDiagTo4 z (layerOf L w) := fun w =>
      nodup_length_le_of_subset _ _ (nodup_filter _ hnd) (fun x hx => by
        obtain ⟨hx1, hx2⟩ := List.mem_filter.mp hx
        exact List.mem_filter.mpr ⟨(List.mem_filter.mp hx1).1, hx2⟩)
    clear hle hcov_l hnd
    induction ((List.finRange 4).filter (fun w => w != z)) with
    | nil => simp
    | cons w ws ih => simp only [List.map_cons, List.sum_cons]; have := hpt w; omega
  exact Nat.le_trans hle hsum_le

theorem H43_uncOff_le_sum {L : List (State 4 3)}
    (hcov : ∀ v : State 4 3, ∃ c ∈ L, closedNb43b c v = true) (z : Fin 4) :
    uncOff4 z (layerOf L z) ≤
      (((List.finRange 4).filter (fun w => w != z)).map (fun w => cOffTo4 z (layerOf L w))).sum := by
  let l := (offVerts4 z).filter (fun v => !(isCov4 (layerOf L z) v))
  have hnd : l.Nodup := nodup_filter _ (offVerts4_nodup z)
  have hcov_l : ∀ v ∈ l, ∃ w ∈ (List.finRange 4).filter (fun w => w != z),
      isCov4 (layerOf L w) v = true := fun v hv => by
    obtain ⟨hv_off, hv_unc⟩ := List.mem_filter.mp hv
    have hv_unc' : isCov4 (layerOf L z) v = false := by simpa using hv_unc
    obtain ⟨c, hcL, hcv⟩ := hcov v
    have hcz : c ⟨2, by decide⟩ ≠ z := fun e => by
      have hcS : c ∈ layerOf L z := mem_layerOf_iff.mpr ⟨hcL, e⟩
      have hct : isCov4 (layerOf L z) v = true :=
        (List.any_eq_true (p := fun c => closedNb43b c v)).mpr ⟨c, hcS, hcv⟩
      rw [hct] at hv_unc'; cases hv_unc'
    refine ⟨c ⟨2, by decide⟩, List.mem_filter.mpr ⟨List.mem_finRange _, bne_iff_ne.mpr hcz⟩,
      (List.any_eq_true (p := fun c => closedNb43b c v)).mpr ⟨c, mem_layerOf_iff.mpr ⟨hcL, rfl⟩, hcv⟩⟩
  have hle := nodup_filter_le_sum_mem hnd ((List.finRange 4).filter (fun w => w != z))
    (fun w => isCov4 (layerOf L w)) hcov_l
  have hsum_le : (((List.finRange 4).filter (fun w => w != z)).map
      (fun w => (l.filter (isCov4 (layerOf L w))).length)).sum ≤
      (((List.finRange 4).filter (fun w => w != z)).map (fun w => cOffTo4 z (layerOf L w))).sum := by
    have hpt : ∀ w, (l.filter (isCov4 (layerOf L w))).length ≤ cOffTo4 z (layerOf L w) := fun w =>
      nodup_length_le_of_subset _ _ (nodup_filter _ hnd) (fun x hx => by
        obtain ⟨hx1, hx2⟩ := List.mem_filter.mp hx
        exact List.mem_filter.mpr ⟨(List.mem_filter.mp hx1).1, hx2⟩)
    clear hle hcov_l hnd
    induction ((List.finRange 4).filter (fun w => w != z)) with
    | nil => simp
    | cons w ws ih => simp only [List.map_cons, List.sum_cons]; have := hpt w; omega
  exact Nat.le_trans hle hsum_le

theorem fin4_mem_of_four {a b c d : Fin 4} (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d) (w : Fin 4) :
    w = a ∨ w = b ∨ w = c ∨ w = d := by
  have hnd4 : [a, b, c, d].Nodup := nodup_four hab hac had hbc hbd hcd
  have hlen4 : (List.finRange 4).length ≤ [a, b, c, d].length := by simp
  have heq := mem_iff_of_nodup_subset_eq_length (List.nodup_finRange 4) hnd4 hlen4
    (fun _ _ => List.mem_finRange _) w
  have hw := heq.mp (List.mem_finRange w)
  simpa using hw

theorem sum_fin4_perm {a b c d : Fin 4} (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d) (g : Fin 4 → Nat) :
    ((List.finRange 4).map g).sum = g a + g b + g c + g d := by
  have hnd4 : [a, b, c, d].Nodup := nodup_four hab hac had hbc hbd hcd
  have hlen4 : (List.finRange 4).length ≤ [a, b, c, d].length := by simp
  have heq : ∀ x : Fin 4, x ∈ List.finRange 4 ↔ x ∈ [a, b, c, d] :=
    mem_iff_of_nodup_subset_eq_length (List.nodup_finRange 4) hnd4 hlen4 (fun _ _ => List.mem_finRange _)
  rw [sum_map_perm (List.nodup_finRange 4) hnd4 heq g]
  simp [Nat.add_assoc]

theorem sum_fin4_ne_perm {a b c d : Fin 4} (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d) (g : Fin 4 → Nat) :
    (((List.finRange 4).filter (fun w => w != a)).map g).sum = g b + g c + g d := by
  let flt := (List.finRange 4).filter (fun w => w != a)
  have hnd3 : [b, c, d].Nodup := by
    simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false]
    exact ⟨fun h => by rcases h with rfl | rfl <;> contradiction, hcd, not_false, List.nodup_nil⟩
  have hflt_len : flt.length = 3 := by
    have ha : a.val = 0 ∨ a.val = 1 ∨ a.val = 2 ∨ a.val = 3 := by have := a.isLt; omega
    rcases ha with h | h | h | h
    · have : a = ⟨0, by decide⟩ := Fin.ext h; subst this; decide
    · have : a = ⟨1, by decide⟩ := Fin.ext h; subst this; decide
    · have : a = ⟨2, by decide⟩ := Fin.ext h; subst this; decide
    · have : a = ⟨3, by decide⟩ := Fin.ext h; subst this; decide
  have hlen3 : flt.length ≤ [b, c, d].length := by simp [hflt_len]
  have hsub : ∀ x, x ∈ [b, c, d] → x ∈ flt := fun x hx => by
    refine List.mem_filter.mpr ⟨List.mem_finRange _, bne_iff_ne.mpr ?_⟩
    rcases List.mem_cons.mp hx with rfl | hx
    · exact hab.symm
    · rcases List.mem_cons.mp hx with rfl | hx
      · exact hac.symm
      · rw [List.mem_singleton.mp hx]; exact had.symm
  have heq := mem_iff_of_nodup_subset_eq_length (nodup_filter _ (List.nodup_finRange 4)) hnd3 hlen3 hsub
  rw [sum_map_perm (nodup_filter _ (List.nodup_finRange 4)) hnd3 heq g]
  simp [Nat.add_assoc]

theorem H43_global_sums {a b c d : Fin 4} (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d)
    (hcov : ∀ v : State 4 3, ∃ x ∈ L, closedNb43b x v = true) :
    uncDiag4 a (layerOf L a) + uncDiag4 b (layerOf L b) + uncDiag4 c (layerOf L c) + uncDiag4 d (layerOf L d) ≤
      outDiag4 a (layerOf L a) + outDiag4 b (layerOf L b) + outDiag4 c (layerOf L c) + outDiag4 d (layerOf L d) ∧
    uncOff4 a (layerOf L a) + uncOff4 b (layerOf L b) + uncOff4 c (layerOf L c) + uncOff4 d (layerOf L d) ≤
      outOff4 a (layerOf L a) + outOff4 b (layerOf L b) + outOff4 c (layerOf L c) + outOff4 d (layerOf L d) := by
  have ud_a := H43_uncDiag_le_sum hcov a
  have ud_b := H43_uncDiag_le_sum hcov b
  have ud_c := H43_uncDiag_le_sum hcov c
  have ud_d := H43_uncDiag_le_sum hcov d
  rw [sum_fin4_ne_perm hab hac had hbc hbd hcd] at ud_a
  rw [sum_fin4_ne_perm hab.symm hbc hbd hac had hcd] at ud_b
  rw [sum_fin4_ne_perm hac.symm hbc.symm hcd hab had hbd] at ud_c
  rw [sum_fin4_ne_perm had.symm hbd.symm hcd.symm hab hac hbc] at ud_d
  have uo_a := H43_uncOff_le_sum hcov a
  have uo_b := H43_uncOff_le_sum hcov b
  have uo_c := H43_uncOff_le_sum hcov c
  have uo_d := H43_uncOff_le_sum hcov d
  rw [sum_fin4_ne_perm hab hac had hbc hbd hcd] at uo_a
  rw [sum_fin4_ne_perm hab.symm hbc hbd hac had hcd] at uo_b
  rw [sum_fin4_ne_perm hac.symm hbc.symm hcd hab had hbd] at uo_c
  rw [sum_fin4_ne_perm had.symm hbd.symm hcd.symm hab hac hbc] at uo_d
  have od_a : outDiag4 a (layerOf L a) = cDiagTo4 b (layerOf L a) + cDiagTo4 c (layerOf L a) + cDiagTo4 d (layerOf L a) := by
    unfold outDiag4; exact sum_fin4_ne_perm hab hac had hbc hbd hcd _
  have od_b : outDiag4 b (layerOf L b) = cDiagTo4 a (layerOf L b) + cDiagTo4 c (layerOf L b) + cDiagTo4 d (layerOf L b) := by
    unfold outDiag4; exact sum_fin4_ne_perm hab.symm hbc hbd hac had hcd _
  have od_c : outDiag4 c (layerOf L c) = cDiagTo4 a (layerOf L c) + cDiagTo4 b (layerOf L c) + cDiagTo4 d (layerOf L c) := by
    unfold outDiag4; exact sum_fin4_ne_perm hac.symm hbc.symm hcd hab had hbd _
  have od_d : outDiag4 d (layerOf L d) = cDiagTo4 a (layerOf L d) + cDiagTo4 b (layerOf L d) + cDiagTo4 c (layerOf L d) := by
    unfold outDiag4; exact sum_fin4_ne_perm had.symm hbd.symm hcd.symm hab hac hbc _
  have oo_a : outOff4 a (layerOf L a) = cOffTo4 b (layerOf L a) + cOffTo4 c (layerOf L a) + cOffTo4 d (layerOf L a) := by
    unfold outOff4; exact sum_fin4_ne_perm hab hac had hbc hbd hcd _
  have oo_b : outOff4 b (layerOf L b) = cOffTo4 a (layerOf L b) + cOffTo4 c (layerOf L b) + cOffTo4 d (layerOf L b) := by
    unfold outOff4; exact sum_fin4_ne_perm hab.symm hbc hbd hac had hcd _
  have oo_c : outOff4 c (layerOf L c) = cOffTo4 a (layerOf L c) + cOffTo4 b (layerOf L c) + cOffTo4 d (layerOf L c) := by
    unfold outOff4; exact sum_fin4_ne_perm hac.symm hbc.symm hcd hab had hbd _
  have oo_d : outOff4 d (layerOf L d) = cOffTo4 a (layerOf L d) + cOffTo4 b (layerOf L d) + cOffTo4 c (layerOf L d) := by
    unfold outOff4; exact sum_fin4_ne_perm had.symm hbd.symm hcd.symm hab hac hbc _
  exact ⟨by omega, by omega⟩

theorem H43_elim_2244 {L : List (State 4 3)} (hnd : L.Nodup)
    (hcov : ∀ v : State 4 3, ∃ c ∈ L, closedNb43b c v = true)
    {u1 u2 v1 v2 : Fin 4} (hu : u1 ≠ u2) (huv1 : u1 ≠ v1) (huv2 : u1 ≠ v2)
    (hu2v1 : u2 ≠ v1) (hu2v2 : u2 ≠ v2) (hv : v1 ≠ v2)
    (hk_u1 : (layerOf L u1).length = 2) (hk_u2 : (layerOf L u2).length = 2)
    (hk_v1 : (layerOf L v1).length = 4) (hk_v2 : (layerOf L v2).length = 4) : False := by
  obtain ⟨hod1, hoo1, hud1, huo1, hw_u1⟩ := H43_layer_k2 hnd hcov u1 hk_u1
  obtain ⟨hod2, hoo2, hud2, huo2, _⟩ := H43_layer_k2 hnd hcov u2 hk_u2
  obtain ⟨_, _, hpair1, _⟩ := H43_layer_k4 hnd hcov v1 hk_v1
  obtain ⟨_, _, hpair2, _⟩ := H43_layer_k4 hnd hcov v2 hk_v2
  have hp1 := hpair1 u1 u2 huv1 hu2v1 hu
  have hp2 := hpair2 u1 u2 huv2 hu2v2 hu
  have ud1 := H43_uncDiag_le_sum hcov u1; rw [sum_fin4_ne_perm hu huv1 huv2 hu2v1 hu2v2 hv] at ud1
  have ud2 := H43_uncDiag_le_sum hcov u2; rw [sum_fin4_ne_perm hu.symm hu2v1 hu2v2 huv1 huv2 hv] at ud2
  have uo1 := H43_uncOff_le_sum hcov u1; rw [sum_fin4_ne_perm hu huv1 huv2 hu2v1 hu2v2 hv] at uo1
  have uo2 := H43_uncOff_le_sum hcov u2; rw [sum_fin4_ne_perm hu.symm hu2v1 hu2v2 huv1 huv2 hv] at uo2
  have hzd2 : cDiagTo4 u1 (layerOf L u2) = 0 ∧ cOffTo4 u1 (layerOf L u2) = 0 := by
    have h1 : outDiag4 u2 (layerOf L u2) = cDiagTo4 u1 (layerOf L u2) + cDiagTo4 v1 (layerOf L u2) + cDiagTo4 v2 (layerOf L u2) := by
      unfold outDiag4; exact sum_fin4_ne_perm hu.symm hu2v1 hu2v2 huv1 huv2 hv _
    have h2 : outOff4 u2 (layerOf L u2) = cOffTo4 u1 (layerOf L u2) + cOffTo4 v1 (layerOf L u2) + cOffTo4 v2 (layerOf L u2) := by
      unfold outOff4; exact sum_fin4_ne_perm hu.symm hu2v1 hu2v2 huv1 huv2 hv _
    omega
  have hzd1 : cDiagTo4 u2 (layerOf L u1) = 0 ∧ cOffTo4 u2 (layerOf L u1) = 0 := by
    have h1 : outDiag4 u1 (layerOf L u1) = cDiagTo4 u2 (layerOf L u1) + cDiagTo4 v1 (layerOf L u1) + cDiagTo4 v2 (layerOf L u1) := by
      unfold outDiag4; exact sum_fin4_ne_perm hu huv1 huv2 hu2v1 hu2v2 hv _
    have h2 : outOff4 u1 (layerOf L u1) = cOffTo4 u2 (layerOf L u1) + cOffTo4 v1 (layerOf L u1) + cOffTo4 v2 (layerOf L u1) := by
      unfold outOff4; exact sum_fin4_ne_perm hu huv1 huv2 hu2v1 hu2v2 hv _
    omega
  have hunc1 : uncDiag4 u1 (layerOf L u1) + uncOff4 u1 (layerOf L u1) = 4 := by omega
  have hp1_eq : (cDiagTo4 u1 (layerOf L v1) + cOffTo4 u1 (layerOf L v1)) +
      (cDiagTo4 u2 (layerOf L v1) + cOffTo4 u2 (layerOf L v1)) = 4 := by omega
  have hp2_eq : (cDiagTo4 u1 (layerOf L v2) + cOffTo4 u1 (layerOf L v2)) +
      (cDiagTo4 u2 (layerOf L v2) + cOffTo4 u2 (layerOf L v2)) = 4 := by omega
  have hco1 := (hp1.2 hp1_eq).1
  have hco2 := (hp2.2 hp2_eq).1
  obtain ⟨w, hwu1, hcw⟩ := hw_u1 hunc1
  rcases fin4_mem_of_four hu huv1 huv2 hu2v1 hu2v2 hv w with heq | heq | heq | heq
  · exact hwu1 heq
  · rw [heq] at hcw; omega
  · rw [heq] at hcw; omega
  · rw [heq] at hcw; omega

theorem H43_elim_2334 {L : List (State 4 3)} (hnd : L.Nodup)
    (hcov : ∀ v : State 4 3, ∃ c ∈ L, closedNb43b c v = true)
    {u t1 t2 v : Fin 4} (hut1 : u ≠ t1) (hut2 : u ≠ t2) (huv : u ≠ v)
    (ht12 : t1 ≠ t2) (ht1v : t1 ≠ v) (ht2v : t2 ≠ v)
    (hk_u : (layerOf L u).length = 2) (hk_t1 : (layerOf L t1).length = 3)
    (hk_t2 : (layerOf L t2).length = 3) (hk_v : (layerOf L v).length = 4) : False := by
  obtain ⟨hod_u, hoo_u, hud_u, huo_u, hw_u⟩ := H43_layer_k2 hnd hcov u hk_u
  obtain ⟨hle_t1, hall_t1, heq_t1⟩ := H43_layer_k3 hnd hcov t1 hk_t1
  obtain ⟨hle_t2, hall_t2, heq_t2⟩ := H43_layer_k3 hnd hcov t2 hk_t2
  obtain ⟨hle_v, hall_v, _, hc2_v⟩ := H43_layer_k4 hnd hcov v hk_v
  have ht1_u := hall_t1 u hut1
  have ht2_u := hall_t2 u hut2
  have hv_u := hall_v u huv
  have ud_u := H43_uncDiag_le_sum hcov u; rw [sum_fin4_ne_perm hut1 hut2 huv ht12 ht1v ht2v] at ud_u
  have uo_u := H43_uncOff_le_sum hcov u; rw [sum_fin4_ne_perm hut1 hut2 huv ht12 ht1v ht2v] at uo_u
  have hunc_u : uncDiag4 u (layerOf L u) + uncOff4 u (layerOf L u) = 4 := by omega
  obtain ⟨w, hwu, hcw⟩ := hw_u hunc_u
  have hw_v : w = v := by
    rcases fin4_mem_of_four hut1 hut2 huv ht12 ht1v ht2v w with heq | heq | heq | heq
    · exact absurd heq hwu
    · rw [heq] at hcw; omega
    · rw [heq] at hcw; omega
    · exact heq
  rw [hw_v] at hcw
  have hcw_eq : cOffTo4 u (layerOf L v) = 2 := by omega
  obtain ⟨hcd_v_u, hle4_v, heq4_v⟩ := hc2_v u huv hcw_eq
  obtain ⟨hglob_d, hglob_o⟩ := H43_global_sums hut1 hut2 huv ht12 ht1v ht2v hcov
  have hdiff_v : outDiag4 v (layerOf L v) + outOff4 v (layerOf L v) =
      4 + uncDiag4 v (layerOf L v) + uncOff4 v (layerOf L v) := by omega
  have hdiff_t1 : outDiag4 t1 (layerOf L t1) + outOff4 t1 (layerOf L t1) =
      uncDiag4 t1 (layerOf L t1) + uncOff4 t1 (layerOf L t1) := by omega
  have hdiff_t2 : outDiag4 t2 (layerOf L t2) + outOff4 t2 (layerOf L t2) =
      uncDiag4 t2 (layerOf L t2) + uncOff4 t2 (layerOf L t2) := by omega
  have hoo_v : outOff4 v (layerOf L v) = 2 := heq4_v hdiff_v
  have hoo_v_sum : outOff4 v (layerOf L v) = cOffTo4 u (layerOf L v) + cOffTo4 t1 (layerOf L v) + cOffTo4 t2 (layerOf L v) := by
    unfold outOff4; exact sum_fin4_ne_perm huv.symm ht1v.symm ht2v.symm hut1 hut2 ht12 _
  have hcd_t1_u : cDiagTo4 u (layerOf L t1) = 1 := by omega
  have hcd_t2_u : cDiagTo4 u (layerOf L t2) = 1 := by omega
  have ht1_type2 : outDiag4 t1 (layerOf L t1) = 2 ∧ outOff4 t1 (layerOf L t1) = 0 ∧
      uncDiag4 t1 (layerOf L t1) = 1 ∧ uncOff4 t1 (layerOf L t1) = 1 := by
    rcases heq_t1 hdiff_t1 with h1 | h2
    · have hod_sum : outDiag4 t1 (layerOf L t1) = cDiagTo4 u (layerOf L t1) + cDiagTo4 t2 (layerOf L t1) + cDiagTo4 v (layerOf L t1) := by
        unfold outDiag4; exact sum_fin4_ne_perm hut1.symm ht12 ht1v hut2 huv ht2v _
      omega
    · exact h2
  have ht2_type2 : outDiag4 t2 (layerOf L t2) = 2 ∧ outOff4 t2 (layerOf L t2) = 0 ∧
      uncDiag4 t2 (layerOf L t2) = 1 ∧ uncOff4 t2 (layerOf L t2) = 1 := by
    rcases heq_t2 hdiff_t2 with h1 | h2
    · have hod_sum : outDiag4 t2 (layerOf L t2) = cDiagTo4 u (layerOf L t2) + cDiagTo4 t1 (layerOf L t2) + cDiagTo4 v (layerOf L t2) := by
        unfold outDiag4; exact sum_fin4_ne_perm hut2.symm ht12.symm ht2v hut1 huv ht1v _
      omega
    · exact h2
  omega

theorem H43_type1_cover_diag {L : List (State 4 3)} (_hnd : L.Nodup)
    (hcov : ∀ v : State 4 3, ∃ c ∈ L, closedNb43b c v = true)
    {z1 z2 t1 t2 : Fin 4} (hz : z1 ≠ z2) (hzt11 : z1 ≠ t1) (hzt12 : z1 ≠ t2)
    (hzt21 : z2 ≠ t1) (hzt22 : z2 ≠ t2) (ht : t1 ≠ t2)
    (hod_z2 : outDiag4 z2 (layerOf L z2) = 0)
    (hod_t2 : outDiag4 t2 (layerOf L t2) = 2)
    (hunc : isCov4 (layerOf L z1) (st3 t1 t1 z1 z1) = false) :
    cDiagTo4 t1 (layerOf L t2) = 0 := by
  let v := st3 (n := 3) t1 t1 z1 z1
  obtain ⟨c, hcL, hcv⟩ := hcov v
  have hcz1 : c ⟨2, by decide⟩ ≠ z1 := fun e => by
    have hct : isCov4 (layerOf L z1) v = true :=
      (List.any_eq_true (p := fun c => closedNb43b c v)).mpr ⟨c, mem_layerOf_iff.mpr ⟨hcL, e⟩, hcv⟩
    rw [hct] at hunc; cases hunc
  have hcnl := closedNb43b_ne_layer (by
    dsimp only [v]; rw [st3_at_2 (n := 3) (i := ⟨2, by decide⟩) rfl]; exact hcz1) hcv
  dsimp only [v] at hcnl
  rw [st3_at_0 (n := 3) (i := ⟨0, by decide⟩) rfl, st3_at_1 (n := 3) (i := ⟨1, by decide⟩) rfl] at hcnl
  have hc_st : c = st3 (n := 3) t1 t1 (c ⟨2, by decide⟩) (c ⟨2, by decide⟩) :=
    st3_ext (by decide) hcnl.1 hcnl.2.1 rfl (fun i hi => absurd i.isLt (by omega))
  have hv_diag : v ∈ diagVerts4 z1 := by
    refine List.mem_filter.mpr ⟨(mem_layerVerts4 z1 v).mpr rfl,
      (Bool.and_eq_true _ _).mpr ⟨beq_iff_eq.mpr
        (by dsimp only [v]; rw [st3_at_0 (n := 3) (i := ⟨0, by decide⟩) rfl,
                st3_at_1 (n := 3) (i := ⟨1, by decide⟩) rfl]),
        bne_iff_ne.mpr (by dsimp only [v]; rw [st3_at_0 (n := 3) (i := ⟨0, by decide⟩) rfl,
                               st3_at_2 (n := 3) (i := ⟨2, by decide⟩) rfl]; exact hzt11.symm)⟩⟩
  have hcd_ge1 : 1 ≤ cDiagTo4 z1 (layerOf L (c ⟨2, by decide⟩)) := by
    have hmem : v ∈ (diagVerts4 z1).filter (isCov4 (layerOf L (c ⟨2, by decide⟩))) :=
      List.mem_filter.mpr ⟨hv_diag,
        (List.any_eq_true (p := fun c => closedNb43b c v)).mpr ⟨c, mem_layerOf_iff.mpr ⟨hcL, rfl⟩, hcv⟩⟩
    unfold cDiagTo4
    exact Nat.pos_of_ne_zero (fun h0 => by
      have : (List.filter (isCov4 (layerOf L (c ⟨2, by decide⟩))) (diagVerts4 z1)) = [] :=
        List.eq_nil_of_length_eq_zero h0
      rw [this] at hmem; cases hmem)
  have hct2 : c ⟨2, by decide⟩ = t2 := by
    rcases fin4_mem_of_four hz hzt11 hzt12 hzt21 hzt22 ht (c ⟨2, by decide⟩) with heq | heq | heq | heq
    · exact absurd heq hcz1
    · have hod_sum : outDiag4 z2 (layerOf L z2) =
          cDiagTo4 z1 (layerOf L z2) + cDiagTo4 t1 (layerOf L z2) + cDiagTo4 t2 (layerOf L z2) := by
        unfold outDiag4; exact sum_fin4_ne_perm hz.symm hzt21 hzt22 hzt11 hzt12 ht _
      rw [heq] at hcd_ge1; omega
    · exact absurd heq.symm hcnl.2.2.1
    · exact heq
  rw [hct2] at hc_st
  exact H43_diag_at_eq_zero (fun x hx => layerOf_mem_z t2 hx) (by omega) ht
    (mem_layerOf_iff.mpr ⟨by rw [← hc_st]; exact hcL, by
      rw [st3_at_2 (n := 3) (i := ⟨2, by decide⟩) rfl]⟩)

theorem H43_elim_3333_pair {L : List (State 4 3)} (hnd : L.Nodup)
    (hcov : ∀ v : State 4 3, ∃ c ∈ L, closedNb43b c v = true)
    {z1 z2 t1 t2 : Fin 4} (hz : z1 ≠ z2) (hzt11 : z1 ≠ t1) (hzt12 : z1 ≠ t2)
    (hzt21 : z2 ≠ t1) (hzt22 : z2 ≠ t2) (ht : t1 ≠ t2)
    (ht1 : outDiag4 z1 (layerOf L z1) = 0 ∧ outOff4 z1 (layerOf L z1) = 1 ∧
      uncDiag4 z1 (layerOf L z1) = 1 ∧ uncOff4 z1 (layerOf L z1) = 0 ∧
      ∃ w1 : Fin 4, w1 ≠ z1 ∧ cOffTo4 w1 (layerOf L z1) = 1 ∧
        isCov4 (layerOf L z1) (st3 w1 w1 z1 z1) = false)
    (ht2 : outDiag4 z2 (layerOf L z2) = 0 ∧ outOff4 z2 (layerOf L z2) = 1 ∧
      uncDiag4 z2 (layerOf L z2) = 1 ∧ uncOff4 z2 (layerOf L z2) = 0 ∧
      ∃ w2 : Fin 4, w2 ≠ z2 ∧ cOffTo4 w2 (layerOf L z2) = 1 ∧
        isCov4 (layerOf L z2) (st3 w2 w2 z2 z2) = false)
    (htt1 : outDiag4 t1 (layerOf L t1) = 2 ∧ outOff4 t1 (layerOf L t1) = 0 ∧
      uncDiag4 t1 (layerOf L t1) = 1 ∧ uncOff4 t1 (layerOf L t1) = 1)
    (htt2 : outDiag4 t2 (layerOf L t2) = 2 ∧ outOff4 t2 (layerOf L t2) = 0 ∧
      uncDiag4 t2 (layerOf L t2) = 1 ∧ uncOff4 t2 (layerOf L t2) = 1) : False := by
  obtain ⟨ht1_od, ht1_oo, ht1_ud, ht1_uo, w1, hw1_z, hco1, hunc1⟩ := ht1
  obtain ⟨ht2_od, ht2_oo, ht2_ud, ht2_uo, w2, hw2_z, hco2, hunc2⟩ := ht2
  have hoo_z1 : outOff4 z1 (layerOf L z1) = cOffTo4 z2 (layerOf L z1) + cOffTo4 t1 (layerOf L z1) + cOffTo4 t2 (layerOf L z1) := by
    unfold outOff4; exact sum_fin4_ne_perm hz hzt11 hzt12 hzt21 hzt22 ht _
  have hoo_z2 : outOff4 z2 (layerOf L z2) = cOffTo4 z1 (layerOf L z2) + cOffTo4 t1 (layerOf L z2) + cOffTo4 t2 (layerOf L z2) := by
    unfold outOff4; exact sum_fin4_ne_perm hz.symm hzt21 hzt22 hzt11 hzt12 ht _
  have hoo_t1 : outOff4 t1 (layerOf L t1) = cOffTo4 z1 (layerOf L t1) + cOffTo4 z2 (layerOf L t1) + cOffTo4 t2 (layerOf L t1) := by
    unfold outOff4; exact sum_fin4_ne_perm hzt11.symm hzt21.symm ht hz hzt12 hzt22 _
  have hoo_t2 : outOff4 t2 (layerOf L t2) = cOffTo4 z1 (layerOf L t2) + cOffTo4 z2 (layerOf L t2) + cOffTo4 t1 (layerOf L t2) := by
    unfold outOff4; exact sum_fin4_ne_perm hzt12.symm hzt22.symm ht.symm hz hzt11 hzt21 _
  have uo_t1 := H43_uncOff_le_sum hcov t1
  rw [sum_fin4_ne_perm hzt11.symm hzt21.symm ht hz hzt12 hzt22] at uo_t1
  have uo_t2 := H43_uncOff_le_sum hcov t2
  rw [sum_fin4_ne_perm hzt12.symm hzt22.symm ht.symm hz hzt11 hzt21] at uo_t2
  have hw1_t : w1 = t1 ∨ w1 = t2 := by
    rcases fin4_mem_of_four hz hzt11 hzt12 hzt21 hzt22 ht w1 with heq | heq | heq | heq
    · exact absurd heq hw1_z
    · rw [heq] at hco1; omega
    · exact Or.inl heq
    · exact Or.inr heq
  have hw2_t : w2 = t1 ∨ w2 = t2 := by
    rcases fin4_mem_of_four hz hzt11 hzt12 hzt21 hzt22 ht w2 with heq | heq | heq | heq
    · rw [heq] at hco2; omega
    · exact absurd heq hw2_z
    · exact Or.inl heq
    · exact Or.inr heq
  rcases hw1_t with hw1e | hw1e
  · rcases hw2_t with hw2e | hw2e
    · rw [hw1e] at hco1; rw [hw2e] at hco2; omega
    · rw [hw1e] at hunc1
      have h0 := H43_type1_cover_diag hnd hcov hz hzt11 hzt12 hzt21 hzt22 ht ht2_od htt2.1 hunc1
      have ud_t1 := H43_uncDiag_le_sum hcov t1
      rw [sum_fin4_ne_perm hzt11.symm hzt21.symm ht hz hzt12 hzt22] at ud_t1
      have hod_z1 : outDiag4 z1 (layerOf L z1) = cDiagTo4 z2 (layerOf L z1) + cDiagTo4 t1 (layerOf L z1) + cDiagTo4 t2 (layerOf L z1) := by
        unfold outDiag4; exact sum_fin4_ne_perm hz hzt11 hzt12 hzt21 hzt22 ht _
      have hod_z2 : outDiag4 z2 (layerOf L z2) = cDiagTo4 z1 (layerOf L z2) + cDiagTo4 t1 (layerOf L z2) + cDiagTo4 t2 (layerOf L z2) := by
        unfold outDiag4; exact sum_fin4_ne_perm hz.symm hzt21 hzt22 hzt11 hzt12 ht _
      omega
  · rcases hw2_t with hw2e | hw2e
    · rw [hw1e] at hunc1
      have h0 := H43_type1_cover_diag hnd hcov hz hzt12 hzt11 hzt22 hzt21 ht.symm ht2_od htt1.1 hunc1
      have ud_t2 := H43_uncDiag_le_sum hcov t2
      rw [sum_fin4_ne_perm hzt12.symm hzt22.symm ht.symm hz hzt11 hzt21] at ud_t2
      have hod_z1 : outDiag4 z1 (layerOf L z1) = cDiagTo4 z2 (layerOf L z1) + cDiagTo4 t1 (layerOf L z1) + cDiagTo4 t2 (layerOf L z1) := by
        unfold outDiag4; exact sum_fin4_ne_perm hz hzt11 hzt12 hzt21 hzt22 ht _
      have hod_z2 : outDiag4 z2 (layerOf L z2) = cDiagTo4 z1 (layerOf L z2) + cDiagTo4 t1 (layerOf L z2) + cDiagTo4 t2 (layerOf L z2) := by
        unfold outDiag4; exact sum_fin4_ne_perm hz.symm hzt21 hzt22 hzt11 hzt12 ht _
      omega
    · rw [hw1e] at hco1; rw [hw2e] at hco2; omega

theorem H43_elim_3333 {L : List (State 4 3)} (hnd : L.Nodup)
    (hcov : ∀ v : State 4 3, ∃ c ∈ L, closedNb43b c v = true)
    (hk0 : (layerOf L ⟨0, by decide⟩).length = 3) (hk1 : (layerOf L ⟨1, by decide⟩).length = 3)
    (hk2 : (layerOf L ⟨2, by decide⟩).length = 3) (hk3 : (layerOf L ⟨3, by decide⟩).length = 3) :
    False := by
  let z0 : Fin 4 := ⟨0, by decide⟩
  let z1 : Fin 4 := ⟨1, by decide⟩
  let z2 : Fin 4 := ⟨2, by decide⟩
  let z3 : Fin 4 := ⟨3, by decide⟩
  obtain ⟨hle0, _, heq0⟩ := H43_layer_k3 hnd hcov z0 hk0
  obtain ⟨hle1, _, heq1⟩ := H43_layer_k3 hnd hcov z1 hk1
  obtain ⟨hle2, _, heq2⟩ := H43_layer_k3 hnd hcov z2 hk2
  obtain ⟨hle3, _, heq3⟩ := H43_layer_k3 hnd hcov z3 hk3
  obtain ⟨hgd, hgo⟩ := H43_global_sums (a := z0) (b := z1) (c := z2) (d := z3)
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) hcov
  have hd0 : outDiag4 z0 (layerOf L z0) + outOff4 z0 (layerOf L z0) =
      uncDiag4 z0 (layerOf L z0) + uncOff4 z0 (layerOf L z0) := by omega
  have hd1 : outDiag4 z1 (layerOf L z1) + outOff4 z1 (layerOf L z1) =
      uncDiag4 z1 (layerOf L z1) + uncOff4 z1 (layerOf L z1) := by omega
  have hd2 : outDiag4 z2 (layerOf L z2) + outOff4 z2 (layerOf L z2) =
      uncDiag4 z2 (layerOf L z2) + uncOff4 z2 (layerOf L z2) := by omega
  have hd3 : outDiag4 z3 (layerOf L z3) + outOff4 z3 (layerOf L z3) =
      uncDiag4 z3 (layerOf L z3) + uncOff4 z3 (layerOf L z3) := by omega
  rcases heq0 hd0 with h0_1 | h0_2 <;>
  rcases heq1 hd1 with h1_1 | h1_2 <;>
  rcases heq2 hd2 with h2_1 | h2_2 <;>
  rcases heq3 hd3 with h3_1 | h3_2
  all_goals try omega
  · exact H43_elim_3333_pair hnd hcov (z1 := z0) (z2 := z1) (t1 := z2) (t2 := z3)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) h0_1 h1_1 h2_2 h3_2
  · exact H43_elim_3333_pair hnd hcov (z1 := z0) (z2 := z2) (t1 := z1) (t2 := z3)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) h0_1 h2_1 h1_2 h3_2
  · exact H43_elim_3333_pair hnd hcov (z1 := z0) (z2 := z3) (t1 := z1) (t2 := z2)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) h0_1 h3_1 h1_2 h2_2
  · exact H43_elim_3333_pair hnd hcov (z1 := z1) (z2 := z2) (t1 := z0) (t2 := z3)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) h1_1 h2_1 h0_2 h3_2
  · exact H43_elim_3333_pair hnd hcov (z1 := z1) (z2 := z3) (t1 := z0) (t2 := z2)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) h1_1 h3_1 h0_2 h2_2
  · exact H43_elim_3333_pair hnd hcov (z1 := z2) (z2 := z3) (t1 := z0) (t2 := z1)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) h2_1 h3_1 h0_2 h1_2

theorem H43_layer_diff_le {L : List (State 4 3)} (hnd : L.Nodup)
    (hcov : ∀ v : State 4 3, ∃ c ∈ L, closedNb43b c v = true) (z : Fin 4) :
    let k := (layerOf L z).length
    2 ≤ k ∧
    (k = 2 → outDiag4 z (layerOf L z) + outOff4 z (layerOf L z) + 4 ≤
      uncDiag4 z (layerOf L z) + uncOff4 z (layerOf L z)) ∧
    (k = 3 → outDiag4 z (layerOf L z) + outOff4 z (layerOf L z) ≤
      uncDiag4 z (layerOf L z) + uncOff4 z (layerOf L z)) ∧
    (k = 4 → outDiag4 z (layerOf L z) + outOff4 z (layerOf L z) ≤
      6 + uncDiag4 z (layerOf L z) + uncOff4 z (layerOf L z)) ∧
    (5 ≤ k → outDiag4 z (layerOf L z) + outOff4 z (layerOf L z) ≤
      k + 2 + uncDiag4 z (layerOf L z) + uncOff4 z (layerOf L z)) := by
  refine ⟨H43_layer_ge_two hnd hcov z, ?_, ?_, ?_, ?_⟩
  · intro hk2; obtain ⟨hod, hoo, hud, huo, _⟩ := H43_layer_k2 hnd hcov z hk2; omega
  · intro hk3; exact (H43_layer_k3 hnd hcov z hk3).1
  · intro hk4; exact (H43_layer_k4 hnd hcov z hk4).1
  · intro _; have := H43_layer_ge5 hnd hcov z; omega

theorem H43_layer_le_4k_sub12 {L : List (State 4 3)} (hnd : L.Nodup)
    (hcov : ∀ v : State 4 3, ∃ c ∈ L, closedNb43b c v = true) (z : Fin 4)
    (hle3 : (layerOf L z).length ≤ 3) :
    outDiag4 z (layerOf L z) + outOff4 z (layerOf L z) + 12 ≤
      uncDiag4 z (layerOf L z) + uncOff4 z (layerOf L z) + 4 * (layerOf L z).length := by
  obtain ⟨hge2, hk2, hk3, _, _⟩ := H43_layer_diff_le hnd hcov z
  rcases (show (layerOf L z).length = 2 ∨ (layerOf L z).length = 3 by omega) with h2 | h3
  · have := hk2 h2; omega
  · have := hk3 h3; omega

theorem H43_elim_layer_ge5 {L : List (State 4 3)} (hnd : L.Nodup)
    (hcov : ∀ v : State 4 3, ∃ c ∈ L, closedNb43b c v = true)
    {a b c d : Fin 4} (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d)
    (hsum : (layerOf L a).length + (layerOf L b).length +
            (layerOf L c).length + (layerOf L d).length ≤ 12) :
    (layerOf L a).length ≤ 4 := by
  apply Classical.byContradiction
  intro h5
  have hage : 5 ≤ (layerOf L a).length := by omega
  have hb2 := H43_layer_ge_two hnd hcov b
  have hc2 := H43_layer_ge_two hnd hcov c
  have hd2 := H43_layer_ge_two hnd hcov d
  have hb3 := H43_layer_le_4k_sub12 hnd hcov b (by omega)
  have hc3 := H43_layer_le_4k_sub12 hnd hcov c (by omega)
  have hd3 := H43_layer_le_4k_sub12 hnd hcov d (by omega)
  have ha := H43_layer_ge5 hnd hcov a
  obtain ⟨hgd, hgo⟩ := H43_global_sums hab hac had hbc hbd hcd hcov
  omega

def layerPen (k : Nat) : Nat := if k == 2 then 0 else if k == 3 then 4 else 10

def isValid234Tuple (a b c d : Nat) : Bool :=
  (a == 2 && b == 2 && c == 4 && d == 4) || (a == 2 && c == 2 && b == 4 && d == 4) ||
  (a == 2 && d == 2 && b == 4 && c == 4) || (b == 2 && c == 2 && a == 4 && d == 4) ||
  (b == 2 && d == 2 && a == 4 && c == 4) || (c == 2 && d == 2 && a == 4 && b == 4) ||
  (a == 2 && b == 3 && c == 3 && d == 4) || (a == 2 && b == 3 && d == 3 && c == 4) ||
  (a == 2 && c == 3 && d == 3 && b == 4) || (b == 2 && a == 3 && c == 3 && d == 4) ||
  (b == 2 && a == 3 && d == 3 && c == 4) || (b == 2 && c == 3 && d == 3 && a == 4) ||
  (c == 2 && a == 3 && b == 3 && d == 4) || (c == 2 && a == 3 && d == 3 && b == 4) ||
  (c == 2 && b == 3 && d == 3 && a == 4) || (d == 2 && a == 3 && b == 3 && c == 4) ||
  (d == 2 && a == 3 && c == 3 && b == 4) || (d == 2 && b == 3 && c == 3 && a == 4) ||
  (a == 3 && b == 3 && c == 3 && d == 3)

theorem fast_sum12_234 :
    ([2, 3, 4].all fun a => [2, 3, 4].all fun b => [2, 3, 4].all fun c => [2, 3, 4].all fun d =>
      !(decide (a + b + c + d ≤ 12) && decide (16 ≤ layerPen a + layerPen b + layerPen c + layerPen d)) ||
      isValid234Tuple a b c d) = true := by rfl

theorem sum12_classify {k0 k1 k2 k3 u0 u1 u2 u3 o0 o1 o2 o3 : Nat}
    (hk0 : k0 = 2 ∨ k0 = 3 ∨ k0 = 4) (hk1 : k1 = 2 ∨ k1 = 3 ∨ k1 = 4)
    (hk2 : k2 = 2 ∨ k2 = 3 ∨ k2 = 4) (hk3 : k3 = 2 ∨ k3 = 3 ∨ k3 = 4)
    (hsum : k0 + k1 + k2 + k3 ≤ 12) (hcons : u0 + u1 + u2 + u3 ≤ o0 + o1 + o2 + o3)
    (h0 : (k0 = 2 → o0 + 4 ≤ u0) ∧ (k0 = 3 → o0 ≤ u0) ∧ (k0 = 4 → o0 ≤ u0 + 6))
    (h1 : (k1 = 2 → o1 + 4 ≤ u1) ∧ (k1 = 3 → o1 ≤ u1) ∧ (k1 = 4 → o1 ≤ u1 + 6))
    (h2 : (k2 = 2 → o2 + 4 ≤ u2) ∧ (k2 = 3 → o2 ≤ u2) ∧ (k2 = 4 → o2 ≤ u2 + 6))
    (h3 : (k3 = 2 → o3 + 4 ≤ u3) ∧ (k3 = 3 → o3 ≤ u3) ∧ (k3 = 4 → o3 ≤ u3 + 6)) :
    (k0 = 2 ∧ k1 = 2 ∧ k2 = 4 ∧ k3 = 4) ∨ (k0 = 2 ∧ k2 = 2 ∧ k1 = 4 ∧ k3 = 4) ∨
    (k0 = 2 ∧ k3 = 2 ∧ k1 = 4 ∧ k2 = 4) ∨ (k1 = 2 ∧ k2 = 2 ∧ k0 = 4 ∧ k3 = 4) ∨
    (k1 = 2 ∧ k3 = 2 ∧ k0 = 4 ∧ k2 = 4) ∨ (k2 = 2 ∧ k3 = 2 ∧ k0 = 4 ∧ k1 = 4) ∨
    (k0 = 2 ∧ k1 = 3 ∧ k2 = 3 ∧ k3 = 4) ∨ (k0 = 2 ∧ k1 = 3 ∧ k3 = 3 ∧ k2 = 4) ∨
    (k0 = 2 ∧ k2 = 3 ∧ k3 = 3 ∧ k1 = 4) ∨ (k1 = 2 ∧ k0 = 3 ∧ k2 = 3 ∧ k3 = 4) ∨
    (k1 = 2 ∧ k0 = 3 ∧ k3 = 3 ∧ k2 = 4) ∨ (k1 = 2 ∧ k2 = 3 ∧ k3 = 3 ∧ k0 = 4) ∨
    (k2 = 2 ∧ k0 = 3 ∧ k1 = 3 ∧ k3 = 4) ∨ (k2 = 2 ∧ k0 = 3 ∧ k3 = 3 ∧ k1 = 4) ∨
    (k2 = 2 ∧ k1 = 3 ∧ k3 = 3 ∧ k0 = 4) ∨ (k3 = 2 ∧ k0 = 3 ∧ k1 = 3 ∧ k2 = 4) ∨
    (k3 = 2 ∧ k0 = 3 ∧ k2 = 3 ∧ k1 = 4) ∨ (k3 = 2 ∧ k1 = 3 ∧ k2 = 3 ∧ k0 = 4) ∨
    (k0 = 3 ∧ k1 = 3 ∧ k2 = 3 ∧ k3 = 3) := by
  have c_bound : ∀ k o u, (k = 2 → o + 4 ≤ u) → (k = 3 → o ≤ u) → (k = 4 → o ≤ u + 6) →
      (k = 2 ∨ k = 3 ∨ k = 4) → o + 4 ≤ u + layerPen k := by
    intro k o u ha hb hc hcases
    rcases hcases with rfl | rfl | rfl
    · exact ha rfl
    · have := hb rfl; dsimp [layerPen]; omega
    · have := hc rfl; dsimp [layerPen]; omega
  have d0 := c_bound k0 o0 u0 h0.1 h0.2.1 h0.2.2 hk0
  have d1 := c_bound k1 o1 u1 h1.1 h1.2.1 h1.2.2 hk1
  have d2 := c_bound k2 o2 u2 h2.1 h2.2.1 h2.2.2 hk2
  have d3 := c_bound k3 o3 u3 h3.1 h3.2.1 h3.2.2 hk3
  have h16 : 16 ≤ layerPen k0 + layerPen k1 + layerPen k2 + layerPen k3 := by omega
  have mem234 : ∀ k, k = 2 ∨ k = 3 ∨ k = 4 → k ∈ [2, 3, 4] := fun k hk => by
    simp only [List.mem_cons, List.not_mem_nil, or_false]; exact hk
  have hv := List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp
    fast_sum12_234 k0 (mem234 k0 hk0)) k1 (mem234 k1 hk1)) k2 (mem234 k2 hk2)) k3 (mem234 k3 hk3)
  rw [decide_eq_true hsum, decide_eq_true h16] at hv
  simp only [Bool.and_true, Bool.not_true, Bool.false_or] at hv
  simpa only [isValid234Tuple, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, or_assoc, and_assoc] using hv

theorem H43_dom_lower_bound_nodup {L : List (State 4 3)} (hnd : L.Nodup)
    (hcov : ∀ v : State 4 3, ∃ c ∈ L, closedNb43b c v = true) :
    13 ≤ L.length := by
  apply Classical.byContradiction
  intro hlt
  have hle12 : L.length ≤ 12 := by omega
  have hsum := layerOf_sum_length L
  have hfr : List.finRange 4 = [⟨0, by decide⟩, ⟨1, by decide⟩, ⟨2, by decide⟩, ⟨3, by decide⟩] := rfl
  rw [hfr] at hsum; simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] at hsum
  let z0 : Fin 4 := ⟨0, by decide⟩
  let z1 : Fin 4 := ⟨1, by decide⟩
  let z2 : Fin 4 := ⟨2, by decide⟩
  let z3 : Fin 4 := ⟨3, by decide⟩
  obtain ⟨k0ge, hd0_2, hd0_3, hd0_4, _⟩ := H43_layer_diff_le hnd hcov z0
  obtain ⟨k1ge, hd1_2, hd1_3, hd1_4, _⟩ := H43_layer_diff_le hnd hcov z1
  obtain ⟨k2ge, hd2_2, hd2_3, hd2_4, _⟩ := H43_layer_diff_le hnd hcov z2
  obtain ⟨k3ge, hd3_2, hd3_3, hd3_4, _⟩ := H43_layer_diff_le hnd hcov z3
  obtain ⟨hgd, hgo⟩ := H43_global_sums (a := z0) (b := z1) (c := z2) (d := z3)
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) hcov
  have hsum12 : (layerOf L z0).length + (layerOf L z1).length +
      (layerOf L z2).length + (layerOf L z3).length ≤ 12 := by
    change (layerOf L ⟨0, by decide⟩).length + (layerOf L ⟨1, by decide⟩).length +
      (layerOf L ⟨2, by decide⟩).length + (layerOf L ⟨3, by decide⟩).length ≤ 12
    omega
  have hb0 := H43_elim_layer_ge5 hnd hcov (a := z0) (b := z1) (c := z2) (d := z3)
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by omega)
  have hb1 := H43_elim_layer_ge5 hnd hcov (a := z1) (b := z0) (c := z2) (d := z3)
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by omega)
  have hb2 := H43_elim_layer_ge5 hnd hcov (a := z2) (b := z0) (c := z1) (d := z3)
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by omega)
  have hb3 := H43_elim_layer_ge5 hnd hcov (a := z3) (b := z0) (c := z1) (d := z2)
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by omega)
  have hcl := sum12_classify
    (show (layerOf L z0).length = 2 ∨ (layerOf L z0).length = 3 ∨ (layerOf L z0).length = 4 by omega)
    (show (layerOf L z1).length = 2 ∨ (layerOf L z1).length = 3 ∨ (layerOf L z1).length = 4 by omega)
    (show (layerOf L z2).length = 2 ∨ (layerOf L z2).length = 3 ∨ (layerOf L z2).length = 4 by omega)
    (show (layerOf L z3).length = 2 ∨ (layerOf L z3).length = 3 ∨ (layerOf L z3).length = 4 by omega)
    hsum12 (by omega)
    ⟨hd0_2, hd0_3, fun h => by have := hd0_4 h; omega⟩
    ⟨hd1_2, hd1_3, fun h => by have := hd1_4 h; omega⟩
    ⟨hd2_2, hd2_3, fun h => by have := hd2_4 h; omega⟩
    ⟨hd3_2, hd3_3, fun h => by have := hd3_4 h; omega⟩
  rcases hcl with ⟨k0, k1, k2, k3⟩ | ⟨k0, k2, k1, k3⟩ | ⟨k0, k3, k1, k2⟩ | ⟨k1, k2, k0, k3⟩ |
    ⟨k1, k3, k0, k2⟩ | ⟨k2, k3, k0, k1⟩ |
    ⟨k0, k1, k2, k3⟩ | ⟨k0, k1, k3, k2⟩ | ⟨k0, k2, k3, k1⟩ | ⟨k1, k0, k2, k3⟩ |
    ⟨k1, k0, k3, k2⟩ | ⟨k1, k2, k3, k0⟩ | ⟨k2, k0, k1, k3⟩ | ⟨k2, k0, k3, k1⟩ |
    ⟨k2, k1, k3, k0⟩ | ⟨k3, k0, k1, k2⟩ | ⟨k3, k0, k2, k1⟩ | ⟨k3, k1, k2, k0⟩ |
    ⟨k0, k1, k2, k3⟩
  -- (2, 2, 4, 4) permutations (6)
  · exact H43_elim_2244 hnd hcov (u1 := z0) (u2 := z1) (v1 := z2) (v2 := z3)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) k0 k1 k2 k3
  · exact H43_elim_2244 hnd hcov (u1 := z0) (u2 := z2) (v1 := z1) (v2 := z3)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) k0 k2 k1 k3
  · exact H43_elim_2244 hnd hcov (u1 := z0) (u2 := z3) (v1 := z1) (v2 := z2)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) k0 k3 k1 k2
  · exact H43_elim_2244 hnd hcov (u1 := z1) (u2 := z2) (v1 := z0) (v2 := z3)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) k1 k2 k0 k3
  · exact H43_elim_2244 hnd hcov (u1 := z1) (u2 := z3) (v1 := z0) (v2 := z2)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) k1 k3 k0 k2
  · exact H43_elim_2244 hnd hcov (u1 := z2) (u2 := z3) (v1 := z0) (v2 := z1)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) k2 k3 k0 k1
  -- (2, 3, 3, 4) permutations (12)
  · exact H43_elim_2334 hnd hcov (u := z0) (t1 := z1) (t2 := z2) (v := z3)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) k0 k1 k2 k3
  · exact H43_elim_2334 hnd hcov (u := z0) (t1 := z1) (t2 := z3) (v := z2)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) k0 k1 k3 k2
  · exact H43_elim_2334 hnd hcov (u := z0) (t1 := z2) (t2 := z3) (v := z1)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) k0 k2 k3 k1
  · exact H43_elim_2334 hnd hcov (u := z1) (t1 := z0) (t2 := z2) (v := z3)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) k1 k0 k2 k3
  · exact H43_elim_2334 hnd hcov (u := z1) (t1 := z0) (t2 := z3) (v := z2)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) k1 k0 k3 k2
  · exact H43_elim_2334 hnd hcov (u := z1) (t1 := z2) (t2 := z3) (v := z0)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) k1 k2 k3 k0
  · exact H43_elim_2334 hnd hcov (u := z2) (t1 := z0) (t2 := z1) (v := z3)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) k2 k0 k1 k3
  · exact H43_elim_2334 hnd hcov (u := z2) (t1 := z0) (t2 := z3) (v := z1)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) k2 k0 k3 k1
  · exact H43_elim_2334 hnd hcov (u := z2) (t1 := z1) (t2 := z3) (v := z0)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) k2 k1 k3 k0
  · exact H43_elim_2334 hnd hcov (u := z3) (t1 := z0) (t2 := z1) (v := z2)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) k3 k0 k1 k2
  · exact H43_elim_2334 hnd hcov (u := z3) (t1 := z0) (t2 := z2) (v := z1)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) k3 k0 k2 k1
  · exact H43_elim_2334 hnd hcov (u := z3) (t1 := z1) (t2 := z2) (v := z0)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) k3 k1 k2 k0
  -- (3, 3, 3, 3) (1)
  · exact H43_elim_3333 hnd hcov k0 k1 k2 k3

/-- Lower bound `13 ≤ γ(H_4^3)`: no subset of `≤ 12` vertices dominates `H_4^3`. -/
theorem H43_dom_lower_bound :
    ∀ L : List (State 4 3), IsDomList (HanoiAdj (p := 4) (n := 3)) L → 13 ≤ L.length := by
  intro L hL
  have h13 := H43_dom_lower_bound_nodup (dedupList_nodup L) (H43_dom_covers_closedNb43b hL)
  exact Nat.le_trans h13 (dedupList_length_le L)

/-! ### 1.9d Kernel-checked `WTree` dominating-set witnesses and `n`-lifting -/

inductive WTree (α : Type) where
  | empty : WTree α
  | leaf : α → WTree α
  | node : Nat → WTree α → WTree α → WTree α

def wGet {α : Type} : WTree α → Nat → Option α
  | .empty, _ => none
  | .leaf x, 0 => some x
  | .leaf _, _ + 1 => none
  | .node n l r, i => if i < n then wGet l i else wGet r (i - n)

def wToList {α : Type} : WTree α → List α
  | .empty => []
  | .leaf x => [x]
  | .node _ l r => wToList l ++ wToList r

theorem wGet_mem_toList {α : Type} : ∀ (t : WTree α) (i : Nat) (x : α),
    wGet t i = some x → x ∈ wToList t
  | .empty, _, _, h => by simp [wGet] at h
  | .leaf y, 0, x, h => by
      simp [wGet] at h; subst h; simp [wToList]
  | .leaf _, _ + 1, _, h => by simp [wGet] at h
  | .node n l r, i, x, h => by
      unfold wGet at h
      unfold wToList
      by_cases hi : i < n
      · simp only [hi, ite_true] at h
        exact List.mem_append.mpr (Or.inl (wGet_mem_toList l i x h))
      · simp only [hi, ite_false] at h
        exact List.mem_append.mpr (Or.inr (wGet_mem_toList r (i - n) x h))

def isClosedNb3b (u0 u1 u2 v0 v1 v2 : Nat) : Bool :=
  (u0 == v0 && u1 == v1 && u2 == v2) ||
  (u0 != v0 && u1 == v1 && u2 == v2) ||
  (u1 != v1 && u0 == v0 && u2 == v2 && u0 != u1 && u0 != v1) ||
  (u2 != v2 && u0 == v0 && u1 == v1 && u0 != u2 && u1 != u2 && u0 != v2 && u1 != v2)

theorem mk3_closedNb_of_isClosedNb3b {p : Nat} (hp : 0 < p) {u0 u1 u2 : Nat}
    (_hu0 : u0 < p) (hu1 : u1 < p) (hu2 : u2 < p)
    (v : State p 3)
    (hcb : isClosedNb3b u0 u1 u2 (v ⟨0, by decide⟩).val (v ⟨1, by decide⟩).val (v ⟨2, by decide⟩).val = true) :
    ClosedNb (HanoiAdj (p := p) (n := 3)) (mk3 hp (u0, u1, u2)) v := by
  simp only [isClosedNb3b, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, bne_iff_ne] at hcb
  rcases hcb with (((⟨⟨h0, h1⟩, h2⟩ | ⟨⟨_, h1⟩, h2⟩) | ⟨⟨⟨⟨h1, h0⟩, h2⟩, h01⟩, h0v⟩) |
      ⟨⟨⟨⟨⟨⟨h2, h0⟩, h1⟩, h02⟩, h12⟩, hv02⟩, hv12⟩)
  · rw [h0, h1, h2]
    left
    funext i
    have hi : i.val = 0 ∨ i.val = 1 ∨ i.val = 2 := by have := i.isLt; omega
    rcases hi with e | e | e
    · have : i = ⟨0, by decide⟩ := Fin.ext e; rw [this]; exact Fin.ext (fp_val hp (v ⟨0, by decide⟩).isLt)
    · have : i = ⟨1, by decide⟩ := Fin.ext e; rw [this]; exact Fin.ext (fp_val hp (v ⟨1, by decide⟩).isLt)
    · have : i = ⟨2, by decide⟩ := Fin.ext e; rw [this]; exact Fin.ext (fp_val hp (v ⟨2, by decide⟩).isLt)
  · rw [h1, h2]; exact mk3_cover_d0 hp u0 v
  · rw [h0, h2]; exact mk3_cover_d1 hp u1 hu1 v (by rw [← h0]; exact h01) (by rw [← h0]; exact h0v)
  · rw [h0, h1]; exact mk3_cover_d2 hp u2 hu2 v (by rw [← h0]; exact h02) (by rw [← h1]; exact h12) (by rw [← h0]; exact hv02) (by rw [← h1]; exact hv12)

def checkCols3 (D : WTree (Nat × Nat × Nat)) (p a b c : Nat) : List Nat → Bool
  | [] => decide (c = p)
  | idx :: rest =>
      (match wGet D idx with
       | none => false
       | some t => t.1 < p && t.2.1 < p && t.2.2 < p && isClosedNb3b t.1 t.2.1 t.2.2 a b c) &&
      checkCols3 D p a b (c + 1) rest

theorem checkCols3_sound {D : WTree (Nat × Nat × Nat)} {p a b : Nat} (hp : 0 < p) :
    ∀ (c : Nat) (cols : List Nat) (x : Nat), c ≤ x → x < p →
      checkCols3 D p a b c cols = true →
      ∀ v : State p 3, (v ⟨0, by decide⟩).val = a → (v ⟨1, by decide⟩).val = b →
        (v ⟨2, by decide⟩).val = x →
        ∃ t ∈ wToList D, ClosedNb (HanoiAdj (p := p) (n := 3)) (mk3 hp t) v := by
  intro c cols
  induction cols generalizing c with
  | nil =>
      intro x hcx hxp hchk
      simp only [checkCols3, decide_eq_true_eq] at hchk
      omega
  | cons idx rest ih =>
      intro x hcx hxp hchk v hv0 hv1 hv2
      simp only [checkCols3, Bool.and_eq_true] at hchk
      by_cases heq : x = c
      · subst heq
        cases hg : wGet D idx with
        | none => rw [hg] at hchk; cases hchk.1
        | some t =>
            rw [hg] at hchk
            simp only [Bool.and_eq_true, decide_eq_true_eq] at hchk
            rcases hchk.1 with ⟨⟨⟨hu0, hu1⟩, hu2⟩, hcb⟩
            rw [← hv0, ← hv1, ← hv2] at hcb
            exact ⟨t, wGet_mem_toList D idx t hg,
              mk3_closedNb_of_isClosedNb3b hp hu0 hu1 hu2 v hcb⟩
      · exact ih (c + 1) x (by omega) hxp hchk.2 v hv0 hv1 hv2

def checkRows3 (D : WTree (Nat × Nat × Nat)) (p a b : Nat) : List (List Nat) → Bool
  | [] => decide (b = p)
  | r :: rest => checkCols3 D p a b 0 r && checkRows3 D p a (b + 1) rest

theorem checkRows3_sound {D : WTree (Nat × Nat × Nat)} {p a : Nat} (hp : 0 < p) :
    ∀ (b : Nat) (rows : List (List Nat)) (y : Nat), b ≤ y → y < p →
      checkRows3 D p a b rows = true →
      ∀ v : State p 3, (v ⟨0, by decide⟩).val = a → (v ⟨1, by decide⟩).val = y →
        ∃ t ∈ wToList D, ClosedNb (HanoiAdj (p := p) (n := 3)) (mk3 hp t) v := by
  intro b rows
  induction rows generalizing b with
  | nil =>
      intro y hby hyp hchk
      simp only [checkRows3, decide_eq_true_eq] at hchk
      omega
  | cons r rest ih =>
      intro y hby hyp hchk v hv0 hv1
      simp only [checkRows3, Bool.and_eq_true] at hchk
      by_cases heq : y = b
      · subst heq
        exact checkCols3_sound hp 0 r (v ⟨2, by decide⟩).val (Nat.zero_le _)
          (v ⟨2, by decide⟩).isLt hchk.1 v hv0 hv1 rfl
      · exact ih (b + 1) y (by omega) hyp hchk.2 v hv0 hv1

def mk4 {p : Nat} (hp : 0 < p) (q : Nat × Nat × Nat × Nat) : State p 4 :=
  st4 (fp hp q.1) (fp hp q.2.1) (fp hp q.2.2.1) (fp hp q.2.2.2) (fp hp q.1)

def isClosedNb4b (u0 u1 u2 u3 v0 v1 v2 v3 : Nat) : Bool :=
  (u0 == v0 && u1 == v1 && u2 == v2 && u3 == v3) ||
  (u0 != v0 && u1 == v1 && u2 == v2 && u3 == v3) ||
  (u1 != v1 && u0 == v0 && u2 == v2 && u3 == v3 && u0 != u1 && u0 != v1) ||
  (u2 != v2 && u0 == v0 && u1 == v1 && u3 == v3 && u0 != u2 && u1 != u2 && u0 != v2 && u1 != v2) ||
  (u3 != v3 && u0 == v0 && u1 == v1 && u2 == v2 && u0 != u3 && u1 != u3 && u2 != u3 &&
    u0 != v3 && u1 != v3 && u2 != v3)

theorem mk4_closedNb_of_isClosedNb4b {p : Nat} (hp : 0 < p) {u0 u1 u2 u3 : Nat}
    (hu0 : u0 < p) (hu1 : u1 < p) (hu2 : u2 < p) (hu3 : u3 < p)
    (v : State p 4)
    (hcb : isClosedNb4b u0 u1 u2 u3 (v ⟨0, by decide⟩).val (v ⟨1, by decide⟩).val
      (v ⟨2, by decide⟩).val (v ⟨3, by decide⟩).val = true) :
    ClosedNb (HanoiAdj (p := p) (n := 4)) (mk4 hp (u0, u1, u2, u3)) v := by
  let fu0 : Fin p := fp hp u0; let fu1 : Fin p := fp hp u1
  let fu2 : Fin p := fp hp u2; let fu3 : Fin p := fp hp u3
  have fv0 : fu0.val = u0 := fp_val hp hu0
  have fv1 : fu1.val = u1 := fp_val hp hu1
  have fv2 : fu2.val = u2 := fp_val hp hu2
  have fv3 : fu3.val = u3 := fp_val hp hu3
  have hmk : ∀ i : Fin 4, mk4 hp (u0, u1, u2, u3) i =
      if i.val = 0 then fu0 else if i.val = 1 then fu1 else if i.val = 2 then fu2 else fu3 := by
    intro i
    have hi : i.val = 0 ∨ i.val = 1 ∨ i.val = 2 ∨ i.val = 3 := by have := i.isLt; omega
    rcases hi with e | e | e | e
    · simp [mk4, st4, e, fu0]
    · simp [mk4, st4, e, fu1]
    · simp [mk4, st4, e, fu2]
    · simp [mk4, st4, e, fu3]
  simp only [isClosedNb4b, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, bne_iff_ne] at hcb
  rcases hcb with ((((⟨⟨⟨h0, h1⟩, h2⟩, h3⟩ | ⟨⟨⟨h0, h1⟩, h2⟩, h3⟩) |
      ⟨⟨⟨⟨⟨h1, h0⟩, h2⟩, h3⟩, h01⟩, h0v⟩) |
      ⟨⟨⟨⟨⟨⟨⟨h2, h0⟩, h1⟩, h3⟩, h02⟩, h12⟩, hv02⟩, hv12⟩) |
      ⟨⟨⟨⟨⟨⟨⟨⟨⟨h3, h0⟩, h1⟩, h2⟩, h03⟩, h13⟩, h23⟩, hv03⟩, hv13⟩, hv23⟩)
  · left; funext i
    have hi : i.val = 0 ∨ i.val = 1 ∨ i.val = 2 ∨ i.val = 3 := by have := i.isLt; omega
    rcases hi with e | e | e | e
    · have : i = ⟨0, by decide⟩ := Fin.ext e; rw [this, hmk]; simp; exact Fin.ext (fv0.trans h0)
    · have : i = ⟨1, by decide⟩ := Fin.ext e; rw [this, hmk]; simp; exact Fin.ext (fv1.trans h1)
    · have : i = ⟨2, by decide⟩ := Fin.ext e; rw [this, hmk]; simp; exact Fin.ext (fv2.trans h2)
    · have : i = ⟨3, by decide⟩ := Fin.ext e; rw [this, hmk]; simp; exact Fin.ext (fv3.trans h3)
  · right; refine ⟨⟨0, by decide⟩, fun e => h0 (by have hv := congrArg Fin.val e; change (st4 fu0 fu1 fu2 fu3 fu0 ⟨0, by decide⟩).val = _ at hv; rw [st4_at_0 rfl, fv0] at hv; exact hv),
      fun i hi => ?_, fun j hj => absurd hj (Nat.not_lt_zero _)⟩
    have hi' : i.val = 1 ∨ i.val = 2 ∨ i.val = 3 := by
      have hn : i.val ≠ 0 := fun e => hi (Fin.ext e); have := i.isLt; omega
    rcases hi' with e | e | e
    · have : i = ⟨1, by decide⟩ := Fin.ext e; rw [this, hmk]; simp; exact Fin.ext (fv1.trans h1)
    · have : i = ⟨2, by decide⟩ := Fin.ext e; rw [this, hmk]; simp; exact Fin.ext (fv2.trans h2)
    · have : i = ⟨3, by decide⟩ := Fin.ext e; rw [this, hmk]; simp; exact Fin.ext (fv3.trans h3)
  · right; refine ⟨⟨1, by decide⟩, fun e => h1 (by have hv := congrArg Fin.val e; change (st4 fu0 fu1 fu2 fu3 fu0 ⟨1, by decide⟩).val = _ at hv; rw [st4_at_1 rfl, fv1] at hv; exact hv),
      fun i hi => ?_, fun j hj => ?_⟩
    · have hi' : i.val = 0 ∨ i.val = 2 ∨ i.val = 3 := by
        have hn : i.val ≠ 1 := fun e => hi (Fin.ext e); have := i.isLt; omega
      rcases hi' with e | e | e
      · have : i = ⟨0, by decide⟩ := Fin.ext e; rw [this, hmk]; simp; exact Fin.ext (fv0.trans h0)
      · have : i = ⟨2, by decide⟩ := Fin.ext e; rw [this, hmk]; simp; exact Fin.ext (fv2.trans h2)
      · have : i = ⟨3, by decide⟩ := Fin.ext e; rw [this, hmk]; simp; exact Fin.ext (fv3.trans h3)
    · have hj0 : j = ⟨0, by decide⟩ := Fin.ext (Nat.eq_zero_of_le_zero (Nat.le_of_lt_succ hj))
      rw [hj0, hmk ⟨0, by decide⟩, hmk ⟨1, by decide⟩]; simp
      exact ⟨fun e => h01 (by have := congrArg Fin.val e; rwa [fv0, fv1] at this),
             fun e => h0v (by have := congrArg Fin.val e; rwa [fv0] at this)⟩
  · right; refine ⟨⟨2, by decide⟩, fun e => h2 (by have hv := congrArg Fin.val e; change (st4 fu0 fu1 fu2 fu3 fu0 ⟨2, by decide⟩).val = _ at hv; rw [st4_at_2 rfl, fv2] at hv; exact hv),
      fun i hi => ?_, fun j hj => ?_⟩
    · have hi' : i.val = 0 ∨ i.val = 1 ∨ i.val = 3 := by
        have hn : i.val ≠ 2 := fun e => hi (Fin.ext e); have := i.isLt; omega
      rcases hi' with e | e | e
      · have : i = ⟨0, by decide⟩ := Fin.ext e; rw [this, hmk]; simp; exact Fin.ext (fv0.trans h0)
      · have : i = ⟨1, by decide⟩ := Fin.ext e; rw [this, hmk]; simp; exact Fin.ext (fv1.trans h1)
      · have : i = ⟨3, by decide⟩ := Fin.ext e; rw [this, hmk]; simp; exact Fin.ext (fv3.trans h3)
    · have hj' : j.val = 0 ∨ j.val = 1 := by change j.val < 2 at hj; omega
      rcases hj' with e | e
      · have : j = ⟨0, by decide⟩ := Fin.ext e; rw [this, hmk, hmk]; simp
        exact ⟨fun e => h02 (by have := congrArg Fin.val e; rwa [fv0, fv2] at this),
               fun e => hv02 (by have := congrArg Fin.val e; rwa [fv0] at this)⟩
      · have : j = ⟨1, by decide⟩ := Fin.ext e; rw [this, hmk, hmk]; simp
        exact ⟨fun e => h12 (by have := congrArg Fin.val e; rwa [fv1, fv2] at this),
               fun e => hv12 (by have := congrArg Fin.val e; rwa [fv1] at this)⟩
  · right; refine ⟨⟨3, by decide⟩, fun e => h3 (by have hv := congrArg Fin.val e; change (st4 fu0 fu1 fu2 fu3 fu0 ⟨3, by decide⟩).val = _ at hv; rw [st4_at_3 rfl, fv3] at hv; exact hv),
      fun i hi => ?_, fun j hj => ?_⟩
    · have hi' : i.val = 0 ∨ i.val = 1 ∨ i.val = 2 := by
        have hn : i.val ≠ 3 := fun e => hi (Fin.ext e); have := i.isLt; omega
      rcases hi' with e | e | e
      · have : i = ⟨0, by decide⟩ := Fin.ext e; rw [this, hmk]; simp; exact Fin.ext (fv0.trans h0)
      · have : i = ⟨1, by decide⟩ := Fin.ext e; rw [this, hmk]; simp; exact Fin.ext (fv1.trans h1)
      · have : i = ⟨2, by decide⟩ := Fin.ext e; rw [this, hmk]; simp; exact Fin.ext (fv2.trans h2)
    · have hj' : j.val = 0 ∨ j.val = 1 ∨ j.val = 2 := by change j.val < 3 at hj; omega
      rcases hj' with e | e | e
      · have : j = ⟨0, by decide⟩ := Fin.ext e; rw [this, hmk, hmk]; simp
        exact ⟨fun e => h03 (by have := congrArg Fin.val e; rwa [fv0, fv3] at this),
               fun e => hv03 (by have := congrArg Fin.val e; rwa [fv0] at this)⟩
      · have : j = ⟨1, by decide⟩ := Fin.ext e; rw [this, hmk, hmk]; simp
        exact ⟨fun e => h13 (by have := congrArg Fin.val e; rwa [fv1, fv3] at this),
               fun e => hv13 (by have := congrArg Fin.val e; rwa [fv1] at this)⟩
      · have : j = ⟨2, by decide⟩ := Fin.ext e; rw [this, hmk, hmk]; simp
        exact ⟨fun e => h23 (by have := congrArg Fin.val e; rwa [fv2, fv3] at this),
               fun e => hv23 (by have := congrArg Fin.val e; rwa [fv2] at this)⟩

def checkD3s4 (D : WTree (Nat × Nat × Nat × Nat)) (p a b c d : Nat) : List Nat → Bool
  | [] => decide (d = p)
  | idx :: rest =>
      (match wGet D idx with
       | none => false
       | some t => t.1 < p && t.2.1 < p && t.2.2.1 < p && t.2.2.2 < p &&
           isClosedNb4b t.1 t.2.1 t.2.2.1 t.2.2.2 a b c d) &&
      checkD3s4 D p a b c (d + 1) rest

theorem checkD3s4_sound {D : WTree (Nat × Nat × Nat × Nat)} {p a b c : Nat} (hp : 0 < p) :
    ∀ (d : Nat) (ds : List Nat) (x : Nat), d ≤ x → x < p →
      checkD3s4 D p a b c d ds = true →
      ∀ v : State p 4, (v ⟨0, by decide⟩).val = a → (v ⟨1, by decide⟩).val = b →
        (v ⟨2, by decide⟩).val = c → (v ⟨3, by decide⟩).val = x →
        ∃ t ∈ wToList D, ClosedNb (HanoiAdj (p := p) (n := 4)) (mk4 hp t) v := by
  intro d ds
  induction ds generalizing d with
  | nil =>
      intro x hdx hxp hchk
      simp only [checkD3s4, decide_eq_true_eq] at hchk; omega
  | cons idx rest ih =>
      intro x hdx hxp hchk v hv0 hv1 hv2 hv3
      simp only [checkD3s4, Bool.and_eq_true] at hchk
      by_cases heq : x = d
      · subst heq
        cases hg : wGet D idx with
        | none => rw [hg] at hchk; cases hchk.1
        | some t =>
            rw [hg] at hchk
            simp only [Bool.and_eq_true, decide_eq_true_eq] at hchk
            rcases hchk.1 with ⟨⟨⟨⟨hu0, hu1⟩, hu2⟩, hu3⟩, hcb⟩
            rw [← hv0, ← hv1, ← hv2, ← hv3] at hcb
            exact ⟨t, wGet_mem_toList D idx t hg,
              mk4_closedNb_of_isClosedNb4b hp hu0 hu1 hu2 hu3 v hcb⟩
      · exact ih (d + 1) x (by omega) hxp hchk.2 v hv0 hv1 hv2 hv3

def checkD2s4 (D : WTree (Nat × Nat × Nat × Nat)) (p a b c : Nat) : List (List Nat) → Bool
  | [] => decide (c = p)
  | ds :: rest => checkD3s4 D p a b c 0 ds && checkD2s4 D p a b (c + 1) rest

theorem checkD2s4_sound {D : WTree (Nat × Nat × Nat × Nat)} {p a b : Nat} (hp : 0 < p) :
    ∀ (c : Nat) (cs : List (List Nat)) (y : Nat), c ≤ y → y < p →
      checkD2s4 D p a b c cs = true →
      ∀ v : State p 4, (v ⟨0, by decide⟩).val = a → (v ⟨1, by decide⟩).val = b →
        (v ⟨2, by decide⟩).val = y →
        ∃ t ∈ wToList D, ClosedNb (HanoiAdj (p := p) (n := 4)) (mk4 hp t) v := by
  intro c cs
  induction cs generalizing c with
  | nil =>
      intro y hcy hyp hchk
      simp only [checkD2s4, decide_eq_true_eq] at hchk; omega
  | cons ds rest ih =>
      intro y hcy hyp hchk v hv0 hv1 hv2
      simp only [checkD2s4, Bool.and_eq_true] at hchk
      by_cases heq : y = c
      · subst heq
        exact checkD3s4_sound hp 0 ds (v ⟨3, by decide⟩).val (Nat.zero_le _)
          (v ⟨3, by decide⟩).isLt hchk.1 v hv0 hv1 hv2 rfl
      · exact ih (c + 1) y (by omega) hyp hchk.2 v hv0 hv1 hv2

def checkD1s4 (D : WTree (Nat × Nat × Nat × Nat)) (p a b : Nat) : List (List (List Nat)) → Bool
  | [] => decide (b = p)
  | cs :: rest => checkD2s4 D p a b 0 cs && checkD1s4 D p a (b + 1) rest

theorem checkD1s4_sound {D : WTree (Nat × Nat × Nat × Nat)} {p a : Nat} (hp : 0 < p) :
    ∀ (b : Nat) (bs : List (List (List Nat))) (z : Nat), b ≤ z → z < p →
      checkD1s4 D p a b bs = true →
      ∀ v : State p 4, (v ⟨0, by decide⟩).val = a → (v ⟨1, by decide⟩).val = z →
        ∃ t ∈ wToList D, ClosedNb (HanoiAdj (p := p) (n := 4)) (mk4 hp t) v := by
  intro b bs
  induction bs generalizing b with
  | nil =>
      intro z hbz hzp hchk
      simp only [checkD1s4, decide_eq_true_eq] at hchk; omega
  | cons cs rest ih =>
      intro z hbz hzp hchk v hv0 hv1
      simp only [checkD1s4, Bool.and_eq_true] at hchk
      by_cases heq : z = b
      · subst heq
        exact checkD2s4_sound hp 0 cs (v ⟨2, by decide⟩).val (Nat.zero_le _)
          (v ⟨2, by decide⟩).isLt hchk.1 v hv0 hv1 rfl
      · exact ih (b + 1) z (by omega) hzp hchk.2 v hv0 hv1

def liftDom3 {p : Nat} (L3 : List (State p 3)) (n : Nat) : List (State p n) :=
  (allStates p (n - 3)).flatMap (fun w => L3.map (fun c => combine3 c w))

theorem liftDom3_length {p : Nat} (L3 : List (State p 3)) (n : Nat) :
    (liftDom3 L3 n).length = p ^ (n - 3) * L3.length := by
  unfold liftDom3
  rw [length_flatMap_const _ _ L3.length (fun w _ => List.length_map ..), allStates_length]

theorem liftDom3_isDom {p n : Nat} {L3 : List (State p 3)}
    (hL3 : IsDomList (HanoiAdj (p := p) (n := 3)) L3) (hn : 3 ≤ n) :
    IsDomList (HanoiAdj (p := p) (n := n)) (liftDom3 L3 n) := by
  intro v
  let v3 : State p 3 := fun j => v ⟨j.val, by have := j.isLt; omega⟩
  let w : State p (n - 3) := fun j => v ⟨j.val + 3, by have := j.isLt; omega⟩
  obtain ⟨c3, hc3, hcl⟩ := hL3 v3
  refine ⟨combine3 c3 w, List.mem_flatMap.mpr
    ⟨w, allStates_complete (n - 3) w, List.mem_map.mpr ⟨c3, hc3, rfl⟩⟩, ?_⟩
  exact combine3_closedNb hn (fun _ _ => rfl) (fun _ _ => rfl) hcl

theorem domination_strict_separation_of_dom3 {p n : Nat} (hp : 1 ≤ p) (hn : 3 ≤ n)
    {L3 : List (State p 3)} (hL3 : IsDomList (HanoiAdj (p := p) (n := 3)) L3)
    (hsize : (p + 1) * L3.length < p ^ 3) :
    ∃ LH : List (State p n), IsDomList (HanoiAdj (p := p) (n := n)) LH ∧
      ∀ LS : List (State p n), IsDomList (SierpinskiAdj (p := p) (n := n)) LS →
        LH.length < LS.length := by
  refine ⟨liftDom3 L3 n, liftDom3_isDom hL3 hn, fun LS hLS => ?_⟩
  have hlb := sierpinski_dom_lower_bound (by omega) LS hLS
  rw [liftDom3_length]
  have hX : 0 < p ^ (n - 3) := Nat.pow_pos hp
  have h1 := Nat.mul_lt_mul_of_pos_right hsize hX
  rw [← Nat.pow_add, show 3 + (n - 3) = n by omega] at h1
  apply Nat.lt_of_mul_lt_mul_left (a := p + 1)
  calc (p + 1) * (p ^ (n - 3) * L3.length) = (p + 1) * L3.length * p ^ (n - 3) := by
        rw [Nat.mul_comm (p ^ (n - 3)) L3.length, Nat.mul_assoc]
    _ < p ^ n := h1
    _ ≤ LS.length * (p + 1) := hlb
    _ = (p + 1) * LS.length := Nat.mul_comm _ _

def combine4 {p n : Nat} (c4 : State p 4) (w : State p (n - 4)) : State p n :=
  fun i => if hi : i.val < 4 then c4 ⟨i.val, hi⟩ else w ⟨i.val - 4, by have := i.isLt; omega⟩

theorem combine4_closedNb {p n : Nat} (hn : 4 ≤ n) {c4 v4 : State p 4} {w : State p (n - 4)}
    {v : State p n}
    (hv4 : ∀ (j : Fin 4) (hj : j.val < n), v4 j = v ⟨j.val, hj⟩)
    (hw : ∀ (j : Fin (n - 4)) (hj : j.val + 4 < n), w j = v ⟨j.val + 4, hj⟩)
    (h : ClosedNb (HanoiAdj (p := p) (n := 4)) c4 v4) :
    ClosedNb (HanoiAdj (p := p) (n := n)) (combine4 c4 w) v := by
  have hlow : ∀ (i : Fin n) (hi : i.val < 4), combine4 c4 w i = c4 ⟨i.val, hi⟩ :=
    fun i hi => dite_eq_left hi
  have hhigh : ∀ (i : Fin n), ¬ i.val < 4 → combine4 c4 w i = v i := by
    intro i hi
    have e : combine4 c4 w i = w ⟨i.val - 4, by have := i.isLt; omega⟩ := dite_eq_right hi
    rw [e, hw _ (by have := i.isLt; show i.val - 4 + 4 < n; omega)]
    exact congrArg v (Fin.ext (by show i.val - 4 + 4 = i.val; omega))
  have hvlow : ∀ (i : Fin n) (hi : i.val < 4), v i = v4 ⟨i.val, hi⟩ :=
    fun i hi => (hv4 ⟨i.val, hi⟩ i.isLt).symm
  rcases h with heq | ⟨d, hne, hsame, htop⟩
  · left; funext i
    by_cases hi : i.val < 4
    · rw [hlow i hi, hvlow i hi, heq]
    · exact hhigh i hi
  · right
    obtain ⟨D, hD⟩ : ∃ D : Fin n, D.val = d.val :=
      ⟨⟨d.val, by have := d.isLt; omega⟩, rfl⟩
    have hD4 : D.val < 4 := by rw [hD]; exact d.isLt
    have hDd : (⟨D.val, hD4⟩ : Fin 4) = d := Fin.ext hD
    refine ⟨D, ?_, ?_, ?_⟩
    · rw [hlow D hD4, hvlow D hD4, hDd]; exact hne
    · intro i hi
      by_cases h4 : i.val < 4
      · rw [hlow i h4, hvlow i h4]
        exact hsame ⟨i.val, h4⟩ (fun e => hi (Fin.ext (by
          have := congrArg Fin.val e; rw [hD]; exact this)))
      · exact hhigh i h4
    · intro j hj
      have hj4 : j.val < 4 := by have := d.isLt; omega
      rw [hlow j hj4, hlow D hD4, hvlow D hD4, hDd]
      exact htop ⟨j.val, hj4⟩ (by show j.val < d.val; omega)

def liftDom4 {p : Nat} (L4 : List (State p 4)) (n : Nat) : List (State p n) :=
  (allStates p (n - 4)).flatMap (fun w => L4.map (fun c => combine4 c w))

theorem liftDom4_length {p : Nat} (L4 : List (State p 4)) (n : Nat) :
    (liftDom4 L4 n).length = p ^ (n - 4) * L4.length := by
  unfold liftDom4
  rw [length_flatMap_const _ _ L4.length (fun w _ => List.length_map ..), allStates_length]

theorem liftDom4_isDom {p n : Nat} {L4 : List (State p 4)}
    (hL4 : IsDomList (HanoiAdj (p := p) (n := 4)) L4) (hn : 4 ≤ n) :
    IsDomList (HanoiAdj (p := p) (n := n)) (liftDom4 L4 n) := by
  intro v
  let v4 : State p 4 := fun j => v ⟨j.val, by have := j.isLt; omega⟩
  let w : State p (n - 4) := fun j => v ⟨j.val + 4, by have := j.isLt; omega⟩
  obtain ⟨c4, hc4, hcl⟩ := hL4 v4
  refine ⟨combine4 c4 w, List.mem_flatMap.mpr
    ⟨w, allStates_complete (n - 4) w, List.mem_map.mpr ⟨c4, hc4, rfl⟩⟩, ?_⟩
  exact combine4_closedNb hn (fun _ _ => rfl) (fun _ _ => rfl) hcl

theorem domination_strict_separation_of_dom4 {p n : Nat} (hp : 1 ≤ p) (hn : 4 ≤ n)
    {L4 : List (State p 4)} (hL4 : IsDomList (HanoiAdj (p := p) (n := 4)) L4)
    (hsize : (p + 1) * L4.length < p ^ 4) :
    ∃ LH : List (State p n), IsDomList (HanoiAdj (p := p) (n := n)) LH ∧
      ∀ LS : List (State p n), IsDomList (SierpinskiAdj (p := p) (n := n)) LS →
        LH.length < LS.length := by
  refine ⟨liftDom4 L4 n, liftDom4_isDom hL4 hn, fun LS hLS => ?_⟩
  have hlb := sierpinski_dom_lower_bound (by omega) LS hLS
  rw [liftDom4_length]
  have hX : 0 < p ^ (n - 4) := Nat.pow_pos hp
  have h1 := Nat.mul_lt_mul_of_pos_right hsize hX
  rw [← Nat.pow_add, show 4 + (n - 4) = n by omega] at h1
  apply Nat.lt_of_mul_lt_mul_left (a := p + 1)
  calc (p + 1) * (p ^ (n - 4) * L4.length) = (p + 1) * L4.length * p ^ (n - 4) := by
        rw [Nat.mul_comm (p ^ (n - 4)) L4.length, Nat.mul_assoc]
    _ < p ^ n := h1
    _ ≤ LS.length * (p + 1) := hlb
    _ = (p + 1) * LS.length := Nat.mul_comm _ _

/-! ### 1.9e Kernel-verified dominating-set witnesses and complete `(p, n)` trichotomy -/

def witD_4_3 : WTree (Nat × Nat × Nat) :=
  (.node 6 (.node 3 (.node 1 (.leaf (3, 2, 1)) (.node 1 (.leaf (2, 1, 3)) (.leaf (0, 0, 2)))) (.node 1 (.leaf (3, 0, 0)) (.node 1 (.leaf (1, 3, 2)) (.leaf (0, 3, 0))))) (.node 3 (.node 1 (.leaf (1, 3, 3)) (.node 1 (.leaf (0, 2, 2)) (.leaf (2, 1, 1)))) (.node 2 (.node 1 (.leaf (1, 1, 2)) (.leaf (2, 2, 0))) (.node 1 (.leaf (1, 3, 1)) (.leaf (3, 2, 3))))))

def witRows_4_3_0 : List (List Nat) :=
  [[3, 2, 2, 2], [5, 8, 7, 1], [5, 0, 7, 12], [5, 11, 4, 6]]
theorem witChk_4_3_0 : checkRows3 witD_4_3 4 0 0 witRows_4_3_0 = true := by rfl
def witRows_4_3_1 : List (List Nat) :=
  [[3, 11, 2, 6], [9, 8, 9, 1], [10, 0, 4, 6], [4, 11, 4, 6]]
theorem witChk_4_3_1 : checkRows3 witD_4_3 4 1 0 witRows_4_3_1 = true := by rfl
def witRows_4_3_2 : List (List Nat) :=
  [[3, 8, 2, 1], [1, 8, 9, 1], [10, 0, 7, 10], [5, 8, 4, 1]]
theorem witChk_4_3_2 : checkRows3 witD_4_3 4 2 0 witRows_4_3_2 = true := by rfl
def witRows_4_3_3 : List (List Nat) :=
  [[3, 0, 2, 12], [3, 0, 9, 1], [0, 0, 7, 12], [5, 11, 4, 6]]
theorem witChk_4_3_3 : checkRows3 witD_4_3 4 3 0 witRows_4_3_3 = true := by rfl

def witL_4_3 : List (State 4 3) := (wToList witD_4_3).map (mk3 (by decide : 0 < 4))
theorem witL_4_3_length : witL_4_3.length = 13 := by rfl
theorem witL_4_3_isDom : IsDomList (HanoiAdj (p := 4) (n := 3)) witL_4_3 := by
  intro v
  have hv0 : (v ⟨0, by decide⟩).val < 4 := (v ⟨0, by decide⟩).isLt
  have hv1 : (v ⟨1, by decide⟩).val < 4 := (v ⟨1, by decide⟩).isLt
  rcases (by omega : (v ⟨0, by decide⟩).val = 0 ∨ (v ⟨0, by decide⟩).val = 1 ∨ (v ⟨0, by decide⟩).val = 2 ∨ (v ⟨0, by decide⟩).val = 3) with h0 | h1 | h2 | h3
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 4) 0 witRows_4_3_0 _ (Nat.zero_le _) hv1 witChk_4_3_0 v h0 rfl
    exact ⟨mk3 (by decide : 0 < 4) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 4) 0 witRows_4_3_1 _ (Nat.zero_le _) hv1 witChk_4_3_1 v h1 rfl
    exact ⟨mk3 (by decide : 0 < 4) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 4) 0 witRows_4_3_2 _ (Nat.zero_le _) hv1 witChk_4_3_2 v h2 rfl
    exact ⟨mk3 (by decide : 0 < 4) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 4) 0 witRows_4_3_3 _ (Nat.zero_le _) hv1 witChk_4_3_3 v h3 rfl
    exact ⟨mk3 (by decide : 0 < 4) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩

def witD_5_3 : WTree (Nat × Nat × Nat) :=
  (.node 10 (.node 5 (.node 2 (.node 1 (.leaf (4, 1, 2)) (.leaf (0, 3, 4))) (.node 1 (.leaf (4, 2, 1)) (.node 1 (.leaf (2, 0, 3)) (.leaf (1, 4, 0))))) (.node 2 (.node 1 (.leaf (3, 0, 4)) (.leaf (3, 2, 3))) (.node 1 (.leaf (1, 2, 2)) (.node 1 (.leaf (3, 3, 1)) (.leaf (0, 3, 3)))))) (.node 5 (.node 2 (.node 1 (.leaf (4, 2, 0)) (.leaf (2, 4, 2))) (.node 1 (.leaf (2, 1, 1)) (.node 1 (.leaf (0, 0, 1)) (.leaf (4, 2, 4))))) (.node 2 (.node 1 (.leaf (3, 0, 0)) (.leaf (1, 1, 0))) (.node 1 (.leaf (4, 3, 0)) (.node 1 (.leaf (4, 4, 1)) (.leaf (2, 4, 4)))))))

def witRows_5_3_0 : List (List Nat) :=
  [[15, 13, 13, 3, 5], [16, 12, 0, 9, 1], [10, 2, 7, 6, 1], [17, 1, 1, 9, 1], [4, 18, 11, 9, 1]]
theorem witChk_5_3_0 : checkRows3 witD_5_3 5 0 0 witRows_5_3_0 = true := by rfl
def witRows_5_3_1 : List (List Nat) :=
  [[4, 13, 7, 3, 5], [16, 12, 0, 16, 16], [4, 2, 7, 6, 14], [4, 8, 7, 9, 1], [4, 18, 4, 4, 19]]
theorem witChk_5_3_1 : checkRows3 witD_5_3 5 1 0 witRows_5_3_1 = true := by rfl
def witRows_5_3_2 : List (List Nat) :=
  [[15, 3, 11, 3, 3], [16, 12, 0, 3, 19], [10, 2, 7, 6, 14], [17, 8, 11, 3, 1], [4, 12, 11, 3, 19]]
theorem witChk_5_3_2 : checkRows3 witD_5_3 5 2 0 witRows_5_3_2 = true := by rfl
def witRows_5_3_3 : List (List Nat) :=
  [[15, 5, 5, 3, 5], [15, 12, 0, 6, 5], [10, 2, 7, 6, 5], [8, 8, 8, 9, 1], [4, 18, 11, 6, 5]]
theorem witChk_5_3_3 : checkRows3 witD_5_3 5 3 0 witRows_5_3_3 = true := by rfl
def witRows_5_3_4 : List (List Nat) :=
  [[10, 2, 0, 3, 5], [0, 2, 0, 0, 14], [2, 2, 0, 2, 14], [10, 2, 0, 9, 1], [4, 18, 11, 18, 19]]
theorem witChk_5_3_4 : checkRows3 witD_5_3 5 4 0 witRows_5_3_4 = true := by rfl

def witL_5_3 : List (State 5 3) := (wToList witD_5_3).map (mk3 (by decide : 0 < 5))
theorem witL_5_3_length : witL_5_3.length = 20 := by rfl
theorem witL_5_3_isDom : IsDomList (HanoiAdj (p := 5) (n := 3)) witL_5_3 := by
  intro v
  have hv0 : (v ⟨0, by decide⟩).val < 5 := (v ⟨0, by decide⟩).isLt
  have hv1 : (v ⟨1, by decide⟩).val < 5 := (v ⟨1, by decide⟩).isLt
  rcases (by omega : (v ⟨0, by decide⟩).val = 0 ∨ (v ⟨0, by decide⟩).val = 1 ∨ (v ⟨0, by decide⟩).val = 2 ∨ (v ⟨0, by decide⟩).val = 3 ∨ (v ⟨0, by decide⟩).val = 4) with h0 | h1 | h2 | h3 | h4
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 5) 0 witRows_5_3_0 _ (Nat.zero_le _) hv1 witChk_5_3_0 v h0 rfl
    exact ⟨mk3 (by decide : 0 < 5) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 5) 0 witRows_5_3_1 _ (Nat.zero_le _) hv1 witChk_5_3_1 v h1 rfl
    exact ⟨mk3 (by decide : 0 < 5) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 5) 0 witRows_5_3_2 _ (Nat.zero_le _) hv1 witChk_5_3_2 v h2 rfl
    exact ⟨mk3 (by decide : 0 < 5) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 5) 0 witRows_5_3_3 _ (Nat.zero_le _) hv1 witChk_5_3_3 v h3 rfl
    exact ⟨mk3 (by decide : 0 < 5) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 5) 0 witRows_5_3_4 _ (Nat.zero_le _) hv1 witChk_5_3_4 v h4 rfl
    exact ⟨mk3 (by decide : 0 < 5) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩

def witD_6_3 : WTree (Nat × Nat × Nat) :=
  (.node 14 (.node 7 (.node 3 (.node 1 (.leaf (1, 5, 2)) (.node 1 (.leaf (3, 0, 4)) (.leaf (4, 3, 0)))) (.node 2 (.node 1 (.leaf (4, 0, 3)) (.leaf (2, 5, 1))) (.node 1 (.leaf (5, 1, 2)) (.leaf (2, 1, 5))))) (.node 3 (.node 1 (.leaf (0, 3, 4)) (.node 1 (.leaf (3, 4, 0)) (.leaf (0, 4, 3)))) (.node 2 (.node 1 (.leaf (2, 2, 1)) (.leaf (1, 2, 5))) (.node 1 (.leaf (5, 2, 0)) (.leaf (4, 4, 4)))))) (.node 7 (.node 3 (.node 1 (.leaf (0, 0, 1)) (.node 1 (.leaf (2, 2, 2)) (.leaf (0, 1, 1)))) (.node 2 (.node 1 (.leaf (5, 3, 3)) (.leaf (3, 5, 3))) (.node 1 (.leaf (1, 1, 0)) (.leaf (4, 5, 4))))) (.node 3 (.node 1 (.leaf (5, 4, 5)) (.node 1 (.leaf (2, 4, 2)) (.leaf (2, 5, 5)))) (.node 2 (.node 1 (.leaf (0, 0, 0)) (.leaf (1, 5, 0))) (.node 1 (.leaf (1, 4, 1)) (.leaf (3, 3, 1)))))))

def witRows_6_3_0 : List (List Nat) :=
  [[24, 14, 14, 3, 1, 14], [19, 16, 5, 9, 7, 6], [12, 10, 15, 9, 7, 11], [2, 7, 7, 9, 7, 7], [8, 9, 9, 9, 7, 9], [25, 4, 0, 9, 7, 23]]
theorem witChk_6_3_0 : checkRows3 witD_6_3 6 0 0 witRows_6_3_0 = true := by rfl
def witRows_6_3_1 : List (List Nat) :=
  [[24, 14, 0, 3, 1, 11], [19, 16, 5, 19, 19, 6], [11, 10, 0, 11, 11, 11], [2, 26, 0, 17, 7, 11], [8, 26, 0, 9, 13, 11], [0, 4, 0, 0, 0, 11]]
theorem witChk_6_3_1 : checkRows3 witD_6_3 6 1 0 witRows_6_3_1 = true := by rfl
def witRows_6_3_2 : List (List Nat) :=
  [[24, 4, 22, 3, 1, 6], [6, 4, 5, 6, 6, 6], [10, 10, 15, 10, 10, 10], [2, 4, 22, 17, 7, 6], [8, 4, 22, 9, 13, 6], [4, 4, 0, 4, 4, 6]]
theorem witChk_6_3_2 : checkRows3 witD_6_3 6 2 0 witRows_6_3_2 = true := by rfl
def witRows_6_3_3 : List (List Nat) :=
  [[8, 1, 1, 3, 1, 1], [8, 16, 5, 18, 1, 6], [8, 10, 15, 18, 1, 11], [2, 27, 27, 17, 7, 27], [8, 8, 8, 9, 1, 8], [8, 4, 0, 18, 1, 23]]
theorem witChk_6_3_3 : checkRows3 witD_6_3 6 3 0 witRows_6_3_3 = true := by rfl
def witRows_6_3_4 : List (List Nat) :=
  [[2, 3, 3, 3, 1, 3], [2, 16, 5, 3, 20, 6], [2, 10, 15, 3, 20, 11], [2, 2, 2, 3, 7, 2], [8, 26, 22, 9, 13, 21], [2, 4, 0, 3, 20, 23]]
theorem witChk_6_3_4 : checkRows3 witD_6_3 6 4 0 witRows_6_3_4 = true := by rfl
def witRows_6_3_5 : List (List Nat) :=
  [[12, 14, 5, 3, 1, 21], [5, 16, 5, 5, 5, 6], [12, 10, 5, 12, 12, 11], [2, 27, 5, 17, 7, 21], [8, 26, 5, 9, 13, 21], [25, 4, 0, 18, 20, 23]]
theorem witChk_6_3_5 : checkRows3 witD_6_3 6 5 0 witRows_6_3_5 = true := by rfl

def witL_6_3 : List (State 6 3) := (wToList witD_6_3).map (mk3 (by decide : 0 < 6))
theorem witL_6_3_length : witL_6_3.length = 28 := by rfl
theorem witL_6_3_isDom : IsDomList (HanoiAdj (p := 6) (n := 3)) witL_6_3 := by
  intro v
  have hv0 : (v ⟨0, by decide⟩).val < 6 := (v ⟨0, by decide⟩).isLt
  have hv1 : (v ⟨1, by decide⟩).val < 6 := (v ⟨1, by decide⟩).isLt
  rcases (by omega : (v ⟨0, by decide⟩).val = 0 ∨ (v ⟨0, by decide⟩).val = 1 ∨ (v ⟨0, by decide⟩).val = 2 ∨ (v ⟨0, by decide⟩).val = 3 ∨ (v ⟨0, by decide⟩).val = 4 ∨ (v ⟨0, by decide⟩).val = 5) with h0 | h1 | h2 | h3 | h4 | h5
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 6) 0 witRows_6_3_0 _ (Nat.zero_le _) hv1 witChk_6_3_0 v h0 rfl
    exact ⟨mk3 (by decide : 0 < 6) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 6) 0 witRows_6_3_1 _ (Nat.zero_le _) hv1 witChk_6_3_1 v h1 rfl
    exact ⟨mk3 (by decide : 0 < 6) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 6) 0 witRows_6_3_2 _ (Nat.zero_le _) hv1 witChk_6_3_2 v h2 rfl
    exact ⟨mk3 (by decide : 0 < 6) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 6) 0 witRows_6_3_3 _ (Nat.zero_le _) hv1 witChk_6_3_3 v h3 rfl
    exact ⟨mk3 (by decide : 0 < 6) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 6) 0 witRows_6_3_4 _ (Nat.zero_le _) hv1 witChk_6_3_4 v h4 rfl
    exact ⟨mk3 (by decide : 0 < 6) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 6) 0 witRows_6_3_5 _ (Nat.zero_le _) hv1 witChk_6_3_5 v h5 rfl
    exact ⟨mk3 (by decide : 0 < 6) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩

def witD_7_3 : WTree (Nat × Nat × Nat) :=
  (.node 18 (.node 9 (.node 4 (.node 2 (.node 1 (.leaf (6, 3, 4)) (.leaf (1, 2, 6))) (.node 1 (.leaf (4, 6, 5)) (.leaf (3, 4, 0)))) (.node 2 (.node 1 (.leaf (0, 4, 3)) (.leaf (2, 5, 1))) (.node 1 (.leaf (5, 1, 2)) (.node 1 (.leaf (5, 2, 1)) (.leaf (1, 5, 2)))))) (.node 4 (.node 2 (.node 1 (.leaf (3, 0, 4)) (.leaf (4, 0, 3))) (.node 1 (.leaf (2, 1, 6)) (.leaf (4, 3, 0)))) (.node 2 (.node 1 (.leaf (0, 6, 4)) (.leaf (6, 2, 5))) (.node 1 (.leaf (0, 3, 5)) (.node 1 (.leaf (6, 6, 0)) (.leaf (5, 6, 6))))))) (.node 9 (.node 4 (.node 2 (.node 1 (.leaf (5, 5, 6)) (.leaf (6, 2, 2))) (.node 1 (.leaf (6, 1, 1)) (.leaf (6, 3, 3)))) (.node 2 (.node 1 (.leaf (4, 4, 5)) (.leaf (0, 0, 5))) (.node 1 (.leaf (3, 6, 3)) (.node 1 (.leaf (6, 0, 0)) (.leaf (1, 1, 5)))))) (.node 4 (.node 2 (.node 1 (.leaf (2, 3, 2)) (.leaf (1, 3, 1))) (.node 1 (.leaf (2, 2, 0)) (.leaf (5, 5, 5)))) (.node 2 (.node 1 (.leaf (0, 4, 4)) (.leaf (6, 3, 6))) (.node 1 (.leaf (4, 5, 4)) (.node 1 (.leaf (0, 1, 0)) (.leaf (3, 6, 1))))))))

def witRows_7_3_0 : List (List Nat) :=
  [[25, 23, 23, 10, 9, 23, 23], [34, 20, 6, 4, 13, 15, 11], [29, 7, 19, 4, 13, 14, 1], [12, 15, 15, 4, 0, 15, 15], [3, 4, 4, 4, 13, 4, 4], [34, 5, 8, 4, 13, 15, 18], [16, 13, 13, 4, 13, 2, 17]]
theorem witChk_7_3_0 : checkRows3 witD_7_3 7 0 0 witRows_7_3_0 = true := by rfl
def witRows_7_3_1 : List (List Nat) :=
  [[25, 28, 8, 10, 9, 23, 1], [26, 20, 6, 26, 26, 26, 11], [1, 7, 8, 1, 1, 1, 1], [12, 28, 8, 21, 0, 15, 1], [3, 28, 8, 4, 31, 22, 1], [8, 5, 8, 8, 8, 30, 1], [16, 28, 8, 24, 13, 2, 1]]
theorem witChk_7_3_1 : checkRows3 witD_7_3 7 1 0 witRows_7_3_1 = true := by rfl
def witRows_7_3_2 : List (List Nat) :=
  [[25, 5, 27, 10, 9, 23, 11], [11, 5, 6, 11, 11, 11, 11], [29, 7, 19, 29, 29, 14, 1], [12, 5, 27, 21, 0, 15, 11], [3, 5, 27, 4, 31, 22, 11], [5, 5, 8, 5, 5, 30, 5], [16, 5, 27, 24, 13, 2, 11]]
theorem witChk_7_3_2 : checkRows3 witD_7_3 7 2 0 witRows_7_3_2 = true := by rfl
def witRows_7_3_3 : List (List Nat) :=
  [[3, 9, 9, 10, 9, 9, 9], [3, 20, 6, 24, 9, 26, 11], [3, 7, 19, 24, 9, 14, 1], [12, 28, 27, 21, 0, 15, 32], [3, 3, 3, 4, 9, 3, 3], [3, 5, 8, 24, 9, 30, 18], [3, 35, 35, 24, 9, 2, 17]]
theorem witChk_7_3_3 : checkRows3 witD_7_3 7 3 0 witRows_7_3_3 = true := by rfl
def witRows_7_3_4 : List (List Nat) :=
  [[12, 10, 10, 10, 9, 2, 10], [12, 20, 6, 10, 33, 2, 11], [12, 7, 19, 10, 33, 2, 1], [12, 12, 12, 10, 0, 2, 12], [3, 22, 22, 4, 31, 22, 22], [12, 5, 8, 10, 33, 2, 18], [2, 2, 2, 2, 13, 2, 17]]
theorem witChk_7_3_4 : checkRows3 witD_7_3 7 4 0 witRows_7_3_4 = true := by rfl
def witRows_7_3_5 : List (List Nat) :=
  [[25, 7, 6, 10, 9, 23, 17], [6, 7, 6, 6, 6, 26, 6], [7, 7, 6, 7, 7, 14, 1], [12, 7, 6, 21, 0, 15, 17], [3, 7, 6, 4, 31, 22, 17], [18, 5, 8, 18, 18, 30, 18], [16, 7, 6, 24, 13, 2, 17]]
theorem witChk_7_3_5 : checkRows3 witD_7_3 7 5 0 witRows_7_3_5 = true := by rfl
def witRows_7_3_6 : List (List Nat) :=
  [[25, 20, 19, 10, 0, 14, 32], [25, 20, 6, 21, 0, 14, 11], [14, 7, 19, 14, 0, 14, 1], [0, 0, 0, 21, 0, 0, 32], [3, 20, 19, 4, 0, 14, 32], [25, 5, 8, 21, 0, 14, 18], [16, 16, 16, 16, 13, 2, 17]]
theorem witChk_7_3_6 : checkRows3 witD_7_3 7 6 0 witRows_7_3_6 = true := by rfl

def witL_7_3 : List (State 7 3) := (wToList witD_7_3).map (mk3 (by decide : 0 < 7))
theorem witL_7_3_length : witL_7_3.length = 36 := by rfl
theorem witL_7_3_isDom : IsDomList (HanoiAdj (p := 7) (n := 3)) witL_7_3 := by
  intro v
  have hv0 : (v ⟨0, by decide⟩).val < 7 := (v ⟨0, by decide⟩).isLt
  have hv1 : (v ⟨1, by decide⟩).val < 7 := (v ⟨1, by decide⟩).isLt
  rcases (by omega : (v ⟨0, by decide⟩).val = 0 ∨ (v ⟨0, by decide⟩).val = 1 ∨ (v ⟨0, by decide⟩).val = 2 ∨ (v ⟨0, by decide⟩).val = 3 ∨ (v ⟨0, by decide⟩).val = 4 ∨ (v ⟨0, by decide⟩).val = 5 ∨ (v ⟨0, by decide⟩).val = 6) with h0 | h1 | h2 | h3 | h4 | h5 | h6
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 7) 0 witRows_7_3_0 _ (Nat.zero_le _) hv1 witChk_7_3_0 v h0 rfl
    exact ⟨mk3 (by decide : 0 < 7) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 7) 0 witRows_7_3_1 _ (Nat.zero_le _) hv1 witChk_7_3_1 v h1 rfl
    exact ⟨mk3 (by decide : 0 < 7) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 7) 0 witRows_7_3_2 _ (Nat.zero_le _) hv1 witChk_7_3_2 v h2 rfl
    exact ⟨mk3 (by decide : 0 < 7) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 7) 0 witRows_7_3_3 _ (Nat.zero_le _) hv1 witChk_7_3_3 v h3 rfl
    exact ⟨mk3 (by decide : 0 < 7) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 7) 0 witRows_7_3_4 _ (Nat.zero_le _) hv1 witChk_7_3_4 v h4 rfl
    exact ⟨mk3 (by decide : 0 < 7) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 7) 0 witRows_7_3_5 _ (Nat.zero_le _) hv1 witChk_7_3_5 v h5 rfl
    exact ⟨mk3 (by decide : 0 < 7) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 7) 0 witRows_7_3_6 _ (Nat.zero_le _) hv1 witChk_7_3_6 v h6 rfl
    exact ⟨mk3 (by decide : 0 < 7) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩

def witD_9_3 : WTree (Nat × Nat × Nat) :=
  (.node 31 (.node 15 (.node 7 (.node 3 (.node 1 (.leaf (5, 4, 0)) (.node 1 (.leaf (3, 6, 2)) (.leaf (8, 3, 1)))) (.node 2 (.node 1 (.leaf (7, 5, 3)) (.leaf (1, 2, 8))) (.node 1 (.leaf (6, 0, 4)) (.leaf (4, 0, 6))))) (.node 4 (.node 2 (.node 1 (.leaf (0, 1, 7)) (.leaf (2, 8, 5))) (.node 1 (.leaf (0, 7, 4)) (.leaf (4, 7, 0)))) (.node 2 (.node 1 (.leaf (1, 8, 2)) (.leaf (2, 3, 8))) (.node 1 (.leaf (8, 2, 5)) (.leaf (3, 5, 7)))))) (.node 8 (.node 4 (.node 2 (.node 1 (.leaf (0, 4, 6)) (.leaf (7, 1, 4))) (.node 1 (.leaf (6, 2, 1)) (.leaf (1, 3, 5)))) (.node 2 (.node 1 (.leaf (6, 1, 2)) (.leaf (5, 7, 6))) (.node 1 (.leaf (2, 6, 1)) (.leaf (3, 8, 1))))) (.node 4 (.node 2 (.node 1 (.leaf (5, 0, 7)) (.leaf (6, 4, 7))) (.node 1 (.leaf (3, 1, 8)) (.leaf (8, 5, 0)))) (.node 2 (.node 1 (.leaf (2, 1, 3)) (.leaf (7, 3, 2))) (.node 1 (.leaf (4, 6, 7)) (.leaf (7, 5, 8))))))) (.node 15 (.node 7 (.node 3 (.node 1 (.leaf (3, 5, 5)) (.node 1 (.leaf (7, 0, 0)) (.leaf (8, 3, 3)))) (.node 2 (.node 1 (.leaf (5, 4, 4)) (.leaf (8, 8, 3))) (.node 1 (.leaf (7, 7, 3)) (.leaf (6, 5, 6))))) (.node 4 (.node 2 (.node 1 (.leaf (2, 2, 3)) (.leaf (7, 6, 6))) (.node 1 (.leaf (8, 5, 2)) (.leaf (5, 6, 5)))) (.node 2 (.node 1 (.leaf (4, 5, 4)) (.leaf (0, 3, 0))) (.node 1 (.leaf (4, 4, 1)) (.leaf (0, 0, 1)))))) (.node 8 (.node 4 (.node 2 (.node 1 (.leaf (0, 1, 1)) (.leaf (6, 8, 8))) (.node 1 (.leaf (8, 6, 8)) (.leaf (2, 7, 7)))) (.node 2 (.node 1 (.leaf (3, 2, 2)) (.leaf (1, 1, 6))) (.node 1 (.leaf (1, 6, 3)) (.leaf (3, 3, 7))))) (.node 4 (.node 2 (.node 1 (.leaf (1, 5, 1)) (.leaf (3, 2, 7))) (.node 1 (.leaf (2, 3, 2)) (.leaf (6, 6, 4)))) (.node 2 (.node 1 (.leaf (7, 1, 5)) (.leaf (3, 6, 3))) (.node 1 (.leaf (6, 8, 7)) (.leaf (6, 8, 5))))))))

def witRows_9_3_0 : List (List Nat) :=
  [[32, 45, 45, 45, 5, 45, 6, 23, 45], [43, 46, 7, 7, 7, 7, 7, 7, 7], [43, 17, 50, 38, 9, 13, 15, 7, 4], [43, 2, 28, 33, 9, 18, 15, 7, 12], [0, 15, 15, 15, 9, 15, 15, 7, 15], [26, 46, 40, 3, 9, 31, 15, 7, 30], [43, 21, 1, 52, 9, 41, 15, 7, 48], [10, 9, 9, 9, 9, 9, 9, 7, 9], [43, 22, 11, 35, 9, 8, 15, 7, 47]]
theorem witChk_9_3_0 : checkRows3 witD_9_3 9 0 0 witRows_9_3_0 = true := by rfl
def witRows_9_3_1 : List (List Nat) :=
  [[32, 45, 11, 52, 5, 18, 6, 23, 4], [51, 46, 19, 27, 16, 51, 51, 7, 25], [4, 17, 11, 4, 4, 4, 4, 4, 4], [18, 2, 11, 33, 18, 18, 18, 18, 4], [0, 44, 11, 52, 34, 18, 15, 24, 4], [26, 54, 11, 3, 42, 18, 37, 14, 4], [52, 21, 1, 52, 52, 18, 39, 29, 4], [10, 54, 11, 36, 9, 18, 20, 49, 4], [11, 22, 11, 11, 11, 8, 11, 11, 4]]
theorem witChk_9_3_1 : checkRows3 witD_9_3 9 1 0 witRows_9_3_1 = true := by rfl
def witRows_9_3_2 : List (List Nat) :=
  [[32, 21, 56, 27, 5, 8, 6, 23, 12], [27, 21, 19, 27, 16, 8, 27, 7, 12], [38, 17, 50, 38, 38, 13, 38, 38, 4], [12, 2, 28, 27, 12, 8, 12, 12, 12], [0, 21, 56, 27, 34, 8, 15, 24, 12], [26, 21, 40, 3, 42, 8, 37, 14, 12], [21, 21, 1, 21, 21, 8, 39, 21, 12], [10, 21, 56, 27, 9, 8, 20, 49, 12], [8, 8, 11, 8, 8, 8, 8, 8, 12]]
theorem witChk_9_3_2 : checkRows3 witD_9_3 9 2 0 witRows_9_3_2 = true := by rfl
def witRows_9_3_3 : List (List Nat) :=
  [[32, 22, 1, 59, 5, 31, 6, 14, 25], [25, 22, 1, 27, 16, 25, 25, 7, 25], [55, 17, 1, 38, 55, 13, 55, 14, 4], [43, 2, 28, 33, 53, 18, 53, 53, 12], [0, 22, 1, 59, 34, 31, 15, 14, 25], [14, 14, 1, 3, 14, 31, 14, 14, 14], [1, 1, 1, 52, 1, 1, 39, 1, 1], [10, 22, 1, 36, 9, 31, 20, 14, 25], [22, 22, 1, 35, 22, 8, 22, 14, 25]]
theorem witChk_9_3_3 : checkRows3 witD_9_3 9 3 0 witRows_9_3_3 = true := by rfl
def witRows_9_3_4 : List (List Nat) :=
  [[10, 6, 6, 6, 5, 6, 6, 6, 6], [10, 46, 19, 27, 16, 58, 6, 7, 25], [10, 17, 50, 38, 42, 13, 6, 29, 4], [10, 2, 28, 33, 42, 18, 6, 29, 12], [0, 44, 44, 44, 34, 44, 15, 24, 44], [10, 54, 40, 3, 42, 31, 6, 14, 30], [10, 21, 1, 29, 42, 29, 6, 29, 29], [10, 10, 10, 10, 9, 10, 6, 29, 10], [10, 22, 11, 35, 42, 8, 6, 29, 47]]
theorem witChk_9_3_4 : checkRows3 witD_9_3 9 4 0 witRows_9_3_4 = true := by rfl
def witRows_9_3_5 : List (List Nat) :=
  [[0, 23, 23, 23, 5, 41, 6, 23, 23], [0, 46, 19, 27, 16, 41, 20, 7, 25], [0, 17, 50, 38, 34, 13, 20, 23, 4], [0, 2, 28, 33, 34, 18, 20, 23, 12], [0, 0, 0, 0, 34, 41, 0, 0, 0], [26, 54, 40, 3, 42, 31, 37, 14, 30], [0, 21, 1, 52, 34, 41, 20, 23, 48], [0, 20, 20, 20, 9, 41, 20, 23, 20], [0, 22, 11, 35, 34, 8, 20, 23, 47]]
theorem witChk_9_3_5 : checkRows3 witD_9_3 9 5 0 witRows_9_3_5 = true := by rfl
def witRows_9_3_6 : List (List Nat) :=
  [[32, 5, 5, 5, 5, 5, 6, 5, 5], [19, 17, 19, 19, 5, 19, 37, 7, 19], [17, 17, 19, 17, 5, 13, 37, 17, 4], [43, 2, 19, 33, 5, 18, 37, 24, 12], [0, 17, 19, 24, 5, 24, 15, 24, 24], [26, 17, 19, 3, 5, 31, 37, 14, 30], [57, 21, 1, 52, 57, 41, 39, 29, 48], [10, 17, 19, 36, 5, 61, 20, 24, 47], [60, 17, 11, 35, 5, 8, 37, 24, 47]]
theorem witChk_9_3_6 : checkRows3 witD_9_3 9 6 0 witRows_9_3_6 = true := by rfl
def witRows_9_3_7 : List (List Nat) :=
  [[32, 45, 28, 3, 5, 58, 6, 23, 30], [16, 46, 16, 3, 16, 16, 16, 7, 16], [32, 17, 28, 3, 16, 13, 39, 55, 4], [28, 2, 28, 3, 16, 18, 28, 53, 12], [0, 44, 28, 3, 16, 58, 15, 24, 30], [3, 3, 3, 3, 3, 31, 3, 14, 3], [32, 21, 1, 3, 16, 41, 39, 29, 30], [10, 36, 36, 36, 9, 36, 20, 49, 36], [32, 22, 11, 3, 16, 8, 39, 60, 30]]
theorem witChk_9_3_7 : checkRows3 witD_9_3 9 7 0 witRows_9_3_7 = true := by rfl
def witRows_9_3_8 : List (List Nat) :=
  [[26, 2, 40, 33, 5, 13, 6, 23, 48], [26, 2, 19, 27, 16, 13, 51, 7, 25], [13, 2, 40, 13, 13, 13, 13, 13, 4], [2, 2, 2, 33, 2, 2, 2, 2, 12], [0, 2, 40, 33, 34, 13, 15, 24, 48], [26, 2, 26, 3, 26, 13, 26, 14, 30], [26, 2, 1, 33, 57, 13, 39, 29, 48], [10, 2, 40, 33, 9, 13, 20, 49, 48], [35, 22, 11, 35, 35, 8, 35, 35, 47]]
theorem witChk_9_3_8 : checkRows3 witD_9_3 9 8 0 witRows_9_3_8 = true := by rfl

def witL_9_3 : List (State 9 3) := (wToList witD_9_3).map (mk3 (by decide : 0 < 9))
theorem witL_9_3_length : witL_9_3.length = 62 := by rfl
theorem witL_9_3_isDom : IsDomList (HanoiAdj (p := 9) (n := 3)) witL_9_3 := by
  intro v
  have hv0 : (v ⟨0, by decide⟩).val < 9 := (v ⟨0, by decide⟩).isLt
  have hv1 : (v ⟨1, by decide⟩).val < 9 := (v ⟨1, by decide⟩).isLt
  rcases (by omega : (v ⟨0, by decide⟩).val = 0 ∨ (v ⟨0, by decide⟩).val = 1 ∨ (v ⟨0, by decide⟩).val = 2 ∨ (v ⟨0, by decide⟩).val = 3 ∨ (v ⟨0, by decide⟩).val = 4 ∨ (v ⟨0, by decide⟩).val = 5 ∨ (v ⟨0, by decide⟩).val = 6 ∨ (v ⟨0, by decide⟩).val = 7 ∨ (v ⟨0, by decide⟩).val = 8) with h0 | h1 | h2 | h3 | h4 | h5 | h6 | h7 | h8
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 9) 0 witRows_9_3_0 _ (Nat.zero_le _) hv1 witChk_9_3_0 v h0 rfl
    exact ⟨mk3 (by decide : 0 < 9) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 9) 0 witRows_9_3_1 _ (Nat.zero_le _) hv1 witChk_9_3_1 v h1 rfl
    exact ⟨mk3 (by decide : 0 < 9) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 9) 0 witRows_9_3_2 _ (Nat.zero_le _) hv1 witChk_9_3_2 v h2 rfl
    exact ⟨mk3 (by decide : 0 < 9) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 9) 0 witRows_9_3_3 _ (Nat.zero_le _) hv1 witChk_9_3_3 v h3 rfl
    exact ⟨mk3 (by decide : 0 < 9) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 9) 0 witRows_9_3_4 _ (Nat.zero_le _) hv1 witChk_9_3_4 v h4 rfl
    exact ⟨mk3 (by decide : 0 < 9) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 9) 0 witRows_9_3_5 _ (Nat.zero_le _) hv1 witChk_9_3_5 v h5 rfl
    exact ⟨mk3 (by decide : 0 < 9) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 9) 0 witRows_9_3_6 _ (Nat.zero_le _) hv1 witChk_9_3_6 v h6 rfl
    exact ⟨mk3 (by decide : 0 < 9) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 9) 0 witRows_9_3_7 _ (Nat.zero_le _) hv1 witChk_9_3_7 v h7 rfl
    exact ⟨mk3 (by decide : 0 < 9) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 9) 0 witRows_9_3_8 _ (Nat.zero_le _) hv1 witChk_9_3_8 v h8 rfl
    exact ⟨mk3 (by decide : 0 < 9) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩

def witD_11_3 : WTree (Nat × Nat × Nat) :=
  (.node 46 (.node 23 (.node 11 (.node 5 (.node 2 (.node 1 (.leaf (7, 2, 8)) (.leaf (1, 7, 2))) (.node 1 (.leaf (0, 5, 7)) (.node 1 (.leaf (4, 10, 3)) (.leaf (6, 0, 9))))) (.node 3 (.node 1 (.leaf (3, 9, 4)) (.node 1 (.leaf (2, 6, 10)) (.leaf (10, 4, 1)))) (.node 1 (.leaf (5, 3, 6)) (.node 1 (.leaf (9, 8, 5)) (.leaf (8, 1, 0)))))) (.node 6 (.node 3 (.node 1 (.leaf (7, 6, 2)) (.node 1 (.leaf (2, 7, 8)) (.leaf (1, 2, 7)))) (.node 1 (.leaf (0, 1, 9)) (.node 1 (.leaf (3, 10, 6)) (.leaf (5, 4, 3))))) (.node 3 (.node 1 (.leaf (6, 3, 4)) (.node 1 (.leaf (8, 0, 5)) (.leaf (9, 5, 0)))) (.node 1 (.leaf (4, 9, 1)) (.node 1 (.leaf (10, 9, 3)) (.leaf (8, 5, 9))))))) (.node 11 (.node 5 (.node 2 (.node 1 (.leaf (7, 8, 10)) (.leaf (5, 10, 4))) (.node 1 (.leaf (9, 0, 8)) (.node 1 (.leaf (2, 8, 7)) (.leaf (3, 4, 10))))) (.node 3 (.node 1 (.leaf (0, 3, 5)) (.node 1 (.leaf (10, 6, 4)) (.leaf (6, 1, 5)))) (.node 1 (.leaf (4, 2, 10)) (.node 1 (.leaf (1, 8, 0)) (.leaf (3, 6, 1)))))) (.node 6 (.node 3 (.node 1 (.leaf (6, 10, 1)) (.node 1 (.leaf (1, 5, 8)) (.leaf (9, 1, 7)))) (.node 1 (.leaf (7, 4, 6)) (.node 1 (.leaf (0, 8, 2)) (.leaf (10, 7, 6))))) (.node 3 (.node 1 (.leaf (5, 9, 10)) (.node 1 (.leaf (4, 3, 9)) (.leaf (0, 2, 0)))) (.node 1 (.leaf (9, 2, 1)) (.node 1 (.leaf (8, 3, 2)) (.leaf (0, 0, 7)))))))) (.node 23 (.node 11 (.node 5 (.node 2 (.node 1 (.leaf (6, 7, 3)) (.leaf (2, 0, 0))) (.node 1 (.leaf (5, 9, 9)) (.node 1 (.leaf (2, 6, 6)) (.leaf (6, 6, 3))))) (.node 3 (.node 1 (.leaf (8, 1, 8)) (.node 1 (.leaf (2, 1, 2)) (.leaf (8, 7, 7)))) (.node 1 (.leaf (0, 8, 8)) (.node 1 (.leaf (1, 5, 5)) (.leaf (2, 3, 3)))))) (.node 6 (.node 3 (.node 1 (.leaf (9, 10, 9)) (.node 1 (.leaf (6, 2, 2)) (.leaf (7, 7, 1)))) (.node 1 (.leaf (2, 4, 4)) (.node 1 (.leaf (6, 9, 6)) (.leaf (4, 2, 4))))) (.node 3 (.node 1 (.leaf (7, 0, 1)) (.node 1 (.leaf (5, 9, 5)) (.leaf (5, 5, 2)))) (.node 1 (.leaf (4, 4, 9)) (.node 1 (.leaf (1, 10, 10)) (.leaf (10, 7, 10))))))) (.node 11 (.node 5 (.node 2 (.node 1 (.leaf (3, 2, 3)) (.leaf (3, 3, 1))) (.node 1 (.leaf (8, 8, 9)) (.node 1 (.leaf (7, 6, 7)) (.leaf (10, 10, 5))))) (.node 3 (.node 1 (.leaf (1, 0, 2)) (.node 1 (.leaf (4, 2, 6)) (.leaf (9, 9, 0)))) (.node 1 (.leaf (5, 1, 1)) (.node 1 (.leaf (3, 7, 4)) (.leaf (1, 1, 4)))))) (.node 6 (.node 3 (.node 1 (.leaf (4, 6, 0)) (.node 1 (.leaf (7, 5, 1)) (.leaf (6, 4, 7)))) (.node 1 (.leaf (10, 3, 9)) (.node 1 (.leaf (4, 2, 5)) (.leaf (9, 3, 2))))) (.node 3 (.node 1 (.leaf (1, 2, 9)) (.node 1 (.leaf (7, 1, 0)) (.leaf (5, 6, 0)))) (.node 1 (.leaf (6, 5, 8)) (.node 1 (.leaf (1, 0, 1)) (.leaf (8, 4, 5)))))))))

def witRows_11_3_0 : List (List Nat) :=
  [[47, 45, 45, 45, 45, 18, 45, 45, 25, 4, 45], [10, 77, 14, 14, 14, 14, 14, 2, 14, 14, 14], [42, 43, 38, 69, 62, 28, 75, 2, 0, 14, 31], [42, 28, 28, 56, 17, 28, 8, 2, 28, 14, 28], [42, 7, 38, 16, 60, 28, 37, 2, 54, 14, 27], [19, 2, 2, 2, 2, 28, 2, 2, 2, 2, 2], [42, 33, 11, 50, 29, 28, 49, 2, 54, 14, 6], [42, 59, 1, 46, 78, 28, 39, 2, 12, 14, 68], [32, 38, 38, 38, 38, 9, 38, 2, 54, 14, 23], [42, 20, 38, 21, 5, 28, 61, 2, 54, 14, 40], [42, 34, 38, 3, 24, 28, 15, 2, 54, 14, 67]]
theorem witChk_11_3_0 : checkRows3 witD_11_3 11 0 0 witRows_11_3_0 = true := by rfl
def witRows_11_3_1 : List (List Nat) :=
  [[32, 63, 1, 74, 74, 18, 74, 13, 25, 4, 67], [10, 77, 52, 79, 79, 30, 79, 36, 51, 14, 79], [13, 43, 1, 13, 13, 13, 13, 13, 0, 13, 13], [32, 70, 1, 56, 17, 28, 8, 13, 35, 41, 67], [32, 7, 1, 16, 60, 55, 37, 13, 35, 66, 27], [19, 81, 1, 35, 35, 55, 35, 2, 35, 22, 35], [32, 33, 1, 50, 29, 55, 49, 13, 35, 86, 6], [1, 59, 1, 1, 1, 1, 1, 13, 1, 1, 1], [32, 90, 1, 32, 32, 9, 32, 13, 35, 32, 23], [32, 20, 1, 21, 5, 55, 61, 13, 35, 48, 40], [32, 34, 1, 3, 24, 55, 15, 13, 35, 57, 67]]
theorem witChk_11_3_1 : checkRows3 witD_11_3 11 1 0 witRows_11_3_1 = true := by rfl
def witRows_11_3_2 : List (List Nat) :=
  [[47, 63, 52, 56, 60, 18, 49, 26, 12, 4, 6], [10, 77, 52, 56, 60, 30, 49, 26, 12, 14, 6], [42, 43, 58, 69, 62, 84, 75, 13, 0, 86, 31], [47, 70, 44, 56, 17, 28, 8, 26, 12, 41, 6], [47, 7, 52, 16, 60, 91, 37, 26, 12, 66, 6], [19, 81, 52, 56, 60, 55, 49, 2, 12, 22, 6], [6, 6, 11, 6, 6, 6, 49, 6, 6, 6, 6], [12, 12, 1, 12, 12, 12, 12, 26, 12, 12, 6], [26, 26, 38, 26, 26, 9, 26, 26, 12, 26, 6], [47, 20, 52, 21, 5, 64, 49, 26, 12, 48, 6], [47, 34, 52, 3, 24, 73, 15, 26, 12, 57, 6]]
theorem witChk_11_3_2 : checkRows3 witD_11_3 11 2 0 witRows_11_3_2 = true := by rfl
def witRows_11_3_3 : List (List Nat) :=
  [[47, 33, 74, 69, 5, 18, 15, 45, 25, 4, 27], [10, 33, 52, 69, 5, 30, 15, 36, 51, 14, 27], [42, 33, 58, 69, 5, 84, 15, 13, 0, 86, 27], [70, 70, 44, 56, 17, 28, 8, 70, 70, 41, 70], [27, 7, 27, 16, 5, 27, 15, 27, 27, 27, 27], [19, 33, 65, 69, 5, 55, 15, 2, 35, 22, 27], [33, 33, 11, 50, 5, 33, 15, 33, 33, 33, 6], [78, 33, 1, 46, 5, 78, 15, 53, 12, 78, 27], [32, 33, 38, 69, 5, 9, 15, 26, 54, 71, 23], [5, 5, 5, 21, 5, 5, 5, 5, 5, 48, 5], [15, 15, 15, 3, 5, 15, 15, 15, 15, 15, 27]]
theorem witChk_11_3_3 : checkRows3 witD_11_3 11 3 0 witRows_11_3_3 = true := by rfl
def witRows_11_3_4 : List (List Nat) :=
  [[47, 20, 74, 3, 62, 18, 75, 45, 25, 4, 31], [10, 20, 52, 3, 62, 30, 75, 36, 51, 14, 31], [31, 20, 58, 3, 62, 31, 31, 13, 0, 31, 31], [41, 20, 41, 3, 17, 28, 8, 41, 41, 41, 31], [66, 7, 66, 16, 60, 66, 37, 66, 66, 66, 27], [19, 20, 65, 3, 62, 55, 75, 2, 35, 22, 31], [80, 20, 11, 3, 29, 80, 49, 72, 80, 41, 6], [80, 20, 1, 3, 62, 84, 39, 53, 12, 41, 31], [32, 20, 38, 3, 62, 9, 75, 26, 54, 41, 23], [20, 20, 20, 3, 5, 20, 20, 20, 20, 41, 20], [3, 3, 3, 3, 24, 3, 3, 3, 3, 3, 31]]
theorem witChk_11_3_4 : checkRows3 witD_11_3 11 4 0 witRows_11_3_4 = true := by rfl
def witRows_11_3_5 : List (List Nat) :=
  [[47, 63, 74, 16, 24, 18, 8, 45, 25, 4, 40], [10, 77, 52, 16, 24, 30, 8, 36, 51, 14, 40], [42, 43, 58, 16, 24, 64, 8, 13, 0, 48, 31], [8, 8, 8, 16, 8, 28, 8, 8, 8, 8, 8], [16, 7, 16, 16, 24, 64, 8, 16, 16, 16, 16], [19, 65, 65, 65, 65, 55, 65, 2, 35, 22, 65], [80, 33, 11, 16, 24, 64, 8, 72, 88, 48, 6], [88, 59, 1, 16, 24, 64, 8, 53, 12, 48, 40], [32, 77, 38, 16, 24, 9, 8, 26, 54, 48, 23], [40, 20, 40, 16, 5, 64, 8, 40, 40, 48, 40], [24, 24, 24, 3, 24, 64, 8, 24, 24, 24, 40]]
theorem witChk_11_3_5 : checkRows3 witD_11_3 11 5 0 witRows_11_3_5 = true := by rfl
def witRows_11_3_6 : List (List Nat) :=
  [[47, 4, 4, 4, 4, 4, 61, 4, 4, 4, 4], [10, 34, 30, 30, 17, 30, 61, 30, 30, 4, 30], [42, 34, 58, 46, 17, 30, 61, 13, 0, 4, 31], [17, 17, 17, 46, 17, 17, 8, 17, 17, 4, 17], [82, 7, 58, 16, 17, 30, 37, 82, 82, 4, 27], [19, 34, 58, 46, 17, 30, 61, 2, 35, 4, 89], [50, 33, 11, 50, 29, 50, 49, 50, 50, 50, 6], [46, 34, 1, 46, 17, 30, 39, 53, 12, 4, 46], [32, 34, 38, 46, 17, 9, 61, 26, 54, 4, 23], [76, 20, 58, 21, 5, 30, 61, 82, 89, 4, 40], [34, 34, 34, 3, 17, 30, 15, 34, 34, 4, 67]]
theorem witChk_11_3_6 : checkRows3 witD_11_3 11 6 0 witRows_11_3_6 = true := by rfl
def witRows_11_3_7 : List (List Nat) :=
  [[47, 63, 11, 63, 63, 18, 37, 45, 0, 4, 23], [10, 63, 11, 87, 79, 30, 37, 36, 0, 14, 23], [0, 0, 11, 0, 0, 0, 0, 13, 0, 0, 0], [87, 63, 11, 56, 17, 28, 8, 72, 0, 41, 23], [37, 7, 11, 16, 60, 37, 37, 72, 0, 37, 23], [19, 63, 11, 81, 81, 55, 37, 2, 0, 22, 23], [11, 11, 11, 11, 11, 11, 37, 72, 0, 11, 6], [59, 59, 1, 46, 59, 59, 39, 53, 12, 59, 59], [23, 23, 11, 23, 23, 9, 23, 26, 0, 23, 23], [76, 20, 11, 21, 5, 64, 37, 72, 0, 48, 23], [87, 34, 11, 3, 24, 73, 15, 72, 0, 57, 23]]
theorem witChk_11_3_7 : checkRows3 witD_11_3 11 7 0 witRows_11_3_7 = true := by rfl
def witRows_11_3_8 : List (List Nat) :=
  [[10, 18, 18, 18, 18, 18, 18, 18, 25, 4, 18], [10, 77, 10, 10, 10, 10, 10, 10, 51, 10, 10], [10, 43, 44, 69, 62, 18, 75, 13, 0, 22, 31], [10, 44, 44, 56, 17, 18, 8, 44, 51, 22, 44], [10, 7, 44, 16, 60, 18, 37, 53, 51, 22, 27], [10, 22, 22, 22, 22, 18, 22, 2, 35, 22, 22], [10, 33, 11, 50, 29, 18, 49, 53, 51, 22, 6], [10, 59, 1, 46, 78, 18, 39, 53, 12, 22, 68], [32, 71, 38, 71, 71, 9, 71, 26, 54, 71, 23], [10, 20, 44, 21, 5, 18, 61, 53, 51, 22, 40], [10, 34, 44, 3, 24, 18, 15, 53, 51, 22, 67]]
theorem witChk_11_3_8 : checkRows3 witD_11_3 11 8 0 witRows_11_3_8 = true := by rfl
def witRows_11_3_9 : List (List Nat) :=
  [[19, 25, 25, 25, 25, 9, 25, 25, 25, 4, 25], [10, 43, 36, 36, 36, 9, 36, 36, 25, 14, 36], [19, 43, 58, 43, 43, 9, 43, 13, 0, 57, 31], [19, 43, 44, 56, 17, 9, 8, 36, 25, 41, 85], [19, 7, 85, 16, 60, 9, 37, 36, 25, 57, 27], [19, 19, 19, 19, 19, 9, 19, 2, 19, 22, 19], [19, 33, 11, 50, 29, 9, 49, 36, 25, 57, 6], [19, 43, 1, 46, 78, 9, 39, 36, 12, 57, 68], [9, 9, 9, 9, 9, 9, 9, 9, 25, 57, 9], [76, 20, 76, 21, 5, 64, 61, 76, 76, 48, 40], [19, 34, 85, 3, 24, 9, 15, 36, 25, 57, 67]]
theorem witChk_11_3_9 : checkRows3 witD_11_3 11 9 0 witRows_11_3_9 = true := by rfl
def witRows_11_3_10 : List (List Nat) :=
  [[47, 7, 74, 21, 29, 18, 39, 45, 25, 4, 68], [10, 7, 52, 21, 29, 30, 39, 36, 51, 14, 68], [42, 7, 58, 21, 29, 84, 39, 13, 0, 83, 31], [83, 7, 44, 21, 17, 28, 8, 83, 83, 41, 68], [7, 7, 7, 7, 29, 7, 7, 7, 7, 7, 27], [19, 7, 65, 21, 29, 55, 39, 2, 35, 22, 68], [29, 7, 11, 21, 29, 29, 39, 29, 29, 29, 6], [39, 7, 1, 21, 29, 39, 39, 53, 12, 39, 68], [32, 7, 38, 21, 29, 9, 39, 26, 54, 71, 23], [21, 7, 21, 21, 5, 21, 21, 21, 21, 48, 40], [73, 34, 73, 3, 24, 73, 15, 73, 73, 57, 67]]
theorem witChk_11_3_10 : checkRows3 witD_11_3 11 10 0 witRows_11_3_10 = true := by rfl

def witL_11_3 : List (State 11 3) := (wToList witD_11_3).map (mk3 (by decide : 0 < 11))
theorem witL_11_3_length : witL_11_3.length = 92 := by rfl
theorem witL_11_3_isDom : IsDomList (HanoiAdj (p := 11) (n := 3)) witL_11_3 := by
  intro v
  have hv0 : (v ⟨0, by decide⟩).val < 11 := (v ⟨0, by decide⟩).isLt
  have hv1 : (v ⟨1, by decide⟩).val < 11 := (v ⟨1, by decide⟩).isLt
  rcases (by omega : (v ⟨0, by decide⟩).val = 0 ∨ (v ⟨0, by decide⟩).val = 1 ∨ (v ⟨0, by decide⟩).val = 2 ∨ (v ⟨0, by decide⟩).val = 3 ∨ (v ⟨0, by decide⟩).val = 4 ∨ (v ⟨0, by decide⟩).val = 5 ∨ (v ⟨0, by decide⟩).val = 6 ∨ (v ⟨0, by decide⟩).val = 7 ∨ (v ⟨0, by decide⟩).val = 8 ∨ (v ⟨0, by decide⟩).val = 9 ∨ (v ⟨0, by decide⟩).val = 10) with h0 | h1 | h2 | h3 | h4 | h5 | h6 | h7 | h8 | h9 | h10
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 11) 0 witRows_11_3_0 _ (Nat.zero_le _) hv1 witChk_11_3_0 v h0 rfl
    exact ⟨mk3 (by decide : 0 < 11) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 11) 0 witRows_11_3_1 _ (Nat.zero_le _) hv1 witChk_11_3_1 v h1 rfl
    exact ⟨mk3 (by decide : 0 < 11) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 11) 0 witRows_11_3_2 _ (Nat.zero_le _) hv1 witChk_11_3_2 v h2 rfl
    exact ⟨mk3 (by decide : 0 < 11) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 11) 0 witRows_11_3_3 _ (Nat.zero_le _) hv1 witChk_11_3_3 v h3 rfl
    exact ⟨mk3 (by decide : 0 < 11) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 11) 0 witRows_11_3_4 _ (Nat.zero_le _) hv1 witChk_11_3_4 v h4 rfl
    exact ⟨mk3 (by decide : 0 < 11) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 11) 0 witRows_11_3_5 _ (Nat.zero_le _) hv1 witChk_11_3_5 v h5 rfl
    exact ⟨mk3 (by decide : 0 < 11) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 11) 0 witRows_11_3_6 _ (Nat.zero_le _) hv1 witChk_11_3_6 v h6 rfl
    exact ⟨mk3 (by decide : 0 < 11) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 11) 0 witRows_11_3_7 _ (Nat.zero_le _) hv1 witChk_11_3_7 v h7 rfl
    exact ⟨mk3 (by decide : 0 < 11) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 11) 0 witRows_11_3_8 _ (Nat.zero_le _) hv1 witChk_11_3_8 v h8 rfl
    exact ⟨mk3 (by decide : 0 < 11) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 11) 0 witRows_11_3_9 _ (Nat.zero_le _) hv1 witChk_11_3_9 v h9 rfl
    exact ⟨mk3 (by decide : 0 < 11) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkRows3_sound (by decide : 0 < 11) 0 witRows_11_3_10 _ (Nat.zero_le _) hv1 witChk_11_3_10 v h10 rfl
    exact ⟨mk3 (by decide : 0 < 11) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩

def witD_4_4 : WTree (Nat × Nat × Nat × Nat) :=
  (.node 24 (.node 12 (.node 6 (.node 3 (.node 1 (.leaf (1, 0, 1, 2)) (.node 1 (.leaf (3, 0, 3, 2)) (.leaf (0, 2, 2, 1)))) (.node 1 (.leaf (2, 3, 3, 0)) (.node 1 (.leaf (0, 2, 1, 0)) (.leaf (0, 0, 2, 3))))) (.node 3 (.node 1 (.leaf (1, 0, 0, 3)) (.node 1 (.leaf (1, 3, 2, 0)) (.leaf (2, 1, 3, 3)))) (.node 1 (.leaf (3, 0, 0, 1)) (.node 1 (.leaf (0, 2, 0, 0)) (.leaf (3, 3, 1, 2)))))) (.node 6 (.node 3 (.node 1 (.leaf (1, 0, 2, 2)) (.node 1 (.leaf (2, 0, 0, 0)) (.leaf (0, 0, 1, 0)))) (.node 1 (.leaf (3, 3, 2, 3)) (.node 1 (.leaf (0, 3, 3, 2)) (.leaf (3, 3, 2, 1))))) (.node 3 (.node 1 (.leaf (1, 2, 0, 2)) (.node 1 (.leaf (3, 2, 3, 0)) (.leaf (1, 1, 2, 1)))) (.node 1 (.leaf (1, 3, 3, 3)) (.node 1 (.leaf (3, 1, 2, 3)) (.leaf (0, 2, 1, 1))))))) (.node 12 (.node 6 (.node 3 (.node 1 (.leaf (1, 0, 3, 1)) (.node 1 (.leaf (3, 2, 2, 0)) (.leaf (2, 2, 1, 2)))) (.node 1 (.leaf (2, 1, 0, 2)) (.node 1 (.leaf (2, 1, 3, 1)) (.leaf (3, 2, 3, 3))))) (.node 3 (.node 1 (.leaf (3, 3, 1, 0)) (.node 1 (.leaf (0, 2, 2, 3)) (.leaf (2, 1, 1, 1)))) (.node 1 (.leaf (0, 2, 2, 2)) (.node 1 (.leaf (1, 0, 2, 1)) (.leaf (2, 3, 1, 3)))))) (.node 6 (.node 3 (.node 1 (.leaf (1, 1, 3, 0)) (.node 1 (.leaf (1, 0, 2, 0)) (.leaf (0, 0, 0, 1)))) (.node 1 (.leaf (1, 1, 1, 0)) (.node 1 (.leaf (2, 3, 3, 1)) (.leaf (0, 3, 0, 1))))) (.node 3 (.node 1 (.leaf (3, 1, 2, 0)) (.node 1 (.leaf (2, 1, 2, 2)) (.leaf (2, 2, 0, 1)))) (.node 2 (.node 1 (.leaf (1, 0, 1, 1)) (.leaf (3, 2, 1, 3))) (.node 1 (.leaf (0, 1, 1, 2)) (.leaf (0, 1, 0, 3))))))))

def witBs_4_4_0 : List (List (List Nat)) :=
  [[[13, 9, 38, 6], [14, 45, 0, 5], [14, 5, 12, 5], [14, 24, 1, 5]], [[10, 41, 27, 48], [4, 23, 47, 47], [42, 2, 33, 22], [36, 28, 16, 8]], [[10, 41, 18, 48], [4, 23, 26, 46], [25, 2, 33, 2], [4, 23, 16, 29]], [[10, 41, 41, 48], [4, 23, 11, 35], [7, 2, 33, 15], [3, 16, 16, 21]]]
theorem witChk_4_4_0 : checkD1s4 witD_4_4 4 0 0 witBs_4_4_0 = true := by rfl
def witBs_4_4_1 : List (List (List Nat)) :=
  [[[13, 9, 6, 6], [14, 45, 0, 0], [7, 24, 12, 5], [37, 24, 1, 21]], [[36, 20, 27, 48], [39, 32, 39, 39], [36, 20, 43, 22], [36, 20, 36, 8]], [[10, 44, 18, 6], [4, 23, 0, 46], [7, 2, 12, 31], [19, 24, 18, 21]], [[7, 41, 18, 6], [30, 45, 0, 35], [7, 17, 12, 15], [3, 24, 16, 21]]]
theorem witChk_4_4_1 : checkD1s4 witD_4_4 4 1 0 witBs_4_4_1 = true := by rfl
def witBs_4_4_2 : List (List (List Nat)) :=
  [[[13, 9, 27, 6], [14, 32, 0, 35], [37, 34, 12, 5], [3, 24, 1, 8]], [[13, 28, 27, 8], [39, 32, 47, 35], [42, 20, 43, 22], [3, 28, 27, 8]], [[10, 44, 18, 44], [4, 23, 26, 46], [25, 2, 33, 31], [19, 44, 26, 29]], [[13, 41, 27, 35], [30, 32, 11, 35], [7, 17, 43, 15], [3, 3, 16, 8]]]
theorem witChk_4_4_2 : checkD1s4 witD_4_4 4 2 0 witBs_4_4_2 = true := by rfl
def witBs_4_4_3 : List (List (List Nat)) :=
  [[[13, 9, 9, 6], [14, 45, 0, 46], [25, 34, 12, 5], [19, 1, 1, 29]], [[42, 9, 27, 22], [39, 32, 47, 46], [25, 20, 43, 22], [19, 28, 1, 8]], [[10, 9, 18, 46], [4, 23, 26, 46], [25, 2, 33, 22], [19, 19, 1, 29]], [[30, 17, 11, 15], [11, 17, 11, 15], [7, 17, 11, 15], [3, 40, 16, 21]]]
theorem witChk_4_4_3 : checkD1s4 witD_4_4 4 3 0 witBs_4_4_3 = true := by rfl

def witL_4_4 : List (State 4 4) := (wToList witD_4_4).map (mk4 (by decide : 0 < 4))
theorem witL_4_4_length : witL_4_4.length = 49 := by rfl
theorem witL_4_4_isDom : IsDomList (HanoiAdj (p := 4) (n := 4)) witL_4_4 := by
  intro v
  have hv0 : (v ⟨0, by decide⟩).val < 4 := (v ⟨0, by decide⟩).isLt
  have hv1 : (v ⟨1, by decide⟩).val < 4 := (v ⟨1, by decide⟩).isLt
  rcases (by omega : (v ⟨0, by decide⟩).val = 0 ∨ (v ⟨0, by decide⟩).val = 1 ∨ (v ⟨0, by decide⟩).val = 2 ∨ (v ⟨0, by decide⟩).val = 3) with h0 | h1 | h2 | h3
  · obtain ⟨t, ht, hcb⟩ := checkD1s4_sound (by decide : 0 < 4) 0 witBs_4_4_0 _ (Nat.zero_le _) hv1 witChk_4_4_0 v h0 rfl
    exact ⟨mk4 (by decide : 0 < 4) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkD1s4_sound (by decide : 0 < 4) 0 witBs_4_4_1 _ (Nat.zero_le _) hv1 witChk_4_4_1 v h1 rfl
    exact ⟨mk4 (by decide : 0 < 4) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkD1s4_sound (by decide : 0 < 4) 0 witBs_4_4_2 _ (Nat.zero_le _) hv1 witChk_4_4_2 v h2 rfl
    exact ⟨mk4 (by decide : 0 < 4) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩
  · obtain ⟨t, ht, hcb⟩ := checkD1s4_sound (by decide : 0 < 4) 0 witBs_4_4_3 _ (Nat.zero_le _) hv1 witChk_4_4_3 v h3 rfl
    exact ⟨mk4 (by decide : 0 < 4) t, List.mem_map.mpr ⟨t, ht, rfl⟩, hcb⟩

theorem domination_H43_exact :
    (∃ L : List (State 4 3), L.length = 13 ∧ IsDomList (HanoiAdj (p := 4) (n := 3)) L) ∧
    (∀ L : List (State 4 3), IsDomList (HanoiAdj (p := 4) (n := 3)) L → 13 ≤ L.length) :=
  ⟨⟨witL_4_3, witL_4_3_length, witL_4_3_isDom⟩, H43_dom_lower_bound⟩

theorem domination_strict_separation_p4_ge_four {n : Nat} (hn : 4 ≤ n) :
    ∃ LH : List (State 4 n), IsDomList (HanoiAdj (p := 4) (n := n)) LH ∧
      ∀ LS : List (State 4 n), IsDomList (SierpinskiAdj (p := 4) (n := n)) LS →
        LH.length < LS.length :=
  domination_strict_separation_of_dom4 (by decide : 1 ≤ 4) hn witL_4_4_isDom
    (by rw [witL_4_4_length]; decide)

theorem domination_strict_separation_p5 {n : Nat} (hn : 3 ≤ n) :
    ∃ LH : List (State 5 n), IsDomList (HanoiAdj (p := 5) (n := n)) LH ∧
      ∀ LS : List (State 5 n), IsDomList (SierpinskiAdj (p := 5) (n := n)) LS →
        LH.length < LS.length :=
  domination_strict_separation_of_dom3 (by decide : 1 ≤ 5) hn witL_5_3_isDom
    (by rw [witL_5_3_length]; decide)

theorem domination_strict_separation_p6 {n : Nat} (hn : 3 ≤ n) :
    ∃ LH : List (State 6 n), IsDomList (HanoiAdj (p := 6) (n := n)) LH ∧
      ∀ LS : List (State 6 n), IsDomList (SierpinskiAdj (p := 6) (n := n)) LS →
        LH.length < LS.length :=
  domination_strict_separation_of_dom3 (by decide : 1 ≤ 6) hn witL_6_3_isDom
    (by rw [witL_6_3_length]; decide)

theorem domination_strict_separation_p7 {n : Nat} (hn : 3 ≤ n) :
    ∃ LH : List (State 7 n), IsDomList (HanoiAdj (p := 7) (n := n)) LH ∧
      ∀ LS : List (State 7 n), IsDomList (SierpinskiAdj (p := 7) (n := n)) LS →
        LH.length < LS.length :=
  domination_strict_separation_of_dom3 (by decide : 1 ≤ 7) hn witL_7_3_isDom
    (by rw [witL_7_3_length]; decide)

theorem domination_strict_separation_p9 {n : Nat} (hn : 3 ≤ n) :
    ∃ LH : List (State 9 n), IsDomList (HanoiAdj (p := 9) (n := n)) LH ∧
      ∀ LS : List (State 9 n), IsDomList (SierpinskiAdj (p := 9) (n := n)) LS →
        LH.length < LS.length :=
  domination_strict_separation_of_dom3 (by decide : 1 ≤ 9) hn witL_9_3_isDom
    (by rw [witL_9_3_length]; decide)

theorem domination_strict_separation_p11 {n : Nat} (hn : 3 ≤ n) :
    ∃ LH : List (State 11 n), IsDomList (HanoiAdj (p := 11) (n := n)) LH ∧
      ∀ LS : List (State 11 n), IsDomList (SierpinskiAdj (p := 11) (n := n)) LS →
        LH.length < LS.length :=
  domination_strict_separation_of_dom3 (by decide : 1 ≤ 11) hn witL_11_3_isDom
    (by rw [witL_11_3_length]; decide)

theorem domination_strict_separation_all_p_ge_five {p n : Nat} (hp : 5 ≤ p) (hn : 3 ≤ n) :
    ∃ LH : List (State p n), IsDomList (HanoiAdj (p := p) (n := n)) LH ∧
      ∀ LS : List (State p n), IsDomList (SierpinskiAdj (p := p) (n := n)) LS →
        LH.length < LS.length := by
  by_cases hp12 : 12 ≤ p
  · exact domination_strict_separation_all_p_ge_twelve hp12 hn
  · have hcases : p = 5 ∨ p = 6 ∨ p = 7 ∨ p = 8 ∨ p = 9 ∨ p = 10 ∨ p = 11 := by omega
    rcases hcases with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact domination_strict_separation_p5 hn
    · exact domination_strict_separation_p6 hn
    · exact domination_strict_separation_p7 hn
    · exact domination_strict_separation_p8 hn
    · exact domination_strict_separation_p9 hn
    · exact domination_strict_separation_p10 hn
    · exact domination_strict_separation_p11 hn

def HasDomLt (p n : Nat) : Prop :=
  ∃ LH : List (State p n), IsDomList (HanoiAdj (p := p) (n := n)) LH ∧
    ∀ LS : List (State p n), IsDomList (SierpinskiAdj (p := p) (n := n)) LS →
      LH.length < LS.length

def HasDomGt (p n : Nat) : Prop :=
  ∃ LS : List (State p n), IsDomList (SierpinskiAdj (p := p) (n := n)) LS ∧
    ∀ LH : List (State p n), IsDomList (HanoiAdj (p := p) (n := n)) LH →
      LS.length < LH.length

def HasDomEq (p n : Nat) : Prop :=
  ∃ k : Nat,
    ((∃ LH : List (State p n), LH.length = k ∧ IsDomList (HanoiAdj (p := p) (n := n)) LH) ∧
     (∀ LH : List (State p n), IsDomList (HanoiAdj (p := p) (n := n)) LH → k ≤ LH.length)) ∧
    ((∃ LS : List (State p n), LS.length = k ∧ IsDomList (SierpinskiAdj (p := p) (n := n)) LS) ∧
     (∀ LS : List (State p n), IsDomList (SierpinskiAdj (p := p) (n := n)) LS → k ≤ LS.length))

theorem sierpinski_dom_n1_eq {p : Nat} (hp : 1 ≤ p) :
    (p ^ 1 + p) / (p + 1) = 1 := by
  rw [Nat.pow_one]
  apply Nat.le_antisymm
  · exact Nat.le_of_lt_succ ((Nat.div_lt_iff_lt_mul (Nat.succ_pos p)).mpr (by omega))
  · rw [Nat.le_div_iff_mul_le (Nat.succ_pos p)]; omega

theorem sierpinski_dom_n2_eq {p : Nat} (_hp : 1 ≤ p) :
    (p ^ 2 + p) / (p + 1) = p := by
  have h : p ^ 2 + p = p * (p + 1) := by
    rw [Nat.pow_two, Nat.mul_add, Nat.mul_one]
  rw [h, Nat.mul_div_cancel _ (Nat.succ_pos p)]

theorem sierpinski_dom_p1_eq {n : Nat} :
    (1 ^ n + 1) / (1 + 1) = 1 := by
  rw [Nat.one_pow]

theorem domination_hanoi_vs_sierpinski_complete {p n : Nat} (hp : 1 ≤ p) (hn : 1 ≤ n) :
    (p = 2 ∧ 3 ≤ n ∧ HasDomGt p n) ∨
    ((p = 1 ∨ p = 3 ∨ n = 1 ∨ n = 2 ∨ (p = 4 ∧ n = 3)) ∧ HasDomEq p n) ∨
    (((p = 4 ∧ 4 ≤ n) ∨ (5 ≤ p ∧ 3 ≤ n)) ∧ HasDomLt p n) := by
  by_cases hn1 : n = 1
  · subst hn1
    refine Or.inr (Or.inl ⟨Or.inr (Or.inr (Or.inl rfl)), 1, domination_H1_exact hp, ?_⟩)
    have hs := domination_sierpinski_exact hp (by decide : 1 ≤ 1)
    rw [sierpinski_dom_n1_eq hp] at hs
    exact hs
  · by_cases hn2 : n = 2
    · subst hn2
      refine Or.inr (Or.inl ⟨Or.inr (Or.inr (Or.inr (Or.inl rfl))), p, domination_H2_exact, ?_⟩)
      have hs := domination_sierpinski_exact hp (by decide : 1 ≤ 2)
      rw [sierpinski_dom_n2_eq hp] at hs
      exact hs
    · have hn3 : 3 ≤ n := by omega
      by_cases hp1 : p = 1
      · subst hp1
        refine Or.inr (Or.inl ⟨Or.inl rfl, 1, domination_Hp1_exact hn, ?_⟩)
        have hs := domination_sierpinski_exact (by decide : 1 ≤ 1) hn
        rw [sierpinski_dom_p1_eq] at hs
        exact hs
      · by_cases hp2 : p = 2
        · subst hp2
          exact Or.inl ⟨rfl, hn3, domination_p2_hanoi_gt_sierpinski hn3⟩
        · by_cases hp3 : p = 3
          · subst hp3
            refine Or.inr (Or.inl ⟨Or.inr (Or.inl rfl), (3 ^ n + 3) / 4,
              domination_Hp3_exact hn, ?_⟩)
            exact domination_sierpinski_exact (by decide : 1 ≤ 3) hn
          · by_cases hp4 : p = 4
            · subst hp4
              by_cases hn3eq : n = 3
              · subst hn3eq
                refine Or.inr (Or.inl ⟨Or.inr (Or.inr (Or.inr (Or.inr ⟨rfl, rfl⟩))),
                  13, domination_H43_exact, ?_⟩)
                have hs := domination_sierpinski_exact (by decide : 1 ≤ 4) (by decide : 1 ≤ 3)
                have hval : (4 ^ 3 + 4) / (4 + 1) = 13 := by decide
                rw [hval] at hs
                exact hs
              · have hn4 : 4 ≤ n := by omega
                exact Or.inr (Or.inr ⟨Or.inl ⟨rfl, hn4⟩,
                  domination_strict_separation_p4_ge_four hn4⟩)
            · have hp5 : 5 ≤ p := by omega
              exact Or.inr (Or.inr ⟨Or.inr ⟨hp5, hn3⟩,
                domination_strict_separation_all_p_ge_five hp5 hn3⟩)

/-! ## Section 1.10: Exact Chromatic Numbers of `H_p^n` and `S_p^n` -/

/-- A proper `k`-coloring assigns distinct colors to all adjacent vertices. -/
def IsProperColoring {V : Type} (Adj : V → V → Prop) (k : Nat) (c : V → Fin k) : Prop :=
  ∀ u v, Adj u v → c u ≠ c v

/-- Finite pigeonhole principle: an injective map `Fin p → Fin k` forces `p ≤ k`. -/
theorem fin_inj_le : ∀ (p k : Nat) (f : Fin p → Fin k),
    (∀ a b : Fin p, f a = f b → a = b) → p ≤ k
  | 0, k, _, _ => Nat.zero_le k
  | p + 1, 0, f, _ => absurd (f ⟨0, Nat.zero_lt_succ p⟩).isLt (Nat.not_lt_zero _)
  | p + 1, k + 1, f, hf => by
      let last := f ⟨p, Nat.lt_succ_self p⟩
      have hneLast : ∀ a : Fin p, (f ⟨a.val, Nat.lt_succ_of_lt a.isLt⟩).val ≠ last.val := by
        intro a heq
        have ha : (⟨a.val, Nat.lt_succ_of_lt a.isLt⟩ : Fin (p + 1)) = ⟨p, Nat.lt_succ_self p⟩ :=
          hf _ _ (Fin.ext heq)
        have : a.val = p := congrArg Fin.val ha
        have := a.isLt; omega
      let g : Fin p → Fin k := fun a =>
        let fa := f ⟨a.val, Nat.lt_succ_of_lt a.isLt⟩
        if h : fa.val < last.val then ⟨fa.val, Nat.lt_of_lt_of_le h (Nat.le_of_lt_succ last.isLt)⟩
        else ⟨fa.val - 1, by have := fa.isLt; have := hneLast a; omega⟩
      have hg : ∀ a b : Fin p, g a = g b → a = b := by
        intro a b hab
        have hv : (g a).val = (g b).val := congrArg Fin.val hab
        dsimp only [g] at hv
        by_cases ha : (f ⟨a.val, Nat.lt_succ_of_lt a.isLt⟩).val < last.val <;>
        by_cases hb : (f ⟨b.val, Nat.lt_succ_of_lt b.isLt⟩).val < last.val
        · simp only [ha, hb, dite_true] at hv
          have ha' := hf ⟨a.val, Nat.lt_succ_of_lt a.isLt⟩ ⟨b.val, Nat.lt_succ_of_lt b.isLt⟩
            (Fin.ext hv)
          exact Fin.ext (congrArg (Fin.val (n := p + 1)) ha')
        · simp only [ha, hb, dite_true, dite_false] at hv
          have := hneLast b; omega
        · simp only [ha, hb, dite_true, dite_false] at hv
          have := hneLast a; omega
        · simp only [ha, hb, dite_false] at hv
          have hla := hneLast a
          have hlb := hneLast b
          have ha' := hf ⟨a.val, Nat.lt_succ_of_lt a.isLt⟩ ⟨b.val, Nat.lt_succ_of_lt b.isLt⟩
            (Fin.ext (by omega))
          exact Fin.ext (congrArg (Fin.val (n := p + 1)) ha')
      exact Nat.succ_le_succ (fin_inj_le p k g hg)

/-- Canonical `p`-clique on disc 0 (all larger discs on peg 0). -/
def cliqueDisc0 {p n : Nat} (hp : 1 ≤ p) (_hn : 1 ≤ n) (a : Fin p) : State p n :=
  fun i => if i.val = 0 then a else ⟨0, hp⟩

theorem cliqueDisc0_hanoiAdj {p n : Nat} (hp : 1 ≤ p) (hn : 1 ≤ n) {a b : Fin p} (hab : a ≠ b) :
    HanoiAdj (cliqueDisc0 hp hn a) (cliqueDisc0 hp hn b) := by
  refine ⟨⟨0, hn⟩, ?_, ?_, ?_⟩
  · simpa [cliqueDisc0] using hab
  · intro i hi
    have hi0 : i.val ≠ 0 := fun e => hi (Fin.ext e)
    simp [cliqueDisc0, hi0]
  · intro j hj; exact absurd hj (Nat.not_lt_zero _)

theorem cliqueDisc0_sierpinskiAdj {p n : Nat} (hp : 1 ≤ p) (hn : 1 ≤ n) {a b : Fin p} (hab : a ≠ b) :
    SierpinskiAdj (cliqueDisc0 hp hn a) (cliqueDisc0 hp hn b) := by
  refine ⟨⟨0, hn⟩, ?_, ?_, ?_⟩
  · simpa [cliqueDisc0] using hab
  · intro i hi
    have hi0 : i.val ≠ 0 := by change 0 < i.val at hi; omega
    simp [cliqueDisc0, hi0]
  · intro j hj; exact absurd hj (Nat.not_lt_zero _)

theorem sierColor_proper {p n : Nat} (hn : 1 ≤ n) :
    IsProperColoring (SierpinskiAdj (p := p) (n := n)) p (fun v => v ⟨0, hn⟩) := by
  intro u v ⟨h, hne, _, hin⟩
  by_cases h0 : h.val = 0
  · have : (⟨0, hn⟩ : Fin n) = h := Fin.ext h0.symm
    rw [this]; exact hne
  · have hh : (⟨0, hn⟩ : Fin n).val < h.val := by change 0 < h.val; omega
    obtain ⟨hu, hv⟩ := hin ⟨0, hn⟩ hh
    dsimp only
    rw [hu, hv]
    exact fun e => hne e.symm

def sumFin : {m : Nat} → (Fin m → Nat) → Nat
  | 0, _ => 0
  | m + 1, f => sumFin (fun i : Fin m => f ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩) + f ⟨m, Nat.lt_succ_self m⟩

theorem add_mod_inj_right {s a b p : Nat} (ha : a < p) (hb : b < p)
    (h : (s + a) % p = (s + b) % p) : a = b := by
  have hp : 0 < p := Nat.lt_of_le_of_lt (Nat.zero_le a) ha
  have hs : s % p < p := Nat.mod_lt s hp
  have e1 : (s + a) % p = (s % p + a) % p := by rw [Nat.add_mod, Nat.mod_eq_of_lt ha]
  have e2 : (s + b) % p = (s % p + b) % p := by rw [Nat.add_mod, Nat.mod_eq_of_lt hb]
  rw [e1, e2] at h
  by_cases h1 : s % p + a < p <;> by_cases h2 : s % p + b < p
  · rw [Nat.mod_eq_of_lt h1, Nat.mod_eq_of_lt h2] at h; omega
  · have h2s : (s % p + b) % p = s % p + b - p := by
      rw [Nat.mod_eq_sub_mod (by omega), Nat.mod_eq_of_lt (by omega)]
    rw [Nat.mod_eq_of_lt h1, h2s] at h; omega
  · have h1s : (s % p + a) % p = s % p + a - p := by
      rw [Nat.mod_eq_sub_mod (by omega), Nat.mod_eq_of_lt (by omega)]
    rw [h1s, Nat.mod_eq_of_lt h2] at h; omega
  · have h1s : (s % p + a) % p = s % p + a - p := by
      rw [Nat.mod_eq_sub_mod (by omega), Nat.mod_eq_of_lt (by omega)]
    have h2s : (s % p + b) % p = s % p + b - p := by
      rw [Nat.mod_eq_sub_mod (by omega), Nat.mod_eq_of_lt (by omega)]
    rw [h1s, h2s] at h; omega

theorem add_mod_inj_left {s1 s2 c p : Nat} (hs1 : s1 < p) (hs2 : s2 < p)
    (h : (s1 + c) % p = (s2 + c) % p) : s1 = s2 := by
  rw [Nat.add_comm s1 c, Nat.add_comm s2 c] at h
  exact add_mod_inj_right hs1 hs2 h

theorem sumFin_mod_ne : ∀ {m p : Nat} (f g : Fin m → Fin p) (d : Fin m),
    f d ≠ g d → (∀ i : Fin m, i ≠ d → f i = g i) →
    sumFin (fun i => (f i).val) % p ≠ sumFin (fun i => (g i).val) % p
  | 0, _, _, _, d, _, _ => absurd d.isLt (Nat.not_lt_zero _)
  | m + 1, p, f, g, d, hne, hsame => by
      have hp : 0 < p := Nat.lt_of_le_of_lt (Nat.zero_le _) (f d).isLt
      let f' : Fin m → Fin p := fun i => f ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩
      let g' : Fin m → Fin p := fun i => g ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩
      by_cases hdm : d.val = m
      · have hd : d = ⟨m, Nat.lt_succ_self m⟩ := Fin.ext hdm
        have hfg' : (fun i : Fin m => (f' i).val) = (fun i : Fin m => (g' i).val) := by
          funext i
          have hine : (⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ : Fin (m + 1)) ≠ d := by
            intro e
            have h1 : i.val = d.val := congrArg (Fin.val (n := m + 1)) e
            have h2 : i.val < m := i.isLt
            omega
          exact congrArg Fin.val (hsame _ hine)
        change (sumFin (fun i => (f' i).val) + (f ⟨m, Nat.lt_succ_self m⟩).val) % p ≠
               (sumFin (fun i => (g' i).val) + (g ⟨m, Nat.lt_succ_self m⟩).val) % p
        rw [hfg']
        intro hmod
        have heq := add_mod_inj_right (f ⟨m, Nat.lt_succ_self m⟩).isLt
          (g ⟨m, Nat.lt_succ_self m⟩).isLt hmod
        exact hne (by rw [hd]; exact Fin.ext heq)
      · have hdm' : d.val < m := by have := d.isLt; omega
        let d' : Fin m := ⟨d.val, hdm'⟩
        have hne' : f' d' ≠ g' d' := by
          have : (⟨d'.val, Nat.lt_succ_of_lt hdm'⟩ : Fin (m + 1)) = d := Fin.ext rfl
          simpa [f', g', this] using hne
        have hsame' : ∀ i : Fin m, i ≠ d' → f' i = g' i := by
          intro i hi
          have hine : (⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ : Fin (m + 1)) ≠ d := by
            intro e; exact hi (Fin.ext (congrArg (Fin.val (n := m + 1)) e))
          exact hsame _ hine
        have ih := sumFin_mod_ne f' g' d' hne' hsame'
        have hmne : (⟨m, Nat.lt_succ_self m⟩ : Fin (m + 1)) ≠ d := by
          intro e; have := congrArg Fin.val e; exact hdm this.symm
        have hlast : f ⟨m, Nat.lt_succ_self m⟩ = g ⟨m, Nat.lt_succ_self m⟩ := hsame _ hmne
        change (sumFin (fun i => (f' i).val) + (f ⟨m, Nat.lt_succ_self m⟩).val) % p ≠
               (sumFin (fun i => (g' i).val) + (g ⟨m, Nat.lt_succ_self m⟩).val) % p
        rw [hlast]
        intro hmod
        let c := (g ⟨m, Nat.lt_succ_self m⟩).val
        have e1 : (sumFin (fun i => (f' i).val) + c) % p =
                  (sumFin (fun i => (f' i).val) % p + c) % p := by
          rw [Nat.add_mod, Nat.mod_eq_of_lt (g ⟨m, Nat.lt_succ_self m⟩).isLt]
        have e2 : (sumFin (fun i => (g' i).val) + c) % p =
                  (sumFin (fun i => (g' i).val) % p + c) % p := by
          rw [Nat.add_mod, Nat.mod_eq_of_lt (g ⟨m, Nat.lt_succ_self m⟩).isLt]
        change (sumFin (fun i => (f' i).val) + c) % p =
               (sumFin (fun i => (g' i).val) + c) % p at hmod
        rw [e1, e2] at hmod
        exact ih (add_mod_inj_left (Nat.mod_lt _ hp) (Nat.mod_lt _ hp) hmod)

theorem hanoiColor_proper {p n : Nat} (hp : 1 ≤ p) :
    IsProperColoring (HanoiAdj (p := p) (n := n)) p
      (fun v => ⟨sumFin (fun i => (v i).val) % p, Nat.mod_lt _ hp⟩) := by
  intro u v ⟨d, hne, hsame, _⟩ hcol
  have hmod : sumFin (fun i => (u i).val) % p = sumFin (fun i => (v i).val) % p :=
    congrArg Fin.val hcol
  exact sumFin_mod_ne u v d hne hsame hmod

/-- Exact chromatic number of `H_p^n`: `χ(H_p^n) = p` for all `1 ≤ p, 1 ≤ n`. -/
theorem chromatic_hanoi_exact {p n : Nat} (hp : 1 ≤ p) (hn : 1 ≤ n) :
    (∃ c : State p n → Fin p, IsProperColoring (HanoiAdj (p := p) (n := n)) p c) ∧
    (∀ k (c : State p n → Fin k), IsProperColoring (HanoiAdj (p := p) (n := n)) k c → p ≤ k) := by
  refine ⟨⟨_, hanoiColor_proper hp⟩, fun k c hc => ?_⟩
  apply fin_inj_le p k (fun a => c (cliqueDisc0 hp hn a))
  intro a b hab
  by_cases heq : a = b
  · exact heq
  · exact absurd hab (hc _ _ (cliqueDisc0_hanoiAdj hp hn heq))

/-- Exact chromatic number of `S_p^n`: `χ(S_p^n) = p` for all `1 ≤ p, 1 ≤ n`. -/
theorem chromatic_sierpinski_exact {p n : Nat} (hp : 1 ≤ p) (hn : 1 ≤ n) :
    (∃ c : State p n → Fin p, IsProperColoring (SierpinskiAdj (p := p) (n := n)) p c) ∧
    (∀ k (c : State p n → Fin k), IsProperColoring (SierpinskiAdj (p := p) (n := n)) k c → p ≤ k) := by
  refine ⟨⟨_, sierColor_proper hn⟩, fun k c hc => ?_⟩
  apply fin_inj_le p k (fun a => c (cliqueDisc0 hp hn a))
  intro a b hab
  by_cases heq : a = b
  · exact heq
  · exact absurd hab (hc _ _ (cliqueDisc0_sierpinskiAdj hp hn heq))

/-! ## Section 1.11: Walks, Exact Distances, and Diameter of `S_p^n` -/

/-- Graph walk of exact length `k` under adjacency relation `Adj`. -/
inductive Walk {V : Type} (Adj : V → V → Prop) : V → V → Nat → Prop
  | nil (u : V) : Walk Adj u u 0
  | cons {u w v : V} {k : Nat} : Adj u w → Walk Adj w v k → Walk Adj u v (k + 1)

theorem Walk.single {V : Type} {Adj : V → V → Prop} {u v : V} (h : Adj u v) :
    Walk Adj u v 1 :=
  Walk.cons h (Walk.nil v)

theorem Walk.trans {V : Type} {Adj : V → V → Prop} :
    ∀ {u v w : V} {k₁ k₂ : Nat}, Walk Adj u v k₁ → Walk Adj v w k₂ → Walk Adj u w (k₁ + k₂)
  | _, _, _, 0, k₂, Walk.nil _, h₂ => by simpa [Nat.zero_add] using h₂
  | _, _, _, _ + 1, k₂, Walk.cons hadj h₁, h₂ => by
      rw [Nat.succ_add]
      exact Walk.cons hadj (Walk.trans h₁ h₂)

theorem Walk.symm {V : Type} {Adj : V → V → Prop} (hsym : ∀ {x y}, Adj x y → Adj y x) :
    ∀ {u v : V} {k : Nat}, Walk Adj u v k → Walk Adj v u k
  | _, _, 0, Walk.nil u => Walk.nil u
  | _, _, _ + 1, Walk.cons hadj hrest => by
      have hr := Walk.symm hsym hrest
      exact Walk.trans hr (Walk.single (hsym hadj))

theorem Walk.map {U V : Type} {AdjU : U → U → Prop} {AdjV : V → V → Prop}
    (f : U → V) (hf : ∀ x y, AdjU x y → AdjV (f x) (f y)) :
    ∀ {u v : U} {k : Nat}, Walk AdjU u v k → Walk AdjV (f u) (f v) k
  | _, _, 0, Walk.nil u => Walk.nil (f u)
  | _, _, _ + 1, Walk.cons hadj hrest => Walk.cons (hf _ _ hadj) (Walk.map f hf hrest)

theorem Walk.eq_of_zero {V : Type} {Adj : V → V → Prop} {u v : V}
    (h : Walk Adj u v 0) : u = v := by
  cases h
  rfl

/-- Exact shortest-path distance predicate `d_Adj(u, v) = d`. -/
def HasDist {V : Type} (Adj : V → V → Prop) (u v : V) (d : Nat) : Prop :=
  Walk Adj u v d ∧ ∀ k, Walk Adj u v k → d ≤ k

theorem HasDist.unique {V : Type} {Adj : V → V → Prop} {u v : V} {d₁ d₂ : Nat}
    (h₁ : HasDist Adj u v d₁) (h₂ : HasDist Adj u v d₂) : d₁ = d₂ :=
  Nat.le_antisymm (h₁.2 d₂ h₂.1) (h₂.2 d₁ h₁.1)

theorem HasDist.symm {V : Type} {Adj : V → V → Prop} (hsym : ∀ {x y}, Adj x y → Adj y x)
    {u v : V} {d : Nat} (h : HasDist Adj u v d) : HasDist Adj v u d :=
  ⟨Walk.symm hsym h.1, fun k hk => h.2 k (Walk.symm hsym hk)⟩

theorem HasDist.of_iso {U V : Type} {AdjU : U → U → Prop} {AdjV : V → V → Prop}
    (f : U → V) (g : V → U)
    (hfg : ∀ u, g (f u) = u) (_hgf : ∀ v, f (g v) = v)
    (hf : ∀ x y, AdjU x y → AdjV (f x) (f y))
    (hg : ∀ x y, AdjV x y → AdjU (g x) (g y))
    {u v : U} {d : Nat} (hd : HasDist AdjU u v d) : HasDist AdjV (f u) (f v) d := by
  refine ⟨Walk.map f hf hd.1, fun k hk => ?_⟩
  have hk' := Walk.map g hg hk
  rw [hfg u, hfg v] at hk'
  exact hd.2 k hk'

/-- Extreme (all-on-peg-`a`) state of `H_p^n` and `S_p^n`. -/
def extState {p n : Nat} (a : Fin p) : State p n := fun _ => a

/-- Drop the largest disc `n` from a `State p (n + 1)`. -/
def restrictState {p n : Nat} (v : State p (n + 1)) : State p n :=
  fun i => v ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩

/-- Append disc `n` on peg `c` to a `State p n`. -/
def snocState {p n : Nat} (v : State p n) (c : Fin p) : State p (n + 1) :=
  fun i => if h : i.val < n then v ⟨i.val, h⟩ else c

theorem snocState_lt {p n : Nat} (v : State p n) (c : Fin p) (i : Fin (n + 1)) (hi : i.val < n) :
    snocState v c i = v ⟨i.val, hi⟩ := by
  simp [snocState, hi]

theorem snocState_last {p n : Nat} (v : State p n) (c : Fin p) :
    snocState v c ⟨n, Nat.lt_succ_self n⟩ = c := by
  simp [snocState]

theorem restrictState_snocState {p n : Nat} (v : State p n) (c : Fin p) :
    restrictState (snocState v c) = v := by
  funext i
  simp [restrictState, snocState, i.isLt]

theorem snocState_restrictState {p n : Nat} (v : State p (n + 1)) :
    snocState (restrictState v) (v ⟨n, Nat.lt_succ_self n⟩) = v := by
  funext i
  by_cases hi : i.val < n
  · simp [snocState, restrictState, hi]
  · have hie : i.val = n := by have := i.isLt; omega
    have hi_eq : i = ⟨n, Nat.lt_succ_self n⟩ := Fin.ext hie
    subst hi_eq
    simp [snocState]

theorem restrictState_extState {p n : Nat} (a : Fin p) :
    restrictState (extState (n := n + 1) a) = extState a := by
  rfl

theorem snocState_extState {p n : Nat} (a : Fin p) :
    snocState (extState (n := n) a) a = extState a := by
  funext i
  by_cases hi : i.val < n
  · simp [snocState, extState, hi]
  · simp [snocState, extState, hi]

theorem sierpinskiAdj_snocState {p n : Nat} {u v : State p n} (c : Fin p)
    (h : SierpinskiAdj u v) :
    SierpinskiAdj (snocState u c) (snocState v c) := by
  obtain ⟨k, hne, hout, hin⟩ := h
  refine ⟨⟨k.val, Nat.lt_succ_of_lt k.isLt⟩, ?_, ?_, ?_⟩
  · simpa [snocState, k.isLt] using hne
  · intro i hi
    by_cases hin' : i.val < n
    · have hklt : k.val < i.val := hi
      simpa [snocState, hin'] using hout ⟨i.val, hin'⟩ hklt
    · simp [snocState, hin']
  · intro j hj
    have hj' : j.val < n := Nat.lt_trans hj k.isLt
    have hjk : j.val < k.val := hj
    simpa [snocState, hj', k.isLt] using hin ⟨j.val, hj'⟩ hjk

theorem dite_true_eq {c : Prop} [Decidable c] {α : Type} {t : c → α} {f : ¬ c → α} (h : c) :
    (if h' : c then t h' else f h') = t h := by simp [h]

theorem dite_false_eq {c : Prop} [Decidable c] {α : Type} {t : c → α} {f : ¬ c → α} (h : ¬ c) :
    (if h' : c then t h' else f h') = f h := by simp [h]

theorem sierpinskiAdj_snoc_ext {p n : Nat} {a c : Fin p} (hca : c ≠ a) :
    SierpinskiAdj (snocState (extState (n := n) a) c) (snocState (extState (n := n) c) a) := by
  have htu : snocState (extState (n := n) a) c ⟨n, Nat.lt_succ_self n⟩ = c :=
    dite_false_eq (fun h => absurd h (Nat.lt_irrefl n))
  have htv : snocState (extState (n := n) c) a ⟨n, Nat.lt_succ_self n⟩ = a :=
    dite_false_eq (fun h => absurd h (Nat.lt_irrefl n))
  refine ⟨⟨n, Nat.lt_succ_self n⟩, ?_, ?_, ?_⟩
  · rw [htu, htv]; exact hca
  · intro i hi
    have h1 : n < i.val := hi
    have h2 := i.isLt
    exact absurd (Nat.lt_of_lt_of_le h1 (Nat.le_of_lt_succ h2)) (Nat.lt_irrefl _)
  · intro j hj
    have hjn : j.val < n := hj
    have hu : snocState (extState (n := n) a) c j = a := dite_true_eq hjn
    have hv : snocState (extState (n := n) c) a j = c := dite_true_eq hjn
    rw [hu, hv, htu, htv]
    exact ⟨rfl, rfl⟩

/-- Binary-weighted distance potential `sierPhi a v = ∑_{v i ≠ a} 2^i`. -/
def sierPhi {p : Nat} : {n : Nat} → Fin p → State p n → Nat
  | 0, _, _ => 0
  | n + 1, a, v =>
      sierPhi a (restrictState v) + (if v ⟨n, Nat.lt_succ_self n⟩ = a then 0 else 2 ^ n)

theorem sierPhi_snoc {p n : Nat} (a c : Fin p) (v : State p n) :
    sierPhi a (snocState v c) = sierPhi a v + (if c = a then 0 else 2 ^ n) := by
  simp [sierPhi, restrictState_snocState, snocState_last]

theorem sierPhi_lt_pow {p : Nat} : ∀ (n : Nat) (a : Fin p) (v : State p n), sierPhi a v < 2 ^ n
  | 0, _, _ => Nat.zero_lt_one
  | n + 1, a, v => by
      have ih := sierPhi_lt_pow n a (restrictState v)
      simp only [sierPhi, Nat.pow_succ]
      by_cases h : v ⟨n, Nat.lt_succ_self n⟩ = a
      · simp [h]; omega
      · simp [h]; omega

theorem sierPhi_ext_self {p : Nat} : ∀ (n : Nat) (a : Fin p), sierPhi a (extState (n := n) a) = 0
  | 0, _ => rfl
  | n + 1, a => by
      simp [sierPhi, restrictState_extState, extState, sierPhi_ext_self n a]

theorem sierPhi_ext_ne {p : Nat} :
    ∀ (n : Nat) {a b : Fin p}, a ≠ b → sierPhi a (extState (n := n) b) = 2 ^ n - 1
  | 0, _, _, _ => rfl
  | n + 1, a, b, hab => by
      have ih := sierPhi_ext_ne n hab
      have hba : b ≠ a := hab.symm
      have hpow : 1 ≤ 2 ^ n := Nat.one_le_pow n 2 (by decide)
      simp [sierPhi, restrictState_extState, extState, hba, ih, Nat.pow_succ]
      omega

theorem sierPhi_step_le_one {p : Nat} : ∀ {n : Nat} (a : Fin p) {u v : State p n},
    SierpinskiAdj u v → sierPhi a u ≤ sierPhi a v + 1 ∧ sierPhi a v ≤ sierPhi a u + 1
  | 0, _, _, _, ⟨h, _⟩ => absurd h.isLt (Nat.not_lt_zero _)
  | n + 1, a, u, v, ⟨h, hne, hout, hin⟩ => by
      by_cases hn : h.val = n
      · have h_eq : h = ⟨n, Nat.lt_succ_self n⟩ := Fin.ext hn
        subst h_eq
        have hru : restrictState u = extState (v ⟨n, Nat.lt_succ_self n⟩) := by
          funext j
          exact (hin ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩ j.isLt).1
        have hrv : restrictState v = extState (u ⟨n, Nat.lt_succ_self n⟩) := by
          funext j
          exact (hin ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩ j.isLt).2
        have hpow : 1 ≤ 2 ^ n := Nat.one_le_pow n 2 (by decide)
        by_cases hua : u ⟨n, Nat.lt_succ_self n⟩ = a
        · have hva : v ⟨n, Nat.lt_succ_self n⟩ ≠ a := by rw [← hua]; exact hne.symm
          have hpu := sierPhi_ext_ne n (Ne.symm hva)
          have hpv := sierPhi_ext_self n a
          simp only [sierPhi, hru, hrv, hua, hva, ite_true, ite_false, hpu, hpv]
          omega
        · by_cases hva : v ⟨n, Nat.lt_succ_self n⟩ = a
          · have hpu := sierPhi_ext_self n a
            have hpv := sierPhi_ext_ne n (Ne.symm hua)
            simp only [sierPhi, hru, hrv, hua, hva, ite_true, ite_false, hpu, hpv]
            omega
          · have hpu := sierPhi_ext_ne n (Ne.symm hva)
            have hpv := sierPhi_ext_ne n (Ne.symm hua)
            simp only [sierPhi, hru, hrv, hua, hva, ite_false, hpu, hpv]
            omega
      · have hlt : h.val < n := by have := h.isLt; omega
        have h_top : u ⟨n, Nat.lt_succ_self n⟩ = v ⟨n, Nat.lt_succ_self n⟩ :=
          hout ⟨n, Nat.lt_succ_self n⟩ hlt
        have hadj_r : SierpinskiAdj (restrictState u) (restrictState v) := by
          refine ⟨⟨h.val, hlt⟩, hne, ?_, ?_⟩
          · intro i hi; exact hout ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ hi
          · intro j hj; exact hin ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩ hj
        have ih := sierPhi_step_le_one a hadj_r
        simp only [sierPhi, h_top]
        omega

theorem sierPhi_walk_le {p n : Nat} (a : Fin p) :
    ∀ {u v : State p n} {k : Nat}, Walk SierpinskiAdj u v k → sierPhi a u ≤ sierPhi a v + k
  | _, _, 0, Walk.nil _ => Nat.le_refl _
  | _, _, _ + 1, Walk.cons hadj hrest => by
      have h1 := (sierPhi_step_le_one a hadj).1
      have h2 := sierPhi_walk_le a hrest
      omega

/-- Constructive shortest walk from any state `v` to extreme state `extState a` in `S_p^n`. -/
theorem sierWalkToExt {p : Nat} :
    ∀ (n : Nat) (v : State p n) (a : Fin p),
      Walk (SierpinskiAdj (p := p) (n := n)) v (extState a) (sierPhi a v)
  | 0, v, a => by
      have hv : v = extState a := funext (fun i => Fin.elim0 i)
      subst hv
      exact Walk.nil _
  | n + 1, v, a => by
      let c := v ⟨n, Nat.lt_succ_self n⟩
      have hv : v = snocState (restrictState v) c := (snocState_restrictState v).symm
      by_cases hca : c = a
      · have ih := sierWalkToExt n (restrictState v) a
        have hm := Walk.map (fun w => snocState w a) (fun _ _ => sierpinskiAdj_snocState a) ih
        have hphi : sierPhi a v = sierPhi a (restrictState v) := by
          simp [sierPhi, hca, c]
        rw [hphi]
        rw [← hca, ← hv, hca, snocState_extState] at hm
        exact hm
      · have w1 := Walk.map (fun w => snocState w c) (fun _ _ => sierpinskiAdj_snocState c)
          (sierWalkToExt n (restrictState v) a)
        have w2 : Walk (SierpinskiAdj (p := p) (n := n + 1))
            (snocState (extState (n := n) a) c) (snocState (extState (n := n) c) a) 1 :=
          Walk.single (sierpinskiAdj_snoc_ext (n := n) hca)
        have w3 := Walk.map (fun w => snocState w a) (fun _ _ => sierpinskiAdj_snocState a)
          (sierWalkToExt n (extState c) a)
        rw [snocState_extState] at w3
        have wtot := Walk.trans (Walk.trans w1 w2) w3
        rw [← hv] at wtot
        have hlen : sierPhi a (restrictState v) + 1 + sierPhi a (extState (n := n) c) = sierPhi a v := by
          rw [sierPhi_ext_ne n (Ne.symm hca)]
          have hpow : 1 ≤ 2 ^ n := Nat.one_le_pow n 2 (by decide)
          simp only [sierPhi, c, hca, ite_false]
          omega
        rwa [hlen] at wtot

/-- Exact distance from any vertex `v` to extreme vertex `extState a` in `S_p^n`. -/
theorem sierpinski_ext_dist_exact {p n : Nat} (v : State p n) (a : Fin p) :
    HasDist (SierpinskiAdj (p := p) (n := n)) v (extState a) (sierPhi a v) := by
  refine ⟨sierWalkToExt n v a, fun k hk => ?_⟩
  have h := sierPhi_walk_le a hk
  rw [sierPhi_ext_self n a] at h
  omega

/-- Exact diameter of Sierpiński graphs: `diam(S_p^n) = 2^n - 1` for all `2 ≤ p, 1 ≤ n`. -/
theorem sierpinski_diameter_exact {p n : Nat} (hp : 2 ≤ p) (_hn : 1 ≤ n) :
    (∀ u v : State p n, ∃ k, k ≤ 2 ^ n - 1 ∧ Walk (SierpinskiAdj (p := p) (n := n)) u v k) ∧
    (∃ u v : State p n, HasDist (SierpinskiAdj (p := p) (n := n)) u v (2 ^ n - 1)) := by
  constructor
  · have upper : ∀ (m : Nat) (u v : State p m),
        ∃ k, k ≤ 2 ^ m - 1 ∧ Walk (SierpinskiAdj (p := p) (n := m)) u v k := by
      intro m
      induction m with
      | zero =>
          intro u v
          have huv : u = v := funext (fun i => Fin.elim0 i)
          subst huv
          exact ⟨0, by decide, Walk.nil u⟩
      | succ m ih =>
          intro u v
          let a := u ⟨m, Nat.lt_succ_self m⟩
          let b := v ⟨m, Nat.lt_succ_self m⟩
          by_cases hab : a = b
          · obtain ⟨k, hk, hw⟩ := ih (restrictState u) (restrictState v)
            have hm := Walk.map (fun w => snocState w a) (fun _ _ => sierpinskiAdj_snocState a) hw
            rw [show snocState (restrictState u) a = u from snocState_restrictState u] at hm
            rw [show snocState (restrictState v) a = v by
              rw [hab]; exact snocState_restrictState v] at hm
            have hpow : 1 ≤ 2 ^ m := Nat.one_le_pow m 2 (by decide)
            have hk' : k ≤ 2 ^ (m + 1) - 1 := by simp only [Nat.pow_succ]; omega
            exact ⟨k, hk', hm⟩
          · have w1 := Walk.map (fun w => snocState w a) (fun _ _ => sierpinskiAdj_snocState a)
              (sierWalkToExt m (restrictState u) b)
            rw [show snocState (restrictState u) a = u from snocState_restrictState u] at w1
            have w2 := Walk.single (sierpinskiAdj_snoc_ext (n := m) hab)
            have w3 := Walk.map (fun w => snocState w b) (fun _ _ => sierpinskiAdj_snocState b)
              (Walk.symm sierpinskiAdj_symm (sierWalkToExt m (restrictState v) a))
            rw [show snocState (restrictState v) b = v from snocState_restrictState v] at w3
            have wtot := Walk.trans (Walk.trans w1 w2) w3
            have hp1 := sierPhi_lt_pow m b (restrictState u)
            have hp2 := sierPhi_lt_pow m a (restrictState v)
            have hlen : sierPhi b (restrictState u) + 1 + sierPhi a (restrictState v) ≤ 2 ^ (m + 1) - 1 := by
              simp only [Nat.pow_succ]; omega
            exact ⟨_, hlen, wtot⟩
    exact upper n
  · let a : Fin p := ⟨0, by omega⟩
    let b : Fin p := ⟨1, by omega⟩
    have hab : a ≠ b := fun h => by
      have hv : (0 : Nat) = 1 := congrArg Fin.val h
      exact absurd hv (by decide)
    refine ⟨extState b, extState a, ?_⟩
    have hd := sierpinski_ext_dist_exact (extState (n := n) b) a
    rw [sierPhi_ext_ne n hab] at hd
    exact hd

/-! ## Section 1.12: Exact Metric Dimension `dim(S_p^n) = p - 1` -/

/-- A resolving list `R` separates every pair of distinct vertices `u ≠ v` by distance. -/
def IsResolvingList {V : Type} (Adj : V → V → Prop) (R : List V) : Prop :=
  ∀ u v : V, u ≠ v → ∃ w ∈ R, ∃ d₁ d₂ : Nat, HasDist Adj u w d₁ ∧ HasDist Adj v w d₂ ∧ d₁ ≠ d₂

theorem IsResolvingList.of_iso {U V : Type} {AdjU : U → U → Prop} {AdjV : V → V → Prop}
    (f : U → V) (g : V → U)
    (hfg : ∀ u, g (f u) = u) (hgf : ∀ v, f (g v) = v)
    (hf : ∀ x y, AdjU x y → AdjV (f x) (f y))
    (hg : ∀ x y, AdjV x y → AdjU (g x) (g y))
    {R : List U} (hR : IsResolvingList AdjU R) : IsResolvingList AdjV (R.map f) := by
  intro u v huv
  have hne : g u ≠ g v := fun h => huv (by rw [← hgf u, ← hgf v, h])
  obtain ⟨w, hw, d₁, d₂, hd1, hd2, hne_d⟩ := hR (g u) (g v) hne
  refine ⟨f w, List.mem_map.mpr ⟨w, hw, rfl⟩, d₁, d₂, ?_, ?_, hne_d⟩
  · have h1 := HasDist.of_iso f g hfg hgf hf hg hd1
    rwa [hgf u] at h1
  · have h2 := HasDist.of_iso f g hfg hgf hf hg hd2
    rwa [hgf v] at h2

theorem sierPhi_eq_iff {p : Nat} :
    ∀ (n : Nat) (a : Fin p) (u v : State p n),
      sierPhi a u = sierPhi a v ↔ (∀ i : Fin n, u i = a ↔ v i = a)
  | 0, _, _, _ => ⟨fun _ i => Fin.elim0 i, fun _ => rfl⟩
  | n + 1, a, u, v => by
      have hu_lt := sierPhi_lt_pow n a (restrictState u)
      have hv_lt := sierPhi_lt_pow n a (restrictState v)
      have ih := sierPhi_eq_iff n a (restrictState u) (restrictState v)
      constructor
      · intro hphi i
        simp only [sierPhi] at hphi
        have htop : u ⟨n, Nat.lt_succ_self n⟩ = a ↔ v ⟨n, Nat.lt_succ_self n⟩ = a := by
          by_cases hu : u ⟨n, Nat.lt_succ_self n⟩ = a <;> by_cases hv : v ⟨n, Nat.lt_succ_self n⟩ = a
          · exact ⟨fun _ => hv, fun _ => hu⟩
          · simp only [eq_true hu, eq_false hv, ite_true, ite_false, Nat.add_zero] at hphi; omega
          · simp only [eq_false hu, eq_true hv, ite_true, ite_false, Nat.add_zero] at hphi; omega
          · exact ⟨fun h => absurd h hu, fun h => absurd h hv⟩
        have hsub : sierPhi a (restrictState u) = sierPhi a (restrictState v) := by
          by_cases hu : u ⟨n, Nat.lt_succ_self n⟩ = a
          · have hv : v ⟨n, Nat.lt_succ_self n⟩ = a := htop.mp hu
            simp only [eq_true hu, eq_true hv, ite_true, Nat.add_zero] at hphi; exact hphi
          · have hv : v ⟨n, Nat.lt_succ_self n⟩ ≠ a := fun h => hu (htop.mpr h)
            simp only [eq_false hu, eq_false hv, ite_false] at hphi
            exact Nat.add_right_cancel hphi
        by_cases hin : i.val < n
        · have heq : (⟨i.val, Nat.lt_succ_of_lt hin⟩ : Fin (n + 1)) = i := Fin.ext rfl
          simpa [restrictState, heq] using ih.mp hsub ⟨i.val, hin⟩
        · have h1 := i.isLt
          have hval : i.val = n := by omega
          have hie : i = ⟨n, Nat.lt_succ_self n⟩ := Fin.ext hval
          rw [hie]; exact htop
      · intro hall
        have htop : (if u ⟨n, Nat.lt_succ_self n⟩ = a then 0 else 2 ^ n) =
                    (if v ⟨n, Nat.lt_succ_self n⟩ = a then 0 else 2 ^ n) := by
          have := hall ⟨n, Nat.lt_succ_self n⟩
          by_cases hu : u ⟨n, Nat.lt_succ_self n⟩ = a
          · simp [hu, this.mp hu]
          · have hv : v ⟨n, Nat.lt_succ_self n⟩ ≠ a := fun h => hu (this.mpr h)
            simp [hu, hv]
        have hsub : sierPhi a (restrictState u) = sierPhi a (restrictState v) :=
          ih.mpr (fun i => hall ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩)
        simp only [sierPhi, hsub, htop]

/-- Twin state matching `extState a` on discs `1..n-1` and `b` on disc `0`. -/
def twinState {p n : Nat} (hn : 1 ≤ n) (a b : Fin p) : State p n :=
  setDisc (extState a) ⟨0, hn⟩ b

theorem twinState_zero {p n : Nat} (hn : 1 ≤ n) (a b : Fin p) :
    twinState hn a b ⟨0, hn⟩ = b := setDisc_self _ _ _

theorem twinState_ne {p n : Nat} (hn : 1 ≤ n) (a b : Fin p) {i : Fin n} (hi : i.val ≠ 0) :
    twinState hn a b i = a := setDisc_ne _ (fun e => hi (congrArg Fin.val e)) _

theorem sierPhi_twinState {p : Nat} : ∀ (r : Nat) (hr : 1 ≤ r) {a b : Fin p}, a ≠ b →
    sierPhi a (twinState hr a b) = 1
  | 0, h, _, _, _ => by omega
  | 1, _, a, b, hab => by
      have h0 : twinState (by omega : 1 ≤ 1) a b ⟨0, Nat.lt_succ_self 0⟩ = b :=
        twinState_zero (by omega) a b
      change sierPhi a (restrictState (twinState (by omega : 1 ≤ 1) a b)) +
        (if twinState (by omega : 1 ≤ 1) a b ⟨0, Nat.lt_succ_self 0⟩ = a then 0 else 2 ^ 0) = 1
      have hz : sierPhi a (restrictState (twinState (by omega : 1 ≤ 1) a b)) = 0 := rfl
      rw [hz, h0, Nat.zero_add]; simp [hab.symm]
  | r + 2, _, a, b, hab => by
      have hr := sierPhi_twinState (r + 1) (by omega) hab
      have hres : restrictState (twinState (p := p) (n := r + 2) (by omega) a b) =
          twinState (p := p) (n := r + 1) (by omega) a b := by
        funext i
        dsimp [restrictState]
        by_cases hi0 : i.val = 0
        · have h1 : (⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ : Fin (r + 2)) = ⟨0, Nat.zero_lt_succ (r + 1)⟩ := Fin.ext hi0
          have h2 : i = ⟨0, Nat.zero_lt_succ r⟩ := Fin.ext hi0
          rw [h1, h2, twinState_zero, twinState_zero]
        · rw [twinState_ne (by omega : 1 ≤ r + 2) a b hi0, twinState_ne (by omega : 1 ≤ r + 1) a b hi0]
      have hlast : twinState (p := p) (n := r + 2) (by omega) a b ⟨r + 1, Nat.lt_succ_self (r + 1)⟩ = a :=
        twinState_ne _ a b (Nat.succ_ne_zero r)
      rw [sierPhi, hres, hlast, hr]; simp

theorem sierpinski_twin_lower {p m : Nat} (hm1 : 1 ≤ m) {a b : Fin p} (hab : a ≠ b) :
    ∀ {x v : State p (m + 1)} {k : Nat},
      Walk (SierpinskiAdj (p := p) (n := m + 1)) x v k →
      v = twinState (by omega) a b →
      x ⟨m, Nat.lt_succ_self m⟩ ≠ a → x ⟨m, Nat.lt_succ_self m⟩ ≠ b →
      sierPhi a x ≤ k
  | x, _, 0, Walk.nil _, hveq, hxa, _ => by
      have hxt : x ⟨m, Nat.lt_succ_self m⟩ = a := by
        rw [hveq]; exact twinState_ne _ a b (Nat.ne_of_gt hm1)
      exact absurd hxt hxa
  | x, v, k' + 1, Walk.cons hadj hrest, hveq, hxa, hxb => by
      rename_i y
      let tw := twinState (p := p) (n := m + 1) (by omega) a b
      by_cases hya : y ⟨m, Nat.lt_succ_self m⟩ = a
      · obtain ⟨h, hne, hout, hin⟩ := hadj
        have htop_eq : h.val = m := by
          apply Classical.byContradiction
          intro hne_m
          have h1 := h.isLt
          have hlt : h.val < m := by omega
          have := hout ⟨m, Nat.lt_succ_self m⟩ hlt
          exact hxa (this.trans hya)
        have h_eq : h = ⟨m, Nat.lt_succ_self m⟩ := Fin.ext htop_eq
        subst h_eq
        let e := x ⟨m, Nat.lt_succ_self m⟩
        have hea : e ≠ a := hxa
        have heb : e ≠ b := hxb
        have hx_j : ∀ j : Fin m, restrictState x j = a := fun j => by
          simpa [restrictState, hya] using (hin ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩ j.isLt).1
        have hy_j : ∀ j : Fin m, restrictState y j = e := fun j => by
          simpa [restrictState] using (hin ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩ j.isLt).2
        have hx_phi : sierPhi a x = 2 ^ m := by
          have hx_r : restrictState x = extState a := funext hx_j
          simp [sierPhi, hx_r, sierPhi_ext_self, e, hea]
        have hy_phi_e : sierPhi e y = 2 ^ m := by
          have hy_r : restrictState y = extState e := funext hy_j
          simp [sierPhi, hy_r, sierPhi_ext_self, hya, hea.symm]
        have htw_phi_e : sierPhi e tw = 2 ^ (m + 1) - 1 := by
          have gen : ∀ (r : Nat) (f : State p r), (∀ i : Fin r, f i = a ∨ f i = b) →
              sierPhi e f = 2 ^ r - 1 := by
            intro r; induction r with
            | zero => intro _ _; rfl
            | succ r ihr =>
                intro f hf
                have ih' := ihr (restrictState f) (fun i => hf ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩)
                have hne_c : f ⟨r, Nat.lt_succ_self r⟩ ≠ e := by
                  rcases hf ⟨r, Nat.lt_succ_self r⟩ with h | h <;> rw [h]
                  · exact hea.symm
                  · exact heb.symm
                have hpow : 1 ≤ 2 ^ r := Nat.one_le_pow r 2 (by decide)
                simp [sierPhi, ih', hne_c, Nat.pow_succ]; omega
          apply gen
          intro i
          dsimp [tw]
          by_cases hi0 : i.val = 0
          · right
            have hi_eq : i = ⟨0, Nat.zero_lt_succ m⟩ := Fin.ext hi0
            rw [hi_eq]; exact twinState_zero (by omega) a b
          · left; exact twinState_ne (by omega) a b hi0
        have hw_e := sierPhi_walk_le e (Walk.symm sierpinskiAdj_symm hrest)
        rw [hveq] at hw_e
        change sierPhi e tw ≤ sierPhi e y + k' at hw_e
        rw [htw_phi_e, hy_phi_e] at hw_e
        have hpow : 1 ≤ 2 ^ m := Nat.one_le_pow m 2 (by decide)
        simp only [Nat.pow_succ] at hw_e
        rw [hx_phi]
        omega
      · by_cases hyb : y ⟨m, Nat.lt_succ_self m⟩ = b
        · obtain ⟨h, hne, hout, hin⟩ := hadj
          have htop_eq : h.val = m := by
            apply Classical.byContradiction
            intro hne_m
            have h1 := h.isLt
            have hlt : h.val < m := by omega
            have := hout ⟨m, Nat.lt_succ_self m⟩ hlt
            exact hxb (this.trans hyb)
          have h_eq : h = ⟨m, Nat.lt_succ_self m⟩ := Fin.ext htop_eq
          subst h_eq
          let e := x ⟨m, Nat.lt_succ_self m⟩
          have hy_j : ∀ j : Fin m, restrictState y j = e := fun j => by
            simpa [restrictState] using (hin ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩ j.isLt).2
          have hy_phi : sierPhi a y = 2 ^ (m + 1) - 1 := by
            have hy_r : restrictState y = extState e := funext hy_j
            have hae : a ≠ e := fun h' => hxa h'.symm
            have hp1 := sierPhi_ext_ne m hae
            have hpow : 1 ≤ 2 ^ m := Nat.one_le_pow m 2 (by decide)
            have hite : (if y ⟨m, Nat.lt_succ_self m⟩ = a then 0 else 2 ^ m) = 2 ^ m := by
              simp [hyb, hab.symm]
            rw [sierPhi, hy_r, hp1, hite, Nat.pow_succ]; omega
          have htw_phi : sierPhi a tw = 1 := sierPhi_twinState (m + 1) (by omega) hab
          have hw_a := sierPhi_walk_le a hrest
          rw [hveq] at hw_a
          change sierPhi a y ≤ sierPhi a tw + k' at hw_a
          rw [hy_phi, htw_phi] at hw_a
          have hx_lt := sierPhi_lt_pow (m + 1) a x
          omega
        · have ih' := sierpinski_twin_lower hm1 hab hrest hveq hya hyb
          have hstep := (sierPhi_step_le_one a hadj).1
          omega

theorem sierpinski_twin_equidist {p n : Nat} (hn : 2 ≤ n) {a b : Fin p} (hab : a ≠ b)
    {w : State p n} (hwa : w ⟨n - 1, by omega⟩ ≠ a) (hwb : w ⟨n - 1, by omega⟩ ≠ b) :
    HasDist (SierpinskiAdj (p := p) (n := n)) w (twinState (by omega) a b) (sierPhi a w) := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have hm1 : 1 ≤ m := by omega
  let tw := twinState (p := p) (n := m + 1) (by omega) a b
  have hwalk_upper : Walk (SierpinskiAdj (p := p) (n := m + 1)) w tw (sierPhi a w) := by
    let c := w ⟨m, Nat.lt_succ_self m⟩
    have hw_snoc : snocState (restrictState w) c = w := snocState_restrictState w
    have w1 := Walk.map (fun z => snocState z c) (fun _ _ => sierpinskiAdj_snocState c)
      (sierWalkToExt m (restrictState w) a)
    rw [hw_snoc] at w1
    have hca : c ≠ a := hwa
    have hcb : c ≠ b := hwb
    have w2 := Walk.single (sierpinskiAdj_snoc_ext (n := m) hca)
    have htw_top : tw ⟨m, Nat.lt_succ_self m⟩ = a :=
      twinState_ne _ a b (Nat.ne_of_gt hm1)
    have htw_snoc : snocState (restrictState tw) a = tw := by
      rw [← htw_top]; exact snocState_restrictState tw
    have w3 := Walk.map (fun z => snocState z a) (fun _ _ => sierpinskiAdj_snocState a)
      (Walk.symm sierpinskiAdj_symm (sierWalkToExt m (restrictState tw) c))
    rw [htw_snoc] at w3
    have wtot := Walk.trans (Walk.trans w1 w2) w3
    have hphi_tw : sierPhi c (restrictState tw) = 2 ^ m - 1 := by
      have gen : ∀ (k : Nat) (f : State p k), (∀ i : Fin k, f i = a ∨ f i = b) →
          sierPhi c f = 2 ^ k - 1 := by
        intro k; induction k with
        | zero => intro _ _; rfl
        | succ k ihk =>
            intro f hf
            have ih' := ihk (restrictState f) (fun i => hf ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩)
            have htop_ne : f ⟨k, Nat.lt_succ_self k⟩ ≠ c := by
              rcases hf ⟨k, Nat.lt_succ_self k⟩ with h | h <;> rw [h]
              · exact hca.symm
              · exact hcb.symm
            have hpow : 1 ≤ 2 ^ k := Nat.one_le_pow k 2 (by decide)
            simp [sierPhi, ih', htop_ne, Nat.pow_succ]; omega
      apply gen
      intro i
      dsimp [restrictState, tw]
      by_cases hi0 : i.val = 0
      · right
        have h0 : (⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ : Fin (m + 1)) = ⟨0, Nat.zero_lt_succ m⟩ := Fin.ext hi0
        rw [h0]; exact twinState_zero (by omega) a b
      · left; exact twinState_ne (by omega) a b hi0
    have hlen : sierPhi a (restrictState w) + 1 + sierPhi c (restrictState tw) = sierPhi a w := by
      rw [hphi_tw]
      have hpow : 1 ≤ 2 ^ m := Nat.one_le_pow m 2 (by decide)
      simp [sierPhi, c, hca]; omega
    rwa [hlen] at wtot
  refine ⟨hwalk_upper, fun k hk => sierpinski_twin_lower hm1 hab hk rfl hwa hwb⟩

/-- Exact metric dimension of Sierpiński graphs: `dim(S_p^n) = p - 1` for all `2 ≤ p, 1 ≤ n`. -/
theorem sierpinski_metric_dim_exact {p n : Nat} (hp : 2 ≤ p) (hn : 1 ≤ n) :
    (∃ R : List (State p n), R.length = p - 1 ∧
      IsResolvingList (SierpinskiAdj (p := p) (n := n)) R) ∧
    (∀ R : List (State p n),
      IsResolvingList (SierpinskiAdj (p := p) (n := n)) R → p - 1 ≤ R.length) := by
  constructor
  · let R : List (State p n) :=
      (List.finRange (p - 1)).map (fun i => extState ⟨i.val, Nat.lt_of_lt_of_le i.isLt (Nat.sub_le p 1)⟩)
    refine ⟨R, ?_, ?_⟩
    · simp [R]
    · intro u v huv
      have hex : ∃ i : Fin n, u i ≠ v i := by
        apply Classical.byContradiction
        intro h
        apply huv
        funext i
        apply Classical.byContradiction
        intro hi
        exact h ⟨i, hi⟩
      obtain ⟨i, hi⟩ := hex
      let last : Fin p := ⟨p - 1, by omega⟩
      have hex_idx : ∃ j : Fin (p - 1),
          (⟨j.val, Nat.lt_of_lt_of_le j.isLt (Nat.sub_le p 1)⟩ : Fin p) = u i ∨
          (⟨j.val, Nat.lt_of_lt_of_le j.isLt (Nat.sub_le p 1)⟩ : Fin p) = v i := by
        by_cases hu : (u i).val < p - 1
        · exact ⟨⟨(u i).val, hu⟩, Or.inl (Fin.ext rfl)⟩
        · have hv : (v i).val < p - 1 := by
            have hu_lt := (u i).isLt
            have hv_lt := (v i).isLt
            have hne := fun e => hi (Fin.ext e)
            omega
          exact ⟨⟨(v i).val, hv⟩, Or.inr (Fin.ext rfl)⟩
      obtain ⟨j, hj⟩ := hex_idx
      let a : Fin p := ⟨j.val, Nat.lt_of_lt_of_le j.isLt (Nat.sub_le p 1)⟩
      have ha_mem : extState (n := n) a ∈ R :=
        List.mem_map.mpr ⟨j, List.mem_finRange j, rfl⟩
      refine ⟨extState a, ha_mem, sierPhi a u, sierPhi a v,
        sierpinski_ext_dist_exact u a, sierpinski_ext_dist_exact v a, ?_⟩
      intro hphi
      have heqv := (sierPhi_eq_iff n a u v).mp hphi i
      rcases hj with h | h
      · exact hi ((h.symm).trans (heqv.mp h.symm).symm)
      · exact hi ((heqv.mpr h.symm).trans h)
  · intro R hR
    apply Classical.byContradiction
    intro hlt
    have hR_lt : R.length + 1 < p := by omega
    let topVals : List (Fin p) := R.map (fun w => w ⟨n - 1, by omega⟩)
    have htv_len : topVals.length < p := by simp [topVals]; omega
    obtain ⟨a, ha_not⟩ := exists_not_mem_of_length_lt topVals htv_len
    let topVals' : List (Fin p) := a :: topVals
    have htv'_len : topVals'.length < p := by simp [topVals', topVals]; omega
    obtain ⟨b, hb_not⟩ := exists_not_mem_of_length_lt topVals' htv'_len
    have hab : a ≠ b := fun h => hb_not (List.mem_cons.mpr (Or.inl h.symm))
    have hb_not_tv : b ∉ topVals := fun h => hb_not (List.mem_cons.mpr (Or.inr h))
    let u : State p n := extState a
    let v : State p n := twinState hn a b
    have huv : u ≠ v := by
      intro h
      have h0 := congrFun h ⟨0, hn⟩
      simp [u, v, twinState, setDisc_self, extState] at h0
      exact hab h0
    obtain ⟨w, hw, d₁, d₂, hd1, hd2, hne_d⟩ := hR u v huv
    have hwa : w ⟨n - 1, by omega⟩ ≠ a := fun h =>
      ha_not (h ▸ List.mem_map.mpr ⟨w, hw, rfl⟩)
    have hwb : w ⟨n - 1, by omega⟩ ≠ b := fun h =>
      hb_not_tv (h ▸ List.mem_map.mpr ⟨w, hw, rfl⟩)
    by_cases hn1 : n = 1
    · subst hn1
      have hv_b : v = extState b := funext (fun i => by
        have h1 := i.isLt
        have hval : i.val = 0 := by omega
        have hi0 : i = ⟨0, Nat.lt_succ_self 0⟩ := Fin.ext hval
        rw [hi0]; exact twinState_zero (by omega) a b)
      have hd_wu : HasDist (SierpinskiAdj (p := p) (n := 1)) w u 1 := by
        have hs := sierpinski_ext_dist_exact w a
        have hpa : sierPhi a w = 1 := by
          have hz : sierPhi a (restrictState w) = 0 := rfl
          change sierPhi a (restrictState w) + (if w ⟨0, Nat.lt_succ_self 0⟩ = a then 0 else 2 ^ 0) = 1
          rw [hz, Nat.zero_add, ite_eq_right_iff.mpr (fun e => absurd e hwa)]
        rwa [hpa] at hs
      have hd_wv : HasDist (SierpinskiAdj (p := p) (n := 1)) w v 1 := by
        have hs := sierpinski_ext_dist_exact w b
        have hpb : sierPhi b w = 1 := by
          have hz : sierPhi b (restrictState w) = 0 := rfl
          change sierPhi b (restrictState w) + (if w ⟨0, Nat.lt_succ_self 0⟩ = b then 0 else 2 ^ 0) = 1
          rw [hz, Nat.zero_add, ite_eq_right_iff.mpr (fun e => absurd e hwb)]
        rw [hv_b]; rwa [hpb] at hs
      have h1 : d₁ = 1 := HasDist.unique hd1 (HasDist.symm sierpinskiAdj_symm hd_wu)
      have h2 : d₂ = 1 := HasDist.unique hd2 (HasDist.symm sierpinskiAdj_symm hd_wv)
      exact hne_d (h1.trans h2.symm)
    · have hn2 : 2 ≤ n := by omega
      have hd_wu := HasDist.symm sierpinskiAdj_symm (sierpinski_ext_dist_exact w a)
      have hd_wv := HasDist.symm sierpinskiAdj_symm (sierpinski_twin_equidist hn2 hab hwa hwb)
      have h1 : d₁ = sierPhi a w := HasDist.unique hd1 hd_wu
      have h2 : d₂ = sierPhi a w := HasDist.unique hd2 hd_wv
      exact hne_d (h1.trans h2.symm)

/-! ## Section 1.13: `S_3^n ≅ H_3^n`, Frame–Stewart Upper Bound, and Exact `1 ≤ n < p` Distances -/

/-- Swap the two pegs other than `c` in `Fin 3`, fixing `c`. -/
def swapOther3 (c x : Fin 3) : Fin 3 :=
  if h : x = c then c
  else ⟨3 - c.val - x.val, by
    have hc := c.isLt
    have hx := x.isLt
    have hne : x.val ≠ c.val := fun e => h (Fin.ext e)
    omega⟩

theorem swapOther3_self (c : Fin 3) : swapOther3 c c = c := by
  simp [swapOther3]

theorem swapOther3_invol (c x : Fin 3) : swapOther3 c (swapOther3 c x) = x := by
  have hall : ∀ c x : Fin 3, swapOther3 c (swapOther3 c x) = x := by decide
  exact hall c x

theorem swapOther3_inj (c x y : Fin 3) (h : swapOther3 c x = swapOther3 c y) : x = y := by
  have := congrArg (swapOther3 c) h
  simpa [swapOther3_invol] using this

theorem swapOther3_eq_self_iff (c x : Fin 3) : swapOther3 c x = c ↔ x = c := by
  constructor
  · intro h; apply swapOther3_inj c x c; simpa [swapOther3_self] using h
  · intro h; rw [h]; exact swapOther3_self c

theorem swapOther3_equivar (c a b : Fin 3) :
    swapOther3 (swapOther3 c a) (swapOther3 c b) = swapOther3 c (swapOther3 a b) := by
  have hall : ∀ c a b : Fin 3,
      swapOther3 (swapOther3 c a) (swapOther3 c b) = swapOther3 c (swapOther3 a b) := by decide
  exact hall c a b

theorem swapOther3_comm_pair {a b : Fin 3} (hab : a ≠ b) :
    swapOther3 a b = swapOther3 b a ∧ swapOther3 a b ≠ a ∧ swapOther3 a b ≠ b := by
  have hall : ∀ a b : Fin 3, a ≠ b →
      swapOther3 a b = swapOther3 b a ∧ swapOther3 a b ≠ a ∧ swapOther3 a b ≠ b := by decide
  exact hall a b hab

theorem hanoiAdj_map_swapOther3 {n : Nat} (c : Fin 3) {u v : State 3 n} (h : HanoiAdj u v) :
    HanoiAdj (fun i => swapOther3 c (u i)) (fun i => swapOther3 c (v i)) := by
  obtain ⟨d, hne, hsame, htop⟩ := h
  refine ⟨d, fun e => hne (swapOther3_inj c _ _ e), fun i hi => congrArg (swapOther3 c) (hsame i hi), ?_⟩
  intro j hj
  obtain ⟨h1, h2⟩ := htop j hj
  exact ⟨fun e => h1 (swapOther3_inj c _ _ e), fun e => h2 (swapOther3_inj c _ _ e)⟩

theorem hanoiAdj_map_swapOther3_iff {n : Nat} (c : Fin 3) (u v : State 3 n) :
    HanoiAdj (fun i => swapOther3 c (u i)) (fun i => swapOther3 c (v i)) ↔ HanoiAdj u v := by
  constructor
  · intro h
    have h' := hanoiAdj_map_swapOther3 c h
    simpa [swapOther3_invol] using h'
  · exact hanoiAdj_map_swapOther3 c

/-- Explicit self-inverse isomorphism mapping `S_3^n` vertices to `H_3^n` vertices. -/
def sierToHanoi3 : {n : Nat} → State 3 n → State 3 n
  | 0, u => u
  | n + 1, u =>
      snocState (fun i => swapOther3 (u ⟨n, Nat.lt_succ_self n⟩) (sierToHanoi3 (restrictState u) i))
        (u ⟨n, Nat.lt_succ_self n⟩)

theorem sierToHanoi3_lt {n : Nat} (u : State 3 (n + 1)) (i : Fin n) :
    sierToHanoi3 u ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ =
    swapOther3 (u ⟨n, Nat.lt_succ_self n⟩) (sierToHanoi3 (restrictState u) i) :=
  dite_true_eq i.isLt

theorem sierToHanoi3_top {n : Nat} (u : State 3 (n + 1)) :
    sierToHanoi3 u ⟨n, Nat.lt_succ_self n⟩ = u ⟨n, Nat.lt_succ_self n⟩ :=
  dite_false_eq (Nat.lt_irrefl n)

theorem sierToHanoi3_restrict {n : Nat} (u : State 3 (n + 1)) :
    restrictState (sierToHanoi3 u) =
    fun i => swapOther3 (u ⟨n, Nat.lt_succ_self n⟩) (sierToHanoi3 (restrictState u) i) :=
  funext (fun i => sierToHanoi3_lt u i)

theorem sierToHanoi3_swapOther3 :
    ∀ {n : Nat} (c : Fin 3) (u : State 3 n),
      sierToHanoi3 (fun i => swapOther3 c (u i)) = fun i => swapOther3 c (sierToHanoi3 u i)
  | 0, _, _ => funext (fun i => Fin.elim0 i)
  | n + 1, c, u => by
      funext i
      by_cases hin : i.val < n
      · let j : Fin n := ⟨i.val, hin⟩
        have hi_eq : i = ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩ := Fin.ext rfl
        rw [hi_eq, sierToHanoi3_lt, sierToHanoi3_lt]
        have ih := sierToHanoi3_swapOther3 c (restrictState u)
        have hres : restrictState (fun k => swapOther3 c (u k)) = fun k => swapOther3 c (restrictState u k) := rfl
        rw [hres, ih]
        exact swapOther3_equivar c _ _
      · have h1 := i.isLt
        have hval : i.val = n := by omega
        have hie : i = ⟨n, Nat.lt_succ_self n⟩ := Fin.ext hval
        rw [hie, sierToHanoi3_top, sierToHanoi3_top]

theorem sierToHanoi3_invol : ∀ {n : Nat} (u : State 3 n), sierToHanoi3 (sierToHanoi3 u) = u
  | 0, _ => funext (fun i => Fin.elim0 i)
  | n + 1, u => by
      funext i
      by_cases hin : i.val < n
      · let j : Fin n := ⟨i.val, hin⟩
        have hi_eq : i = ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩ := Fin.ext rfl
        rw [hi_eq, sierToHanoi3_lt, sierToHanoi3_top, sierToHanoi3_restrict]
        rw [sierToHanoi3_swapOther3, sierToHanoi3_invol]
        exact swapOther3_invol _ _
      · have h1 := i.isLt
        have hval : i.val = n := by omega
        have hie : i = ⟨n, Nat.lt_succ_self n⟩ := Fin.ext hval
        rw [hie, sierToHanoi3_top, sierToHanoi3_top]

theorem sierToHanoi3_ext : ∀ {n : Nat} (a : Fin 3),
    sierToHanoi3 (extState (n := n) a) = extState a
  | 0, _ => funext (fun i => Fin.elim0 i)
  | n + 1, a => by
      funext i
      by_cases hin : i.val < n
      · let j : Fin n := ⟨i.val, hin⟩
        have hi_eq : i = ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩ := Fin.ext rfl
        rw [hi_eq, sierToHanoi3_lt, restrictState_extState, sierToHanoi3_ext]
        exact swapOther3_self a
      · have h1 := i.isLt
        have hval : i.val = n := by omega
        have hie : i = ⟨n, Nat.lt_succ_self n⟩ := Fin.ext hval
        rw [hie, sierToHanoi3_top]

/-- Exact self-inverse graph isomorphism `S_3^n ≅ H_3^n` for all `n`. -/
theorem hanoi3_iso_sierpinski3 : ∀ {n : Nat} (u v : State 3 n),
    SierpinskiAdj u v ↔ HanoiAdj (sierToHanoi3 u) (sierToHanoi3 v)
  | 0, u, v => by
      constructor
      · rintro ⟨d, _⟩; exact Fin.elim0 d
      · rintro ⟨d, _⟩; exact Fin.elim0 d
  | n + 1, u, v => by
      by_cases hab : u ⟨n, Nat.lt_succ_self n⟩ = v ⟨n, Nat.lt_succ_self n⟩
      · have htop_u := sierToHanoi3_top u
        have htop_v := sierToHanoi3_top v
        have ih := hanoi3_iso_sierpinski3 (restrictState u) (restrictState v)
        constructor
        · intro ⟨h, hne, hout, hin⟩
          have hlt : h.val < n := by
            apply Classical.byContradiction
            intro hge
            have h1 := h.isLt
            have hval : h.val = n := by omega
            have : h = ⟨n, Nat.lt_succ_self n⟩ := Fin.ext hval
            rw [this] at hne
            exact hne hab
          have hsier_r : SierpinskiAdj (restrictState u) (restrictState v) := by
            refine ⟨⟨h.val, hlt⟩, hne, ?_, ?_⟩
            · intro i hi; exact hout ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ hi
            · intro j hj; exact hin ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩ hj
          have hhanoi_sw := hanoiAdj_map_swapOther3 (u ⟨n, Nat.lt_succ_self n⟩) (ih.mp hsier_r)
          obtain ⟨d, hd_ne, hd_same, hd_top⟩ := hhanoi_sw
          refine ⟨⟨d.val, Nat.lt_succ_of_lt d.isLt⟩, ?_, ?_, ?_⟩
          · rw [sierToHanoi3_lt, sierToHanoi3_lt, ← hab]
            exact hd_ne
          · intro i hi
            by_cases hin' : i.val < n
            · let i' : Fin n := ⟨i.val, hin'⟩
              have hi_eq : i = ⟨i'.val, Nat.lt_succ_of_lt i'.isLt⟩ := Fin.ext rfl
              have hid : i' ≠ d := fun e =>
                hi (Fin.ext (by have hv : i'.val = d.val := congrArg Fin.val e; exact hv))
              rw [hi_eq, sierToHanoi3_lt, sierToHanoi3_lt, ← hab]
              exact hd_same i' hid
            · have h1 := i.isLt
              have hval : i.val = n := by omega
              have hie : i = ⟨n, Nat.lt_succ_self n⟩ := Fin.ext hval
              rw [hie, htop_u, htop_v, hab]
          · intro j hj
            have hjn : j.val < n := Nat.lt_trans hj d.isLt
            let j' : Fin n := ⟨j.val, hjn⟩
            have hj_eq : j = ⟨j'.val, Nat.lt_succ_of_lt j'.isLt⟩ := Fin.ext rfl
            rw [hj_eq, sierToHanoi3_lt, sierToHanoi3_lt, sierToHanoi3_lt, ← hab]
            exact hd_top j' hj
        · intro ⟨d, hd_ne, hd_same, hd_top⟩
          have hd_lt : d.val < n := by
            apply Classical.byContradiction
            intro hge
            have h1 := d.isLt
            have hval : d.val = n := by omega
            have hdn : d = ⟨n, Nat.lt_succ_self n⟩ := Fin.ext hval
            rw [hdn, htop_u, htop_v] at hd_ne
            exact hd_ne hab
          let d' : Fin n := ⟨d.val, hd_lt⟩
          have hd_eq : d = ⟨d'.val, Nat.lt_succ_of_lt d'.isLt⟩ := Fin.ext rfl
          have hhanoi_sw : HanoiAdj
              (fun i => swapOther3 (u ⟨n, Nat.lt_succ_self n⟩) (sierToHanoi3 (restrictState u) i))
              (fun i => swapOther3 (u ⟨n, Nat.lt_succ_self n⟩) (sierToHanoi3 (restrictState v) i)) := by
            refine ⟨d', ?_, ?_, ?_⟩
            · rw [hd_eq, sierToHanoi3_lt, sierToHanoi3_lt, ← hab] at hd_ne
              exact hd_ne
            · intro i hi
              have hid : (⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ : Fin (n + 1)) ≠ d := fun e =>
                hi (Fin.ext (by have hv : i.val = d.val := congrArg Fin.val e; exact hv))
              have hs := hd_same ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ hid
              rwa [sierToHanoi3_lt, sierToHanoi3_lt, ← hab] at hs
            · intro j hj
              have hjt := hd_top ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩ hj
              rwa [sierToHanoi3_lt, hd_eq, sierToHanoi3_lt, sierToHanoi3_lt, ← hab] at hjt
          have hhanoi_r := (hanoiAdj_map_swapOther3_iff (u ⟨n, Nat.lt_succ_self n⟩) _ _).mp hhanoi_sw
          obtain ⟨h, hh_ne, hh_out, hh_in⟩ := ih.mpr hhanoi_r
          refine ⟨⟨h.val, Nat.lt_succ_of_lt h.isLt⟩, hh_ne, ?_, ?_⟩
          · intro i hi
            by_cases hin' : i.val < n
            · exact hh_out ⟨i.val, hin'⟩ hi
            · have h1 := i.isLt
              have hval : i.val = n := by omega
              have hie : i = ⟨n, Nat.lt_succ_self n⟩ := Fin.ext hval
              rw [hie]; exact hab
          · intro j hj
            have hjn : j.val < n := Nat.lt_trans hj h.isLt
            exact hh_in ⟨j.val, hjn⟩ hj
      · obtain ⟨hc_eq, hc_a, hc_b⟩ := swapOther3_comm_pair hab
        let a := u ⟨n, Nat.lt_succ_self n⟩
        let b := v ⟨n, Nat.lt_succ_self n⟩
        let c := swapOther3 a b
        have hc_other : ∀ x : Fin 3, x ≠ a → x ≠ b → x = c := by
          have hall : ∀ a b x : Fin 3, a ≠ b → x ≠ a → x ≠ b → x = swapOther3 a b := by decide
          exact fun x => hall a b x hab
        have htop_u := sierToHanoi3_top u
        have htop_v := sierToHanoi3_top v
        constructor
        · intro ⟨h, _, hout, hin⟩
          have hh_eq : h = ⟨n, Nat.lt_succ_self n⟩ := by
            apply Classical.byContradiction
            intro hne_n
            have hne_val : h.val ≠ n := fun e => hne_n (Fin.ext e)
            have h1 := h.isLt
            have hlt : h.val < n := by omega
            exact hab (hout ⟨n, Nat.lt_succ_self n⟩ hlt)
          subst hh_eq
          have hru : restrictState u = extState b := funext (fun j =>
            (hin ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩ j.isLt).1)
          have hrv : restrictState v = extState a := funext (fun j =>
            (hin ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩ j.isLt).2)
          refine ⟨⟨n, Nat.lt_succ_self n⟩, ?_, ?_, ?_⟩
          · rw [htop_u, htop_v]; exact hab
          · intro i hi
            have hne_val : i.val ≠ n := fun e => hi (Fin.ext e)
            have h1 := i.isLt
            have hin' : i.val < n := by omega
            let i' : Fin n := ⟨i.val, hin'⟩
            have hi_eq : i = ⟨i'.val, Nat.lt_succ_of_lt i'.isLt⟩ := Fin.ext rfl
            rw [hi_eq, sierToHanoi3_lt, sierToHanoi3_lt, hru, hrv, sierToHanoi3_ext, sierToHanoi3_ext]
            exact hc_eq
          · intro j hj
            let j' : Fin n := ⟨j.val, hj⟩
            have hj_eq : j = ⟨j'.val, Nat.lt_succ_of_lt j'.isLt⟩ := Fin.ext rfl
            rw [hj_eq, sierToHanoi3_lt, htop_u, htop_v, hru, sierToHanoi3_ext]
            exact ⟨hc_a, hc_b⟩
        · intro ⟨d, hd_ne, hd_same, hd_top⟩
          have hd_eq : d = ⟨n, Nat.lt_succ_self n⟩ := by
            apply Classical.byContradiction
            intro hne_n
            have hsame_top := hd_same ⟨n, Nat.lt_succ_self n⟩ (fun e => hne_n e.symm)
            rw [htop_u, htop_v] at hsame_top
            exact hab hsame_top
          subst hd_eq
          have hru_ext : restrictState u = extState b := by
            have hu_hanoi : ∀ j : Fin n, sierToHanoi3 u ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩ = c := by
              intro j
              obtain ⟨h1, h2⟩ := hd_top ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩ j.isLt
              rw [htop_u] at h1
              rw [htop_v] at h2
              exact hc_other _ h1 h2
            have hu_sw : ∀ j : Fin n, sierToHanoi3 (restrictState u) j = swapOther3 a c := by
              intro j
              have hj := hu_hanoi j
              rw [sierToHanoi3_lt] at hj
              have hinv := congrArg (swapOther3 a) hj
              simpa [a, swapOther3_invol] using hinv
            have hs_eq : sierToHanoi3 (restrictState u) = extState b := by
              funext j
              rw [hu_sw j]
              exact swapOther3_invol a b
            calc restrictState u = sierToHanoi3 (sierToHanoi3 (restrictState u)) := (sierToHanoi3_invol _).symm
              _ = sierToHanoi3 (extState b) := by rw [hs_eq]
              _ = extState b := sierToHanoi3_ext b
          have hrv_ext : restrictState v = extState a := by
            have hv_hanoi : ∀ j : Fin n, sierToHanoi3 v ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩ = c := by
              intro j
              have hs := hd_same ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩ (by
                intro e; have h1 : j.val = n := congrArg Fin.val e; have h2 := j.isLt; omega)
              obtain ⟨h1, h2⟩ := hd_top ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩ j.isLt
              rw [htop_u] at h1
              rw [htop_v] at h2
              rw [← hs]
              exact hc_other _ h1 h2
            have hv_sw : ∀ j : Fin n, sierToHanoi3 (restrictState v) j = swapOther3 b c := by
              intro j
              have hj := hv_hanoi j
              rw [sierToHanoi3_lt] at hj
              have hinv := congrArg (swapOther3 b) hj
              simpa [b, swapOther3_invol] using hinv
            have hs_eq : sierToHanoi3 (restrictState v) = extState a := by
              funext j
              rw [hv_sw j]
              dsimp [c]
              rw [hc_eq]
              exact swapOther3_invol b a
            calc restrictState v = sierToHanoi3 (sierToHanoi3 (restrictState v)) := (sierToHanoi3_invol _).symm
              _ = sierToHanoi3 (extState a) := by rw [hs_eq]
              _ = extState a := sierToHanoi3_ext a
          refine ⟨⟨n, Nat.lt_succ_self n⟩, hab, fun i hi => absurd hi (Nat.not_lt_of_ge (Nat.le_of_lt_succ i.isLt)), ?_⟩
          intro j hj
          have hjn : j.val < n := hj
          have hu_j := congrFun hru_ext ⟨j.val, hjn⟩
          have hv_j := congrFun hrv_ext ⟨j.val, hjn⟩
          exact ⟨hu_j, hv_j⟩

/-- Exact diameter of 3-peg Hanoi graphs: `diam(H_3^n) = 2^n - 1` for all `1 ≤ n`. -/
theorem hanoi3_diameter_exact {n : Nat} (hn : 1 ≤ n) :
    (∀ u v : State 3 n, ∃ k, k ≤ 2 ^ n - 1 ∧ Walk (HanoiAdj (p := 3) (n := n)) u v k) ∧
    (∃ u v : State 3 n, HasDist (HanoiAdj (p := 3) (n := n)) u v (2 ^ n - 1)) := by
  have hs := sierpinski_diameter_exact (p := 3) (n := n) (by decide) hn
  have hiso : ∀ x y : State 3 n, SierpinskiAdj x y → HanoiAdj (sierToHanoi3 x) (sierToHanoi3 y) :=
    fun x y h => (hanoi3_iso_sierpinski3 x y).mp h
  have hiso_inv : ∀ x y : State 3 n, HanoiAdj x y → SierpinskiAdj (sierToHanoi3 x) (sierToHanoi3 y) :=
    fun x y h => (hanoi3_iso_sierpinski3 (sierToHanoi3 x) (sierToHanoi3 y)).mpr (by
      rw [sierToHanoi3_invol, sierToHanoi3_invol]; exact h)
  constructor
  · intro u v
    obtain ⟨k, hk, hw⟩ := hs.1 (sierToHanoi3 u) (sierToHanoi3 v)
    have hw' := Walk.map sierToHanoi3 hiso hw
    rw [sierToHanoi3_invol u, sierToHanoi3_invol v] at hw'
    exact ⟨k, hk, hw'⟩
  · obtain ⟨u, v, hd⟩ := hs.2
    exact ⟨sierToHanoi3 u, sierToHanoi3 v,
      HasDist.of_iso sierToHanoi3 sierToHanoi3 sierToHanoi3_invol sierToHanoi3_invol hiso hiso_inv hd⟩

/-- Exact metric dimension of 3-peg Hanoi graphs: `dim(H_3^n) = 2` for all `1 ≤ n`. -/
theorem hanoi3_metric_dim_exact {n : Nat} (hn : 1 ≤ n) :
    (∃ R : List (State 3 n), R.length = 2 ∧
      IsResolvingList (HanoiAdj (p := 3) (n := n)) R) ∧
    (∀ R : List (State 3 n),
      IsResolvingList (HanoiAdj (p := 3) (n := n)) R → 2 ≤ R.length) := by
  have hs := sierpinski_metric_dim_exact (p := 3) (n := n) (by decide) hn
  have hiso : ∀ x y : State 3 n, SierpinskiAdj x y → HanoiAdj (sierToHanoi3 x) (sierToHanoi3 y) :=
    fun x y h => (hanoi3_iso_sierpinski3 x y).mp h
  have hiso_inv : ∀ x y : State 3 n, HanoiAdj x y → SierpinskiAdj (sierToHanoi3 x) (sierToHanoi3 y) :=
    fun x y h => (hanoi3_iso_sierpinski3 (sierToHanoi3 x) (sierToHanoi3 y)).mpr (by
      rw [sierToHanoi3_invol, sierToHanoi3_invol]; exact h)
  constructor
  · obtain ⟨R, hlen, hR⟩ := hs.1
    refine ⟨R.map sierToHanoi3, by simp [hlen], ?_⟩
    exact IsResolvingList.of_iso sierToHanoi3 sierToHanoi3 sierToHanoi3_invol sierToHanoi3_invol hiso hiso_inv hR
  · intro R hR
    have hR' := IsResolvingList.of_iso sierToHanoi3 sierToHanoi3 sierToHanoi3_invol sierToHanoi3_invol hiso_inv hiso hR
    have hle := hs.2 (R.map sierToHanoi3) hR'
    simpa using hle

/-- Argmin of `f : Nat → Nat` over `{0, ..., m}`. -/
def argminRange (f : Nat → Nat) : Nat → Nat × Nat
  | 0 => (0, f 0)
  | m + 1 =>
      let prev := argminRange f m
      if f (m + 1) ≤ prev.2 then (m + 1, f (m + 1)) else prev

theorem argminRange_fst_le (f : Nat → Nat) : ∀ m : Nat, (argminRange f m).1 ≤ m
  | 0 => Nat.le_refl 0
  | m + 1 => by
      dsimp [argminRange]
      by_cases h : f (m + 1) ≤ (argminRange f m).2
      · simp [h]
      · simp [h]; exact Nat.le_succ_of_le (argminRange_fst_le f m)

theorem argminRange_snd_eq (f : Nat → Nat) : ∀ m : Nat, (argminRange f m).2 = f (argminRange f m).1
  | 0 => rfl
  | m + 1 => by
      dsimp [argminRange]
      by_cases h : f (m + 1) ≤ (argminRange f m).2
      · simp [h]
      · simp [h]; exact argminRange_snd_eq f m

/-- Build table `[fs(0), ..., fs(n)]` from `(p - 1)`-peg table function `prev`. -/
def fsBuild (prev : Nat → Nat) : Nat → List Nat
  | 0 => [0]
  | m + 1 =>
      let cur := fsBuild prev m
      let val := (argminRange (fun k => 2 * cur.getD k 0 + prev (m + 1 - k)) m).2
      cur ++ [val]

theorem fsBuild_length (prev : Nat → Nat) : ∀ m : Nat, (fsBuild prev m).length = m + 1
  | 0 => rfl
  | m + 1 => by simp [fsBuild, fsBuild_length prev m]

theorem getD_append_left {α : Type} (l₁ l₂ : List α) (i : Nat) (d : α) (hi : i < l₁.length) :
    (l₁ ++ l₂).getD i d = l₁.getD i d := by
  induction l₁ generalizing i with
  | nil => simp at hi
  | cons x xs ih =>
      cases i with
      | zero => rfl
      | succ i => simp [List.getD]; exact ih i (by simp at hi; omega)

theorem getD_append_right {α : Type} (l₁ l₂ : List α) (d : α) :
    (l₁ ++ l₂).getD l₁.length d = l₂.getD 0 d := by
  induction l₁ with
  | nil => rfl
  | cons x xs ih => simp [List.getD]; exact ih

theorem fsBuild_getD_eq (prev : Nat → Nat) :
    ∀ n k : Nat, k ≤ n → (fsBuild prev n).getD k 0 = (fsBuild prev k).getD k 0
  | 0, k, hk => by cases Nat.eq_zero_of_le_zero hk; rfl
  | m + 1, k, hk => by
      by_cases hkm : k ≤ m
      · have hlen : k < (fsBuild prev m).length := by rw [fsBuild_length]; omega
        rw [fsBuild, getD_append_left _ _ _ _ hlen]
        exact fsBuild_getD_eq prev m k hkm
      · have heq : k = m + 1 := by omega
        subst heq; rfl

/-- DP row `e` (`p = e + 3`) of the Frame–Stewart sequence `Φ(p, n)`. -/
def fsRow : Nat → Nat → Nat
  | 0, n => 2 ^ n - 1
  | e + 1, n => (fsBuild (fsRow e) n).getD n 0

theorem fsRow_zero : ∀ e : Nat, fsRow e 0 = 0
  | 0 => rfl
  | _ + 1 => rfl

theorem fsRow_succ_succ (e m : Nat) :
    ∃ k, k ≤ m ∧ fsRow (e + 1) (m + 1) = 2 * fsRow (e + 1) k + fsRow e (m + 1 - k) := by
  let f : Nat → Nat := fun k => 2 * (fsBuild (fsRow e) m).getD k 0 + fsRow e (m + 1 - k)
  let k := (argminRange f m).1
  refine ⟨k, argminRange_fst_le f m, ?_⟩
  have hk_le : k ≤ m := argminRange_fst_le f m
  have hcur : (fsBuild (fsRow e) m).getD k 0 = fsRow (e + 1) k :=
    fsBuild_getD_eq (fsRow e) m k hk_le
  have hval : fsRow (e + 1) (m + 1) = (argminRange f m).2 := by
    change (fsBuild (fsRow e) m ++ [(argminRange f m).2]).getD (m + 1) 0 = (argminRange f m).2
    rw [show m + 1 = (fsBuild (fsRow e) m).length from (fsBuild_length (fsRow e) m).symm]
    exact getD_append_right (fsBuild (fsRow e) m) [(argminRange f m).2] 0
  rw [hval, argminRange_snd_eq f m]
  dsimp [f]
  rw [hcur]

/-- Frame–Stewart move count `Φ(p, n)` for `3 ≤ p`. -/
def frameStewart (p n : Nat) : Nat := fsRow (p - 3) n

/-- Walk in `H_p^m` constrained so every intermediate vertex uses only pegs in `S`. -/
inductive AllowedWalk {p m : Nat} (S : List (Fin p)) : State p m → State p m → Nat → Prop
  | nil (u : State p m) : (∀ i, u i ∈ S) → AllowedWalk S u u 0
  | cons {u w v : State p m} {k : Nat} :
      (∀ i, u i ∈ S) → HanoiAdj u w → AllowedWalk S w v k → AllowedWalk S u v (k + 1)

theorem AllowedWalk.toWalk {p m : Nat} {S : List (Fin p)} :
    ∀ {u v : State p m} {k : Nat}, AllowedWalk S u v k → Walk (HanoiAdj (p := p) (n := m)) u v k
  | _, _, 0, AllowedWalk.nil _ _ => Walk.nil _
  | _, _, _ + 1, AllowedWalk.cons _ hadj hrest => Walk.cons hadj hrest.toWalk

theorem AllowedWalk.trans {p m : Nat} {S : List (Fin p)} :
    ∀ {u v w : State p m} {k₁ k₂ : Nat},
      AllowedWalk S u v k₁ → AllowedWalk S v w k₂ → AllowedWalk S u w (k₁ + k₂)
  | _, _, _, 0, _, AllowedWalk.nil _ _, h₂ => by simpa [Nat.zero_add] using h₂
  | _, _, _, _ + 1, _, AllowedWalk.cons hu hadj h₁, h₂ => by
      rw [Nat.succ_add]
      exact AllowedWalk.cons hu hadj (AllowedWalk.trans h₁ h₂)

/-- Embed an `r`-disc walk into `[lo, lo + r)` while discs `< lo` stay on `c` and discs `≥ lo + r` stay at `base`. -/
def embedMid {p N lo r : Nat} (_hle : lo + r ≤ N) (base : State p N) (c : Fin p)
    (w : State p r) : State p N :=
  fun i =>
    if h1 : i.val < lo then c
    else if h2 : i.val < lo + r then w ⟨i.val - lo, by omega⟩
    else base i

theorem embedMid_lt {p N lo r : Nat} (hle : lo + r ≤ N) (base : State p N) (c : Fin p) (w : State p r)
    (i : Fin N) (h1 : i.val < lo) : embedMid hle base c w i = c :=
  dite_true_eq h1

theorem embedMid_mid {p N lo r : Nat} (hle : lo + r ≤ N) (base : State p N) (c : Fin p) (w : State p r)
    (i : Fin N) (h1 : ¬ i.val < lo) (h2 : i.val < lo + r) :
    embedMid hle base c w i = w ⟨i.val - lo, by omega⟩ := by
  dsimp [embedMid]; rw [dite_false_eq h1, dite_true_eq h2]

theorem embedMid_ge {p N lo r : Nat} (hle : lo + r ≤ N) (base : State p N) (c : Fin p) (w : State p r)
    (i : Fin N) (h1 : ¬ i.val < lo) (h2 : ¬ i.val < lo + r) :
    embedMid hle base c w i = base i := by
  dsimp [embedMid]; rw [dite_false_eq h1, dite_false_eq h2]

theorem hanoiAdj_embedMid {p N lo r : Nat} (hle : lo + r ≤ N) (base : State p N) (c : Fin p)
    {u v : State p r} (hu : ∀ i, u i ≠ c) (hv : ∀ i, v i ≠ c) (hadj : HanoiAdj u v) :
    HanoiAdj (embedMid hle base c u) (embedMid hle base c v) := by
  obtain ⟨d, hd_ne, hd_same, hd_top⟩ := hadj
  have hd_lt : lo + d.val < N := by have := d.isLt; omega
  have hnot1 : ¬ lo + d.val < lo := by omega
  have h2d : lo + d.val < lo + r := by have := d.isLt; omega
  have heq : (⟨lo + d.val - lo, by omega⟩ : Fin r) = d := Fin.ext (Nat.add_sub_cancel_left lo d.val)
  let d' : Fin N := ⟨lo + d.val, hd_lt⟩
  have hdu : embedMid hle base c u d' = u d := by
    rw [embedMid_mid hle base c u d' hnot1 h2d]; congr 1
  have hdv : embedMid hle base c v d' = v d := by
    rw [embedMid_mid hle base c v d' hnot1 h2d]; congr 1
  refine ⟨d', ?_, ?_, ?_⟩
  · rw [hdu, hdv]; exact hd_ne
  · intro i hi
    by_cases h1 : i.val < lo
    · rw [embedMid_lt hle base c u i h1, embedMid_lt hle base c v i h1]
    · by_cases h2 : i.val < lo + r
      · have hid : (⟨i.val - lo, by omega⟩ : Fin r) ≠ d := by
          intro e; apply hi; apply Fin.ext
          have hv' : i.val - lo = d.val := congrArg Fin.val e
          change i.val = lo + d.val; omega
        rw [embedMid_mid hle base c u i h1 h2, embedMid_mid hle base c v i h1 h2]
        exact hd_same _ hid
      · rw [embedMid_ge hle base c u i h1 h2, embedMid_ge hle base c v i h1 h2]
  · intro j hj
    have hj_val : j.val < lo + d.val := hj
    rw [hdu, hdv]
    by_cases h1 : j.val < lo
    · rw [embedMid_lt hle base c u j h1]
      exact ⟨(hu d).symm, (hv d).symm⟩
    · have h2 : j.val < lo + r := by omega
      have hlo : lo ≤ j.val := Nat.le_of_not_lt h1
      rw [embedMid_mid hle base c u j h1 h2]
      exact hd_top ⟨j.val - lo, by omega⟩ (Nat.sub_lt_left_of_lt_add hlo hj_val)

theorem allowedWalk_embedMid {p N lo r : Nat} (hle : lo + r ≤ N) (base : State p N) (c : Fin p)
    {S S' : List (Fin p)} (hc_not : c ∉ S) (hc_in : c ∈ S') (hsub : ∀ x, x ∈ S → x ∈ S')
    (hbase : ∀ i : Fin N, lo + r ≤ i.val → base i ∈ S') :
    ∀ {u v : State p r} {k : Nat}, AllowedWalk S u v k →
      AllowedWalk S' (embedMid hle base c u) (embedMid hle base c v) k
  | _, _, 0, AllowedWalk.nil u hu =>
      AllowedWalk.nil _ (fun i => by
        by_cases h1 : i.val < lo
        · rw [embedMid_lt hle base c u i h1]; exact hc_in
        · by_cases h2 : i.val < lo + r
          · rw [embedMid_mid hle base c u i h1 h2]; exact hsub _ (hu _)
          · rw [embedMid_ge hle base c u i h1 h2]; exact hbase i (by omega))
  | _, _, _ + 1, AllowedWalk.cons (u := u) (w := w) hu hadj hrest => by
      have hw : ∀ i, w i ∈ S := by
        cases hrest with
        | nil _ h => exact h
        | cons h _ _ => exact h
      have huc : ∀ i, u i ≠ c := fun i e => hc_not (e ▸ hu i)
      have hwc : ∀ i, w i ≠ c := fun i e => hc_not (e ▸ hw i)
      have hS' : ∀ i, embedMid hle base c u i ∈ S' := fun i => by
        by_cases h1 : i.val < lo
        · rw [embedMid_lt hle base c u i h1]; exact hc_in
        · by_cases h2 : i.val < lo + r
          · rw [embedMid_mid hle base c u i h1 h2]; exact hsub _ (hu _)
          · rw [embedMid_ge hle base c u i h1 h2]; exact hbase i (by omega)
      exact AllowedWalk.cons hS' (hanoiAdj_embedMid hle base c huc hwc hadj)
        (allowedWalk_embedMid hle base c hc_not hc_in hsub hbase hrest)

/-- Merge `w : State p k` into discs `< k` while keeping discs `≥ k` at `base`. -/
def mergePrefix {p N k : Nat} (_hle : k ≤ N) (w : State p k) (base : State p N) : State p N :=
  fun i => if h : i.val < k then w ⟨i.val, h⟩ else base i

theorem allowedWalk_mergePrefix {p N k : Nat} (hle : k ≤ N) (base : State p N)
    {S : List (Fin p)} (hbase : ∀ i : Fin N, k ≤ i.val → base i ∈ S) :
    ∀ {u v : State p k} {steps : Nat}, AllowedWalk S u v steps →
      AllowedWalk S (mergePrefix hle u base) (mergePrefix hle v base) steps
  | _, _, 0, AllowedWalk.nil _ hu =>
      AllowedWalk.nil _ (fun i => by
        by_cases hi : i.val < k
        · simp [mergePrefix, hi, hu]
        · simp [mergePrefix, hi]; exact hbase i (by omega))
  | _, _, _ + 1, AllowedWalk.cons (u := u) (w := w) hu ⟨d, hd_ne, hd_same, hd_top⟩ hrest => by
      have hS : ∀ i, mergePrefix hle u base i ∈ S := fun i => by
        by_cases hi : i.val < k
        · simp [mergePrefix, hi, hu]
        · simp [mergePrefix, hi]; exact hbase i (by omega)
      have hadj : HanoiAdj (mergePrefix hle u base) (mergePrefix hle w base) := by
        refine ⟨⟨d.val, Nat.lt_of_lt_of_le d.isLt hle⟩, ?_, ?_, ?_⟩
        · simp [mergePrefix, d.isLt, hd_ne]
        · intro i hi
          by_cases hik : i.val < k
          · have hid : (⟨i.val, hik⟩ : Fin k) ≠ d := by
              intro e; apply hi; apply Fin.ext
              have hv : i.val = d.val := congrArg Fin.val e
              exact hv
            simp [mergePrefix, hik, hd_same _ hid]
          · simp [mergePrefix, hik]
        · intro j hj
          have hjk : j.val < k := Nat.lt_trans hj d.isLt
          simp only [mergePrefix, hjk, dite_true, d.isLt]
          exact hd_top ⟨j.val, hjk⟩ hj
      exact AllowedWalk.cons hS hadj (allowedWalk_mergePrefix hle base hbase hrest)

theorem not_mem_erase_self_of_nodup {β : Type} [DecidableEq β] :
    ∀ {x : β} {l : List β}, l.Nodup → x ∉ l.erase x
  | _, [], _ => by simp
  | x, y :: ys, hnd => by
      have hy := List.nodup_cons.mp hnd
      by_cases hyx : y = x
      · subst hyx; simp [hy.1]
      · simp only [List.erase_cons, beq_iff_eq, hyx, ite_false]
        intro hmem
        cases List.mem_cons.mp hmem with
        | inl h => exact hyx h.symm
        | inr h => exact not_mem_erase_self_of_nodup hy.2 h

theorem hanoi3_ext_allowedWalk {p m : Nat} {S : List (Fin p)} (hS_nd : S.Nodup) (hS_len : 3 ≤ S.length)
    {a b : Fin p} (ha : a ∈ S) (hb : b ∈ S) (hab : a ≠ b) :
    AllowedWalk S (extState (n := m) a) (extState (n := m) b) (2 ^ m - 1) := by
  have hb_er : b ∈ S.erase a := mem_erase_of_ne hb hab.symm
  have hlen1 : (S.erase a).length + 1 = S.length := erase_length_of_mem ha
  have hlen2 : ((S.erase a).erase b).length + 1 = (S.erase a).length := erase_length_of_mem hb_er
  have hc_ex : ∃ c : Fin p, c ∈ (S.erase a).erase b := by
    cases h : (S.erase a).erase b with
    | nil => rw [h] at hlen2; simp at hlen2; omega
    | cons c _ => exact ⟨c, List.mem_cons_self ..⟩
  obtain ⟨c, hc_mem⟩ := hc_ex
  have hcb : c ≠ b := fun e => not_mem_erase_self_of_nodup (nodup_erase_of_nodup hS_nd) (e ▸ hc_mem)
  have hc_er_a : c ∈ S.erase a := List.mem_of_mem_erase hc_mem
  have hca : c ≠ a := fun e => not_mem_erase_self_of_nodup hS_nd (e ▸ hc_er_a)
  have hc : c ∈ S := List.mem_of_mem_erase hc_er_a
  let f : Fin 3 → Fin p := fun
    | ⟨0, _⟩ => a
    | ⟨1, _⟩ => b
    | ⟨2, _⟩ => c
  have hf_inj : ∀ i j : Fin 3, f i = f j → i = j := by
    intro i j hij
    match i, j with
    | ⟨0, _⟩, ⟨0, _⟩ => rfl
    | ⟨0, _⟩, ⟨1, _⟩ => exact absurd hij hab
    | ⟨0, _⟩, ⟨2, _⟩ => exact absurd hij hca.symm
    | ⟨1, _⟩, ⟨0, _⟩ => exact absurd hij hab.symm
    | ⟨1, _⟩, ⟨1, _⟩ => rfl
    | ⟨1, _⟩, ⟨2, _⟩ => exact absurd hij hcb.symm
    | ⟨2, _⟩, ⟨0, _⟩ => exact absurd hij hca
    | ⟨2, _⟩, ⟨1, _⟩ => exact absurd hij hcb
    | ⟨2, _⟩, ⟨2, _⟩ => rfl
  have hf_mem : ∀ i : Fin 3, f i ∈ S := fun
    | ⟨0, _⟩ => ha
    | ⟨1, _⟩ => hb
    | ⟨2, _⟩ => hc
  have hw_sier := sierWalkToExt m (extState (n := m) (⟨0, by decide⟩ : Fin 3)) (⟨1, by decide⟩ : Fin 3)
  rw [sierPhi_ext_ne m (by decide : (⟨1, by decide⟩ : Fin 3) ≠ ⟨0, by decide⟩)] at hw_sier
  have hw_h3 := Walk.map sierToHanoi3 (fun x y h => (hanoi3_iso_sierpinski3 x y).mp h) hw_sier
  rw [sierToHanoi3_ext, sierToHanoi3_ext] at hw_h3
  have lift : ∀ {u v : State 3 m} {len : Nat},
      Walk (HanoiAdj (p := 3) (n := m)) u v len →
      AllowedWalk S (fun i => f (u i)) (fun i => f (v i)) len := by
    intro u v len hw
    induction hw with
    | nil u => exact AllowedWalk.nil _ (fun i => hf_mem (u i))
    | @cons u' w' _ _ hadj _ ih =>
        obtain ⟨d, hd_ne, hd_same, hd_top⟩ := hadj
        have hadj' : HanoiAdj (fun i => f (u' i)) (fun i => f (w' i)) :=
          ⟨d, fun e => hd_ne (hf_inj _ _ e), fun i hi => congrArg f (hd_same i hi),
           fun j hj => ⟨fun e => (hd_top j hj).1 (hf_inj _ _ e), fun e => (hd_top j hj).2 (hf_inj _ _ e)⟩⟩
        exact AllowedWalk.cons (fun i => hf_mem (u' i)) hadj' ih
  exact lift hw_h3

theorem hanoi_fs_allowedWalk :
    ∀ (e m : Nat) {p : Nat} (S : List (Fin p)),
      S.Nodup → S.length = e + 3 →
      ∀ {a b : Fin p}, a ∈ S → b ∈ S → a ≠ b →
        AllowedWalk S (extState (n := m) a) (extState (n := m) b) (fsRow e m)
  | 0, m, p, S, hS_nd, hS_len, a, b, ha, hb, hab => by
      simpa [fsRow] using hanoi3_ext_allowedWalk hS_nd (by omega) ha hb hab
  | e + 1, m, p, S, hS_nd, hS_len, a, b, ha, hb, hab => by
      induction m using Nat.strongRecOn generalizing a b with
      | ind n ih =>
          cases n with
          | zero =>
              rw [fsRow_zero]
              have heq : extState (n := 0) a = extState (n := 0) b := funext (fun i => Fin.elim0 i)
              rw [heq]
              exact AllowedWalk.nil _ (fun i => Fin.elim0 i)
          | succ m =>
              obtain ⟨k, hkm, hfs_eq⟩ := fsRow_succ_succ e m
              have hb_er : b ∈ S.erase a := mem_erase_of_ne hb hab.symm
              have hlen1 : (S.erase a).length + 1 = S.length := erase_length_of_mem ha
              have hlen2 : ((S.erase a).erase b).length + 1 = (S.erase a).length := erase_length_of_mem hb_er
              have hc_ex : ∃ c : Fin p, c ∈ (S.erase a).erase b := by
                cases h : (S.erase a).erase b with
                | nil => rw [h] at hlen2; simp at hlen2; omega
                | cons c _ => exact ⟨c, List.mem_cons_self ..⟩
              obtain ⟨c, hc_mem⟩ := hc_ex
              have hcb : c ≠ b := fun eq => not_mem_erase_self_of_nodup (nodup_erase_of_nodup hS_nd) (eq ▸ hc_mem)
              have hc_er_a : c ∈ S.erase a := List.mem_of_mem_erase hc_mem
              have hca : c ≠ a := fun eq => not_mem_erase_self_of_nodup hS_nd (eq ▸ hc_er_a)
              have hc : c ∈ S := List.mem_of_mem_erase hc_er_a
              have hk_lt : k < m + 1 := by omega
              have hw1_sub := @ih k hk_lt a c ha hc hca.symm
              have hle_k : k ≤ m + 1 := by omega
              have hw1 := allowedWalk_mergePrefix hle_k (extState (n := m + 1) a) (fun _ _ => ha) hw1_sub
              let st1 : State p (m + 1) := mergePrefix hle_k (extState c) (extState a)
              have hw1_eq : mergePrefix hle_k (extState (n := k) a) (extState (n := m + 1) a) = extState a := by
                funext i; by_cases hi : i.val < k <;> simp [mergePrefix, extState, hi]
              rw [hw1_eq] at hw1
              have hSc_nd : (S.erase c).Nodup := nodup_erase_of_nodup hS_nd
              have hSc_len : (S.erase c).length = e + 3 := by
                have := erase_length_of_mem hc; omega
              have ha_sc : a ∈ S.erase c := mem_erase_of_ne ha hca.symm
              have hb_sc : b ∈ S.erase c := mem_erase_of_ne hb hcb.symm
              have hw2_sub := hanoi_fs_allowedWalk e (m + 1 - k) (S.erase c) hSc_nd hSc_len ha_sc hb_sc hab
              have hkc_not : c ∉ S.erase c := not_mem_erase_self_of_nodup hS_nd
              have hw2 := allowedWalk_embedMid (show k + (m + 1 - k) ≤ m + 1 by omega)
                (extState b) c hkc_not hc (fun _ hx => List.mem_of_mem_erase hx) (fun _ _ => hb) hw2_sub
              have hst1 : embedMid (show k + (m + 1 - k) ≤ m + 1 by omega) (extState b) c (extState a) = st1 := by
                funext i
                by_cases h1 : i.val < k
                · simp [embedMid, st1, mergePrefix, extState, h1]
                · have h2 : i.val < k + (m + 1 - k) := by have := i.isLt; omega
                  simp [embedMid, st1, mergePrefix, extState, h1, h2]
              let st2 : State p (m + 1) := mergePrefix hle_k (extState c) (extState b)
              have hst2 : embedMid (show k + (m + 1 - k) ≤ m + 1 by omega) (extState b) c (extState b) = st2 := by
                funext i
                by_cases h1 : i.val < k
                · simp [embedMid, st2, mergePrefix, extState, h1]
                · by_cases h2 : i.val < k + (m + 1 - k) <;> simp [embedMid, st2, mergePrefix, extState, h1, h2]
              rw [hst1, hst2] at hw2
              have hw3_sub := @ih k hk_lt c b hc hb hcb
              have hw3 := allowedWalk_mergePrefix hle_k (extState (n := m + 1) b) (fun _ _ => hb) hw3_sub
              have hst3 : mergePrefix hle_k (extState (n := k) b) (extState (n := m + 1) b) = extState b := by
                funext i; by_cases hi : i.val < k <;> simp [mergePrefix, extState, hi]
              rw [hst3] at hw3
              have htot := AllowedWalk.trans (AllowedWalk.trans hw1 hw2) hw3
              have hlen_tot : fsRow (e + 1) k + fsRow e (m + 1 - k) + fsRow (e + 1) k = fsRow (e + 1) (m + 1) := by
                omega
              rwa [hlen_tot] at htot

/-- Frame–Stewart upper bound: for all `p ≥ 3, n` and distinct pegs `a ≠ b`,
    there exists a legal walk in `H_p^n` from `extState a` to `extState b` of length `frameStewart p n`. -/
theorem hanoi_frame_stewart_upper {p n : Nat} (hp : 3 ≤ p) (a b : Fin p) (hab : a ≠ b) :
    Walk (HanoiAdj (p := p) (n := n)) (extState a) (extState b) (frameStewart p n) := by
  let S := List.finRange p
  have hS_nd : S.Nodup := List.nodup_finRange p
  have hS_len : S.length = (p - 3) + 3 := by simp [S]; omega
  exact (hanoi_fs_allowedWalk (p - 3) n S hS_nd hS_len (List.mem_finRange a) (List.mem_finRange b) hab).toWalk

/-- Potential function for exact `1 ≤ n < p` extreme-state lower bound in `H_p^n`. -/
def countEqDiscs {p : Nat} (a : Fin p) : {m : Nat} → State p m → Nat
  | 0, _ => 0
  | m + 1, u => countEqDiscs a (restrictState u) + (if u ⟨m, Nat.lt_succ_self m⟩ = a then 1 else 0)

def countNeDiscs {p : Nat} (b : Fin p) : {m : Nat} → State p m → Nat
  | 0, _ => 0
  | m + 1, u => countNeDiscs b (restrictState u) + (if u ⟨m, Nat.lt_succ_self m⟩ = b then 0 else 1)

theorem countEqDiscs_ext_self {p : Nat} (a : Fin p) : ∀ m : Nat, countEqDiscs a (extState (n := m) a) = m
  | 0 => rfl
  | m + 1 => by simp [countEqDiscs, restrictState_extState, extState, countEqDiscs_ext_self a m]

theorem countNeDiscs_ext_self {p : Nat} (b : Fin p) : ∀ m : Nat, countNeDiscs b (extState (n := m) b) = 0
  | 0 => rfl
  | m + 1 => by simp [countNeDiscs, restrictState_extState, extState, countNeDiscs_ext_self b m]

theorem countNeDiscs_le {p : Nat} (b : Fin p) : ∀ {m : Nat} (u : State p m), countNeDiscs b u ≤ m
  | 0, _ => Nat.le_refl 0
  | m + 1, u => by
      have ih := countNeDiscs_le b (restrictState u)
      dsimp [countNeDiscs]; split <;> omega

theorem countEqDiscs_zero_of_all_ne {p : Nat} (a : Fin p) :
    ∀ {m : Nat} (u : State p m), (∀ j : Fin m, u j ≠ a) → countEqDiscs a u = 0
  | 0, _, _ => rfl
  | m + 1, u, hall => by
      have hsub := countEqDiscs_zero_of_all_ne a (restrictState u) (fun j => hall ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩)
      have htop : u ⟨m, Nat.lt_succ_self m⟩ ≠ a := hall ⟨m, Nat.lt_succ_self m⟩
      simp [countEqDiscs, hsub, htop]

theorem countNeDiscs_eq_of_all_ne {p : Nat} (b : Fin p) :
    ∀ {m : Nat} (u : State p m), (∀ j : Fin m, u j ≠ b) → countNeDiscs b u = m
  | 0, _, _ => rfl
  | m + 1, u, hall => by
      have hsub := countNeDiscs_eq_of_all_ne b (restrictState u) (fun j => hall ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩)
      have htop : u ⟨m, Nat.lt_succ_self m⟩ ≠ b := hall ⟨m, Nat.lt_succ_self m⟩
      simp [countNeDiscs, hsub, htop]

theorem countEqDiscs_step_le_one {p : Nat} (a : Fin p) :
    ∀ {m : Nat} {u v : State p m} (d : Fin m),
      (∀ i : Fin m, i ≠ d → u i = v i) → countEqDiscs a u ≤ countEqDiscs a v + 1
  | 0, _, _, d, _ => Fin.elim0 d
  | m + 1, u, v, d, hsame => by
      by_cases hdm : d.val = m
      · have hr : restrictState u = restrictState v := by
          funext i
          have hne : (⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ : Fin (m + 1)) ≠ d := by
            intro e; have h1 : i.val = d.val := congrArg Fin.val e; have h2 := i.isLt; omega
          exact hsame ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ hne
        simp only [countEqDiscs, hr]
        split <;> split <;> omega
      · have hlt : d.val < m := by have := d.isLt; omega
        have htop : u ⟨m, Nat.lt_succ_self m⟩ = v ⟨m, Nat.lt_succ_self m⟩ :=
          hsame ⟨m, Nat.lt_succ_self m⟩ (fun e => hdm (congrArg Fin.val e).symm)
        have ih := countEqDiscs_step_le_one a (u := restrictState u) (v := restrictState v) ⟨d.val, hlt⟩
          (fun i hi => hsame ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩
            (fun e => hi (Fin.ext (by have := congrArg Fin.val e; exact this))))
        simp only [countEqDiscs, htop]
        omega

theorem countNeDiscs_step_le_one {p : Nat} (b : Fin p) :
    ∀ {m : Nat} {u v : State p m} (d : Fin m),
      (∀ i : Fin m, i ≠ d → u i = v i) → countNeDiscs b u ≤ countNeDiscs b v + 1
  | 0, _, _, d, _ => Fin.elim0 d
  | m + 1, u, v, d, hsame => by
      by_cases hdm : d.val = m
      · have hr : restrictState u = restrictState v := by
          funext i
          have hne : (⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ : Fin (m + 1)) ≠ d := by
            intro e; have h1 : i.val = d.val := congrArg Fin.val e; have h2 := i.isLt; omega
          exact hsame ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ hne
        simp only [countNeDiscs, hr]
        split <;> split <;> omega
      · have hlt : d.val < m := by have := d.isLt; omega
        have htop : u ⟨m, Nat.lt_succ_self m⟩ = v ⟨m, Nat.lt_succ_self m⟩ :=
          hsame ⟨m, Nat.lt_succ_self m⟩ (fun e => hdm (congrArg Fin.val e).symm)
        have ih := countNeDiscs_step_le_one b (u := restrictState u) (v := restrictState v) ⟨d.val, hlt⟩
          (fun i hi => hsame ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩
            (fun e => hi (Fin.ext (by have := congrArg Fin.val e; exact this))))
        simp only [countNeDiscs, htop]
        omega

def hanoiExtPot {p m : Nat} (a b : Fin p) (u : State p (m + 1)) : Nat :=
  let top := u ⟨m, Nat.lt_succ_self m⟩
  if top = b then countNeDiscs b (restrictState u)
  else if top = a then countEqDiscs a (restrictState u) + (m + 1)
  else m + 1

theorem hanoiExtPot_step_le_one {p m : Nat} (a b : Fin p) (hab : a ≠ b)
    {u v : State p (m + 1)} (hadj : HanoiAdj u v) :
    hanoiExtPot a b u ≤ hanoiExtPot a b v + 1 := by
  obtain ⟨d, hd_ne, hd_same, hd_top⟩ := hadj
  by_cases hdm : d.val = m
  · have hd_eq : d = ⟨m, Nat.lt_succ_self m⟩ := Fin.ext hdm
    subst hd_eq
    have hru_eq_rv : restrictState u = restrictState v := by
      funext j
      have hne : (⟨j.val, Nat.lt_succ_of_lt j.isLt⟩ : Fin (m + 1)) ≠ ⟨m, Nat.lt_succ_self m⟩ := by
        intro e; have h1 : j.val = m := congrArg Fin.val e; have h2 := j.isLt; omega
      exact hd_same ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩ hne
    by_cases hub : u ⟨m, Nat.lt_succ_self m⟩ = b
    · have hvb : v ⟨m, Nat.lt_succ_self m⟩ ≠ b := by rw [← hub]; exact hd_ne.symm
      have hle := countNeDiscs_le b (restrictState u)
      dsimp [hanoiExtPot]
      simp only [hub, ite_true, hvb, ite_false]
      split <;> omega
    · by_cases hua : u ⟨m, Nat.lt_succ_self m⟩ = a
      · have hva : v ⟨m, Nat.lt_succ_self m⟩ ≠ a := by rw [← hua]; exact hd_ne.symm
        have hzero : countEqDiscs a (restrictState u) = 0 := by
          apply countEqDiscs_zero_of_all_ne
          intro j
          have := (hd_top ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩ j.isLt).1
          rwa [hua] at this
        by_cases hvb : v ⟨m, Nat.lt_succ_self m⟩ = b
        · have hfull : countNeDiscs b (restrictState v) = m := by
            apply countNeDiscs_eq_of_all_ne
            intro j
            rw [← hru_eq_rv]
            have := (hd_top ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩ j.isLt).2
            rwa [hvb] at this
          simp [hanoiExtPot, hua, hab, hzero, hvb, hfull]
        · simp [hanoiExtPot, hua, hab, hzero, hvb, hva]
      · by_cases hvb : v ⟨m, Nat.lt_succ_self m⟩ = b
        · have hfull : countNeDiscs b (restrictState v) = m := by
            apply countNeDiscs_eq_of_all_ne
            intro j
            rw [← hru_eq_rv]
            have := (hd_top ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩ j.isLt).2
            rwa [hvb] at this
          simp [hanoiExtPot, hub, hua, hvb, hfull]
        · simp only [hanoiExtPot, hub, hua, hvb, ite_false]
          split <;> omega
  · have hlt : d.val < m := by have := d.isLt; omega
    have htop_eq : u ⟨m, Nat.lt_succ_self m⟩ = v ⟨m, Nat.lt_succ_self m⟩ :=
      hd_same ⟨m, Nat.lt_succ_self m⟩ (fun e => hdm (congrArg Fin.val e).symm)
    have hsame_r : ∀ i : Fin m, i ≠ ⟨d.val, hlt⟩ → restrictState u i = restrictState v i := by
      intro i hi
      have hne : (⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ : Fin (m + 1)) ≠ d := by
        intro e; apply hi; exact Fin.ext (by have := congrArg Fin.val e; exact this)
      exact hd_same ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ hne
    have hc1 := countNeDiscs_step_le_one b ⟨d.val, hlt⟩ hsame_r
    have hc2 := countEqDiscs_step_le_one a ⟨d.val, hlt⟩ hsame_r
    dsimp [hanoiExtPot]
    rw [htop_eq]
    by_cases hvb : v ⟨m, Nat.lt_succ_self m⟩ = b
    · simp only [eq_true hvb, ite_true]; omega
    · by_cases hva : v ⟨m, Nat.lt_succ_self m⟩ = a
      · simp only [eq_false hvb, ite_false, eq_true hva, ite_true]; omega
      · simp only [eq_false hvb, eq_false hva, ite_false]; exact Nat.le_succ _

theorem hanoiExtPot_walk_le {p m : Nat} (a b : Fin p) (hab : a ≠ b) :
    ∀ {u v : State p (m + 1)} {k : Nat},
      Walk (HanoiAdj (p := p) (n := m + 1)) u v k →
      hanoiExtPot a b u ≤ hanoiExtPot a b v + k
  | _, _, 0, Walk.nil _ => Nat.le_refl _
  | _, _, _ + 1, Walk.cons hadj hrest => by
      have h1 := hanoiExtPot_step_le_one a b hab hadj
      have h2 := hanoiExtPot_walk_le a b hab hrest
      omega

theorem getElem_ne_of_nodup {α : Type} :
    ∀ {l : List α} {i j : Nat} (hi : i < l.length) (hj : j < l.length),
      l.Nodup → i ≠ j → l[i]'hi ≠ l[j]'hj
  | [], _, _, hi, _, _, _ => by simp at hi
  | x :: xs, 0, 0, _, _, _, hne => absurd rfl hne
  | x :: xs, 0, j + 1, _, hj, hnd, _ => by
      have hx := List.nodup_cons.mp hnd
      have hmem : xs[j]'(by simp at hj; omega) ∈ xs := List.getElem_mem _
      exact fun e => by have heq : x = xs[j]'(by simp at hj; omega) := e; exact hx.1 (heq ▸ hmem)
  | x :: xs, i + 1, 0, hi, _, hnd, _ => by
      have hx := List.nodup_cons.mp hnd
      have hmem : xs[i]'(by simp at hi; omega) ∈ xs := List.getElem_mem _
      exact fun e => by have heq : xs[i]'(by simp at hi; omega) = x := e; exact hx.1 (heq.symm ▸ hmem)
  | _ :: xs, i + 1, j + 1, hi, hj, hnd, _ => by
      have hx := List.nodup_cons.mp hnd
      have hi' : i < xs.length := by simp at hi; omega
      have hj' : j < xs.length := by simp at hj; omega
      exact @getElem_ne_of_nodup _ xs i j hi' hj' hx.2 (by omega)

theorem getElem_congr_idx {α : Type} (l : List α) {i j : Nat}
    (hi : i < l.length) (hj : j < l.length) (h : i = j) : l[i]'hi = l[j]'hj := by
  subst h; rfl

theorem buildParkWalk {p n : Nat} (a b : Fin p) (sp : List (Fin p)) :
    ∀ (k : Nat), k ≤ n - 1 → k ≤ sp.length → sp.Nodup →
      a ∉ sp → b ∉ sp →
      ∃ mid : State p n,
        (∀ j : Fin n, j.val < k → ∃ hj : j.val < sp.length, mid j = sp[j.val]'hj) ∧
        (∀ j : Fin n, k ≤ j.val → mid j = a) ∧
        Walk (HanoiAdj (p := p) (n := n)) (extState a) mid k := by
  intro k hk hsp hnd ha hb
  induction k with
  | zero =>
      refine ⟨extState a, fun _ hj => absurd hj (Nat.not_lt_zero _), fun _ _ => rfl, Walk.nil _⟩
  | succ k ih =>
      obtain ⟨mid, hmid_lt, hmid_ge, hwalk⟩ := ih (by omega) (by omega)
      have hkn : k < n := by omega
      have hksp : k < sp.length := by omega
      let pk := sp[k]'hksp
      have hpk_mem : pk ∈ sp := List.getElem_mem hksp
      have hpk_a : pk ≠ a := fun e => ha (e ▸ hpk_mem)
      have hmid_k : mid ⟨k, hkn⟩ = a := hmid_ge ⟨k, hkn⟩ (Nat.le_refl k)
      have hpk_ne_prev : ∀ j : Fin n, j.val < (⟨k, hkn⟩ : Fin n).val →
          mid j ≠ mid ⟨k, hkn⟩ ∧ mid j ≠ pk := by
        intro j hj
        obtain ⟨hj_sp, hxj⟩ := hmid_lt j hj
        have hmem : sp[j.val]'hj_sp ∈ sp := List.getElem_mem hj_sp
        have hxa : sp[j.val]'hj_sp ≠ a := fun e => ha (e ▸ hmem)
        have hxp : sp[j.val]'hj_sp ≠ pk := getElem_ne_of_nodup hj_sp hksp hnd (by have : j.val < k := hj; omega)
        rw [hmid_k]
        exact ⟨hxj ▸ hxa, hxj ▸ hxp⟩
      have hstep : HanoiAdj mid (setDisc mid ⟨k, hkn⟩ pk) := by
        refine hanoiAdj_setDisc ?_ hpk_ne_prev
        rw [hmid_k]
        exact hpk_a.symm
      refine ⟨setDisc mid ⟨k, hkn⟩ pk, ?_, ?_, Walk.trans hwalk (Walk.single hstep)⟩
      · intro j hj
        by_cases hjk : j.val = k
        · have hje : j = ⟨k, hkn⟩ := Fin.ext hjk
          have hj_sp : j.val < sp.length := by omega
          have hres : setDisc mid ⟨k, hkn⟩ pk j = pk := by rw [hje, setDisc_self]
          rw [hres]
          have hres2 : pk = sp[j.val]'hj_sp := getElem_congr_idx sp hksp hj_sp hjk.symm
          exact ⟨hj_sp, hres2⟩
        · have hne : j ≠ ⟨k, hkn⟩ := fun e => hjk (congrArg Fin.val e)
          obtain ⟨hj_sp, hxj⟩ := hmid_lt j (by omega)
          exact ⟨hj_sp, (setDisc_ne _ hne _).trans hxj⟩
      · intro j hj
        have hne : j ≠ ⟨k, hkn⟩ := by intro e; have h1 : j.val = k := congrArg Fin.val e; omega
        rw [setDisc_ne _ hne]
        exact hmid_ge j (by omega)

theorem buildUnparkWalk {p n : Nat} (b : Fin p) (sp : List (Fin p)) :
    ∀ (k : Nat) (mid : State p n), k ≤ n - 1 → k ≤ sp.length → sp.Nodup → b ∉ sp →
      (∀ j : Fin n, j.val < k → ∃ hj : j.val < sp.length, mid j = sp[j.val]'hj) →
      (∀ j : Fin n, k ≤ j.val → mid j = b) →
      Walk (HanoiAdj (p := p) (n := n)) mid (extState b) k := by
  intro k
  induction k with
  | zero =>
      intro mid _ _ _ _ _ hge
      have heq : mid = extState b := funext (fun j => hge j (Nat.zero_le _))
      rw [heq]; exact Walk.nil _
  | succ k ih =>
      intro mid hk hsp hnd hb hlt hge
      have hkn : k < n := by omega
      obtain ⟨hk_sp, hxk⟩ := hlt ⟨k, hkn⟩ (Nat.lt_succ_self k)
      have hkb : mid ⟨k, hkn⟩ ≠ b := fun e =>
        hb ((e ▸ hxk) ▸ List.getElem_mem hk_sp)
      have htop : ∀ j : Fin n, j.val < (⟨k, hkn⟩ : Fin n).val → mid j ≠ mid ⟨k, hkn⟩ ∧ mid j ≠ b := by
        intro j hj
        obtain ⟨hj_sp, hxj⟩ := hlt j (Nat.lt_succ_of_lt hj)
        have hne_pk : sp[j.val]'hj_sp ≠ sp[k]'hk_sp :=
          getElem_ne_of_nodup hj_sp hk_sp hnd (by have : j.val < k := hj; omega)
        have hne_b : sp[j.val]'hj_sp ≠ b := fun e => hb (e ▸ List.getElem_mem hj_sp)
        exact ⟨by rw [hxj, hxk]; exact hne_pk, hxj ▸ hne_b⟩
      have hstep : HanoiAdj mid (setDisc mid ⟨k, hkn⟩ b) := hanoiAdj_setDisc hkb htop
      have ih_rest := ih (setDisc mid ⟨k, hkn⟩ b) (by omega) (by omega) hnd hb
        (fun j hj => by
          have hne : j ≠ ⟨k, hkn⟩ := by intro e; have h1 : j.val = k := congrArg Fin.val e; omega
          obtain ⟨hj_sp, hxj⟩ := hlt j (by omega)
          exact ⟨hj_sp, (setDisc_ne _ hne _).trans hxj⟩)
        (fun j hj => by
          by_cases hjk : j.val = k
          · have hje : j = ⟨k, hkn⟩ := Fin.ext hjk
            rw [hje, setDisc_self]
          · have hne : j ≠ ⟨k, hkn⟩ := fun e => hjk (congrArg Fin.val e)
            rw [setDisc_ne _ hne]
            exact hge j (by omega))
      exact Walk.cons hstep ih_rest

/-- Exact shortest-path distance between any two distinct extreme vertices of `H_p^n`
    for all `1 ≤ n < p`: `d(extState a, extState b) = 2 * n - 1`. -/
theorem hanoi_ext_dist_exact_lt_p {p n : Nat} (hn : 1 ≤ n) (hnp : n < p) (a b : Fin p) (hab : a ≠ b) :
    HasDist (HanoiAdj (p := p) (n := n)) (extState a) (extState b) (2 * n - 1) := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  let sp := ((List.finRange p).erase a).erase b
  have hsp_nd : sp.Nodup := nodup_erase_of_nodup (nodup_erase_of_nodup (List.nodup_finRange p))
  have ha_sp : a ∉ sp := fun h => not_mem_erase_self_of_nodup (List.nodup_finRange p) (List.mem_of_mem_erase h)
  have hb_sp : b ∉ sp := fun h => not_mem_erase_self_of_nodup (nodup_erase_of_nodup (List.nodup_finRange p)) h
  have hlen1 : ((List.finRange p).erase a).length + 1 = (List.finRange p).length :=
    erase_length_of_mem (List.mem_finRange a)
  have hb_er : b ∈ (List.finRange p).erase a := mem_erase_of_ne (List.mem_finRange b) hab.symm
  have hlen2 : sp.length + 1 = ((List.finRange p).erase a).length := erase_length_of_mem hb_er
  have hfin : (List.finRange p).length = p := List.length_finRange
  have hsp_ge : m ≤ sp.length := by omega
  obtain ⟨mid, hmid_lt, hmid_ge, w1⟩ :=
    buildParkWalk (p := p) (n := m + 1) a b sp m (by omega) hsp_ge hsp_nd ha_sp hb_sp
  have htop_mid : ∀ j : Fin (m + 1), j.val < (⟨m, Nat.lt_succ_self m⟩ : Fin (m + 1)).val → mid j ≠ mid ⟨m, Nat.lt_succ_self m⟩ ∧ mid j ≠ b := by
    intro j hj
    obtain ⟨hj_sp, hxj⟩ := hmid_lt j hj
    have hmem : sp[j.val]'hj_sp ∈ sp := List.getElem_mem hj_sp
    rw [hmid_ge ⟨m, Nat.lt_succ_self m⟩ (Nat.le_refl m)]
    exact ⟨fun e => ha_sp ((e ▸ hxj) ▸ hmem), fun e => hb_sp ((e ▸ hxj) ▸ hmem)⟩
  let mid' := setDisc mid ⟨m, Nat.lt_succ_self m⟩ b
  have hstep : HanoiAdj mid mid' := by
    refine hanoiAdj_setDisc ?_ htop_mid
    rw [hmid_ge ⟨m, Nat.lt_succ_self m⟩ (Nat.le_refl m)]
    exact hab
  have w3 := buildUnparkWalk b sp m mid' (by omega) hsp_ge hsp_nd hb_sp
    (fun j hj => by
      have hne : j ≠ ⟨m, Nat.lt_succ_self m⟩ := by intro e; have h1 : j.val = m := congrArg Fin.val e; omega
      obtain ⟨hj_sp, hxj⟩ := hmid_lt j hj
      exact ⟨hj_sp, (setDisc_ne _ hne _).trans hxj⟩)
    (fun j hj => by
      have h1 := j.isLt
      have hval : j.val = m := by omega
      have hje : j = ⟨m, Nat.lt_succ_self m⟩ := Fin.ext hval
      rw [hje]; simp [mid', setDisc_self])
  have wtot := Walk.trans (Walk.trans w1 (Walk.single hstep)) w3
  have hlen_tot : m + 1 + m = 2 * (m + 1) - 1 := by omega
  rw [hlen_tot] at wtot
  refine ⟨wtot, fun k hk => ?_⟩
  have hpot := hanoiExtPot_walk_le a b hab hk
  have hpa : hanoiExtPot a b (extState (n := m + 1) a) = 2 * (m + 1) - 1 := by
    simp only [hanoiExtPot, extState, eq_false hab, ite_false, ite_true,
      restrictState_extState, countEqDiscs_ext_self]
    omega
  have hpb : hanoiExtPot a b (extState (n := m + 1) b) = 0 := by
    simp only [hanoiExtPot, extState, ite_true, restrictState_extState, countNeDiscs_ext_self]
  rw [hpa, hpb] at hpot
  omega

/-! ## Section 1.14: Dominator Chromatic Number Bounds and Exact `n = 1` Equality -/

/-- A dominator `k`-coloring is a proper `k`-coloring in which every vertex `v` dominates
    some non-empty color class `j` (`∀ u, c u = j → ClosedNb Adj v u`). -/
def IsDominatorColoring {V : Type} (Adj : V → V → Prop) (k : Nat) (c : V → Fin k) : Prop :=
  IsProperColoring Adj k c ∧
  ∀ v : V, ∃ j : Fin k, (∃ u : V, c u = j) ∧ (∀ u : V, c u = j → ClosedNb Adj v u)

def idxOf {V : Type} [DecidableEq V] (v : V) : List V → Option Nat
  | [] => none
  | x :: xs => if x = v then some 0 else (idxOf v xs).map Nat.succ

theorem idxOf_lt {V : Type} [DecidableEq V] (v : V) :
    ∀ (l : List V) (i : Nat), idxOf v l = some i → i < l.length
  | [], _, h => by cases h
  | x :: xs, i, h => by
      dsimp [idxOf] at h
      by_cases hxv : x = v
      · simp [hxv] at h; subst h; simp
      · simp [hxv] at h
        obtain ⟨j, hj, rfl⟩ := h
        exact Nat.succ_lt_succ (idxOf_lt v xs j hj)

theorem mem_of_idxOf {V : Type} [DecidableEq V] (v : V) :
    ∀ (l : List V) (i : Nat), idxOf v l = some i → v ∈ l
  | [], _, h => by cases h
  | x :: xs, i, h => by
      dsimp [idxOf] at h
      by_cases hxv : x = v
      · subst hxv; exact List.mem_cons_self ..
      · simp [hxv] at h
        obtain ⟨j, hj, _⟩ := h
        exact List.mem_cons_of_mem _ (mem_of_idxOf v xs j hj)

theorem idxOf_cons_eq {V : Type} [DecidableEq V] {x v : V} (xs : List V) (h : x = v) :
    idxOf v (x :: xs) = some 0 := by
  simp [idxOf, h]

theorem idxOf_cons_ne {V : Type} [DecidableEq V] {x v : V} (xs : List V) (h : x ≠ v) :
    idxOf v (x :: xs) = (idxOf v xs).map Nat.succ := by
  simp [idxOf, h]

theorem exists_idxOf_of_mem {V : Type} [DecidableEq V] (v : V) :
    ∀ (l : List V), v ∈ l → ∃ i, idxOf v l = some i
  | [], h => by cases h
  | x :: xs, h => by
      by_cases hxv : x = v
      · exact ⟨0, idxOf_cons_eq xs hxv⟩
      · have hxs : v ∈ xs := by cases List.mem_cons.mp h with | inl e => exact absurd e.symm hxv | inr e => exact e
        obtain ⟨j, hj⟩ := exists_idxOf_of_mem v xs hxs
        exact ⟨j + 1, by simp [idxOf_cons_ne xs hxv, hj]⟩

theorem idxOf_inj {V : Type} [DecidableEq V] :
    ∀ (l : List V) (u v : V) (i : Nat), idxOf u l = some i → idxOf v l = some i → u = v
  | [], _, _, _, hu, _ => by cases hu
  | x :: xs, u, v, i, hu, hv => by
      by_cases hxu : x = u <;> by_cases hxv : x = v
      · exact hxu.symm.trans hxv
      · rw [idxOf_cons_eq xs hxu] at hu
        rw [idxOf_cons_ne xs hxv] at hv
        cases h' : idxOf v xs with
        | none => rw [h'] at hv; cases hv
        | some j => rw [h'] at hv; simp only [Option.map_some, Option.some.injEq] at hu hv; omega
      · rw [idxOf_cons_ne xs hxu] at hu
        rw [idxOf_cons_eq xs hxv] at hv
        cases h' : idxOf u xs with
        | none => rw [h'] at hu; cases hu
        | some j => rw [h'] at hu; simp only [Option.map_some, Option.some.injEq] at hu hv; omega
      · rw [idxOf_cons_ne xs hxu] at hu
        rw [idxOf_cons_ne xs hxv] at hv
        cases h1 : idxOf u xs with
        | none => rw [h1] at hu; cases hu
        | some j₁ =>
            cases h2 : idxOf v xs with
            | none => rw [h2] at hv; cases hv
            | some j₂ =>
                rw [h1] at hu; rw [h2] at hv
                simp only [Option.map_some, Option.some.injEq] at hu hv
                have : j₁ = j₂ := by omega
                subst this
                exact idxOf_inj xs u v j₁ h1 h2

theorem dominatorColoring_of_proper_and_dom {V : Type} [DecidableEq V]
    (Adj : V → V → Prop) (hsym : ∀ {x y}, Adj x y → Adj y x) (hirr : ∀ x, ¬ Adj x x)
    {p : Nat} (c : V → Fin p) (hc : IsProperColoring Adj p c)
    (D : List V) (hD : IsDomList Adj D) :
    ∃ dc : V → Fin (p + D.length), IsDominatorColoring Adj (p + D.length) dc := by
  let dcVal : V → Nat := fun v =>
    match idxOf v D with
    | some i => p + i
    | none => (c v).val
  have hdc_lt : ∀ v, dcVal v < p + D.length := fun v => by
    cases h : idxOf v D with
    | some i => simp only [dcVal, h]; have := idxOf_lt v D i h; omega
    | none => simp only [dcVal, h]; have := (c v).isLt; omega
  let dc : V → Fin (p + D.length) := fun v => ⟨dcVal v, hdc_lt v⟩
  have hdc_some : ∀ v i, idxOf v D = some i → (dc v).val = p + i := fun v i hi => by
    dsimp [dc, dcVal]; rw [hi]
  have hdc_none : ∀ v, idxOf v D = none → (dc v).val = (c v).val := fun v hn => by
    dsimp [dc, dcVal]; rw [hn]
  refine ⟨dc, ?_, ?_⟩
  · intro u v hadj heq
    have huv : u ≠ v := fun e => hirr u (e ▸ hadj)
    have hval : (dc u).val = (dc v).val := congrArg Fin.val heq
    cases hu : idxOf u D with
    | some i =>
        cases hv : idxOf v D with
        | some j =>
            rw [hdc_some u i hu, hdc_some v j hv] at hval
            have hij : i = j := by omega
            subst hij
            exact huv (idxOf_inj D u v i hu hv)
        | none =>
            rw [hdc_some u i hu, hdc_none v hv] at hval
            have := (c v).isLt; omega
    | none =>
        cases hv : idxOf v D with
        | some j =>
            rw [hdc_none u hu, hdc_some v j hv] at hval
            have := (c u).isLt; omega
        | none =>
            rw [hdc_none u hu, hdc_none v hv] at hval
            exact hc u v hadj (Fin.ext hval)
  · intro v
    obtain ⟨d, hd_mem, hd_nb⟩ := hD v
    obtain ⟨i, hi⟩ := exists_idxOf_of_mem d D hd_mem
    let j : Fin (p + D.length) := ⟨p + i, by have := idxOf_lt d D i hi; omega⟩
    have hdc_d : dc d = j := Fin.ext (hdc_some d i hi)
    refine ⟨j, ⟨d, hdc_d⟩, fun u hu => ?_⟩
    have hval : (dc u).val = p + i := congrArg Fin.val hu
    cases hiu : idxOf u D with
    | none => rw [hdc_none u hiu] at hval; have := (c u).isLt; omega
    | some iu =>
        rw [hdc_some u iu hiu] at hval
        have heq_i : iu = i := by omega
        subst heq_i
        have heq_ud : u = d := idxOf_inj D u d iu hiu hi
        rw [heq_ud]
        exact closedNb_symm hsym hd_nb

theorem find?_some_prop {α : Type} (f : α → Bool) :
    ∀ {l : List α} {w : α}, l.find? f = some w → f w = true
  | [], _, h => by cases h
  | x :: xs, w, h => by
      dsimp [List.find?] at h
      by_cases hx : f x = true
      · simp [hx] at h; subst h; exact hx
      · simp [hx] at h; exact find?_some_prop f h

theorem find?_eq_none_prop {α : Type} (f : α → Bool) :
    ∀ {l : List α}, l.find? f = none → ∀ u ∈ l, f u = false
  | [], _, _, hu => by cases hu
  | x :: xs, h, u, hu => by
      dsimp [List.find?] at h
      by_cases hx : f x = true
      · simp [hx] at h
      · have hfx : f x = false := Bool.eq_false_iff.mpr hx
        rw [hfx] at h
        cases List.mem_cons.mp hu with
        | inl he => exact he ▸ hfx
        | inr hr => exact find?_eq_none_prop f h u hr

theorem domList_of_dominatorColoring {p n k : Nat} {Adj : State p n → State p n → Prop}
    (hsym : ∀ {x y}, Adj x y → Adj y x) (c : State p n → Fin k)
    (hc : IsDominatorColoring Adj k c) :
    ∃ L : List (State p n), IsDomList Adj L ∧ L.length ≤ k := by
  let L : List (State p n) :=
    (List.finRange k).filterMap (fun j => (allStates p n).find? (fun u => c u == j))
  refine ⟨L, ?_, ?_⟩
  · intro v
    obtain ⟨j, ⟨u₀, hu₀⟩, hj⟩ := hc.2 v
    have hu₀_all : u₀ ∈ allStates p n := allStates_complete n u₀
    have hex_some : ∃ w, (allStates p n).find? (fun u => c u == j) = some w := by
      cases hf : (allStates p n).find? (fun u => c u == j) with
      | some w => exact ⟨w, rfl⟩
      | none =>
          exfalso
          have hbad := find?_eq_none_prop (fun u => c u == j) hf u₀ hu₀_all
          simp [hu₀] at hbad
    obtain ⟨w, hw⟩ := hex_some
    have hw_eq : c w = j := by simpa using find?_some_prop (fun u => c u == j) hw
    have hw_L : w ∈ L := by
      dsimp [L]
      exact List.mem_filterMap.mpr ⟨j, List.mem_finRange j, hw⟩
    exact ⟨w, hw_L, closedNb_symm hsym (hj w hw_eq)⟩
  · have hsub : L.length ≤ (List.finRange k).length := List.length_filterMap_le _ _
    simpa [List.length_finRange] using hsub

/-- Dominator chromatic bounds for `S_p^n`: `max(p, γ(S_p^n)) ≤ χ_d(S_p^n) ≤ p + γ(S_p^n)`. -/
theorem dominator_chromatic_sierpinski_bounds {p n : Nat} (hp : 1 ≤ p) (hn : 1 ≤ n) :
    (∃ k, k ≤ p + (p ^ n + p) / (p + 1) ∧
      ∃ c : State p n → Fin k, IsDominatorColoring (SierpinskiAdj (p := p) (n := n)) k c) ∧
    (∀ k (c : State p n → Fin k), IsDominatorColoring (SierpinskiAdj (p := p) (n := n)) k c →
      p ≤ k ∧ (p ^ n + p) / (p + 1) ≤ k) := by
  constructor
  · obtain ⟨D, hD_len, hD_dom⟩ := (domination_sierpinski_exact hp hn).1
    obtain ⟨dc, hdc⟩ := dominatorColoring_of_proper_and_dom (SierpinskiAdj (p := p) (n := n))
      sierpinskiAdj_symm sierpinskiAdj_irrefl (fun v => v ⟨0, hn⟩) (sierColor_proper hn) D hD_dom
    exact ⟨p + D.length, by omega, dc, hdc⟩
  · intro k c hc
    have hp_le := (chromatic_sierpinski_exact hp hn).2 k c hc.1
    obtain ⟨L, hL_dom, hL_len⟩ := domList_of_dominatorColoring sierpinskiAdj_symm c hc
    have hgam := (domination_sierpinski_exact hp hn).2 L hL_dom
    exact ⟨hp_le, Nat.le_trans hgam hL_len⟩

/-- Dominator chromatic bounds for `H_p^n`: `χ_d(H_p^n)` is sandwiched between `max(p, γ(H_p^n))` and `p + |D|`. -/
theorem dominator_chromatic_hanoi_bounds {p n : Nat} (hp : 1 ≤ p) (hn : 1 ≤ n) :
    (∀ D : List (State p n), IsDomList (HanoiAdj (p := p) (n := n)) D →
      ∃ dc : State p n → Fin (p + D.length), IsDominatorColoring (HanoiAdj (p := p) (n := n)) (p + D.length) dc) ∧
    (∀ k (c : State p n → Fin k), IsDominatorColoring (HanoiAdj (p := p) (n := n)) k c →
      p ≤ k ∧ ∃ L : List (State p n), IsDomList (HanoiAdj (p := p) (n := n)) L ∧ L.length ≤ k) := by
  constructor
  · intro D hD
    obtain ⟨c, hc⟩ := (chromatic_hanoi_exact hp hn).1
    exact dominatorColoring_of_proper_and_dom (HanoiAdj (p := p) (n := n))
      hanoiAdj_symm hanoiAdj_irrefl c hc D hD
  · intro k c hc
    exact ⟨(chromatic_hanoi_exact hp hn).2 k c hc.1, domList_of_dominatorColoring hanoiAdj_symm c hc⟩

/-- Exact dominator chromatic number for `n = 1` (`K_p`): `χ_d(S_p^1) = χ_d(H_p^1) = p`. -/
theorem dominator_chromatic_n1_exact {p : Nat} (hp : 1 ≤ p) :
    ((∃ c : State p 1 → Fin p, IsDominatorColoring (SierpinskiAdj (p := p) (n := 1)) p c) ∧
      (∀ k c, IsDominatorColoring (SierpinskiAdj (p := p) (n := 1)) k c → p ≤ k)) ∧
    ((∃ c : State p 1 → Fin p, IsDominatorColoring (HanoiAdj (p := p) (n := 1)) p c) ∧
      (∀ k c, IsDominatorColoring (HanoiAdj (p := p) (n := 1)) k c → p ≤ k)) := by
  let c : State p 1 → Fin p := fun v => v ⟨0, by decide⟩
  have huniq : ∀ u v : State p 1, c u = c v → u = v := by
    intro u v heq
    funext i
    have hi0 : i = ⟨0, by decide⟩ := Fin.ext (by have := i.isLt; omega)
    rw [hi0]; exact heq
  constructor
  · refine ⟨⟨c, sierColor_proper (p := p) (n := 1) (by decide), fun v => ⟨c v, ⟨v, rfl⟩, fun u hu => ?_⟩⟩,
      fun k ck hck => (chromatic_sierpinski_exact hp (by decide)).2 k ck hck.1⟩
    rw [huniq u v hu]; exact closedNb_refl _ _
  · refine ⟨⟨c, ?_, fun v => ⟨c v, ⟨v, rfl⟩, fun u hu => ?_⟩⟩,
      fun k ck hck => (chromatic_hanoi_exact hp (by decide)).2 k ck hck.1⟩
    · intro u v ⟨d, hd_ne, _⟩ heq
      have hd0 : d = ⟨0, by decide⟩ := Fin.ext (by have := d.isLt; omega)
      subst hd0; exact hd_ne heq
    · rw [huniq u v hu]; exact closedNb_refl _ _















/-! ## Section 1.15: Exact Frame–Stewart Optimality for All `1 ≤ n ≤ p*(p-1)/2` (`p ≥ 3`) -/

theorem argminRange_snd_le (f : Nat → Nat) : ∀ m k : Nat, k ≤ m → (argminRange f m).2 ≤ f k
  | 0, k, hk => by
      have hk0 : k = 0 := by omega
      subst hk0; exact Nat.le_refl _
  | m + 1, k, hk => by
      dsimp [argminRange]
      by_cases hcmp : f (m + 1) ≤ (argminRange f m).2
      · simp only [eq_true hcmp, ite_true]
        by_cases hkm : k = m + 1
        · subst hkm; exact Nat.le_refl _
        · exact Nat.le_trans hcmp (argminRange_snd_le f m k (by omega))
      · simp only [eq_false hcmp, ite_false]
        by_cases hkm : k = m + 1
        · subst hkm; omega
        · exact argminRange_snd_le f m k (by omega)

theorem fsRow_succ_succ_le (e m k : Nat) (hk : k ≤ m) :
    fsRow (e + 1) (m + 1) ≤ 2 * fsRow (e + 1) k + fsRow e (m + 1 - k) := by
  let f : Nat → Nat := fun j => 2 * (fsBuild (fsRow e) m).getD j 0 + fsRow e (m + 1 - j)
  have hcur : (fsBuild (fsRow e) m).getD k 0 = fsRow (e + 1) k :=
    fsBuild_getD_eq (fsRow e) m k hk
  have hval : fsRow (e + 1) (m + 1) = (argminRange f m).2 := by
    change (fsBuild (fsRow e) m ++ [(argminRange f m).2]).getD (m + 1) 0 = (argminRange f m).2
    rw [show m + 1 = (fsBuild (fsRow e) m).length from (fsBuild_length (fsRow e) m).symm]
    exact getD_append_right (fsBuild (fsRow e) m) [(argminRange f m).2] 0
  have hle := argminRange_snd_le f m k hk
  rw [← hval] at hle
  dsimp [f] at hle
  rwa [hcur] at hle

theorem fsRow_one_le : ∀ e : Nat, fsRow e 1 ≤ 1
  | 0 => by decide
  | e + 1 => by
      have h := fsRow_succ_succ_le e 0 0 (Nat.le_refl 0)
      simp only [fsRow_zero, Nat.mul_zero, Nat.zero_add, Nat.sub_zero] at h
      exact Nat.le_trans h (fsRow_one_le e)

theorem fsRow_linear_lt_p : ∀ e m : Nat, m < e + 3 → fsRow e m ≤ 2 * m - 1
  | 0, 0, _ => by decide
  | 0, 1, _ => by decide
  | 0, 2, _ => by decide
  | 0, m + 3, h => by omega
  | e + 1, 0, _ => by rw [fsRow_zero]; exact Nat.le_refl 0
  | e + 1, m + 1, hm => by
      by_cases hm' : m + 1 < e + 3
      · have h := fsRow_succ_succ_le e m 0 (Nat.zero_le m)
        simp only [fsRow_zero, Nat.mul_zero, Nat.zero_add, Nat.sub_zero] at h
        exact Nat.le_trans h (fsRow_linear_lt_p e (m + 1) hm')
      · have hm1 : 1 ≤ m := by omega
        have h := fsRow_succ_succ_le e m 1 hm1
        have h1 := fsRow_one_le (e + 1)
        have hm_sub : m + 1 - 1 = e + 2 := by omega
        rw [hm_sub] at h
        have ih := fsRow_linear_lt_p e (e + 2) (by omega)
        omega

theorem fsRow_quadratic_le : ∀ e m : Nat,
    e + 3 ≤ m → m ≤ (e + 3) * (e + 2) / 2 → fsRow e m ≤ 4 * m - 2 * (e + 3) + 1
  | 0, m, hm1, hm2 => by
      have h32 : 3 * 2 / 2 = 3 := by decide
      rw [h32] at hm2
      have hm3 : m = 3 := by omega
      subst hm3; decide
  | e + 1, m, hm1, hm2 => by
      have hm1' : e + 4 ≤ m := by omega
      have hm2' : m ≤ (e + 4) * (e + 3) / 2 := by
        simpa [show e + 1 + 3 = e + 4 by omega, show e + 1 + 2 = e + 3 by omega] using hm2
      obtain ⟨m', rfl⟩ : ∃ m', m = m' + 1 := ⟨m - 1, by omega⟩
      have hsplit_div : (e + 4) * (e + 3) / 2 = (e + 3) * (e + 2) / 2 + (e + 3) := by
        have hprod : (e + 4) * (e + 3) = (e + 3) * (e + 2) + (e + 3) * 2 := by
          calc (e + 4) * (e + 3) = ((e + 2) + 2) * (e + 3) := by rw [show e + 4 = (e + 2) + 2 by omega]
            _ = (e + 2) * (e + 3) + 2 * (e + 3) := Nat.add_mul ..
            _ = (e + 3) * (e + 2) + (e + 3) * 2 := by rw [Nat.mul_comm (e + 2) (e + 3), Nat.mul_comm 2 (e + 3)]
        rw [hprod, Nat.add_mul_div_right _ _ (by omega : 0 < 2)]
      rw [hsplit_div] at hm2'
      let tri := (e + 3) * (e + 2) / 2
      change m' + 1 ≤ tri + (e + 3) at hm2'
      have hprev_base : e + 3 ≤ tri := by
        have hmul : (e + 3) * 2 ≤ (e + 3) * (e + 2) := Nat.mul_le_mul_left (e + 3) (by omega)
        exact (Nat.le_div_iff_mul_le (by omega : 0 < 2)).mpr hmul
      by_cases hm_le : m' + 1 ≤ 2 * (e + 3)
      · let k := m' + 1 - (e + 3)
        have hk_ge1 : 1 ≤ k := by dsimp [k]; omega
        have hk_le : k ≤ m' := by dsimp [k]; omega
        have hk_lt : k < e + 4 := by dsimp [k]; omega
        have hsub : m' + 1 - k = e + 3 := by dsimp [k]; omega
        have hstep := fsRow_succ_succ_le e m' k hk_le
        rw [hsub] at hstep
        have hl := fsRow_linear_lt_p (e + 1) k (by omega)
        have hr := fsRow_quadratic_le e (e + 3) (Nat.le_refl _) hprev_base
        dsimp [k] at hstep hl
        omega
      · let k := e + 3
        have hk_le : k ≤ m' := by dsimp [k]; omega
        have hk_lt : k < e + 4 := by dsimp [k]; omega
        have hstep := fsRow_succ_succ_le e m' k hk_le
        have hl := fsRow_linear_lt_p (e + 1) k (by omega)
        have hsub_ge : e + 3 ≤ m' + 1 - k := by dsimp [k]; omega
        have hsub_le : m' + 1 - k ≤ tri := by dsimp [k]; omega
        have hr := fsRow_quadratic_le e (m' + 1 - k) hsub_ge hsub_le
        dsimp [k] at hstep hl hsub_ge hr
        omega

/-- Constructive quadratic Frame–Stewart bound `Φ(p, n) ≤ 4n - 2p + 1` for `p ≤ n ≤ p(p-1)/2`. -/
theorem frameStewart_le_quadratic {p n : Nat} (hp : 3 ≤ p) (hn1 : p ≤ n) (hn2 : n ≤ p * (p - 1) / 2) :
    frameStewart p n ≤ 4 * n - 2 * p + 1 := by
  have he : (p - 3) + 3 = p := by omega
  have he2 : (p - 3) + 2 = p - 1 := by omega
  have h1 : (p - 3) + 3 ≤ n := by omega
  have h2 : n ≤ ((p - 3) + 3) * ((p - 3) + 2) / 2 := by simpa [he, he2] using hn2
  have h := fsRow_quadratic_le (p - 3) n h1 h2
  dsimp [frameStewart]
  omega

/-- Data-carrying (`Type`-valued) walk mirroring `Walk` so move counts and splits can be computed constructively. -/
inductive WalkData {V : Type} (Adj : V → V → Prop) : V → V → Nat → Type
  | nil (u : V) : WalkData Adj u u 0
  | cons {u w v : V} {k : Nat} : Adj u w → WalkData Adj w v k → WalkData Adj u v (k + 1)

theorem Walk.toNonempty {V : Type} {Adj : V → V → Prop} :
    ∀ {u v : V} {k : Nat}, Walk Adj u v k → Nonempty (WalkData Adj u v k)
  | _, _, 0, Walk.nil u => ⟨WalkData.nil u⟩
  | _, _, _ + 1, Walk.cons hadj hrest => by
      obtain ⟨wrest⟩ := hrest.toNonempty
      exact ⟨WalkData.cons hadj wrest⟩

def WalkData.trans {V : Type} {Adj : V → V → Prop} :
    ∀ {u w v : V} {k₁ k₂ : Nat}, WalkData Adj u w k₁ → WalkData Adj w v k₂ → WalkData Adj u v (k₁ + k₂)
  | _, _, _, 0, k₂, WalkData.nil _, W₂ => (Nat.zero_add k₂).symm ▸ W₂
  | _, _, _, k₁ + 1, k₂, WalkData.cons hadj W₁, W₂ =>
      (Nat.succ_add k₁ k₂).symm ▸ WalkData.cons hadj (WalkData.trans W₁ W₂)

theorem WalkData.trans_nil {V : Type} {Adj : V → V → Prop} {u v : V} {k₂ : Nat}
    (W₂ : WalkData Adj u v k₂) :
    WalkData.trans (WalkData.nil u) W₂ = (Nat.zero_add k₂).symm ▸ W₂ := rfl

theorem WalkData.trans_cons {V : Type} {Adj : V → V → Prop} {u w' w v : V} {k₁ k₂ : Nat}
    (hadj : Adj u w') (W₁ : WalkData Adj w' w k₁) (W₂ : WalkData Adj w v k₂) :
    WalkData.trans (WalkData.cons hadj W₁) W₂ =
    (Nat.succ_add k₁ k₂).symm ▸ WalkData.cons hadj (WalkData.trans W₁ W₂) := rfl

def WalkData.single {V : Type} {Adj : V → V → Prop} {u v : V} (h : Adj u v) : WalkData Adj u v 1 :=
  WalkData.cons h (WalkData.nil v)

def WalkData.symm {V : Type} {Adj : V → V → Prop} (hsym : ∀ {x y}, Adj x y → Adj y x) :
    ∀ {u v : V} {k : Nat}, WalkData Adj u v k → WalkData Adj v u k
  | _, _, 0, WalkData.nil u => WalkData.nil u
  | _, _, _ + 1, WalkData.cons hadj hrest =>
      WalkData.trans (WalkData.symm hsym hrest) (WalkData.single (hsym hadj))

theorem WalkData.symm_cons {V : Type} {Adj : V → V → Prop} (hsym : ∀ {x y}, Adj x y → Adj y x)
    {u w v : V} {k : Nat} (hadj : Adj u w) (hrest : WalkData Adj w v k) :
    WalkData.symm hsym (WalkData.cons hadj hrest) =
    WalkData.trans (WalkData.symm hsym hrest) (WalkData.single (hsym hadj)) := rfl

/-- Step indicator `1` iff disc `d` moved between `u` and `w`. -/
def stepMoves {p n : Nat} (u w : State p n) (d : Fin n) : Nat :=
  if u d = w d then 0 else 1

theorem stepMoves_symm {p n : Nat} (u w : State p n) (d : Fin n) :
    stepMoves w u d = stepMoves u w d := by
  dsimp only [stepMoves]
  by_cases h : u d = w d
  · simp only [eq_true h, eq_true h.symm, ite_true]
  · have h' : ¬ (w d = u d) := fun e => h e.symm
    simp only [eq_false h, eq_false h', ite_false]

/-- Total moves made by disc `d` along a `WalkData` in `H_p^n`. -/
def countDiscMoves {p n : Nat} :
    ∀ {u v : State p n} {k : Nat}, WalkData (HanoiAdj (p := p) (n := n)) u v k → Fin n → Nat
  | _, _, 0, WalkData.nil _ => fun _ => 0
  | u, _, _, WalkData.cons (w := w) _ rest => fun d => stepMoves u w d + countDiscMoves rest d

theorem countDiscMoves_nil {p n : Nat} (u : State p n) (d : Fin n) :
    countDiscMoves (WalkData.nil (Adj := HanoiAdj (p := p) (n := n)) u) d = 0 := rfl

theorem countDiscMoves_cons {p n : Nat} {u w v : State p n} {k : Nat}
    (hadj : HanoiAdj u w) (W : WalkData (HanoiAdj (p := p) (n := n)) w v k) (d : Fin n) :
    countDiscMoves (WalkData.cons hadj W) d = stepMoves u w d + countDiscMoves W d := rfl

theorem countDiscMoves_cast {p n : Nat} {u v : State p n} {k₁ k₂ : Nat} (hk : k₁ = k₂)
    (W : WalkData (HanoiAdj (p := p) (n := n)) u v k₁) (d : Fin n) :
    countDiscMoves (hk ▸ W) d = countDiscMoves W d := by
  subst hk; rfl

theorem countDiscMoves_trans {p n : Nat} :
    ∀ {u w v : State p n} {k₁ k₂ : Nat}
      (W₁ : WalkData (HanoiAdj (p := p) (n := n)) u w k₁)
      (W₂ : WalkData (HanoiAdj (p := p) (n := n)) w v k₂) (d : Fin n),
      countDiscMoves (WalkData.trans W₁ W₂) d = countDiscMoves W₁ d + countDiscMoves W₂ d
  | u, _, _, 0, k₂, WalkData.nil _, W₂, d => by
      rw [WalkData.trans_nil, countDiscMoves_cast, countDiscMoves_nil, Nat.zero_add]
  | u, _, _, k₁ + 1, k₂, WalkData.cons hadj W₁, W₂, d => by
      have hz := countDiscMoves_trans W₁ W₂ d
      rw [WalkData.trans_cons, countDiscMoves_cast, countDiscMoves_cons, countDiscMoves_cons, hz]
      omega

theorem countDiscMoves_symm {p n : Nat} :
    ∀ {u v : State p n} {k : Nat} (W : WalkData (HanoiAdj (p := p) (n := n)) u v k) (d : Fin n),
      countDiscMoves (WalkData.symm hanoiAdj_symm W) d = countDiscMoves W d
  | _, _, 0, WalkData.nil _, _ => rfl
  | u, _, _ + 1, WalkData.cons (w := w) hadj rest, d => by
      rw [WalkData.symm_cons, countDiscMoves_trans, countDiscMoves_symm rest d]
      dsimp only [WalkData.single]
      rw [countDiscMoves_cons, countDiscMoves_nil, countDiscMoves_cons, Nat.add_zero, stepMoves_symm u w d]
      omega

theorem countDiscMoves_zero_eq {p n : Nat} :
    ∀ {u v : State p n} {k : Nat} (W : WalkData (HanoiAdj (p := p) (n := n)) u v k) (d : Fin n),
      countDiscMoves W d = 0 → u d = v d
  | _, _, 0, WalkData.nil _, _, _ => rfl
  | u, _, _, WalkData.cons (w := w) hadj rest, d, hz => by
      rw [countDiscMoves_cons] at hz
      dsimp only [stepMoves] at hz
      by_cases h : u d = w d
      · simp only [eq_true h, ite_true, Nat.zero_add] at hz
        exact h.trans (countDiscMoves_zero_eq rest d hz)
      · simp only [eq_false h, ite_false] at hz; omega

theorem stepMoves_sum_eq_one {p n : Nat} {u w : State p n} (hadj : HanoiAdj u w) :
    ((List.finRange n).map (stepMoves u w)).sum = 1 := by
  obtain ⟨d, hd_ne, hd_same, _⟩ := hadj
  have gen : ∀ l : List (Fin n), l.Nodup →
      (l.map (stepMoves u w)).sum = (if d ∈ l then 1 else 0) := by
    intro l hnd
    induction l with
    | nil => simp
    | cons x xs ih =>
        have hnd' := List.nodup_cons.mp hnd
        have ih' := ih hnd'.2
        simp only [List.map_cons, List.sum_cons, ih']
        by_cases hxd : x = d
        · subst hxd
          have h1 : stepMoves u w x = 1 := by simp [stepMoves, hd_ne]
          have hnot : x ∉ xs := hnd'.1
          simp [h1, hnot, List.mem_cons]
        · have h0 : stepMoves u w x = 0 := by simp [stepMoves, hd_same x hxd]
          have hmem : (d ∈ x :: xs) ↔ (d ∈ xs) := by simp [List.mem_cons, Ne.symm hxd]
          simp [h0, hmem]
  have hnd := List.nodup_finRange n
  rw [gen (List.finRange n) hnd]
  simp [List.mem_finRange]

theorem sum_map_add {α : Type} (l : List α) (f g : α → Nat) :
    (l.map (fun x => f x + g x)).sum = (l.map f).sum + (l.map g).sum := by
  induction l with
  | nil => simp
  | cons x xs ih => simp [List.map_cons, List.sum_cons, ih]; omega

theorem countDiscMoves_sum_eq_len {p n : Nat} :
    ∀ {u v : State p n} {k : Nat} (W : WalkData (HanoiAdj (p := p) (n := n)) u v k),
      ((List.finRange n).map (countDiscMoves W)).sum = k
  | u, _, 0, WalkData.nil _ => by
      have hz : ∀ l : List (Fin n), (l.map (fun _ => (0 : Nat))).sum = 0 := fun l => by
        induction l with | nil => rfl | cons _ _ ih => simp [ih]
      have hmap : (List.finRange n).map (countDiscMoves (WalkData.nil (Adj := HanoiAdj (p := p) (n := n)) u)) =
          (List.finRange n).map (fun _ => (0 : Nat)) :=
        List.map_congr_left (fun x _ => countDiscMoves_nil u x)
      rw [hmap]
      exact hz (List.finRange n)
  | u, _, _ + 1, WalkData.cons (w := w) hadj rest => by
      have ih := countDiscMoves_sum_eq_len rest
      have h1 := stepMoves_sum_eq_one hadj
      have hmap : (List.finRange n).map (countDiscMoves (WalkData.cons hadj rest)) =
          (List.finRange n).map (fun d => stepMoves u w d + countDiscMoves rest d) :=
        List.map_congr_left (fun d _ => countDiscMoves_cons hadj rest d)
      rw [hmap, sum_map_add, h1, ih, Nat.add_comm]

theorem walkData_split_first_move {p n : Nat} :
    ∀ {u v : State p n} {k : Nat} (W : WalkData (HanoiAdj (p := p) (n := n)) u v k) (d : Fin n),
      u d ≠ v d →
      ∃ (k₁ k₂ : Nat) (s₁ s₂ : State p n)
        (W₁ : WalkData (HanoiAdj (p := p) (n := n)) u s₁ k₁)
        (W₂ : WalkData (HanoiAdj (p := p) (n := n)) s₂ v k₂),
        k₁ + 1 + k₂ = k ∧ HanoiAdj s₁ s₂ ∧
        s₁ d ≠ s₂ d ∧ (∀ i, i ≠ d → s₁ i = s₂ i) ∧
        (∀ j : Fin n, j.val < d.val → s₁ j ≠ s₁ d ∧ s₁ j ≠ s₂ d) ∧
        s₁ d = u d ∧
        (∀ x : Fin n, countDiscMoves W x = countDiscMoves W₁ x + stepMoves s₁ s₂ x + countDiscMoves W₂ x)
  | _, _, 0, WalkData.nil _, _, hne => absurd rfl hne
  | u, v, k + 1, WalkData.cons (w := w) hadj rest, d, hne => by
      by_cases hud : u d = w d
      · obtain ⟨k₁, k₂, s₁, s₂, W₁, W₂, hlen, hs12, hsd, hsame, htop, hs1_eq, hcnt⟩ :=
          walkData_split_first_move rest d (hud ▸ hne)
        refine ⟨k₁ + 1, k₂, s₁, s₂, WalkData.cons hadj W₁, W₂, by omega, hs12, hsd, hsame, htop,
          hs1_eq.trans hud.symm, fun x => ?_⟩
        rw [countDiscMoves_cons, countDiscMoves_cons, hcnt x]; omega
      · have hadj_orig : HanoiAdj u w := hadj
        obtain ⟨d', hd'_ne, hd'_same, hd'_top⟩ := hadj_orig
        have hdd' : d = d' := by
          apply Classical.byContradiction
          intro hc; exact hud (hd'_same d hc)
        subst hdd'
        refine ⟨0, k, u, w, WalkData.nil u, rest, by omega, hadj,
          hd'_ne, hd'_same, hd'_top, rfl, fun x => ?_⟩
        rw [countDiscMoves_cons, countDiscMoves_nil]; omega

theorem walkData_split_last_move {p n : Nat} :
    ∀ {u v : State p n} {k : Nat} (W : WalkData (HanoiAdj (p := p) (n := n)) u v k) (d : Fin n),
      1 ≤ countDiscMoves W d →
      ∃ (k₁ k₂ : Nat) (s₁ s₂ : State p n)
        (W₁ : WalkData (HanoiAdj (p := p) (n := n)) u s₁ k₁)
        (W₂ : WalkData (HanoiAdj (p := p) (n := n)) s₂ v k₂),
        k₁ + 1 + k₂ = k ∧ HanoiAdj s₁ s₂ ∧
        s₁ d ≠ s₂ d ∧ (∀ i, i ≠ d → s₁ i = s₂ i) ∧
        (∀ j : Fin n, j.val < d.val → s₁ j ≠ s₁ d ∧ s₁ j ≠ s₂ d) ∧
        s₂ d = v d ∧ countDiscMoves W₂ d = 0 ∧
        (∀ x : Fin n, countDiscMoves W x = countDiscMoves W₁ x + stepMoves s₁ s₂ x + countDiscMoves W₂ x)
  | _, _, 0, WalkData.nil _, _, hc => by simp [countDiscMoves] at hc
  | u, v, k + 1, WalkData.cons (w := w) hadj rest, d, hc => by
      by_cases hrz : countDiscMoves rest d = 0
      · have hwv : w d = v d := countDiscMoves_zero_eq rest d hrz
        have hud : u d ≠ w d := by
          rw [countDiscMoves_cons, hrz, Nat.add_zero] at hc
          intro e; simp [stepMoves, e] at hc
        have hadj_orig : HanoiAdj u w := hadj
        obtain ⟨d', hd'_ne, hd'_same, hd'_top⟩ := hadj_orig
        have hdd' : d = d' := by
          apply Classical.byContradiction
          intro hnc; exact hud (hd'_same d hnc)
        subst hdd'
        refine ⟨0, k, u, w, WalkData.nil u, rest, by omega, hadj,
          hd'_ne, hd'_same, hd'_top, hwv, hrz, fun x => ?_⟩
        rw [countDiscMoves_cons, countDiscMoves_nil]; omega
      · obtain ⟨k₁, k₂, s₁, s₂, W₁, W₂, hlen, hs12, hsd, hsame, htop, hs2_eq, hz2, hcnt⟩ :=
          walkData_split_last_move rest d (by omega)
        refine ⟨k₁ + 1, k₂, s₁, s₂, WalkData.cons hadj W₁, W₂, by omega, hs12, hsd, hsame, htop,
          hs2_eq, hz2, fun x => ?_⟩
        rw [countDiscMoves_cons, countDiscMoves_cons, hcnt x]; omega

theorem exists_list_max_fin {n : Nat} : ∀ (S : List (Fin n)), S ≠ [] →
    ∃ dmax ∈ S, ∀ d ∈ S, d.val ≤ dmax.val
  | [], hne => absurd rfl hne
  | [x], _ => ⟨x, List.mem_cons_self .., fun d hd => by
      cases List.mem_cons.mp hd with | inl h => subst h; exact Nat.le_refl _ | inr h => cases h⟩
  | x :: y :: xs, _ => by
      obtain ⟨m, hm_in, hm_max⟩ := exists_list_max_fin (y :: xs) (by intro h; cases h)
      by_cases hxm : m.val ≤ x.val
      · refine ⟨x, List.mem_cons_self .., fun d hd => ?_⟩
        cases List.mem_cons.mp hd with
        | inl h => subst h; exact Nat.le_refl _
        | inr h => exact Nat.le_trans (hm_max d h) hxm
      · refine ⟨m, List.mem_cons_of_mem _ hm_in, fun d hd => ?_⟩
        cases List.mem_cons.mp hd with
        | inl h => subst h; omega
        | inr h => exact hm_max d h

theorem sum_map_le_of_le {α : Type} (l : List α) (f g : α → Nat) (h : ∀ x ∈ l, f x ≤ g x) :
    (l.map f).sum ≤ (l.map g).sum := by
  induction l with
  | nil => simp
  | cons x xs ih =>
      simp only [List.map_cons, List.sum_cons]
      exact Nat.add_le_add (h x (List.mem_cons_self ..)) (ih (fun y hy => h y (List.mem_cons_of_mem _ hy)))

theorem sum_map_const_eq_mul {α : Type} (l : List α) (c : Nat) :
    (l.map (fun _ => c)).sum = l.length * c := by
  induction l with
  | nil => simp
  | cons _ _ ih => simp [List.map_cons, List.sum_cons, ih, Nat.succ_mul]; omega

theorem sum_map_erase_add {α : Type} [DecidableEq α] (f : α → Nat) :
    ∀ (l : List α) (x : α), x ∈ l →
      (l.map f).sum = f x + ((l.erase x).map f).sum
  | [], _, hx => by cases hx
  | a :: as, x, hx => by
      by_cases hax : a = x
      · subst hax; simp [List.erase_cons_head]
      · have hx_as : x ∈ as := by
          cases List.mem_cons.mp hx with | inl h => exact absurd h.symm hax | inr h => exact h
        have hbeq : (a == x) = false := beq_false_of_ne hax
        have ih := sum_map_erase_add f as x hx_as
        simp only [List.erase_cons, hbeq, Bool.false_eq_true, ite_false,
          List.map_cons, List.sum_cons]
        omega

/-- Key peg-stack lower bound: any subset `S` of discs starting on peg `a` and stacked onto
    peg `x ≠ a` at the end of `W` must collectively make at least `2 * S.length - 1` moves. -/
theorem hanoi_peg_stack_moves_lower {p n : Nat} (a x : Fin p) (hxa : x ≠ a)
    {u : State p n} {k : Nat} (W : WalkData (HanoiAdj (p := p) (n := n)) (extState a) u k)
    (S : List (Fin n)) (hS_nd : S.Nodup) (hS_eq : ∀ d ∈ S, u d = x) :
    2 * S.length ≤ (S.map (countDiscMoves W)).sum + 1 := by
  by_cases hS_nil : S = []
  · subst hS_nil; simp
  · obtain ⟨dmax, hdm_in, hdm_max⟩ := exists_list_max_fin S hS_nil
    have hdm_moves : 1 ≤ countDiscMoves W dmax := by
      by_cases hz : countDiscMoves W dmax = 0
      · have heq := countDiscMoves_zero_eq W dmax hz
        exact absurd ((hS_eq dmax hdm_in).symm.trans heq.symm) hxa
      · omega
    obtain ⟨k₁, k₂, s₁, s₂, W₁, W₂, _, _, _, hsame, htop, hs2_eq, _, hcnt⟩ :=
      walkData_split_last_move W dmax hdm_moves
    have hs2_x : s₂ dmax = x := hs2_eq.trans (hS_eq dmax hdm_in)
    have hpre_ne : ∀ d ∈ S.erase dmax, 1 ≤ countDiscMoves W₁ d := by
      intro d hd
      have hd_in : d ∈ S := List.mem_of_mem_erase hd
      have hd_ne : d ≠ dmax := fun e => not_mem_erase_self_of_nodup hS_nd (e ▸ hd)
      have hd_lt : d.val < dmax.val := by
        have := hdm_max d hd_in
        have hval_ne : d.val ≠ dmax.val := fun e => hd_ne (Fin.ext e)
        omega
      by_cases hs1a : s₁ dmax = a
      · have hs1d_ne : s₁ d ≠ a := by rw [← hs1a]; exact (htop d hd_lt).1
        by_cases hz : countDiscMoves W₁ d = 0
        · exact absurd (countDiscMoves_zero_eq W₁ d hz) hs1d_ne.symm
        · omega
      · obtain ⟨_, _, p₁, _, P₁, _, _, _, _, _, htop_p, hp1_eq, hcnt_p⟩ :=
          walkData_split_first_move W₁ dmax (fun e => hs1a e.symm)
        have hp1d_ne : p₁ d ≠ a := by
          have := (htop_p d hd_lt).1
          rwa [hp1_eq] at this
        have h1_p : 1 ≤ countDiscMoves P₁ d := by
          by_cases hz : countDiscMoves P₁ d = 0
          · exact absurd (countDiscMoves_zero_eq P₁ d hz) hp1d_ne.symm
          · omega
        rw [hcnt_p d]; omega
    have hpost_ne : ∀ d ∈ S.erase dmax, 1 ≤ countDiscMoves W₂ d := by
      intro d hd
      have hd_in : d ∈ S := List.mem_of_mem_erase hd
      have hd_ne : d ≠ dmax := fun e => not_mem_erase_self_of_nodup hS_nd (e ▸ hd)
      have hd_lt : d.val < dmax.val := by
        have := hdm_max d hd_in
        have hval_ne : d.val ≠ dmax.val := fun e => hd_ne (Fin.ext e)
        omega
      have hs2d_eq : s₁ d = s₂ d := hsame d hd_ne
      have hs2d_ne : s₂ d ≠ x := by rw [← hs2d_eq, ← hs2_x]; exact (htop d hd_lt).2
      by_cases hz : countDiscMoves W₂ d = 0
      · exact absurd ((countDiscMoves_zero_eq W₂ d hz).trans (hS_eq d hd_in)) hs2d_ne
      · omega
    have hboth : ∀ d ∈ S.erase dmax, 2 ≤ countDiscMoves W d := fun d hd => by
      have := hcnt d
      have h1 := hpre_ne d hd
      have h2 := hpost_ne d hd
      omega
    have hsum_er := sum_map_erase_add (countDiscMoves W) S dmax hdm_in
    have hsum_ge := sum_map_le_of_le (S.erase dmax) (fun _ => 2) (countDiscMoves W) hboth
    rw [sum_map_const_eq_mul] at hsum_ge
    have hlen_er := erase_length_of_mem hdm_in
    omega

theorem nodup_filter_fin {α : Type} (p : α → Bool) : ∀ l : List α, l.Nodup → (l.filter p).Nodup
  | [], _ => by simp
  | x :: xs, hnd => by
      have hnd' := List.nodup_cons.mp hnd
      have ih := nodup_filter_fin p xs hnd'.2
      by_cases hx : p x = true
      · have hf : (x :: xs).filter p = x :: xs.filter p := by rw [List.filter_cons]; simp [hx]
        rw [hf]
        exact List.nodup_cons.mpr ⟨fun hmem => hnd'.1 (List.mem_filter.mp hmem).1, ih⟩
      · have hfx : p x = false := Bool.eq_false_iff.mpr hx
        have hf : (x :: xs).filter p = xs.filter p := by rw [List.filter_cons]; simp [hfx]
        rw [hf]; exact ih

theorem sum_map_filter_pegs {p n : Nat} (f : Fin n → Nat)
    (pegs : List (Fin p)) (ds : List (Fin n)) (u : Fin n → Fin p)
    (hnd : pegs.Nodup) (hcov : ∀ d ∈ ds, u d ∈ pegs)
    (hstack : ∀ x ∈ pegs, 2 * (ds.filter (fun d => decide (u d = x))).length ≤
      ((ds.filter (fun d => decide (u d = x))).map f).sum + 1) :
    2 * ds.length ≤ (ds.map f).sum + pegs.length := by
  have filter_cons_true : ∀ (l : List (Fin n)) (a : Fin n) (y : Fin p), u a = y →
      (a :: l).filter (fun d => decide (u d = y)) = a :: l.filter (fun d => decide (u d = y)) := by
    intro l a y h
    rw [List.filter_cons]; simp [h]
  have filter_cons_false : ∀ (l : List (Fin n)) (a : Fin n) (y : Fin p), u a ≠ y →
      (a :: l).filter (fun d => decide (u d = y)) = l.filter (fun d => decide (u d = y)) := by
    intro l a y h
    rw [List.filter_cons]; simp [h]
  have hsum_all : (ds.map f).sum = (pegs.map (fun x => ((ds.filter (fun d => decide (u d = x))).map f).sum)).sum := by
    clear hstack
    induction ds with
    | nil =>
        simp only [List.map_nil, List.sum_nil, List.filter_nil]
        clear hnd hcov
        induction pegs with
        | nil => rfl
        | cons _ ys ih =>
            simp only [List.map_cons, List.sum_cons]
            exact (Nat.zero_add _).symm.trans (congrArg (0 + ·) ih)
    | cons a as ih =>
        have hcov_as : ∀ d ∈ as, u d ∈ pegs := fun d hd => hcov d (List.mem_cons_of_mem _ hd)
        have iha := ih hcov_as
        have ha_in : u a ∈ pegs := hcov a (List.mem_cons_self ..)
        have hstep_sum : ∀ ps : List (Fin p), ps.Nodup → u a ∈ ps →
            (ps.map (fun x => (((a :: as).filter (fun d => decide (u d = x))).map f).sum)).sum =
            f a + (ps.map (fun x => ((as.filter (fun d => decide (u d = x))).map f).sum)).sum := by
          intro ps hps hu_ps
          induction ps with
          | nil => cases hu_ps
          | cons y ys ihy =>
              have hps' := List.nodup_cons.mp hps
              by_cases hya : u a = y
              · have hnot : u a ∉ ys := hya ▸ hps'.1
                have hsame_ys : ys.map (fun x => (((a :: as).filter (fun d => decide (u d = x))).map f).sum) =
                    ys.map (fun x => ((as.filter (fun d => decide (u d = x))).map f).sum) := by
                  apply List.map_congr_left
                  intro x hx
                  have hne : u a ≠ x := fun e => hnot (e ▸ hx)
                  rw [filter_cons_false as a x hne]
                simp only [List.map_cons, List.sum_cons]
                rw [filter_cons_true as a y hya, List.map_cons, List.sum_cons, hsame_ys]
                omega
              · have hu_ys : u a ∈ ys := by
                  cases List.mem_cons.mp hu_ps with | inl h => exact absurd h hya | inr h => exact h
                have ihy' := ihy hps'.2 hu_ys
                simp only [List.map_cons, List.sum_cons]
                rw [filter_cons_false as a y hya, ihy']
                omega
        rw [List.map_cons, List.sum_cons, hstep_sum pegs hnd ha_in, iha]
  have hsum_len : ds.length = (pegs.map (fun x => (ds.filter (fun d => decide (u d = x))).length)).sum := by
    clear hstack hsum_all
    induction ds with
    | nil =>
        simp only [List.length_nil, List.filter_nil]
        clear hnd hcov
        induction pegs with
        | nil => rfl
        | cons _ ys ih =>
            simp only [List.map_cons, List.sum_cons]
            exact (Nat.zero_add _).symm.trans (congrArg (0 + ·) ih)
    | cons a as ih =>
        have ha_in := hcov a (List.mem_cons_self ..)
        have hcov_as : ∀ d ∈ as, u d ∈ pegs := fun d hd => hcov d (List.mem_cons_of_mem _ hd)
        have iha := ih hcov_as
        have hstep_len : ∀ ps : List (Fin p), ps.Nodup → u a ∈ ps →
            (ps.map (fun x => ((a :: as).filter (fun d => decide (u d = x))).length)).sum =
            1 + (ps.map (fun x => (as.filter (fun d => decide (u d = x))).length)).sum := by
          intro ps hps hu_ps
          induction ps with
          | nil => cases hu_ps
          | cons y ys ihy =>
              have hps' := List.nodup_cons.mp hps
              by_cases hya : u a = y
              · have hnot : u a ∉ ys := hya ▸ hps'.1
                have hsame_ys : ys.map (fun x => ((a :: as).filter (fun d => decide (u d = x))).length) =
                    ys.map (fun x => (as.filter (fun d => decide (u d = x))).length) := by
                  apply List.map_congr_left
                  intro x hx
                  have hne : u a ≠ x := fun e => hnot (e ▸ hx)
                  rw [filter_cons_false as a x hne]
                simp only [List.map_cons, List.sum_cons]
                rw [filter_cons_true as a y hya, List.length_cons, hsame_ys]
                omega
              · have hu_ys : u a ∈ ys := by
                  cases List.mem_cons.mp hu_ps with | inl h => exact absurd h hya | inr h => exact h
                have ihy' := ihy hps'.2 hu_ys
                simp only [List.map_cons, List.sum_cons]
                rw [filter_cons_false as a y hya, ihy']
                omega
        rw [List.length_cons, hstep_len pegs hnd ha_in, iha]; omega
  have hpegs_bound : (pegs.map (fun x => 2 * (ds.filter (fun d => decide (u d = x))).length)).sum ≤
      (pegs.map (fun x => ((ds.filter (fun d => decide (u d = x))).map f).sum + 1)).sum :=
    sum_map_le_of_le pegs _ _ hstack
  have h2_mul : (pegs.map (fun x => 2 * (ds.filter (fun d => decide (u d = x))).length)).sum =
      2 * (pegs.map (fun x => (ds.filter (fun d => decide (u d = x))).length)).sum := by
    clear hstack hsum_all hsum_len hpegs_bound hnd hcov
    induction pegs with
    | nil => rfl
    | cons x xs ih =>
        simp only [List.map_cons, List.sum_cons] at *
        rw [ih]; omega
  have hplus1 : (pegs.map (fun x => ((ds.filter (fun d => decide (u d = x))).map f).sum + 1)).sum =
      (pegs.map (fun x => ((ds.filter (fun d => decide (u d = x))).map f).sum)).sum + pegs.length := by
    clear hstack hsum_all hsum_len hpegs_bound h2_mul hnd hcov
    induction pegs with
    | nil => rfl
    | cons x xs ih =>
        simp only [List.map_cons, List.sum_cons, List.length_cons] at *
        rw [ih]; omega
  rw [h2_mul, ← hsum_len] at hpegs_bound
  rw [hplus1, ← hsum_all] at hpegs_bound
  omega

/-- Universal lower bound on `extState a → extState b` walks in `H_p^n` for `p ≤ n`:
    any legal walk has length at least `4 * n - 2 * p + 1`. -/
theorem hanoi_ext_dist_lower_ge_p {p n k : Nat} (hp : 3 ≤ p) (hpn : p ≤ n) (a b : Fin p) (hab : a ≠ b)
    (hw : Walk (HanoiAdj (p := p) (n := n)) (extState a) (extState b) k) :
    4 * n - 2 * p + 1 ≤ k := by
  obtain ⟨W⟩ := hw.toNonempty
  have hn_pos : 1 ≤ n := by omega
  let dtop : Fin n := ⟨n - 1, by omega⟩
  have htop_diff : extState (n := n) a dtop ≠ extState (n := n) b dtop := hab
  have htop_cnt : 1 ≤ countDiscMoves W dtop := by
    by_cases hz : countDiscMoves W dtop = 0
    · exact absurd (countDiscMoves_zero_eq W dtop hz) htop_diff
    · omega
  obtain ⟨kpre, k2, u_last, v_last, Wpre, W2, hk_last, _, hne_last, hsame_last, htop_last, hvlast_eq, hz2, hcnt_all⟩ :=
    walkData_split_last_move W dtop htop_cnt
  let ds : List (Fin n) := (List.finRange n).erase dtop
  have hds_nd : ds.Nodup := nodup_erase_of_nodup (List.nodup_finRange n)
  have hds_len : ds.length = n - 1 := by
    have := erase_length_of_mem (List.mem_finRange dtop)
    simp only [List.length_finRange] at this
    dsimp [ds]; omega
  have hds_lt : ∀ d ∈ ds, d.val < dtop.val := fun d hd => by
    have hne : d ≠ dtop := fun e => not_mem_erase_self_of_nodup (List.nodup_finRange n) (e ▸ hd)
    have hlt := d.isLt
    have hvn : d.val ≠ dtop.val := fun e => hne (Fin.ext e)
    dsimp [dtop] at *; omega
  have hpre_bound : 2 * (n - 1) ≤ (ds.map (countDiscMoves Wpre)).sum + (p - 2) := by
    by_cases hula : u_last dtop = a
    · let c1 := v_last dtop
      have hc1a : c1 ≠ a := by rw [← hula]; exact hne_last.symm
      let pegs1 := ((List.finRange p).erase a).erase c1
      have hpegs1_nd : pegs1.Nodup := nodup_erase_of_nodup (nodup_erase_of_nodup (List.nodup_finRange p))
      have ha_er : c1 ∈ (List.finRange p).erase a := mem_erase_of_ne (List.mem_finRange c1) hc1a
      have hpegs1_len : pegs1.length = p - 2 := by
        have h1 := erase_length_of_mem (List.mem_finRange a)
        have h2 := erase_length_of_mem ha_er
        simp only [List.length_finRange] at h1
        dsimp [pegs1]; omega
      have hcov1 : ∀ d ∈ ds, u_last d ∈ pegs1 := fun d hd => by
        have htp := htop_last d (hds_lt d hd)
        have hnea : u_last d ≠ a := by rw [← hula]; exact htp.1
        have hnec1 : u_last d ≠ c1 := htp.2
        exact mem_erase_of_ne (mem_erase_of_ne (List.mem_finRange _) hnea) hnec1
      have hstack1 : ∀ x ∈ pegs1,
          2 * (ds.filter (fun d => decide (u_last d = x))).length ≤
          ((ds.filter (fun d => decide (u_last d = x))).map (countDiscMoves Wpre)).sum + 1 := by
        intro x hx
        have hx_a : x ≠ a := fun e => not_mem_erase_self_of_nodup (List.nodup_finRange p)
          (e ▸ List.mem_of_mem_erase hx)
        have hflt_nd := nodup_filter_fin (fun d => decide (u_last d = x)) ds hds_nd
        exact hanoi_peg_stack_moves_lower a x hx_a Wpre _ hflt_nd
          (fun d hd => of_decide_eq_true (List.mem_filter.mp hd).2)
      have hsum1 := sum_map_filter_pegs (countDiscMoves Wpre) pegs1 ds u_last hpegs1_nd hcov1 hstack1
      change 2 * ds.length ≤ (ds.map (countDiscMoves Wpre)).sum + pegs1.length at hsum1
      rw [hds_len, hpegs1_len] at hsum1; exact hsum1
    · obtain ⟨_, _, s1, s2, W1, _, _, _, hne1, _, htop1, hs1_eq, hcnt1⟩ :=
        walkData_split_first_move Wpre dtop (fun e => hula e.symm)
      let c1 := s2 dtop
      have hs1a : s1 dtop = a := hs1_eq
      have hc1a : c1 ≠ a := by rw [← hs1a]; exact hne1.symm
      let pegs1 := ((List.finRange p).erase a).erase c1
      have hpegs1_nd : pegs1.Nodup := nodup_erase_of_nodup (nodup_erase_of_nodup (List.nodup_finRange p))
      have ha_er : c1 ∈ (List.finRange p).erase a := mem_erase_of_ne (List.mem_finRange c1) hc1a
      have hpegs1_len : pegs1.length = p - 2 := by
        have h1 := erase_length_of_mem (List.mem_finRange a)
        have h2 := erase_length_of_mem ha_er
        simp only [List.length_finRange] at h1
        dsimp [pegs1]; omega
      have hcov1 : ∀ d ∈ ds, s1 d ∈ pegs1 := fun d hd => by
        have htp := htop1 d (hds_lt d hd)
        have hnea : s1 d ≠ a := by rw [← hs1a]; exact htp.1
        have hnec1 : s1 d ≠ c1 := htp.2
        exact mem_erase_of_ne (mem_erase_of_ne (List.mem_finRange _) hnea) hnec1
      have hstack1 : ∀ x ∈ pegs1,
          2 * (ds.filter (fun d => decide (s1 d = x))).length ≤
          ((ds.filter (fun d => decide (s1 d = x))).map (countDiscMoves W1)).sum + 1 := by
        intro x hx
        have hx_a : x ≠ a := fun e => not_mem_erase_self_of_nodup (List.nodup_finRange p)
          (e ▸ List.mem_of_mem_erase hx)
        have hflt_nd := nodup_filter_fin (fun d => decide (s1 d = x)) ds hds_nd
        exact hanoi_peg_stack_moves_lower a x hx_a W1 _ hflt_nd
          (fun d hd => of_decide_eq_true (List.mem_filter.mp hd).2)
      have hsum1 := sum_map_filter_pegs (countDiscMoves W1) pegs1 ds s1 hpegs1_nd hcov1 hstack1
      have hle_pre : (ds.map (countDiscMoves W1)).sum ≤ (ds.map (countDiscMoves Wpre)).sum :=
        sum_map_le_of_le ds _ _ (fun x _ => by rw [hcnt1 x]; omega)
      change 2 * ds.length ≤ (ds.map (countDiscMoves W1)).sum + pegs1.length at hsum1
      rw [hds_len, hpegs1_len] at hsum1
      omega
  have hpost_bound : 2 * (n - 1) ≤ (ds.map (countDiscMoves W2)).sum + (p - 2) := by
    let c2 := u_last dtop
    have hvlb : v_last dtop = b := hvlast_eq
    have hc2b : c2 ≠ b := by rw [← hvlb]; exact hne_last
    let pegs2 := ((List.finRange p).erase b).erase c2
    have hpegs2_nd : pegs2.Nodup := nodup_erase_of_nodup (nodup_erase_of_nodup (List.nodup_finRange p))
    have hb_er : c2 ∈ (List.finRange p).erase b := mem_erase_of_ne (List.mem_finRange c2) hc2b
    have hpegs2_len : pegs2.length = p - 2 := by
      have h1 := erase_length_of_mem (List.mem_finRange b)
      have h2 := erase_length_of_mem hb_er
      simp only [List.length_finRange] at h1
      dsimp [pegs2]; omega
    have hsame_v : ∀ d ∈ ds, u_last d = v_last d := fun d hd => by
      have hne : d ≠ dtop := fun e => not_mem_erase_self_of_nodup (List.nodup_finRange n) (e ▸ hd)
      exact hsame_last d hne
    have hcov2 : ∀ d ∈ ds, v_last d ∈ pegs2 := fun d hd => by
      have htp := htop_last d (hds_lt d hd)
      have hnec2 : v_last d ≠ c2 := by rw [← hsame_v d hd]; exact htp.1
      have hneb : v_last d ≠ b := by rw [← hsame_v d hd, ← hvlb]; exact htp.2
      exact mem_erase_of_ne (mem_erase_of_ne (List.mem_finRange _) hneb) hnec2
    let W2s := WalkData.symm hanoiAdj_symm W2
    have hstack2 : ∀ x ∈ pegs2,
        2 * (ds.filter (fun d => decide (v_last d = x))).length ≤
        ((ds.filter (fun d => decide (v_last d = x))).map (countDiscMoves W2s)).sum + 1 := by
      intro x hx
      have hx_b : x ≠ b := fun e => not_mem_erase_self_of_nodup (List.nodup_finRange p)
        (e ▸ List.mem_of_mem_erase hx)
      have hflt_nd := nodup_filter_fin (fun d => decide (v_last d = x)) ds hds_nd
      exact hanoi_peg_stack_moves_lower b x hx_b W2s _ hflt_nd
        (fun d hd => of_decide_eq_true (List.mem_filter.mp hd).2)
    have hsum2 := sum_map_filter_pegs (countDiscMoves W2s) pegs2 ds v_last hpegs2_nd hcov2 hstack2
    have hmap_symm : ds.map (countDiscMoves W2s) = ds.map (countDiscMoves W2) :=
      List.map_congr_left (fun x _ => countDiscMoves_symm W2 x)
    change 2 * ds.length ≤ (ds.map (countDiscMoves W2s)).sum + pegs2.length at hsum2
    rw [hmap_symm, hds_len, hpegs2_len] at hsum2
    exact hsum2
  have hsum_split : (ds.map (countDiscMoves W)).sum =
      (ds.map (countDiscMoves Wpre)).sum + (ds.map (countDiscMoves W2)).sum := by
    have hleft : ds.map (countDiscMoves W) =
        ds.map (fun x => countDiscMoves Wpre x + stepMoves u_last v_last x + countDiscMoves W2 x) :=
      List.map_congr_left (fun x _ => hcnt_all x)
    have hstep0 : ∀ x ∈ ds, stepMoves u_last v_last x = 0 := fun x hx => by
      have hne : x ≠ dtop := fun e => not_mem_erase_self_of_nodup (List.nodup_finRange n) (e ▸ hx)
      simp [stepMoves, hsame_last x hne]
    rw [hleft]
    have hdrop0 : ds.map (fun x => countDiscMoves Wpre x + stepMoves u_last v_last x + countDiscMoves W2 x) =
        ds.map (fun x => countDiscMoves Wpre x + countDiscMoves W2 x) :=
      List.map_congr_left (fun x hx => by rw [hstep0 x hx]; omega)
    rw [hdrop0, sum_map_add]
  have hlen_er := sum_map_erase_add (countDiscMoves W) (List.finRange n) dtop (List.mem_finRange dtop)
  change ((List.finRange n).map (countDiscMoves W)).sum = countDiscMoves W dtop + (ds.map (countDiscMoves W)).sum at hlen_er
  rw [countDiscMoves_sum_eq_len W] at hlen_er
  omega

/-- Exact extreme-state shortest-path distance in `H_p^n` for ALL `3 ≤ p` and `p ≤ n ≤ p*(p-1)/2`:
    `d(extState a, extState b) = 4 * n - 2 * p + 1 = frameStewart p n`. -/
theorem hanoi_ext_dist_exact_quadratic {p n : Nat} (hp : 3 ≤ p) (hn1 : p ≤ n)
    (hn2 : n ≤ p * (p - 1) / 2) (a b : Fin p) (hab : a ≠ b) :
    HasDist (HanoiAdj (p := p) (n := n)) (extState a) (extState b) (4 * n - 2 * p + 1) := by
  have hup := hanoi_frame_stewart_upper (n := n) hp a b hab
  have hlow_fs := hanoi_ext_dist_lower_ge_p hp hn1 a b hab hup
  have hfs_le := frameStewart_le_quadratic hp hn1 hn2
  have hfs_eq : frameStewart p n = 4 * n - 2 * p + 1 := by omega
  rw [hfs_eq] at hup
  exact ⟨hup, fun k hk => hanoi_ext_dist_lower_ge_p hp hn1 a b hab hk⟩

/-- Complete Frame–Stewart optimality up to the triangular boundary `1 ≤ n ≤ p*(p-1)/2`:
    for all `p ≥ 3` and `1 ≤ n ≤ p*(p-1)/2`, `d_{H_p^n}(extState a, extState b) = frameStewart p n`. -/
theorem hanoi_frame_stewart_optimal_le_choose2 {p n : Nat} (hp : 3 ≤ p) (hn1 : 1 ≤ n)
    (hn2 : n ≤ p * (p - 1) / 2) (a b : Fin p) (hab : a ≠ b) :
    HasDist (HanoiAdj (p := p) (n := n)) (extState a) (extState b) (frameStewart p n) := by
  by_cases hlt : n < p
  · have hd := hanoi_ext_dist_exact_lt_p hn1 hlt a b hab
    have hup := hanoi_frame_stewart_upper (n := n) hp a b hab
    have hlow := hd.2 (frameStewart p n) hup
    have hfs_le : frameStewart p n ≤ 2 * n - 1 := by
      dsimp [frameStewart]
      exact fsRow_linear_lt_p (p - 3) n (by omega)
    have heq : frameStewart p n = 2 * n - 1 := by omega
    rwa [heq]
  · have hge : p ≤ n := by omega
    have hd := hanoi_ext_dist_exact_quadratic hp hge hn2 a b hab
    have hup := hanoi_frame_stewart_upper (n := n) hp a b hab
    have hlow := hd.2 (frameStewart p n) hup
    have hfs_le := frameStewart_le_quadratic hp hge hn2
    have heq : frameStewart p n = 4 * n - 2 * p + 1 := by omega
    rwa [heq]

/-! ## Section 1.16: Exact Distances, Diameter, and Metric Dimension of `H_p^2` (`p ≥ 3`) -/

/-- Exact closed-form shortest-path distance in `H_p^2` for `p ≥ 3`. -/
def hanoi2Dist (p : Nat) (u v : State p 2) : Nat :=
  let d0 : Fin 2 := ⟨0, by decide⟩
  let d1 : Fin 2 := ⟨1, by decide⟩
  if u d0 = v d0 ∧ u d1 = v d1 then 0
  else if (u d1 = v d1 ∧ u d0 ≠ v d0) ∨ (u d0 = v d0 ∧ u d1 ≠ v d1 ∧ u d0 ≠ u d1 ∧ v d0 ≠ v d1) then 1
  else if (u d0 ≠ u d1 ∧ u d0 ≠ v d1) ∨ (v d0 ≠ u d1 ∧ v d0 ≠ v d1) then 2
  else 3

theorem state2_ext_eq {p : Nat} {u v : State p 2}
    (h0 : u ⟨0, by decide⟩ = v ⟨0, by decide⟩) (h1 : u ⟨1, by decide⟩ = v ⟨1, by decide⟩) : u = v := by
  funext i
  by_cases h : i.val = 0
  · have : i = ⟨0, by decide⟩ := Fin.ext h; rwa [this]
  · have hi := i.isLt
    have : i = ⟨1, by decide⟩ := Fin.ext (by dsimp; omega)
    rwa [this]

theorem hanoiAdj2_iff {p : Nat} (u v : State p 2) :
    HanoiAdj u v ↔
      ((u ⟨1, by decide⟩ = v ⟨1, by decide⟩ ∧ u ⟨0, by decide⟩ ≠ v ⟨0, by decide⟩) ∨
       (u ⟨0, by decide⟩ = v ⟨0, by decide⟩ ∧ u ⟨1, by decide⟩ ≠ v ⟨1, by decide⟩ ∧
        u ⟨0, by decide⟩ ≠ u ⟨1, by decide⟩ ∧ v ⟨0, by decide⟩ ≠ v ⟨1, by decide⟩)) := by
  constructor
  · rintro ⟨d, hd_ne, hd_same, hd_top⟩
    by_cases h0 : d.val = 0
    · have hd0 : d = ⟨0, by decide⟩ := Fin.ext h0
      subst hd0
      left
      exact ⟨hd_same ⟨1, by decide⟩ (by decide), hd_ne⟩
    · have hd_lt := d.isLt
      have hd1 : d = ⟨1, by decide⟩ := Fin.ext (by dsimp; omega)
      subst hd1
      right
      have h0eq := hd_same ⟨0, by decide⟩ (by decide)
      have htop := hd_top ⟨0, by decide⟩ (by decide)
      exact ⟨h0eq, hd_ne, htop.1, fun e => htop.2 (h0eq.trans e)⟩
  · rintro (⟨h1, h0⟩ | ⟨h0, h1, ha, hb⟩)
    · refine ⟨⟨0, by decide⟩, h0, ?_, fun j hj => absurd hj (Nat.not_lt_zero _)⟩
      intro i hi
      have hi_lt := i.isLt
      have hi_nz : i.val ≠ 0 := fun e => hi (Fin.ext e)
      have : i = ⟨1, by decide⟩ := Fin.ext (by dsimp; omega)
      rwa [this]
    · refine ⟨⟨1, by decide⟩, h1, ?_, ?_⟩
      · intro i hi
        have hi_lt := i.isLt
        have hi_n1 : i.val ≠ 1 := fun e => hi (Fin.ext e)
        have : i = ⟨0, by decide⟩ := Fin.ext (by dsimp; omega)
        rwa [this]
      · intro j hj
        have hj_lt : j.val < 1 := hj
        have : j = ⟨0, by decide⟩ := Fin.ext (by dsimp; omega)
        subst this
        exact ⟨ha, fun e => hb (h0.symm.trans e)⟩

theorem hanoi2Dist_eq_one {p : Nat} {u v : State p 2}
    (h0 : ¬ (u ⟨0, by decide⟩ = v ⟨0, by decide⟩ ∧ u ⟨1, by decide⟩ = v ⟨1, by decide⟩))
    (h1 : (u ⟨1, by decide⟩ = v ⟨1, by decide⟩ ∧ u ⟨0, by decide⟩ ≠ v ⟨0, by decide⟩) ∨
      (u ⟨0, by decide⟩ = v ⟨0, by decide⟩ ∧ u ⟨1, by decide⟩ ≠ v ⟨1, by decide⟩ ∧
       u ⟨0, by decide⟩ ≠ u ⟨1, by decide⟩ ∧ v ⟨0, by decide⟩ ≠ v ⟨1, by decide⟩)) :
    hanoi2Dist p u v = 1 := by
  dsimp only [hanoi2Dist]
  simp only [eq_false h0, ite_false, eq_true h1, ite_true]

theorem hanoi2Dist_eq_two {p : Nat} {u v : State p 2}
    (h0 : ¬ (u ⟨0, by decide⟩ = v ⟨0, by decide⟩ ∧ u ⟨1, by decide⟩ = v ⟨1, by decide⟩))
    (h1 : ¬ ((u ⟨1, by decide⟩ = v ⟨1, by decide⟩ ∧ u ⟨0, by decide⟩ ≠ v ⟨0, by decide⟩) ∨
      (u ⟨0, by decide⟩ = v ⟨0, by decide⟩ ∧ u ⟨1, by decide⟩ ≠ v ⟨1, by decide⟩ ∧
       u ⟨0, by decide⟩ ≠ u ⟨1, by decide⟩ ∧ v ⟨0, by decide⟩ ≠ v ⟨1, by decide⟩)))
    (h2 : (u ⟨0, by decide⟩ ≠ u ⟨1, by decide⟩ ∧ u ⟨0, by decide⟩ ≠ v ⟨1, by decide⟩) ∨
      (v ⟨0, by decide⟩ ≠ u ⟨1, by decide⟩ ∧ v ⟨0, by decide⟩ ≠ v ⟨1, by decide⟩)) :
    hanoi2Dist p u v = 2 := by
  dsimp only [hanoi2Dist]
  simp only [eq_false h0, ite_false, eq_false h1, ite_false, eq_true h2, ite_true]

theorem hanoi2Dist_eq_three {p : Nat} {u v : State p 2}
    (h0 : ¬ (u ⟨0, by decide⟩ = v ⟨0, by decide⟩ ∧ u ⟨1, by decide⟩ = v ⟨1, by decide⟩))
    (h1 : ¬ ((u ⟨1, by decide⟩ = v ⟨1, by decide⟩ ∧ u ⟨0, by decide⟩ ≠ v ⟨0, by decide⟩) ∨
      (u ⟨0, by decide⟩ = v ⟨0, by decide⟩ ∧ u ⟨1, by decide⟩ ≠ v ⟨1, by decide⟩ ∧
       u ⟨0, by decide⟩ ≠ u ⟨1, by decide⟩ ∧ v ⟨0, by decide⟩ ≠ v ⟨1, by decide⟩)))
    (h2 : ¬ ((u ⟨0, by decide⟩ ≠ u ⟨1, by decide⟩ ∧ u ⟨0, by decide⟩ ≠ v ⟨1, by decide⟩) ∨
      (v ⟨0, by decide⟩ ≠ u ⟨1, by decide⟩ ∧ v ⟨0, by decide⟩ ≠ v ⟨1, by decide⟩))) :
    hanoi2Dist p u v = 3 := by
  dsimp only [hanoi2Dist]
  simp only [eq_false h0, ite_false, eq_false h1, ite_false, eq_false h2, ite_false]

theorem setDisc02_eq {p : Nat} (u : State p 2) (c : Fin p) :
    setDisc u ⟨0, by decide⟩ c ⟨0, by decide⟩ = c ∧
    setDisc u ⟨0, by decide⟩ c ⟨1, by decide⟩ = u ⟨1, by decide⟩ :=
  ⟨setDisc_self u ⟨0, by decide⟩ c, setDisc_ne u (by decide) c⟩

theorem setDisc12_eq {p : Nat} (u : State p 2) (c : Fin p) :
    setDisc u ⟨1, by decide⟩ c ⟨0, by decide⟩ = u ⟨0, by decide⟩ ∧
    setDisc u ⟨1, by decide⟩ c ⟨1, by decide⟩ = c :=
  ⟨setDisc_ne u (by decide) c, setDisc_self u ⟨1, by decide⟩ c⟩

/-- Exact distance in `H_p^2` equals `hanoi2Dist p u v` for all `p ≥ 3`. -/
theorem hanoi_n2_dist_exact {p : Nat} (hp : 3 ≤ p) (u v : State p 2) :
    HasDist (HanoiAdj (p := p) (n := 2)) u v (hanoi2Dist p u v) := by
  let d0 : Fin 2 := ⟨0, by decide⟩
  let d1 : Fin 2 := ⟨1, by decide⟩
  have h1_iff := hanoiAdj2_iff u v
  by_cases h0 : u ⟨0, by decide⟩ = v ⟨0, by decide⟩ ∧ u ⟨1, by decide⟩ = v ⟨1, by decide⟩
  · have hu : u = v := state2_ext_eq h0.1 h0.2
    subst hu
    have hd : hanoi2Dist p u u = 0 := by simp [hanoi2Dist]
    rw [hd]; exact ⟨Walk.nil u, fun k _ => Nat.zero_le k⟩
  · by_cases h1 : (u ⟨1, by decide⟩ = v ⟨1, by decide⟩ ∧ u ⟨0, by decide⟩ ≠ v ⟨0, by decide⟩) ∨
        (u ⟨0, by decide⟩ = v ⟨0, by decide⟩ ∧ u ⟨1, by decide⟩ ≠ v ⟨1, by decide⟩ ∧
         u ⟨0, by decide⟩ ≠ u ⟨1, by decide⟩ ∧ v ⟨0, by decide⟩ ≠ v ⟨1, by decide⟩)
    · have hadj : HanoiAdj u v := h1_iff.mpr h1
      have hd : hanoi2Dist p u v = 1 := by
        dsimp only [hanoi2Dist]
        simp only [eq_false h0, ite_false, eq_true h1, ite_true]
      rw [hd]
      refine ⟨Walk.single hadj, fun k hk => ?_⟩
      cases hk with
      | nil => exact absurd (by simp) h0
      | cons _ _ => omega
    · have hne_uv : u ≠ v := fun e => h0 ⟨congrFun e d0, congrFun e d1⟩
      have hnad : ¬ HanoiAdj u v := fun h => h1 (h1_iff.mp h)
      have h1ne : u d1 ≠ v d1 := by
        intro e
        apply h1; left
        exact ⟨e, fun e0 => h0 ⟨e0, e⟩⟩
      by_cases h2 : (u ⟨0, by decide⟩ ≠ u ⟨1, by decide⟩ ∧ u ⟨0, by decide⟩ ≠ v ⟨1, by decide⟩) ∨
          (v ⟨0, by decide⟩ ≠ u ⟨1, by decide⟩ ∧ v ⟨0, by decide⟩ ≠ v ⟨1, by decide⟩)
      · have hd : hanoi2Dist p u v = 2 := by
          dsimp only [hanoi2Dist]
          simp only [eq_false h0, ite_false, eq_false h1, ite_false, eq_true h2, ite_true]
        rw [hd]
        have hw2 : Walk (HanoiAdj (p := p) (n := 2)) u v 2 := by
          have h1ne' : u ⟨1, by decide⟩ ≠ v ⟨1, by decide⟩ := h1ne
          rcases h2 with ⟨ha, hb⟩ | ⟨ha, hb⟩
          · let w := setDisc u ⟨1, by decide⟩ (v ⟨1, by decide⟩)
            have hw0 : w ⟨0, by decide⟩ = u ⟨0, by decide⟩ := (setDisc12_eq u _).1
            have hw1 : w ⟨1, by decide⟩ = v ⟨1, by decide⟩ := (setDisc12_eq u _).2
            have s1 : HanoiAdj u w := (hanoiAdj2_iff u w).mpr
              (Or.inr ⟨hw0.symm, hw1.symm ▸ h1ne', ha, hw1.symm ▸ hb⟩)
            have s2 : HanoiAdj w v := by
              by_cases hwv0 : w ⟨0, by decide⟩ = v ⟨0, by decide⟩
              · have huv0 : u ⟨0, by decide⟩ = v ⟨0, by decide⟩ := hw0.symm.trans hwv0
                exact absurd huv0 (fun e => h1 (Or.inr ⟨e, h1ne', ha, fun e0 => hb (e.trans e0)⟩))
              · exact (hanoiAdj2_iff w v).mpr (Or.inl ⟨hw1, hwv0⟩)
            exact Walk.trans (Walk.single s1) (Walk.single s2)
          · let w := setDisc v ⟨1, by decide⟩ (u ⟨1, by decide⟩)
            have hw0 : w ⟨0, by decide⟩ = v ⟨0, by decide⟩ := (setDisc12_eq v _).1
            have hw1 : w ⟨1, by decide⟩ = u ⟨1, by decide⟩ := (setDisc12_eq v _).2
            have s1 : HanoiAdj u w := by
              by_cases huw0 : u ⟨0, by decide⟩ = w ⟨0, by decide⟩
              · have huv0 : u ⟨0, by decide⟩ = v ⟨0, by decide⟩ := huw0.trans hw0
                exact absurd huv0 (fun e => h1 (Or.inr ⟨e, h1ne', fun e0 => ha (e.symm.trans e0), hb⟩))
              · exact (hanoiAdj2_iff u w).mpr (Or.inl ⟨hw1.symm, huw0⟩)
            have s2 : HanoiAdj w v := (hanoiAdj2_iff w v).mpr
              (Or.inr ⟨hw0, hw1.symm ▸ h1ne', hw1.symm ▸ ha, hb⟩)
            exact Walk.trans (Walk.single s1) (Walk.single s2)
        refine ⟨hw2, fun k hk => ?_⟩
        cases hk with
        | nil => exact absurd rfl hne_uv
        | cons hst hrest =>
            cases hrest with
            | nil => exact absurd hst hnad
            | cons _ _ => omega
      · have hd : hanoi2Dist p u v = 3 := by
          dsimp only [hanoi2Dist]
          simp only [eq_false h0, ite_false, eq_false h1, ite_false, eq_false h2, ite_false]
        rw [hd]
        obtain ⟨c, hc_not⟩ := exists_not_mem_of_length_lt [u d1, v d1] (by simp; omega)
        have hcu : c ≠ u d1 := fun e => hc_not (by simp [e])
        have hcv : c ≠ v d1 := fun e => hc_not (by simp [e])
        let w1 := setDisc u ⟨0, by decide⟩ c
        let w2 := setDisc w1 ⟨1, by decide⟩ (v ⟨1, by decide⟩)
        have hu_in : u d0 = u d1 ∨ u d0 = v d1 := by
          apply Classical.byContradiction
          intro hx; apply h2; left; exact ⟨fun e => hx (Or.inl e), fun e => hx (Or.inr e)⟩
        have hv_in : v d0 = u d1 ∨ v d0 = v d1 := by
          apply Classical.byContradiction
          intro hx; apply h2; right; exact ⟨fun e => hx (Or.inl e), fun e => hx (Or.inr e)⟩
        have huc : u d0 ≠ c := fun h => by
          rcases hu_in with e | e
          · exact hcu (h.symm.trans e)
          · exact hcv (h.symm.trans e)
        have hc_ne_v0 : c ≠ v d0 := fun h => by
          rcases hv_in with e | e
          · exact hcu (h.trans e)
          · exact hcv (h.trans e)
        have s1 : HanoiAdj u w1 :=
          (hanoiAdj2_iff u w1).mpr (Or.inl ⟨(setDisc02_eq u c).2.symm, huc⟩)
        have hw1_0 : w1 ⟨0, by decide⟩ = c := (setDisc02_eq u c).1
        have hw1_1 : w1 ⟨1, by decide⟩ = u ⟨1, by decide⟩ := (setDisc02_eq u c).2
        have hw2_0 : w2 ⟨0, by decide⟩ = c := (setDisc12_eq w1 (v d1)).1.trans hw1_0
        have hw2_1 : w2 ⟨1, by decide⟩ = v ⟨1, by decide⟩ := (setDisc12_eq w1 (v d1)).2
        have s2 : HanoiAdj w1 w2 :=
          (hanoiAdj2_iff w1 w2).mpr (Or.inr ⟨(setDisc12_eq w1 (v d1)).1.symm,
            hw1_1.symm ▸ hw2_1.symm ▸ h1ne, hw1_0.symm ▸ hw1_1.symm ▸ hcu, hw2_1.symm ▸ hcv⟩)
        have s3 : HanoiAdj w2 v :=
          (hanoiAdj2_iff w2 v).mpr (Or.inl ⟨hw2_1, hw2_0.symm ▸ hc_ne_v0⟩)
        have hw3 : Walk (HanoiAdj (p := p) (n := 2)) u v 3 :=
          Walk.trans (Walk.single s1) (Walk.trans (Walk.single s2) (Walk.single s3))
        refine ⟨hw3, fun k hk => ?_⟩
        cases hk with
        | nil => exact absurd rfl hne_uv
        | cons hs1 hrest =>
            cases hrest with
            | nil => exact absurd hs1 hnad
            | cons hs2 hnil =>
                cases hnil with
                | nil =>
                    have hstep1 := (hanoiAdj2_iff u _).mp hs1
                    have hstep2 := (hanoiAdj2_iff _ v).mp hs2
                    exfalso
                    rcases hstep1 with ⟨h1a, _⟩ | ⟨h0a, _, ha1, hb1⟩
                    · rcases hstep2 with ⟨h2a, _⟩ | ⟨h0b, _, ha2, hb2⟩
                      · exact h1ne (h1a.trans h2a)
                      · apply h2; right
                        rw [h1a]; exact ⟨h0b ▸ ha2, hb2⟩
                    · rcases hstep2 with ⟨h2a, _⟩ | ⟨h0b, _, _, hb2⟩
                      · apply h2; left; rw [← h2a]; exact ⟨ha1, h0a ▸ hb1⟩
                      · apply h1; right; exact ⟨h0a.trans h0b, h1ne, ha1, hb2⟩
                | cons _ _ => omega

/-- Exact diameter of `H_p^2` is `3` for all `p ≥ 3`. -/
theorem hanoi_n2_diameter_exact {p : Nat} (hp : 3 ≤ p) :
    (∀ u v : State p 2, ∃ d, HasDist (HanoiAdj (p := p) (n := 2)) u v d ∧ d ≤ 3) ∧
    (∃ u v : State p 2, HasDist (HanoiAdj (p := p) (n := 2)) u v 3) := by
  constructor
  · intro u v
    refine ⟨hanoi2Dist p u v, hanoi_n2_dist_exact hp u v, ?_⟩
    dsimp only [hanoi2Dist]
    split
    · omega
    · split
      · omega
      · split <;> omega
  · let a0 : Fin p := ⟨0, by omega⟩
    let a1 : Fin p := ⟨1, by omega⟩
    refine ⟨extState a0, extState a1, ?_⟩
    have hd := hanoi_n2_dist_exact hp (extState (n := 2) a0) (extState (n := 2) a1)
    have h01 : a0 ≠ a1 := by simp [a0, a1, Fin.ext_iff]
    have hval : hanoi2Dist p (extState (n := 2) a0) (extState (n := 2) a1) = 3 := by
      simp [hanoi2Dist, extState, h01, h01.symm]
    rwa [hval] at hd

theorem exists_shorter_same_mem_of_not_nodup {α : Type} : ∀ (l : List α), ¬ l.Nodup →
    ∃ l' : List α, l'.length < l.length ∧ ∀ z, z ∈ l → z ∈ l'
  | [], hnd => absurd List.nodup_nil hnd
  | x :: xs, hnd => by
      by_cases hx : x ∈ xs
      · refine ⟨xs, Nat.lt_succ_self _, fun z hz => ?_⟩
        cases List.mem_cons.mp hz with | inl h => exact h ▸ hx | inr h => exact h
      · have hnd_xs : ¬ xs.Nodup := fun h => hnd (List.nodup_cons.mpr ⟨hx, h⟩)
        obtain ⟨xs', hlen', hsub'⟩ := exists_shorter_same_mem_of_not_nodup xs hnd_xs
        refine ⟨x :: xs', Nat.succ_lt_succ hlen', fun z hz => ?_⟩
        cases List.mem_cons.mp hz with
        | inl h => exact h ▸ List.mem_cons_self ..
        | inr h => exact List.mem_cons_of_mem _ (hsub' z h)

theorem list_fin_pigeonhole_ge_p_sub_two {p : Nat} (hp : 3 ≤ p) (L : List (Fin p)) (hL : L.length ≤ p - 2) :
    (∃ x c₁ c₂ : Fin p, x ≠ c₁ ∧ x ≠ c₂ ∧ c₁ ≠ c₂ ∧ x ∉ L ∧ c₁ ∉ L ∧ c₂ ∉ L) ∨
    (L.Nodup ∧ L.length = p - 2 ∧ ∃ c₁ c₂ : Fin p, c₁ ≠ c₂ ∧ c₁ ∉ L ∧ c₂ ∉ L ∧
      ∀ z : Fin p, z ∈ L ∨ z = c₁ ∨ z = c₂) := by
  obtain ⟨c1, hc1⟩ := exists_not_mem_of_length_lt L (by omega)
  obtain ⟨c2, hc2'⟩ := exists_not_mem_of_length_lt (c1 :: L) (by simp; omega)
  have h12 : c1 ≠ c2 := fun e => hc2' (by simp [e])
  have hc2 : c2 ∉ L := fun h => hc2' (by simp [h])
  by_cases hx : ∃ x : Fin p, x ∉ c1 :: c2 :: L
  · obtain ⟨x, hx'⟩ := hx
    left
    refine ⟨x, c1, c2,
      fun e => hx' (by simp [e]),
      fun e => hx' (by simp [e]),
      h12,
      fun h => hx' (by simp [h]),
      hc1, hc2⟩
  · right
    have hcov : ∀ z : Fin p, z ∈ L ∨ z = c1 ∨ z = c2 := by
      intro z
      apply Classical.byContradiction
      intro hnot
      apply hx
      refine ⟨z, fun hz => ?_⟩
      rcases List.mem_cons.mp hz with h | hz
      · exact hnot (Or.inr (Or.inl h))
      · rcases List.mem_cons.mp hz with h | hz
        · exact hnot (Or.inr (Or.inr h))
        · exact hnot (Or.inl hz)
    have hsub : ∀ z ∈ List.finRange p, z ∈ c1 :: c2 :: L := fun z _ => by
      rcases hcov z with h | rfl | rfl
      · exact List.mem_cons_of_mem _ (List.mem_cons_of_mem _ h)
      · exact List.mem_cons_self ..
      · exact List.mem_cons_of_mem _ (List.mem_cons_self ..)
    have hlen_ge : p ≤ (c1 :: c2 :: L).length := by
      have := nodup_length_le_of_subset (List.finRange p) (c1 :: c2 :: L) (List.nodup_finRange p) hsub
      simpa using this
    have hlen_eq : L.length = p - 2 := by simp at hlen_ge; omega
    have hnodup_all : (c1 :: c2 :: L).Nodup := by
      apply Classical.byContradiction
      intro hnd
      obtain ⟨l', hlt, hmem⟩ := exists_shorter_same_mem_of_not_nodup (c1 :: c2 :: L) hnd
      have hge := nodup_length_le_of_subset (List.finRange p) l' (List.nodup_finRange p)
        (fun z hz => hmem z (hsub z hz))
      simp only [List.length_finRange, List.length_cons] at hge hlt
      omega
    have hnodup_L : L.Nodup := (List.nodup_cons.mp (List.nodup_cons.mp hnodup_all).2).2
    exact ⟨hnodup_L, hlen_eq, c1, c2, h12, hc1, hc2, hcov⟩

def mkState2 {p : Nat} (a b : Fin p) : State p 2 :=
  fun i => if i.val = 0 then a else b

theorem mkState2_eval {p : Nat} (a b : Fin p) :
    mkState2 a b ⟨0, by decide⟩ = a ∧ mkState2 a b ⟨1, by decide⟩ = b :=
  ⟨rfl, rfl⟩

theorem hanoi2Dist_case_not_mem_d1 {p : Nat} (x c1 c2 : Fin p) (hx1 : x ≠ c1) (hx2 : x ≠ c2)
    (w : State p 2) (hw1 : w ⟨1, by decide⟩ ≠ c1) (hw2 : w ⟨1, by decide⟩ ≠ c2)
    (hwx : w ⟨1, by decide⟩ ≠ x) :
    hanoi2Dist p (mkState2 x c1) w = hanoi2Dist p (mkState2 x c2) w := by
  let w0 := w ⟨0, by decide⟩
  let w1 := w ⟨1, by decide⟩
  have hm1 := mkState2_eval x c1
  have hm2 := mkState2_eval x c2
  by_cases h0 : w0 = x
  · have h1 : hanoi2Dist p (mkState2 x c1) w = if w0 ≠ w1 then 1 else 3 := by
      have hm1_0 : mkState2 x c1 ⟨0, by decide⟩ = x := hm1.1
      have hm1_1 : mkState2 x c1 ⟨1, by decide⟩ = c1 := hm1.2
      by_cases hww : w0 ≠ w1
      · have heq1 : hanoi2Dist p (mkState2 x c1) w = 1 := by
          apply hanoi2Dist_eq_one
          · rw [hm1_0, hm1_1]; intro h; exact hw1 h.2.symm
          · rw [hm1_0, hm1_1]; right; exact ⟨h0.symm, hw1.symm, hx1, hww⟩
        simp only [eq_true hww, ite_true, heq1]
      · have heqw : w0 = w1 := Classical.byContradiction hww
        exact absurd (h0.symm.trans heqw) hwx.symm
    have h2 : hanoi2Dist p (mkState2 x c2) w = if w0 ≠ w1 then 1 else 3 := by
      have hm2_0 : mkState2 x c2 ⟨0, by decide⟩ = x := hm2.1
      have hm2_1 : mkState2 x c2 ⟨1, by decide⟩ = c2 := hm2.2
      by_cases hww : w0 ≠ w1
      · have heq2 : hanoi2Dist p (mkState2 x c2) w = 1 := by
          apply hanoi2Dist_eq_one
          · rw [hm2_0, hm2_1]; intro h; exact hw2 h.2.symm
          · rw [hm2_0, hm2_1]; right; exact ⟨h0.symm, hw2.symm, hx2, hww⟩
        simp only [eq_true hww, ite_true, heq2]
      · have heqw : w0 = w1 := Classical.byContradiction hww
        exact absurd (h0.symm.trans heqw) hwx.symm
    rw [h1, h2]
  · have hxa : x ≠ w0 := fun e => h0 e.symm
    have hs1 : hanoi2Dist p (mkState2 x c1) w = 2 := by
      apply hanoi2Dist_eq_two
      · rw [hm1.1]; intro h; exact hxa h.1
      · rw [hm1.1, hm1.2]; rintro (⟨heq, _⟩ | ⟨heq, _⟩); exact hw1 heq.symm; exact hxa heq
      · rw [hm1.1, hm1.2]; left; exact ⟨hx1, hwx.symm⟩
    have hs2 : hanoi2Dist p (mkState2 x c2) w = 2 := by
      apply hanoi2Dist_eq_two
      · rw [hm2.1]; intro h; exact hxa h.1
      · rw [hm2.1, hm2.2]; rintro (⟨heq, _⟩ | ⟨heq, _⟩); exact hw2 heq.symm; exact hxa heq
      · rw [hm2.1, hm2.2]; left; exact ⟨hx2, hwx.symm⟩
    rw [hs1, hs2]

theorem hanoi2Dist_case_w0_notin {p : Nat} (x c1 c2 : Fin p) (hx1 : x ≠ c1) (hx2 : x ≠ c2)
    (w : State p 2) (hw1 : w ⟨1, by decide⟩ ≠ c1) (hw2 : w ⟨1, by decide⟩ ≠ c2)
    (h01 : w ⟨0, by decide⟩ ≠ c1) (h02 : w ⟨0, by decide⟩ ≠ c2) :
    hanoi2Dist p (mkState2 x c1) w = hanoi2Dist p (mkState2 x c2) w := by
  let w0 := w ⟨0, by decide⟩
  let w1 := w ⟨1, by decide⟩
  by_cases hwx : w1 = x
  · have hm1 := mkState2_eval x c1
    have hm2 := mkState2_eval x c2
    by_cases h0 : w0 = x
    · have hs1 : hanoi2Dist p (mkState2 x c1) w = 3 := by
        apply hanoi2Dist_eq_three
        · rw [hm1.2]; intro h; exact hw1 h.2.symm
        · rw [hm1.1, hm1.2]; rintro (⟨heq, _⟩ | ⟨_, _, _, hww⟩)
          exact hw1 heq.symm
          exact hww (h0.trans hwx.symm)
        · rw [hm1.1, hm1.2]; rintro (⟨_, hxw⟩ | ⟨_, hww⟩)
          exact hxw hwx.symm
          exact hww (h0.trans hwx.symm)
      have hs2 : hanoi2Dist p (mkState2 x c2) w = 3 := by
        apply hanoi2Dist_eq_three
        · rw [hm2.2]; intro h; exact hw2 h.2.symm
        · rw [hm2.1, hm2.2]; rintro (⟨heq, _⟩ | ⟨_, _, _, hww⟩)
          exact hw2 heq.symm
          exact hww (h0.trans hwx.symm)
        · rw [hm2.1, hm2.2]; rintro (⟨_, hxw⟩ | ⟨_, hww⟩)
          exact hxw hwx.symm
          exact hww (h0.trans hwx.symm)
      rw [hs1, hs2]
    · have hxa : x ≠ w0 := fun e => h0 e.symm
      by_cases hww : w0 ≠ w1
      · have hs1 : hanoi2Dist p (mkState2 x c1) w = 2 := by
          apply hanoi2Dist_eq_two
          · rw [hm1.1]; intro h; exact hxa h.1
          · rw [hm1.1, hm1.2]; rintro (⟨heq, _⟩ | ⟨heq, _⟩); exact hw1 heq.symm; exact hxa heq
          · rw [hm1.1, hm1.2]; right; exact ⟨h01, hww⟩
        have hs2 : hanoi2Dist p (mkState2 x c2) w = 2 := by
          apply hanoi2Dist_eq_two
          · rw [hm2.1]; intro h; exact hxa h.1
          · rw [hm2.1, hm2.2]; rintro (⟨heq, _⟩ | ⟨heq, _⟩); exact hw2 heq.symm; exact hxa heq
          · rw [hm2.1, hm2.2]; right; exact ⟨h02, hww⟩
        rw [hs1, hs2]
      · have heqw : w0 = w1 := Classical.byContradiction hww
        have hs1 : hanoi2Dist p (mkState2 x c1) w = 3 := by
          apply hanoi2Dist_eq_three
          · rw [hm1.1]; intro h; exact hxa h.1
          · rw [hm1.1, hm1.2]; rintro (⟨heq, _⟩ | ⟨heq, _⟩); exact hw1 heq.symm; exact hxa heq
          · rw [hm1.1, hm1.2]; rintro (⟨_, hxw⟩ | ⟨_, hne⟩)
            exact hxw hwx.symm
            exact hne heqw
        have hs2 : hanoi2Dist p (mkState2 x c2) w = 3 := by
          apply hanoi2Dist_eq_three
          · rw [hm2.1]; intro h; exact hxa h.1
          · rw [hm2.1, hm2.2]; rintro (⟨heq, _⟩ | ⟨heq, _⟩); exact hw2 heq.symm; exact hxa heq
          · rw [hm2.1, hm2.2]; rintro (⟨_, hxw⟩ | ⟨_, hne⟩)
            exact hxw hwx.symm
            exact hne heqw
        rw [hs1, hs2]
  · exact hanoi2Dist_case_not_mem_d1 x c1 c2 hx1 hx2 w hw1 hw2 hwx

theorem hanoi2Dist_of_w0_other {p : Nat} (b cMain cOther : Fin p)
    (hbc : b ≠ cOther) (hmo : cMain ≠ cOther) (w : State p 2)
    (hw1 : w ⟨1, by decide⟩ ≠ cMain) (hw2 : w ⟨1, by decide⟩ ≠ cOther)
    (hw0 : w ⟨0, by decide⟩ = cOther) :
    hanoi2Dist p (mkState2 b cMain) w = 2 := by
  have hm := mkState2_eval b cMain
  apply hanoi2Dist_eq_two
  · rw [hm.2]; intro h; exact hw1 h.2.symm
  · rw [hm.1, hm.2]
    rintro (⟨heq, _⟩ | ⟨heq, _⟩)
    · exact hw1 heq.symm
    · exact hbc (heq.trans hw0)
  · rw [hm.1, hm.2]; right; rw [hw0]; exact ⟨hmo.symm, hw2.symm⟩

/-- Exact metric dimension of Hanoi graphs on `2` discs: `dim(H_p^2) = p - 1` for ALL `3 ≤ p`. -/
theorem hanoi_n2_metric_dim_exact {p : Nat} (hp : 3 ≤ p) :
    (∃ R : List (State p 2), R.length = p - 1 ∧
      IsResolvingList (HanoiAdj (p := p) (n := 2)) R) ∧
    (∀ R : List (State p 2),
      IsResolvingList (HanoiAdj (p := p) (n := 2)) R → p - 1 ≤ R.length) := by
  let d0 : Fin 2 := ⟨0, by decide⟩
  let d1 : Fin 2 := ⟨1, by decide⟩
  constructor
  · let R : List (State p 2) :=
      (List.finRange (p - 1)).map (fun i => extState ⟨i.val, Nat.lt_of_lt_of_le i.isLt (Nat.sub_le p 1)⟩)
    refine ⟨R, by simp [R], ?_⟩
    intro u v huv
    have hex1 : u d1 ≠ v d1 ∨ u d0 ≠ v d0 := by
      apply Classical.byContradiction
      intro h; apply huv
      exact state2_ext_eq (Classical.byContradiction (fun e => h (Or.inr e)))
        (Classical.byContradiction (fun e => h (Or.inl e)))
    by_cases h1 : u d1 ≠ v d1
    · have hex_j : ∃ j : Fin (p - 1),
          (⟨j.val, Nat.lt_of_lt_of_le j.isLt (Nat.sub_le p 1)⟩ : Fin p) = u d1 ∨
          (⟨j.val, Nat.lt_of_lt_of_le j.isLt (Nat.sub_le p 1)⟩ : Fin p) = v d1 := by
        by_cases hu : (u d1).val < p - 1
        · exact ⟨⟨(u d1).val, hu⟩, Or.inl (Fin.ext rfl)⟩
        · have hv : (v d1).val < p - 1 := by
            have := (u d1).isLt; have := (v d1).isLt; have := fun e => h1 (Fin.ext e); omega
          exact ⟨⟨(v d1).val, hv⟩, Or.inr (Fin.ext rfl)⟩
      obtain ⟨j, hj⟩ := hex_j
      let a : Fin p := ⟨j.val, Nat.lt_of_lt_of_le j.isLt (Nat.sub_le p 1)⟩
      refine ⟨extState a, List.mem_map.mpr ⟨j, List.mem_finRange j, rfl⟩,
        hanoi2Dist p u (extState a), hanoi2Dist p v (extState a),
        hanoi_n2_dist_exact hp u (extState a), hanoi_n2_dist_exact hp v (extState a), ?_⟩
      intro heq
      have hle1 : ∀ x : State p 2, hanoi2Dist p x (extState a) ≤ 1 ↔ x d1 = a := fun x => by
        dsimp only [d1]
        by_cases hx1 : x ⟨1, by decide⟩ = a
        · constructor
          · intro _; exact hx1
          · intro _
            by_cases hx0 : x ⟨0, by decide⟩ = a
            · have h0d : hanoi2Dist p x (extState a) = 0 := by
                dsimp only [hanoi2Dist, extState]
                simp only [eq_true hx0, eq_true hx1, and_self, ite_true]
              omega
            · have h1d : hanoi2Dist p x (extState a) = 1 := by
                apply hanoi2Dist_eq_one
                · dsimp only [extState]; intro h; exact hx0 h.1
                · dsimp only [extState]; left; exact ⟨hx1, hx0⟩
              omega
        · constructor
          · intro hle
            have h2or3 : hanoi2Dist p x (extState a) = 2 ∨ hanoi2Dist p x (extState a) = 3 := by
              by_cases hx0 : x ⟨0, by decide⟩ = a
              · right; apply hanoi2Dist_eq_three
                · dsimp only [extState]; intro h; exact hx1 h.2
                · dsimp only [extState]; rintro (⟨heq, _⟩ | ⟨_, _, _, haa⟩)
                  exact hx1 heq
                  exact haa rfl
                · dsimp only [extState]; rintro (⟨_, hxa⟩ | ⟨_, haa⟩)
                  exact hxa hx0
                  exact haa rfl
              · by_cases hx01 : x ⟨0, by decide⟩ = x ⟨1, by decide⟩
                · right; apply hanoi2Dist_eq_three
                  · dsimp only [extState]; intro h; exact hx0 h.1
                  · dsimp only [extState]; rintro (⟨heq, _⟩ | ⟨heq, _⟩); exact hx1 heq; exact hx0 heq
                  · dsimp only [extState]; rintro (⟨h01, _⟩ | ⟨_, haa⟩); exact h01 hx01; exact haa rfl
                · left; apply hanoi2Dist_eq_two
                  · dsimp only [extState]; intro h; exact hx0 h.1
                  · dsimp only [extState]; rintro (⟨heq, _⟩ | ⟨heq, _⟩); exact hx1 heq; exact hx0 heq
                  · dsimp only [extState]; left; exact ⟨hx01, hx0⟩
            rcases h2or3 with h2' | h3' <;> omega
          · intro h; exact absurd h hx1
      rcases hj with ha_u | ha_v
      · exact h1 (ha_u.symm.trans ((hle1 v).mp (heq ▸ (hle1 u).mpr ha_u.symm)).symm)
      · exact h1 (((hle1 u).mp (heq.symm ▸ (hle1 v).mpr ha_v.symm)).trans ha_v)
    · have h1_eq : u d1 = v d1 := Classical.byContradiction h1
      have h0_ne : u d0 ≠ v d0 := by rcases hex1 with h | h; exact absurd h h1; exact h
      have hex_a : ∃ j : Fin (p - 1),
          hanoi2Dist p u (extState ⟨j.val, Nat.lt_of_lt_of_le j.isLt (Nat.sub_le p 1)⟩) ≠
          hanoi2Dist p v (extState ⟨j.val, Nat.lt_of_lt_of_le j.isLt (Nat.sub_le p 1)⟩) := by
        let y := u d1
        have hy_u : u ⟨1, by decide⟩ = y := rfl
        have hy_v : v ⟨1, by decide⟩ = y := h1_eq.symm
        have hsep32 : ∀ a : Fin p, y ≠ a → u d0 = a → v d0 ≠ y →
            hanoi2Dist p u (extState a) ≠ hanoi2Dist p v (extState a) := by
          intro a hya hu0 hv0y
          have hv0a : v d0 ≠ a := fun e => h0_ne (hu0.trans e.symm)
          have d3 : hanoi2Dist p u (extState a) = 3 := by
            apply hanoi2Dist_eq_three
            · dsimp only [extState]; intro h; exact hya h.2
            · dsimp only [extState]; rintro (⟨heq, _⟩ | ⟨_, _, _, haa⟩)
              exact hya heq; exact haa rfl
            · dsimp only [extState]; rintro (⟨_, h0a⟩ | ⟨_, haa⟩)
              exact h0a hu0; exact haa rfl
          have d2 : hanoi2Dist p v (extState a) = 2 := by
            apply hanoi2Dist_eq_two
            · dsimp only [extState]; intro h; exact hya (hy_v ▸ h.2)
            · dsimp only [extState]; rintro (⟨heq, _⟩ | ⟨heq, _, _, haa⟩)
              exact hya (hy_v ▸ heq); exact haa rfl
            · dsimp only [extState]; left; exact ⟨hy_v ▸ hv0y, hv0a⟩
          omega
        by_cases hu0y : u d0 = y
        · by_cases hy_lt : y.val < p - 1
          · refine ⟨(⟨y.val, hy_lt⟩ : Fin (p - 1)), ?_⟩
            have ha_eq : (⟨y.val, Nat.lt_of_lt_of_le hy_lt (Nat.sub_le p 1)⟩ : Fin p) = y := Fin.ext rfl
            have d_u0 : hanoi2Dist p u (extState y) = 0 := by
              have hu_ext : u = extState y := state2_ext_eq hu0y hy_u
              rw [hu_ext]; simp [hanoi2Dist]
            have hv0y : v d0 ≠ y := fun e => h0_ne (hu0y.trans e.symm)
            have d_v1 : hanoi2Dist p v (extState y) = 1 := by
              apply hanoi2Dist_eq_one
              · dsimp only [extState]; intro h; exact hv0y h.1
              · dsimp only [extState]; left; exact ⟨hy_v, hv0y⟩
            show hanoi2Dist p u (extState _) ≠ hanoi2Dist p v (extState _)
            rw [ha_eq, d_u0, d_v1]; omega
          · have hy_p : y.val = p - 1 := by have := y.isLt; omega
            have hv0_lt : (v d0).val < p - 1 := by
              have hlt := (v d0).isLt
              have hne_val : (v d0).val ≠ y.val := fun e => h0_ne (hu0y.trans (Fin.ext e).symm)
              omega
            obtain ⟨j, hj_ne⟩ : ∃ j : Fin (p - 1), j ≠ ⟨(v d0).val, hv0_lt⟩ := by
              by_cases hj0 : (v d0).val = 0
              · exact ⟨⟨1, by omega⟩, fun e => by have := congrArg Fin.val e; dsimp at this; omega⟩
              · exact ⟨⟨0, by omega⟩, fun e => by have := congrArg Fin.val e; dsimp at this; omega⟩
            refine ⟨j, ?_⟩
            let a : Fin p := ⟨j.val, Nat.lt_of_lt_of_le j.isLt (Nat.sub_le p 1)⟩
            have hya : y ≠ a := fun e => by
              have hva := congrArg Fin.val e; dsimp only [a] at hva; have := j.isLt; omega
            have hv0a : v d0 ≠ a := fun e =>
              hj_ne (Fin.ext (by have hva := congrArg Fin.val e; dsimp only [a] at hva; exact hva.symm))
            have hv0y : v d0 ≠ y := fun e => h0_ne (hu0y.trans e.symm)
            have d3 : hanoi2Dist p u (extState a) = 3 := by
              apply hanoi2Dist_eq_three
              · dsimp only [extState]; intro h; exact hya h.2
              · dsimp only [extState]; rintro (⟨heq, _⟩ | ⟨_, _, _, haa⟩)
                exact hya heq; exact haa rfl
              · dsimp only [extState]; rintro (⟨h01, _⟩ | ⟨_, haa⟩)
                exact h01 (hu0y.trans hy_u.symm); exact haa rfl
            have d2 : hanoi2Dist p v (extState a) = 2 := by
              apply hanoi2Dist_eq_two
              · dsimp only [extState]; intro h; exact hya (hy_v ▸ h.2)
              · dsimp only [extState]; rintro (⟨heq, _⟩ | ⟨_, _, _, haa⟩)
                exact hya (hy_v ▸ heq); exact haa rfl
              · dsimp only [extState]; left; exact ⟨hy_v ▸ hv0y, hv0a⟩
            rw [d3, d2]; omega
        · by_cases hv0y : v d0 = y
          · by_cases hy_lt : y.val < p - 1
            · refine ⟨(⟨y.val, hy_lt⟩ : Fin (p - 1)), ?_⟩
              have ha_eq : (⟨y.val, Nat.lt_of_lt_of_le hy_lt (Nat.sub_le p 1)⟩ : Fin p) = y := Fin.ext rfl
              have d_v0 : hanoi2Dist p v (extState y) = 0 := by
                have hv_ext : v = extState y := state2_ext_eq hv0y hy_v
                rw [hv_ext]; simp [hanoi2Dist]
              have d_u1 : hanoi2Dist p u (extState y) = 1 := by
                apply hanoi2Dist_eq_one
                · dsimp only [extState]; intro h; exact hu0y h.1
                · dsimp only [extState]; left; exact ⟨hy_u, hu0y⟩
              show hanoi2Dist p u (extState _) ≠ hanoi2Dist p v (extState _)
              rw [ha_eq, d_u1, d_v0]; omega
            · have hy_p : y.val = p - 1 := by have := y.isLt; omega
              have hu0_lt : (u d0).val < p - 1 := by
                have hlt := (u d0).isLt
                have hne_val : (u d0).val ≠ y.val := fun e => hu0y (Fin.ext e)
                omega
              obtain ⟨j, hj_ne⟩ : ∃ j : Fin (p - 1), j ≠ ⟨(u d0).val, hu0_lt⟩ := by
                by_cases hj0 : (u d0).val = 0
                · exact ⟨⟨1, by omega⟩, fun e => by have := congrArg Fin.val e; dsimp at this; omega⟩
                · exact ⟨⟨0, by omega⟩, fun e => by have := congrArg Fin.val e; dsimp at this; omega⟩
              refine ⟨j, ?_⟩
              let a : Fin p := ⟨j.val, Nat.lt_of_lt_of_le j.isLt (Nat.sub_le p 1)⟩
              have hya : y ≠ a := fun e => by
                have hva := congrArg Fin.val e; dsimp only [a] at hva; have := j.isLt; omega
              have hu0a : u d0 ≠ a := fun e =>
                hj_ne (Fin.ext (by have hva := congrArg Fin.val e; dsimp only [a] at hva; exact hva.symm))
              have d3 : hanoi2Dist p v (extState a) = 3 := by
                apply hanoi2Dist_eq_three
                · dsimp only [extState]; intro h; exact hya (hy_v ▸ h.2)
                · dsimp only [extState]; rintro (⟨heq, _⟩ | ⟨_, _, _, haa⟩)
                  exact hya (hy_v ▸ heq); exact haa rfl
                · dsimp only [extState]; rintro (⟨h01, _⟩ | ⟨_, haa⟩)
                  exact h01 (hv0y.trans hy_v.symm); exact haa rfl
              have d2 : hanoi2Dist p u (extState a) = 2 := by
                apply hanoi2Dist_eq_two
                · dsimp only [extState]; intro h; exact hya h.2
                · dsimp only [extState]; rintro (⟨heq, _⟩ | ⟨_, _, _, haa⟩)
                  exact hya heq; exact haa rfl
                · dsimp only [extState]; left; exact ⟨hy_u ▸ hu0y, hu0a⟩
              rw [d2, d3]; omega
          · by_cases hu0_lt : (u d0).val < p - 1
            · refine ⟨(⟨(u d0).val, hu0_lt⟩ : Fin (p - 1)), ?_⟩
              let a : Fin p := ⟨(u d0).val, Nat.lt_of_lt_of_le hu0_lt (Nat.sub_le p 1)⟩
              have ha_eq : u d0 = a := Fin.ext rfl
              have hya : y ≠ a := fun e => hu0y (ha_eq.trans e.symm)
              exact hsep32 a hya ha_eq hv0y
            · have hv0_lt : (v d0).val < p - 1 := by
                have h1 := (u d0).isLt; have h2 := (v d0).isLt
                have hne_val : (u d0).val ≠ (v d0).val := fun e => h0_ne (Fin.ext e)
                omega
              refine ⟨(⟨(v d0).val, hv0_lt⟩ : Fin (p - 1)), ?_⟩
              let a : Fin p := ⟨(v d0).val, Nat.lt_of_lt_of_le hv0_lt (Nat.sub_le p 1)⟩
              have ha_eq : v d0 = a := Fin.ext rfl
              have hya : y ≠ a := fun e => hv0y (ha_eq.trans e.symm)
              have hu0a : u d0 ≠ a := fun e => h0_ne (e.trans ha_eq.symm)
              have d2 : hanoi2Dist p u (extState a) = 2 := by
                apply hanoi2Dist_eq_two
                · dsimp only [extState]; intro h; exact hya h.2
                · dsimp only [extState]; rintro (⟨heq, _⟩ | ⟨_, _, _, haa⟩)
                  exact hya heq; exact haa rfl
                · dsimp only [extState]; left; exact ⟨hy_u ▸ hu0y, hu0a⟩
              have d3 : hanoi2Dist p v (extState a) = 3 := by
                apply hanoi2Dist_eq_three
                · dsimp only [extState]; intro h; exact hya (hy_v ▸ h.2)
                · dsimp only [extState]; rintro (⟨heq, _⟩ | ⟨_, _, _, haa⟩)
                  exact hya (hy_v ▸ heq); exact haa rfl
                · dsimp only [extState]; rintro (⟨_, h0a⟩ | ⟨_, haa⟩)
                  exact h0a ha_eq; exact haa rfl
              rw [d2, d3]; omega
      obtain ⟨j, hj_ne⟩ := hex_a
      let a : Fin p := ⟨j.val, Nat.lt_of_lt_of_le j.isLt (Nat.sub_le p 1)⟩
      exact ⟨extState a, List.mem_map.mpr ⟨j, List.mem_finRange j, rfl⟩,
        hanoi2Dist p u (extState a), hanoi2Dist p v (extState a),
        hanoi_n2_dist_exact hp u (extState a), hanoi_n2_dist_exact hp v (extState a), hj_ne⟩
  · intro R hR
    apply Classical.byContradiction
    intro hlt
    have hR_le : R.length ≤ p - 2 := by omega
    let B1 : List (Fin p) := R.map (fun w => w d1)
    have hB1_len : B1.length ≤ p - 2 := by simp [B1]; exact hR_le
    have hcontra : ∀ u v : State p 2, u ≠ v → (∀ w ∈ R, hanoi2Dist p u w = hanoi2Dist p v w) → False := by
      intro u v huv hsame
      obtain ⟨w, hw, d₁, d₂, hd1, hd2, hne_d⟩ := hR u v huv
      have e1 : d₁ = hanoi2Dist p u w := HasDist.unique hd1 (hanoi_n2_dist_exact hp _ _)
      have e2 : d₂ = hanoi2Dist p v w := HasDist.unique hd2 (hanoi_n2_dist_exact hp _ _)
      exact hne_d (e1.trans ((hsame w hw).trans e2.symm))
    rcases list_fin_pigeonhole_ge_p_sub_two hp B1 hB1_len with
      ⟨x, c1, c2, hx1, hx2, hc12, hx_not, hc1_not, hc2_not⟩ |
      ⟨hB1_nd, hB1_eq, c1, c2, hc12, hc1_not, hc2_not, hcov⟩
    · apply hcontra (mkState2 x c1) (mkState2 x c2) (fun e => hc12 (congrFun e d1))
      intro w hw
      have hwx : w d1 ≠ x := fun e => hx_not (e ▸ List.mem_map.mpr ⟨w, hw, rfl⟩)
      have hw1 : w d1 ≠ c1 := fun e => hc1_not (e ▸ List.mem_map.mpr ⟨w, hw, rfl⟩)
      have hw2 : w d1 ≠ c2 := fun e => hc2_not (e ▸ List.mem_map.mpr ⟨w, hw, rfl⟩)
      exact hanoi2Dist_case_not_mem_d1 x c1 c2 hx1 hx2 w hw1 hw2 hwx
    · have hR_eq : R.length = p - 2 := by simp [B1] at hB1_eq; exact hB1_eq
      have hnd_R : R.Nodup := by
        have gen : ∀ (l : List (State p 2)), (l.map (fun z => z d1)).Nodup → l.Nodup := fun l hl => by
          induction l with
          | nil => exact List.nodup_nil
          | cons y ys ihl =>
              have hl' := List.nodup_cons.mp hl
              exact List.nodup_cons.mpr ⟨fun hy => hl'.1 (List.mem_map.mpr ⟨y, hy, rfl⟩), ihl hl'.2⟩
        exact gen R hB1_nd
      by_cases hbad0 : ∃ wstar ∈ R, wstar d0 ≠ c1 ∧ wstar d0 ≠ c2
      · obtain ⟨wstar, hws_in, hws1, hws2⟩ := hbad0
        let x := wstar d1
        have hx_B1 : x ∈ B1 := List.mem_map.mpr ⟨wstar, hws_in, rfl⟩
        have hx1 : x ≠ c1 := fun e => hc1_not (e ▸ hx_B1)
        have hx2 : x ≠ c2 := fun e => hc2_not (e ▸ hx_B1)
        apply hcontra (mkState2 x c1) (mkState2 x c2) (fun e => hc12 (congrFun e d1))
        intro w hw
        have hw1 : w d1 ≠ c1 := fun e => hc1_not (e ▸ List.mem_map.mpr ⟨w, hw, rfl⟩)
        have hw2 : w d1 ≠ c2 := fun e => hc2_not (e ▸ List.mem_map.mpr ⟨w, hw, rfl⟩)
        by_cases hweq : w = wstar
        · rw [hweq]
          exact hanoi2Dist_case_w0_notin x c1 c2 hx1 hx2 wstar (hweq ▸ hw1) (hweq ▸ hw2) hws1 hws2
        · have hwx : w d1 ≠ x := by
            intro hwd
            have hidx : ∀ l : List (State p 2), l.Nodup → (l.map (fun z => z d1)).Nodup →
                ∀ a ∈ l, ∀ b ∈ l, a d1 = b d1 → a = b := by
              intro l hl hmnd a ha b hb heqd
              induction l with
              | nil => cases ha
              | cons y ys ihl =>
                  have hmnd' := List.nodup_cons.mp hmnd
                  rcases List.mem_cons.mp ha with rfl | ha' <;>
                  rcases List.mem_cons.mp hb with rfl | hb'
                  · rfl
                  · exact absurd (List.mem_map.mpr ⟨b, hb', heqd.symm⟩) hmnd'.1
                  · exact absurd (List.mem_map.mpr ⟨a, ha', heqd⟩) hmnd'.1
                  · exact ihl (List.nodup_cons.mp hl).2 hmnd'.2 ha' hb'
            exact hweq (hidx R hnd_R hB1_nd w hw wstar hws_in hwd)
          exact hanoi2Dist_case_not_mem_d1 x c1 c2 hx1 hx2 w hw1 hw2 hwx
      · have hall0 : ∀ w ∈ R, w d0 = c1 ∨ w d0 = c2 := fun w hw => by
          apply Classical.byContradiction
          intro hn; apply hbad0; exact ⟨w, hw, fun e => hn (Or.inl e), fun e => hn (Or.inr e)⟩
        have hcollide_of_ge2 : ∀ (cMain cOther : Fin p),
            cMain ≠ cOther → cMain ∉ B1 → cOther ∉ B1 →
            (∀ w ∈ R, w d0 = cMain ∨ w d0 = cOther) →
            2 ≤ (R.filter (fun w => decide (w d0 = cOther))).length → False := by
          intro cMain cOther hmo hcm_not hco_not hall_pair hoff_other
          cases ho2 : R.filter (fun w => decide (w d0 = cOther)) with
          | nil => rw [ho2] at hoff_other; simp at hoff_other
          | cons wstar rest2 =>
              have hws_mem2 : wstar ∈ R.filter (fun w => decide (w d0 = cOther)) := by
                rw [ho2]; exact List.mem_cons_self ..
              have hws_in : wstar ∈ R := (List.mem_filter.mp hws_mem2).1
              have hrest2_ne : rest2 ≠ [] := by
                intro e; rw [ho2, e] at hoff_other; simp at hoff_other
              let R' := R.erase wstar
              have hR'_len : R'.length = p - 3 := by
                have := erase_length_of_mem hws_in
                dsimp only [R']; omega
              let hits : List (Fin p) := R'.map (fun w => if w d0 = cMain then w d1 else w d0)
              have hhits_len : hits.length ≤ p - 3 := by simp [hits, hR'_len]
              obtain ⟨b1, hb1_not⟩ := exists_not_mem_of_length_lt (cMain :: hits) (by simp; omega)
              obtain ⟨b2, hb2_not⟩ := exists_not_mem_of_length_lt (b1 :: cMain :: hits) (by simp; omega)
              have hb1_cm : b1 ≠ cMain := fun e => hb1_not (by simp [e])
              have hb2_cm : b2 ≠ cMain := fun e => hb2_not (by simp [e])
              have hb12 : b1 ≠ b2 := fun e => hb2_not (by simp [e])
              have hb1_hits : b1 ∉ hits := fun h => hb1_not (by simp [h])
              have hb2_hits : b2 ∉ hits := fun h => hb2_not (by simp [h])
              have hws2_in_R' : ∃ w2 ∈ R', w2 d0 = cOther := by
                have hnd_off := nodup_filter_fin (fun w : State p 2 => decide (w d0 = cOther)) R hnd_R
                rw [ho2] at hnd_off
                cases rest2 with
                | nil => exact absurd rfl hrest2_ne
                | cons w2 _ =>
                    have hw2_mem : w2 ∈ R.filter (fun w => decide (w d0 = cOther)) := by
                      rw [ho2]; exact List.mem_cons_of_mem _ (List.mem_cons_self ..)
                    have hw2_R := List.mem_filter.mp hw2_mem
                    have hw2_ne : w2 ≠ wstar := fun e => (List.nodup_cons.mp hnd_off).1 (e ▸ List.mem_cons_self ..)
                    exact ⟨w2, mem_erase_of_ne hw2_R.1 hw2_ne, of_decide_eq_true hw2_R.2⟩
              have hco_hits : cOther ∈ hits := by
                obtain ⟨w2, hw2_R', hw2_0⟩ := hws2_in_R'
                refine List.mem_map.mpr ⟨w2, hw2_R', ?_⟩
                simp [hw2_0, hmo.symm]
              have hb1_co : b1 ≠ cOther := fun e => hb1_hits (e ▸ hco_hits)
              have hb2_co : b2 ≠ cOther := fun e => hb2_hits (e ▸ hco_hits)
              apply hcontra (mkState2 b1 cMain) (mkState2 b2 cMain) (fun e => hb12 (congrFun e d0))
              intro w hw
              have hw1 : w d1 ≠ cMain := fun e => hcm_not (e ▸ List.mem_map.mpr ⟨w, hw, rfl⟩)
              have hw2 : w d1 ≠ cOther := fun e => hco_not (e ▸ List.mem_map.mpr ⟨w, hw, rfl⟩)
              have hcalc : ∀ b : Fin p, b ≠ cMain → b ≠ cOther → b ∉ hits →
                  hanoi2Dist p (mkState2 b cMain) w = 2 := by
                intro b hb_cm hb_co hb_hits
                rcases hall_pair w hw with hw_cm | hw_co
                · have hne_ws : w ≠ wstar := by
                    intro e; rw [e] at hw_cm
                    have := of_decide_eq_true (List.mem_filter.mp hws_mem2).2
                    exact hmo (hw_cm.symm.trans this)
                  have hw_R' : w ∈ R' := mem_erase_of_ne hw hne_ws
                  have hmem_hits : w d1 ∈ hits := by
                    refine List.mem_map.mpr ⟨w, hw_R', ?_⟩
                    simp [hw_cm]
                  have hbw : b ≠ w d1 := fun e => hb_hits (e ▸ hmem_hits)
                  have hbm0 : b ≠ w d0 := fun e => hb_cm (e.trans hw_cm)
                  have hm := mkState2_eval b cMain
                  apply hanoi2Dist_eq_two
                  · rw [hm.1]; intro h; exact hbm0 h.1
                  · rw [hm.1, hm.2]; rintro (⟨heq, _⟩ | ⟨heq, _⟩); exact hw1 heq.symm; exact hbm0 heq
                  · rw [hm.1, hm.2]; left; exact ⟨hb_cm, hbw⟩
                · exact hanoi2Dist_of_w0_other b cMain cOther hb_co hmo w hw1 hw2 hw_co
              rw [hcalc b1 hb1_cm hb1_co hb1_hits, hcalc b2 hb2_cm hb2_co hb2_hits]
        let off1 := R.filter (fun w => decide (w d0 = c1))
        let off2 := R.filter (fun w => decide (w d0 = c2))
        by_cases hoff2 : 2 ≤ off2.length
        · exact hcollide_of_ge2 c1 c2 hc12 hc1_not hc2_not hall0 hoff2
        · by_cases hoff1 : 2 ≤ off1.length
          · exact hcollide_of_ge2 c2 c1 hc12.symm hc2_not hc1_not
              (fun w hw => (hall0 w hw).symm) hoff1
          · by_cases ho1z : off1 = []
            · obtain ⟨b, hb_not⟩ := exists_not_mem_of_length_lt [c1, c2] (by simp; omega)
              have hb1 : b ≠ c1 := fun e => hb_not (by simp [e])
              have hb2 : b ≠ c2 := fun e => hb_not (by simp [e])
              apply hcontra (mkState2 c1 c1) (mkState2 b c1) (fun e => hb1 (congrFun e d0).symm)
              intro w hw
              have hw1 : w d1 ≠ c1 := fun e => hc1_not (e ▸ List.mem_map.mpr ⟨w, hw, rfl⟩)
              have hw2 : w d1 ≠ c2 := fun e => hc2_not (e ▸ List.mem_map.mpr ⟨w, hw, rfl⟩)
              have hw0 : w d0 = c2 := by
                rcases hall0 w hw with h | h
                · have : w ∈ off1 := List.mem_filter.mpr ⟨hw, decide_eq_true h⟩
                  rw [ho1z] at this; cases this
                · exact h
              rw [hanoi2Dist_of_w0_other c1 c1 c2 hc12 hc12 w hw1 hw2 hw0,
                  hanoi2Dist_of_w0_other b c1 c2 hb2 hc12 w hw1 hw2 hw0]
            · cases ho1 : off1 with
              | nil => exact absurd ho1 ho1z
              | cons w1 rest1 =>
                  have hrest1_nil : rest1 = [] := by
                    cases rest1 with
                    | nil => rfl
                    | cons _ _ =>
                        have hlen := congrArg List.length ho1
                        simp only [List.length_cons] at hlen; omega
                  have hw1_mem : w1 ∈ off1 := by rw [ho1]; exact List.mem_cons_self ..
                  have hw1_in : w1 ∈ R := (List.mem_filter.mp hw1_mem).1
                  have hw1_0 : w1 d0 = c1 := of_decide_eq_true (List.mem_filter.mp hw1_mem).2
                  have hw1_1_c1 : w1 d1 ≠ c1 := fun e => hc1_not (e ▸ List.mem_map.mpr ⟨w1, hw1_in, rfl⟩)
                  have hw1_1_c2 : w1 d1 ≠ c2 := fun e => hc2_not (e ▸ List.mem_map.mpr ⟨w1, hw1_in, rfl⟩)
                  apply hcontra (mkState2 c1 c1) (mkState2 (w1 d1) c1) (fun e => hw1_1_c1 (congrFun e d0).symm)
                  intro w hw
                  have hwd1_c1 : w d1 ≠ c1 := fun e => hc1_not (e ▸ List.mem_map.mpr ⟨w, hw, rfl⟩)
                  have hwd1_c2 : w d1 ≠ c2 := fun e => hc2_not (e ▸ List.mem_map.mpr ⟨w, hw, rfl⟩)
                  rcases hall0 w hw with hw_c1 | hw_c2
                  · have hw_eq : w = w1 := by
                      have hmem : w ∈ off1 := List.mem_filter.mpr ⟨hw, decide_eq_true hw_c1⟩
                      rw [ho1, hrest1_nil] at hmem
                      cases List.mem_cons.mp hmem with | inl h => exact h | inr h => cases h
                    subst hw_eq
                    have hm1 := mkState2_eval c1 c1
                    have hm2 := mkState2_eval (w d1) c1
                    have d_u : hanoi2Dist p (mkState2 c1 c1) w = 3 := by
                      apply hanoi2Dist_eq_three
                      · rw [hm1.2]; intro h; exact hwd1_c1 h.2.symm
                      · rw [hm1.1, hm1.2]; rintro (⟨heq, _⟩ | ⟨_, _, hne, _⟩)
                        exact hwd1_c1 heq.symm; exact hne rfl
                      · rw [hm1.1, hm1.2]; rintro (⟨hne, _⟩ | ⟨hvw, _⟩)
                        exact hne rfl; exact hvw hw1_0
                    have d_v : hanoi2Dist p (mkState2 (w d1) c1) w = 3 := by
                      apply hanoi2Dist_eq_three
                      · rw [hm2.2]; intro h; exact hwd1_c1 h.2.symm
                      · rw [hm2.1, hm2.2]; rintro (⟨heq, _⟩ | ⟨heq, _, _, _⟩)
                        exact hwd1_c1 heq.symm; exact hwd1_c1 (heq.trans hw1_0)
                      · rw [hm2.1, hm2.2]; rintro (⟨_, hwd⟩ | ⟨hvw, _⟩)
                        exact hwd rfl; exact hvw hw1_0
                    rw [d_u, d_v]
                  · rw [hanoi2Dist_of_w0_other c1 c1 c2 hc12 hc12 w hwd1_c1 hwd1_c2 hw_c2,
                        hanoi2Dist_of_w0_other (w1 d1) c1 c2 hw1_1_c2 hc12 w hwd1_c1 hwd1_c2 hw_c2]

/-! ## Section 1.17: Sharp Dominator Chromatic Lower Bounds and Exact `χ_d(S_p^2) = χ_d(H_p^2) = 2p - 1` -/

theorem sscan_extState {p n : Nat} (z : Fin p) :
    ∀ m : Nat, m ≤ n →
      sscan (sierStart z n) (extState (n := n) z) m =
      if (n + m) % 2 = 0 then none else some z
  | 0, _ => by simp [sscan, sierStart]
  | m + 1, hm => by
      have hm_lt : m < n := by omega
      rw [sscan_succ (sierStart z n) (extState (n := n) z) hm_lt]
      rw [sscan_extState z m (by omega)]
      dsimp [extState, sstep]
      by_cases hpar : (n + m) % 2 = 0
      · have hpar' : (n + (m + 1)) % 2 ≠ 0 := by omega
        simp [hpar, hpar']
      · have hpar' : (n + (m + 1)) % 2 = 0 := by omega
        simp [hpar, hpar']

theorem sierCode_extState {p n : Nat} (z : Fin p) : sierCode z (extState (n := n) z) := by
  dsimp [sierCode]
  rw [sscan_extState z n (Nat.le_refl n)]
  have h2n : (n + n) % 2 = 0 := by omega
  simp [h2n]

theorem closedNb_extState_cliqueDisc0 {p n : Nat} (hp : 1 ≤ p) (hn : 1 ≤ n) (a : Fin p) :
    ClosedNb (SierpinskiAdj (p := p) (n := n)) (extState ⟨0, hp⟩) (cliqueDisc0 hp hn a) := by
  by_cases ha : a = ⟨0, hp⟩
  · left
    funext i
    by_cases h0 : i.val = 0 <;> simp [extState, cliqueDisc0, h0, ha]
  · right
    refine ⟨⟨0, hn⟩, ?_, ?_, fun j hj => absurd hj (Nat.not_lt_zero _)⟩
    · simp [extState, cliqueDisc0]; exact fun e => ha e.symm
    · intro i hi
      have h0 : i.val ≠ 0 := by change 0 < i.val at hi; omega
      simp [extState, cliqueDisc0, h0]

/-- Sharp dominator chromatic lower bound for ALL Sierpiński graphs `S_p^n` (`1 ≤ p, 1 ≤ n`):
    every dominator `k`-coloring uses at least `γ(S_p^n) + p - 1 = (p^n + p)/(p + 1) + p - 1` colors. -/
theorem dominator_chromatic_sierpinski_sharp_lower {p n k : Nat} (hp : 1 ≤ p) (hn : 1 ≤ n)
    (c : State p n → Fin k) (hc : IsDominatorColoring (SierpinskiAdj (p := p) (n := n)) k c) :
    (p ^ n + p) / (p + 1) + p - 1 ≤ k := by
  let z0 : Fin p := ⟨0, hp⟩
  let C : List (State p n) :=
    (allStates p n).filter (fun u => decide (sscan (sierStart z0 n) u n = none))
  have hC_nd : C.Nodup :=
    nodup_filter_fin (fun u => decide (sscan (sierStart z0 n) u n = none)) (allStates p n) (allStates_nodup n)
  have hperf : IsPerfectCode (SierpinskiAdj (p := p) (n := n)) (sierCode z0) := sierCode_perfect z0 hn
  have hC_dom : IsDomList (SierpinskiAdj (p := p) (n := n)) C := by
    intro v
    obtain ⟨⟨u, hu_code, hvu⟩, _⟩ := hperf v
    have hu_dec : decide (sscan (sierStart z0 n) u n = none) = true :=
      decide_eq_true (show sscan (sierStart z0 n) u n = none from hu_code)
    refine ⟨u, List.mem_filter.mpr ⟨allStates_complete n u, hu_dec⟩, hvu⟩
  have hC_ge : (p ^ n + p) / (p + 1) ≤ C.length := (domination_sierpinski_exact hp hn).2 C hC_dom
  have hext_dec : decide (sscan (sierStart z0 n) (extState (n := n) z0) n = none) = true :=
    decide_eq_true (show sscan (sierStart z0 n) (extState (n := n) z0) n = none from sierCode_extState z0)
  have hext_in : extState (n := n) z0 ∈ C :=
    List.mem_filter.mpr ⟨allStates_complete n _, hext_dec⟩
  let C' : List (State p n) := C.erase (extState (n := n) z0)
  have hC'_nd : C'.Nodup := nodup_erase_of_nodup hC_nd
  have hC'_len : C'.length + 1 = C.length := erase_length_of_mem hext_in
  let domCol : State p n → Fin k := fun u => Classical.choose (hc.2 u)
  have hdomCol_spec : ∀ u : State p n,
      (∃ y, c y = domCol u) ∧ (∀ y, c y = domCol u → ClosedNb (SierpinskiAdj (p := p) (n := n)) u y) :=
    fun u => Classical.choose_spec (hc.2 u)
  let colsK : List (Fin k) := (List.finRange p).map (fun a => c (cliqueDisc0 hp hn a))
  let colsC : List (Fin k) := C'.map domCol
  have hK_nd : colsK.Nodup := by
    have gen : ∀ l : List (Fin p), l.Nodup → (l.map (fun a => c (cliqueDisc0 hp hn a))).Nodup := by
      intro l hl
      induction l with
      | nil => exact List.nodup_nil
      | cons a as ih =>
          have hl' := List.nodup_cons.mp hl
          refine List.nodup_cons.mpr ⟨?_, ih hl'.2⟩
          intro hmem
          obtain ⟨b, hb, hab_col⟩ := List.mem_map.mp hmem
          have hba : b ≠ a := fun e => hl'.1 (e ▸ hb)
          exact hc.1 _ _ (cliqueDisc0_sierpinskiAdj hp hn hba) hab_col
    exact gen (List.finRange p) (List.nodup_finRange p)
  have hCcol_nd : colsC.Nodup := by
    have gen : ∀ l : List (State p n), l.Nodup → (∀ u ∈ l, sierCode z0 u) → (l.map domCol).Nodup := by
      intro l hl hcode
      induction l with
      | nil => exact List.nodup_nil
      | cons u us ih =>
          have hl' := List.nodup_cons.mp hl
          refine List.nodup_cons.mpr ⟨?_, ih hl'.2 (fun x hx => hcode x (List.mem_cons_of_mem _ hx))⟩
          intro hmem
          obtain ⟨v, hv, hcol_eq⟩ := List.mem_map.mp hmem
          have huv : v ≠ u := fun e => hl'.1 (e ▸ hv)
          obtain ⟨y, hy⟩ := (hdomCol_spec u).1
          have hyu : ClosedNb (SierpinskiAdj (p := p) (n := n)) u y := (hdomCol_spec u).2 y hy
          have hyv : ClosedNb (SierpinskiAdj (p := p) (n := n)) v y := (hdomCol_spec v).2 y (hy.trans hcol_eq.symm)
          have hcu := hcode u (List.mem_cons_self ..)
          have hcv := hcode v (List.mem_cons_of_mem _ hv)
          obtain ⟨_, huniq⟩ := hperf y
          exact huv (huniq u v hcu hyu hcv hyv).symm
    exact gen C' hC'_nd (fun u hu => show sscan (sierStart z0 n) u n = none from
      of_decide_eq_true (List.mem_filter.mp (List.mem_of_mem_erase hu)).2)
  have hdisj : ∀ j ∈ colsK, j ∉ colsC := by
    intro j hjK hjC
    obtain ⟨a, _, rfl⟩ := List.mem_map.mp hjK
    obtain ⟨u, hu, hcol_eq⟩ := List.mem_map.mp hjC
    have hu_in_C : u ∈ C := List.mem_of_mem_erase hu
    have hu_ne : u ≠ extState (n := n) z0 := fun e => not_mem_erase_self_of_nodup hC_nd (e ▸ hu)
    have hu_code : sierCode z0 u := show sscan (sierStart z0 n) u n = none from
      of_decide_eq_true (List.mem_filter.mp hu_in_C).2
    have hnb_u : ClosedNb (SierpinskiAdj (p := p) (n := n)) u (cliqueDisc0 hp hn a) :=
      (hdomCol_spec u).2 (cliqueDisc0 hp hn a) hcol_eq.symm
    have hnb_ext : ClosedNb (SierpinskiAdj (p := p) (n := n)) (extState z0) (cliqueDisc0 hp hn a) :=
      closedNb_extState_cliqueDisc0 hp hn a
    obtain ⟨_, huniq⟩ := hperf (cliqueDisc0 hp hn a)
    exact hu_ne (huniq u (extState z0) hu_code hnb_u (sierCode_extState z0) hnb_ext)
  have hall_nd : (colsK ++ colsC).Nodup :=
    List.nodup_append.mpr ⟨hK_nd, hCcol_nd, fun x hx y hy heq => hdisj x hx (heq ▸ hy)⟩
  have hle_k := nodup_length_le_of_subset (colsK ++ colsC) (List.finRange k) hall_nd (fun _ _ => List.mem_finRange _)
  simp only [List.length_append, List.length_map, List.length_finRange, colsK, colsC] at hle_k
  omega

/-- Sharp dominator chromatic lower bound for ALL 3-peg Hanoi graphs `H_3^n` (`1 ≤ n`):
    every dominator `k`-coloring of `H_3^n` uses at least `(3^n + 3)/4 + 2` colors. -/
theorem dominator_chromatic_hanoi_3_sharp_lower {n k : Nat} (hn : 1 ≤ n)
    (c : State 3 n → Fin k) (hc : IsDominatorColoring (HanoiAdj (p := 3) (n := n)) k c) :
    (3 ^ n + 3) / 4 + 2 ≤ k := by
  let c' : State 3 n → Fin k := fun u => c (sierToHanoi3 u)
  have hc' : IsDominatorColoring (SierpinskiAdj (p := 3) (n := n)) k c' := by
    refine ⟨fun u v hadj => hc.1 _ _ ((hanoi3_iso_sierpinski3 u v).mp hadj), fun v => ?_⟩
    obtain ⟨j, ⟨y, hy⟩, hdom⟩ := hc.2 (sierToHanoi3 v)
    refine ⟨j, ⟨sierToHanoi3 y, by dsimp [c']; rwa [sierToHanoi3_invol]⟩, fun u hu => ?_⟩
    rcases hdom (sierToHanoi3 u) hu with heq | hadj
    · left
      have := congrArg sierToHanoi3 heq
      rwa [sierToHanoi3_invol, sierToHanoi3_invol] at this
    · right
      exact (hanoi3_iso_sierpinski3 v u).mpr hadj
  have hlb := dominator_chromatic_sierpinski_sharp_lower (p := 3) (n := n) (by decide) hn c' hc'
  omega

/-- Exact dominator chromatic number of `S_p^2`: `χ_d(S_p^2) = 2 * p - 1` for ALL `2 ≤ p`. -/
theorem dominator_chromatic_sierpinski_n2_exact {p : Nat} (hp : 2 ≤ p) :
    (∃ c : State p 2 → Fin (2 * p - 1),
      IsDominatorColoring (SierpinskiAdj (p := p) (n := 2)) (2 * p - 1) c) ∧
    (∀ k (c : State p 2 → Fin k),
      IsDominatorColoring (SierpinskiAdj (p := p) (n := 2)) k c → 2 * p - 1 ≤ k) := by
  let d0 : Fin 2 := ⟨0, by decide⟩
  let d1 : Fin 2 := ⟨1, by decide⟩
  constructor
  · by_cases hp2 : p = 2
    · subst hp2
      let c2 : State 2 2 → Fin 3 := fun v =>
        if (v d0).val = 0 then ⟨0, by decide⟩
        else if (v d1).val = 0 then ⟨1, by decide⟩
        else ⟨2, by decide⟩
      have h02 : ∀ x : Nat, x < 2 → x = 0 ∨ x = 1 := fun x hx => by omega
      refine ⟨c2, ?_, ?_⟩
      · intro u v ⟨h, hne, hout, hin⟩
        have hu0 := (u d0).isLt; have hu1 := (u d1).isLt
        have hv0 := (v d0).isLt; have hv1 := (v d1).isLt
        by_cases hh0 : h.val = 0
        · have hh : h = d0 := Fin.ext hh0; subst hh
          have h1eq : (u d1).val = (v d1).val := congrArg Fin.val (hout d1 (by decide))
          have h0ne : (u d0).val ≠ (v d0).val := fun e => hne (Fin.ext e)
          dsimp only [c2]
          rcases h02 (u d0).val hu0 with hu0z | hu0o <;>
          rcases h02 (v d0).val hv0 with hv0z | hv0o <;>
          rcases h02 (u d1).val hu1 with hu1z | hu1o
          all_goals try omega
          · have hv1z : (v d1).val = 0 := h1eq.symm.trans hu1z
            intro hc; have hcv := congrArg Fin.val hc
            simp only [hu0z, hv0o, hv1z, ite_true] at hcv
            have : (0 : Nat) = 1 := hcv; omega
          · have hv1o : (v d1).val = 1 := h1eq.symm.trans hu1o
            intro hc; have hcv := congrArg Fin.val hc
            simp only [hu0z, hv0o, hv1o, ite_true] at hcv
            have : (0 : Nat) = 2 := hcv; omega
          · have hv1z : (v d1).val = 0 := h1eq.symm.trans hu1z
            intro hc; have hcv := congrArg Fin.val hc
            simp only [hu0o, hv0z, hu1z, ite_true] at hcv
            have : (1 : Nat) = 0 := hcv; omega
          · have hv1o : (v d1).val = 1 := h1eq.symm.trans hu1o
            intro hc; have hcv := congrArg Fin.val hc
            simp only [hu0o, hv0z, hu1o, ite_true] at hcv
            have : (2 : Nat) = 0 := hcv; omega
        · have hlth := h.isLt
          have hh : h = d1 := Fin.ext (by dsimp only [d1]; omega); subst hh
          have h0in := hin d0 (by decide)
          have h1ne : (u d1).val ≠ (v d1).val := fun e => hne (Fin.ext e)
          have h0u : (u d0).val = (v d1).val := congrArg Fin.val h0in.1
          have h0v : (v d0).val = (u d1).val := congrArg Fin.val h0in.2
          dsimp only [c2]
          rcases h02 (u d1).val hu1 with hu1z | hu1o <;>
          rcases h02 (v d1).val hv1 with hv1z | hv1o
          all_goals try omega
          · intro hc; have hcv := congrArg Fin.val hc
            simp only [h0u, h0v, hu1z, hv1o, ite_true] at hcv
            have : (1 : Nat) = 0 := hcv; omega
          · intro hc; have hcv := congrArg Fin.val hc
            simp only [h0u, h0v, hu1o, hv1z, ite_true] at hcv
            have : (0 : Nat) = 1 := hcv; omega
      · intro v
        have hv0 := (v d0).isLt; have hv1 := (v d1).isLt
        by_cases h1 : (v d1).val = 0
        · refine ⟨⟨1, by decide⟩, ⟨mkState2 ⟨1, by decide⟩ ⟨0, by decide⟩, by simp [c2, mkState2, d0, d1]⟩, ?_⟩
          intro u hu
          have hu0 := (u d0).isLt; have hu1 := (u d1).isLt
          have hu_eq : (u d0).val = 1 ∧ (u d1).val = 0 := by
            dsimp only [c2] at hu
            have hcv := congrArg Fin.val hu
            rcases h02 (u d0).val hu0 with h0_case | h0_case <;>
            rcases h02 (u d1).val hu1 with h1_case | h1_case
            · simp [h0_case] at hcv
            · simp [h0_case] at hcv
            · exact ⟨h0_case, h1_case⟩
            · simp [h0_case, h1_case] at hcv
          by_cases hv0_1 : (v d0).val = 1
          · left
            have hv0e : (v ⟨0, by decide⟩).val = (u ⟨0, by decide⟩).val := by dsimp only [d0] at *; omega
            have hv1e : (v ⟨1, by decide⟩).val = (u ⟨1, by decide⟩).val := by dsimp only [d1] at *; omega
            exact state2_ext_eq (Fin.ext hv0e) (Fin.ext hv1e)
          · right
            refine ⟨d0, fun e => by have := congrArg Fin.val e; dsimp only [d0] at *; omega,
              fun i hi => by
                have hi_lt := i.isLt
                have hi0 : 0 < i.val := hi
                have hi1 : i = d1 := Fin.ext (by dsimp only [d1]; omega)
                rw [hi1]; dsimp only [d1] at *; exact Fin.ext (by omega),
              fun j hj => absurd hj (Nat.not_lt_zero _)⟩
        · refine ⟨⟨2, by decide⟩, ⟨mkState2 ⟨1, by decide⟩ ⟨1, by decide⟩, by simp [c2, mkState2, d0, d1]⟩, ?_⟩
          intro u hu
          have hu0 := (u d0).isLt; have hu1 := (u d1).isLt
          have hu_eq : (u d0).val = 1 ∧ (u d1).val = 1 := by
            dsimp only [c2] at hu
            have hcv := congrArg Fin.val hu
            rcases h02 (u d0).val hu0 with h0_case | h0_case <;>
            rcases h02 (u d1).val hu1 with h1_case | h1_case
            · simp [h0_case] at hcv
            · simp [h0_case] at hcv
            · simp [h0_case, h1_case] at hcv
            · exact ⟨h0_case, h1_case⟩
          by_cases hv0_1 : (v d0).val = 1
          · left
            have hv0e : (v ⟨0, by decide⟩).val = (u ⟨0, by decide⟩).val := by dsimp only [d0] at *; omega
            have hv1e : (v ⟨1, by decide⟩).val = (u ⟨1, by decide⟩).val := by dsimp only [d1] at *; omega
            exact state2_ext_eq (Fin.ext hv0e) (Fin.ext hv1e)
          · right
            refine ⟨d0, fun e => by have := congrArg Fin.val e; dsimp only [d0] at *; omega,
              fun i hi => by
                have hi_lt := i.isLt
                have hi0 : 0 < i.val := hi
                have hi1 : i = d1 := Fin.ext (by dsimp only [d1]; omega)
                rw [hi1]; dsimp only [d1] at *; exact Fin.ext (by omega),
              fun j hj => absurd hj (Nat.not_lt_zero _)⟩
    · have hp3 : 3 ≤ p := by omega
      let c : State p 2 → Fin (2 * p - 1) := fun v =>
        let x := (v d0).val
        let y := (v d1).val
        if x = y then ⟨(p - 1) + y, by have := (v d1).isLt; omega⟩
        else
          let idx := if x < y then x else x - 1
          ⟨(idx + y % 2) % (p - 1), Nat.lt_of_lt_of_le (Nat.mod_lt _ (by omega)) (by omega)⟩
      refine ⟨c, ?_, ?_⟩
      · intro u v ⟨h, hne, hout, hin⟩
        have hu0 := (u d0).isLt; have hu1 := (u d1).isLt
        have hv0 := (v d0).isLt; have hv1 := (v d1).isLt
        by_cases hh0 : h.val = 0
        · have hh : h = d0 := Fin.ext hh0; subst hh
          have h1eq : (u d1).val = (v d1).val := congrArg Fin.val (hout d1 (by decide))
          have h0ne : (u d0).val ≠ (v d0).val := fun e => hne (Fin.ext e)
          intro hceq; have hval := congrArg Fin.val hceq
          dsimp only [c] at hval
          by_cases hux : (u d0).val = (u d1).val <;> by_cases hvx : (v d0).val = (v d1).val
          · omega
          · simp only [hux, hvx, ite_true, ite_false] at hval
            have := Nat.mod_lt ((if (v d0).val < (v d1).val then (v d0).val else (v d0).val - 1) + (v d1).val % 2) (by omega : 0 < p - 1)
            omega
          · simp only [hux, hvx, ite_true, ite_false] at hval
            have := Nat.mod_lt ((if (u d0).val < (u d1).val then (u d0).val else (u d0).val - 1) + (u d1).val % 2) (by omega : 0 < p - 1)
            omega
          · simp only [hux, hvx, ite_false] at hval
            let iu := if (u d0).val < (u d1).val then (u d0).val else (u d0).val - 1
            let iv := if (v d0).val < (v d1).val then (v d0).val else (v d0).val - 1
            have hiu_lt : iu < p - 1 := by dsimp [iu]; split <;> omega
            have hiv_lt : iv < p - 1 := by dsimp [iv]; split <;> omega
            have hiu_ne : iu ≠ iv := by dsimp [iu, iv]; split <;> split <;> omega
            change (iu + (u d1).val % 2) % (p - 1) = (iv + (v d1).val % 2) % (p - 1) at hval
            rw [← h1eq] at hval
            have heq_i := add_mod_inj_left hiu_lt hiv_lt hval
            exact hiu_ne heq_i
        · have hlth := h.isLt
          have hh : h = d1 := Fin.ext (by dsimp only [d1]; omega); subst hh
          have h0in := hin d0 (by decide)
          have h1ne : (u d1).val ≠ (v d1).val := fun e => hne (Fin.ext e)
          have h0u : (u d0).val = (v d1).val := congrArg Fin.val h0in.1
          have h0v : (v d0).val = (u d1).val := congrArg Fin.val h0in.2
          intro hceq; have hval := congrArg Fin.val hceq
          dsimp [c] at hval
          have hux : (u d0).val ≠ (u d1).val := by omega
          have hvx : (v d0).val ≠ (v d1).val := by omega
          simp only [hux, hvx, ite_false] at hval
          rw [h0u, h0v] at hval
          have hmod_ne : ∀ a b : Nat, a < b → b < p →
              (a + b % 2) % (p - 1) ≠ (b - 1 + a % 2) % (p - 1) := by
            intro a b hab hbp heq_m
            have hlt1 : a + b % 2 < 2 * (p - 1) := by omega
            have hlt2 : b - 1 + a % 2 < 2 * (p - 1) := by omega
            have hmod_case : ∀ t : Nat, t < 2 * (p - 1) → t % (p - 1) = if t < p - 1 then t else t - (p - 1) := by
              intro t ht
              by_cases h1 : t < p - 1
              · simp [h1, Nat.mod_eq_of_lt h1]
              · simp [h1]; rw [Nat.mod_eq_sub_mod (by omega), Nat.mod_eq_of_lt (by omega)]
            rw [hmod_case _ hlt1, hmod_case _ hlt2] at heq_m
            split at heq_m <;> split at heq_m <;> omega
          by_cases hlt : (v d1).val < (u d1).val
          · have hnot : ¬ (u d1).val < (v d1).val := by omega
            simp only [hlt, hnot, ite_true, ite_false] at hval
            exact hmod_ne (v d1).val (u d1).val hlt hu1 hval
          · have hgt : (u d1).val < (v d1).val := by omega
            simp only [hlt, hgt, ite_true, ite_false] at hval
            exact hmod_ne (u d1).val (v d1).val hgt hv1 hval.symm
      · intro v
        let y := v d1
        let j : Fin (2 * p - 1) := ⟨(p - 1) + y.val, by have := y.isLt; omega⟩
        refine ⟨j, ⟨extState y, by dsimp [c, extState]; simp [j]⟩, ?_⟩
        intro u hu
        have hu_eq : u = extState y := by
          have hval := congrArg Fin.val hu
          dsimp [c, j] at hval
          by_cases hux : (u d0).val = (u d1).val
          · simp only [hux, ite_true] at hval
            have h0e : (u ⟨0, by decide⟩).val = y.val := by dsimp only [y, d0, d1] at *; omega
            have h1e : (u ⟨1, by decide⟩).val = y.val := by dsimp only [y, d0, d1] at *; omega
            exact state2_ext_eq (Fin.ext h0e) (Fin.ext h1e)
          · simp only [hux, ite_false] at hval
            have := Nat.mod_lt ((if (u d0).val < (u d1).val then (u d0).val else (u d0).val - 1) + (u d1).val % 2) (by omega : 0 < p - 1)
            omega
        rw [hu_eq]
        by_cases hvy : v d0 = y
        · left; exact state2_ext_eq hvy rfl
        · right
          refine ⟨d0, hvy, fun i hi => ?_, fun j hj => absurd hj (Nat.not_lt_zero _)⟩
          have hi_lt := i.isLt
          have hi0 : 0 < i.val := hi
          have hi1 : i = d1 := Fin.ext (by dsimp only [d1]; omega)
          rw [hi1]; rfl
  · intro k c hc
    have hlb := dominator_chromatic_sierpinski_sharp_lower (p := p) (n := 2) (by omega) (by decide) c hc
    have hdiv : (p ^ 2 + p) / (p + 1) = p := by
      have hfac : p ^ 2 + p = p * (p + 1) := by
        rw [Nat.pow_succ p 1, Nat.pow_one, Nat.mul_add, Nat.mul_one]
      rw [hfac, Nat.mul_div_left p (by omega : 0 < p + 1)]
    rw [hdiv] at hlb
    omega

/-- Exact dominator chromatic number of `H_p^2`: `χ_d(H_p^2) = 2 * p - 1` for ALL `2 ≤ p`. -/
theorem dominator_chromatic_hanoi_n2_exact {p : Nat} (hp : 2 ≤ p) :
    (∃ c : State p 2 → Fin (2 * p - 1),
      IsDominatorColoring (HanoiAdj (p := p) (n := 2)) (2 * p - 1) c) ∧
    (∀ k (c : State p 2 → Fin k),
      IsDominatorColoring (HanoiAdj (p := p) (n := 2)) k c → 2 * p - 1 ≤ k) := by
  let d0 : Fin 2 := ⟨0, by decide⟩
  let d1 : Fin 2 := ⟨1, by decide⟩
  constructor
  · let c : State p 2 → Fin (2 * p - 1) := fun v =>
      let x := (v d0).val
      let y := (v d1).val
      if x = y then ⟨(p - 1) + y, by have := (v d1).isLt; omega⟩
      else ⟨((x + p - y) % p) - 1, by
        have hlt := Nat.mod_lt (x + p - y) (by omega : 0 < p)
        omega⟩
    refine ⟨c, ?_, ?_⟩
    · intro u v hadj
      have hu0 := (u d0).isLt; have hu1 := (u d1).isLt
      have hv0 := (v d0).isLt; have hv1 := (v d1).isLt
      have hmod_pos : ∀ x y : Nat, x < p → y < p → x ≠ y → 1 ≤ (x + p - y) % p := by
        intro x y hx hy hne
        by_cases hxy : y ≤ x
        · have hsub : x + p - y = (x - y) + p := by omega
          rw [hsub, Nat.add_mod_right, Nat.mod_eq_of_lt (by omega)]; omega
        · rw [Nat.mod_eq_of_lt (by omega)]; omega
      have hmod_sub_eq : ∀ x y : Nat, x < p → y < p → x ≠ y →
          (x + p - y) % p = if y < x then x - y else x + p - y := by
        intro x y hx hy hne
        by_cases hxy : y < x
        · have hsub : x + p - y = (x - y) + p := by omega
          rw [hsub, Nat.add_mod_right, Nat.mod_eq_of_lt (by omega)]; simp [hxy]
        · rw [Nat.mod_eq_of_lt (by omega)]; simp [hxy]
      rcases (hanoiAdj2_iff u v).mp hadj with ⟨h1eq, h0ne⟩ | ⟨h0eq, h1ne', ha, hb⟩
      · have h1v : (u d1).val = (v d1).val := congrArg Fin.val h1eq
        have h0v : (u d0).val ≠ (v d0).val := fun e => h0ne (Fin.ext e)
        intro hceq; have hval := congrArg Fin.val hceq
        dsimp [c] at hval
        by_cases hux : (u d0).val = (u d1).val <;> by_cases hvx : (v d0).val = (v d1).val
        · omega
        · simp only [hux, hvx, ite_true, ite_false] at hval
          have := Nat.mod_lt ((v d0).val + p - (v d1).val) (by omega : 0 < p); omega
        · simp only [hux, hvx, ite_true, ite_false] at hval
          have := Nat.mod_lt ((u d0).val + p - (u d1).val) (by omega : 0 < p); omega
        · simp only [hux, hvx, ite_false] at hval
          have hp1 := hmod_pos (u d0).val (u d1).val hu0 hu1 hux
          have hp2 := hmod_pos (v d0).val (v d1).val hv0 hv1 hvx
          have heq_m : ((u d0).val + p - (u d1).val) % p = ((v d0).val + p - (v d1).val) % p := by omega
          rw [hmod_sub_eq _ _ hu0 hu1 hux, hmod_sub_eq _ _ hv0 hv1 hvx] at heq_m
          split at heq_m <;> split at heq_m <;> omega
      · have h0v : (u d0).val = (v d0).val := congrArg Fin.val h0eq
        have hux : (u d0).val ≠ (u d1).val := fun e => ha (Fin.ext e)
        have hvx : (v d0).val ≠ (v d1).val := fun e => hb (Fin.ext e)
        have h1ne : (u d1).val ≠ (v d1).val := fun e => h1ne' (Fin.ext e)
        intro hceq; have hval := congrArg Fin.val hceq
        dsimp [c] at hval
        simp only [hux, hvx, ite_false] at hval
        have hp1 := hmod_pos (u d0).val (u d1).val hu0 hu1 hux
        have hp2 := hmod_pos (v d0).val (v d1).val hv0 hv1 hvx
        have heq_m : ((u d0).val + p - (u d1).val) % p = ((v d0).val + p - (v d1).val) % p := by omega
        rw [hmod_sub_eq _ _ hu0 hu1 hux, hmod_sub_eq _ _ hv0 hv1 hvx] at heq_m
        split at heq_m <;> split at heq_m <;> omega
    · intro v
      let y := v d1
      let j : Fin (2 * p - 1) := ⟨(p - 1) + y.val, by have := y.isLt; omega⟩
      refine ⟨j, ⟨extState y, by dsimp [c, extState]; simp [j]⟩, ?_⟩
      intro u hu
      have hu_eq : u = extState y := by
        have hval := congrArg Fin.val hu
        dsimp [c, j] at hval
        by_cases hux : (u d0).val = (u d1).val
        · simp only [hux, ite_true] at hval
          have h0e : (u ⟨0, by decide⟩).val = y.val := by dsimp only [y, d0, d1] at *; omega
          have h1e : (u ⟨1, by decide⟩).val = y.val := by dsimp only [y, d0, d1] at *; omega
          exact state2_ext_eq (Fin.ext h0e) (Fin.ext h1e)
        · simp only [hux, ite_false] at hval
          have := Nat.mod_lt ((u d0).val + p - (u d1).val) (by omega : 0 < p); omega
      rw [hu_eq]
      by_cases hvy : v d0 = y
      · left; exact state2_ext_eq hvy rfl
      · right; exact (hanoiAdj2_iff v (extState y)).mpr (Or.inl ⟨rfl, hvy⟩)
  · intro k c hc
    have hp1 : 1 ≤ p := by omega
    have hn1 : 1 ≤ (2 : Nat) := by decide
    let z0 : Fin p := ⟨0, hp1⟩
    let domCol : State p 2 → Fin k := fun u => Classical.choose (hc.2 u)
    have hdomCol_spec : ∀ u : State p 2,
        (∃ y, c y = domCol u) ∧ (∀ y, c y = domCol u → ClosedNb (HanoiAdj (p := p) (n := 2)) u y) :=
      fun u => Classical.choose_spec (hc.2 u)
    have hext_uniq : ∀ (a b : Fin p) (y : State p 2),
        ClosedNb (HanoiAdj (p := p) (n := 2)) (extState a) y →
        ClosedNb (HanoiAdj (p := p) (n := 2)) (extState b) y → a = b := by
      intro a b y ha hb
      have hya : y d1 = a := by
        rcases ha with rfl | hadj
        · rfl
        · rcases (hanoiAdj2_iff (extState a) y).mp hadj with ⟨h1, _⟩ | ⟨_, _, hne, _⟩
          · exact h1.symm
          · exact absurd rfl hne
      have hyb : y d1 = b := by
        rcases hb with rfl | hadj
        · rfl
        · rcases (hanoiAdj2_iff (extState b) y).mp hadj with ⟨h1, _⟩ | ⟨_, _, hne, _⟩
          · exact h1.symm
          · exact absurd rfl hne
      exact hya.symm.trans hyb
    let colsK : List (Fin k) := (List.finRange p).map (fun a => c (cliqueDisc0 hp1 hn1 a))
    let restPegs : List (Fin p) := (List.finRange p).erase z0
    let colsE : List (Fin k) := restPegs.map (fun a => domCol (extState a))
    have hK_nd : colsK.Nodup := by
      have gen : ∀ l : List (Fin p), l.Nodup → (l.map (fun a => c (cliqueDisc0 hp1 hn1 a))).Nodup := by
        intro l hl
        induction l with
        | nil => exact List.nodup_nil
        | cons a as ih =>
            have hl' := List.nodup_cons.mp hl
            refine List.nodup_cons.mpr ⟨?_, ih hl'.2⟩
            intro hmem
            obtain ⟨b, hb, hab_col⟩ := List.mem_map.mp hmem
            have hba : b ≠ a := fun e => hl'.1 (e ▸ hb)
            exact hc.1 _ _ (cliqueDisc0_hanoiAdj hp1 hn1 hba) hab_col
      exact gen (List.finRange p) (List.nodup_finRange p)
    have hE_nd : colsE.Nodup := by
      have gen : ∀ l : List (Fin p), l.Nodup → (l.map (fun a => domCol (extState a))).Nodup := by
        intro l hl
        induction l with
        | nil => exact List.nodup_nil
        | cons a as ih =>
            have hl' := List.nodup_cons.mp hl
            refine List.nodup_cons.mpr ⟨?_, ih hl'.2⟩
            intro hmem
            obtain ⟨b, hb, hab_col⟩ := List.mem_map.mp hmem
            have hba : b ≠ a := fun e => hl'.1 (e ▸ hb)
            obtain ⟨y, hy⟩ := (hdomCol_spec (extState a)).1
            have hya := (hdomCol_spec (extState a)).2 y hy
            have hyb := (hdomCol_spec (extState b)).2 y (hy.trans hab_col.symm)
            exact hba (hext_uniq b a y hyb hya)
      exact gen restPegs (nodup_erase_of_nodup (List.nodup_finRange p))
    have hdisj : ∀ j ∈ colsK, j ∉ colsE := by
      intro j hjK hjE
      obtain ⟨a, _, rfl⟩ := List.mem_map.mp hjK
      obtain ⟨b, hb, hcol_eq⟩ := List.mem_map.mp hjE
      have hbz : b ≠ z0 := fun e => not_mem_erase_self_of_nodup (List.nodup_finRange p) (e ▸ hb)
      have hnb_b : ClosedNb (HanoiAdj (p := p) (n := 2)) (extState b) (cliqueDisc0 hp1 hn1 a) :=
        (hdomCol_spec (extState b)).2 (cliqueDisc0 hp1 hn1 a) hcol_eq.symm
      have hnb_z : ClosedNb (HanoiAdj (p := p) (n := 2)) (extState z0) (cliqueDisc0 hp1 hn1 a) := by
        by_cases haz : a = z0
        · left; exact state2_ext_eq (by simp [extState, cliqueDisc0, haz]) (by simp [extState, cliqueDisc0, z0])
        · right; exact (hanoiAdj2_iff (extState z0) (cliqueDisc0 hp1 hn1 a)).mpr
            (Or.inl ⟨by simp [extState, cliqueDisc0, z0], by simp [extState, cliqueDisc0]; exact fun e => haz e.symm⟩)
      exact hbz (hext_uniq b z0 (cliqueDisc0 hp1 hn1 a) hnb_b hnb_z)
    have hall_nd : (colsK ++ colsE).Nodup :=
      List.nodup_append.mpr ⟨hK_nd, hE_nd, fun x hx y hy heq => hdisj x hx (heq ▸ hy)⟩
    have hle_k := nodup_length_le_of_subset (colsK ++ colsE) (List.finRange k) hall_nd (fun _ _ => List.mem_finRange _)
    have hlen_rest : restPegs.length + 1 = p := by
      have := erase_length_of_mem (List.mem_finRange z0)
      simpa [restPegs] using this
    simp only [List.length_append, List.length_map, List.length_finRange, colsK, colsE] at hle_k
    omega

/-! ## Section 1.18: Complete Exact Dominator Chromatic Number `χ_d(S_p^n)` (`1 ≤ p, 1 ≤ n`) and `χ_d(H_3^n)` (`1 ≤ n`) -/

def sierAdjB {p n : Nat} (u v : State p n) : Bool :=
  (List.finRange n).any (fun h =>
    !(u h == v h) &&
    (List.finRange n).all (fun i => !(h.val < i.val) || (u i == v i)) &&
    (List.finRange n).all (fun j => !(j.val < h.val) || ((u j == v h) && (v j == u h))))

theorem sierAdjB_iff {p n : Nat} (u v : State p n) :
    sierAdjB u v = true ↔ SierpinskiAdj u v := by
  simp only [sierAdjB, List.any_eq_true, List.mem_finRange, true_and, Bool.and_eq_true,
    Bool.or_eq_true, List.all_eq_true, Bool.not_eq_true', beq_eq_false_iff_ne, beq_iff_eq]
  constructor
  · rintro ⟨h, ⟨⟨hne, hout⟩, hin⟩⟩
    refine ⟨h, hne, fun i hi => ?_, fun j hj => ?_⟩
    · rcases hout i True.intro with hlt | heq
      · simp only [decide_eq_false_iff_not] at hlt; exact absurd hi hlt
      · exact heq
    · rcases hin j True.intro with hlt | ⟨h1, h2⟩
      · simp only [decide_eq_false_iff_not] at hlt; exact absurd hj hlt
      · exact ⟨h1, h2⟩
  · rintro ⟨h, hne, hout, hin⟩
    refine ⟨h, ⟨⟨hne, fun i _ => ?_⟩, fun j _ => ?_⟩⟩
    · by_cases hi : h.val < i.val
      · exact Or.inr (hout i hi)
      · exact Or.inl (decide_eq_false hi)
    · by_cases hj : j.val < h.val
      · exact Or.inr (hin j hj)
      · exact Or.inl (decide_eq_false hj)

def closedNbSierB {p n : Nat} (u v : State p n) : Bool :=
  (u == v) || sierAdjB u v

theorem closedNbSierB_iff {p n : Nat} (u v : State p n) :
    closedNbSierB u v = true ↔ ClosedNb (SierpinskiAdj (p := p) (n := n)) u v := by
  simp only [closedNbSierB, Bool.or_eq_true, beq_iff_eq, sierAdjB_iff, ClosedNb]

theorem allStates_length_s18 {p : Nat} : ∀ n : Nat, (allStates p n).length = p ^ n
  | 0 => by simp [allStates]
  | n + 1 => by
      have ih := allStates_length_s18 (p := p) n
      have hgen : ∀ l : List (Fin p),
          (l.flatMap (fun a => (allStates p n).map (prependState a))).length = l.length * p ^ n := by
        intro l
        induction l with
        | nil => simp
        | cons a as ihl =>
            simp only [List.flatMap_cons, List.length_append, List.length_map, List.length_cons, ih, ihl]
            rw [Nat.succ_mul]; omega
      simp only [allStates]
      rw [hgen (List.finRange p), List.length_finRange, Nat.pow_succ']

theorem sierpinskiAdj_ext_unique {p n : Nat} (hn : 1 ≤ n) {u v₁ v₂ : State p n}
    (h₁ : ∃ h : Fin n, 0 < h.val ∧ u h ≠ v₁ h ∧ (∀ i, h.val < i.val → u i = v₁ i) ∧
      (∀ j, j.val < h.val → u j = v₁ h ∧ v₁ j = u h))
    (h₂ : ∃ h : Fin n, 0 < h.val ∧ u h ≠ v₂ h ∧ (∀ i, h.val < i.val → u i = v₂ i) ∧
      (∀ j, j.val < h.val → u j = v₂ h ∧ v₂ j = u h)) :
    v₁ = v₂ := by
  obtain ⟨k₁, hk1_pos, hk1_ne, hk1_out, hk1_in⟩ := h₁
  obtain ⟨k₂, hk2_pos, hk2_ne, hk2_out, hk2_in⟩ := h₂
  have hk_eq : k₁ = k₂ := by
    apply Fin.ext
    apply Classical.byContradiction
    intro hval
    cases Nat.lt_or_gt_of_ne hval with
    | inl hlt =>
        have h0_1 := (hk1_in ⟨0, hn⟩ hk1_pos).1
        have h0_2 := (hk2_in ⟨0, hn⟩ hk2_pos).1
        have hk_2 := (hk2_in k₁ hlt).1
        exact hk1_ne (hk_2.trans (h0_2.symm.trans h0_1))
    | inr hgt =>
        have h0_1 := (hk1_in ⟨0, hn⟩ hk1_pos).1
        have h0_2 := (hk2_in ⟨0, hn⟩ hk2_pos).1
        have hk_1 := (hk1_in k₂ hgt).1
        exact hk2_ne (hk_1.trans (h0_1.symm.trans h0_2))
  subst hk_eq
  funext i
  by_cases hlt : i.val < k₁.val
  · exact (hk1_in i hlt).2.trans (hk2_in i hlt).2.symm
  · by_cases heq : i.val = k₁.val
    · have hi : i = k₁ := Fin.ext heq; subst hi
      exact (hk1_in ⟨0, hn⟩ hk1_pos).1.symm.trans (hk2_in ⟨0, hn⟩ hk2_pos).1
    · have hgt : k₁.val < i.val := by omega
      exact (hk1_out i hgt).symm.trans (hk2_out i hgt)

theorem sierpinskiAdj_base_clique_edge_unique {p n : Nat} (hn : 1 ≤ n)
    {x₁ x₂ y₁ y₂ : State p n}
    (hx_tail : ∀ i : Fin n, 0 < i.val → x₁ i = x₂ i)
    (hy_tail : ∀ i : Fin n, 0 < i.val → y₁ i = y₂ i)
    (hdiff : ∃ i : Fin n, 0 < i.val ∧ x₁ i ≠ y₁ i)
    (hadj1 : SierpinskiAdj x₁ y₁) (hadj2 : SierpinskiAdj x₂ y₂) :
    x₁ = x₂ ∧ y₁ = y₂ := by
  obtain ⟨h₁, hne1, hout1, hin1⟩ := hadj1
  obtain ⟨h₂, hne2, hout2, hin2⟩ := hadj2
  have hh1_pos : 0 < h₁.val := by
    obtain ⟨i, hi_pos, hi_ne⟩ := hdiff
    by_cases hz : h₁.val = 0
    · exact absurd (hout1 i (by omega)) hi_ne
    · omega
  have hh2_pos : 0 < h₂.val := by
    obtain ⟨i, hi_pos, hi_ne⟩ := hdiff
    by_cases hz : h₂.val = 0
    · have hi2 : x₂ i = y₂ i := hout2 i (by omega)
      exact absurd ((hx_tail i hi_pos).trans (hi2.trans (hy_tail i hi_pos).symm)) hi_ne
    · omega
  have hh_eq : h₁ = h₂ := by
    apply Fin.ext
    apply Classical.byContradiction
    intro hne
    cases Nat.lt_or_gt_of_ne hne with
    | inl hlt =>
        have hxy1 : x₁ h₂ = y₁ h₂ := hout1 h₂ hlt
        exact hne2 ((hx_tail h₂ hh2_pos).symm.trans (hxy1.trans (hy_tail h₂ hh2_pos)))
    | inr hgt =>
        have hxy2 : x₂ h₁ = y₂ h₁ := hout2 h₁ hgt
        exact hne1 ((hx_tail h₁ hh1_pos).trans (hxy2.trans (hy_tail h₁ hh1_pos).symm))
  subst hh_eq
  have hx0 : x₁ ⟨0, hn⟩ = x₂ ⟨0, hn⟩ := by
    have h1 := (hin1 ⟨0, hn⟩ hh1_pos).1
    have h2 := (hin2 ⟨0, hn⟩ hh1_pos).1
    exact h1.trans ((hy_tail h₁ hh1_pos).trans h2.symm)
  have hy0 : y₁ ⟨0, hn⟩ = y₂ ⟨0, hn⟩ := by
    have h1 := (hin1 ⟨0, hn⟩ hh1_pos).2
    have h2 := (hin2 ⟨0, hn⟩ hh1_pos).2
    exact h1.trans ((hx_tail h₁ hh1_pos).trans h2.symm)
  constructor <;> funext i <;> by_cases hi : i.val = 0
  · exact (congrArg x₁ (Fin.ext hi)).trans (hx0.trans (congrArg x₂ (Fin.ext hi)).symm)
  · exact hx_tail i (by omega)
  · exact (congrArg y₁ (Fin.ext hi)).trans (hy0.trans (congrArg y₂ (Fin.ext hi)).symm)
  · exact hy_tail i (by omega)

def replace0 {p n : Nat} (u : State p n) (a : Fin p) : State p n :=
  fun i => if i.val = 0 then a else u i

theorem replace0_eq {p n : Nat} (u : State p n) (v : State p n) (hv : ∀ i : Fin n, 0 < i.val → u i = v i) (hn : 1 ≤ n) :
    replace0 u (v ⟨0, hn⟩) = v := by
  funext i
  by_cases hi : i.val = 0
  · simp only [replace0, hi, ite_true]; exact congrArg v (Fin.ext hi.symm)
  · simp [replace0, hi, hv i (by omega)]

theorem replace0_adj {p n : Nat} (u v₁ v₂ : State p n) (hn : 1 ≤ n)
    (hv1 : ∀ i : Fin n, 0 < i.val → u i = v₁ i)
    (hv2 : ∀ i : Fin n, 0 < i.val → u i = v₂ i) (hne : v₁ ≠ v₂) :
    SierpinskiAdj v₁ v₂ := by
  have h0ne : v₁ ⟨0, hn⟩ ≠ v₂ ⟨0, hn⟩ := fun h0 => hne (by
    funext i
    by_cases hi : i.val = 0
    · exact (congrArg v₁ (Fin.ext hi)).trans (h0.trans (congrArg v₂ (Fin.ext hi)).symm)
    · exact (hv1 i (by omega)).symm.trans (hv2 i (by omega)))
  refine ⟨⟨0, hn⟩, h0ne, fun i hi => ?_, fun j hj => absurd hj (Nat.not_lt_zero _)⟩
  exact (hv1 i hi).symm.trans (hv2 i hi)

theorem sierpinski_closedNb_card_le {p n : Nat} (hn : 1 ≤ n) (u : State p n) :
    ((allStates p n).filter (fun v => closedNbSierB u v)).length ≤ p + 1 := by
  let L := (allStates p n).filter (fun v => closedNbSierB u v)
  have hL_nd : L.Nodup := nodup_filter_fin _ (allStates p n) (allStates_nodup n)
  let base := (List.finRange p).map (replace0 u)
  by_cases hex : ∃ vext : State p n, ∃ h : Fin n, 0 < h.val ∧ u h ≠ vext h ∧
      (∀ i, h.val < i.val → u i = vext i) ∧ (∀ j, j.val < h.val → u j = vext h ∧ vext j = u h)
  · obtain ⟨vext, hvext⟩ := hex
    have hsub : ∀ v ∈ L, v ∈ vext :: base := fun v hv => by
      have hnb := (closedNbSierB_iff u v).mp (List.mem_filter.mp hv).2
      rcases hnb with rfl | ⟨h, hne, hout, hin⟩
      · refine List.mem_cons_of_mem _ (List.mem_map.mpr ⟨u ⟨0, hn⟩, List.mem_finRange _, ?_⟩)
        exact replace0_eq u u (fun _ _ => rfl) hn
      · by_cases hz : h.val = 0
        · refine List.mem_cons_of_mem _ (List.mem_map.mpr ⟨v ⟨0, hn⟩, List.mem_finRange _, ?_⟩)
          exact replace0_eq u v (fun i hi => hout i (by omega)) hn
        · exact List.mem_cons.mpr (Or.inl (sierpinskiAdj_ext_unique hn ⟨h, by omega, hne, hout, hin⟩ hvext))
    have hle := nodup_length_le_of_subset L (vext :: base) hL_nd hsub
    simp only [List.length_cons, List.length_map, List.length_finRange, base] at hle
    exact hle
  · have hsub : ∀ v ∈ L, v ∈ base := fun v hv => by
      have hnb := (closedNbSierB_iff u v).mp (List.mem_filter.mp hv).2
      rcases hnb with rfl | ⟨h, hne, hout, hin⟩
      · exact List.mem_map.mpr ⟨u ⟨0, hn⟩, List.mem_finRange _, replace0_eq u u (fun _ _ => rfl) hn⟩
      · by_cases hz : h.val = 0
        · exact List.mem_map.mpr ⟨v ⟨0, hn⟩, List.mem_finRange _, replace0_eq u v (fun i hi => hout i (by omega)) hn⟩
        · exact absurd ⟨v, h, by omega, hne, hout, hin⟩ hex
    have hle := nodup_length_le_of_subset L base hL_nd hsub
    simp only [List.length_map, List.length_finRange, base] at hle
    dsimp only [L] at hle
    omega

theorem sierpinski_dom_class_card_le_two {p n k : Nat} (hn : 1 ≤ n)
    (c : State p n → Fin k) (hc : IsProperColoring (SierpinskiAdj (p := p) (n := n)) k c)
    (w : State p n) (j : Fin k) (hdom : ∀ y, c y = j → ClosedNb (SierpinskiAdj (p := p) (n := n)) w y) :
    ((allStates p n).filter (fun y => c y == j)).length ≤ 2 := by
  let L := (allStates p n).filter (fun y => c y == j)
  have hL_nd : L.Nodup := nodup_filter_fin _ (allStates p n) (allStates_nodup n)
  apply Classical.byContradiction
  intro hgt
  have hge3 : 3 ≤ L.length := by dsimp only [L]; omega
  obtain ⟨y₁, y₂, y₃, rest, hLeq⟩ : ∃ y₁ y₂ y₃ rest, L = y₁ :: y₂ :: y₃ :: rest := by
    cases h1 : L with
    | nil => simp [h1] at hge3
    | cons a l1 =>
        cases h2 : l1 with
        | nil => simp [h1, h2] at hge3
        | cons b l2 =>
            cases h3 : l2 with
            | nil => simp [h1, h2, h3] at hge3
            | cons d rest => exact ⟨a, b, d, rest, rfl⟩
  have hnd3 : y₁ ≠ y₂ ∧ y₁ ≠ y₃ ∧ y₂ ≠ y₃ := by
    rw [hLeq] at hL_nd
    have ha := List.nodup_cons.mp hL_nd
    have hb := List.nodup_cons.mp ha.2
    exact ⟨fun e => ha.1 (e ▸ List.mem_cons_self ..),
      fun e => ha.1 (e ▸ List.mem_cons_of_mem _ (List.mem_cons_self ..)),
      fun e => hb.1 (e ▸ List.mem_cons_self ..)⟩
  have hcol : c y₁ = j ∧ c y₂ = j ∧ c y₃ = j := by
    have hm : ∀ x ∈ L, c x = j := fun x hx => beq_iff_eq.mp (List.mem_filter.mp hx).2
    rw [hLeq] at hm
    exact ⟨hm y₁ (List.mem_cons_self ..),
      hm y₂ (List.mem_cons_of_mem _ (List.mem_cons_self ..)),
      hm y₃ (List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (List.mem_cons_self ..)))⟩
  have split_nb : ∀ y, c y = j → (∀ i : Fin n, 0 < i.val → w i = y i) ∨
      (∃ h : Fin n, 0 < h.val ∧ w h ≠ y h ∧ (∀ i, h.val < i.val → w i = y i) ∧
        (∀ l, l.val < h.val → w l = y h ∧ y l = w h)) := by
    intro y hy
    rcases hdom y hy with rfl | ⟨h, hne, hout, hin⟩
    · left; intro _ _; rfl
    · by_cases hz : h.val = 0
      · left; intro i hi; exact hout i (by omega)
      · right; exact ⟨h, by omega, hne, hout, hin⟩
  have not_two_base : ∀ a b, a ≠ b → c a = j → c b = j →
      (∀ i : Fin n, 0 < i.val → w i = a i) → (∀ i : Fin n, 0 < i.val → w i = b i) → False := by
    intro a b hab ha hb hba hbb
    exact hc a b (replace0_adj w a b hn hba hbb hab) (ha.trans hb.symm)
  rcases split_nb y₁ hcol.1 with hb1 | he1 <;> rcases split_nb y₂ hcol.2.1 with hb2 | he2
  · exact not_two_base y₁ y₂ hnd3.1 hcol.1 hcol.2.1 hb1 hb2
  · rcases split_nb y₃ hcol.2.2 with hb3 | he3
    · exact not_two_base y₁ y₃ hnd3.2.1 hcol.1 hcol.2.2 hb1 hb3
    · exact hnd3.2.2 (sierpinskiAdj_ext_unique hn he2 he3)
  · rcases split_nb y₃ hcol.2.2 with hb3 | he3
    · exact not_two_base y₂ y₃ hnd3.2.2 hcol.2.1 hcol.2.2 hb2 hb3
    · exact hnd3.2.1 (sierpinskiAdj_ext_unique hn he1 he3)
  · exact hnd3.1 (sierpinskiAdj_ext_unique hn he1 he2)

theorem sierpinski_dom_class_two_unique_dom {p n k : Nat} (hn : 1 ≤ n)
    (c : State p n → Fin k) (hc : IsProperColoring (SierpinskiAdj (p := p) (n := n)) k c)
    {a b w₁ w₂ : State p n} {j : Fin k} (hab : a ≠ b) (hca : c a = j) (hcb : c b = j)
    (hw1 : ∀ y, c y = j → ClosedNb (SierpinskiAdj (p := p) (n := n)) w₁ y)
    (hw2 : ∀ y, c y = j → ClosedNb (SierpinskiAdj (p := p) (n := n)) w₂ y) :
    w₁ = w₂ := by
  have hab_diff : ∃ i : Fin n, 0 < i.val ∧ a i ≠ b i := by
    apply Classical.byContradiction
    intro hno
    have htail : ∀ i : Fin n, 0 < i.val → a i = b i := fun i hi =>
      Classical.byContradiction (fun e => hno ⟨i, hi, e⟩)
    exact hc a b (replace0_adj a a b hn (fun _ _ => rfl) htail hab) (hca.trans hcb.symm)
  have hnb_classify : ∀ w, (∀ y, c y = j → ClosedNb (SierpinskiAdj (p := p) (n := n)) w y) →
      ((∀ i : Fin n, 0 < i.val → w i = a i) ∧ SierpinskiAdj w b) ∨
      ((∀ i : Fin n, 0 < i.val → w i = b i) ∧ SierpinskiAdj w a) := by
    intro w hw
    have ha_nb := hw a hca
    have hb_nb := hw b hcb
    have class_one : ∀ y, ClosedNb (SierpinskiAdj (p := p) (n := n)) w y →
        (∀ i : Fin n, 0 < i.val → w i = y i) ∨
        (∃ h : Fin n, 0 < h.val ∧ w h ≠ y h ∧ (∀ i, h.val < i.val → w i = y i) ∧
          (∀ l, l.val < h.val → w l = y h ∧ y l = w h)) := by
      intro y hy
      rcases hy with rfl | ⟨h, hne, hout, hin⟩
      · left; exact fun _ _ => rfl
      · by_cases hz : h.val = 0
        · left; exact fun i hi => hout i (by omega)
        · right; exact ⟨h, by omega, hne, hout, hin⟩
    rcases class_one a ha_nb with hta | hea
    · rcases class_one b hb_nb with htb | heb
      · exfalso
        exact hc a b (replace0_adj w a b hn hta htb hab) (hca.trans hcb.symm)
      · obtain ⟨h, _, hne, hout, hin⟩ := heb
        exact Or.inl ⟨hta, ⟨h, hne, hout, hin⟩⟩
    · rcases class_one b hb_nb with htb | heb
      · obtain ⟨h, _, hne, hout, hin⟩ := hea
        exact Or.inr ⟨htb, ⟨h, hne, hout, hin⟩⟩
      · exfalso
        exact hab (sierpinskiAdj_ext_unique hn hea heb)
  rcases hnb_classify w₁ hw1 with ⟨ht1, had1⟩ | ⟨ht1, had1⟩ <;>
  rcases hnb_classify w₂ hw2 with ⟨ht2, had2⟩ | ⟨ht2, had2⟩
  · have hdiff1 : ∃ i : Fin n, 0 < i.val ∧ w₁ i ≠ b i := by
      obtain ⟨i, hi, he⟩ := hab_diff
      exact ⟨i, hi, fun e => he ((ht1 i hi).symm.trans e)⟩
    exact (sierpinskiAdj_base_clique_edge_unique hn (fun i hi => (ht1 i hi).trans (ht2 i hi).symm)
      (fun _ _ => rfl) hdiff1 had1 had2).1
  · exfalso
    have hdiff1 : ∃ i : Fin n, 0 < i.val ∧ w₁ i ≠ b i := by
      obtain ⟨i, hi, he⟩ := hab_diff
      exact ⟨i, hi, fun e => he ((ht1 i hi).symm.trans e)⟩
    have hcross := sierpinskiAdj_base_clique_edge_unique hn
      ht1 (fun i hi => (ht2 i hi).symm) hdiff1 had1 (sierpinskiAdj_symm had2)
    exact hc a b (hcross.1 ▸ had1) (hca.trans hcb.symm)
  · exfalso
    have hdiff1 : ∃ i : Fin n, 0 < i.val ∧ w₁ i ≠ a i := by
      obtain ⟨i, hi, he⟩ := hab_diff
      exact ⟨i, hi, fun e => he ((ht1 i hi).symm.trans e).symm⟩
    have hcross := sierpinskiAdj_base_clique_edge_unique hn
      ht1 (fun i hi => (ht2 i hi).symm) hdiff1 had1 (sierpinskiAdj_symm had2)
    exact hc b a (hcross.1 ▸ had1) (hcb.trans hca.symm)
  · have hdiff1 : ∃ i : Fin n, 0 < i.val ∧ w₁ i ≠ a i := by
      obtain ⟨i, hi, he⟩ := hab_diff
      exact ⟨i, hi, fun e => he ((ht1 i hi).symm.trans e).symm⟩
    exact (sierpinskiAdj_base_clique_edge_unique hn (fun i hi => (ht1 i hi).trans (ht2 i hi).symm)
      (fun _ _ => rfl) hdiff1 had1 had2).1

theorem sum_filter_eq_length {α β : Type} [DecidableEq β] (xs : List α) (ys : List β) (g : α → β)
    (hnd : ys.Nodup) (hcov : ∀ x ∈ xs, g x ∈ ys) :
    (ys.map (fun y => (xs.filter (fun x => decide (g x = y))).length)).sum = xs.length := by
  induction xs with
  | nil =>
      simp only [List.length_nil, List.filter_nil]
      clear hnd hcov
      induction ys with
      | nil => rfl
      | cons _ ts ih =>
          simp only [List.map_cons, List.sum_cons]
          omega
  | cons a as ih =>
      have hcov_as : ∀ x ∈ as, g x ∈ ys := fun x hx => hcov x (List.mem_cons_of_mem _ hx)
      have ha_in := hcov a (List.mem_cons_self ..)
      have iha := ih hcov_as
      have hstep : ∀ zs : List β, zs.Nodup → g a ∈ zs →
          (zs.map (fun y => ((a :: as).filter (fun x => decide (g x = y))).length)).sum =
          1 + (zs.map (fun y => (as.filter (fun x => decide (g x = y))).length)).sum := by
        intro zs hzs ha_zs
        induction zs with
        | nil => cases ha_zs
        | cons y ys' ihy =>
            have hzs' := List.nodup_cons.mp hzs
            by_cases hya : g a = y
            · have hnot : g a ∉ ys' := hya ▸ hzs'.1
              have hsame : ys'.map (fun z => ((a :: as).filter (fun x => decide (g x = z))).length) =
                  ys'.map (fun z => (as.filter (fun x => decide (g x = z))).length) := by
                apply List.map_congr_left
                intro z hz
                have hne : g a ≠ z := fun e => hnot (e ▸ hz)
                rw [List.filter_cons]; simp [hne]
              simp only [List.map_cons, List.sum_cons]
              have hft : ((a :: as).filter (fun x => decide (g x = y))).length =
                  1 + (as.filter (fun x => decide (g x = y))).length := by
                rw [List.filter_cons]; simp [hya, List.length_cons]; omega
              rw [hft, hsame]
              omega
            · have ha_ys' : g a ∈ ys' := by
                cases List.mem_cons.mp ha_zs with | inl h => exact absurd h hya | inr h => exact h
              have ihy' := ihy hzs'.2 ha_ys'
              have hff : (a :: as).filter (fun x => decide (g x = y)) =
                  as.filter (fun x => decide (g x = y)) := by
                rw [List.filter_cons]; simp [hya]
              simp only [List.map_cons, List.sum_cons]
              rw [hff, ihy']
              omega
      rw [List.length_cons, hstep ys hnd ha_in, iha]
      omega

theorem sum_map_le_const_mul {α : Type} (l : List α) (f : α → Nat) (M : Nat) (h : ∀ x ∈ l, f x ≤ M) :
    (l.map f).sum ≤ M * l.length := by
  induction l with
  | nil => simp
  | cons x xs ih =>
      simp only [List.map_cons, List.sum_cons, List.length_cons]
      have hx := h x (List.mem_cons_self ..)
      have hxs := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
      rw [Nat.mul_succ]; omega

theorem sum_map_ge_const_mul {α : Type} (l : List α) (f : α → Nat) (M : Nat) (h : ∀ x ∈ l, M ≤ f x) :
    M * l.length ≤ (l.map f).sum := by
  induction l with
  | nil => simp
  | cons x xs ih =>
      simp only [List.map_cons, List.sum_cons, List.length_cons]
      have hx := h x (List.mem_cons_self ..)
      have hxs := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
      rw [Nat.mul_succ]; omega

theorem filter_flatMap_length {α β : Type} (l : List α) (g : α → List β) (p : β → Bool) :
    ((l.flatMap g).filter p).length = (l.map (fun x => ((g x).filter p).length)).sum := by
  induction l with
  | nil => simp
  | cons x xs ih =>
      simp only [List.flatMap_cons, List.filter_append, List.length_append, List.map_cons, List.sum_cons, ih]

theorem find?_some_filter_mem {α : Type} {l : List α} {p : α → Bool} {w : α} (h : l.find? p = some w) :
    w ∈ l ∧ p w = true := by
  induction l with
  | nil => simp at h
  | cons x xs ih =>
      simp only [List.find?] at h
      by_cases hx : p x = true
      · simp only [hx] at h
        cases h
        exact ⟨List.mem_cons_self .., hx⟩
      · have hfx : p x = false := Bool.eq_false_iff.mpr hx
        simp only [hfx] at h
        obtain ⟨hm, hp⟩ := ih h
        exact ⟨List.mem_cons_of_mem _ hm, hp⟩

theorem filter_add_not_len {α : Type} (l : List α) (p : α → Bool) :
    (l.filter p).length + (l.filter (fun x => !p x)).length = l.length := by
  induction l with
  | nil => simp
  | cons a as ih =>
      by_cases ha : p a = true
      · have hf1 : (a :: as).filter p = a :: as.filter p := by rw [List.filter_cons]; simp [ha]
        have hf2 : (a :: as).filter (fun x => !p x) = as.filter (fun x => !p x) := by rw [List.filter_cons]; simp [ha]
        rw [hf1, hf2, List.length_cons, List.length_cons]; omega
      · have hfa : p a = false := Bool.eq_false_iff.mpr ha
        have hf1 : (a :: as).filter p = as.filter p := by rw [List.filter_cons]; simp [hfa]
        have hf2 : (a :: as).filter (fun x => !p x) = a :: as.filter (fun x => !p x) := by rw [List.filter_cons]; simp [hfa]
        rw [hf1, hf2, List.length_cons, List.length_cons]; omega

/-- Sharp lower bound for `n ≥ 3, p ≥ 2`: `γ(S_p^n) + p ≤ χ_d(S_p^n)`. -/
theorem dominator_chromatic_sierpinski_ge_three_lower {p n k : Nat} (hp : 2 ≤ p) (hn : 3 ≤ n)
    (c : State p n → Fin k) (hc : IsDominatorColoring (SierpinskiAdj (p := p) (n := n)) k c) :
    (p ^ n + p) / (p + 1) + p ≤ k := by
  have hp1 : 1 ≤ p := by omega
  have hn1 : 1 ≤ n := by omega
  apply Classical.byContradiction
  intro hlt
  have hk_le : k ≤ (p ^ n + p) / (p + 1) + p - 1 := by omega
  let V := allStates p n
  have hV_nd : V.Nodup := allStates_nodup n
  have hV_len : V.length = p ^ n := allStates_length n
  have hc_proper : IsProperColoring (SierpinskiAdj (p := p) (n := n)) k c := hc.1
  let isDomCol : Fin k → Bool := fun j =>
    (V.any (fun v => V.all (fun y => !(c y == j) || closedNbSierB v y))) &&
    (V.any (fun y => c y == j))
  have isDomCol_iff : ∀ j : Fin k, isDomCol j = true ↔
      (∃ v, ∀ y, c y = j → ClosedNb (SierpinskiAdj (p := p) (n := n)) v y) ∧ (∃ y, c y = j) := by
    intro j
    simp only [isDomCol, Bool.and_eq_true, List.any_eq_true, List.all_eq_true,
      Bool.or_eq_true, Bool.not_eq_true', beq_eq_false_iff_ne, beq_iff_eq]
    constructor
    · rintro ⟨⟨v, _, hv⟩, ⟨y, _, hy⟩⟩
      refine ⟨⟨v, fun u hu => ?_⟩, ⟨y, hy⟩⟩
      rcases hv u (allStates_complete n u) with hne | hnb
      · exact absurd hu hne
      · exact (closedNbSierB_iff v u).mp hnb
    · rintro ⟨⟨v, hv⟩, ⟨y, hy⟩⟩
      refine ⟨⟨v, allStates_complete n v, fun u _ => ?_⟩, ⟨y, allStates_complete n y, hy⟩⟩
      by_cases hu : c u = j
      · exact Or.inr ((closedNbSierB_iff v u).mpr (hv u hu))
      · exact Or.inl hu
  let D := (List.finRange k).filter isDomCol
  let U := (List.finRange k).filter (fun j => !isDomCol j)
  have hD_nd : D.Nodup := nodup_filter_fin isDomCol _ (List.nodup_finRange k)
  have hU_nd : U.Nodup := nodup_filter_fin (fun j => !isDomCol j) _ (List.nodup_finRange k)
  have hDU_len : D.length + U.length = k := by
    have hsum := filter_add_not_len (List.finRange k) isDomCol
    simpa [List.length_finRange, D, U] using hsum
  let classLen : Fin k → Nat := fun j => (V.filter (fun y => c y == j)).length
  let D1 := D.filter (fun j => classLen j == 1)
  let D2 := D.filter (fun j => !(classLen j == 1))
  have hD1_nd : D1.Nodup := nodup_filter_fin _ D hD_nd
  have hD2_nd : D2.Nodup := nodup_filter_fin _ D hD_nd
  have hD12_len : D1.length + D2.length = D.length :=
    filter_add_not_len D (fun j => classLen j == 1)
  have hD_card_ge1 : ∀ j ∈ D, 1 ≤ classLen j := fun j hj => by
    obtain ⟨_, ⟨y, hy⟩⟩ := (isDomCol_iff j).mp (List.mem_filter.mp hj).2
    have hy_in : y ∈ V.filter (fun z => c z == j) :=
      List.mem_filter.mpr ⟨allStates_complete n y, beq_iff_eq.mpr hy⟩
    cases hfl : V.filter (fun z => c z == j) with
    | nil => rw [hfl] at hy_in; cases hy_in
    | cons _ _ => simp only [classLen, hfl, List.length_cons]; omega
  have hD_card_le2 : ∀ j ∈ D, classLen j ≤ 2 := fun j hj => by
    obtain ⟨⟨w, hw⟩, _⟩ := (isDomCol_iff j).mp (List.mem_filter.mp hj).2
    exact sierpinski_dom_class_card_le_two hn1 c hc_proper w j hw
  -- Bound 1: γ(S_p^n) ≤ D.length
  let pickDom : List (State p n) := D.filterMap (fun j => V.find? (fun y => c y == j))
  have hpick_dom : IsDomList (SierpinskiAdj (p := p) (n := n)) pickDom := fun v => by
    obtain ⟨j, ⟨y₀, hy0⟩, hdom_v⟩ := hc.2 v
    have hj_D : j ∈ D := List.mem_filter.mpr ⟨List.mem_finRange j, (isDomCol_iff j).mpr ⟨⟨v, hdom_v⟩, ⟨y₀, hy0⟩⟩⟩
    have hex_w : ∃ w, V.find? (fun y => c y == j) = some w := by
      cases hf : V.find? (fun y => c y == j) with
      | some w => exact ⟨w, rfl⟩
      | none =>
          exfalso
          have hbad := find?_eq_none_prop (fun y => c y == j) hf y₀ (allStates_complete n y₀)
          simp [hy0] at hbad
    obtain ⟨w, hw⟩ := hex_w
    have hw_col : c w = j := beq_iff_eq.mp (find?_some_filter_mem hw).2
    have hw_in : w ∈ pickDom := List.mem_filterMap.mpr ⟨j, hj_D, hw⟩
    exact ⟨w, hw_in, closedNb_symm sierpinskiAdj_symm (hdom_v w hw_col)⟩
  have hgam_le : (p ^ n + p) / (p + 1) ≤ D.length := by
    have h1 := (domination_sierpinski_exact hp1 hn1).2 pickDom hpick_dom
    have h2 : pickDom.length ≤ D.length := List.length_filterMap_le _ _
    omega
  -- Bound 2: p^n ≤ (p + 1) * D1.length + D2.length
  let domOfV : State p n → Fin k := fun v => Classical.choose (hc.2 v)
  have hdomOfV_D : ∀ v ∈ V, domOfV v ∈ D := fun v _ => by
    have hsp := Classical.choose_spec (hc.2 v)
    exact List.mem_filter.mpr ⟨List.mem_finRange _, (isDomCol_iff (domOfV v)).mpr ⟨⟨v, hsp.2⟩, hsp.1⟩⟩
  have hpart_V : (D.map (fun j => (V.filter (fun v => decide (domOfV v = j))).length)).sum = p ^ n := by
    rw [sum_filter_eq_length V D domOfV hD_nd hdomOfV_D, hV_len]
  have hsplit_sum : (D.map (fun j => (V.filter (fun v => decide (domOfV v = j))).length)).sum =
      (D1.map (fun j => (V.filter (fun v => decide (domOfV v = j))).length)).sum +
      (D2.map (fun j => (V.filter (fun v => decide (domOfV v = j))).length)).sum := by
    have gen : ∀ l : List (Fin k), ∀ g : Fin k → Nat,
        (l.map g).sum = ((l.filter (fun j => classLen j == 1)).map g).sum +
        ((l.filter (fun j => !(classLen j == 1))).map g).sum := by
      intro l g
      induction l with
      | nil => simp
      | cons a as ih =>
          by_cases ha : (classLen a == 1) = true
          · have hf1 : (a :: as).filter (fun j => classLen j == 1) = a :: as.filter (fun j => classLen j == 1) := by
              rw [List.filter_cons]; simp [ha]
            have hf2 : (a :: as).filter (fun j => !(classLen j == 1)) = as.filter (fun j => !(classLen j == 1)) := by
              rw [List.filter_cons]; simp [ha]
            simp only [List.map_cons, List.sum_cons]
            rw [hf1, hf2, List.map_cons, List.sum_cons, ih]; omega
          · have hfa : (classLen a == 1) = false := Bool.eq_false_iff.mpr ha
            have hf1 : (a :: as).filter (fun j => classLen j == 1) = as.filter (fun j => classLen j == 1) := by
              rw [List.filter_cons]; simp [hfa]
            have hf2 : (a :: as).filter (fun j => !(classLen j == 1)) = a :: as.filter (fun j => !(classLen j == 1)) := by
              rw [List.filter_cons]; simp [hfa]
            simp only [List.map_cons, List.sum_cons]
            rw [hf1, hf2, List.map_cons, List.sum_cons, ih]; omega
    exact gen D (fun j => (V.filter (fun v => decide (domOfV v = j))).length)
  have hD1_dom_le : ∀ j ∈ D1, (V.filter (fun v => decide (domOfV v = j))).length ≤ p + 1 := fun j hj => by
    have hjD : j ∈ D := (List.mem_filter.mp hj).1
    obtain ⟨_, ⟨y, hy⟩⟩ := (isDomCol_iff j).mp (List.mem_filter.mp hjD).2
    have hnd_L : (V.filter (fun v => decide (domOfV v = j))).Nodup := nodup_filter_fin _ V hV_nd
    have hsub : ∀ v ∈ V.filter (fun v => decide (domOfV v = j)),
        v ∈ V.filter (fun v => closedNbSierB y v) := fun v hv => by
      have heq : domOfV v = j := of_decide_eq_true (List.mem_filter.mp hv).2
      have hnb_vy : ClosedNb (SierpinskiAdj (p := p) (n := n)) v y :=
        (Classical.choose_spec (hc.2 v)).2 y (hy.trans heq.symm)
      exact List.mem_filter.mpr ⟨allStates_complete n v,
        (closedNbSierB_iff y v).mpr (closedNb_symm sierpinskiAdj_symm hnb_vy)⟩
    have hle := nodup_length_le_of_subset _ _ hnd_L hsub
    exact Nat.le_trans hle (sierpinski_closedNb_card_le hn1 y)
  have hD2_dom_le : ∀ j ∈ D2, (V.filter (fun v => decide (domOfV v = j))).length ≤ 1 := fun j hj => by
    have hflt := List.mem_filter.mp hj
    have hjD : j ∈ D := hflt.1
    have hlen_ge1 := hD_card_ge1 j hjD
    have hlen_le2 := hD_card_le2 j hjD
    have hne1 : classLen j ≠ 1 := by
      have hbf := hflt.2
      simp only [Bool.not_eq_true', beq_eq_false_iff_ne] at hbf
      exact hbf
    have hlen2 : classLen j = 2 := by omega
    dsimp only [classLen] at hlen2
    obtain ⟨a, b, rest, hfeq⟩ : ∃ a b rest, V.filter (fun y => c y == j) = a :: b :: rest := by
      cases hf1 : V.filter (fun y => c y == j) with
      | nil => simp [hf1] at hlen2
      | cons x l1 =>
          cases hf2 : l1 with
          | nil => simp [hf1, hf2] at hlen2
          | cons y rest => exact ⟨x, y, rest, rfl⟩
    have hL_nd : (V.filter (fun y => c y == j)).Nodup := nodup_filter_fin _ V hV_nd
    rw [hfeq] at hL_nd
    have hab : a ≠ b := fun e => (List.nodup_cons.mp hL_nd).1 (e ▸ List.mem_cons_self ..)
    have ha_mem : a ∈ V.filter (fun y => c y == j) := by rw [hfeq]; exact List.mem_cons_self ..
    have hb_mem : b ∈ V.filter (fun y => c y == j) := by
      rw [hfeq]; exact List.mem_cons_of_mem _ (List.mem_cons_self ..)
    have hca : c a = j := beq_iff_eq.mp (List.mem_filter.mp ha_mem).2
    have hcb : c b = j := beq_iff_eq.mp (List.mem_filter.mp hb_mem).2
    have hLdom_nd : (V.filter (fun v => decide (domOfV v = j))).Nodup := nodup_filter_fin _ V hV_nd
    cases hL : V.filter (fun v => decide (domOfV v = j)) with
    | nil => simp
    | cons w₁ lrest =>
        cases hL2 : lrest with
        | nil => simp
        | cons w₂ _ =>
            have hw1_in : w₁ ∈ V.filter (fun v => decide (domOfV v = j)) := by
              rw [hL]; exact List.mem_cons_self ..
            have hw2_in : w₂ ∈ V.filter (fun v => decide (domOfV v = j)) := by
              rw [hL, hL2]; exact List.mem_cons_of_mem _ (List.mem_cons_self ..)
            rw [hL, hL2] at hLdom_nd
            have hw12 : w₁ ≠ w₂ := fun e => (List.nodup_cons.mp hLdom_nd).1 (e ▸ List.mem_cons_self ..)
            have hw1_eq : domOfV w₁ = j := of_decide_eq_true (List.mem_filter.mp hw1_in).2
            have hw2_eq : domOfV w₂ = j := of_decide_eq_true (List.mem_filter.mp hw2_in).2
            have hw1_spec : ∀ y, c y = j → ClosedNb (SierpinskiAdj (p := p) (n := n)) w₁ y :=
              fun y hy => (Classical.choose_spec (hc.2 w₁)).2 y (hy.trans hw1_eq.symm)
            have hw2_spec : ∀ y, c y = j → ClosedNb (SierpinskiAdj (p := p) (n := n)) w₂ y :=
              fun y hy => (Classical.choose_spec (hc.2 w₂)).2 y (hy.trans hw2_eq.symm)
            exact absurd (sierpinski_dom_class_two_unique_dom hn1 c hc_proper hab hca hcb hw1_spec hw2_spec) hw12
  have hB2_aux1 := sum_map_le_const_mul D1 (fun j => (V.filter (fun v => decide (domOfV v = j))).length) (p + 1) hD1_dom_le
  have hB2_aux2 := sum_map_le_const_mul D2 (fun j => (V.filter (fun v => decide (domOfV v = j))).length) 1 hD2_dom_le
  have hBound2 : p ^ n ≤ (p + 1) * D1.length + D2.length := by omega
  -- Bound 3: (p - U.length) * p^(n-1) ≤ D1.length + 2 * D2.length
  let n' := n - 1
  have hn_succ : n = n' + 1 := by omega
  let mkQ : State p n' → Fin p → State p n := fun q a i =>
    if hi : i.val = 0 then a else q ⟨i.val - 1, by omega⟩
  have hmkQ_inj : ∀ q₁ q₂ a₁ a₂, mkQ q₁ a₁ = mkQ q₂ a₂ → q₁ = q₂ ∧ a₁ = a₂ := by
    intro q₁ q₂ a₁ a₂ h
    constructor
    · funext j
      have hj : j.val + 1 < n := by omega
      have := congrFun h ⟨j.val + 1, hj⟩
      dsimp only [mkQ] at this
      split at this
      · omega
      · have hfin : (⟨j.val + 1 - 1, by omega⟩ : Fin n') = j := Fin.ext (Nat.add_sub_cancel j.val 1)
        rwa [hfin] at this
    · have := congrFun h ⟨0, hn1⟩
      simpa [mkQ] using this
  have hmkQ_adj : ∀ q a₁ a₂, a₁ ≠ a₂ → SierpinskiAdj (mkQ q a₁) (mkQ q a₂) := by
    intro q a₁ a₂ ha
    refine ⟨⟨0, hn1⟩, by simpa [mkQ] using ha, fun i hi => ?_, fun j hj => absurd hj (Nat.not_lt_zero _)⟩
    have hi0 : i.val ≠ 0 := by omega
    simp [mkQ, hi0]
  let qs := allStates p n'
  have hqs_nd : qs.Nodup := allStates_nodup n'
  have hqs_len : qs.length = p ^ n' := allStates_length_s18 n'
  let cliqueList : State p n' → List (State p n) := fun q => (List.finRange p).map (mkQ q)
  have hcli_nd : ∀ q ∈ qs, (cliqueList q).Nodup := fun q _ =>
    nodup_map_inj (mkQ q) (fun _ _ h => (hmkQ_inj q q _ _ h).2) (List.nodup_finRange p)
  have hcli_disj : ∀ q₁ q₂ v, q₁ ∈ qs → q₂ ∈ qs → v ∈ cliqueList q₁ → v ∈ cliqueList q₂ → q₁ = q₂ := by
    intro q₁ q₂ v _ _ hv1 hv2
    obtain ⟨a₁, _, h1⟩ := List.mem_map.mp hv1
    obtain ⟨a₂, _, h2⟩ := List.mem_map.mp hv2
    exact (hmkQ_inj q₁ q₂ a₁ a₂ (h1.trans h2.symm)).1
  let allCli := qs.flatMap cliqueList
  have hallCli_nd : allCli.Nodup := nodup_flatMap_disj hqs_nd cliqueList hcli_nd hcli_disj
  have hcli_dom_ge : ∀ q ∈ qs, p - U.length ≤ ((cliqueList q).filter (fun v => isDomCol (c v))).length := by
    intro q _
    let colsQ := (cliqueList q).map c
    have hcols_nd : colsQ.Nodup := by
      dsimp only [colsQ]
      have hmap_eq : (cliqueList q).map c = (List.finRange p).map (fun a => c (mkQ q a)) := by
        simp [cliqueList, List.map_map]
      rw [hmap_eq]
      refine nodup_map_inj (fun a => c (mkQ q a)) (fun a₁ a₂ h => ?_) (List.nodup_finRange p)
      by_cases ha : a₁ = a₂
      · exact ha
      · exact absurd h (hc_proper _ _ (hmkQ_adj q a₁ a₂ ha))
    have hsplit_q : (colsQ.filter isDomCol).length + (colsQ.filter (fun j => !isDomCol j)).length = p := by
      have hs := filter_add_not_len colsQ isDomCol
      have hlen : colsQ.length = p := by simp [colsQ, cliqueList]
      omega
    have hU_le : (colsQ.filter (fun j => !isDomCol j)).length ≤ U.length := by
      have hnd_f := nodup_filter_fin (fun j => !isDomCol j) colsQ hcols_nd
      refine nodup_length_le_of_subset _ U hnd_f (fun j hj => ?_)
      exact List.mem_filter.mpr ⟨List.mem_finRange j, (List.mem_filter.mp hj).2⟩
    have hf_len : ((cliqueList q).filter (fun v => isDomCol (c v))).length = (colsQ.filter isDomCol).length := by
      have hgen : ∀ l : List (Fin p),
          ((l.map (mkQ q)).filter (fun v => isDomCol (c v))).length =
          (((l.map (mkQ q)).map c).filter isDomCol).length := by
        intro l
        induction l with
        | nil => simp
        | cons a as ih =>
            dsimp only [List.map]
            by_cases hc0 : isDomCol (c (mkQ q a)) = true
            · have h1 : (mkQ q a :: List.map (mkQ q) as).filter (fun v => isDomCol (c v)) =
                  mkQ q a :: (List.map (mkQ q) as).filter (fun v => isDomCol (c v)) := by
                rw [List.filter_cons]; split; rfl; contradiction
              have h2 : (c (mkQ q a) :: List.map c (List.map (mkQ q) as)).filter isDomCol =
                  c (mkQ q a) :: (List.map c (List.map (mkQ q) as)).filter isDomCol := by
                rw [List.filter_cons]; split; rfl; contradiction
              rw [h1, h2]; exact congrArg (· + 1) ih
            · have h1 : (mkQ q a :: List.map (mkQ q) as).filter (fun v => isDomCol (c v)) =
                  (List.map (mkQ q) as).filter (fun v => isDomCol (c v)) := by
                rw [List.filter_cons]; split; contradiction; rfl
              have h2 : (c (mkQ q a) :: List.map c (List.map (mkQ q) as)).filter isDomCol =
                  (List.map c (List.map (mkQ q) as)).filter isDomCol := by
                rw [List.filter_cons]; split; contradiction; rfl
              rw [h1, h2]; exact ih
      exact hgen (List.finRange p)
    omega
  have hallCli_ge : (p - U.length) * p ^ n' ≤ (allCli.filter (fun v => isDomCol (c v))).length := by
    have hsum := sum_map_ge_const_mul qs (fun q => ((cliqueList q).filter (fun v => isDomCol (c v))).length)
      (p - U.length) hcli_dom_ge
    rw [hqs_len] at hsum
    rw [filter_flatMap_length]
    exact hsum
  have hallCli_le_V : (allCli.filter (fun v => isDomCol (c v))).length ≤ (V.filter (fun v => isDomCol (c v))).length := by
    have hnd_a := nodup_filter_fin (fun v => isDomCol (c v)) allCli hallCli_nd
    exact nodup_length_le_of_subset _ _ hnd_a (fun v hv =>
      List.mem_filter.mpr ⟨allStates_complete n v, (List.mem_filter.mp hv).2⟩)
  have hVD_sum : (V.filter (fun v => isDomCol (c v))).length =
      (D1.map classLen).sum + (D2.map classLen).sum := by
    let VD := V.filter (fun v => isDomCol (c v))
    have hcov_VD : ∀ v ∈ VD, c v ∈ D := fun v hv =>
      List.mem_filter.mpr ⟨List.mem_finRange _, (List.mem_filter.mp hv).2⟩
    have hpart_VD := sum_filter_eq_length VD D c hD_nd hcov_VD
    have hsame_D : D.map (fun j => (VD.filter (fun v => decide (c v = j))).length) = D.map classLen := by
      apply List.map_congr_left
      intro j hj
      have hj_dom : isDomCol j = true := (List.mem_filter.mp hj).2
      have hflt_eq : VD.filter (fun v => decide (c v = j)) = V.filter (fun v => c v == j) := by
        have hgen : ∀ L : List (State p n),
            (L.filter (fun v => isDomCol (c v))).filter (fun v => decide (c v = j)) =
            L.filter (fun v => c v == j) := by
          intro L
          induction L with
          | nil => simp
          | cons x xs ihv =>
              have flt_t : ∀ {α : Type} (p : α → Bool) (y : α) (ys : List α),
                  p y = true → (y :: ys).filter p = y :: ys.filter p := by
                intro α p y ys hp'; rw [List.filter_cons]; split; rfl; contradiction
              have flt_f : ∀ {α : Type} (p : α → Bool) (y : α) (ys : List α),
                  p y ≠ true → (y :: ys).filter p = ys.filter p := by
                intro α p y ys hp'; rw [List.filter_cons]; split; contradiction; rfl
              by_cases hcx : c x = j
              · have hdx : isDomCol (c x) = true := hcx ▸ hj_dom
                rw [flt_t _ x xs hdx, flt_t _ x _ (decide_eq_true hcx),
                  flt_t (fun v => c v == j) x xs (beq_iff_eq.mpr hcx)]
                exact congrArg (x :: ·) ihv
              · by_cases hdx : isDomCol (c x) = true
                · rw [flt_t _ x xs hdx, flt_f _ x _ (fun h => hcx (of_decide_eq_true h)),
                    flt_f (fun v => c v == j) x xs (fun h => hcx (beq_iff_eq.mp h))]
                  exact ihv
                · rw [flt_f _ x xs hdx,
                    flt_f (fun v => c v == j) x xs (fun h => hcx (beq_iff_eq.mp h))]
                  exact ihv
        exact hgen V
      simp only [classLen, hflt_eq]
    have gen : ∀ l : List (Fin k), ∀ g : Fin k → Nat,
        (l.map g).sum = ((l.filter (fun j => classLen j == 1)).map g).sum +
        ((l.filter (fun j => !(classLen j == 1))).map g).sum := by
      intro l g
      induction l with
      | nil => simp
      | cons a as ih =>
          by_cases ha : (classLen a == 1) = true
          · have hf1 : (a :: as).filter (fun j => classLen j == 1) = a :: as.filter (fun j => classLen j == 1) := by
              rw [List.filter_cons]; simp [ha]
            have hf2 : (a :: as).filter (fun j => !(classLen j == 1)) = as.filter (fun j => !(classLen j == 1)) := by
              rw [List.filter_cons]; simp [ha]
            simp only [List.map_cons, List.sum_cons]
            rw [hf1, hf2, List.map_cons, List.sum_cons, ih]; omega
          · have hfa : (classLen a == 1) = false := Bool.eq_false_iff.mpr ha
            have hf1 : (a :: as).filter (fun j => classLen j == 1) = as.filter (fun j => classLen j == 1) := by
              rw [List.filter_cons]; simp [hfa]
            have hf2 : (a :: as).filter (fun j => !(classLen j == 1)) = a :: as.filter (fun j => !(classLen j == 1)) := by
              rw [List.filter_cons]; simp [hfa]
            simp only [List.map_cons, List.sum_cons]
            rw [hf1, hf2, List.map_cons, List.sum_cons, ih]; omega
    change VD.length = (D1.map classLen).sum + (D2.map classLen).sum
    rw [← hpart_VD, hsame_D]
    exact gen D classLen
  have hD1_sz : (D1.map classLen).sum ≤ 1 * D1.length :=
    sum_map_le_const_mul D1 classLen 1 (fun j hj => by
      have := beq_iff_eq.mp (List.mem_filter.mp hj).2; omega)
  have hD2_sz : (D2.map classLen).sum ≤ 2 * D2.length :=
    sum_map_le_const_mul D2 classLen 2 (fun j hj => hD_card_le2 j (List.mem_filter.mp hj).1)
  have hBound3 : (p - U.length) * p ^ n' ≤ D1.length + 2 * D2.length := by omega
  -- Arithmetic contradiction
  let γ := (p ^ n + p) / (p + 1)
  let s := D.length - γ
  have hD_eq : D.length = γ + s := by dsimp [γ, s]; omega
  have hs_diff : 1 + s ≤ p - U.length := by omega
  have hp_pow_eq : p * p ^ n' = p ^ n := by rw [hn_succ, Nat.pow_succ, Nat.mul_comm]
  have hB2' : p ^ n ≤ p * D1.length + (γ + s) := by
    have hmul : (p + 1) * D1.length = p * D1.length + D1.length := by rw [Nat.add_mul, Nat.one_mul]
    omega
  have hB3' : (1 + s) * p ^ n' ≤ 2 * (γ + s) - D1.length := by
    have hmul := Nat.mul_le_mul_right (p ^ n') hs_diff
    omega
  have hcomb : (2 + s) * p ^ n ≤ (2 * p + 1) * (γ + s) := by
    have hm1 := Nat.mul_le_mul_left p hB3'
    have h1 : (1 + s) * p ^ n ≤ p * (2 * (γ + s) - D1.length) := by
      calc (1 + s) * p ^ n = (1 + s) * (p * p ^ n') := by rw [hp_pow_eq]
        _ = p * ((1 + s) * p ^ n') := by rw [Nat.mul_left_comm]
        _ ≤ p * (2 * (γ + s) - D1.length) := hm1
    have hle_2d : D1.length ≤ 2 * (γ + s) := by omega
    have h2 : p * (2 * (γ + s) - D1.length) = 2 * p * (γ + s) - p * D1.length := by
      rw [Nat.mul_sub, ← Nat.mul_assoc, Nat.mul_comm p 2, Nat.mul_assoc]
    have hadd : (2 + s) * p ^ n = p ^ n + (1 + s) * p ^ n := by
      calc (2 + s) * p ^ n = (1 + (1 + s)) * p ^ n := by rw [show 2 + s = 1 + (1 + s) by omega]
        _ = 1 * p ^ n + (1 + s) * p ^ n := Nat.add_mul ..
        _ = p ^ n + (1 + s) * p ^ n := by rw [Nat.one_mul]
    have hpD : p * D1.length ≤ 2 * p * (γ + s) := by
      calc p * D1.length ≤ p * (2 * (γ + s)) := Nat.mul_le_mul_left p hle_2d
        _ = 2 * p * (γ + s) := by rw [← Nat.mul_assoc, Nat.mul_comm p 2, Nat.mul_assoc]
    have hsum_step : p ^ n + (1 + s) * p ^ n ≤ (p * D1.length + (γ + s)) + (2 * p * (γ + s) - p * D1.length) :=
      Nat.add_le_add hB2' (h2 ▸ h1)
    have hrhs_eq : (p * D1.length + (γ + s)) + (2 * p * (γ + s) - p * D1.length) = (2 * p + 1) * (γ + s) := by
      have hsub_add : p * D1.length + (2 * p * (γ + s) - p * D1.length) = 2 * p * (γ + s) := Nat.add_sub_cancel' hpD
      calc (p * D1.length + (γ + s)) + (2 * p * (γ + s) - p * D1.length)
          = (p * D1.length + (2 * p * (γ + s) - p * D1.length)) + (γ + s) := by omega
        _ = 2 * p * (γ + s) + 1 * (γ + s) := by rw [hsub_add, Nat.one_mul]
        _ = (2 * p + 1) * (γ + s) := (Nat.add_mul (2 * p) 1 (γ + s)).symm
    omega
  have hmul_p1 := Nat.mul_le_mul_left (p + 1) hcomb
  have hp2_ge : 2 * p ≤ p * p := Nat.mul_le_mul_right p hp
  have hp3_eq : p ^ 3 = p * (p * p) := by simp [Nat.pow_succ, Nat.mul_assoc]
  have hp3_ge_2pp : p * (2 * p) ≤ p ^ 3 := hp3_eq ▸ Nat.mul_le_mul_left p hp2_ge
  have h4p_le_2pp : 4 * p ≤ p * (2 * p) := by
    calc 4 * p = 2 * (2 * p) := by omega
      _ ≤ p * (2 * p) := Nat.mul_le_mul_right (2 * p) hp
  have hp3_gt : 2 * p + 1 < p ^ 3 := by
    have : 2 * p + 1 < 4 * p := by omega
    omega
  by_cases hn3 : n = 3
  · subst hn3
    have hgam3 : (p + 1) * γ = p ^ 3 + 1 := by
      have hpp1_mul : (p * p - p + 1) * (p + 1) = p ^ 3 + 1 := by
        have h_eq : (p * p - p + 1) * p = (p * p - p) * p + p := by rw [Nat.add_mul, Nat.one_mul]
        have h_sub : (p * p - p) * p = p * p * p - p * p := Nat.sub_mul ..
        have hp_le_pp : p ≤ p * p := Nat.le_mul_self p
        have hpp_le_ppp : p * p ≤ p * p * p := Nat.le_mul_of_pos_right _ (by omega)
        have hm : (p * p - p + 1) * (p + 1) = (p * p - p + 1) * p + (p * p - p + 1) * 1 := Nat.mul_add ..
        have h_p3 : p ^ 3 = p * p * p := by simp [Nat.pow_succ]
        rw [hm, h_eq, h_sub, Nat.mul_one, ← h_p3]
        omega
      have hfac : p ^ 3 + p = (p - 1) + (p * p - p + 1) * (p + 1) := by rw [hpp1_mul]; omega
      have hdiv3 : (p ^ 3 + p) / (p + 1) = p * p - p + 1 := by
        rw [hfac, Nat.add_mul_div_right _ _ (by omega : 0 < p + 1), Nat.div_eq_of_lt (by omega), Nat.zero_add]
      dsimp only [γ] at *
      rw [hdiv3, Nat.mul_comm]
      exact hpp1_mul
    have hrhs_bound : (p + 1) * ((2 * p + 1) * (γ + s)) =
        (2 * p + 1) * (p ^ 3 + 1) + s * ((2 * p + 1) * (p + 1)) := by
      calc (p + 1) * ((2 * p + 1) * (γ + s))
          = (p + 1) * ((2 * p + 1) * γ) + (p + 1) * ((2 * p + 1) * s) := by
            rw [Nat.mul_add (2 * p + 1) γ s, Nat.mul_add (p + 1)]
        _ = (2 * p + 1) * ((p + 1) * γ) + s * ((2 * p + 1) * (p + 1)) := by
            rw [Nat.mul_left_comm (p + 1) (2 * p + 1) γ,
              Nat.mul_comm (2 * p + 1) s, Nat.mul_left_comm (p + 1) s (2 * p + 1),
              Nat.mul_comm (p + 1) (2 * p + 1)]
        _ = (2 * p + 1) * (p ^ 3 + 1) + s * ((2 * p + 1) * (p + 1)) := by rw [hgam3]
    have hlhs_expand : (p + 1) * ((2 + s) * p ^ 3) =
        2 * ((p + 1) * p ^ 3) + s * ((p + 1) * p ^ 3) := by
      rw [Nat.add_mul 2 s (p ^ 3), Nat.mul_add (p + 1), Nat.mul_left_comm (p + 1) 2 (p ^ 3), Nat.mul_left_comm (p + 1) s (p ^ 3)]
    have hlt_main : (2 * p + 1) * (p ^ 3 + 1) < 2 * ((p + 1) * p ^ 3) := by
      have h_1 : 2 * ((p + 1) * p ^ 3) = (2 * p + 1) * p ^ 3 + p ^ 3 := by
        calc 2 * ((p + 1) * p ^ 3) = (2 * (p + 1)) * p ^ 3 := (Nat.mul_assoc ..).symm
          _ = (2 * p + 1 + 1) * p ^ 3 := by rw [Nat.mul_add, Nat.mul_one]
          _ = (2 * p + 1) * p ^ 3 + 1 * p ^ 3 := Nat.add_mul ..
          _ = (2 * p + 1) * p ^ 3 + p ^ 3 := by rw [Nat.one_mul]
      have h_2 : (2 * p + 1) * (p ^ 3 + 1) = (2 * p + 1) * p ^ 3 + (2 * p + 1) := by
        rw [Nat.mul_add, Nat.mul_one]
      omega
    have hlt_s : s * ((2 * p + 1) * (p + 1)) ≤ s * ((p + 1) * p ^ 3) := by
      apply Nat.mul_le_mul_left s
      rw [Nat.mul_comm (2 * p + 1) (p + 1)]
      exact Nat.mul_le_mul_left (p + 1) (Nat.le_of_lt hp3_gt)
    omega
  · have hn4 : 4 ≤ n := by omega
    have hgam_le_mul : (p + 1) * γ ≤ p ^ n + p := by
      exact Nat.mul_div_le (p ^ n + p) (p + 1)
    have hrhs_bound : (p + 1) * ((2 * p + 1) * (γ + s)) ≤
        (2 * p + 1) * (p ^ n + p) + s * ((2 * p + 1) * (p + 1)) := by
      have h1 : (p + 1) * ((2 * p + 1) * (γ + s)) =
          (2 * p + 1) * ((p + 1) * γ) + s * ((2 * p + 1) * (p + 1)) := by
        calc (p + 1) * ((2 * p + 1) * (γ + s))
            = (p + 1) * ((2 * p + 1) * γ) + (p + 1) * ((2 * p + 1) * s) := by
              rw [Nat.mul_add (2 * p + 1) γ s, Nat.mul_add (p + 1)]
          _ = (2 * p + 1) * ((p + 1) * γ) + s * ((2 * p + 1) * (p + 1)) := by
              rw [Nat.mul_left_comm (p + 1) (2 * p + 1) γ,
                Nat.mul_comm (2 * p + 1) s, Nat.mul_left_comm (p + 1) s (2 * p + 1),
                Nat.mul_comm (p + 1) (2 * p + 1)]
      rw [h1]
      exact Nat.add_le_add_right (Nat.mul_le_mul_left (2 * p + 1) hgam_le_mul) _
    have hpow4_le : p ^ 4 ≤ p ^ n := Nat.pow_le_pow_right hp1 hn4
    have hpow3_le : p ^ 3 ≤ p ^ n := Nat.pow_le_pow_right hp1 hn
    have hp4_eq : p ^ 4 = p * p ^ 3 := Nat.pow_succ' ..
    have h2pp_le_pn : (2 * p + 1) * p < p ^ n := by
      have h1 : (2 * p + 1) * p < p ^ 3 * p := Nat.mul_lt_mul_of_pos_right hp3_gt (by omega)
      have h2 : p ^ 3 * p = p ^ 4 := by rw [hp4_eq, Nat.mul_comm]
      omega
    have hlt_main : (2 * p + 1) * (p ^ n + p) < 2 * ((p + 1) * p ^ n) := by
      have h_1 : 2 * ((p + 1) * p ^ n) = (2 * p + 1) * p ^ n + p ^ n := by
        calc 2 * ((p + 1) * p ^ n) = (2 * (p + 1)) * p ^ n := (Nat.mul_assoc ..).symm
          _ = (2 * p + 1 + 1) * p ^ n := by rw [Nat.mul_add, Nat.mul_one]
          _ = (2 * p + 1) * p ^ n + 1 * p ^ n := Nat.add_mul (2 * p + 1) 1 (p ^ n)
          _ = (2 * p + 1) * p ^ n + p ^ n := by rw [Nat.one_mul]
      have h_2 : (2 * p + 1) * (p ^ n + p) = (2 * p + 1) * p ^ n + (2 * p + 1) * p := Nat.mul_add ..
      omega
    have hlt_s : s * ((2 * p + 1) * (p + 1)) ≤ s * ((p + 1) * p ^ n) := by
      apply Nat.mul_le_mul_left s
      rw [Nat.mul_comm (2 * p + 1) (p + 1)]
      exact Nat.mul_le_mul_left (p + 1) (Nat.le_trans (Nat.le_of_lt hp3_gt) hpow3_le)
    have hlhs_expand : (p + 1) * ((2 + s) * p ^ n) =
        2 * ((p + 1) * p ^ n) + s * ((p + 1) * p ^ n) := by
      rw [Nat.add_mul 2 s (p ^ n), Nat.mul_add (p + 1), Nat.mul_left_comm (p + 1) 2 (p ^ n), Nat.mul_left_comm (p + 1) s (p ^ n)]
    omega

/-- Exact dominator chromatic number of `S_p^n` for ALL `2 ≤ p, 3 ≤ n`:
    `χ_d(S_p^n) = (p ^ n + p) / (p + 1) + p`. -/
theorem dominator_chromatic_sierpinski_ge_three_exact {p n : Nat} (hp : 2 ≤ p) (hn : 3 ≤ n) :
    (∃ c : State p n → Fin ((p ^ n + p) / (p + 1) + p),
      IsDominatorColoring (SierpinskiAdj (p := p) (n := n)) ((p ^ n + p) / (p + 1) + p) c) ∧
    (∀ k (c : State p n → Fin k),
      IsDominatorColoring (SierpinskiAdj (p := p) (n := n)) k c → (p ^ n + p) / (p + 1) + p ≤ k) := by
  have hp1 : 1 ≤ p := by omega
  have hn1 : 1 ≤ n := by omega
  constructor
  · obtain ⟨k, hkle, c, hc⟩ := (dominator_chromatic_sierpinski_bounds hp1 hn1).1
    have hk_ge := dominator_chromatic_sierpinski_ge_three_lower hp hn c hc
    have hkeq : k = (p ^ n + p) / (p + 1) + p := by omega
    subst hkeq; exact ⟨c, hc⟩
  · exact fun k c hc => dominator_chromatic_sierpinski_ge_three_lower hp hn c hc

/-- Closed-form dominator chromatic value of `S_p^n` for ALL `p ≥ 1, n ≥ 1`. -/
def sierDomChi (p n : Nat) : Nat :=
  if p = 1 then 1
  else if n = 1 then p
  else if n = 2 then 2 * p - 1
  else (p ^ n + p) / (p + 1) + p

/-- Complete classification of `χ_d(S_p^n) = sierDomChi p n` across ALL `1 ≤ p, 1 ≤ n`. -/
theorem dominator_chromatic_sierpinski_complete {p n : Nat} (hp : 1 ≤ p) (hn : 1 ≤ n) :
    (∃ c : State p n → Fin (sierDomChi p n),
      IsDominatorColoring (SierpinskiAdj (p := p) (n := n)) (sierDomChi p n) c) ∧
    (∀ k (c : State p n → Fin k),
      IsDominatorColoring (SierpinskiAdj (p := p) (n := n)) k c → sierDomChi p n ≤ k) := by
  by_cases hp1 : p = 1
  · subst hp1
    have hval : sierDomChi 1 n = 1 := by simp [sierDomChi]
    rw [hval]
    have h1 := dominator_chromatic_sierpinski_bounds (p := 1) (n := n) (by decide) hn
    have hdiv1 : (1 ^ n + 1) / (1 + 1) = 1 := by simp
    rw [hdiv1] at h1
    constructor
    · refine ⟨fun _ => ⟨0, by decide⟩, ?_, ?_⟩
      · intro u v ⟨h, hne, _⟩
        exfalso
        have hu := (u h).isLt; have hv := (v h).isLt
        exact hne (Fin.ext (by omega))
      · intro v
        refine ⟨⟨0, by decide⟩, ⟨v, rfl⟩, fun u _ => ?_⟩
        left; funext i; exact Fin.ext (by have := (u i).isLt; have := (v i).isLt; omega)
    · intro k c hc; exact (h1.2 k c hc).1
  · by_cases hn1 : n = 1
    · subst hn1
      have hval : sierDomChi p 1 = p := by simp [sierDomChi, hp1]
      rw [hval]; exact (dominator_chromatic_n1_exact hp).1
    · by_cases hn2 : n = 2
      · subst hn2
        have hval : sierDomChi p 2 = 2 * p - 1 := by simp [sierDomChi, hp1]
        rw [hval]; exact dominator_chromatic_sierpinski_n2_exact (by omega)
      · have hp2 : 2 ≤ p := by omega
        have hn3 : 3 ≤ n := by omega
        have hval : sierDomChi p n = (p ^ n + p) / (p + 1) + p := by simp [sierDomChi, hp1, hn1, hn2]
        rw [hval]; exact dominator_chromatic_sierpinski_ge_three_exact hp2 hn3

/-- Complete exact dominator chromatic number of ALL 3-peg Hanoi graphs `H_3^n` (`1 ≤ n`):
    `χ_d(H_3^1) = 3`, `χ_d(H_3^2) = 5`, and `χ_d(H_3^n) = (3 ^ n + 3) / 4 + 3` for ALL `3 ≤ n`. -/
theorem dominator_chromatic_hanoi_3_complete {n : Nat} (hn : 1 ≤ n) :
    (∃ c : State 3 n → Fin (sierDomChi 3 n),
      IsDominatorColoring (HanoiAdj (p := 3) (n := n)) (sierDomChi 3 n) c) ∧
    (∀ k (c : State 3 n → Fin k),
      IsDominatorColoring (HanoiAdj (p := 3) (n := n)) k c → sierDomChi 3 n ≤ k) := by
  have hs := dominator_chromatic_sierpinski_complete (p := 3) (n := n) (by decide) hn
  constructor
  · obtain ⟨cs, hcs⟩ := hs.1
    refine ⟨fun u => cs (sierToHanoi3 u), fun u v hadj => hcs.1 _ _ ((hanoi3_iso_sierpinski3 _ _).mpr ?_), fun v => ?_⟩
    · rwa [sierToHanoi3_invol, sierToHanoi3_invol]
    · obtain ⟨j, ⟨y, hy⟩, hdom⟩ := hcs.2 (sierToHanoi3 v)
      refine ⟨j, ⟨sierToHanoi3 y, by dsimp only; rwa [sierToHanoi3_invol]⟩, fun u hu => ?_⟩
      rcases hdom (sierToHanoi3 u) hu with heq | hadj
      · left; have := congrArg sierToHanoi3 heq; rwa [sierToHanoi3_invol, sierToHanoi3_invol] at this
      · right
        have h' := (hanoi3_iso_sierpinski3 (sierToHanoi3 v) (sierToHanoi3 u)).mp hadj
        rwa [sierToHanoi3_invol, sierToHanoi3_invol] at h'
  · intro k c hc
    let cs : State 3 n → Fin k := fun u => c (sierToHanoi3 u)
    refine hs.2 k cs ⟨fun u v hadj => hc.1 _ _ ((hanoi3_iso_sierpinski3 u v).mp hadj), fun v => ?_⟩
    obtain ⟨j, ⟨y, hy⟩, hdom⟩ := hc.2 (sierToHanoi3 v)
    refine ⟨j, ⟨sierToHanoi3 y, by dsimp [cs]; rwa [sierToHanoi3_invol]⟩, fun u hu => ?_⟩
    rcases hdom (sierToHanoi3 u) hu with heq | hadj
    · left; have := congrArg sierToHanoi3 heq; rwa [sierToHanoi3_invol, sierToHanoi3_invol] at this
    · right; exact (hanoi3_iso_sierpinski3 v u).mpr hadj

/-! ## Section 1.19: Exact Distances, Diameter `5`, and Metric Dimension `dim(H_4^3) = 4` -/

def code43 (u : State 4 3) : Fin 64 :=
  ⟨(u ⟨0, by decide⟩).val * 16 + (u ⟨1, by decide⟩).val * 4 + (u ⟨2, by decide⟩).val, by
    have h0 := (u ⟨0, by decide⟩).isLt
    have h1 := (u ⟨1, by decide⟩).isLt
    have h2 := (u ⟨2, by decide⟩).isLt
    omega⟩

def decode43 (c : Fin 64) : State 4 3 := fun i =>
  if i.val = 0 then ⟨c.val / 16, by have := c.isLt; omega⟩
  else if i.val = 1 then ⟨(c.val / 4) % 4, Nat.mod_lt _ (by decide)⟩
  else ⟨c.val % 4, Nat.mod_lt _ (by decide)⟩

theorem decode43_code43 (u : State 4 3) : decode43 (code43 u) = u := by
  funext i
  have h0 := (u ⟨0, by decide⟩).isLt
  have h1 := (u ⟨1, by decide⟩).isLt
  have h2 := (u ⟨2, by decide⟩).isLt
  have hi := i.isLt
  apply Fin.ext
  rcases (by omega : i.val = 0 ∨ i.val = 1 ∨ i.val = 2) with h | h | h
  · have hi0 : i = ⟨0, by decide⟩ := Fin.ext h; subst hi0
    change (code43 u).val / 16 = (u ⟨0, by decide⟩).val
    dsimp only [code43]; omega
  · have hi1 : i = ⟨1, by decide⟩ := Fin.ext h; subst hi1
    change ((code43 u).val / 4) % 4 = (u ⟨1, by decide⟩).val
    dsimp only [code43]; omega
  · have hi2 : i = ⟨2, by decide⟩ := Fin.ext h; subst hi2
    change (code43 u).val % 4 = (u ⟨2, by decide⟩).val
    dsimp only [code43]; omega

theorem code43_decode43 (c : Fin 64) : code43 (decode43 c) = c := by
  apply Fin.ext
  change (decode43 c ⟨0, by decide⟩).val * 16 + (decode43 c ⟨1, by decide⟩).val * 4 + (decode43 c ⟨2, by decide⟩).val = c.val
  have hdec : ∀ (n : Nat), n < 64 → (n / 16) * 16 + ((n / 4) % 4) * 4 + n % 4 = n := by
    intro n _; omega
  dsimp [decode43]; exact hdec c.val c.isLt

def perm24 (k : Fin 24) (x : Fin 4) : Fin 4 :=
  match k.val / 6 with
  | 0 => match k.val % 6 with
    | 0 => match x.val with
      | 0 => ⟨0, by decide⟩ | 1 => ⟨1, by decide⟩ | 2 => ⟨2, by decide⟩ | _ => ⟨3, by decide⟩
    | 1 => match x.val with
      | 0 => ⟨0, by decide⟩ | 1 => ⟨1, by decide⟩ | 2 => ⟨3, by decide⟩ | _ => ⟨2, by decide⟩
    | 2 => match x.val with
      | 0 => ⟨0, by decide⟩ | 1 => ⟨2, by decide⟩ | 2 => ⟨1, by decide⟩ | _ => ⟨3, by decide⟩
    | 3 => match x.val with
      | 0 => ⟨0, by decide⟩ | 1 => ⟨2, by decide⟩ | 2 => ⟨3, by decide⟩ | _ => ⟨1, by decide⟩
    | 4 => match x.val with
      | 0 => ⟨0, by decide⟩ | 1 => ⟨3, by decide⟩ | 2 => ⟨1, by decide⟩ | _ => ⟨2, by decide⟩
    | _ => match x.val with
      | 0 => ⟨0, by decide⟩ | 1 => ⟨3, by decide⟩ | 2 => ⟨2, by decide⟩ | _ => ⟨1, by decide⟩
  | 1 => match k.val % 6 with
    | 0 => match x.val with
      | 0 => ⟨1, by decide⟩ | 1 => ⟨0, by decide⟩ | 2 => ⟨2, by decide⟩ | _ => ⟨3, by decide⟩
    | 1 => match x.val with
      | 0 => ⟨1, by decide⟩ | 1 => ⟨0, by decide⟩ | 2 => ⟨3, by decide⟩ | _ => ⟨2, by decide⟩
    | 2 => match x.val with
      | 0 => ⟨1, by decide⟩ | 1 => ⟨2, by decide⟩ | 2 => ⟨0, by decide⟩ | _ => ⟨3, by decide⟩
    | 3 => match x.val with
      | 0 => ⟨1, by decide⟩ | 1 => ⟨2, by decide⟩ | 2 => ⟨3, by decide⟩ | _ => ⟨0, by decide⟩
    | 4 => match x.val with
      | 0 => ⟨1, by decide⟩ | 1 => ⟨3, by decide⟩ | 2 => ⟨0, by decide⟩ | _ => ⟨2, by decide⟩
    | _ => match x.val with
      | 0 => ⟨1, by decide⟩ | 1 => ⟨3, by decide⟩ | 2 => ⟨2, by decide⟩ | _ => ⟨0, by decide⟩
  | 2 => match k.val % 6 with
    | 0 => match x.val with
      | 0 => ⟨2, by decide⟩ | 1 => ⟨0, by decide⟩ | 2 => ⟨1, by decide⟩ | _ => ⟨3, by decide⟩
    | 1 => match x.val with
      | 0 => ⟨2, by decide⟩ | 1 => ⟨0, by decide⟩ | 2 => ⟨3, by decide⟩ | _ => ⟨1, by decide⟩
    | 2 => match x.val with
      | 0 => ⟨2, by decide⟩ | 1 => ⟨1, by decide⟩ | 2 => ⟨0, by decide⟩ | _ => ⟨3, by decide⟩
    | 3 => match x.val with
      | 0 => ⟨2, by decide⟩ | 1 => ⟨1, by decide⟩ | 2 => ⟨3, by decide⟩ | _ => ⟨0, by decide⟩
    | 4 => match x.val with
      | 0 => ⟨2, by decide⟩ | 1 => ⟨3, by decide⟩ | 2 => ⟨0, by decide⟩ | _ => ⟨1, by decide⟩
    | _ => match x.val with
      | 0 => ⟨2, by decide⟩ | 1 => ⟨3, by decide⟩ | 2 => ⟨1, by decide⟩ | _ => ⟨0, by decide⟩
  | 3 => match k.val % 6 with
    | 0 => match x.val with
      | 0 => ⟨3, by decide⟩ | 1 => ⟨0, by decide⟩ | 2 => ⟨1, by decide⟩ | _ => ⟨2, by decide⟩
    | 1 => match x.val with
      | 0 => ⟨3, by decide⟩ | 1 => ⟨0, by decide⟩ | 2 => ⟨2, by decide⟩ | _ => ⟨1, by decide⟩
    | 2 => match x.val with
      | 0 => ⟨3, by decide⟩ | 1 => ⟨1, by decide⟩ | 2 => ⟨0, by decide⟩ | _ => ⟨2, by decide⟩
    | 3 => match x.val with
      | 0 => ⟨3, by decide⟩ | 1 => ⟨1, by decide⟩ | 2 => ⟨2, by decide⟩ | _ => ⟨0, by decide⟩
    | 4 => match x.val with
      | 0 => ⟨3, by decide⟩ | 1 => ⟨2, by decide⟩ | 2 => ⟨0, by decide⟩ | _ => ⟨1, by decide⟩
    | _ => match x.val with
      | 0 => ⟨3, by decide⟩ | 1 => ⟨2, by decide⟩ | 2 => ⟨1, by decide⟩ | _ => ⟨0, by decide⟩
  | _ => ⟨0, by decide⟩

def invPerm24 (k : Fin 24) : Fin 24 :=
  match k.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨1, by decide⟩
  | 2 => ⟨2, by decide⟩
  | 3 => ⟨4, by decide⟩
  | 4 => ⟨3, by decide⟩
  | 5 => ⟨5, by decide⟩
  | 6 => ⟨6, by decide⟩
  | 7 => ⟨7, by decide⟩
  | 8 => ⟨12, by decide⟩
  | 9 => ⟨18, by decide⟩
  | 10 => ⟨13, by decide⟩
  | 11 => ⟨19, by decide⟩
  | 12 => ⟨8, by decide⟩
  | 13 => ⟨10, by decide⟩
  | 14 => ⟨14, by decide⟩
  | 15 => ⟨20, by decide⟩
  | 16 => ⟨16, by decide⟩
  | 17 => ⟨22, by decide⟩
  | 18 => ⟨9, by decide⟩
  | 19 => ⟨11, by decide⟩
  | 20 => ⟨15, by decide⟩
  | 21 => ⟨21, by decide⟩
  | 22 => ⟨17, by decide⟩
  | 23 => ⟨23, by decide⟩
  | _ => ⟨0, by decide⟩

theorem perm24_inv_left : ∀ k : Fin 24, ∀ x : Fin 4, perm24 (invPerm24 k) (perm24 k x) = x := by decide
theorem perm24_inv_right : ∀ k : Fin 24, ∀ x : Fin 4, perm24 k (perm24 (invPerm24 k) x) = x := by decide

theorem perm24_inj (k : Fin 24) {x y : Fin 4} (h : perm24 k x = perm24 k y) : x = y := by
  have := congrArg (perm24 (invPerm24 k)) h
  rwa [perm24_inv_left, perm24_inv_left] at this

def permState43 (k : Fin 24) (u : State 4 3) : State 4 3 := fun i => perm24 k (u i)
def permCode43 (k : Fin 24) (c : Fin 64) : Fin 64 := code43 (permState43 k (decode43 c))

theorem permCode43_inv_left (k : Fin 24) (c : Fin 64) : permCode43 (invPerm24 k) (permCode43 k c) = c := by
  dsimp only [permCode43, permState43]
  rw [decode43_code43]
  have hst : (fun i => perm24 (invPerm24 k) (perm24 k (decode43 c i))) = decode43 c := by
    funext i; exact perm24_inv_left k (decode43 c i)
  change code43 (fun i => perm24 (invPerm24 k) (perm24 k (decode43 c i))) = c
  rw [hst, code43_decode43]

theorem permCode43_inv_right (k : Fin 24) (c : Fin 64) : permCode43 k (permCode43 (invPerm24 k) c) = c := by
  dsimp only [permCode43, permState43]
  rw [decode43_code43]
  have hst : (fun i => perm24 k (perm24 (invPerm24 k) (decode43 c i))) = decode43 c := by
    funext i; exact perm24_inv_right k (decode43 c i)
  change code43 (fun i => perm24 k (perm24 (invPerm24 k) (decode43 c i))) = c
  rw [hst, code43_decode43]

theorem hanoiAdj_perm43 (k : Fin 24) {u v : State 4 3} (h : HanoiAdj u v) :
    HanoiAdj (permState43 k u) (permState43 k v) := by
  obtain ⟨d, hne, hsame, htop⟩ := h
  refine ⟨d, fun e => hne (perm24_inj k e), fun i hi => congrArg (perm24 k) (hsame i hi), fun j hj => ?_⟩
  exact ⟨fun e => (htop j hj).1 (perm24_inj k e), fun e => (htop j hj).2 (perm24_inj k e)⟩

theorem walk_perm43 (k : Fin 24) : ∀ {u v : State 4 3} {m : Nat},
    Walk (HanoiAdj (p := 4) (n := 3)) u v m →
    Walk (HanoiAdj (p := 4) (n := 3)) (permState43 k u) (permState43 k v) m
  | _, _, 0, Walk.nil u => Walk.nil _
  | _, _, _ + 1, Walk.cons hadj hrest => Walk.cons (hanoiAdj_perm43 k hadj) (walk_perm43 k hrest)

theorem hasDist_perm43 (k : Fin 24) {u v : State 4 3} {d : Nat}
    (hd : HasDist (HanoiAdj (p := 4) (n := 3)) u v d) :
    HasDist (HanoiAdj (p := 4) (n := 3)) (permState43 k u) (permState43 k v) d := by
  refine ⟨walk_perm43 k hd.1, fun m hm => ?_⟩
  have hm' := walk_perm43 (invPerm24 k) hm
  have hu : permState43 (invPerm24 k) (permState43 k u) = u := by funext i; exact perm24_inv_left k (u i)
  have hv : permState43 (invPerm24 k) (permState43 k v) = v := by funext i; exact perm24_inv_left k (v i)
  rw [hu, hv] at hm'
  exact hd.2 m hm'

def hanoiAdj43B (u v : Fin 64) : Bool :=
  let su := decode43 u
  let sv := decode43 v
  (List.finRange 3).any (fun d =>
    !(su d == sv d) &&
    (List.finRange 3).all (fun i => (i == d) || (su i == sv i)) &&
    (List.finRange 3).all (fun j => !(j.val < d.val) || (!(su j == su d) && !(su j == sv d))))

theorem hanoiAdj43B_iff (u v : Fin 64) :
    hanoiAdj43B u v = true ↔ HanoiAdj (decode43 u) (decode43 v) := by
  simp only [hanoiAdj43B, List.any_eq_true, List.mem_finRange, true_and, Bool.and_eq_true,
    Bool.or_eq_true, List.all_eq_true, Bool.not_eq_true', beq_eq_false_iff_ne, beq_iff_eq]
  constructor
  · rintro ⟨d, ⟨⟨hne, hsame⟩, htop⟩⟩
    refine ⟨d, hne, fun i hi => ?_, fun j hj => ?_⟩
    · rcases hsame i True.intro with heq | heqv
      · exact absurd heq hi
      · exact heqv
    · rcases htop j True.intro with hlt | ⟨h1, h2⟩
      · simp only [decide_eq_false_iff_not] at hlt; exact absurd hj hlt
      · exact ⟨h1, h2⟩
  · rintro ⟨d, hne, hsame, htop⟩
    refine ⟨d, ⟨⟨hne, fun i _ => ?_⟩, fun j _ => ?_⟩⟩
    · by_cases hi : i = d; exact Or.inl hi; exact Or.inr (hsame i hi)
    · by_cases hj : j.val < d.val
      · exact Or.inr (htop j hj)
      · exact Or.inl (decide_eq_false hj)

def rep43 (o : Fin 5) : Fin 64 :=
  match o.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨1, by decide⟩
  | 2 => ⟨4, by decide⟩
  | 3 => ⟨16, by decide⟩
  | 4 => ⟨6, by decide⟩
  | _ => ⟨0, by decide⟩

def norm43 (u : Fin 64) : Fin 5 × Fin 24 :=
  match u.val / 16 with
  | 0 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => (⟨0, by decide⟩, ⟨0, by decide⟩) | 1 => (⟨1, by decide⟩, ⟨0, by decide⟩) | 2 => (⟨1, by decide⟩, ⟨2, by decide⟩) | _ => (⟨1, by decide⟩, ⟨3, by decide⟩)
    | 1 => match u.val % 4 with
      | 0 => (⟨2, by decide⟩, ⟨0, by decide⟩) | 1 => (⟨3, by decide⟩, ⟨6, by decide⟩) | 2 => (⟨4, by decide⟩, ⟨0, by decide⟩) | _ => (⟨4, by decide⟩, ⟨1, by decide⟩)
    | 2 => match u.val % 4 with
      | 0 => (⟨2, by decide⟩, ⟨2, by decide⟩) | 1 => (⟨4, by decide⟩, ⟨2, by decide⟩) | 2 => (⟨3, by decide⟩, ⟨8, by decide⟩) | _ => (⟨4, by decide⟩, ⟨4, by decide⟩)
    | _ => match u.val % 4 with
      | 0 => (⟨2, by decide⟩, ⟨3, by decide⟩) | 1 => (⟨4, by decide⟩, ⟨3, by decide⟩) | 2 => (⟨4, by decide⟩, ⟨5, by decide⟩) | _ => (⟨3, by decide⟩, ⟨9, by decide⟩)
  | 1 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => (⟨3, by decide⟩, ⟨0, by decide⟩) | 1 => (⟨2, by decide⟩, ⟨6, by decide⟩) | 2 => (⟨4, by decide⟩, ⟨6, by decide⟩) | _ => (⟨4, by decide⟩, ⟨7, by decide⟩)
    | 1 => match u.val % 4 with
      | 0 => (⟨1, by decide⟩, ⟨6, by decide⟩) | 1 => (⟨0, by decide⟩, ⟨6, by decide⟩) | 2 => (⟨1, by decide⟩, ⟨12, by decide⟩) | _ => (⟨1, by decide⟩, ⟨13, by decide⟩)
    | 2 => match u.val % 4 with
      | 0 => (⟨4, by decide⟩, ⟨12, by decide⟩) | 1 => (⟨2, by decide⟩, ⟨12, by decide⟩) | 2 => (⟨3, by decide⟩, ⟨14, by decide⟩) | _ => (⟨4, by decide⟩, ⟨18, by decide⟩)
    | _ => match u.val % 4 with
      | 0 => (⟨4, by decide⟩, ⟨13, by decide⟩) | 1 => (⟨2, by decide⟩, ⟨13, by decide⟩) | 2 => (⟨4, by decide⟩, ⟨19, by decide⟩) | _ => (⟨3, by decide⟩, ⟨15, by decide⟩)
  | 2 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => (⟨3, by decide⟩, ⟨2, by decide⟩) | 1 => (⟨4, by decide⟩, ⟨8, by decide⟩) | 2 => (⟨2, by decide⟩, ⟨8, by decide⟩) | _ => (⟨4, by decide⟩, ⟨10, by decide⟩)
    | 1 => match u.val % 4 with
      | 0 => (⟨4, by decide⟩, ⟨14, by decide⟩) | 1 => (⟨3, by decide⟩, ⟨12, by decide⟩) | 2 => (⟨2, by decide⟩, ⟨14, by decide⟩) | _ => (⟨4, by decide⟩, ⟨20, by decide⟩)
    | 2 => match u.val % 4 with
      | 0 => (⟨1, by decide⟩, ⟨8, by decide⟩) | 1 => (⟨1, by decide⟩, ⟨14, by decide⟩) | 2 => (⟨0, by decide⟩, ⟨8, by decide⟩) | _ => (⟨1, by decide⟩, ⟨16, by decide⟩)
    | _ => match u.val % 4 with
      | 0 => (⟨4, by decide⟩, ⟨16, by decide⟩) | 1 => (⟨4, by decide⟩, ⟨22, by decide⟩) | 2 => (⟨2, by decide⟩, ⟨16, by decide⟩) | _ => (⟨3, by decide⟩, ⟨17, by decide⟩)
  | _ => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => (⟨3, by decide⟩, ⟨3, by decide⟩) | 1 => (⟨4, by decide⟩, ⟨9, by decide⟩) | 2 => (⟨4, by decide⟩, ⟨11, by decide⟩) | _ => (⟨2, by decide⟩, ⟨9, by decide⟩)
    | 1 => match u.val % 4 with
      | 0 => (⟨4, by decide⟩, ⟨15, by decide⟩) | 1 => (⟨3, by decide⟩, ⟨13, by decide⟩) | 2 => (⟨4, by decide⟩, ⟨21, by decide⟩) | _ => (⟨2, by decide⟩, ⟨15, by decide⟩)
    | 2 => match u.val % 4 with
      | 0 => (⟨4, by decide⟩, ⟨17, by decide⟩) | 1 => (⟨4, by decide⟩, ⟨23, by decide⟩) | 2 => (⟨3, by decide⟩, ⟨16, by decide⟩) | _ => (⟨2, by decide⟩, ⟨17, by decide⟩)
    | _ => match u.val % 4 with
      | 0 => (⟨1, by decide⟩, ⟨9, by decide⟩) | 1 => (⟨1, by decide⟩, ⟨15, by decide⟩) | 2 => (⟨1, by decide⟩, ⟨17, by decide⟩) | _ => (⟨0, by decide⟩, ⟨9, by decide⟩)

theorem norm43_spec : ∀ u : Fin 64, permCode43 (norm43 u).2 u = rep43 (norm43 u).1 := by decide

def dist5_0 (u : Fin 64) : Nat :=
  match u.val / 16 with
  | 0 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => 0 | 1 => 5 | 2 => 5 | _ => 5
    | 1 => match u.val % 4 with
      | 0 => 3 | 1 => 5 | 2 => 4 | _ => 4
    | 2 => match u.val % 4 with
      | 0 => 3 | 1 => 4 | 2 => 5 | _ => 4
    | _ => match u.val % 4 with
      | 0 => 3 | 1 => 4 | 2 => 4 | _ => 5
  | 1 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => 1 | 1 => 5 | 2 => 4 | _ => 4
    | 1 => match u.val % 4 with
      | 0 => 3 | 1 => 5 | 2 => 4 | _ => 4
    | 2 => match u.val % 4 with
      | 0 => 2 | 1 => 4 | 2 => 4 | _ => 3
    | _ => match u.val % 4 with
      | 0 => 2 | 1 => 4 | 2 => 3 | _ => 4
  | 2 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => 1 | 1 => 4 | 2 => 5 | _ => 4
    | 1 => match u.val % 4 with
      | 0 => 2 | 1 => 4 | 2 => 4 | _ => 3
    | 2 => match u.val % 4 with
      | 0 => 3 | 1 => 4 | 2 => 5 | _ => 4
    | _ => match u.val % 4 with
      | 0 => 2 | 1 => 3 | 2 => 4 | _ => 4
  | _ => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => 1 | 1 => 4 | 2 => 4 | _ => 5
    | 1 => match u.val % 4 with
      | 0 => 2 | 1 => 4 | 2 => 3 | _ => 4
    | 2 => match u.val % 4 with
      | 0 => 2 | 1 => 3 | 2 => 4 | _ => 4
    | _ => match u.val % 4 with
      | 0 => 3 | 1 => 4 | 2 => 4 | _ => 5

def dist5_1 (u : Fin 64) : Nat :=
  match u.val / 16 with
  | 0 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => 5 | 1 => 0 | 2 => 1 | _ => 1
    | 1 => match u.val % 4 with
      | 0 => 5 | 1 => 3 | 2 => 4 | _ => 4
    | 2 => match u.val % 4 with
      | 0 => 4 | 1 => 3 | 2 => 4 | _ => 4
    | _ => match u.val % 4 with
      | 0 => 4 | 1 => 3 | 2 => 4 | _ => 4
  | 1 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => 5 | 1 => 1 | 2 => 2 | _ => 2
    | 1 => match u.val % 4 with
      | 0 => 5 | 1 => 3 | 2 => 4 | _ => 4
    | 2 => match u.val % 4 with
      | 0 => 4 | 1 => 2 | 2 => 3 | _ => 3
    | _ => match u.val % 4 with
      | 0 => 4 | 1 => 2 | 2 => 3 | _ => 3
  | 2 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => 4 | 1 => 1 | 2 => 2 | _ => 2
    | 1 => match u.val % 4 with
      | 0 => 4 | 1 => 2 | 2 => 3 | _ => 3
    | 2 => match u.val % 4 with
      | 0 => 4 | 1 => 3 | 2 => 4 | _ => 4
    | _ => match u.val % 4 with
      | 0 => 3 | 1 => 2 | 2 => 3 | _ => 3
  | _ => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => 4 | 1 => 1 | 2 => 2 | _ => 2
    | 1 => match u.val % 4 with
      | 0 => 4 | 1 => 2 | 2 => 3 | _ => 3
    | 2 => match u.val % 4 with
      | 0 => 3 | 1 => 2 | 2 => 3 | _ => 3
    | _ => match u.val % 4 with
      | 0 => 4 | 1 => 3 | 2 => 4 | _ => 4

def dist5_2 (u : Fin 64) : Nat :=
  match u.val / 16 with
  | 0 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => 3 | 1 => 5 | 2 => 4 | _ => 4
    | 1 => match u.val % 4 with
      | 0 => 0 | 1 => 5 | 2 => 3 | _ => 3
    | 2 => match u.val % 4 with
      | 0 => 1 | 1 => 4 | 2 => 4 | _ => 4
    | _ => match u.val % 4 with
      | 0 => 1 | 1 => 4 | 2 => 4 | _ => 4
  | 1 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => 3 | 1 => 5 | 2 => 4 | _ => 4
    | 1 => match u.val % 4 with
      | 0 => 1 | 1 => 5 | 2 => 2 | _ => 2
    | 2 => match u.val % 4 with
      | 0 => 2 | 1 => 4 | 2 => 4 | _ => 3
    | _ => match u.val % 4 with
      | 0 => 2 | 1 => 4 | 2 => 3 | _ => 4
  | 2 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => 2 | 1 => 4 | 2 => 4 | _ => 3
    | 1 => match u.val % 4 with
      | 0 => 1 | 1 => 4 | 2 => 3 | _ => 2
    | 2 => match u.val % 4 with
      | 0 => 2 | 1 => 3 | 2 => 4 | _ => 3
    | _ => match u.val % 4 with
      | 0 => 2 | 1 => 3 | 2 => 4 | _ => 3
  | _ => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => 2 | 1 => 4 | 2 => 3 | _ => 4
    | 1 => match u.val % 4 with
      | 0 => 1 | 1 => 4 | 2 => 2 | _ => 3
    | 2 => match u.val % 4 with
      | 0 => 2 | 1 => 3 | 2 => 3 | _ => 4
    | _ => match u.val % 4 with
      | 0 => 2 | 1 => 3 | 2 => 3 | _ => 4

def dist5_3 (u : Fin 64) : Nat :=
  match u.val / 16 with
  | 0 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => 1 | 1 => 5 | 2 => 4 | _ => 4
    | 1 => match u.val % 4 with
      | 0 => 3 | 1 => 5 | 2 => 4 | _ => 4
    | 2 => match u.val % 4 with
      | 0 => 2 | 1 => 4 | 2 => 4 | _ => 3
    | _ => match u.val % 4 with
      | 0 => 2 | 1 => 4 | 2 => 3 | _ => 4
  | 1 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => 0 | 1 => 5 | 2 => 3 | _ => 3
    | 1 => match u.val % 4 with
      | 0 => 3 | 1 => 5 | 2 => 4 | _ => 4
    | 2 => match u.val % 4 with
      | 0 => 1 | 1 => 4 | 2 => 3 | _ => 2
    | _ => match u.val % 4 with
      | 0 => 1 | 1 => 4 | 2 => 2 | _ => 3
  | 2 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => 1 | 1 => 4 | 2 => 4 | _ => 4
    | 1 => match u.val % 4 with
      | 0 => 2 | 1 => 4 | 2 => 4 | _ => 3
    | 2 => match u.val % 4 with
      | 0 => 2 | 1 => 3 | 2 => 4 | _ => 3
    | _ => match u.val % 4 with
      | 0 => 2 | 1 => 3 | 2 => 3 | _ => 4
  | _ => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => 1 | 1 => 4 | 2 => 4 | _ => 4
    | 1 => match u.val % 4 with
      | 0 => 2 | 1 => 4 | 2 => 3 | _ => 4
    | 2 => match u.val % 4 with
      | 0 => 2 | 1 => 3 | 2 => 4 | _ => 3
    | _ => match u.val % 4 with
      | 0 => 2 | 1 => 3 | 2 => 3 | _ => 4

def dist5_4 (u : Fin 64) : Nat :=
  match u.val / 16 with
  | 0 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => 4 | 1 => 4 | 2 => 3 | _ => 4
    | 1 => match u.val % 4 with
      | 0 => 3 | 1 => 3 | 2 => 0 | _ => 1
    | 2 => match u.val % 4 with
      | 0 => 4 | 1 => 3 | 2 => 1 | _ => 2
    | _ => match u.val % 4 with
      | 0 => 4 | 1 => 2 | 2 => 1 | _ => 2
  | 1 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => 4 | 1 => 4 | 2 => 3 | _ => 4
    | 1 => match u.val % 4 with
      | 0 => 2 | 1 => 4 | 2 => 1 | _ => 2
    | 2 => match u.val % 4 with
      | 0 => 4 | 1 => 4 | 2 => 2 | _ => 3
    | _ => match u.val % 4 with
      | 0 => 3 | 1 => 3 | 2 => 2 | _ => 3
  | 2 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => 4 | 1 => 4 | 2 => 2 | _ => 3
    | 1 => match u.val % 4 with
      | 0 => 3 | 1 => 4 | 2 => 1 | _ => 2
    | 2 => match u.val % 4 with
      | 0 => 4 | 1 => 4 | 2 => 2 | _ => 3
    | _ => match u.val % 4 with
      | 0 => 4 | 1 => 3 | 2 => 2 | _ => 3
  | _ => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => 3 | 1 => 3 | 2 => 2 | _ => 3
    | 1 => match u.val % 4 with
      | 0 => 2 | 1 => 4 | 2 => 1 | _ => 2
    | 2 => match u.val % 4 with
      | 0 => 3 | 1 => 4 | 2 => 2 | _ => 3
    | _ => match u.val % 4 with
      | 0 => 3 | 1 => 3 | 2 => 2 | _ => 3

def dist5 (o : Fin 5) (u : Fin 64) : Nat :=
  match o.val with
  | 0 => dist5_0 u | 1 => dist5_1 u | 2 => dist5_2 u | 3 => dist5_3 u | _ => dist5_4 u

def prev5_0 (u : Fin 64) : Fin 64 :=
  match u.val / 16 with
  | 0 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => ⟨0, by decide⟩ | 1 => ⟨33, by decide⟩ | 2 => ⟨18, by decide⟩ | _ => ⟨19, by decide⟩
    | 1 => match u.val % 4 with
      | 0 => ⟨36, by decide⟩ | 1 => ⟨13, by decide⟩ | 2 => ⟨54, by decide⟩ | _ => ⟨39, by decide⟩
    | 2 => match u.val % 4 with
      | 0 => ⟨24, by decide⟩ | 1 => ⟨57, by decide⟩ | 2 => ⟨14, by decide⟩ | _ => ⟨27, by decide⟩
    | _ => match u.val % 4 with
      | 0 => ⟨28, by decide⟩ | 1 => ⟨45, by decide⟩ | 2 => ⟨30, by decide⟩ | _ => ⟨11, by decide⟩
  | 1 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => ⟨0, by decide⟩ | 1 => ⟨29, by decide⟩ | 2 => ⟨30, by decide⟩ | _ => ⟨27, by decide⟩
    | 1 => match u.val % 4 with
      | 0 => ⟨36, by decide⟩ | 1 => ⟨37, by decide⟩ | 2 => ⟨20, by decide⟩ | _ => ⟨20, by decide⟩
    | 2 => match u.val % 4 with
      | 0 => ⟨16, by decide⟩ | 1 => ⟨57, by decide⟩ | 2 => ⟨30, by decide⟩ | _ => ⟨24, by decide⟩
    | _ => match u.val % 4 with
      | 0 => ⟨16, by decide⟩ | 1 => ⟨45, by decide⟩ | 2 => ⟨28, by decide⟩ | _ => ⟨27, by decide⟩
  | 2 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => ⟨0, by decide⟩ | 1 => ⟨45, by decide⟩ | 2 => ⟨18, by decide⟩ | _ => ⟨39, by decide⟩
    | 1 => match u.val % 4 with
      | 0 => ⟨32, by decide⟩ | 1 => ⟨45, by decide⟩ | 2 => ⟨54, by decide⟩ | _ => ⟨36, by decide⟩
    | 2 => match u.val % 4 with
      | 0 => ⟨24, by decide⟩ | 1 => ⟨40, by decide⟩ | 2 => ⟨26, by decide⟩ | _ => ⟨27, by decide⟩
    | _ => match u.val % 4 with
      | 0 => ⟨32, by decide⟩ | 1 => ⟨44, by decide⟩ | 2 => ⟨30, by decide⟩ | _ => ⟨39, by decide⟩
  | _ => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => ⟨0, by decide⟩ | 1 => ⟨57, by decide⟩ | 2 => ⟨54, by decide⟩ | _ => ⟨19, by decide⟩
    | 1 => match u.val % 4 with
      | 0 => ⟨48, by decide⟩ | 1 => ⟨57, by decide⟩ | 2 => ⟨52, by decide⟩ | _ => ⟨39, by decide⟩
    | 2 => match u.val % 4 with
      | 0 => ⟨48, by decide⟩ | 1 => ⟨56, by decide⟩ | 2 => ⟨54, by decide⟩ | _ => ⟨27, by decide⟩
    | _ => match u.val % 4 with
      | 0 => ⟨28, by decide⟩ | 1 => ⟨60, by decide⟩ | 2 => ⟨30, by decide⟩ | _ => ⟨31, by decide⟩

def prev5_1 (u : Fin 64) : Fin 64 :=
  match u.val / 16 with
  | 0 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => ⟨32, by decide⟩ | 1 => ⟨1, by decide⟩ | 2 => ⟨1, by decide⟩ | _ => ⟨1, by decide⟩
    | 1 => match u.val % 4 with
      | 0 => ⟨52, by decide⟩ | 1 => ⟨37, by decide⟩ | 2 => ⟨38, by decide⟩ | _ => ⟨39, by decide⟩
    | 2 => match u.val % 4 with
      | 0 => ⟨56, by decide⟩ | 1 => ⟨25, by decide⟩ | 2 => ⟨26, by decide⟩ | _ => ⟨27, by decide⟩
    | _ => match u.val % 4 with
      | 0 => ⟨44, by decide⟩ | 1 => ⟨29, by decide⟩ | 2 => ⟨30, by decide⟩ | _ => ⟨31, by decide⟩
  | 1 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => ⟨28, by decide⟩ | 1 => ⟨1, by decide⟩ | 2 => ⟨2, by decide⟩ | _ => ⟨3, by decide⟩
    | 1 => match u.val % 4 with
      | 0 => ⟨22, by decide⟩ | 1 => ⟨37, by decide⟩ | 2 => ⟨38, by decide⟩ | _ => ⟨39, by decide⟩
    | 2 => match u.val % 4 with
      | 0 => ⟨27, by decide⟩ | 1 => ⟨17, by decide⟩ | 2 => ⟨18, by decide⟩ | _ => ⟨19, by decide⟩
    | _ => match u.val % 4 with
      | 0 => ⟨30, by decide⟩ | 1 => ⟨17, by decide⟩ | 2 => ⟨18, by decide⟩ | _ => ⟨19, by decide⟩
  | 2 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => ⟨44, by decide⟩ | 1 => ⟨1, by decide⟩ | 2 => ⟨2, by decide⟩ | _ => ⟨3, by decide⟩
    | 1 => match u.val % 4 with
      | 0 => ⟨39, by decide⟩ | 1 => ⟨33, by decide⟩ | 2 => ⟨34, by decide⟩ | _ => ⟨35, by decide⟩
    | 2 => match u.val % 4 with
      | 0 => ⟨41, by decide⟩ | 1 => ⟨25, by decide⟩ | 2 => ⟨26, by decide⟩ | _ => ⟨27, by decide⟩
    | _ => match u.val % 4 with
      | 0 => ⟨45, by decide⟩ | 1 => ⟨33, by decide⟩ | 2 => ⟨34, by decide⟩ | _ => ⟨35, by decide⟩
  | _ => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => ⟨56, by decide⟩ | 1 => ⟨1, by decide⟩ | 2 => ⟨2, by decide⟩ | _ => ⟨3, by decide⟩
    | 1 => match u.val % 4 with
      | 0 => ⟨54, by decide⟩ | 1 => ⟨49, by decide⟩ | 2 => ⟨50, by decide⟩ | _ => ⟨51, by decide⟩
    | 2 => match u.val % 4 with
      | 0 => ⟨57, by decide⟩ | 1 => ⟨49, by decide⟩ | 2 => ⟨50, by decide⟩ | _ => ⟨51, by decide⟩
    | _ => match u.val % 4 with
      | 0 => ⟨61, by decide⟩ | 1 => ⟨29, by decide⟩ | 2 => ⟨30, by decide⟩ | _ => ⟨31, by decide⟩

def prev5_2 (u : Fin 64) : Fin 64 :=
  match u.val / 16 with
  | 0 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => ⟨32, by decide⟩ | 1 => ⟨49, by decide⟩ | 2 => ⟨50, by decide⟩ | _ => ⟨35, by decide⟩
    | 1 => match u.val % 4 with
      | 0 => ⟨4, by decide⟩ | 1 => ⟨9, by decide⟩ | 2 => ⟨22, by decide⟩ | _ => ⟨23, by decide⟩
    | 2 => match u.val % 4 with
      | 0 => ⟨4, by decide⟩ | 1 => ⟨41, by decide⟩ | 2 => ⟨6, by decide⟩ | _ => ⟨27, by decide⟩
    | _ => match u.val % 4 with
      | 0 => ⟨4, by decide⟩ | 1 => ⟨45, by decide⟩ | 2 => ⟨30, by decide⟩ | _ => ⟨7, by decide⟩
  | 1 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => ⟨24, by decide⟩ | 1 => ⟨25, by decide⟩ | 2 => ⟨30, by decide⟩ | _ => ⟨27, by decide⟩
    | 1 => match u.val % 4 with
      | 0 => ⟨4, by decide⟩ | 1 => ⟨53, by decide⟩ | 2 => ⟨20, by decide⟩ | _ => ⟨20, by decide⟩
    | 2 => match u.val % 4 with
      | 0 => ⟨8, by decide⟩ | 1 => ⟨41, by decide⟩ | 2 => ⟨30, by decide⟩ | _ => ⟨24, by decide⟩
    | _ => match u.val % 4 with
      | 0 => ⟨12, by decide⟩ | 1 => ⟨45, by decide⟩ | 2 => ⟨28, by decide⟩ | _ => ⟨27, by decide⟩
  | 2 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => ⟨36, by decide⟩ | 1 => ⟨45, by decide⟩ | 2 => ⟨38, by decide⟩ | _ => ⟨39, by decide⟩
    | 1 => match u.val % 4 with
      | 0 => ⟨4, by decide⟩ | 1 => ⟨45, by decide⟩ | 2 => ⟨22, by decide⟩ | _ => ⟨36, by decide⟩
    | 2 => match u.val % 4 with
      | 0 => ⟨8, by decide⟩ | 1 => ⟨40, by decide⟩ | 2 => ⟨58, by decide⟩ | _ => ⟨40, by decide⟩
    | _ => match u.val % 4 with
      | 0 => ⟨12, by decide⟩ | 1 => ⟨44, by decide⟩ | 2 => ⟨30, by decide⟩ | _ => ⟨39, by decide⟩
  | _ => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => ⟨52, by decide⟩ | 1 => ⟨57, by decide⟩ | 2 => ⟨54, by decide⟩ | _ => ⟨55, by decide⟩
    | 1 => match u.val % 4 with
      | 0 => ⟨4, by decide⟩ | 1 => ⟨57, by decide⟩ | 2 => ⟨52, by decide⟩ | _ => ⟨23, by decide⟩
    | 2 => match u.val % 4 with
      | 0 => ⟨8, by decide⟩ | 1 => ⟨56, by decide⟩ | 2 => ⟨54, by decide⟩ | _ => ⟨27, by decide⟩
    | _ => match u.val % 4 with
      | 0 => ⟨12, by decide⟩ | 1 => ⟨60, by decide⟩ | 2 => ⟨60, by decide⟩ | _ => ⟨47, by decide⟩

def prev5_3 (u : Fin 64) : Fin 64 :=
  match u.val / 16 with
  | 0 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => ⟨16, by decide⟩ | 1 => ⟨3, by decide⟩ | 2 => ⟨18, by decide⟩ | _ => ⟨19, by decide⟩
    | 1 => match u.val % 4 with
      | 0 => ⟨8, by decide⟩ | 1 => ⟨9, by decide⟩ | 2 => ⟨14, by decide⟩ | _ => ⟨11, by decide⟩
    | 2 => match u.val % 4 with
      | 0 => ⟨24, by decide⟩ | 1 => ⟨11, by decide⟩ | 2 => ⟨14, by decide⟩ | _ => ⟨27, by decide⟩
    | _ => match u.val % 4 with
      | 0 => ⟨28, by decide⟩ | 1 => ⟨14, by decide⟩ | 2 => ⟨30, by decide⟩ | _ => ⟨11, by decide⟩
  | 1 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => ⟨16, by decide⟩ | 1 => ⟨25, by decide⟩ | 2 => ⟨30, by decide⟩ | _ => ⟨27, by decide⟩
    | 1 => match u.val % 4 with
      | 0 => ⟨36, by decide⟩ | 1 => ⟨53, by decide⟩ | 2 => ⟨20, by decide⟩ | _ => ⟨20, by decide⟩
    | 2 => match u.val % 4 with
      | 0 => ⟨16, by decide⟩ | 1 => ⟨41, by decide⟩ | 2 => ⟨30, by decide⟩ | _ => ⟨24, by decide⟩
    | _ => match u.val % 4 with
      | 0 => ⟨16, by decide⟩ | 1 => ⟨45, by decide⟩ | 2 => ⟨28, by decide⟩ | _ => ⟨27, by decide⟩
  | 2 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => ⟨16, by decide⟩ | 1 => ⟨45, by decide⟩ | 2 => ⟨18, by decide⟩ | _ => ⟨19, by decide⟩
    | 1 => match u.val % 4 with
      | 0 => ⟨32, by decide⟩ | 1 => ⟨45, by decide⟩ | 2 => ⟨46, by decide⟩ | _ => ⟨36, by decide⟩
    | 2 => match u.val % 4 with
      | 0 => ⟨24, by decide⟩ | 1 => ⟨40, by decide⟩ | 2 => ⟨26, by decide⟩ | _ => ⟨27, by decide⟩
    | _ => match u.val % 4 with
      | 0 => ⟨28, by decide⟩ | 1 => ⟨44, by decide⟩ | 2 => ⟨30, by decide⟩ | _ => ⟨31, by decide⟩
  | _ => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => ⟨16, by decide⟩ | 1 => ⟨57, by decide⟩ | 2 => ⟨18, by decide⟩ | _ => ⟨19, by decide⟩
    | 1 => match u.val % 4 with
      | 0 => ⟨48, by decide⟩ | 1 => ⟨57, by decide⟩ | 2 => ⟨52, by decide⟩ | _ => ⟨59, by decide⟩
    | 2 => match u.val % 4 with
      | 0 => ⟨24, by decide⟩ | 1 => ⟨56, by decide⟩ | 2 => ⟨26, by decide⟩ | _ => ⟨27, by decide⟩
    | _ => match u.val % 4 with
      | 0 => ⟨28, by decide⟩ | 1 => ⟨60, by decide⟩ | 2 => ⟨30, by decide⟩ | _ => ⟨31, by decide⟩

def prev5_4 (u : Fin 64) : Fin 64 :=
  match u.val / 16 with
  | 0 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => ⟨48, by decide⟩ | 1 => ⟨2, by decide⟩ | 2 => ⟨34, by decide⟩ | _ => ⟨35, by decide⟩
    | 1 => match u.val % 4 with
      | 0 => ⟨20, by decide⟩ | 1 => ⟨13, by decide⟩ | 2 => ⟨6, by decide⟩ | _ => ⟨6, by decide⟩
    | 2 => match u.val % 4 with
      | 0 => ⟨4, by decide⟩ | 1 => ⟨11, by decide⟩ | 2 => ⟨6, by decide⟩ | _ => ⟨7, by decide⟩
    | _ => match u.val % 4 with
      | 0 => ⟨28, by decide⟩ | 1 => ⟨14, by decide⟩ | 2 => ⟨6, by decide⟩ | _ => ⟨7, by decide⟩
  | 1 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => ⟨28, by decide⟩ | 1 => ⟨29, by decide⟩ | 2 => ⟨26, by decide⟩ | _ => ⟨27, by decide⟩
    | 1 => match u.val % 4 with
      | 0 => ⟨22, by decide⟩ | 1 => ⟨5, by decide⟩ | 2 => ⟨6, by decide⟩ | _ => ⟨7, by decide⟩
    | 2 => match u.val % 4 with
      | 0 => ⟨27, by decide⟩ | 1 => ⟨9, by decide⟩ | 2 => ⟨10, by decide⟩ | _ => ⟨11, by decide⟩
    | _ => match u.val % 4 with
      | 0 => ⟨30, by decide⟩ | 1 => ⟨13, by decide⟩ | 2 => ⟨14, by decide⟩ | _ => ⟨15, by decide⟩
  | 2 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => ⟨36, by decide⟩ | 1 => ⟨35, by decide⟩ | 2 => ⟨38, by decide⟩ | _ => ⟨39, by decide⟩
    | 1 => match u.val % 4 with
      | 0 => ⟨39, by decide⟩ | 1 => ⟨5, by decide⟩ | 2 => ⟨6, by decide⟩ | _ => ⟨7, by decide⟩
    | 2 => match u.val % 4 with
      | 0 => ⟨43, by decide⟩ | 1 => ⟨9, by decide⟩ | 2 => ⟨10, by decide⟩ | _ => ⟨11, by decide⟩
    | _ => match u.val % 4 with
      | 0 => ⟨36, by decide⟩ | 1 => ⟨13, by decide⟩ | 2 => ⟨14, by decide⟩ | _ => ⟨15, by decide⟩
  | _ => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => ⟨52, by decide⟩ | 1 => ⟨50, by decide⟩ | 2 => ⟨54, by decide⟩ | _ => ⟨55, by decide⟩
    | 1 => match u.val % 4 with
      | 0 => ⟨54, by decide⟩ | 1 => ⟨5, by decide⟩ | 2 => ⟨6, by decide⟩ | _ => ⟨7, by decide⟩
    | 2 => match u.val % 4 with
      | 0 => ⟨52, by decide⟩ | 1 => ⟨9, by decide⟩ | 2 => ⟨10, by decide⟩ | _ => ⟨11, by decide⟩
    | _ => match u.val % 4 with
      | 0 => ⟨62, by decide⟩ | 1 => ⟨13, by decide⟩ | 2 => ⟨14, by decide⟩ | _ => ⟨15, by decide⟩

def prev5 (o : Fin 5) (u : Fin 64) : Fin 64 :=
  match o.val with
  | 0 => prev5_0 u | 1 => prev5_1 u | 2 => prev5_2 u | 3 => prev5_3 u | _ => prev5_4 u

theorem dist5_zero : ∀ o : Fin 5, dist5 o (rep43 o) = 0 := by decide
theorem dist5_le5 : ∀ o : Fin 5, ∀ u : Fin 64, dist5 o u ≤ 5 := by decide
theorem dist5_prev : ∀ o : Fin 5, ∀ u : Fin 64,
    0 < dist5 o u → hanoiAdj43B (prev5 o u) u = true ∧ dist5 o (prev5 o u) + 1 = dist5 o u := by decide
theorem dist5_lip : ∀ o : Fin 5, ∀ u v : Fin 64,
    hanoiAdj43B u v = true → dist5 o v ≤ dist5 o u + 1 := by decide

def dist43 (u v : Fin 64) : Nat :=
  dist5 (norm43 u).1 (permCode43 (norm43 u).2 v)

theorem hasDist_orbit5 (o : Fin 5) : ∀ (d : Nat) (v : Fin 64), dist5 o v = d →
    Walk (HanoiAdj (p := 4) (n := 3)) (decode43 (rep43 o)) (decode43 v) d
  | 0, v, hv => by
      by_cases hvr : v = rep43 o
      · subst hvr; exact Walk.nil _
      · exfalso
        have hpos : ∀ o : Fin 5, ∀ v : Fin 64, v ≠ rep43 o → 0 < dist5 o v := by decide
        have := hpos o v hvr; omega
  | d + 1, v, hv => by
      have hspec := dist5_prev o v (by omega)
      have ih := hasDist_orbit5 o d (prev5 o v) (by omega)
      exact Walk.trans ih (Walk.single ((hanoiAdj43B_iff _ _).mp hspec.1))

theorem dist5_walk_lower (o : Fin 5) : ∀ {u v : State 4 3} {k : Nat},
    Walk (HanoiAdj (p := 4) (n := 3)) u v k → dist5 o (code43 v) ≤ dist5 o (code43 u) + k
  | _, _, 0, Walk.nil _ => by omega
  | u, v, k + 1, Walk.cons (w := w) hadj hrest => by
      have hu : HanoiAdj (decode43 (code43 u)) (decode43 (code43 w)) := by
        rwa [decode43_code43, decode43_code43]
      have hlip := dist5_lip o (code43 u) (code43 w) ((hanoiAdj43B_iff _ _).mpr hu)
      have ih := dist5_walk_lower o hrest
      omega

/-- Exact shortest-path distance between EVERY pair of vertices in `H_4^3`. -/
theorem hanoi_4_3_dist_exact (u v : State 4 3) :
    HasDist (HanoiAdj (p := 4) (n := 3)) u v (dist43 (code43 u) (code43 v)) := by
  let cu := code43 u
  let cv := code43 v
  let o := (norm43 cu).1
  let pi := (norm43 cu).2
  have hwalk0 := hasDist_orbit5 o (dist5 o (permCode43 pi cv)) (permCode43 pi cv) rfl
  have hrep : decode43 (rep43 o) = permState43 pi u := by
    rw [← norm43_spec cu]
    dsimp only [permCode43, cu]; rw [decode43_code43, decode43_code43]
  have hv0 : decode43 (permCode43 pi cv) = permState43 pi v := by
    dsimp only [permCode43, cv]; rw [decode43_code43, decode43_code43]
  rw [hrep, hv0] at hwalk0
  have hwalk := walk_perm43 (invPerm24 pi) hwalk0
  have hu_inv : permState43 (invPerm24 pi) (permState43 pi u) = u := by funext i; exact perm24_inv_left pi (u i)
  have hv_inv : permState43 (invPerm24 pi) (permState43 pi v) = v := by funext i; exact perm24_inv_left pi (v i)
  rw [hu_inv, hv_inv] at hwalk
  refine ⟨hwalk, fun k hk => ?_⟩
  have hk_p := walk_perm43 pi hk
  have hlow := dist5_walk_lower o hk_p
  have hcu_code : code43 (permState43 pi u) = rep43 o := by
    have : code43 (permState43 pi u) = permCode43 pi cu := by
      dsimp only [permCode43, cu]; rw [decode43_code43]
    rw [this]; exact norm43_spec cu
  have hcv_code : code43 (permState43 pi v) = permCode43 pi cv := by
    dsimp only [permCode43, cv]; rw [decode43_code43]
  rw [hcu_code, dist5_zero o, Nat.zero_add, hcv_code] at hlow
  exact hlow

/-- Exact diameter of `H_4^3` is `5`. -/
theorem hanoi_4_3_diameter_exact :
    (∀ u v : State 4 3, ∃ d, HasDist (HanoiAdj (p := 4) (n := 3)) u v d ∧ d ≤ 5) ∧
    (∃ u v : State 4 3, HasDist (HanoiAdj (p := 4) (n := 3)) u v 5) := by
  constructor
  · intro u v
    exact ⟨dist43 (code43 u) (code43 v), hanoi_4_3_dist_exact u v, dist5_le5 _ _⟩
  · refine ⟨decode43 ⟨0, by decide⟩, decode43 ⟨1, by decide⟩, ?_⟩
    have h := hanoi_4_3_dist_exact (decode43 ⟨0, by decide⟩) (decode43 ⟨1, by decide⟩)
    have hd5 : dist43 ⟨0, by decide⟩ ⟨1, by decide⟩ = 5 := by decide
    rwa [code43_decode43, code43_decode43, hd5] at h

def R43_list : List (State 4 3) :=
  [decode43 ⟨1, by decide⟩, decode43 ⟨4, by decide⟩, decode43 ⟨25, by decide⟩, decode43 ⟨46, by decide⟩]

def distR25 (u : Fin 64) : Nat :=
  match u.val / 16 with
  | 0 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => 4 | 1 => 2 | 2 => 3 | _ => 3
    | 1 => match u.val % 4 with
      | 0 => 4 | 1 => 2 | 2 => 4 | _ => 3
    | 2 => match u.val % 4 with
      | 0 => 3 | 1 => 1 | 2 => 4 | _ => 2
    | _ => match u.val % 4 with
      | 0 => 4 | 1 => 2 | 2 => 3 | _ => 3
  | 1 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => 4 | 1 => 1 | 2 => 4 | _ => 4
    | 1 => match u.val % 4 with
      | 0 => 4 | 1 => 3 | 2 => 5 | _ => 4
    | 2 => match u.val % 4 with
      | 0 => 3 | 1 => 0 | 2 => 5 | _ => 3
    | _ => match u.val % 4 with
      | 0 => 4 | 1 => 1 | 2 => 4 | _ => 4
  | 2 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => 4 | 1 => 2 | 2 => 4 | _ => 3
    | 1 => match u.val % 4 with
      | 0 => 4 | 1 => 3 | 2 => 5 | _ => 4
    | 2 => match u.val % 4 with
      | 0 => 2 | 1 => 1 | 2 => 5 | _ => 2
    | _ => match u.val % 4 with
      | 0 => 3 | 1 => 2 | 2 => 4 | _ => 4
  | _ => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => 3 | 1 => 2 | 2 => 3 | _ => 4
    | 1 => match u.val % 4 with
      | 0 => 3 | 1 => 2 | 2 => 4 | _ => 4
    | 2 => match u.val % 4 with
      | 0 => 2 | 1 => 1 | 2 => 4 | _ => 3
    | _ => match u.val % 4 with
      | 0 => 3 | 1 => 2 | 2 => 3 | _ => 4

def distR46 (u : Fin 64) : Nat :=
  match u.val / 16 with
  | 0 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => 4 | 1 => 3 | 2 => 2 | _ => 3
    | 1 => match u.val % 4 with
      | 0 => 4 | 1 => 3 | 2 => 2 | _ => 3
    | 2 => match u.val % 4 with
      | 0 => 4 | 1 => 3 | 2 => 2 | _ => 4
    | _ => match u.val % 4 with
      | 0 => 3 | 1 => 2 | 2 => 1 | _ => 4
  | 1 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => 3 | 1 => 4 | 2 => 2 | _ => 3
    | 1 => match u.val % 4 with
      | 0 => 3 | 1 => 4 | 2 => 2 | _ => 3
    | 2 => match u.val % 4 with
      | 0 => 3 | 1 => 4 | 2 => 2 | _ => 4
    | _ => match u.val % 4 with
      | 0 => 2 | 1 => 3 | 2 => 1 | _ => 4
  | 2 => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => 4 | 1 => 4 | 2 => 1 | _ => 4
    | 1 => match u.val % 4 with
      | 0 => 4 | 1 => 4 | 2 => 1 | _ => 4
    | 2 => match u.val % 4 with
      | 0 => 4 | 1 => 4 | 2 => 3 | _ => 5
    | _ => match u.val % 4 with
      | 0 => 3 | 1 => 3 | 2 => 0 | _ => 5
  | _ => match (u.val / 4) % 4 with
    | 0 => match u.val % 4 with
      | 0 => 4 | 1 => 3 | 2 => 2 | _ => 4
    | 1 => match u.val % 4 with
      | 0 => 3 | 1 => 4 | 2 => 2 | _ => 4
    | 2 => match u.val % 4 with
      | 0 => 4 | 1 => 4 | 2 => 3 | _ => 5
    | _ => match u.val % 4 with
      | 0 => 2 | 1 => 2 | 2 => 1 | _ => 5

theorem distR1_eq : ∀ u : Fin 64, dist43 ⟨1, by decide⟩ u = dist5_1 u := by decide
theorem distR4_eq : ∀ u : Fin 64, dist43 ⟨4, by decide⟩ u = dist5_2 u := by decide
theorem distR25_eq : ∀ u : Fin 64, dist43 ⟨25, by decide⟩ u = distR25 u := by decide
theorem distR46_eq : ∀ u : Fin 64, dist43 ⟨46, by decide⟩ u = distR46 u := by decide

theorem R43_resolves_tbl : ∀ u v : Fin 64, u ≠ v →
    dist5_1 u ≠ dist5_1 v ∨ dist5_2 u ≠ dist5_2 v ∨ distR25 u ≠ distR25 v ∨ distR46 u ≠ distR46 v := by decide

theorem R43_resolves_check : ∀ u v : Fin 64, u ≠ v →
    ∃ r ∈ [⟨1, by decide⟩, ⟨4, by decide⟩, ⟨25, by decide⟩, ⟨46, by decide⟩],
      dist43 r u ≠ dist43 r v := by
  intro u v huv
  rcases R43_resolves_tbl u v huv with h | h | h | h
  · exact ⟨⟨1, by decide⟩, List.mem_cons_self .., by rw [distR1_eq, distR1_eq]; exact h⟩
  · exact ⟨⟨4, by decide⟩, List.mem_cons_of_mem _ (List.mem_cons_self ..), by rw [distR4_eq, distR4_eq]; exact h⟩
  · exact ⟨⟨25, by decide⟩, List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (List.mem_cons_self ..)), by rw [distR25_eq, distR25_eq]; exact h⟩
  · exact ⟨⟨46, by decide⟩, List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (List.mem_cons_self ..))), by rw [distR46_eq, distR46_eq]; exact h⟩

def hitPairs43 (o : Fin 5) : List (Fin 64 × Fin 64 × Nat) :=
  match o.val with
  | 0 => [(⟨1, by decide⟩, ⟨17, by decide⟩, 9761469432901768689), (⟨43, by decide⟩, ⟨59, by decide⟩, 17601461962010390241), (⟨26, by decide⟩, ⟨38, by decide⟩, 18025282725981872943), (⟨29, by decide⟩, ⟨53, by decide⟩, 9838271486100081311), (⟨10, by decide⟩, ⟨42, by decide⟩, 540169308858159391), (⟨33, by decide⟩, ⟨37, by decide⟩, 8291543703807423825), (⟨3, by decide⟩, ⟨15, by decide⟩, 8921935225133535505), (⟨25, by decide⟩, ⟨37, by decide⟩, 17637860052793910367), (⟨23, by decide⟩, ⟨55, by decide⟩, 17447706625768156897), (⟨13, by decide⟩, ⟨61, by decide⟩, 8990703998599183), (⟨46, by decide⟩, ⟨62, by decide⟩, 10351963036476894945), (⟨22, by decide⟩, ⟨38, by decide⟩, 9761322543362600673), (⟨53, by decide⟩, ⟨61, by decide⟩, 9838259133757688705), (⟨7, by decide⟩, ⟨59, by decide⟩, 3648795490581101089), (⟨4, by decide⟩, ⟨39, by decide⟩, 9143904544825345), (⟨41, by decide⟩, ⟨49, by decide⟩, 17517032299195531297), (⟨12, by decide⟩, ⟨45, by decide⟩, 5656898081929560193)]
  | 1 => [(⟨4, by decide⟩, ⟨20, by decide⟩, 9761469435388830255), (⟨8, by decide⟩, ⟨32, by decide⟩, 17608023703385719918), (⟨29, by decide⟩, ⟨53, by decide⟩, 9838271486100081311), (⟨25, by decide⟩, ⟨53, by decide⟩, 223474206402770271), (⟨48, by decide⟩, ⟨52, by decide⟩, 8872719235959892770), (⟨24, by decide⟩, ⟨40, by decide⟩, 1152641069027989970), (⟨10, by decide⟩, ⟨42, by decide⟩, 540169308858159391), (⟨8, by decide⟩, ⟨48, by decide⟩, 262036411991351970), (⟨25, by decide⟩, ⟨57, by decide⟩, 9838337182921191150), (⟨12, by decide⟩, ⟨28, by decide⟩, 8332428672994779810), (⟨35, by decide⟩, ⟨53, by decide⟩, 8075090764197207043), (⟨37, by decide⟩, ⟨45, by decide⟩, 10146200454804966030), (⟨4, by decide⟩, ⟨16, by decide⟩, 17521886733252339246), (⟨18, by decide⟩, ⟨34, by decide⟩, 8608386811458380350), (⟨17, by decide⟩, ⟨49, by decide⟩, 9838319800383216270), (⟨48, by decide⟩, ⟨60, by decide⟩, 9838259451573341150), (⟨0, by decide⟩, ⟨16, by decide⟩, 574122070182601458), (⟨31, by decide⟩, ⟨55, by decide⟩, 8512769947412347439), (⟨12, by decide⟩, ⟨32, by decide⟩, 1114131158171003490)]
  | 2 => [(⟨1, by decide⟩, ⟨17, by decide⟩, 9761469432901768689), (⟨26, by decide⟩, ⟨34, by decide⟩, 18003606358998182640), (⟨10, by decide⟩, ⟨42, by decide⟩, 540169308858159391), (⟨31, by decide⟩, ⟨51, by decide⟩, 5067780850306543344), (⟨25, by decide⟩, ⟨37, by decide⟩, 17637860052793910367), (⟨19, by decide⟩, ⟨51, by decide⟩, 2464238358531025470), (⟨19, by decide⟩, ⟨31, by decide⟩, 1950370423679040305), (⟨20, by decide⟩, ⟨52, by decide⟩, 17294087551137117528), (⟨29, by decide⟩, ⟨53, by decide⟩, 9838271486100081311), (⟨26, by decide⟩, ⟨42, by decide⟩, 573965900876803824), (⟨3, by decide⟩, ⟨51, by decide⟩, 17370863956707374385), (⟨10, by decide⟩, ⟨26, by decide⟩, 18408406379581800464), (⟨2, by decide⟩, ⟨10, by decide⟩, 9354394040501604625), (⟨3, by decide⟩, ⟨19, by decide⟩, 3232723610568237296), (⟨1, by decide⟩, ⟨5, by decide⟩, 10020918264316629265), (⟨3, by decide⟩, ⟨59, by decide⟩, 11680103850724836368), (⟨2, by decide⟩, ⟨46, by decide⟩, 94898935098804240), (⟨9, by decide⟩, ⟨19, by decide⟩, 5188225939876648209)]
  | 3 => [(⟨1, by decide⟩, ⟨17, by decide⟩, 9761469432901768689), (⟨42, by decide⟩, ⟨58, by decide⟩, 17908837185483570912), (⟨0, by decide⟩, ⟨32, by decide⟩, 1114446590016048964), (⟨4, by decide⟩, ⟨20, by decide⟩, 9761469435388830255), (⟨29, by decide⟩, ⟨53, by decide⟩, 9838271486100081311), (⟨25, by decide⟩, ⟨37, by decide⟩, 17637860052793910367), (⟨10, by decide⟩, ⟨34, by decide⟩, 17965311024721629457), (⟨15, by decide⟩, ⟨63, by decide⟩, 1233899161016799519), (⟨47, by decide⟩, ⟨51, by decide⟩, 2549635979689553888), (⟨2, by decide⟩, ⟨10, by decide⟩, 9354394040501604625), (⟨3, by decide⟩, ⟨35, by decide⟩, 5452186795839016704), (⟨23, by decide⟩, ⟨55, by decide⟩, 17447706625768156897), (⟨47, by decide⟩, ⟨63, by decide⟩, 5711777384631234528), (⟨7, by decide⟩, ⟨23, by decide⟩, 2075861456541122575), (⟨3, by decide⟩, ⟨6, by decide⟩, 9260592245455782144), (⟨2, by decide⟩, ⟨7, by decide⟩, 8311679294608838656)]
  | 4 => [(⟨1, by decide⟩, ⟨17, by decide⟩, 9761469432901768689), (⟨42, by decide⟩, ⟨58, by decide⟩, 17908837185483570912), (⟨0, by decide⟩, ⟨32, by decide⟩, 1114446590016048964), (⟨46, by decide⟩, ⟨58, by decide⟩, 9838266946288388559), (⟨8, by decide⟩, ⟨24, by decide⟩, 8608414505407488610), (⟨25, by decide⟩, ⟨37, by decide⟩, 17637860052793910367), (⟨58, by decide⟩, ⟨62, by decide⟩, 9838267173874600145), (⟨20, by decide⟩, ⟨52, by decide⟩, 17294087551137117528), (⟨26, by decide⟩, ⟨46, by decide⟩, 285716425778371039), (⟨8, by decide⟩, ⟨32, by decide⟩, 17608023703385719918), (⟨0, by decide⟩, ⟨16, by decide⟩, 574122070182601458), (⟨4, by decide⟩, ⟨28, by decide⟩, 9741016892860043848), (⟨23, by decide⟩, ⟨55, by decide⟩, 17447706625768156897), (⟨0, by decide⟩, ⟨8, by decide⟩, 348172444919686340)]
  | _ => []

theorem hitPairs43_valid_0 :
    (hitPairs43 ⟨0, by decide⟩).all (fun e =>
      !(e.1 == e.2.1) && (dist5 ⟨0, by decide⟩ e.1 == dist5 ⟨0, by decide⟩ e.2.1) &&
      (List.finRange 64).all (fun b => !(e.2.2.testBit b.val) || (dist43 b e.1 == dist43 b e.2.1))) = true := by decide
theorem hitPairs43_valid_1 :
    (hitPairs43 ⟨1, by decide⟩).all (fun e =>
      !(e.1 == e.2.1) && (dist5 ⟨1, by decide⟩ e.1 == dist5 ⟨1, by decide⟩ e.2.1) &&
      (List.finRange 64).all (fun b => !(e.2.2.testBit b.val) || (dist43 b e.1 == dist43 b e.2.1))) = true := by decide
theorem hitPairs43_valid_2 :
    (hitPairs43 ⟨2, by decide⟩).all (fun e =>
      !(e.1 == e.2.1) && (dist5 ⟨2, by decide⟩ e.1 == dist5 ⟨2, by decide⟩ e.2.1) &&
      (List.finRange 64).all (fun b => !(e.2.2.testBit b.val) || (dist43 b e.1 == dist43 b e.2.1))) = true := by decide
theorem hitPairs43_valid_3 :
    (hitPairs43 ⟨3, by decide⟩).all (fun e =>
      !(e.1 == e.2.1) && (dist5 ⟨3, by decide⟩ e.1 == dist5 ⟨3, by decide⟩ e.2.1) &&
      (List.finRange 64).all (fun b => !(e.2.2.testBit b.val) || (dist43 b e.1 == dist43 b e.2.1))) = true := by decide
theorem hitPairs43_valid_4 :
    (hitPairs43 ⟨4, by decide⟩).all (fun e =>
      !(e.1 == e.2.1) && (dist5 ⟨4, by decide⟩ e.1 == dist5 ⟨4, by decide⟩ e.2.1) &&
      (List.finRange 64).all (fun b => !(e.2.2.testBit b.val) || (dist43 b e.1 == dist43 b e.2.1))) = true := by decide

theorem hitPairs43_valid : ∀ o : Fin 5,
    (hitPairs43 o).all (fun e =>
      !(e.1 == e.2.1) && (dist5 o e.1 == dist5 o e.2.1) &&
      (List.finRange 64).all (fun b => !(e.2.2.testBit b.val) || (dist43 b e.1 == dist43 b e.2.1))) = true
  | ⟨0, _⟩ => hitPairs43_valid_0 | ⟨1, _⟩ => hitPairs43_valid_1 | ⟨2, _⟩ => hitPairs43_valid_2
  | ⟨3, _⟩ => hitPairs43_valid_3 | ⟨4, _⟩ => hitPairs43_valid_4

theorem hitPairs43_covers_0 : ∀ b : Fin 64,
    ((hitPairs43 ⟨0, by decide⟩).filter (fun e => e.2.2.testBit b.val)).foldl (fun acc e => acc ||| e.2.2) 0 = 18446744073709551615 := by decide
theorem hitPairs43_covers_1 : ∀ b : Fin 64,
    ((hitPairs43 ⟨1, by decide⟩).filter (fun e => e.2.2.testBit b.val)).foldl (fun acc e => acc ||| e.2.2) 0 = 18446744073709551615 := by decide
theorem hitPairs43_covers_2 : ∀ b : Fin 64,
    ((hitPairs43 ⟨2, by decide⟩).filter (fun e => e.2.2.testBit b.val)).foldl (fun acc e => acc ||| e.2.2) 0 = 18446744073709551615 := by decide
theorem hitPairs43_covers_3 : ∀ b : Fin 64,
    ((hitPairs43 ⟨3, by decide⟩).filter (fun e => e.2.2.testBit b.val)).foldl (fun acc e => acc ||| e.2.2) 0 = 18446744073709551615 := by decide
theorem hitPairs43_covers_4 : ∀ b : Fin 64,
    ((hitPairs43 ⟨4, by decide⟩).filter (fun e => e.2.2.testBit b.val)).foldl (fun acc e => acc ||| e.2.2) 0 = 18446744073709551615 := by decide

theorem hitPairs43_covers : ∀ o : Fin 5, ∀ b : Fin 64,
    ((hitPairs43 o).filter (fun e => e.2.2.testBit b.val)).foldl (fun acc e => acc ||| e.2.2) 0 = 18446744073709551615
  | ⟨0, _⟩ => hitPairs43_covers_0 | ⟨1, _⟩ => hitPairs43_covers_1 | ⟨2, _⟩ => hitPairs43_covers_2
  | ⟨3, _⟩ => hitPairs43_covers_3 | ⟨4, _⟩ => hitPairs43_covers_4

theorem foldl_or_testBit {α : Type} (f : α → Nat) (k : Nat) :
    ∀ (l : List α) (acc : Nat),
      (l.foldl (fun a x => a ||| f x) acc).testBit k = true →
      acc.testBit k = true ∨ ∃ x ∈ l, (f x).testBit k = true
  | [], acc, h => Or.inl h
  | x :: xs, acc, h => by
      simp only [List.foldl_cons] at h
      rcases foldl_or_testBit f k xs (acc ||| f x) h with ha | ⟨y, hy, hfy⟩
      · rw [Nat.testBit_or, Bool.or_eq_true] at ha
        rcases ha with ha0 | hx0
        · exact Or.inl ha0
        · exact Or.inr ⟨x, List.mem_cons_self .., hx0⟩
      · exact Or.inr ⟨y, List.mem_cons_of_mem _ hy, hfy⟩

/-- Exact metric dimension of `H_4^3`: `dim(H_4^3) = 4`. -/
theorem hanoi_4_3_metric_dim_exact :
    (∃ R : List (State 4 3), R.length = 4 ∧ IsResolvingList (HanoiAdj (p := 4) (n := 3)) R) ∧
    (∀ R : List (State 4 3), IsResolvingList (HanoiAdj (p := 4) (n := 3)) R → 4 ≤ R.length) := by
  constructor
  · refine ⟨R43_list, rfl, fun u v huv => ?_⟩
    have hne : code43 u ≠ code43 v := fun e => huv (by
      have := congrArg decode43 e; rwa [decode43_code43, decode43_code43] at this)
    obtain ⟨r, hr, hdiff⟩ := R43_resolves_check (code43 u) (code43 v) hne
    have hr_R : decode43 r ∈ R43_list := by
      rcases List.mem_cons.mp hr with rfl | hr; · exact List.mem_cons_self ..
      rcases List.mem_cons.mp hr with rfl | hr; · exact List.mem_cons_of_mem _ (List.mem_cons_self ..)
      rcases List.mem_cons.mp hr with rfl | hr; · exact List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (List.mem_cons_self ..))
      rcases List.mem_cons.mp hr with rfl | hr; · exact List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (List.mem_cons_self ..)))
      cases hr
    refine ⟨decode43 r, hr_R, dist43 r (code43 u), dist43 r (code43 v), ?_, ?_, hdiff⟩
    · have := HasDist.symm hanoiAdj_symm (hanoi_4_3_dist_exact (decode43 r) u); rwa [code43_decode43] at this
    · have := HasDist.symm hanoiAdj_symm (hanoi_4_3_dist_exact (decode43 r) v); rwa [code43_decode43] at this
  · intro R hR
    apply Classical.byContradiction
    intro hlt
    have hR_le : R.length ≤ 3 := by omega
    let defV : State 4 3 := decode43 ⟨0, by decide⟩
    let pad : Fin 3 → State 4 3 := fun i => R.getD i.val defV
    have hR_sub : ∀ w ∈ R, w = pad ⟨0, by decide⟩ ∨ w = pad ⟨1, by decide⟩ ∨ w = pad ⟨2, by decide⟩ := by
      intro w hw
      obtain ⟨i, hi, rfl⟩ := List.mem_iff_getElem.mp hw
      have hi3 : i < 3 := by omega
      rcases (by omega : i = 0 ∨ i = 1 ∨ i = 2) with h | h | h
      · left; subst h; simp [pad, List.getD_eq_getElem?_getD, hi]
      · right; left; subst h; simp [pad, List.getD_eq_getElem?_getD, hi]
      · right; right; subst h; simp [pad, List.getD_eq_getElem?_getD, hi]
    let r0 := code43 (pad ⟨0, by decide⟩)
    let r1 := code43 (pad ⟨1, by decide⟩)
    let r2 := code43 (pad ⟨2, by decide⟩)
    let o := (norm43 r0).1
    let pi := (norm43 r0).2
    let b := permCode43 pi r1
    let c := permCode43 pi r2
    have hcov := hitPairs43_covers o b
    have hc_bit : (18446744073709551615 : Nat).testBit c.val = true := by
      have hlt64 := c.isLt
      have hpow : ∀ k : Nat, k < 64 → (18446744073709551615 : Nat).testBit k = true := by decide
      exact hpow c.val hlt64
    rw [← hcov] at hc_bit
    rcases foldl_or_testBit (fun e : Fin 64 × Fin 64 × Nat => e.2.2) c.val _ 0 hc_bit with h0 | ⟨e, he_flt, he_c⟩
    · simp at h0
    · have he_in : e ∈ hitPairs43 o := (List.mem_filter.mp he_flt).1
      have he_b : e.2.2.testBit b.val = true := (List.mem_filter.mp he_flt).2
      have hval := List.all_eq_true.mp (hitPairs43_valid o) e he_in
      simp only [Bool.and_eq_true, Bool.not_eq_true', beq_eq_false_iff_ne, beq_iff_eq, List.all_eq_true,
        List.mem_finRange, Bool.or_eq_true] at hval
      have huv_ne : e.1 ≠ e.2.1 := hval.1.1
      have hd_o : dist5 o e.1 = dist5 o e.2.1 := hval.1.2
      have hd_b : dist43 b e.1 = dist43 b e.2.1 := by
        rcases hval.2 b True.intro with hnb | hdb
        · rw [hnb] at he_b; cases he_b
        · exact hdb
      have hd_c : dist43 c e.1 = dist43 c e.2.1 := by
        rcases hval.2 c True.intro with hnc | hdc
        · rw [hnc] at he_c; cases he_c
        · exact hdc
      let u := permState43 (invPerm24 pi) (decode43 e.1)
      let v := permState43 (invPerm24 pi) (decode43 e.2.1)
      have huv_st : u ≠ v := fun h => huv_ne (by
        have h1 := congrArg (fun z => code43 (permState43 pi z)) h
        have hu' : permState43 pi u = decode43 e.1 := by
          dsimp only [u, permState43]; funext i; exact perm24_inv_right pi (decode43 e.1 i)
        have hv' : permState43 pi v = decode43 e.2.1 := by
          dsimp only [v, permState43]; funext i; exact perm24_inv_right pi (decode43 e.2.1 i)
        rw [hu', hv', code43_decode43, code43_decode43] at h1
        exact h1)
      obtain ⟨w, hw, d₁, d₂, hd1, hd2, hne_d⟩ := hR u v huv_st
      have hs1 := HasDist.unique (HasDist.symm hanoiAdj_symm hd1) (hanoi_4_3_dist_exact w u)
      have hs2 := HasDist.unique (HasDist.symm hanoiAdj_symm hd2) (hanoi_4_3_dist_exact w v)
      have hs_diff : dist43 (code43 w) (code43 u) ≠ dist43 (code43 w) (code43 v) := fun h =>
        hne_d (hs1.trans (h.trans hs2.symm))
      have hpull : ∀ x : State 4 3, dist43 (code43 x) (code43 u) = dist43 (code43 x) (code43 v) ↔
          dist43 (permCode43 pi (code43 x)) e.1 = dist43 (permCode43 pi (code43 x)) e.2.1 := fun x => by
        have hdu1 := hanoi_4_3_dist_exact x u
        have hdv1 := hanoi_4_3_dist_exact x v
        have hdu2 := hasDist_perm43 pi hdu1
        have hdv2 := hasDist_perm43 pi hdv1
        have hpx : permState43 pi x = decode43 (permCode43 pi (code43 x)) := by
          dsimp only [permCode43]; rw [decode43_code43, decode43_code43]
        have hpu : permState43 pi u = decode43 e.1 := by
          dsimp only [u, permState43]; funext i; exact perm24_inv_right pi (decode43 e.1 i)
        have hpv : permState43 pi v = decode43 e.2.1 := by
          dsimp only [v, permState43]; funext i; exact perm24_inv_right pi (decode43 e.2.1 i)
        rw [hpx, hpu] at hdu2; rw [hpx, hpv] at hdv2
        have eu := HasDist.unique hdu2 (hanoi_4_3_dist_exact (decode43 (permCode43 pi (code43 x))) (decode43 e.1))
        have ev := HasDist.unique hdv2 (hanoi_4_3_dist_exact (decode43 (permCode43 pi (code43 x))) (decode43 e.2.1))
        rw [code43_decode43, code43_decode43] at eu ev
        rw [eu, ev]
      apply hs_diff
      rw [hpull w]
      rcases hR_sub w hw with rfl | rfl | rfl
      · change dist43 (permCode43 pi r0) e.1 = dist43 (permCode43 pi r0) e.2.1
        rw [norm43_spec r0]
        have hd_rep : ∀ y : Fin 64, dist43 (rep43 o) y = dist5 o y := fun y => by
          have ho_eq : (norm43 (rep43 o)).1 = o := (by decide : ∀ x : Fin 5, (norm43 (rep43 x)).1 = x) o
          have hk_eq : permCode43 (norm43 (rep43 o)).2 y = y := by
            have hk0 : ∀ o : Fin 5, (norm43 (rep43 o)).2 = ⟨0, by decide⟩ := by decide
            have hk0_id : ∀ y : Fin 64, permCode43 ⟨0, by decide⟩ y = y := by decide
            rw [hk0 o]; exact hk0_id y
          dsimp only [dist43]; rw [ho_eq, hk_eq]
        rw [hd_rep e.1, hd_rep e.2.1]; exact hd_o
      · exact hd_b
      · exact hd_c

/-! ## Section 1.20: Arbitrary-Depth Super-Linear Frame–Stewart Lower-Bound Hierarchy (`p ≥ 3, m ≥ 0`) -/

/-- Recursive peg-stack overhead constant for depth `m` on `p` pegs:
    `stackConst p 0 = 0`, `stackConst p (m + 1) = (p - 2) * (2 * stackConst p m + 2 ^ (m + 1) - 1)`. -/
def stackConst (p : Nat) : Nat → Nat
  | 0 => 0
  | m + 1 => (p - 2) * (2 * stackConst p m + 2 ^ (m + 1) - 1)

theorem stackConst_zero (p : Nat) : stackConst p 0 = 0 := rfl

theorem stackConst_one (p : Nat) : stackConst p 1 = p - 2 := by
  simp [stackConst]

theorem sum_map_filter_pegs_const {p n : Nat} (A C : Nat) (f : Fin n → Nat)
    (pegs : List (Fin p)) (ds : List (Fin n)) (u : Fin n → Fin p)
    (hnd : pegs.Nodup) (hcov : ∀ d ∈ ds, u d ∈ pegs)
    (hstack : ∀ x ∈ pegs, A * (ds.filter (fun d => decide (u d = x))).length ≤
      ((ds.filter (fun d => decide (u d = x))).map f).sum + C) :
    A * ds.length ≤ (ds.map f).sum + pegs.length * C := by
  have filter_cons_true : ∀ (l : List (Fin n)) (a : Fin n) (y : Fin p), u a = y →
      (a :: l).filter (fun d => decide (u d = y)) = a :: l.filter (fun d => decide (u d = y)) := by
    intro l a y h
    rw [List.filter_cons]; simp [h]
  have filter_cons_false : ∀ (l : List (Fin n)) (a : Fin n) (y : Fin p), u a ≠ y →
      (a :: l).filter (fun d => decide (u d = y)) = l.filter (fun d => decide (u d = y)) := by
    intro l a y h
    rw [List.filter_cons]; simp [h]
  have hsum_all : (ds.map f).sum = (pegs.map (fun x => ((ds.filter (fun d => decide (u d = x))).map f).sum)).sum := by
    clear hstack
    induction ds with
    | nil =>
        simp only [List.map_nil, List.sum_nil, List.filter_nil]
        clear hnd hcov
        induction pegs with
        | nil => rfl
        | cons _ ys ih =>
            simp only [List.map_cons, List.sum_cons]
            exact (Nat.zero_add _).symm.trans (congrArg (0 + ·) ih)
    | cons a as ih =>
        have hcov_as : ∀ d ∈ as, u d ∈ pegs := fun d hd => hcov d (List.mem_cons_of_mem _ hd)
        have iha := ih hcov_as
        have ha_in : u a ∈ pegs := hcov a (List.mem_cons_self ..)
        have hstep_sum : ∀ ps : List (Fin p), ps.Nodup → u a ∈ ps →
            (ps.map (fun x => (((a :: as).filter (fun d => decide (u d = x))).map f).sum)).sum =
            f a + (ps.map (fun x => ((as.filter (fun d => decide (u d = x))).map f).sum)).sum := by
          intro ps hps hu_ps
          induction ps with
          | nil => cases hu_ps
          | cons y ys ihy =>
              have hps' := List.nodup_cons.mp hps
              by_cases hya : u a = y
              · have hnot : u a ∉ ys := hya ▸ hps'.1
                have hsame_ys : ys.map (fun x => (((a :: as).filter (fun d => decide (u d = x))).map f).sum) =
                    ys.map (fun x => ((as.filter (fun d => decide (u d = x))).map f).sum) := by
                  apply List.map_congr_left
                  intro x hx
                  have hne : u a ≠ x := fun e => hnot (e ▸ hx)
                  rw [filter_cons_false as a x hne]
                simp only [List.map_cons, List.sum_cons]
                rw [filter_cons_true as a y hya, List.map_cons, List.sum_cons, hsame_ys]
                omega
              · have hu_ys : u a ∈ ys := by
                  cases List.mem_cons.mp hu_ps with | inl h => exact absurd h hya | inr h => exact h
                have ihy' := ihy hps'.2 hu_ys
                simp only [List.map_cons, List.sum_cons]
                rw [filter_cons_false as a y hya, ihy']
                omega
        rw [List.map_cons, List.sum_cons, hstep_sum pegs hnd ha_in, iha]
  have hsum_len : ds.length = (pegs.map (fun x => (ds.filter (fun d => decide (u d = x))).length)).sum := by
    clear hstack hsum_all
    induction ds with
    | nil =>
        simp only [List.length_nil, List.filter_nil]
        clear hnd hcov
        induction pegs with
        | nil => rfl
        | cons _ ys ih =>
            simp only [List.map_cons, List.sum_cons]
            exact (Nat.zero_add _).symm.trans (congrArg (0 + ·) ih)
    | cons a as ih =>
        have ha_in := hcov a (List.mem_cons_self ..)
        have hcov_as : ∀ d ∈ as, u d ∈ pegs := fun d hd => hcov d (List.mem_cons_of_mem _ hd)
        have iha := ih hcov_as
        have hstep_len : ∀ ps : List (Fin p), ps.Nodup → u a ∈ ps →
            (ps.map (fun x => ((a :: as).filter (fun d => decide (u d = x))).length)).sum =
            1 + (ps.map (fun x => (as.filter (fun d => decide (u d = x))).length)).sum := by
          intro ps hps hu_ps
          induction ps with
          | nil => cases hu_ps
          | cons y ys ihy =>
              have hps' := List.nodup_cons.mp hps
              by_cases hya : u a = y
              · have hnot : u a ∉ ys := hya ▸ hps'.1
                have hsame_ys : ys.map (fun x => ((a :: as).filter (fun d => decide (u d = x))).length) =
                    ys.map (fun x => (as.filter (fun d => decide (u d = x))).length) := by
                  apply List.map_congr_left
                  intro x hx
                  have hne : u a ≠ x := fun e => hnot (e ▸ hx)
                  rw [filter_cons_false as a x hne]
                simp only [List.map_cons, List.sum_cons]
                rw [filter_cons_true as a y hya, List.length_cons, hsame_ys]
                omega
              · have hu_ys : u a ∈ ys := by
                  cases List.mem_cons.mp hu_ps with | inl h => exact absurd h hya | inr h => exact h
                have ihy' := ihy hps'.2 hu_ys
                simp only [List.map_cons, List.sum_cons]
                rw [filter_cons_false as a y hya, ihy']
                omega
        rw [List.length_cons, hstep_len pegs hnd ha_in, iha]; omega
  have hpegs_bound : (pegs.map (fun x => A * (ds.filter (fun d => decide (u d = x))).length)).sum ≤
      (pegs.map (fun x => ((ds.filter (fun d => decide (u d = x))).map f).sum + C)).sum :=
    sum_map_le_of_le pegs _ _ hstack
  have hA_mul : (pegs.map (fun x => A * (ds.filter (fun d => decide (u d = x))).length)).sum =
      A * (pegs.map (fun x => (ds.filter (fun d => decide (u d = x))).length)).sum := by
    clear hstack hsum_all hsum_len hpegs_bound hnd hcov
    induction pegs with
    | nil => simp
    | cons x xs ih =>
        simp only [List.map_cons, List.sum_cons] at *
        rw [ih, Nat.mul_add]
  have hplusC : (pegs.map (fun x => ((ds.filter (fun d => decide (u d = x))).map f).sum + C)).sum =
      (pegs.map (fun x => ((ds.filter (fun d => decide (u d = x))).map f).sum)).sum + pegs.length * C := by
    clear hstack hsum_all hsum_len hpegs_bound hA_mul hnd hcov
    induction pegs with
    | nil => simp
    | cons x xs ih =>
        simp only [List.map_cons, List.sum_cons, List.length_cons] at *
        rw [ih, Nat.succ_mul]
        omega
  rw [hA_mul, ← hsum_len] at hpegs_bound
  rw [hplusC, ← hsum_all] at hpegs_bound
  exact hpegs_bound

/-- Arbitrary-depth recursive subset move lower bound in `H_p^n`:
    if every disc in `ds` starts on peg `a` and ends on a peg in `pegs` (with `a ∉ pegs`
    and `pegs.length ≤ p - 2`), then the total moves made by `ds` satisfy
    `2^m * ds.length ≤ (ds.map (countDiscMoves W)).sum + stackConst p m`. -/
theorem hanoi_subset_moves_lower_iter : ∀ (m : Nat) {p n : Nat} (_hp : 3 ≤ p)
    (a : Fin p) (pegs : List (Fin p)) (_hpegs_nd : pegs.Nodup)
    (_hpegs_a : a ∉ pegs) (_hpegs_len : pegs.length ≤ p - 2)
    (ds : List (Fin n)) (_hds_nd : ds.Nodup)
    {u0 u : State p n} {k : Nat} (W : WalkData (HanoiAdj (p := p) (n := n)) u0 u k)
    (_hu0 : ∀ d ∈ ds, u0 d = a) (_hu : ∀ d ∈ ds, u d ∈ pegs),
    2 ^ m * ds.length ≤ (ds.map (countDiscMoves W)).sum + stackConst p m
  | 0, _, _, _, a, pegs, _, hpegs_a, _, ds, _, _, _, _, W, hu0, hu => by
      have hge1 : ∀ d ∈ ds, 1 ≤ countDiscMoves W d := fun d hd => by
        by_cases hz : countDiscMoves W d = 0
        · have heq := countDiscMoves_zero_eq W d hz
          have hu_in := hu d hd
          rw [← heq, hu0 d hd] at hu_in
          exact absurd hu_in hpegs_a
        · omega
      have hsum := sum_map_le_of_le ds (fun _ => 1) (countDiscMoves W) hge1
      rw [sum_map_const_eq_mul] at hsum
      simp only [Nat.pow_zero, Nat.one_mul, stackConst]
      omega
  | m + 1, p, n, hp, a, pegs, hpegs_nd, hpegs_a, hpegs_len, ds, hds_nd, u0, u, k, W, hu0, hu => by
      have hstack : ∀ x ∈ pegs,
          2 ^ (m + 1) * (ds.filter (fun d => decide (u d = x))).length ≤
          ((ds.filter (fun d => decide (u d = x))).map (countDiscMoves W)).sum +
            (2 * stackConst p m + 2 ^ (m + 1) - 1) := by
        intro x hx
        let S := ds.filter (fun d => decide (u d = x))
        have hS_nd : S.Nodup := nodup_filter_fin (fun d => decide (u d = x)) ds hds_nd
        by_cases hS_nil : S = []
        · change 2 ^ (m + 1) * S.length ≤ (S.map (countDiscMoves W)).sum + _
          rw [hS_nil]; simp
        · obtain ⟨dmax, hdm_in, hdm_max⟩ := exists_list_max_fin S hS_nil
          have hdm_ds : dmax ∈ ds := (List.mem_filter.mp hdm_in).1
          have hdm_u : u dmax = x := of_decide_eq_true (List.mem_filter.mp hdm_in).2
          have hxa : x ≠ a := fun e => hpegs_a (e ▸ hx)
          have hdm_moves : 1 ≤ countDiscMoves W dmax := by
            by_cases hz : countDiscMoves W dmax = 0
            · have heq := countDiscMoves_zero_eq W dmax hz
              exact absurd ((hu0 dmax hdm_ds).symm.trans (heq.trans hdm_u)) hxa.symm
            · omega
          obtain ⟨k₁, k₂, s₁, s₂, W₁, W₂, _, _, hne, hsame, htop, hs2_eq, _, hcnt⟩ :=
            walkData_split_last_move W dmax hdm_moves
          have hs2_x : s₂ dmax = x := hs2_eq.trans hdm_u
          let S' := S.erase dmax
          have hS'_nd : S'.Nodup := nodup_erase_of_nodup hS_nd
          have hS'_sub : ∀ d ∈ S', d ∈ ds := fun d hd =>
            (List.mem_filter.mp (List.mem_of_mem_erase hd)).1
          have hS'_u : ∀ d ∈ S', u d = x := fun d hd =>
            of_decide_eq_true (List.mem_filter.mp (List.mem_of_mem_erase hd)).2
          have hS'_lt : ∀ d ∈ S', d.val < dmax.val := fun d hd => by
            have hd_in : d ∈ S := List.mem_of_mem_erase hd
            have hd_ne : d ≠ dmax := fun e => not_mem_erase_self_of_nodup hS_nd (e ▸ hd)
            have hle := hdm_max d hd_in
            have hval_ne : d.val ≠ dmax.val := fun e => hd_ne (Fin.ext e)
            omega
          have hpre_bound : 2 ^ m * S'.length ≤
              (S'.map (countDiscMoves W₁)).sum + stackConst p m := by
            by_cases hs1a : s₁ dmax = a
            · let c₁ := s₂ dmax
              have hc1a : c₁ ≠ a := by rw [← hs1a]; exact hne.symm
              let pegs1 := ((List.finRange p).erase a).erase c₁
              have hpegs1_nd : pegs1.Nodup :=
                nodup_erase_of_nodup (nodup_erase_of_nodup (List.nodup_finRange p))
              have hpegs1_a : a ∉ pegs1 := fun hmem =>
                not_mem_erase_self_of_nodup (List.nodup_finRange p) (List.mem_of_mem_erase hmem)
              have hc1_er : c₁ ∈ (List.finRange p).erase a :=
                mem_erase_of_ne (List.mem_finRange c₁) hc1a
              have hpegs1_len : pegs1.length ≤ p - 2 := by
                have h1 := erase_length_of_mem (List.mem_finRange a)
                have h2 := erase_length_of_mem hc1_er
                simp only [List.length_finRange] at h1
                dsimp [pegs1]; omega
              have hcov1 : ∀ d ∈ S', s₁ d ∈ pegs1 := fun d hd => by
                have htp := htop d (hS'_lt d hd)
                have hnea : s₁ d ≠ a := by rw [← hs1a]; exact htp.1
                have hnec1 : s₁ d ≠ c₁ := htp.2
                exact mem_erase_of_ne (mem_erase_of_ne (List.mem_finRange _) hnea) hnec1
              exact hanoi_subset_moves_lower_iter m hp a pegs1 hpegs1_nd hpegs1_a hpegs1_len
                S' hS'_nd W₁ (fun d hd => hu0 d (hS'_sub d hd)) hcov1
            · obtain ⟨_, _, p₁, p₂, P₁, _, _, _, hne_p, _, htop_p, hp1_eq, hcnt_p⟩ :=
                walkData_split_first_move W₁ dmax (fun e => hs1a ((hu0 dmax hdm_ds).symm.trans e).symm)
              have hp1a : p₁ dmax = a := hp1_eq.trans (hu0 dmax hdm_ds)
              let c₁ := p₂ dmax
              have hc1a : c₁ ≠ a := by rw [← hp1a]; exact hne_p.symm
              let pegs1 := ((List.finRange p).erase a).erase c₁
              have hpegs1_nd : pegs1.Nodup :=
                nodup_erase_of_nodup (nodup_erase_of_nodup (List.nodup_finRange p))
              have hpegs1_a : a ∉ pegs1 := fun hmem =>
                not_mem_erase_self_of_nodup (List.nodup_finRange p) (List.mem_of_mem_erase hmem)
              have hc1_er : c₁ ∈ (List.finRange p).erase a :=
                mem_erase_of_ne (List.mem_finRange c₁) hc1a
              have hpegs1_len : pegs1.length ≤ p - 2 := by
                have h1 := erase_length_of_mem (List.mem_finRange a)
                have h2 := erase_length_of_mem hc1_er
                simp only [List.length_finRange] at h1
                dsimp [pegs1]; omega
              have hcov1 : ∀ d ∈ S', p₁ d ∈ pegs1 := fun d hd => by
                have htp := htop_p d (hS'_lt d hd)
                have hnea : p₁ d ≠ a := by rw [← hp1a]; exact htp.1
                have hnec1 : p₁ d ≠ c₁ := htp.2
                exact mem_erase_of_ne (mem_erase_of_ne (List.mem_finRange _) hnea) hnec1
              have ih1 := hanoi_subset_moves_lower_iter m hp a pegs1 hpegs1_nd hpegs1_a hpegs1_len
                S' hS'_nd P₁ (fun d hd => hu0 d (hS'_sub d hd)) hcov1
              have hle_p : (S'.map (countDiscMoves P₁)).sum ≤ (S'.map (countDiscMoves W₁)).sum :=
                sum_map_le_of_le S' _ _ (fun d _ => by rw [hcnt_p d]; omega)
              omega
          have hpost_bound : 2 ^ m * S'.length ≤
              (S'.map (countDiscMoves W₂)).sum + stackConst p m := by
            let c₂ := s₁ dmax
            have hc2x : c₂ ≠ x := by rw [← hs2_x]; exact hne
            let pegs2 := ((List.finRange p).erase x).erase c₂
            have hpegs2_nd : pegs2.Nodup :=
              nodup_erase_of_nodup (nodup_erase_of_nodup (List.nodup_finRange p))
            have hpegs2_x : x ∉ pegs2 := fun hmem =>
              not_mem_erase_self_of_nodup (List.nodup_finRange p) (List.mem_of_mem_erase hmem)
            have hc2_er : c₂ ∈ (List.finRange p).erase x :=
              mem_erase_of_ne (List.mem_finRange c₂) hc2x
            have hpegs2_len : pegs2.length ≤ p - 2 := by
              have h1 := erase_length_of_mem (List.mem_finRange x)
              have h2 := erase_length_of_mem hc2_er
              simp only [List.length_finRange] at h1
              dsimp [pegs2]; omega
            have hcov2 : ∀ d ∈ S', s₂ d ∈ pegs2 := fun d hd => by
              have hne_dm : d ≠ dmax := fun e => not_mem_erase_self_of_nodup hS_nd (e ▸ hd)
              have hsame_d : s₁ d = s₂ d := hsame d hne_dm
              have htp := htop d (hS'_lt d hd)
              have hnec2 : s₂ d ≠ c₂ := by rw [← hsame_d]; exact htp.1
              have hnex : s₂ d ≠ x := by rw [← hsame_d, ← hs2_x]; exact htp.2
              exact mem_erase_of_ne (mem_erase_of_ne (List.mem_finRange _) hnex) hnec2
            let W₂s := WalkData.symm hanoiAdj_symm W₂
            have ih2 := hanoi_subset_moves_lower_iter m hp x pegs2 hpegs2_nd hpegs2_x hpegs2_len
              S' hS'_nd W₂s hS'_u hcov2
            have hmap_symm : S'.map (countDiscMoves W₂s) = S'.map (countDiscMoves W₂) :=
              List.map_congr_left (fun d _ => countDiscMoves_symm W₂ d)
            rw [hmap_symm] at ih2
            exact ih2
          have hsum_split : (S'.map (countDiscMoves W)).sum =
              (S'.map (countDiscMoves W₁)).sum + (S'.map (countDiscMoves W₂)).sum := by
            have hleft : S'.map (countDiscMoves W) =
                S'.map (fun d => countDiscMoves W₁ d + stepMoves s₁ s₂ d + countDiscMoves W₂ d) :=
              List.map_congr_left (fun d _ => hcnt d)
            have hstep0 : ∀ d ∈ S', stepMoves s₁ s₂ d = 0 := fun d hd => by
              have hne_dm : d ≠ dmax := fun e => not_mem_erase_self_of_nodup hS_nd (e ▸ hd)
              simp [stepMoves, hsame d hne_dm]
            rw [hleft]
            have hdrop0 : S'.map (fun d => countDiscMoves W₁ d + stepMoves s₁ s₂ d + countDiscMoves W₂ d) =
                S'.map (fun d => countDiscMoves W₁ d + countDiscMoves W₂ d) :=
              List.map_congr_left (fun d hd => by rw [hstep0 d hd]; omega)
            rw [hdrop0, sum_map_add]
          have hsum_er := sum_map_erase_add (countDiscMoves W) S dmax hdm_in
          have hlen_er := erase_length_of_mem hdm_in
          change S'.length + 1 = S.length at hlen_er
          have hpow_ge1 : 1 ≤ 2 ^ (m + 1) := Nat.pow_pos (by omega)
          have hpow_twice : 2 ^ (m + 1) * S'.length = 2 ^ m * S'.length + 2 ^ m * S'.length := by
            rw [Nat.pow_succ, Nat.mul_comm (2 ^ m) 2, Nat.mul_assoc, Nat.two_mul]
          have hlen_S : S.length = S'.length + 1 := hlen_er.symm
          have hpow_S : 2 ^ (m + 1) * S.length = 2 ^ (m + 1) * S'.length + 2 ^ (m + 1) := by
            rw [hlen_S, Nat.mul_add, Nat.mul_one]
          change 2 ^ (m + 1) * S.length ≤
            (S.map (countDiscMoves W)).sum + (2 * stackConst p m + 2 ^ (m + 1) - 1)
          change (S.map (countDiscMoves W)).sum = countDiscMoves W dmax + (S'.map (countDiscMoves W)).sum at hsum_er
          rw [hpow_S, hpow_twice, hsum_er, hsum_split]
          omega
      have htotal := sum_map_filter_pegs_const (2 ^ (m + 1)) (2 * stackConst p m + 2 ^ (m + 1) - 1)
        (countDiscMoves W) pegs ds u hpegs_nd hu hstack
      have hmul_const : pegs.length * (2 * stackConst p m + 2 ^ (m + 1) - 1) ≤
          (p - 2) * (2 * stackConst p m + 2 ^ (m + 1) - 1) :=
        Nat.mul_le_mul_right _ hpegs_len
      change 2 ^ (m + 1) * ds.length ≤
        (ds.map (countDiscMoves W)).sum + pegs.length * (2 * stackConst p m + 2 ^ (m + 1) - 1) at htotal
      change 2 ^ (m + 1) * ds.length ≤
        (ds.map (countDiscMoves W)).sum + (p - 2) * (2 * stackConst p m + 2 ^ (m + 1) - 1)
      omega

/-- Arbitrary-depth super-linear lower-bound hierarchy for extreme-state distances in `H_p^n`:
    for ALL `p ≥ 3`, `n ≥ 1`, and ANY recursion depth `m ≥ 0`, every legal `extState a → extState b`
    walk of length `k` satisfies `2 ^ (m + 1) * n + 1 ≤ k + 2 * stackConst p m + 2 ^ (m + 1)`.
    In particular `m = 0` recovers `2 * n - 1 ≤ k` and `m = 1` recovers `4 * n - 2 * p + 1 ≤ k`,
    while larger `m` yield arbitrarily steep exponential slopes `2 ^ (m + 1)` beating any fixed linear bound. -/
theorem hanoi_ext_dist_lower_iterated {p n k : Nat} (hp : 3 ≤ p) (hn : 1 ≤ n) (m : Nat)
    (a b : Fin p) (hab : a ≠ b)
    (hw : Walk (HanoiAdj (p := p) (n := n)) (extState a) (extState b) k) :
    2 ^ (m + 1) * n + 1 ≤ k + 2 * stackConst p m + 2 ^ (m + 1) := by
  obtain ⟨W⟩ := hw.toNonempty
  let dtop : Fin n := ⟨n - 1, by omega⟩
  have htop_diff : extState (n := n) a dtop ≠ extState (n := n) b dtop := hab
  have htop_cnt : 1 ≤ countDiscMoves W dtop := by
    by_cases hz : countDiscMoves W dtop = 0
    · exact absurd (countDiscMoves_zero_eq W dtop hz) htop_diff
    · omega
  obtain ⟨kpre, k2, u_last, v_last, Wpre, W2, _, _, hne_last, hsame_last, htop_last, hvlast_eq, _, hcnt_all⟩ :=
    walkData_split_last_move W dtop htop_cnt
  let ds : List (Fin n) := (List.finRange n).erase dtop
  have hds_nd : ds.Nodup := nodup_erase_of_nodup (List.nodup_finRange n)
  have hds_len : ds.length = n - 1 := by
    have := erase_length_of_mem (List.mem_finRange dtop)
    simp only [List.length_finRange] at this
    dsimp [ds]; omega
  have hds_lt : ∀ d ∈ ds, d.val < dtop.val := fun d hd => by
    have hne : d ≠ dtop := fun e => not_mem_erase_self_of_nodup (List.nodup_finRange n) (e ▸ hd)
    have hlt := d.isLt
    have hvn : d.val ≠ dtop.val := fun e => hne (Fin.ext e)
    dsimp [dtop] at *; omega
  have hpre_bound : 2 ^ m * (n - 1) ≤ (ds.map (countDiscMoves Wpre)).sum + stackConst p m := by
    by_cases hula : u_last dtop = a
    · let c1 := v_last dtop
      have hc1a : c1 ≠ a := by rw [← hula]; exact hne_last.symm
      let pegs1 := ((List.finRange p).erase a).erase c1
      have hpegs1_nd : pegs1.Nodup := nodup_erase_of_nodup (nodup_erase_of_nodup (List.nodup_finRange p))
      have hpegs1_a : a ∉ pegs1 := fun hmem =>
        not_mem_erase_self_of_nodup (List.nodup_finRange p) (List.mem_of_mem_erase hmem)
      have ha_er : c1 ∈ (List.finRange p).erase a := mem_erase_of_ne (List.mem_finRange c1) hc1a
      have hpegs1_len : pegs1.length ≤ p - 2 := by
        have h1 := erase_length_of_mem (List.mem_finRange a)
        have h2 := erase_length_of_mem ha_er
        simp only [List.length_finRange] at h1
        dsimp [pegs1]; omega
      have hcov1 : ∀ d ∈ ds, u_last d ∈ pegs1 := fun d hd => by
        have htp := htop_last d (hds_lt d hd)
        have hnea : u_last d ≠ a := by rw [← hula]; exact htp.1
        have hnec1 : u_last d ≠ c1 := htp.2
        exact mem_erase_of_ne (mem_erase_of_ne (List.mem_finRange _) hnea) hnec1
      have hsum1 := hanoi_subset_moves_lower_iter m hp a pegs1 hpegs1_nd hpegs1_a hpegs1_len
        ds hds_nd Wpre (fun _ _ => rfl) hcov1
      rwa [hds_len] at hsum1
    · obtain ⟨_, _, s1, s2, W1, _, _, _, hne1, _, htop1, hs1_eq, hcnt1⟩ :=
        walkData_split_first_move Wpre dtop (fun e => hula e.symm)
      let c1 := s2 dtop
      have hs1a : s1 dtop = a := hs1_eq
      have hc1a : c1 ≠ a := by rw [← hs1a]; exact hne1.symm
      let pegs1 := ((List.finRange p).erase a).erase c1
      have hpegs1_nd : pegs1.Nodup := nodup_erase_of_nodup (nodup_erase_of_nodup (List.nodup_finRange p))
      have hpegs1_a : a ∉ pegs1 := fun hmem =>
        not_mem_erase_self_of_nodup (List.nodup_finRange p) (List.mem_of_mem_erase hmem)
      have ha_er : c1 ∈ (List.finRange p).erase a := mem_erase_of_ne (List.mem_finRange c1) hc1a
      have hpegs1_len : pegs1.length ≤ p - 2 := by
        have h1 := erase_length_of_mem (List.mem_finRange a)
        have h2 := erase_length_of_mem ha_er
        simp only [List.length_finRange] at h1
        dsimp [pegs1]; omega
      have hcov1 : ∀ d ∈ ds, s1 d ∈ pegs1 := fun d hd => by
        have htp := htop1 d (hds_lt d hd)
        have hnea : s1 d ≠ a := by rw [← hs1a]; exact htp.1
        have hnec1 : s1 d ≠ c1 := htp.2
        exact mem_erase_of_ne (mem_erase_of_ne (List.mem_finRange _) hnea) hnec1
      have hsum1 := hanoi_subset_moves_lower_iter m hp a pegs1 hpegs1_nd hpegs1_a hpegs1_len
        ds hds_nd W1 (fun _ _ => rfl) hcov1
      have hle_pre : (ds.map (countDiscMoves W1)).sum ≤ (ds.map (countDiscMoves Wpre)).sum :=
        sum_map_le_of_le ds _ _ (fun x _ => by rw [hcnt1 x]; omega)
      rw [hds_len] at hsum1
      omega
  have hpost_bound : 2 ^ m * (n - 1) ≤ (ds.map (countDiscMoves W2)).sum + stackConst p m := by
    let c2 := u_last dtop
    have hvlb : v_last dtop = b := hvlast_eq
    have hc2b : c2 ≠ b := by rw [← hvlb]; exact hne_last
    let pegs2 := ((List.finRange p).erase b).erase c2
    have hpegs2_nd : pegs2.Nodup := nodup_erase_of_nodup (nodup_erase_of_nodup (List.nodup_finRange p))
    have hpegs2_b : b ∉ pegs2 := fun hmem =>
      not_mem_erase_self_of_nodup (List.nodup_finRange p) (List.mem_of_mem_erase hmem)
    have hb_er : c2 ∈ (List.finRange p).erase b := mem_erase_of_ne (List.mem_finRange c2) hc2b
    have hpegs2_len : pegs2.length ≤ p - 2 := by
      have h1 := erase_length_of_mem (List.mem_finRange b)
      have h2 := erase_length_of_mem hb_er
      simp only [List.length_finRange] at h1
      dsimp [pegs2]; omega
    have hsame_v : ∀ d ∈ ds, u_last d = v_last d := fun d hd => by
      have hne : d ≠ dtop := fun e => not_mem_erase_self_of_nodup (List.nodup_finRange n) (e ▸ hd)
      exact hsame_last d hne
    have hcov2 : ∀ d ∈ ds, v_last d ∈ pegs2 := fun d hd => by
      have htp := htop_last d (hds_lt d hd)
      have hnec2 : v_last d ≠ c2 := by rw [← hsame_v d hd]; exact htp.1
      have hneb : v_last d ≠ b := by rw [← hsame_v d hd, ← hvlb]; exact htp.2
      exact mem_erase_of_ne (mem_erase_of_ne (List.mem_finRange _) hneb) hnec2
    let W2s := WalkData.symm hanoiAdj_symm W2
    have hsum2 := hanoi_subset_moves_lower_iter m hp b pegs2 hpegs2_nd hpegs2_b hpegs2_len
      ds hds_nd W2s (fun _ _ => rfl) hcov2
    have hmap_symm : ds.map (countDiscMoves W2s) = ds.map (countDiscMoves W2) :=
      List.map_congr_left (fun x _ => countDiscMoves_symm W2 x)
    rw [hmap_symm, hds_len] at hsum2
    exact hsum2
  have hsum_split : (ds.map (countDiscMoves W)).sum =
      (ds.map (countDiscMoves Wpre)).sum + (ds.map (countDiscMoves W2)).sum := by
    have hleft : ds.map (countDiscMoves W) =
        ds.map (fun x => countDiscMoves Wpre x + stepMoves u_last v_last x + countDiscMoves W2 x) :=
      List.map_congr_left (fun x _ => hcnt_all x)
    have hstep0 : ∀ x ∈ ds, stepMoves u_last v_last x = 0 := fun x hx => by
      have hne : x ≠ dtop := fun e => not_mem_erase_self_of_nodup (List.nodup_finRange n) (e ▸ hx)
      simp [stepMoves, hsame_last x hne]
    rw [hleft]
    have hdrop0 : ds.map (fun x => countDiscMoves Wpre x + stepMoves u_last v_last x + countDiscMoves W2 x) =
        ds.map (fun x => countDiscMoves Wpre x + countDiscMoves W2 x) :=
      List.map_congr_left (fun x hx => by rw [hstep0 x hx]; omega)
    rw [hdrop0, sum_map_add]
  have hlen_er := sum_map_erase_add (countDiscMoves W) (List.finRange n) dtop (List.mem_finRange dtop)
  change ((List.finRange n).map (countDiscMoves W)).sum = countDiscMoves W dtop + (ds.map (countDiscMoves W)).sum at hlen_er
  rw [countDiscMoves_sum_eq_len W] at hlen_er
  have hpow_twice : 2 ^ (m + 1) * (n - 1) = 2 ^ m * (n - 1) + 2 ^ m * (n - 1) := by
    rw [Nat.pow_succ, Nat.mul_comm (2 ^ m) 2, Nat.mul_assoc, Nat.two_mul]
  have hn_split : n = (n - 1) + 1 := by omega
  have hpow_n : 2 ^ (m + 1) * n = 2 ^ (m + 1) * (n - 1) + 2 ^ (m + 1) := by
    calc 2 ^ (m + 1) * n = 2 ^ (m + 1) * ((n - 1) + 1) := congrArg (2 ^ (m + 1) * ·) hn_split
      _ = 2 ^ (m + 1) * (n - 1) + 2 ^ (m + 1) * 1 := Nat.mul_add ..
      _ = 2 ^ (m + 1) * (n - 1) + 2 ^ (m + 1) := by rw [Nat.mul_one]
  omega

/-! ## Section 1.21: Complete Proof of Bousch's 4-Peg Frame–Stewart Theorem (`p = 4`, All `n ≥ 1`) -/

/-! ### Part 1: Triangular numbers `delta`, triangular root `troot` (`∇`), and `phi4` -/

def delta (r : Nat) : Nat := r * (r + 1) / 2

theorem delta_zero : delta 0 = 0 := rfl

theorem delta_succ (r : Nat) : delta (r + 1) = delta r + (r + 1) := by
  dsimp only [delta]
  have h : (r + 1) * (r + 1 + 1) = r * (r + 1) + (r + 1) * 2 := by
    calc (r + 1) * (r + 1 + 1) = (r + 1) * (r + 2) := rfl
      _ = (r + 1) * r + (r + 1) * 2 := Nat.mul_add (r + 1) r 2
      _ = r * (r + 1) + (r + 1) * 2 := by rw [Nat.mul_comm (r + 1) r]
  rw [h, Nat.add_mul_div_right _ _ (by decide : 0 < 2)]

theorem delta_mono {a b : Nat} (h : a ≤ b) : delta a ≤ delta b := by
  obtain ⟨d, rfl⟩ : ∃ d, b = a + d := ⟨b - a, by omega⟩
  induction d with
  | zero => exact Nat.le_refl _
  | succ k ih =>
      rw [← Nat.add_assoc, delta_succ]
      exact Nat.le_trans (ih (by omega)) (by omega)

theorem delta_strict_mono {a b : Nat} (h : a < b) : delta a < delta b := by
  have h1 := delta_mono (a := a + 1) (b := b) h
  rw [delta_succ] at h1
  omega

theorem lt_delta_succ_self : ∀ i : Nat, i < delta (i + 1)
  | 0 => by decide
  | i + 1 => by
      have ih := lt_delta_succ_self i
      rw [delta_succ]
      omega

def trootAux (i : Nat) : Nat → Nat
  | 0 => 0
  | r + 1 => if delta (r + 1) ≤ i then r + 1 else trootAux i r

def troot (i : Nat) : Nat := trootAux i i

theorem trootAux_spec (i : Nat) : ∀ m : Nat, i < delta (m + 1) →
    delta (trootAux i m) ≤ i ∧ i < delta (trootAux i m + 1)
  | 0, hm => by
      dsimp only [trootAux]
      exact ⟨Nat.zero_le i, hm⟩
  | m + 1, hm => by
      dsimp only [trootAux]
      split
      · rename_i h; exact ⟨h, hm⟩
      · rename_i h; exact trootAux_spec i m (by omega)

theorem delta_troot_le (i : Nat) : delta (troot i) ≤ i :=
  (trootAux_spec i i (lt_delta_succ_self i)).1

theorem lt_delta_troot_succ (i : Nat) : i < delta (troot i + 1) :=
  (trootAux_spec i i (lt_delta_succ_self i)).2

theorem le_troot_iff (r i : Nat) : r ≤ troot i ↔ delta r ≤ i := by
  constructor
  · intro h
    exact Nat.le_trans (delta_mono h) (delta_troot_le i)
  · intro h
    apply Classical.byContradiction
    intro hnr
    have hlt : troot i + 1 ≤ r := by omega
    have h1 := delta_mono hlt
    have h2 := lt_delta_troot_succ i
    omega

theorem troot_lt_iff (r i : Nat) : troot i < r ↔ i < delta r := by
  have h := le_troot_iff r i
  omega

theorem troot_mono {a b : Nat} (h : a ≤ b) : troot a ≤ troot b :=
  (le_troot_iff (troot a) b).mpr (Nat.le_trans (delta_troot_le a) h)

theorem troot_delta (r : Nat) : troot (delta r) = r := by
  have h1 : r ≤ troot (delta r) := (le_troot_iff r (delta r)).mpr (Nat.le_refl _)
  have h2 : troot (delta r) < r + 1 := (troot_lt_iff (r + 1) (delta r)).mpr (by rw [delta_succ]; omega)
  omega

theorem troot_mod (m p : Nat) (hp : p < m + 1) : troot (delta m + p) = m := by
  have h1 : m ≤ troot (delta m + p) := (le_troot_iff m (delta m + p)).mpr (by omega)
  have h2 : troot (delta m + p) < m + 1 :=
    (troot_lt_iff (m + 1) (delta m + p)).mpr (by rw [delta_succ]; omega)
  omega

theorem troot_zero : troot 0 = 0 := rfl

theorem troot_ge_two_of_ge_three {n : Nat} (hn : 3 ≤ n) : 2 ≤ troot n := by
  apply (le_troot_iff 2 n).mpr
  have : delta 2 = 3 := by decide
  omega

def phi4 (n : Nat) : Nat := ((List.range n).map (fun i => 2 ^ troot i)).sum

theorem phi4_zero : phi4 0 = 0 := rfl

theorem phi4_succ (n : Nat) : phi4 (n + 1) = phi4 n + 2 ^ troot n := by
  dsimp only [phi4]
  rw [List.range_succ, List.map_append, List.sum_append]
  simp

theorem phi4_mono {a b : Nat} (h : a ≤ b) : phi4 a ≤ phi4 b := by
  obtain ⟨d, rfl⟩ : ∃ d, b = a + d := ⟨b - a, by omega⟩
  induction d with
  | zero => exact Nat.le_refl _
  | succ k ih =>
      rw [← Nat.add_assoc, phi4_succ]
      exact Nat.le_trans (ih (by omega)) (Nat.le_add_right _ _)

theorem phi4_add_const (m : Nat) : ∀ len : Nat, len ≤ m + 1 →
    phi4 (delta m + len) = phi4 (delta m) + len * 2 ^ m
  | 0, _ => by simp
  | len + 1, h => by
      have ih := phi4_add_const m len (by omega)
      rw [show delta m + (len + 1) = (delta m + len) + 1 by omega, phi4_succ, ih, troot_mod m len h]
      rw [Nat.succ_mul]
      omega

theorem phi4_delta : ∀ l : Nat, phi4 (delta l) + 2 ^ l = l * 2 ^ l + 1
  | 0 => by decide
  | l + 1 => by
      have ih := phi4_delta l
      rw [delta_succ, phi4_add_const l (l + 1) (Nat.le_refl _)]
      have hpow : 2 ^ (l + 1) = 2 * 2 ^ l := by rw [Nat.pow_succ, Nat.mul_comm]
      rw [hpow]
      have hmul1 : (l + 1) * 2 ^ l = l * 2 ^ l + 2 ^ l := by rw [Nat.add_mul, Nat.one_mul]
      have hmul2 : (l + 1) * (2 * 2 ^ l) = 2 * (l * 2 ^ l) + 2 * 2 ^ l := by
        rw [Nat.add_mul, Nat.one_mul, Nat.mul_left_comm l 2 (2 ^ l)]
      rw [hmul1, hmul2]
      omega

theorem phi4_mod (m p : Nat) (hp : p ≤ m + 1) :
    phi4 (delta m + p) + 2 ^ m = (m + p) * 2 ^ m + 1 := by
  rw [phi4_add_const m p hp]
  have h1 := phi4_delta m
  have h2 : (m + p) * 2 ^ m = m * 2 ^ m + p * 2 ^ m := Nat.add_mul ..
  omega

theorem le_delta : ∀ k : Nat, k ≤ delta k
  | 0 => Nat.le_refl _
  | k + 1 => by
      have ih := le_delta k
      rw [delta_succ]; omega

theorem phi4_fs_rec (n : Nat) (hn : 1 ≤ n) :
    let r := troot (n - 1) + 1
    r ≤ n ∧ phi4 n = 2 * phi4 (n - r) + (2 ^ r - 1) := by
  let m := troot (n - 1)
  have hdm_le : delta m ≤ n - 1 := delta_troot_le (n - 1)
  have hn_lt : n - 1 < delta (m + 1) := lt_delta_troot_succ (n - 1)
  rw [delta_succ] at hn_lt
  let p := n - delta m
  have hp_pos : 1 ≤ p := by dsimp [p]; omega
  have hp_le : p ≤ m + 1 := by dsimp [p]; omega
  have hn_eq : n = delta m + p := by dsimp [p]; omega
  have hr_le : m + 1 ≤ n := by
    by_cases hm0 : m = 0
    · omega
    · have hdm := le_delta m
      omega
  refine ⟨hr_le, ?_⟩
  by_cases hm0 : m = 0
  · have hdm0 : delta m = 0 := by rw [hm0]; rfl
    have hn1 : n = 1 := by omega
    subst hn1
    have ht0 : troot 0 = 0 := rfl
    change phi4 1 = 2 * phi4 (1 - (troot 0 + 1)) + (2 ^ (troot 0 + 1) - 1)
    rw [ht0]; decide
  · obtain ⟨m', hm_eq⟩ : ∃ m', m = m' + 1 := ⟨m - 1, by omega⟩
    have hdm_lt : delta m' < n - (m' + 1) := by
      have hds := delta_succ m'
      rw [← hm_eq] at hds
      omega
    have hn_sub : n - (m' + 1 + 1) = delta m' + (p - 1) := by
      have hds := delta_succ m'
      dsimp [p]
      rw [← hm_eq] at hds
      omega
    have hp_le' : p ≤ (m' + 1) + 1 := by omega
    have hmod_n := phi4_mod (m' + 1) p hp_le'
    rw [← hm_eq, ← hn_eq] at hmod_n
    have hmod_k := phi4_mod m' (p - 1) (by omega)
    rw [← hn_sub] at hmod_k
    have h2p : 2 ^ (m' + 1) = 2 * 2 ^ m' := by rw [Nat.pow_succ, Nat.mul_comm]
    have h2r : 2 ^ (m' + 1 + 1) = 2 * 2 ^ (m' + 1) := by rw [Nat.pow_succ, Nat.mul_comm]
    have hpow_ge1 : 1 ≤ 2 ^ (m' + 1) := Nat.pow_pos (by omega)
    have h2m : 2 ^ m = 2 * 2 ^ m' := by rw [hm_eq, h2p]
    have hm1 : (m + p) * 2 ^ m = (m' + 1 + p) * 2 ^ (m' + 1) := by rw [hm_eq]
    rw [hm1] at hmod_n
    have hmul_eq : (m' + 1 + p) * 2 ^ (m' + 1) = 2 * ((m' + (p - 1)) * 2 ^ m') + 2 * 2 ^ (m' + 1) := by
      have hsub : m' + 1 + p = (m' + (p - 1)) + 2 := by omega
      rw [hsub, Nat.add_mul, h2p, Nat.mul_left_comm 2 (m' + (p - 1)) (2 ^ m')]
    have htm : troot (n - 1) = m' + 1 := hm_eq
    simp only [htm]
    omega

theorem frameStewart_4_le_phi4 : ∀ n : Nat, frameStewart 4 n ≤ phi4 n
  | 0 => by simp [frameStewart, fsRow_zero, phi4_zero]
  | n + 1 => by
      have hrec := phi4_fs_rec (n + 1) (by omega)
      change troot n + 1 ≤ n + 1 ∧ phi4 (n + 1) = 2 * phi4 (n + 1 - (troot n + 1)) + (2 ^ (troot n + 1) - 1) at hrec
      let r := troot n + 1
      let k := (n + 1) - r
      have hk_lt : k < n + 1 := by
        change (n + 1) - (troot n + 1) < n + 1
        omega
      have hfs := fsRow_succ_succ_le 0 n k (by omega)
      have hsub_eq : n + 1 - k = r := by dsimp [k, r]; omega
      rw [hsub_eq] at hfs
      change fsRow 1 (n + 1) ≤ 2 * fsRow 1 k + fsRow 0 r at hfs
      have ih := frameStewart_4_le_phi4 k
      change fsRow 1 k ≤ phi4 k at ih
      have hrow0 : fsRow 0 r = 2 ^ r - 1 := rfl
      have hk_eq : k = n + 1 - (troot n + 1) := rfl
      have hr_eq : r = troot n + 1 := rfl
      rw [← hk_eq, ← hr_eq] at hrec
      change fsRow 1 (n + 1) ≤ phi4 (n + 1)
      omega

/-! ### Part 2: Bousch's Potential `psi (E : List Nat) : Nat` -/

def psiSum (l : Nat) (E : List Nat) : Nat :=
  (E.map (fun i => 2 ^ min (troot i) l)).sum

def psiAuxNat (l : Nat) (E : List Nat) : Nat :=
  ((2 ^ l - 1) + psiSum l E) - l * 2 ^ l

def psiBound (E : List Nat) : Nat :=
  max E.length ((E.map troot).foldl max 0) + 1

def psi (E : List Nat) : Nat :=
  ((List.range (psiBound E)).map (fun l => psiAuxNat l E)).foldl max 0

def gtCount (l : Nat) (E : List Nat) : Nat :=
  (E.filter (fun i => decide (delta (l + 1) ≤ i))).length

def nodupUnion (E1 E2 : List Nat) : List Nat :=
  E1 ++ E2.filter (fun x => !E1.contains x)

theorem foldl_max_ge_init : ∀ (l : List Nat) (acc : Nat), acc ≤ l.foldl max acc
  | [], acc => Nat.le_refl _
  | x :: xs, acc => by
      simp only [List.foldl_cons]
      exact Nat.le_trans (Nat.le_max_left acc x) (foldl_max_ge_init xs (max acc x))

theorem mem_le_foldl_max : ∀ (l : List Nat) (acc x : Nat), x ∈ l → x ≤ l.foldl max acc
  | [], _, _, hx => by cases hx
  | a :: as, acc, x, hx => by
      simp only [List.foldl_cons]
      cases List.mem_cons.mp hx with
      | inl h =>
          subst h
          exact Nat.le_trans (Nat.le_max_right acc x) (foldl_max_ge_init as (max acc x))
      | inr h =>
          exact mem_le_foldl_max as (max acc a) x h

theorem foldl_max_eq_init_or_mem : ∀ (l : List Nat) (acc : Nat),
    l.foldl max acc = acc ∨ ∃ x ∈ l, l.foldl max acc = x
  | [], acc => Or.inl rfl
  | a :: as, acc => by
      simp only [List.foldl_cons]
      rcases foldl_max_eq_init_or_mem as (max acc a) with h | ⟨x, hx, hfold⟩
      · by_cases hca : acc ≤ a
        · have hmax : max acc a = a := Nat.max_eq_right hca
          rw [hmax] at h ⊢
          exact Or.inr ⟨a, List.mem_cons_self .., h⟩
        · have hmax : max acc a = acc := Nat.max_eq_left (by omega)
          rw [hmax] at h ⊢
          exact Or.inl h
      · exact Or.inr ⟨x, List.mem_cons_of_mem _ hx, hfold⟩

theorem psiBound_pos (E : List Nat) : 1 ≤ psiBound E := by
  dsimp only [psiBound]; omega

theorem psiAuxNat_le_of_lt_bound {l : Nat} {E : List Nat} (hl : l < psiBound E) :
    psiAuxNat l E ≤ psi E := by
  dsimp only [psi]
  exact mem_le_foldl_max _ 0 _ (List.mem_map.mpr ⟨l, List.mem_range.mpr hl, rfl⟩)

theorem psi_exists_argmax (E : List Nat) :
    ∃ l, l < psiBound E ∧ psi E = psiAuxNat l E := by
  dsimp only [psi]
  rcases foldl_max_eq_init_or_mem ((List.range (psiBound E)).map (fun l => psiAuxNat l E)) 0 with h0 | ⟨v, hv, hfold⟩
  · refine ⟨0, psiBound_pos E, ?_⟩
    have h0_le : psiAuxNat 0 E ≤ ((List.range (psiBound E)).map (fun l => psiAuxNat l E)).foldl max 0 :=
      mem_le_foldl_max _ 0 _ (List.mem_map.mpr ⟨0, List.mem_range.mpr (psiBound_pos E), rfl⟩)
    rw [h0] at h0_le ⊢
    omega
  · obtain ⟨l, hl, rfl⟩ := List.mem_map.mp hv
    exact ⟨l, List.mem_range.mp hl, hfold⟩

theorem psiSum_le_mul_pow (l : Nat) (E : List Nat) :
    psiSum l E ≤ E.length * 2 ^ l := by
  have hs := sum_map_le_of_le E (fun i => 2 ^ min (troot i) l) (fun _ => 2 ^ l)
    (fun _ _ => Nat.pow_le_pow_right (by omega) (Nat.min_le_right _ _))
  rwa [sum_map_const_eq_mul] at hs

theorem psiAuxNat_zero_of_ge_bound {l : Nat} {E : List Nat} (hl : psiBound E ≤ l) :
    psiAuxNat l E = 0 := by
  have hlen : E.length + 1 ≤ l := by
    have : E.length + 1 ≤ psiBound E := by
      dsimp only [psiBound]
      have := Nat.le_max_left E.length ((E.map troot).foldl max 0)
      omega
    omega
  have hsum_le := psiSum_le_mul_pow l E
  have h1 : E.length * 2 ^ l + 2 ^ l = (E.length + 1) * 2 ^ l := by
    rw [Nat.add_mul, Nat.one_mul]
  have h2 : (E.length + 1) * 2 ^ l ≤ l * 2 ^ l := Nat.mul_le_mul_right (2 ^ l) hlen
  have hpow : 1 ≤ 2 ^ l := Nat.pow_pos (by omega)
  dsimp only [psiAuxNat]
  omega

theorem psiAuxNat_le_psi (l : Nat) (E : List Nat) : psiAuxNat l E ≤ psi E := by
  by_cases hl : l < psiBound E
  · exact psiAuxNat_le_of_lt_bound hl
  · rw [psiAuxNat_zero_of_ge_bound (by omega)]; exact Nat.zero_le _

theorem psi_nil : psi [] = 0 := by
  obtain ⟨l, _, hl⟩ := psi_exists_argmax []
  rw [hl]
  dsimp only [psiAuxNat, psiSum]
  simp only [List.map_nil, List.sum_nil, Nat.add_zero]
  clear hl
  induction l with
  | zero => decide
  | succ k ih =>
      have hpow : 1 ≤ 2 ^ k := Nat.pow_pos (by omega)
      have h2 : 2 ^ (k + 1) = 2 * 2 ^ k := by rw [Nat.pow_succ, Nat.mul_comm]
      have hmul : (k + 1) * (2 * 2 ^ k) = 2 * (k * 2 ^ k) + 2 * 2 ^ k := by
        rw [Nat.add_mul, Nat.one_mul, Nat.mul_left_comm k 2 (2 ^ k)]
      rw [h2, hmul]
      omega

theorem psiSum_mono_subset (l : Nat) : ∀ {E1 E2 : List Nat},
    E1.Nodup → (∀ x ∈ E1, x ∈ E2) → psiSum l E1 ≤ psiSum l E2
  | [], E2, _, _ => Nat.zero_le _
  | x :: xs, E2, hnd, hsub => by
      have hnd' := List.nodup_cons.mp hnd
      have hx2 : x ∈ E2 := hsub x (List.mem_cons_self ..)
      have hsub' : ∀ y ∈ xs, y ∈ E2.erase x := fun y hy => by
        have hne : y ≠ x := fun e => hnd'.1 (e ▸ hy)
        exact mem_erase_of_ne (hsub y (List.mem_cons_of_mem _ hy)) hne
      have ih := psiSum_mono_subset l hnd'.2 hsub'
      have her := sum_map_erase_add (fun i => 2 ^ min (troot i) l) E2 x hx2
      dsimp only [psiSum] at ih ⊢
      simp only [List.map_cons, List.sum_cons]
      omega

theorem psi_sub {E1 E2 : List Nat} (hnd1 : E1.Nodup) (hsub : ∀ x ∈ E1, x ∈ E2) :
    psi E1 ≤ psi E2 := by
  obtain ⟨l, _, hl⟩ := psi_exists_argmax E1
  rw [hl]
  have hs := psiSum_mono_subset l hnd1 hsub
  have h1 : psiAuxNat l E1 ≤ psiAuxNat l E2 := by
    dsimp only [psiAuxNat]; omega
  exact Nat.le_trans h1 (psiAuxNat_le_psi l E2)

theorem nat_add_one_le_two_pow : ∀ k : Nat, k + 1 ≤ 2 ^ k
  | 0 => by decide
  | k + 1 => by
      have ih := nat_add_one_le_two_pow k
      rw [Nat.pow_succ, Nat.mul_comm]
      omega

theorem psi_exp (E : List Nat) : psi E ≤ 2 ^ E.length - 1 := by
  obtain ⟨l, _, hpsi⟩ := psi_exists_argmax E
  rw [hpsi]
  dsimp only [psiAuxNat]
  have hs := psiSum_le_mul_pow l E
  have hm_pos : 1 ≤ 2 ^ E.length := Nat.pow_pos (by omega)
  have hl_pos : 1 ≤ 2 ^ l := Nat.pow_pos (by omega)
  by_cases hml : E.length ≤ l
  · have h1 : E.length * 2 ^ l ≤ l * 2 ^ l := Nat.mul_le_mul_right (2 ^ l) hml
    by_cases heq : E.length = l
    · subst heq; omega
    · have h2 : (E.length + 1) * 2 ^ l ≤ l * 2 ^ l := Nat.mul_le_mul_right (2 ^ l) (by omega)
      have h3 : (E.length + 1) * 2 ^ l = E.length * 2 ^ l + 2 ^ l := by rw [Nat.add_mul, Nat.one_mul]
      omega
  · let d := E.length - l
    have hdl : d + l = E.length := by dsimp [d]; omega
    have hm_split : E.length * 2 ^ l = d * 2 ^ l + l * 2 ^ l := by
      calc E.length * 2 ^ l = (d + l) * 2 ^ l := by rw [hdl]
        _ = d * 2 ^ l + l * 2 ^ l := Nat.add_mul d l (2 ^ l)
    have hd_pow := nat_add_one_le_two_pow d
    have hmul_pow : (d + 1) * 2 ^ l ≤ 2 ^ d * 2 ^ l := Nat.mul_le_mul_right (2 ^ l) hd_pow
    have h2dl : 2 ^ d * 2 ^ l = 2 ^ E.length := by
      rw [← Nat.pow_add, hdl]
    have hd1 : (d + 1) * 2 ^ l = d * 2 ^ l + 2 ^ l := by rw [Nat.add_mul, Nat.one_mul]
    omega

theorem psiSum_succ (l : Nat) (E : List Nat) :
    (2 ^ (l + 1) - 1) + psiSum (l + 1) E =
    ((2 ^ l - 1) + psiSum l E) + (gtCount l E + 1) * 2 ^ l := by
  have hl_pos : 1 ≤ 2 ^ l := Nat.pow_pos (by omega)
  have h2l : 2 ^ (l + 1) = 2 ^ l + 2 ^ l := by
    rw [Nat.pow_succ, Nat.mul_comm, Nat.two_mul]
  have hdiff : ∀ E : List Nat,
      psiSum (l + 1) E = psiSum l E + gtCount l E * 2 ^ l := by
    intro L
    induction L with
    | nil => simp [psiSum, gtCount]
    | cons x xs ih =>
        dsimp only [psiSum, gtCount] at ih ⊢
        simp only [List.map_cons, List.sum_cons]
        by_cases hgt : delta (l + 1) ≤ x
        · have hlt : l + 1 ≤ troot x := (le_troot_iff (l + 1) x).mpr hgt
          have hm1 : min (troot x) (l + 1) = l + 1 := Nat.min_eq_right hlt
          have hm2 : min (troot x) l = l := Nat.min_eq_right (by omega)
          have hd : decide (delta (l + 1) ≤ x) = true := decide_eq_true hgt
          have hfl : (x :: xs).filter (fun i => decide (delta (l + 1) ≤ i)) =
              x :: xs.filter (fun i => decide (delta (l + 1) ≤ i)) := by
            rw [List.filter_cons, hd]; rfl
          rw [hm1, hm2, hfl, List.length_cons, ih, h2l, Nat.succ_mul]
          omega
        · have hlt : troot x ≤ l := by
            have := (troot_lt_iff (l + 1) x).mpr (by omega)
            omega
          have hm1 : min (troot x) (l + 1) = troot x := Nat.min_eq_left (by omega)
          have hm2 : min (troot x) l = troot x := Nat.min_eq_left hlt
          have hd : decide (delta (l + 1) ≤ x) = false := decide_eq_false hgt
          have hfl : (x :: xs).filter (fun i => decide (delta (l + 1) ≤ i)) =
              xs.filter (fun i => decide (delta (l + 1) ≤ i)) := by
            rw [List.filter_cons, hd]; rfl
          rw [hm1, hm2, hfl, ih]
          omega
  rw [hdiff E, h2l, Nat.add_mul, Nat.one_mul]
  omega

theorem psiAuxNat_succ_le {l : Nat} {E : List Nat} (h : gtCount l E ≤ l + 1) :
    psiAuxNat (l + 1) E ≤ psiAuxNat l E := by
  dsimp only [psiAuxNat]
  have hs := psiSum_succ l E
  have hstep : (gtCount l E + 1) * 2 ^ l ≤ (l + 2) * 2 ^ l :=
    Nat.mul_le_mul_right (2 ^ l) (by omega)
  have hg : (l + 1) * 2 ^ (l + 1) = l * 2 ^ l + (l + 2) * 2 ^ l := by
    have h2l : 2 ^ (l + 1) = 2 * 2 ^ l := by rw [Nat.pow_succ, Nat.mul_comm]
    rw [h2l, Nat.add_mul, Nat.one_mul, Nat.mul_left_comm l 2 (2 ^ l), Nat.add_mul l 2 (2 ^ l)]
    omega
  omega

theorem psiAuxNat_le_succ {l : Nat} {E : List Nat} (h : l + 1 ≤ gtCount l E) :
    psiAuxNat l E ≤ psiAuxNat (l + 1) E := by
  dsimp only [psiAuxNat]
  have hs := psiSum_succ l E
  have hstep : (l + 2) * 2 ^ l ≤ (gtCount l E + 1) * 2 ^ l :=
    Nat.mul_le_mul_right (2 ^ l) (by omega)
  have hg : (l + 1) * 2 ^ (l + 1) = l * 2 ^ l + (l + 2) * 2 ^ l := by
    have h2l : 2 ^ (l + 1) = 2 * 2 ^ l := by rw [Nat.pow_succ, Nat.mul_comm]
    rw [h2l, Nat.add_mul, Nat.one_mul, Nat.mul_left_comm l 2 (2 ^ l), Nat.add_mul l 2 (2 ^ l)]
    omega
  omega

theorem exists_list_max_nat : ∀ (S : List Nat), S ≠ [] →
    ∃ dmax ∈ S, ∀ d ∈ S, d ≤ dmax
  | [], hne => absurd rfl hne
  | [x], _ => ⟨x, List.mem_cons_self .., fun d hd => by
      cases List.mem_cons.mp hd with | inl h => subst h; exact Nat.le_refl _ | inr h => cases h⟩
  | x :: y :: xs, _ => by
      obtain ⟨m, hm_in, hm_max⟩ := exists_list_max_nat (y :: xs) (by intro h; cases h)
      by_cases hxm : m ≤ x
      · refine ⟨x, List.mem_cons_self .., fun d hd => ?_⟩
        cases List.mem_cons.mp hd with
        | inl h => subst h; exact Nat.le_refl _
        | inr h => exact Nat.le_trans (hm_max d h) hxm
      · refine ⟨m, List.mem_cons_of_mem _ hm_in, fun d hd => ?_⟩
        cases List.mem_cons.mp hd with
        | inl h => subst h; omega
        | inr h => exact hm_max d h

theorem nodup_pmap_fin (B : Nat) : ∀ (l : List Nat) (hlt : ∀ x ∈ l, x < B),
    l.Nodup → (l.pmap (fun x h => (⟨x, h⟩ : Fin B)) hlt).Nodup
  | [], _, _ => List.nodup_nil
  | a :: as, hlt, hnd => by
      have hnd' := List.nodup_cons.mp hnd
      simp only [List.pmap_cons]
      refine List.nodup_cons.mpr ⟨fun hmem => ?_, ?_⟩
      · obtain ⟨b, hb_in, hba⟩ := List.mem_pmap.mp hmem
        have : a = b := (Fin.mk.inj hba).symm
        exact hnd'.1 (this ▸ hb_in)
      · exact nodup_pmap_fin B as _ hnd'.2

theorem nodup_nat_length_le_bound (l : List Nat) (B : Nat)
    (hnd : l.Nodup) (hlt : ∀ x ∈ l, x < B) : l.length ≤ B := by
  let gs : List (Fin B) := l.pmap (fun x h => ⟨x, h⟩) hlt
  have hgs_nd : gs.Nodup := nodup_pmap_fin B l hlt hnd
  have hlen : gs.length = l.length := List.length_pmap
  have hsub := nodup_length_le_of_subset gs (List.finRange B) hgs_nd (fun x _ => List.mem_finRange x)
  rw [List.length_finRange, hlen] at hsub
  exact hsub

theorem sum_range_mono_le_of_nodup (f : Nat → Nat) (hf : ∀ a b, a ≤ b → f a ≤ f b) :
    ∀ (m : Nat) (E : List Nat), E.length = m → E.Nodup →
      ((List.range m).map f).sum ≤ (E.map f).sum
  | 0, E, hlen, _ => by simp [List.range_zero]
  | m + 1, E, hlen, hnd => by
      have hne : E ≠ [] := fun h => by rw [h] at hlen; cases hlen
      obtain ⟨dmax, hdm_in, hdm_max⟩ := exists_list_max_nat E hne
      let E' := E.erase dmax
      have hnd' : E'.Nodup := nodup_erase_of_nodup hnd
      have hlen_er := erase_length_of_mem hdm_in
      have hlen' : E'.length = m := by dsimp [E']; omega
      have hlt_dm : ∀ x ∈ E', x < dmax := fun x hx => by
        have hne_dm : x ≠ dmax := fun e => not_mem_erase_self_of_nodup hnd (e ▸ hx)
        have hle := hdm_max x (List.mem_of_mem_erase hx)
        omega
      have hm_le : m ≤ dmax := hlen' ▸ nodup_nat_length_le_bound E' dmax hnd' hlt_dm
      have ih := sum_range_mono_le_of_nodup f hf m E' hlen' hnd'
      have hfm : f m ≤ f dmax := hf m dmax hm_le
      have hsum_er := sum_map_erase_add f E dmax hdm_in
      rw [List.range_succ, List.map_append, List.sum_append]
      change ((List.range m).map f).sum + [f m].sum ≤ (E.map f).sum
      change (E.map f).sum = f dmax + (E'.map f).sum at hsum_er
      simp only [List.sum_cons, List.sum_nil, Nat.add_zero]
      omega

theorem psiSum_range_le_of_nodup (l : Nat) {E : List Nat} (hnd : E.Nodup) :
    psiSum l (List.range E.length) ≤ psiSum l E :=
  sum_range_mono_le_of_nodup (fun i => 2 ^ min (troot i) l)
    (fun a b h => Nat.pow_le_pow_right (by omega) (by have := troot_mono h; omega))
    E.length E rfl hnd

theorem psi_card_le {E : List Nat} (hnd : E.Nodup) :
    psi (List.range E.length) ≤ psi E := by
  obtain ⟨l, _, hl⟩ := psi_exists_argmax (List.range E.length)
  rw [hl]
  have hs := psiSum_range_le_of_nodup l hnd
  have h1 : psiAuxNat l (List.range E.length) ≤ psiAuxNat l E := by
    dsimp only [psiAuxNat]; omega
  exact Nat.le_trans h1 (psiAuxNat_le_psi l E)

theorem range_filter_ge_length (n a : Nat) :
    ((List.range n).filter (fun i => decide (a ≤ i))).length = n - a := by
  induction n with
  | zero => simp
  | succ k ih =>
      rw [List.range_succ, List.filter_append, List.length_append]
      by_cases h : a ≤ k
      · have hd : decide (a ≤ k) = true := decide_eq_true h
        have hf : ([k].filter (fun i => decide (a ≤ i))).length = 1 := by simp [hd]
        rw [hf, ih]; omega
      · have hd : decide (a ≤ k) = false := decide_eq_false h
        have hf : ([k].filter (fun i => decide (a ≤ i))).length = 0 := by simp [hd]
        rw [hf, ih]; omega

theorem gtCount_range (l n : Nat) : gtCount l (List.range n) = n - delta (l + 1) :=
  range_filter_ge_length n (delta (l + 1))

theorem psiAuxNat_decr_of_ge {E : List Nat} {s : Nat}
    (hcnt : ∀ l, s ≤ l + 1 → gtCount l E ≤ l + 1) :
    ∀ {l₁ l₂ : Nat}, s - 1 ≤ l₁ → l₁ ≤ l₂ → psiAuxNat l₂ E ≤ psiAuxNat l₁ E
  | l₁, l₂, hs, hle => by
      obtain ⟨d, hd⟩ : ∃ d, l₂ = l₁ + d := ⟨l₂ - l₁, by omega⟩
      subst hd
      induction d with
      | zero => exact Nat.le_refl _
      | succ d ih =>
          have h1 : psiAuxNat (l₁ + d + 1) E ≤ psiAuxNat (l₁ + d) E :=
            psiAuxNat_succ_le (hcnt (l₁ + d) (by omega))
          exact Nat.le_trans h1 (ih (by omega))

theorem psiAuxNat_incr_of_le {E : List Nat} {B : Nat}
    (hcnt : ∀ l, l < B → l + 1 ≤ gtCount l E) :
    ∀ {l₁ l₂ : Nat}, l₁ ≤ l₂ → l₂ ≤ B → psiAuxNat l₁ E ≤ psiAuxNat l₂ E
  | l₁, l₂, h12, h2B => by
      obtain ⟨d, hd⟩ : ∃ d, l₂ = l₁ + d := ⟨l₂ - l₁, by omega⟩
      subst hd
      induction d with
      | zero => exact Nat.le_refl _
      | succ d ih =>
          have hstep : psiAuxNat (l₁ + d) E ≤ psiAuxNat (l₁ + d + 1) E :=
            psiAuxNat_le_succ (hcnt (l₁ + d) (by omega))
          exact Nat.le_trans (ih (by omega) (by omega)) hstep

theorem psi_range_eq (n : Nat) :
    psi (List.range n) = psiAuxNat (troot n - 1) (List.range n) := by
  by_cases hn : n = 0
  · subst hn; simp [psi_nil, troot_zero, psiAuxNat, psiSum]
  · obtain ⟨l, _, hpsi⟩ := psi_exists_argmax (List.range n)
    have h1_le : delta 1 ≤ n := by
      have hd1 : delta 1 = 1 := by decide
      omega
    have ht_pos : 1 ≤ troot n := (le_troot_iff 1 n).mpr h1_le
    have hge : ∀ l1, troot n - 1 ≤ l1 → gtCount l1 (List.range n) ≤ l1 + 1 := fun l1 hl1 => by
      rw [gtCount_range]
      by_cases hdn : delta (l1 + 1) ≤ n
      · have hn_lt : n < delta (troot n + 1) := lt_delta_troot_succ n
        have hdm : delta (troot n + 1) ≤ delta (l1 + 2) := delta_mono (by omega)
        have hds : delta (l1 + 2) = delta (l1 + 1) + (l1 + 2) := delta_succ (l1 + 1)
        omega
      · omega
    have hlt : ∀ l1, l1 < troot n - 1 → l1 + 1 ≤ gtCount l1 (List.range n) := fun l1 hl1 => by
      rw [gtCount_range]
      have h1 : delta (l1 + 2) ≤ delta (troot n) := delta_mono (by omega)
      have h2 := delta_troot_le n
      have hds : delta (l1 + 2) = delta (l1 + 1) + (l1 + 2) := delta_succ (l1 + 1)
      omega
    have hle : psiAuxNat l (List.range n) ≤ psiAuxNat (troot n - 1) (List.range n) := by
      by_cases hc : l ≤ troot n - 1
      · exact psiAuxNat_incr_of_le hlt hc (Nat.le_refl _)
      · have hc' : troot n - 1 ≤ l := by omega
        exact psiAuxNat_decr_of_ge (fun l1 hl1 => hge l1 (by omega)) (Nat.le_refl _) hc'
    have hup := psiAuxNat_le_psi (troot n - 1) (List.range n)
    omega

theorem psiSum_range_phi4 (l n : Nat) (hln : delta (l + 1) ≤ n) (_hn_lt : n < delta (l + 2)) :
    psiSum l (List.range n) = phi4 (delta (l + 1)) + (n - delta (l + 1)) * 2 ^ l := by
  have gen : ∀ d, d ≤ n →
      psiSum l (List.range d) =
      if d ≤ delta (l + 1) then phi4 d else phi4 (delta (l + 1)) + (d - delta (l + 1)) * 2 ^ l := by
    intro d hd
    induction d with
    | zero => simp [psiSum, phi4_zero]
    | succ k ih =>
        have ih' := ih (by omega)
        dsimp only [psiSum] at ih' ⊢
        rw [List.range_succ, List.map_append, List.sum_append]
        simp only [List.map_cons, List.sum_cons, List.map_nil, List.sum_nil, Nat.add_zero]
        by_cases hk : k + 1 ≤ delta (l + 1)
        · have hk0 : k ≤ delta (l + 1) := by omega
          simp only [hk0, ite_true] at ih'
          simp only [hk, ite_true]
          rw [phi4_succ]
          have htk : troot k < l + 1 := (troot_lt_iff (l + 1) k).mpr (by omega)
          have hm : min (troot k) l = troot k := Nat.min_eq_left (by omega)
          rw [hm, ih']
        · have hgk : delta (l + 1) ≤ k := by omega
          simp only [hk, ite_false]
          by_cases heq : k = delta (l + 1)
          · subst heq
            have hrefl : delta (l + 1) ≤ delta (l + 1) := Nat.le_refl _
            simp only [hrefl, ite_true] at ih'
            rw [ih']
            have htk : l + 1 ≤ troot (delta (l + 1)) := by rw [troot_delta]; exact Nat.le_refl _
            have hm : min (troot (delta (l + 1))) l = l := Nat.min_eq_right (by omega)
            rw [hm, Nat.add_sub_cancel_left, Nat.one_mul]
          · have hnot : ¬(k ≤ delta (l + 1)) := by omega
            simp only [hnot, ite_false] at ih'
            have htk : l + 1 ≤ troot k := (le_troot_iff (l + 1) k).mpr hgk
            have hm : min (troot k) l = l := Nat.min_eq_right (by omega)
            rw [hm, ih']
            have hsub : k + 1 - delta (l + 1) = (k - delta (l + 1)) + 1 := by omega
            rw [hsub, Nat.succ_mul]; omega
  have g := gen n (Nat.le_refl _)
  by_cases heq : n = delta (l + 1)
  · simp [heq] at g ⊢; exact g
  · have hnot : ¬(n ≤ delta (l + 1)) := by omega
    simp only [hnot, ite_false] at g
    exact g

theorem psi_range_phi4 : ∀ n : Nat, 2 * psi (List.range n) + 1 = phi4 (n + 1)
  | 0 => by simp [psi_nil, phi4_succ, phi4_zero, troot_zero]
  | n + 1 => by
      have h1_le : delta 1 ≤ n + 1 := by
        have hd1 : delta 1 = 1 := by decide
        omega
      have hm_pos : 1 ≤ troot (n + 1) := (le_troot_iff 1 (n + 1)).mpr h1_le
      let l := troot (n + 1) - 1
      have hl_succ : l + 1 = troot (n + 1) := by dsimp [l]; omega
      have hdm_le : delta (l + 1) ≤ n + 1 := by rw [hl_succ]; exact delta_troot_le (n + 1)
      have hn_lt : n + 1 < delta (l + 2) := by
        rw [show l + 2 = troot (n + 1) + 1 by omega]; exact lt_delta_troot_succ (n + 1)
      have hpsi_eq := psi_range_eq (n + 1)
      change psi (List.range (n + 1)) = psiAuxNat l (List.range (n + 1)) at hpsi_eq
      rw [hpsi_eq]
      dsimp only [psiAuxNat]
      rw [psiSum_range_phi4 l (n + 1) hdm_le hn_lt]
      let p := (n + 1) - delta (l + 1)
      have hp_le : p ≤ l + 1 := by
        have hds : delta (l + 2) = delta (l + 1) + (l + 2) := delta_succ (l + 1)
        dsimp [p]; omega
      have hn1_eq : n + 2 = delta (l + 1) + (p + 1) := by dsimp [p]; omega
      have hmod1 := phi4_delta (l + 1)
      have hmod2 := phi4_mod (l + 1) (p + 1) (by omega)
      rw [← hn1_eq] at hmod2
      have hpow_l : 1 ≤ 2 ^ l := Nat.pow_pos (by omega)
      have h2l : 2 ^ (l + 1) = 2 * 2 ^ l := by rw [Nat.pow_succ, Nat.mul_comm]
      have hmul1 : (l + 1) * 2 ^ (l + 1) = 2 * (l * 2 ^ l) + 2 * 2 ^ l := by
        rw [h2l, Nat.add_mul, Nat.one_mul, Nat.mul_left_comm l 2 (2 ^ l)]
      have hmul2 : (l + 1 + (p + 1)) * 2 ^ (l + 1) =
          (l + 1) * 2 ^ (l + 1) + p * (2 * 2 ^ l) + 2 * 2 ^ l := by
        rw [← h2l, show l + 1 + (p + 1) = (l + 1) + p + 1 by omega, Nat.add_mul, Nat.add_mul, Nat.one_mul, h2l]
      have hp_mul : 2 * (p * 2 ^ l) = p * (2 * 2 ^ l) := by rw [Nat.mul_left_comm]
      have hp_def : n + 1 - delta (l + 1) = p := rfl
      rw [hp_def]
      have hphi_d : phi4 (delta (l + 1)) = 2 * (l * 2 ^ l) + 1 := by omega
      rw [hphi_d]
      have hsub_cancel : (2 ^ l - 1) + (2 * (l * 2 ^ l) + 1 + p * 2 ^ l) - l * 2 ^ l =
          2 ^ l + l * 2 ^ l + p * 2 ^ l := by omega
      change 2 * (((2 ^ l - 1) + (2 * (l * 2 ^ l) + 1 + p * 2 ^ l)) - l * 2 ^ l) + 1 = phi4 (n + 2)
      rw [hsub_cancel]
      omega

theorem psi_range_succ (n : Nat) :
    psi (List.range (n + 1)) = psi (List.range n) + 2 ^ (troot (n + 1) - 1) := by
  have h1 := psi_range_phi4 n
  have h2 := psi_range_phi4 (n + 1)
  rw [phi4_succ (n + 1)] at h2
  have h1_le : delta 1 ≤ n + 1 := by
    have hd1 : delta 1 = 1 := by decide
    omega
  have ht_pos : 1 ≤ troot (n + 1) := (le_troot_iff 1 (n + 1)).mpr h1_le
  have hpow : 2 ^ troot (n + 1) = 2 * 2 ^ (troot (n + 1) - 1) := by
    calc 2 ^ troot (n + 1) = 2 ^ ((troot (n + 1) - 1) + 1) := congrArg (2 ^ ·) (by omega)
      _ = 2 ^ (troot (n + 1) - 1) * 2 := Nat.pow_succ ..
      _ = 2 * 2 ^ (troot (n + 1) - 1) := Nat.mul_comm ..
  omega

theorem psi_range_mono {a b : Nat} (h : a ≤ b) : psi (List.range a) ≤ psi (List.range b) := by
  obtain ⟨d, rfl⟩ : ∃ d, b = a + d := ⟨b - a, by omega⟩
  induction d with
  | zero => exact Nat.le_refl _
  | succ k ih =>
      rw [← Nat.add_assoc, psi_range_succ]
      exact Nat.le_trans (ih (by omega)) (Nat.le_add_right _ _)

theorem phi4_min_k (n : Nat) (hn : 1 ≤ n) :
    ∀ k : Nat, k < n → phi4 n ≤ 2 * phi4 k + (2 ^ (n - k) - 1) := by
  let m := troot (n - 1)
  let r := m + 1
  have hrec := phi4_fs_rec n hn
  dsimp only at hrec
  let k₀ := n - r
  have hk0_le : k₀ ≤ n := Nat.sub_le n r
  have hstep_dn : ∀ k : Nat, k < k₀ →
      2 * phi4 (k + 1) + (2 ^ (n - (k + 1)) - 1) ≤ 2 * phi4 k + (2 ^ (n - k) - 1) := by
    intro k hk
    have hlt_exp : troot k + 1 ≤ n - (k + 1) := by
      by_cases hm0 : m = 0
      · have hdm0 : delta m = 0 := by rw [hm0]; rfl
        have hn_lt' : n - 1 < 1 := by
          have := lt_delta_troot_succ (n - 1)
          change n - 1 < delta (m + 1) at this
          rw [hm0] at this
          exact this
        have hr1 : r = 1 := by dsimp [r]; omega
        have hk0z : k₀ = 0 := by dsimp [k₀]; omega
        omega
      · obtain ⟨m', hm_eq⟩ : ∃ m', m = m' + 1 := ⟨m - 1, by omega⟩
        have hdm_le : delta (m' + 1) ≤ n - 1 := by rw [← hm_eq]; exact delta_troot_le (n - 1)
        have hn_lt' : n - 1 < delta (m' + 1) + (m' + 2) := by
          have := lt_delta_troot_succ (n - 1)
          have hds := delta_succ (m' + 1)
          change n - 1 < delta (m + 1) at this
          rw [hm_eq, hds] at this
          exact this
        have hk_lt_dm : k < delta (m' + 1) := by
          dsimp [k₀, r] at hk
          rw [hm_eq] at hk
          omega
        have htk := (troot_lt_iff (m' + 1) k).mpr hk_lt_dm
        dsimp [k₀, r] at hk
        rw [hm_eq] at hk
        omega
    have hpow : 2 ^ (troot k + 1) ≤ 2 ^ (n - (k + 1)) := Nat.pow_le_pow_right (by omega) hlt_exp
    have hpow_k : 2 ^ (troot k + 1) = 2 * 2 ^ troot k := by rw [Nat.pow_succ, Nat.mul_comm]
    have hpow_n : 2 ^ (n - k) = 2 * 2 ^ (n - (k + 1)) := by
      rw [show n - k = (n - (k + 1)) + 1 by omega, Nat.pow_succ, Nat.mul_comm]
    have hp1 : 1 ≤ 2 ^ (n - (k + 1)) := Nat.pow_pos (by omega)
    rw [phi4_succ]
    omega
  have hstep_up : ∀ k : Nat, k₀ ≤ k → k + 1 < n →
      2 * phi4 k + (2 ^ (n - k) - 1) ≤ 2 * phi4 (k + 1) + (2 ^ (n - (k + 1)) - 1) := by
    intro k hk1 hk2
    have hle_exp : n - (k + 1) ≤ troot k + 1 := by
      by_cases hm0 : m = 0
      · have hn_lt := lt_delta_troot_succ (n - 1)
        have hdm1 : delta (m + 1) = 1 := by rw [hm0]; rfl
        omega
      · obtain ⟨m', hm_eq⟩ : ∃ m', m = m' + 1 := ⟨m - 1, by omega⟩
        have hdm_le : delta (m' + 1) ≤ n - 1 := by rw [← hm_eq]; exact delta_troot_le (n - 1)
        have hk_ge_dm' : delta m' ≤ k := by
          have hds := delta_succ m'
          dsimp [k₀, r] at hk1; omega
        have htk : m' ≤ troot k := (le_troot_iff m' k).mpr hk_ge_dm'
        dsimp [k₀, r] at hk1; omega
    have hpow : 2 ^ (n - (k + 1)) ≤ 2 ^ (troot k + 1) := Nat.pow_le_pow_right (by omega) hle_exp
    have hpow_k : 2 ^ (troot k + 1) = 2 * 2 ^ troot k := by rw [Nat.pow_succ, Nat.mul_comm]
    have hpow_n : 2 ^ (n - k) = 2 * 2 ^ (n - (k + 1)) := by
      rw [show n - k = (n - (k + 1)) + 1 by omega, Nat.pow_succ, Nat.mul_comm]
    have hp1 : 1 ≤ 2 ^ (n - (k + 1)) := Nat.pow_pos (by omega)
    rw [phi4_succ]
    omega
  have hdn : ∀ d : Nat, d ≤ k₀ →
      2 * phi4 k₀ + (2 ^ (n - k₀) - 1) ≤ 2 * phi4 (k₀ - d) + (2 ^ (n - (k₀ - d)) - 1) := by
    intro d hd
    induction d with
    | zero => simp
    | succ d ih =>
        have ih' := ih (by omega)
        have hk_sub : k₀ - d = (k₀ - (d + 1)) + 1 := by omega
        have hstep := hstep_dn (k₀ - (d + 1)) (by omega)
        rw [← hk_sub] at hstep
        omega
  have hup : ∀ d : Nat, k₀ + d < n →
      2 * phi4 k₀ + (2 ^ (n - k₀) - 1) ≤ 2 * phi4 (k₀ + d) + (2 ^ (n - (k₀ + d)) - 1) := by
    intro d hd
    induction d with
    | zero => simp
    | succ d ih =>
        have ih' := ih (by omega)
        have hstep := hstep_up (k₀ + d) (by omega) hd
        rw [show k₀ + (d + 1) = k₀ + d + 1 by omega]
        omega
  intro k hk
  have hbase : phi4 n = 2 * phi4 k₀ + (2 ^ (n - k₀) - 1) := by
    rw [show n - k₀ = r by dsimp [k₀]; omega]
    exact hrec.2
  rw [hbase]
  by_cases hkc : k ≤ k₀
  · have := hdn (k₀ - k) (by omega)
    rwa [show k₀ - (k₀ - k) = k by omega] at this
  · have := hup (k - k₀) (by omega)
    rwa [show k₀ + (k - k₀) = k by omega] at this

theorem phi4_leD (a : Nat) : ∀ b : Nat, phi4 (a + b) ≤ 2 * phi4 a + (2 ^ b - 1)
  | 0 => by simp; omega
  | b + 1 => by
      have h := phi4_min_k (a + (b + 1)) (by omega) a (by omega)
      rwa [show a + (b + 1) - a = b + 1 by omega] at h

theorem psi_range_leD (a : Nat) : ∀ b : Nat,
    psi (List.range (a + b)) ≤ 2 * psi (List.range a) + 2 ^ (b - 1)
  | 0 => by simp only [Nat.add_zero, Nat.zero_sub, Nat.pow_zero]; omega
  | b + 1 => by
      have h1 := psi_range_phi4 a
      have h2 := psi_range_phi4 (a + (b + 1))
      have hle := phi4_leD (a + 1) (b + 1)
      rw [show a + 1 + (b + 1) = a + (b + 1) + 1 by omega] at hle
      have hp : 2 ^ (b + 1) = 2 * 2 ^ b := by rw [Nat.pow_succ, Nat.mul_comm]
      have hp1 : 1 ≤ 2 ^ b := Nat.pow_pos (by omega)
      rw [Nat.add_sub_cancel]
      omega

theorem psi_range_SS_le (n : Nat) : 2 ^ (troot n + 1) ≤ psi (List.range (n + 2)) := by
  have hphi := psi_range_phi4 (n + 2)
  let r := troot n
  have hr_def : troot n = r := rfl
  rw [hr_def]
  have hdr_le : delta r ≤ n := delta_troot_le n
  have hmono : phi4 (delta r + 3) ≤ phi4 (n + 3) := phi4_mono (by omega)
  have hr_ge : 2 * 2 ^ (r + 1) + 1 ≤ phi4 (delta r + 3) := by
    by_cases hr0 : r = 0
    · rw [hr0]; decide
    · by_cases hr1 : r = 1
      · rw [hr1]; decide
      · have hr2 : 2 ≤ r := by omega
        have hadd : phi4 (delta r) + 3 * 2 ^ r ≤ phi4 (delta r + 3) := by
          have hs0 := phi4_succ (delta r)
          have hs1 := phi4_succ (delta r + 1)
          have hs2 := phi4_succ (delta r + 2)
          change phi4 (delta r + 2) = phi4 (delta r + 1) + 2 ^ troot (delta r + 1) at hs1
          change phi4 (delta r + 3) = phi4 (delta r + 2) + 2 ^ troot (delta r + 2) at hs2
          have ht0 : r ≤ troot (delta r) := by rw [troot_delta]; exact Nat.le_refl _
          have ht1 : r ≤ troot (delta r + 1) := by
            have := troot_mono (by omega : delta r ≤ delta r + 1)
            rwa [troot_delta] at this
          have ht2 : r ≤ troot (delta r + 2) := by
            have := troot_mono (by omega : delta r ≤ delta r + 2)
            rwa [troot_delta] at this
          have hp0 : 2 ^ r ≤ 2 ^ troot (delta r) := Nat.pow_le_pow_right (by omega) ht0
          have hp1 : 2 ^ r ≤ 2 ^ troot (delta r + 1) := Nat.pow_le_pow_right (by omega) ht1
          have hp2 : 2 ^ r ≤ 2 ^ troot (delta r + 2) := Nat.pow_le_pow_right (by omega) ht2
          omega
        have hd := phi4_delta r
        have h2r : 2 ^ (r + 1) = 2 * 2 ^ r := by rw [Nat.pow_succ, Nat.mul_comm]
        have hmul : 4 * 2 ^ r ≤ (r + 2) * 2 ^ r := Nat.mul_le_mul_right (2 ^ r) (by omega)
        have hexp : (r + 2) * 2 ^ r = r * 2 ^ r + 2 * 2 ^ r := Nat.add_mul ..
        omega
  rw [show n + 2 + 1 = n + 3 by omega] at hphi
  omega

theorem nat_sub_add_le_add_sub (a b c d : Nat) : (a + (b + c)) - d ≤ ((a + c) - d) + b := by omega

theorem psi_delta {E : List Nat} {s a : Nat} (hnd : E.Nodup)
    (hle : (E.filter (fun i => decide (delta s ≤ i))).length ≤ s) (ha : a ∈ E) :
    psi E ≤ psi (E.erase a) + 2 ^ (s - 1) := by
  have hs_pos : 1 ≤ s := by
    by_cases hs0 : s = 0
    · subst hs0
      have hall : ∀ L : List Nat, L.filter (fun i => decide (delta 0 ≤ i)) = L := by
        intro L
        induction L with
        | nil => rfl
        | cons x xs ih =>
            have hx : decide (delta 0 ≤ x) = true := decide_eq_true (Nat.zero_le x)
            have hfl : (x :: xs).filter (fun i => decide (delta 0 ≤ i)) =
                x :: xs.filter (fun i => decide (delta 0 ≤ i)) := by
              rw [List.filter_cons, hx]; rfl
            rw [hfl, ih]
      rw [hall E] at hle
      cases E with
      | nil => cases ha
      | cons _ _ => simp at hle
    · omega
  obtain ⟨l, _, hpsi⟩ := psi_exists_argmax E
  have hcnt : ∀ l1 : Nat, s ≤ l1 + 1 → gtCount l1 E ≤ l1 + 1 := fun l1 hl1 => by
    dsimp only [gtCount]
    have hnd_f : (E.filter (fun i => decide (delta (l1 + 1) ≤ i))).Nodup := nodup_filter_fin _ E hnd
    have hsub : ∀ x ∈ E.filter (fun i => decide (delta (l1 + 1) ≤ i)),
        x ∈ E.filter (fun i => decide (delta s ≤ i)) := fun x hx => by
      have hm := List.mem_filter.mp hx
      have hge := of_decide_eq_true hm.2
      exact List.mem_filter.mpr ⟨hm.1, decide_eq_true (Nat.le_trans (delta_mono hl1) hge)⟩
    have h1 := nodup_length_le_of_subset _ _ hnd_f hsub
    omega
  let l1 := min l (s - 1)
  have hl_le : psiAuxNat l E ≤ psiAuxNat l1 E := by
    by_cases hls : l ≤ s - 1
    · have : l1 = l := Nat.min_eq_left hls
      rw [this]; exact Nat.le_refl _
    · have : l1 = s - 1 := Nat.min_eq_right (by omega)
      rw [this]
      exact psiAuxNat_decr_of_ge hcnt (Nat.le_refl _) (by omega)
  have hsum_er := sum_map_erase_add (fun i => 2 ^ min (troot i) l1) E a ha
  change psiSum l1 E = 2 ^ min (troot a) l1 + psiSum l1 (E.erase a) at hsum_er
  have hpow_le : 2 ^ min (troot a) l1 ≤ 2 ^ (s - 1) :=
    Nat.pow_le_pow_right (by omega) (Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_right _ _))
  have hstep : psiAuxNat l1 E ≤ psiAuxNat l1 (E.erase a) + 2 ^ (s - 1) := by
    dsimp only [psiAuxNat]
    rw [hsum_er]
    have h1 := nat_sub_add_le_add_sub (2 ^ l1 - 1) (2 ^ min (troot a) l1) (psiSum l1 (E.erase a)) (l1 * 2 ^ l1)
    exact Nat.le_trans h1 (Nat.add_le_add_left hpow_le _)
  have hup := psiAuxNat_le_psi l1 (E.erase a)
  omega

theorem mem_nodupUnion_iff {x : Nat} {E1 E2 : List Nat} :
    x ∈ nodupUnion E1 E2 ↔ x ∈ E1 ∨ x ∈ E2 := by
  dsimp only [nodupUnion]
  rw [List.mem_append, List.mem_filter]
  by_cases h : x ∈ E1
  · simp [h]
  · have hc : E1.contains x = false := by
      cases hc0 : E1.contains x
      · rfl
      · exact absurd (List.mem_of_elem_eq_true hc0) h
    simp only [h, hc, Bool.not_false, and_true, false_or]

theorem nodup_nodupUnion {E1 E2 : List Nat} (h1 : E1.Nodup) (h2 : E2.Nodup) :
    (nodupUnion E1 E2).Nodup := by
  dsimp only [nodupUnion]
  have hflt : (E2.filter (fun x => !E1.contains x)).Nodup := nodup_filter_fin _ E2 h2
  refine List.nodup_append.mpr ⟨h1, hflt, fun a ha1 b hb2 hab => ?_⟩
  subst hab
  have hb := (List.mem_filter.mp hb2).2
  have hc : E1.contains a = true := List.elem_eq_true_of_mem ha1
  rw [hc] at hb
  cases hb

theorem sum_map_filter_le {α : Type} (p : α → Bool) (f : α → Nat) :
    ∀ l : List α, ((l.filter p).map f).sum ≤ (l.map f).sum
  | [] => Nat.le_refl _
  | x :: xs => by
      have ih := sum_map_filter_le p f xs
      by_cases hp : p x = true
      · have hfl : (x :: xs).filter p = x :: xs.filter p := by
          rw [List.filter_cons]; split; rfl; contradiction
        rw [hfl]; simp only [List.map_cons, List.sum_cons]; omega
      · have hfl : (x :: xs).filter p = xs.filter p := by
          rw [List.filter_cons]; split; contradiction; rfl
        rw [hfl]; simp only [List.map_cons, List.sum_cons]; omega

theorem filter_length_le_add {α : Type} (p : α → Bool) (l₁ l₂ : List α) :
    ((l₁ ++ l₂).filter p).length ≤ (l₁.filter p).length + (l₂.filter p).length := by
  rw [List.filter_append, List.length_append]; exact Nat.le_refl _

theorem nodup_map_sub_ge (c : Nat) : ∀ l : List Nat, l.Nodup → (∀ x ∈ l, c ≤ x) →
    (l.map (fun i => i - c)).Nodup
  | [], _, _ => List.nodup_nil
  | a :: as, hnd, hge => by
      have hnd' := List.nodup_cons.mp hnd
      simp only [List.map_cons]
      refine List.nodup_cons.mpr ⟨fun hmem => ?_, ?_⟩
      · obtain ⟨b, hb_in, hba⟩ := List.mem_map.mp hmem
        have ha_ge := hge a (List.mem_cons_self ..)
        have hb_ge := hge b (List.mem_cons_of_mem _ hb_in)
        have heq : b = a := by omega
        exact hnd'.1 (heq ▸ hb_in)
      · exact nodup_map_sub_ge c as hnd'.2 (fun y hy => hge y (List.mem_cons_of_mem _ hy))

theorem psi_add : ∀ (s : Nat) {E1 E2 : List Nat} {n : Nat},
    E1.Nodup → E2.Nodup → (∀ i ∈ E1, i < n) → delta (s - 1) ≤ n → E2.length ≤ s →
    psi (nodupUnion E1 E2) + psi (List.range n) ≤ psi E1 + psi (List.range (n + s))
  | 0, E1, E2, n, _, _, _, _, hs => by
      cases E2 with
      | nil => simp [nodupUnion, Nat.add_zero]
      | cons _ _ => simp at hs
  | s + 1, E1, E2, n, hnd1, hnd2, hlt1, hdn, hs => by
      cases E2 with
      | nil =>
          simp only [nodupUnion, List.filter_nil, List.append_nil]
          have hm := psi_range_mono (a := n) (b := n + (s + 1)) (by omega)
          omega
      | cons x xs =>
          have hnd_xs := (List.nodup_cons.mp hnd2).2
          have hxs_len : xs.length ≤ s := by simp at hs; omega
          have ih := psi_add s hnd1 hnd_xs hlt1
            (Nat.le_trans (delta_mono (by omega)) hdn) hxs_len
          by_cases hx1 : x ∈ E1
          · have heq_mem : ∀ y, y ∈ nodupUnion E1 (x :: xs) ↔ y ∈ nodupUnion E1 xs := fun y => by
              rw [mem_nodupUnion_iff, mem_nodupUnion_iff, List.mem_cons]
              constructor
              · rintro (h1 | rfl | h2)
                · exact Or.inl h1
                · exact Or.inl hx1
                · exact Or.inr h2
              · rintro (h1 | h2)
                · exact Or.inl h1
                · exact Or.inr (Or.inr h2)
            have hnd_a := nodup_nodupUnion hnd1 hnd2
            have hnd_b := nodup_nodupUnion hnd1 hnd_xs
            have hle_ab : psi (nodupUnion E1 (x :: xs)) ≤ psi (nodupUnion E1 xs) :=
              psi_sub hnd_a (fun y hy => (heq_mem y).mp hy)
            have hmono := psi_range_mono (a := n + s) (b := n + (s + 1)) (by omega)
            omega
          · let U := nodupUnion E1 (x :: xs)
            have hU_nd : U.Nodup := nodup_nodupUnion hnd1 hnd2
            have hxU : x ∈ U := mem_nodupUnion_iff.mpr (Or.inr (List.mem_cons_self ..))
            let U' := U.erase x
            have hU'_nd : U'.Nodup := nodup_erase_of_nodup hU_nd
            have heq_er : ∀ y ∈ U', y ∈ nodupUnion E1 xs := fun y hy => by
              have hne : y ≠ x := fun e => not_mem_erase_self_of_nodup hU_nd (e ▸ hy)
              have hyU := mem_nodupUnion_iff.mp (List.mem_of_mem_erase hy)
              rcases hyU with hy1 | hx_mem
              · exact mem_nodupUnion_iff.mpr (Or.inl hy1)
              · cases List.mem_cons.mp hx_mem with
                | inl e => exact absurd e hne
                | inr hys => exact mem_nodupUnion_iff.mpr (Or.inr hys)
            have hsub_er : psi U' ≤ psi (nodupUnion E1 xs) := psi_sub hU'_nd heq_er
            let u := troot (n + s + 1)
            have hu_ge_s1 : s + 1 ≤ u := (le_troot_iff (s + 1) (n + s + 1)).mpr (by
              have hds := delta_succ s
              change delta s ≤ n at hdn
              omega)
            have hlt_du1 : n + s + 1 < delta (u + 1) := lt_delta_troot_succ (n + s + 1)
            have hds_u := delta_succ u
            have hE1_cnt : (E1.filter (fun i => decide (delta u ≤ i))).length ≤ n - delta u := by
              let F1 := E1.filter (fun i => decide (delta u ≤ i))
              have hF1_nd : F1.Nodup := nodup_filter_fin _ E1 hnd1
              have hF1_ge : ∀ y ∈ F1, delta u ≤ y := fun y hy =>
                of_decide_eq_true (List.mem_filter.mp hy).2
              have hm_nd : (F1.map (fun i => i - delta u)).Nodup :=
                nodup_map_sub_ge (delta u) F1 hF1_nd hF1_ge
              have hshift : ∀ y ∈ F1.map (fun i => i - delta u), y < n - delta u := fun y hy => by
                obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hy
                have hm := List.mem_filter.mp hi
                have hlt := hlt1 i hm.1
                have hge := of_decide_eq_true hm.2
                omega
              have hbound := nodup_nat_length_le_bound _ (n - delta u) hm_nd hshift
              simpa [List.length_map] using hbound
            have hU_cnt : (U.filter (fun i => decide (delta u ≤ i))).length ≤ u := by
              have hUF_nd : (U.filter (fun i => decide (delta u ≤ i))).Nodup :=
                nodup_filter_fin _ U hU_nd
              have hsub_U : ∀ y ∈ U.filter (fun i => decide (delta u ≤ i)),
                  y ∈ E1.filter (fun i => decide (delta u ≤ i)) ++ (x :: xs) := fun y hy => by
                have hm := List.mem_filter.mp hy
                rw [List.mem_append]
                rcases mem_nodupUnion_iff.mp hm.1 with hy1 | hy2
                · exact Or.inl (List.mem_filter.mpr ⟨hy1, hm.2⟩)
                · exact Or.inr hy2
              have hlen_sub := nodup_length_le_of_subset _ _ hUF_nd hsub_U
              rw [List.length_append] at hlen_sub
              omega
            have hdel := psi_delta hU_nd hU_cnt hxU
            have hsucc := psi_range_succ (n + s)
            change psi (List.range (n + (s + 1))) = psi (List.range (n + s)) + 2 ^ (u - 1) at hsucc
            change psi (U.erase x) ≤ psi (nodupUnion E1 xs) at hsub_er
            change psi U + psi (List.range n) ≤ psi E1 + psi (List.range (n + (s + 1)))
            omega

theorem list_map_congr_mem {α β : Type} {f g : α → β} :
    ∀ (L : List α), (∀ x ∈ L, f x = g x) → L.map f = L.map g
  | [], _ => rfl
  | a :: as, h => by
      simp only [List.map_cons]
      rw [h a (List.mem_cons_self ..), list_map_congr_mem as (fun x hx => h x (List.mem_cons_of_mem _ hx))]

theorem psiSum_range_split (l : Nat) : ∀ d : Nat, delta l ≤ d →
    psiSum l (List.range d) = phi4 (delta l) + (d - delta l) * 2 ^ l
  | 0, hd => by
      have hdl0 : delta l = 0 := Nat.eq_zero_of_le_zero hd
      rw [hdl0]; simp [psiSum, phi4_zero]
  | d + 1, hd => by
      dsimp only [psiSum]
      rw [List.range_succ, List.map_append, List.sum_append]
      simp only [List.map_cons, List.sum_cons, List.map_nil, List.sum_nil, Nat.add_zero]
      by_cases heq : d < delta l
      · have hdl : d + 1 = delta l := by omega
        rw [← hdl]
        have htl : troot d < l := (troot_lt_iff l d).mpr heq
        have hmin : min (troot d) l = troot d := Nat.min_eq_left (by omega)
        rw [hmin]
        have hsum_d : ((List.range d).map (fun i => 2 ^ min (troot i) l)).sum = phi4 d := by
          dsimp only [phi4]
          congr 1
          exact list_map_congr_mem (List.range d) (fun x hx => by
            have hxd : x < delta l := Nat.lt_trans (List.mem_range.mp hx) heq
            have htx : troot x < l := (troot_lt_iff l x).mpr hxd
            rw [Nat.min_eq_left (by omega)])
        rw [hsum_d, phi4_succ, Nat.sub_self, Nat.zero_mul, Nat.add_zero]
      · have hge : delta l ≤ d := by omega
        have ih := psiSum_range_split l d hge
        dsimp only [psiSum] at ih
        rw [ih]
        have htl : l ≤ troot d := (le_troot_iff l d).mpr hge
        have hmin : min (troot d) l = l := Nat.min_eq_right htl
        rw [hmin]
        have hsub : d + 1 - delta l = (d - delta l) + 1 := by omega
        rw [hsub, Nat.succ_mul]
        omega

theorem psiSum_nodupUnion_le (l : Nat) (E1 E2 : List Nat) :
    psiSum l (nodupUnion E1 E2) ≤ psiSum l E1 + psiSum l E2 := by
  dsimp only [psiSum, nodupUnion]
  rw [List.map_append, List.sum_append]
  have hf := sum_map_filter_le (fun x => !E1.contains x) (fun i => 2 ^ min (troot i) l) E2
  omega

theorem psi_cap_arith (l p q : Nat) :
    (l + 2 + p) * (4 * (q + 1)) + 1 + 4 * (2 * l * (q + 1)) =
    8 * q + 4 * (l * (q + 1) + (2 * l + p) * (q + 1)) + 9 := by
  have h1 : (l + 2 + p) * (4 * (q + 1)) = 4 * l * (q + 1) + 4 * p * (q + 1) + 8 * (q + 1) := by
    calc (l + 2 + p) * (4 * (q + 1)) = ((l + 2 + p) * 4) * (q + 1) := (Nat.mul_assoc _ _ _).symm
      _ = (4 * l + 4 * p + 8) * (q + 1) := by congr 1; omega
      _ = (4 * l + 4 * p) * (q + 1) + 8 * (q + 1) := Nat.add_mul ..
      _ = 4 * l * (q + 1) + 4 * p * (q + 1) + 8 * (q + 1) := by rw [Nat.add_mul]
  have h2 : 4 * (2 * l * (q + 1)) = 8 * l * (q + 1) := by
    calc 4 * (2 * l * (q + 1)) = (4 * (2 * l)) * (q + 1) := (Nat.mul_assoc _ _ _).symm
      _ = (8 * l) * (q + 1) := by congr 1; omega
  have h3 : 4 * (l * (q + 1) + (2 * l + p) * (q + 1)) =
      4 * l * (q + 1) + 8 * l * (q + 1) + 4 * p * (q + 1) := by
    calc 4 * (l * (q + 1) + (2 * l + p) * (q + 1))
        = (4 * l) * (q + 1) + (4 * (2 * l + p)) * (q + 1) := by rw [Nat.mul_add, Nat.mul_assoc, Nat.mul_assoc]
      _ = 4 * l * (q + 1) + (8 * l + 4 * p) * (q + 1) := by congr 2; omega
      _ = 4 * l * (q + 1) + (8 * l * (q + 1) + 4 * p * (q + 1)) := by rw [Nat.add_mul]
      _ = 4 * l * (q + 1) + 8 * l * (q + 1) + 4 * p * (q + 1) := (Nat.add_assoc ..).symm
  rw [h1, h2, h3]
  have h8 : 8 * (q + 1) = 8 * q + 8 := by rw [Nat.mul_succ]
  omega

theorem psi_cap_ge (E1 E2 : List Nat) (hnd1 : E1.Nodup) (hnd2 : E2.Nodup) :
    phi4 ((nodupUnion E1 E2).length + 3) ≤ 4 * (psi E1 + psi E2) + 5 := by
  let U := nodupUnion E1 E2
  let m := U.length
  let k := troot (m + 3)
  have hk_ge : 2 ≤ k := troot_ge_two_of_ge_three (by omega)
  let l := k - 2
  have hk_eq : k = l + 2 := by dsimp [l]; omega
  have hdk_le : delta (l + 2) ≤ m + 3 := by rw [← hk_eq]; exact delta_troot_le (m + 3)
  have hmk_lt : m + 3 < delta (l + 3) := by
    rw [show l + 3 = k + 1 by omega]; exact lt_delta_troot_succ (m + 3)
  let p := (m + 3) - delta (l + 2)
  have hds1 : delta (l + 1) = delta l + (l + 1) := delta_succ l
  have hds2 : delta (l + 2) = delta (l + 1) + (l + 2) := delta_succ (l + 1)
  have hds3 : delta (l + 3) = delta (l + 2) + (l + 3) := delta_succ (l + 2)
  have hp_le : p ≤ (l + 2) + 1 := by dsimp [p]; omega
  have hm_eq : m = delta l + 2 * l + p := by dsimp [p]; omega
  have hdl_le_m : delta l ≤ m := by omega
  have hsplit := psiSum_range_split l m hdl_le_m
  have hmod_phi : phi4 (m + 3) + 2 ^ (l + 2) = (l + 2 + p) * 2 ^ (l + 2) + 1 := by
    have hmp : m + 3 = delta (l + 2) + p := by omega
    rw [hmp]
    exact phi4_mod (l + 2) p hp_le
  have hdel_l := phi4_delta l
  have hpsi_rng : psiSum l (List.range m) ≤ psiSum l U :=
    psiSum_range_le_of_nodup l (nodup_nodupUnion hnd1 hnd2)
  have hpsi_un : psiSum l U ≤ psiSum l E1 + psiSum l E2 := psiSum_nodupUnion_le l E1 E2
  have h1 := psiAuxNat_le_psi l E1
  have h2 := psiAuxNat_le_psi l E2
  dsimp only [psiAuxNat] at h1 h2
  have hpow_pos : 1 ≤ 2 ^ l := Nat.pow_pos (by omega)
  have h2l_eq : (2 ^ l - 1) + 1 = 2 ^ l := by omega
  have h2l2_eq : 2 ^ (l + 2) = 4 * 2 ^ l := by
    rw [Nat.pow_succ, Nat.pow_succ]; omega
  have harith := psi_cap_arith l p (2 ^ l - 1)
  rw [h2l_eq] at harith
  have hm_sub : m - delta l = 2 * l + p := by omega
  rw [hm_sub] at hsplit
  rw [h2l2_eq] at hmod_phi
  have h2l_assoc : 2 * (l * 2 ^ l) = 2 * l * 2 ^ l := (Nat.mul_assoc 2 l (2 ^ l)).symm
  change phi4 (m + 3) ≤ 4 * (psi E1 + psi E2) + 5
  omega

/-! ### Part 3: Walk Splitting, Projection, and 3-Peg Avoid-Peg Subset Lower Bound -/

/-- State reached at step `t ≤ k` along a `WalkData`. -/
def WalkData.stateAt {V : Type} {Adj : V → V → Prop} :
    ∀ {u v : V} {k : Nat}, WalkData Adj u v k → ∀ (t : Nat), t ≤ k → V
  | u, _, 0, WalkData.nil _, 0, _ => u
  | u, _, _ + 1, WalkData.cons _ _, 0, _ => u
  | _, _, _ + 1, WalkData.cons _ rest, t + 1, ht =>
      rest.stateAt t (Nat.le_of_succ_le_succ ht)

theorem WalkData.stateAt_zero {V : Type} {Adj : V → V → Prop} :
    ∀ {u v : V} {k : Nat} (W : WalkData Adj u v k) (h0 : 0 ≤ k),
      W.stateAt 0 h0 = u
  | _, _, 0, WalkData.nil _, _ => rfl
  | _, _, _ + 1, WalkData.cons _ _, _ => rfl

theorem WalkData.stateAt_len {V : Type} {Adj : V → V → Prop} :
    ∀ {u v : V} {k : Nat} (W : WalkData Adj u v k) (_hk : k ≤ k),
      W.stateAt k _hk = v
  | _, _, 0, WalkData.nil _, _ => rfl
  | _, _, _ + 1, WalkData.cons _ rest, _ => rest.stateAt_len _

theorem WalkData.stateAt_step {V : Type} {Adj : V → V → Prop} :
    ∀ {u v : V} {k : Nat} (W : WalkData Adj u v k) (t : Nat) (ht : t + 1 ≤ k),
      Adj (W.stateAt t (Nat.le_trans (Nat.le_succ t) ht)) (W.stateAt (t + 1) ht)
  | _, _, _ + 1, WalkData.cons hadj rest, 0, _ => by
      simpa [WalkData.stateAt, rest.stateAt_zero] using hadj
  | _, _, _ + 1, WalkData.cons _ rest, t + 1, ht =>
      rest.stateAt_step t (Nat.le_of_succ_le_succ ht)

theorem stepMoves_stateAt_eq {p n : Nat} :
    ∀ {u v : State p n} {k : Nat} (W : WalkData (HanoiAdj (p := p) (n := n)) u v k)
      (t : Nat) (ht : t + 1 ≤ k) (d : Fin n),
      stepMoves (W.stateAt t (Nat.le_trans (Nat.le_succ t) ht)) (W.stateAt (t + 1) ht) d ≤
      countDiscMoves W d
  | _, _, _ + 1, WalkData.cons _ rest, 0, _, d => by
      change stepMoves _ (rest.stateAt 0 _) d ≤ stepMoves _ _ d + countDiscMoves rest d
      rw [rest.stateAt_zero]
      exact Nat.le_add_right _ _
  | _, _, _ + 1, WalkData.cons _ rest, t + 1, ht, d => by
      change stepMoves (rest.stateAt t _) (rest.stateAt (t + 1) _) d ≤ _ + countDiscMoves rest d
      exact Nat.le_trans (stepMoves_stateAt_eq rest t (Nat.le_of_succ_le_succ ht) d)
        (Nat.le_add_left _ _)

def WalkData.castEnd {V : Type} {Adj : V → V → Prop} {u v₁ v₂ : V} {k : Nat}
    (h : v₁ = v₂) (W : WalkData Adj u v₁ k) : WalkData Adj u v₂ k :=
  h ▸ W

def WalkData.castLen {V : Type} {Adj : V → V → Prop} {u v : V} {k₁ k₂ : Nat}
    (h : k₁ = k₂) (W : WalkData Adj u v k₁) : WalkData Adj u v k₂ :=
  h ▸ W

theorem WalkData.stateAt_castEnd {V : Type} {Adj : V → V → Prop}
    {u v₁ v₂ : V} {k : Nat} (h : v₁ = v₂) (W : WalkData Adj u v₁ k) (t : Nat) (ht : t ≤ k) :
    (W.castEnd h).stateAt t ht = W.stateAt t ht := by
  subst h; rfl

theorem WalkData.stateAt_castLen {V : Type} {Adj : V → V → Prop}
    {u v : V} {k₁ k₂ : Nat} (h : k₁ = k₂) (W : WalkData Adj u v k₁) (t : Nat) (ht : t ≤ k₂) :
    (W.castLen h).stateAt t ht = W.stateAt t (h ▸ ht) := by
  subst h; rfl

theorem countDiscMoves_castEnd {p n : Nat} {u v₁ v₂ : State p n} {k : Nat} (h : v₁ = v₂)
    (W : WalkData (HanoiAdj (p := p) (n := n)) u v₁ k) (d : Fin n) :
    countDiscMoves (W.castEnd h) d = countDiscMoves W d := by
  subst h; rfl

theorem countDiscMoves_castLen {p n : Nat} {u v : State p n} {k₁ k₂ : Nat} (h : k₁ = k₂)
    (W : WalkData (HanoiAdj (p := p) (n := n)) u v k₁) (d : Fin n) :
    countDiscMoves (W.castLen h) d = countDiscMoves W d := by
  subst h; rfl

/-- Prefix subwalk `[0 .. t]` of a `WalkData`, landing definitionally at `W.stateAt t ht`. -/
def WalkData.take {V : Type} {Adj : V → V → Prop} :
    ∀ {u v : V} {k : Nat} (W : WalkData Adj u v k) (t : Nat) (ht : t ≤ k),
      WalkData Adj u (W.stateAt t ht) t
  | u, _, 0, WalkData.nil _, 0, _ => WalkData.nil u
  | u, _, _ + 1, WalkData.cons _ _, 0, _ => WalkData.nil u
  | _, _, _ + 1, WalkData.cons hadj rest, t + 1, ht =>
      WalkData.cons hadj (rest.take t (Nat.le_of_succ_le_succ ht))

/-- Suffix subwalk `[t .. k]` of a `WalkData`, starting definitionally at `W.stateAt t ht`. -/
def WalkData.drop {V : Type} {Adj : V → V → Prop} :
    ∀ {u v : V} {k : Nat} (W : WalkData Adj u v k) (t : Nat) (ht : t ≤ k),
      WalkData Adj (W.stateAt t ht) v (k - t)
  | u, _, 0, WalkData.nil _, 0, _ => WalkData.nil u
  | _, _, _ + 1, WalkData.cons hadj rest, 0, _ => WalkData.cons hadj rest
  | _, _, _ + 1, WalkData.cons _ rest, t + 1, ht =>
      (rest.drop t (Nat.le_of_succ_le_succ ht)).castLen (Nat.succ_sub_succ _ _).symm

theorem stateAt_congr_idx {V : Type} {Adj : V → V → Prop}
    {u v : V} {k : Nat} (W : WalkData Adj u v k)
    {t₁ t₂ : Nat} (h1 : t₁ ≤ k) (h2 : t₂ ≤ k) (heq : t₁ = t₂) :
    W.stateAt t₁ h1 = W.stateAt t₂ h2 := by
  subst heq; rfl

theorem WalkData.take_stateAt {V : Type} {Adj : V → V → Prop} :
    ∀ {u v : V} {k : Nat} (W : WalkData Adj u v k) (t : Nat) (ht : t ≤ k)
      (s : Nat) (hs : s ≤ t),
      (W.take t ht).stateAt s hs = W.stateAt s (Nat.le_trans hs ht)
  | _, _, 0, WalkData.nil _, 0, _, 0, _ => rfl
  | _, _, _ + 1, WalkData.cons _ _, 0, _, 0, _ => rfl
  | _, _, _ + 1, WalkData.cons _ _, _ + 1, _, 0, _ => rfl
  | _, _, _ + 1, WalkData.cons _ rest, t + 1, ht, s + 1, hs =>
      rest.take_stateAt t (Nat.le_of_succ_le_succ ht) s (Nat.le_of_succ_le_succ hs)

theorem WalkData.stateAt_cons_succ {V : Type} {Adj : V → V → Prop}
    {u w v : V} {k : Nat} (hadj : Adj u w) (rest : WalkData Adj w v k)
    (t : Nat) (ht : t + 1 ≤ k + 1) :
    (WalkData.cons hadj rest).stateAt (t + 1) ht = rest.stateAt t (Nat.le_of_succ_le_succ ht) := rfl

theorem WalkData.stateAt_drop_cons_succ {V : Type} {Adj : V → V → Prop}
    {u w v : V} {k : Nat} (hadj : Adj u w) (rest : WalkData Adj w v k)
    (t : Nat) (ht : t + 1 ≤ k + 1) (s : Nat) (hs : s ≤ k + 1 - (t + 1)) :
    ((WalkData.cons hadj rest).drop (t + 1) ht).stateAt s hs =
    (rest.drop t (Nat.le_of_succ_le_succ ht)).stateAt s (Nat.le_trans hs (Nat.le_of_eq (Nat.succ_sub_succ k t))) :=
  WalkData.stateAt_castLen (Nat.succ_sub_succ k t).symm (rest.drop t (Nat.le_of_succ_le_succ ht)) s hs

theorem WalkData.drop_stateAt {V : Type} {Adj : V → V → Prop} :
    ∀ {u v : V} {k : Nat} (W : WalkData Adj u v k) (t : Nat) (ht : t ≤ k)
      (s : Nat) (hs : s ≤ k - t),
      (W.drop t ht).stateAt s hs = W.stateAt (t + s) (by omega)
  | _, _, 0, WalkData.nil _, 0, _, 0, _ => rfl
  | _, _, _ + 1, WalkData.cons _ _, 0, _, s, hs =>
      stateAt_congr_idx _ _ _ (Nat.zero_add s).symm
  | _, _, k + 1, WalkData.cons hadj rest, t + 1, ht, s, hs => by
      rw [WalkData.stateAt_drop_cons_succ, rest.drop_stateAt t (Nat.le_of_succ_le_succ ht) s]
      have hidx : (WalkData.cons hadj rest).stateAt (t + 1 + s) (by omega) =
          (WalkData.cons hadj rest).stateAt ((t + s) + 1) (Nat.succ_le_succ (by omega)) :=
        stateAt_congr_idx _ _ _ (by omega)
      rw [hidx, WalkData.stateAt_cons_succ]

theorem countDiscMoves_drop_cons_succ {p n : Nat}
    {u w v : State p n} {k : Nat} (hadj : HanoiAdj u w) (rest : WalkData (HanoiAdj (p := p) (n := n)) w v k)
    (t : Nat) (ht : t + 1 ≤ k + 1) (d : Fin n) :
    countDiscMoves ((WalkData.cons hadj rest).drop (t + 1) ht) d =
    countDiscMoves (rest.drop t (Nat.le_of_succ_le_succ ht)) d :=
  countDiscMoves_castLen (Nat.succ_sub_succ k t).symm (rest.drop t (Nat.le_of_succ_le_succ ht)) d

theorem countDiscMoves_splitAt {p n : Nat} :
    ∀ {u v : State p n} {k : Nat} (W : WalkData (HanoiAdj (p := p) (n := n)) u v k)
      (t : Nat) (ht : t ≤ k) (d : Fin n),
      countDiscMoves W d = countDiscMoves (W.take t ht) d + countDiscMoves (W.drop t ht) d
  | _, _, 0, WalkData.nil _, 0, _, _ => rfl
  | _, _, _ + 1, WalkData.cons _ _, 0, _, _ => by
      change _ = 0 + _
      exact (Nat.zero_add _).symm
  | _, _, k + 1, WalkData.cons hadj rest, t + 1, ht, d => by
      rw [countDiscMoves_drop_cons_succ]
      change stepMoves _ _ d + countDiscMoves rest d =
        (stepMoves _ _ d + countDiscMoves (rest.take t _) d) + countDiscMoves (rest.drop t _) d
      rw [countDiscMoves_splitAt rest t (Nat.le_of_succ_le_succ ht) d]
      omega

/-- Subwalk of `W` on interval `[t₁ .. t₂]` with `t₁ ≤ t₂ ≤ k`. -/
def WalkData.subwalk {V : Type} {Adj : V → V → Prop} {u v : V} {k : Nat}
    (W : WalkData Adj u v k) (t₁ t₂ : Nat) (h12 : t₁ ≤ t₂) (h2k : t₂ ≤ k) :
    WalkData Adj (W.stateAt t₁ (Nat.le_trans h12 h2k)) (W.stateAt t₂ h2k) (t₂ - t₁) :=
  ((W.drop t₁ (Nat.le_trans h12 h2k)).take (t₂ - t₁) (by omega)).castEnd (by
    rw [W.drop_stateAt t₁ (Nat.le_trans h12 h2k) (t₂ - t₁) (by omega)]
    exact stateAt_congr_idx W _ _ (by omega))

theorem WalkData.subwalk_stateAt {V : Type} {Adj : V → V → Prop} {u v : V} {k : Nat}
    (W : WalkData Adj u v k) (t₁ t₂ : Nat) (h12 : t₁ ≤ t₂) (h2k : t₂ ≤ k)
    (s : Nat) (hs : s ≤ t₂ - t₁) :
    (W.subwalk t₁ t₂ h12 h2k).stateAt s hs = W.stateAt (t₁ + s) (by omega) := by
  dsimp only [WalkData.subwalk]
  rw [WalkData.stateAt_castEnd, WalkData.take_stateAt, W.drop_stateAt]

theorem countDiscMoves_drop_congr {p n : Nat} {u v : State p n} {k : Nat}
    (W : WalkData (HanoiAdj (p := p) (n := n)) u v k)
    {t₁ t₂ : Nat} (h1 : t₁ ≤ k) (h2 : t₂ ≤ k) (heq : t₁ = t₂) (d : Fin n) :
    countDiscMoves (W.drop t₁ h1) d = countDiscMoves (W.drop t₂ h2) d := by
  subst heq; rfl

theorem countDiscMoves_drop_castLen {p n : Nat}
    {u v : State p n} {k₁ k₂ : Nat} (h : k₁ = k₂)
    (W : WalkData (HanoiAdj (p := p) (n := n)) u v k₁) (b : Nat) (hb : b ≤ k₂) (d : Fin n) :
    countDiscMoves ((W.castLen h).drop b hb) d = countDiscMoves (W.drop b (h ▸ hb)) d := by
  subst h; rfl

theorem countDiscMoves_drop_drop_cons_succ {p n : Nat}
    {u w v : State p n} {k : Nat} (hadj : HanoiAdj u w) (rest : WalkData (HanoiAdj (p := p) (n := n)) w v k)
    (a b : Nat) (ha : a + 1 ≤ k + 1) (hb : b ≤ k + 1 - (a + 1)) (d : Fin n) :
    countDiscMoves (((WalkData.cons hadj rest).drop (a + 1) ha).drop b hb) d =
    countDiscMoves ((rest.drop a (Nat.le_of_succ_le_succ ha)).drop b (Nat.le_trans hb (Nat.le_of_eq (Nat.succ_sub_succ k a)))) d :=
  countDiscMoves_drop_castLen (Nat.succ_sub_succ k a).symm (rest.drop a (Nat.le_of_succ_le_succ ha)) b hb d

theorem countDiscMoves_drop_add {p n : Nat} :
    ∀ {u₀ v₀ : State p n} {k₀ : Nat} (W₀ : WalkData (HanoiAdj (p := p) (n := n)) u₀ v₀ k₀)
      (a b : Nat) (hab : a + b ≤ k₀) (d : Fin n),
      countDiscMoves ((W₀.drop a (by omega)).drop b (by omega)) d =
      countDiscMoves (W₀.drop (a + b) hab) d
  | _, _, 0, WalkData.nil _, a, b, hab, d => by
      have ha : a = 0 := by omega
      have hb : b = 0 := by omega
      subst ha; subst hb; rfl
  | _, _, k + 1, WalkData.cons hadj rest, 0, b, hab, d => by
      change countDiscMoves ((WalkData.cons hadj rest).drop b (by omega)) d =
        countDiscMoves ((WalkData.cons hadj rest).drop (0 + b) hab) d
      exact countDiscMoves_drop_congr _ _ _ (Nat.zero_add b).symm d
  | _, _, k + 1, WalkData.cons hadj rest, a + 1, b, hab, d => by
      rw [countDiscMoves_drop_drop_cons_succ, countDiscMoves_drop_add rest a b (by omega) d]
      have hcongr := countDiscMoves_drop_congr (WalkData.cons hadj rest)
        (t₁ := a + 1 + b) (t₂ := (a + b) + 1) hab (Nat.succ_le_succ (by omega)) (by omega) d
      rw [hcongr, countDiscMoves_drop_cons_succ]

theorem countDiscMoves_subwalk_split {p n : Nat} {u v : State p n} {k : Nat}
    (W : WalkData (HanoiAdj (p := p) (n := n)) u v k)
    (t₁ t₂ : Nat) (h12 : t₁ ≤ t₂) (h2k : t₂ ≤ k) (d : Fin n) :
    countDiscMoves (W.drop t₁ (Nat.le_trans h12 h2k)) d =
    countDiscMoves (W.subwalk t₁ t₂ h12 h2k) d + countDiscMoves (W.drop t₂ h2k) d := by
  dsimp only [WalkData.subwalk]
  rw [countDiscMoves_castEnd]
  have hs := countDiscMoves_splitAt (W.drop t₁ (Nat.le_trans h12 h2k)) (t₂ - t₁) (by omega) d
  have hd := countDiscMoves_drop_add W t₁ (t₂ - t₁) (by omega) d
  have hdrop_eq := countDiscMoves_drop_congr W (by omega) h2k (by omega : t₁ + (t₂ - t₁) = t₂) d
  omega

theorem countDiscMoves_subwalk_le_drop {p n : Nat} {u v : State p n} {k : Nat}
    (W : WalkData (HanoiAdj (p := p) (n := n)) u v k)
    (t₁ t₂ : Nat) (h12 : t₁ ≤ t₂) (h2k : t₂ ≤ k) (d : Fin n) :
    countDiscMoves (W.subwalk t₁ t₂ h12 h2k) d ≤ countDiscMoves (W.drop t₁ (Nat.le_trans h12 h2k)) d := by
  have h := countDiscMoves_subwalk_split W t₁ t₂ h12 h2k d
  omega

theorem countDiscMoves_subwalk_disjoint_add {p n : Nat} {u v : State p n} {k : Nat}
    (W : WalkData (HanoiAdj (p := p) (n := n)) u v k)
    (t₁ t₂ t₃ t₄ : Nat) (h12 : t₁ ≤ t₂) (h23 : t₂ ≤ t₃) (h34 : t₃ ≤ t₄) (h4k : t₄ ≤ k) (d : Fin n) :
    countDiscMoves (W.subwalk t₁ t₂ h12 (by omega)) d +
      countDiscMoves (W.subwalk t₃ t₄ h34 h4k) d ≤ countDiscMoves W d := by
  have h01 : countDiscMoves (W.drop t₁ (by omega)) d ≤ countDiscMoves W d := by
    have := countDiscMoves_splitAt W t₁ (by omega) d; omega
  have h1 := countDiscMoves_subwalk_split W t₁ t₂ h12 (by omega) d
  have h23_drop : countDiscMoves (W.drop t₃ (by omega)) d ≤ countDiscMoves (W.drop t₂ (by omega)) d := by
    have hsp := countDiscMoves_subwalk_split W t₂ t₃ h23 (by omega) d
    omega
  have h3 := countDiscMoves_subwalk_le_drop W t₃ t₄ h34 h4k d
  omega

theorem hanoiAdj_unique_disc {p n : Nat} {u v : State p n}
    (h : HanoiAdj u v) {d : Fin n} (hne : u d ≠ v d) :
    (∀ i : Fin n, i ≠ d → u i = v i) ∧
    (∀ j : Fin n, j.val < d.val → u j ≠ u d ∧ u j ≠ v d) := by
  obtain ⟨d', hd'_ne, hd'_eq, hd'_top⟩ := h
  have hd_eq : d' = d := by
    apply Classical.byContradiction
    intro hc
    exact hne (hd'_eq d (fun e => hc e.symm))
  subst hd_eq
  exact ⟨hd'_eq, hd'_top⟩

/-- Restrict a `State p n` to the `m ≤ n` smallest discs. -/
def cutState {p n : Nat} (m : Nat) (hm : m ≤ n) (u : State p n) : State p m :=
  fun i => u ⟨i.val, Nat.lt_of_lt_of_le i.isLt hm⟩

theorem hanoiAdj_cut {p n : Nat} (m : Nat) (hm : m ≤ n) {u v : State p n} (h : HanoiAdj u v) :
    (cutState m hm u = cutState m hm v ∧
      ∀ i : Fin n, i.val < m → stepMoves u v i = 0) ∨
    (HanoiAdj (cutState m hm u) (cutState m hm v) ∧
      ∃ d : Fin m, stepMoves u v ⟨d.val, Nat.lt_of_lt_of_le d.isLt hm⟩ = 1 ∧
        ∀ i : Fin m, i ≠ d → stepMoves u v ⟨i.val, Nat.lt_of_lt_of_le i.isLt hm⟩ = 0) := by
  obtain ⟨d, hd_ne, hd_eq, hd_top⟩ := h
  by_cases hdm : d.val < m
  · refine Or.inr ⟨⟨⟨d.val, hdm⟩, hd_ne, ?_, ?_⟩, ⟨d.val, hdm⟩, ?_, ?_⟩
    · intro i hi
      dsimp only [cutState]
      apply hd_eq
      intro e
      apply hi
      exact Fin.ext (congrArg (@Fin.val n) e)
    · intro j hj
      exact hd_top ⟨j.val, Nat.lt_of_lt_of_le j.isLt hm⟩ hj
    · simp [stepMoves, hd_ne]
    · intro i hi
      have hne : (⟨i.val, Nat.lt_of_lt_of_le i.isLt hm⟩ : Fin n) ≠ d := fun e =>
        hi (Fin.ext (congrArg (@Fin.val n) e))
      simp [stepMoves, hd_eq _ hne]
  · refine Or.inl ⟨?_, ?_⟩
    · funext i
      dsimp only [cutState]
      apply hd_eq
      intro e
      have hev : i.val = d.val := congrArg (@Fin.val n) e
      omega
    · intro i hi
      have hne : i ≠ d := fun e => by rw [e] at hi; omega
      simp [stepMoves, hd_eq i hne]

def WalkData.castStart {V : Type} {Adj : V → V → Prop} {u₁ u₂ v : V} {k : Nat}
    (h : u₁ = u₂) (W : WalkData Adj u₁ v k) : WalkData Adj u₂ v k :=
  h ▸ W

theorem countDiscMoves_castStart {p n : Nat} {u₁ u₂ v : State p n} {k : Nat} (h : u₁ = u₂)
    (W : WalkData (HanoiAdj (p := p) (n := n)) u₁ v k) (d : Fin n) :
    countDiscMoves (W.castStart h) d = countDiscMoves W d := by
  subst h; rfl

/-- Project a `WalkData` on `H_p^n` down to the `m ≤ n` smallest discs, preserving per-disc move counts. -/
def walkData_cut {p n : Nat} (m : Nat) (hm : m ≤ n) :
    ∀ {u v : State p n} {k : Nat} (W : WalkData (HanoiAdj (p := p) (n := n)) u v k),
      Σ k', { W' : WalkData (HanoiAdj (p := p) (n := m)) (cutState m hm u) (cutState m hm v) k' //
        ∀ i : Fin m, countDiscMoves W' i = countDiscMoves W ⟨i.val, Nat.lt_of_lt_of_le i.isLt hm⟩ }
  | u, _, 0, WalkData.nil _ => ⟨0, WalkData.nil (cutState m hm u), fun _ => rfl⟩
  | u, _, _, WalkData.cons (w := w) hadj rest =>
      let ⟨k', W', hcnt⟩ := walkData_cut m hm rest
      if hcut : cutState m hm u = cutState m hm w then
        ⟨k', W'.castStart hcut.symm, fun i => by
          have hs0 : stepMoves u w ⟨i.val, Nat.lt_of_lt_of_le i.isLt hm⟩ = 0 := by
            dsimp only [stepMoves]
            have heq : u ⟨i.val, Nat.lt_of_lt_of_le i.isLt hm⟩ = w ⟨i.val, Nat.lt_of_lt_of_le i.isLt hm⟩ :=
              congrFun hcut i
            simp [heq]
          change countDiscMoves (W'.castStart hcut.symm) i = stepMoves u w ⟨i.val, _⟩ + countDiscMoves rest ⟨i.val, _⟩
          rw [countDiscMoves_castStart, hs0, Nat.zero_add]
          exact hcnt i⟩
      else
        have hcut_adj : HanoiAdj (cutState m hm u) (cutState m hm w) := by
          cases hanoiAdj_cut m hm hadj with
          | inl hl => exact absurd hl.1 hcut
          | inr hr => exact hr.1
        ⟨k' + 1, WalkData.cons hcut_adj W', fun i => by
          change stepMoves (cutState m hm u) (cutState m hm w) i + countDiscMoves W' i =
            stepMoves u w ⟨i.val, _⟩ + countDiscMoves rest ⟨i.val, _⟩
          rw [hcnt i]; rfl⟩

theorem sum_map_subset_fin_le {α : Type} [DecidableEq α] (f : α → Nat) :
    ∀ (S U : List α), S.Nodup → (∀ x ∈ S, x ∈ U) → (S.map f).sum ≤ (U.map f).sum
  | [], _, _, _ => Nat.zero_le _
  | a :: as, U, hnd, hsub => by
      have hnd' := List.nodup_cons.mp hnd
      have haU : a ∈ U := hsub a (List.mem_cons_self ..)
      have hsub' : ∀ y ∈ as, y ∈ U.erase a := fun y hy =>
        mem_erase_of_ne (hsub y (List.mem_cons_of_mem _ hy)) (fun e => hnd'.1 (e ▸ hy))
      have ih := sum_map_subset_fin_le f as (U.erase a) hnd'.2 hsub'
      have her := sum_map_erase_add f U a haU
      simp only [List.map_cons, List.sum_cons]
      omega

theorem sum_map_disjoint_add_le {α : Type} [DecidableEq α] (f : α → Nat)
    (S₁ S₂ U : List α) (hnd1 : S₁.Nodup) (hnd2 : S₂.Nodup)
    (hdisj : ∀ x ∈ S₁, x ∉ S₂)
    (h1U : ∀ x ∈ S₁, x ∈ U) (h2U : ∀ x ∈ S₂, x ∈ U) :
    (S₁.map f).sum + (S₂.map f).sum ≤ (U.map f).sum := by
  have hnd : (S₁ ++ S₂).Nodup :=
    List.nodup_append.mpr ⟨hnd1, hnd2, fun a ha b hb hab => (hab ▸ hdisj a ha) hb⟩
  have hsub : ∀ x ∈ S₁ ++ S₂, x ∈ U := fun x hx => by
    cases List.mem_append.mp hx with
    | inl h => exact h1U x h
    | inr h => exact h2U x h
  have hs := sum_map_subset_fin_le f (S₁ ++ S₂) U hnd hsub
  rw [List.map_append, List.sum_append] at hs
  exact hs

theorem nodup_map_castLE (m n : Nat) (hm : m ≤ n) :
    ∀ (L : List (Fin m)), L.Nodup →
      (L.map (fun i => (⟨i.val, Nat.lt_of_lt_of_le i.isLt hm⟩ : Fin n))).Nodup
  | [], _ => List.nodup_nil
  | a :: as, hnd => by
      have hnd' := List.nodup_cons.mp hnd
      simp only [List.map_cons]
      refine List.nodup_cons.mpr ⟨fun hmem => ?_, nodup_map_castLE m n hm as hnd'.2⟩
      obtain ⟨b, hb, hba⟩ := List.mem_map.mp hmem
      have : a = b := Fin.ext (congrArg Fin.val hba).symm
      exact hnd'.1 (this ▸ hb)

theorem walkData_cut_len_eq {p n : Nat} (m : Nat) (hm : m ≤ n)
    {u v : State p n} {k : Nat} (W : WalkData (HanoiAdj (p := p) (n := n)) u v k) :
    let res := walkData_cut m hm W
    res.1 = ((List.finRange m).map (fun i => countDiscMoves W ⟨i.val, Nat.lt_of_lt_of_le i.isLt hm⟩)).sum ∧
    res.1 ≤ k := by
  let res := walkData_cut m hm W
  have hsum : res.1 = ((List.finRange m).map (countDiscMoves res.2.1)).sum :=
    (countDiscMoves_sum_eq_len res.2.1).symm
  have hmap : (List.finRange m).map (countDiscMoves res.2.1) =
      (List.finRange m).map (fun i => countDiscMoves W ⟨i.val, Nat.lt_of_lt_of_le i.isLt hm⟩) :=
    List.map_congr_left (fun i _ => res.2.2 i)
  rw [hmap] at hsum
  refine ⟨hsum, ?_⟩
  let f : Fin n → Nat := countDiscMoves W
  let L : List (Fin n) := (List.finRange m).map (fun i => ⟨i.val, Nat.lt_of_lt_of_le i.isLt hm⟩)
  have hL_nd : L.Nodup := nodup_map_castLE m n hm (List.finRange m) (List.nodup_finRange m)
  have hL_sum : (L.map f).sum =
      ((List.finRange m).map (fun i => countDiscMoves W ⟨i.val, Nat.lt_of_lt_of_le i.isLt hm⟩)).sum := by
    dsimp only [L, f]
    rw [List.map_map]
    rfl
  have hle := sum_map_subset_fin_le f L (List.finRange n) hL_nd (fun _ _ => List.mem_finRange _)
  rw [countDiscMoves_sum_eq_len W, hL_sum] at hle
  change res.1 ≤ k
  omega

/-- Least `t ≤ k` satisfying `P (a + t) = true`. -/
def existsFirstAux (P : Nat → Bool) : ∀ a k : Nat,
    (∃ t, t ≤ k ∧ P (a + t) = true) → { t : Nat // t ≤ k ∧ P (a + t) = true ∧ ∀ s, s < t → P (a + s) = false }
  | a, 0, h =>
      ⟨0, Nat.le_refl _, by
        obtain ⟨t, ht, hpt⟩ := h
        have ht0 : t = 0 := by omega
        subst ht0; exact hpt, fun s hs => by omega⟩
  | a, k + 1, h =>
      if hp : P (a + 0) = true then
        ⟨0, Nat.zero_le _, hp, fun s hs => by omega⟩
      else
        have hnext : ∃ t, t ≤ k ∧ P ((a + 1) + t) = true := by
          obtain ⟨t, ht, hpt⟩ := h
          cases t with
          | zero => exact absurd hpt hp
          | succ t' => exact ⟨t', by omega, by rwa [show (a + 1) + t' = a + (t' + 1) by omega]⟩
        let ⟨t, ht, hpt, hmin⟩ := existsFirstAux P (a + 1) k hnext
        ⟨t + 1, Nat.succ_le_succ ht, by rwa [show a + (t + 1) = (a + 1) + t by omega], fun s hs => by
          cases s with
          | zero =>
              cases h0 : P (a + 0)
              · rfl
              · exact absurd h0 hp
          | succ s' =>
              have h1 := hmin s' (by omega)
              rwa [show a + (s' + 1) = (a + 1) + s' by omega]⟩

def exists_first_nat (P : Nat → Bool) (k : Nat) (h : ∃ t, t ≤ k ∧ P t = true) :
    { t : Nat // t ≤ k ∧ P t = true ∧ ∀ s, s < t → P s = false } :=
  let ⟨t, ht, hpt, hmin⟩ := existsFirstAux P 0 k (by
    obtain ⟨t, ht, hpt⟩ := h
    exact ⟨t, ht, by rwa [Nat.zero_add]⟩)
  ⟨t, ht, by simpa using hpt, fun s hs => by simpa using hmin s hs⟩

def exists_last_nat (P : Nat → Bool) : ∀ k : Nat,
    (∃ t, t ≤ k ∧ P t = true) → { t : Nat // t ≤ k ∧ P t = true ∧ ∀ s, t < s → s ≤ k → P s = false }
  | 0, h =>
      ⟨0, Nat.le_refl _, by
        obtain ⟨t, ht, hpt⟩ := h
        have ht0 : t = 0 := by omega
        subst ht0; exact hpt, fun s hs1 hs2 => by omega⟩
  | k + 1, h =>
      if hp : P (k + 1) = true then
        ⟨k + 1, Nat.le_refl _, hp, fun s hs1 hs2 => by omega⟩
      else
        have hprev : ∃ t, t ≤ k ∧ P t = true := by
          obtain ⟨t, ht, hpt⟩ := h
          by_cases htk : t = k + 1
          · subst htk; exact absurd hpt hp
          · exact ⟨t, by omega, hpt⟩
        let ⟨t, ht, hpt, hmax⟩ := exists_last_nat P k hprev
        ⟨t, Nat.le_trans ht (Nat.le_succ k), hpt, fun s hs1 hs2 => by
          by_cases hsk : s = k + 1
          · subst hsk
            cases hk1 : P (k + 1)
            · rfl
            · exact absurd hk1 hp
          · exact hmax s hs1 (by omega)⟩

theorem fin4_fourth_peg_all :
    ∀ a b c : Fin 4, a ≠ b → a ≠ c → b ≠ c →
      ∃ d : Fin 4, d ≠ a ∧ d ≠ b ∧ d ≠ c ∧ ∀ x : Fin 4, x = a ∨ x = b ∨ x = c ∨ x = d := by
  decide

theorem fin4_fourth_peg (a b c : Fin 4) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    ∃ d : Fin 4, d ≠ a ∧ d ≠ b ∧ d ≠ c ∧ ∀ x : Fin 4, x = a ∨ x = b ∨ x = c ∨ x = d :=
  fin4_fourth_peg_all a b c hab hac hbc

theorem fin4_compl2_all :
    ∀ a b : Fin 4, a ≠ b →
      ∃ c d : Fin 4, c ≠ d ∧ c ≠ a ∧ c ≠ b ∧ d ≠ a ∧ d ≠ b ∧
        ∀ x : Fin 4, x = a ∨ x = b ∨ x = c ∨ x = d := by
  decide

theorem fin4_compl2 (a b : Fin 4) (hab : a ≠ b) :
    ∃ c d : Fin 4, c ≠ d ∧ c ≠ a ∧ c ≠ b ∧ d ≠ a ∧ d ≠ b ∧
      ∀ x : Fin 4, x = a ∨ x = b ∨ x = c ∨ x = d :=
  fin4_compl2_all a b hab

theorem fin4_case3_split (p0 p1 np2 np3 c : Fin 4)
    (h10 : p1 ≠ p0) (h20 : np2 ≠ p0) (h30 : np3 ≠ p0)
    (h21 : np2 ≠ p1) (h31 : np3 ≠ p1) (h32 : np3 ≠ np2)
    (hc2 : c ≠ np2) :
    ∃ a b : Fin 4, a ≠ b ∧ a ≠ np2 ∧ a ≠ c ∧ b ≠ np2 ∧ b ≠ c ∧
      (a = p0 ∨ a = np3) ∧ (b = p0 ∨ b = p1) := by
  by_cases hc3 : c = np3
  · refine ⟨p0, p1, h10.symm, h20.symm, ?_, h21.symm, ?_, Or.inl rfl, Or.inr rfl⟩
    · rw [hc3]; exact h30.symm
    · rw [hc3]; exact h31.symm
  · by_cases hc0 : c = p0
    · refine ⟨np3, p1, h31, h32, ?_, h21.symm, ?_, Or.inr rfl, Or.inr rfl⟩
      · rw [hc0]; exact h30
      · rw [hc0]; exact h10
    · have hc1 : c = p1 := by
        obtain ⟨d, hda, hdb, hdc, hcov⟩ := fin4_fourth_peg p0 np2 np3 h20.symm h30.symm h32.symm
        rcases hcov c with rfl | rfl | rfl | rfl
        · exact absurd rfl hc0
        · exact absurd rfl hc2
        · exact absurd rfl hc3
        · rcases hcov p1 with rfl | rfl | rfl | rfl
          · exact absurd rfl h10
          · exact absurd rfl h21.symm
          · exact absurd rfl h31.symm
          · rfl
      refine ⟨np3, p0, h30, h32, ?_, h20.symm, ?_, Or.inr rfl, Or.inl rfl⟩
      · rw [hc1]; exact h31
      · rw [hc1]; exact h10.symm

theorem fin4_case4a_split (p0 p1 np2 np3 c d : Fin 4)
    (h10 : p1 ≠ p0) (h20 : np2 ≠ p0) (h30 : np3 ≠ p0)
    (h21 : np2 ≠ p1) (h31 : np3 ≠ p1) (h32 : np3 ≠ np2)
    (hc2 : c ≠ np2) (hc3 : c ≠ np3) (hd3 : d ≠ np3) :
    ∃ a b : Fin 4, a ≠ b ∧ a ≠ np3 ∧ a ≠ d ∧ b ≠ np3 ∧ b ≠ d ∧
      (a = np2 ∨ a = c) ∧ (b = p0 ∨ b = p1) := by
  by_cases hd2 : d = np2
  · by_cases hc0 : c = p0
    · refine ⟨p0, p1, h10.symm, h30.symm, ?_, h31.symm, ?_, Or.inr hc0.symm, Or.inr rfl⟩
      · rw [hd2]; exact h20.symm
      · rw [hd2]; exact h21.symm
    · refine ⟨p1, p0, h10, h31.symm, ?_, h30.symm, ?_, Or.inr ?_, Or.inl rfl⟩
      · rw [hd2]; exact h21.symm
      · rw [hd2]; exact h20.symm
      · obtain ⟨q, hq0, hq2, hq3, hcov⟩ := fin4_fourth_peg p0 np2 np3 h20.symm h30.symm h32.symm
        rcases hcov c with rfl | rfl | rfl | rfl
        · exact absurd rfl hc0
        · exact absurd rfl hc2
        · exact absurd rfl hc3
        · rcases hcov p1 with rfl | rfl | rfl | rfl
          · exact absurd rfl h10
          · exact absurd rfl h21.symm
          · exact absurd rfl h31.symm
          · rfl
  · by_cases hd0 : d = p0
    · refine ⟨np2, p1, h21, h32.symm, ?_, h31.symm, ?_, Or.inl rfl, Or.inr rfl⟩
      · rw [hd0]; exact h20
      · rw [hd0]; exact h10
    · have hd1 : d = p1 := by
        obtain ⟨q, hq0, hq2, hq3, hcov⟩ := fin4_fourth_peg p0 np2 np3 h20.symm h30.symm h32.symm
        rcases hcov d with rfl | rfl | rfl | rfl
        · exact absurd rfl hd0
        · exact absurd rfl hd2
        · exact absurd rfl hd3
        · rcases hcov p1 with rfl | rfl | rfl | rfl
          · exact absurd rfl h10
          · exact absurd rfl h21.symm
          · exact absurd rfl h31.symm
          · rfl
      refine ⟨np2, p0, h20, h32.symm, ?_, h30.symm, ?_, Or.inl rfl, Or.inl rfl⟩
      · rw [hd1]; exact h21
      · rw [hd1]; exact h10.symm

/-- 3-peg avoid-peg subset lower bound on `WalkData`: if `S` moves from `src` to `dst` avoiding `forb` in `H_4^n`, then `2 ^ S.length - 1 ≤ (S.map (countDiscMoves W)).sum`. -/
theorem walkData_subset_avoid_peg_lower : ∀ (m : Nat) {n : Nat} (S : List (Fin n))
    (_hnd : S.Nodup) (_hlen : S.length = m)
    (src dst forb : Fin 4) (_hsd : src ≠ dst) (_hsf : src ≠ forb) (_hdf : dst ≠ forb)
    {u v : State 4 n} {k : Nat} (W : WalkData (HanoiAdj (p := 4) (n := n)) u v k),
    (∀ d ∈ S, u d = src ∧ v d = dst) →
    (∀ (t : Nat) (ht : t ≤ k) (d : Fin n), d ∈ S → W.stateAt t ht d ≠ forb) →
    2 ^ m - 1 ≤ (S.map (countDiscMoves W)).sum
  | 0, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _ => by simp
  | m + 1, n, S, hnd, hlen, src, dst, forb, hsd, hsf, hdf, u, v, k, W, huv, hforb => by
      have hne : S ≠ [] := fun h => by rw [h] at hlen; cases hlen
      obtain ⟨dmax, hdm_in, hdm_max⟩ := exists_list_max_fin S hne
      let S' := S.erase dmax
      have hnd' : S'.Nodup := nodup_erase_of_nodup hnd
      have hlen' : S'.length = m := by
        have := erase_length_of_mem hdm_in
        dsimp [S']; omega
      have hlt_dm : ∀ d ∈ S', d.val < dmax.val := fun d hd => by
        have hne_d : d ≠ dmax := fun e => not_mem_erase_self_of_nodup hnd (e ▸ hd)
        have hle := hdm_max d (List.mem_of_mem_erase hd)
        have hne_v : d.val ≠ dmax.val := fun e => hne_d (Fin.ext e)
        omega
      have hu_dm : u dmax = src := (huv dmax hdm_in).1
      have hv_dm : v dmax = dst := (huv dmax hdm_in).2
      have hex_leave : ∃ (t : Nat) (ht : t ≤ k), decide (W.stateAt t ht dmax ≠ src) = true :=
        ⟨k, Nat.le_refl k, decide_eq_true (by rw [W.stateAt_len, hv_dm]; exact hsd.symm)⟩
      obtain ⟨t1s, ht1s_le, ht1s_prop, ht1s_min⟩ := exists_first_nat
        (fun t => if h : t ≤ k then decide (W.stateAt t h dmax ≠ src) else false) k (by
          obtain ⟨t, ht, hpt⟩ := hex_leave
          exact ⟨t, ht, by simp only [ht, dite_true]; exact hpt⟩)
      have ht1s_pos : 1 ≤ t1s := by
        by_cases h0 : t1s = 0
        · subst h0
          simp only [Nat.zero_le, dite_true, decide_eq_true_eq] at ht1s_prop
          rw [W.stateAt_zero, hu_dm] at ht1s_prop
          exact absurd rfl ht1s_prop
        · omega
      let t1 := t1s - 1
      have ht1_le : t1 + 1 ≤ k := by dsimp [t1]; omega
      let w1 := W.stateAt t1 (by omega)
      let w1s := W.stateAt (t1 + 1) ht1_le
      have hw1_dm : w1 dmax = src := by
        have hm := ht1s_min t1 (by dsimp [t1]; omega)
        simp only [Nat.le_trans (Nat.le_succ t1) ht1_le, dite_true] at hm
        exact Classical.byContradiction (fun hne => by
          have : decide (W.stateAt t1 (Nat.le_trans (Nat.le_succ t1) ht1_le) dmax ≠ src) = true :=
            decide_eq_true hne
          rw [hm] at this; cases this)
      have hw1s_dm : w1s dmax ≠ src := by
        simp only [ht1s_le, dite_true, decide_eq_true_eq] at ht1s_prop
        have heq : W.stateAt (t1 + 1) ht1_le = W.stateAt t1s ht1s_le :=
          stateAt_congr_idx W ht1_le ht1s_le (by dsimp [t1]; omega)
        change W.stateAt (t1 + 1) ht1_le dmax ≠ src
        rw [heq]
        exact ht1s_prop
      have hadj1 : HanoiAdj w1 w1s := W.stateAt_step t1 ht1_le
      have hdm_ne1 : w1 dmax ≠ w1s dmax := by rw [hw1_dm]; exact hw1s_dm.symm
      have hw1s_forb : w1s dmax ≠ forb := hforb (t1 + 1) ht1_le dmax hdm_in
      have hw1s_src : w1s dmax ≠ src := hw1s_dm
      obtain ⟨aux1, haux1_src, haux1_w1s, haux1_forb, hcov1⟩ :=
        fin4_fourth_peg src (w1s dmax) forb hw1s_src.symm hsf hw1s_forb
      have hS'_w1 : ∀ d ∈ S', w1 d = aux1 := fun d hd => by
        have htop := (hanoiAdj_unique_disc hadj1 hdm_ne1).2 d (hlt_dm d hd)
        have hnf : w1 d ≠ forb := hforb t1 (by omega) d (List.mem_of_mem_erase hd)
        rw [hw1_dm] at htop
        rcases hcov1 (w1 d) with h | h | h | h
        · exact absurd h htop.1
        · exact absurd h htop.2
        · exact absurd h hnf
        · exact h
      have hex_stay : ∃ (t : Nat) (ht : t ≤ k), decide (W.stateAt t ht dmax ≠ dst) = true :=
        ⟨0, Nat.zero_le k, decide_eq_true (by rw [W.stateAt_zero, hu_dm]; exact hsd)⟩
      obtain ⟨t2p, ht2p_le, ht2p_prop, ht2p_max⟩ := exists_last_nat
        (fun t => if h : t ≤ k then decide (W.stateAt t h dmax ≠ dst) else false) k (by
          obtain ⟨t, ht, hpt⟩ := hex_stay
          exact ⟨t, ht, by simp only [ht, dite_true]; exact hpt⟩)
      have ht2p_lt : t2p + 1 ≤ k := by
        by_cases htk : t2p = k
        · subst htk
          simp only [Nat.le_refl, dite_true, decide_eq_true_eq] at ht2p_prop
          rw [W.stateAt_len, hv_dm] at ht2p_prop
          exact absurd rfl ht2p_prop
        · omega
      let t2 := t2p + 1
      let w2p := W.stateAt t2p (by omega)
      let w2 := W.stateAt t2 ht2p_lt
      have hw2p_dm : w2p dmax ≠ dst := by
        simp only [ht2p_le, dite_true, decide_eq_true_eq] at ht2p_prop
        exact ht2p_prop
      have hw2_dm : w2 dmax = dst := by
        have ht2_le : t2 ≤ k := ht2p_lt
        have hm := ht2p_max t2 (by dsimp [t2]; omega) ht2_le
        dsimp only [t2] at hm
        simp only [ht2p_lt, dite_true] at hm
        exact Classical.byContradiction (fun hne => by
          have : decide (W.stateAt t2 ht2p_lt dmax ≠ dst) = true := decide_eq_true hne
          change decide (W.stateAt (t2p + 1) ht2p_lt dmax ≠ dst) = true at this
          rw [hm] at this; cases this)
      have hadj2 : HanoiAdj w2p w2 := W.stateAt_step t2p ht2p_lt
      have hdm_ne2 : w2p dmax ≠ w2 dmax := by rw [hw2_dm]; exact hw2p_dm
      have hw2p_forb : w2p dmax ≠ forb := hforb t2p (by omega) dmax hdm_in
      obtain ⟨aux2, haux2_dst, haux2_w2p, haux2_forb, hcov2⟩ :=
        fin4_fourth_peg dst (w2p dmax) forb hw2p_dm.symm hdf hw2p_forb
      have hS'_w2 : ∀ d ∈ S', w2 d = aux2 := fun d hd => by
        have hd_in := List.mem_of_mem_erase hd
        have heq_last := (hanoiAdj_unique_disc hadj2 hdm_ne2).1 d (fun e => not_mem_erase_self_of_nodup hnd (e ▸ hd))
        have htop := (hanoiAdj_unique_disc hadj2 hdm_ne2).2 d (hlt_dm d hd)
        have hnf : w2p d ≠ forb := hforb t2p (by omega) d hd_in
        rw [hw2_dm] at htop
        rw [← heq_last]
        rcases hcov2 (w2p d) with h | h | h | h
        · exact absurd h htop.2
        · exact absurd h htop.1
        · exact absurd h hnf
        · exact h
      have ht1_lt_t2 : t1 < t2 := by
        apply Classical.byContradiction
        intro hnot
        have ht2_le_t1 : t2 ≤ t1 := by omega
        have hm : ∀ (s : Nat) (hs2 : s ≤ k), t2 ≤ s → W.stateAt s hs2 dmax = dst := fun s hs2 hs1 => by
          by_cases hseq : s = t2
          · subst hseq; exact hw2_dm
          · have hm' := ht2p_max s (by dsimp [t2] at hs1; omega) hs2
            simp only [hs2, dite_true] at hm'
            exact Classical.byContradiction (fun hne => by
              have : decide (W.stateAt s hs2 dmax ≠ dst) = true := decide_eq_true hne
              rw [hm'] at this; cases this)
        have hw1_dst := hm t1 (by omega) ht2_le_t1
        change w1 dmax = dst at hw1_dst
        rw [hw1_dm] at hw1_dst
        exact hsd hw1_dst
      let W1 := W.subwalk 0 t1 (Nat.zero_le _) (by omega)
      let W2 := W.subwalk t2 k ht2p_lt (Nat.le_refl _)
      have ih1 := walkData_subset_avoid_peg_lower m S' hnd' hlen' src aux1 forb
        haux1_src.symm hsf haux1_forb W1
        (fun d hd => by
          have hd_in := List.mem_of_mem_erase hd
          refine ⟨?_, hS'_w1 d hd⟩
          rw [W.stateAt_zero]; exact (huv d hd_in).1)
        (fun s hs d hd => by
          rw [W.subwalk_stateAt]
          exact hforb (0 + s) (by omega) d (List.mem_of_mem_erase hd))
      have ih2 := walkData_subset_avoid_peg_lower m S' hnd' hlen' aux2 dst forb
        haux2_dst haux2_forb hdf W2
        (fun d hd => by
          have hd_in := List.mem_of_mem_erase hd
          refine ⟨hS'_w2 d hd, ?_⟩
          rw [W.stateAt_len]; exact (huv d hd_in).2)
        (fun s hs d hd => by
          rw [W.subwalk_stateAt]
          exact hforb (t2 + s) (by omega) d (List.mem_of_mem_erase hd))
      have hdisj : ∀ d : Fin n, countDiscMoves W1 d + countDiscMoves W2 d ≤ countDiscMoves W d :=
        fun d => countDiscMoves_subwalk_disjoint_add W 0 t1 t2 k (Nat.zero_le _) (by omega) ht2p_lt (Nat.le_refl _) d
      have hsum_disj : (S'.map (countDiscMoves W1)).sum + (S'.map (countDiscMoves W2)).sum ≤
          (S'.map (countDiscMoves W)).sum := by
        have ha := sum_map_add S' (countDiscMoves W1) (countDiscMoves W2)
        have hm := sum_map_le_of_le S' (fun d => countDiscMoves W1 d + countDiscMoves W2 d) (countDiscMoves W)
          (fun d _ => hdisj d)
        omega
      have hdm_ge1 : 1 ≤ countDiscMoves W dmax := by
        have hs := stepMoves_stateAt_eq W t1 ht1_le dmax
        have hs1 : stepMoves w1 w1s dmax = 1 := by simp [stepMoves, hdm_ne1]
        exact hs1 ▸ hs
      have her := sum_map_erase_add (countDiscMoves W) S dmax hdm_in
      change (S.map (countDiscMoves W)).sum = countDiscMoves W dmax + (S'.map (countDiscMoves W)).sum at her
      have hm_pow : 1 ≤ 2 ^ m := Nat.pow_pos (by omega)
      have h2m1 : 2 ^ (m + 1) = 2 * 2 ^ m := by rw [Nat.pow_succ, Nat.mul_comm]
      omega


/-! ### Part 4: Bousch's Theorem 2.9 and Complete 4-Peg Frame–Stewart Optimality -/

/-- Disc indices (as `Nat`) placed on peg `p` in state `u : State 4 n`. -/
def pegEqVals {n : Nat} (u : State 4 n) (p : Fin 4) : List Nat :=
  ((List.finRange n).filter (fun i => decide (u i = p))).map Fin.val

theorem nodup_map_fin_val {n : Nat} : ∀ (L : List (Fin n)), L.Nodup → (L.map Fin.val).Nodup
  | [], _ => List.nodup_nil
  | a :: as, hnd => by
      have hnd' := List.nodup_cons.mp hnd
      simp only [List.map_cons]
      refine List.nodup_cons.mpr ⟨fun hmem => ?_, nodup_map_fin_val as hnd'.2⟩
      obtain ⟨b, hb, hba⟩ := List.mem_map.mp hmem
      have : a = b := Fin.ext hba.symm
      exact hnd'.1 (this ▸ hb)

theorem nodup_pegEqVals {n : Nat} (u : State 4 n) (p : Fin 4) : (pegEqVals u p).Nodup :=
  nodup_map_fin_val _ (nodup_filter_fin _ (List.finRange n) (List.nodup_finRange n))

theorem mem_pegEqVals_iff {n : Nat} (u : State 4 n) (p : Fin 4) (x : Nat) :
    x ∈ pegEqVals u p ↔ ∃ (hx : x < n), u ⟨x, hx⟩ = p := by
  dsimp only [pegEqVals]
  rw [List.mem_map]
  constructor
  · rintro ⟨i, hi, rfl⟩
    have hm := List.mem_filter.mp hi
    exact ⟨i.isLt, of_decide_eq_true hm.2⟩
  · rintro ⟨hx, hux⟩
    exact ⟨⟨x, hx⟩, List.mem_filter.mpr ⟨List.mem_finRange _, decide_eq_true hux⟩, rfl⟩

theorem pegEqVals_lt {n : Nat} (u : State 4 n) (p : Fin 4) :
    ∀ x ∈ pegEqVals u p, x < n := fun x hx =>
  (mem_pegEqVals_iff u p x).mp hx |>.1

theorem mem_range_subset_pegEqVals_ext (n : Nat) (p : Fin 4) :
    ∀ x ∈ List.range n, x ∈ pegEqVals (extState (n := n) p) p := fun x hx =>
  (mem_pegEqVals_iff _ _ x).mpr ⟨List.mem_range.mp hx, rfl⟩

theorem pegEqVals_cutState_iff {n m : Nat} (hm : m ≤ n) (u : State 4 n) (p : Fin 4) (x : Nat) :
    x ∈ pegEqVals (cutState m hm u) p ↔ x ∈ pegEqVals u p ∧ x < m := by
  rw [mem_pegEqVals_iff, mem_pegEqVals_iff]
  constructor
  · rintro ⟨hx, hux⟩
    exact ⟨⟨Nat.lt_of_lt_of_le hx hm, hux⟩, hx⟩
  · rintro ⟨⟨_, hux⟩, hx⟩
    exact ⟨hx, hux⟩

/-- Boolean check: whether disc `i` visits peg `pg` at some step `t ≤ k` along `W`. -/
def discVisitsPeg {n : Nat} {u v : State 4 n} {k : Nat}
    (W : WalkData (HanoiAdj (p := 4) (n := n)) u v k) (i : Fin n) (pg : Fin 4) : Bool :=
  (List.range (k + 1)).any (fun t => if h : t ≤ k then decide (W.stateAt t h i = pg) else false)

theorem discVisitsPeg_eq_true_iff {n : Nat} {u v : State 4 n} {k : Nat}
    (W : WalkData (HanoiAdj (p := 4) (n := n)) u v k) (i : Fin n) (pg : Fin 4) :
    discVisitsPeg W i pg = true ↔ ∃ (t : Nat) (ht : t ≤ k), W.stateAt t ht i = pg := by
  dsimp only [discVisitsPeg]
  rw [List.any_eq_true]
  constructor
  · rintro ⟨t, ht_rng, ht_p⟩
    have htk : t ≤ k := Nat.lt_succ_iff.mp (List.mem_range.mp ht_rng)
    simp only [htk, dite_true, decide_eq_true_eq] at ht_p
    exact ⟨t, htk, ht_p⟩
  · rintro ⟨t, htk, ht_p⟩
    refine ⟨t, List.mem_range.mpr (Nat.lt_succ_of_le htk), ?_⟩
    simp only [htk, dite_true, decide_eq_true_eq]
    exact ht_p

theorem discVisitsPeg_eq_false_iff {n : Nat} {u v : State 4 n} {k : Nat}
    (W : WalkData (HanoiAdj (p := 4) (n := n)) u v k) (i : Fin n) (pg : Fin 4) :
    discVisitsPeg W i pg = false ↔ ∀ (t : Nat) (ht : t ≤ k), W.stateAt t ht i ≠ pg := by
  have h := discVisitsPeg_eq_true_iff W i pg
  constructor
  · intro hf t ht e
    have htr : discVisitsPeg W i pg = true := h.mpr ⟨t, ht, e⟩
    rw [hf] at htr; cases htr
  · intro hall
    cases hres : discVisitsPeg W i pg
    · rfl
    · obtain ⟨t, ht, e⟩ := h.mp hres
      exact absurd e (hall t ht)

theorem case3_s_sub_le (n : Nat) : troot (n + 1) - 1 ≤ troot n := by
  have hn : n < delta (troot n + 1) := lt_delta_troot_succ n
  have hlt : n + 1 < delta (troot n + 2) := by
    rw [show troot n + 2 = (troot n + 1) + 1 by rfl, delta_succ]
    omega
  have ht := (troot_lt_iff (troot n + 2) (n + 1)).mpr hlt
  omega

theorem case4a_s_sub_le (T K : Nat) (hTK : delta K ≤ T) :
    troot (T + K + 1) - 1 ≤ troot T := by
  have hT : T < delta (troot T + 1) := lt_delta_troot_succ T
  have hK : K ≤ troot T := (le_troot_iff K T).mpr hTK
  have hlt : T + K + 1 < delta (troot T + 2) := by
    rw [show troot T + 2 = (troot T + 1) + 1 by rfl, delta_succ]
    omega
  have ht := (troot_lt_iff (troot T + 2) (T + K + 1)).mpr hlt
  omega

theorem case2_psi_bound {n K T : Nat} (E : List Nat) (hnd : E.Nodup) (hn_in : n ∈ E)
    (hTK : T < delta K) (hcnt : (E.filter (fun i => decide (T < i))).length ≤ K) :
    psi E ≤ psi (E.erase n) + 2 ^ (K - 1) := by
  have hnd_f : (E.filter (fun i => decide (delta K ≤ i))).Nodup := nodup_filter_fin _ E hnd
  have hsub : ∀ i ∈ E.filter (fun i => decide (delta K ≤ i)),
      i ∈ E.filter (fun i => decide (T < i)) := fun i hi => by
    have hm := List.mem_filter.mp hi
    have hge := of_decide_eq_true hm.2
    exact List.mem_filter.mpr ⟨hm.1, decide_eq_true (by omega)⟩
  have hlen := Nat.le_trans (nodup_length_le_of_subset _ _ hnd_f hsub) hcnt
  exact psi_delta hnd hlen hn_in

theorem case34_psi_bound {n K T : Nat} (E : List Nat) (hnd : E.Nodup) (hn_in : n ∈ E)
    (hTK : delta K ≤ T) (hcnt : (E.filter (fun i => decide (T < i))).length ≤ K) :
    let s := troot (T + K + 1)
    1 ≤ s ∧ psi E ≤ psi (E.erase n) + 2 ^ (s - 1) := by
  let s := troot (T + K + 1)
  have hKs : K + 1 ≤ s := (le_troot_iff (K + 1) (T + K + 1)).mpr (by
    have hds := delta_succ K; omega)
  have hs_pos : 1 ≤ s := by omega
  refine ⟨hs_pos, ?_⟩
  have hlt_s1 : T + K + 1 < delta (s + 1) := lt_delta_troot_succ (T + K + 1)
  have hds := delta_succ s
  let F := E.filter (fun i => decide (delta s ≤ i))
  let F_lo := F.filter (fun i => decide (i ≤ T))
  let F_hi := F.filter (fun i => decide (T < i))
  have hF_nd : F.Nodup := nodup_filter_fin _ E hnd
  have hFlo_nd : F_lo.Nodup := nodup_filter_fin _ F hF_nd
  have hFhi_nd : F_hi.Nodup := nodup_filter_fin _ F hF_nd
  have hFlo_len : F_lo.length ≤ (T + 1) - delta s := by
    have hge : ∀ i ∈ F_lo, delta s ≤ i := fun i hi =>
      of_decide_eq_true (List.mem_filter.mp (List.mem_filter.mp hi).1).2
    have hm_nd := nodup_map_sub_ge (delta s) F_lo hFlo_nd hge
    have hshift : ∀ y ∈ F_lo.map (fun i => i - delta s), y < (T + 1) - delta s := fun y hy => by
      obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hy
      have hm1 := List.mem_filter.mp hi
      have hle := of_decide_eq_true hm1.2
      have hgei := of_decide_eq_true (List.mem_filter.mp hm1.1).2
      omega
    have hbd := nodup_nat_length_le_bound _ ((T + 1) - delta s) hm_nd hshift
    simpa [List.length_map] using hbd
  have hFhi_len : F_hi.length ≤ K := by
    have hsub : ∀ i ∈ F_hi, i ∈ E.filter (fun i => decide (T < i)) := fun i hi => by
      have hm1 := List.mem_filter.mp hi
      have hm2 := List.mem_filter.mp hm1.1
      exact List.mem_filter.mpr ⟨hm2.1, hm1.2⟩
    exact Nat.le_trans (nodup_length_le_of_subset _ _ hFhi_nd hsub) hcnt
  have hF_sub : ∀ i ∈ F, i ∈ F_lo ++ F_hi := fun i hi => by
    rw [List.mem_append]
    by_cases hle : i ≤ T
    · exact Or.inl (List.mem_filter.mpr ⟨hi, decide_eq_true hle⟩)
    · exact Or.inr (List.mem_filter.mpr ⟨hi, decide_eq_true (by omega)⟩)
  have hF_len : F.length ≤ s := by
    have hs1 := nodup_length_le_of_subset _ _ hF_nd hF_sub
    rw [List.length_append] at hs1
    omega
  exact psi_delta hnd hF_len hn_in

theorem bousch_case34a_combine {s r r_len tz0 k : Nat} {E A B : List Nat}
    (h38 : psi E ≤ tz0 + 2 ^ (s - 1))
    (hs_le : s - 1 ≤ r)
    (hss : 2 ^ (r + 1) ≤ psi (List.range (r_len + 2)))
    (hlen : r_len ≤ (nodupUnion A B).length)
    (hcap : phi4 ((nodupUnion A B).length + 3) ≤ 4 * (psi A + psi B) + 5)
    (hwalk : tz0 + psi A + psi B + 2 ≤ k) :
    psi E ≤ k := by
  have hp1 : 2 ^ (s - 1) ≤ 2 ^ r := Nat.pow_le_pow_right (by omega) hs_le
  have hphi_rng := psi_range_phi4 (r_len + 2)
  have hphi_mono : phi4 (r_len + 3) ≤ phi4 ((nodupUnion A B).length + 3) :=
    phi4_mono (by omega)
  have h2r : 2 ^ (r + 1) = 2 * 2 ^ r := by rw [Nat.pow_succ, Nat.mul_comm]
  rw [show r_len + 2 + 1 = r_len + 3 by omega] at hphi_rng
  have hp_ab : 2 ^ r ≤ psi A + psi B + 1 := by omega
  omega

theorem bousch_case4b_combine {K T k len : Nat} {E E_leT A B : List Nat}
    (hK_pos : 1 ≤ K)
    (hpH : psi E + psi (List.range T) ≤ psi E_leT + psi (List.range (T + K + 1)))
    (hlen : T + (K - 1) ≤ len)
    (hcap : phi4 (len + 3) ≤ 4 * (psi A + psi B) + 5)
    (hleD : psi (List.range (T + K + 1)) ≤ 2 * psi (List.range T) + 2 ^ ((K + 1) - 1))
    (hwalk : psi E_leT + (psi A + psi B) + 2 ^ (K - 1) + 1 ≤ k) :
    psi E ≤ k := by
  have hphi_rng := psi_range_phi4 (T + K + 1)
  have hphi_mono : phi4 (T + K + 2) ≤ phi4 (len + 3) := phi4_mono (by omega)
  have hAB : psi (List.range (T + K + 1)) ≤ 2 * (psi A + psi B) + 2 := by
    rw [show T + K + 1 + 1 = T + K + 2 by omega] at hphi_rng
    omega
  have h2K : 2 ^ K = 2 * 2 ^ (K - 1) := by
    calc 2 ^ K = 2 ^ ((K - 1) + 1) := congrArg (2 ^ ·) (by omega)
      _ = 2 ^ (K - 1) * 2 := Nat.pow_succ ..
      _ = 2 * 2 ^ (K - 1) := Nat.mul_comm ..
  rw [show (K + 1) - 1 = K by omega, h2K] at hleD
  omega

theorem fin4_cover_of_compl_all :
    ∀ x1 x2 y1 y2 : Fin 4, x1 ≠ x2 → y1 ≠ y2 → y1 ≠ x1 → y1 ≠ x2 → y2 ≠ x1 → y2 ≠ x2 →
      ∀ z : Fin 4, z = x1 ∨ z = x2 ∨ z = y1 ∨ z = y2 := by
  decide

theorem fin4_cover_of_compl {x1 x2 y1 y2 : Fin 4}
    (hx : x1 ≠ x2) (hy : y1 ≠ y2) (h11 : y1 ≠ x1) (h12 : y1 ≠ x2) (h21 : y2 ≠ x1) (h22 : y2 ≠ x2)
    (z : Fin 4) : z = x1 ∨ z = x2 ∨ z = y1 ∨ z = y2 :=
  fin4_cover_of_compl_all x1 x2 y1 y2 hx hy h11 h12 h21 h22 z

theorem countDiscMoves_pos_of_ne {p n : Nat} :
    ∀ {u v : State p n} {k : Nat} (W : WalkData (HanoiAdj (p := p) (n := n)) u v k) (d : Fin n),
      u d ≠ v d → 1 ≤ countDiscMoves W d
  | _, _, 0, WalkData.nil _, _, h => absurd rfl h
  | u, v, _ + 1, WalkData.cons (w := w) _ rest, d, h => by
      change 1 ≤ (if u d = w d then 0 else 1) + countDiscMoves rest d
      by_cases huw : u d = w d
      · have hrest : 1 ≤ countDiscMoves rest d :=
          countDiscMoves_pos_of_ne rest d (by rwa [← huw])
        omega
      · simp only [huw, ite_false]; omega

/-- Bousch's Theorem 2.9 (`gdist_le_psi`): for any walk `u ~> v` in `H_4^n` whose target `v` avoids two distinct pegs (takes values in `{p2, p3}` with `p0 ∉ {p2, p3}`), `psi (pegEqVals u p0) ≤ k`. -/
theorem hanoi4_walk_ge_psi_strong : ∀ (B n : Nat), n ≤ B →
    ∀ {u v : State 4 n} {k : Nat} (p0 p2 p3 : Fin 4),
      p3 ≠ p2 → p3 ≠ p0 → p2 ≠ p0 →
      (∀ i : Fin n, v i = p2 ∨ v i = p3) →
      WalkData (HanoiAdj (p := 4) (n := n)) u v k →
      psi (pegEqVals u p0) ≤ k
  | B, 0, _, u, _, k, p0, _, _, _, _, _, _, _ => by
      have h0 : pegEqVals u p0 = [] := rfl
      rw [h0, psi_nil]; exact Nat.zero_le k
  | 0, n + 1, hnB, _, _, _, _, _, _, _, _, _, _, _ => by omega
  | B + 1, n + 1, hnB, u, v, k, p0, p2, p3, h32, h30, h20, hv, W => by
      let N : Fin (n + 1) := ⟨n, Nat.lt_succ_self n⟩
      by_cases huN : u N = p0
      · -- `u N = p0`
        let np2 : Fin 4 := v N
        have hnp2_0 : np2 ≠ p0 := by
          dsimp only [np2]; rcases hv N with h | h <;> rw [h] <;> assumption
        let np3 : Fin 4 := if np2 = p2 then p3 else p2
        have hnp3_def : np3 = if np2 = p2 then p3 else p2 := rfl
        have hnp3_2 : np3 ≠ np2 := by
          by_cases h : np2 = p2
          · rw [hnp3_def]; simp only [h, ite_true]; exact h32
          · rw [hnp3_def]; simp only [h, ite_false]; exact fun e => h e.symm
        have hnp3_0 : np3 ≠ p0 := by
          by_cases h : np2 = p2
          · rw [hnp3_def]; simp only [h, ite_true]; exact h30
          · rw [hnp3_def]; simp only [h, ite_false]; exact h20
        have hv' : ∀ i : Fin (n + 1), v i = np2 ∨ v i = np3 := fun i => by
          rcases hv i with h | h
          · by_cases h2 : np2 = p2
            · left; exact h2 ▸ h
            · right; rw [hnp3_def]; simp only [h2, ite_false]; exact h
          · by_cases h2 : np2 = p2
            · right; rw [hnp3_def]; simp only [h2, ite_true]; exact h
            · have hnp23 : np2 = p3 := by
                rcases hv N with hm | hm
                · exact absurd hm h2
                · exact hm
              left; exact hnp23 ▸ h
        obtain ⟨p1, h10, h12, h13, hcov4⟩ :=
          fin4_fourth_peg p0 np2 np3 hnp2_0.symm hnp3_0.symm hnp3_2.symm
        let E_fin := (List.finRange (n + 1)).filter (fun i => decide (u i = p0))
        have hE_fin_nd : E_fin.Nodup :=
          nodup_filter_fin _ (List.finRange (n + 1)) (List.nodup_finRange (n + 1))
        let E := pegEqVals u p0
        have hE_eq : E = E_fin.map Fin.val := rfl
        have hE_nd : E.Nodup := nodup_pegEqVals u p0
        have hN_in_fin : N ∈ E_fin :=
          List.mem_filter.mpr ⟨List.mem_finRange N, decide_eq_true huN⟩
        have hn_in_E : n ∈ E := (mem_pegEqVals_iff u p0 n).mpr ⟨Nat.lt_succ_self n, huN⟩
        let E_vis := E_fin.filter (fun i => discVisitsPeg W i np3)
        by_cases hvis : E_vis = []
        · -- Case 1: no disc in `E_fin` ever visits `np3`
          have hno_vis : ∀ (t : Nat) (ht : t ≤ k) (d : Fin (n + 1)),
              d ∈ E_fin → W.stateAt t ht d ≠ np3 := fun t ht d hd => by
            have hnot_vis : discVisitsPeg W d np3 = false := by
              cases hdv : discVisitsPeg W d np3
              · rfl
              · have hm : d ∈ E_vis := List.mem_filter.mpr ⟨hd, hdv⟩
                rw [hvis] at hm; cases hm
            exact (discVisitsPeg_eq_false_iff W d np3).mp hnot_vis t ht
          have huv_E : ∀ d ∈ E_fin, u d = p0 ∧ v d = np2 := fun d hd => by
            have hud := of_decide_eq_true (List.mem_filter.mp hd).2
            have hvn3 : v d ≠ np3 := by
              rw [← W.stateAt_len (Nat.le_refl k)]
              exact hno_vis k (Nat.le_refl k) d hd
            have hvd : v d = np2 := (match hv' d with | Or.inl h => h | Or.inr h => absurd h hvn3)
            exact ⟨hud, hvd⟩
          have hlow := walkData_subset_avoid_peg_lower E_fin.length E_fin hE_fin_nd rfl
            p0 np2 np3 hnp2_0.symm hnp3_0.symm hnp3_2.symm W huv_E hno_vis
          have hsum_le := sum_map_subset_fin_le (countDiscMoves W) E_fin (List.finRange (n + 1))
            hE_fin_nd (fun _ _ => List.mem_finRange _)
          rw [countDiscMoves_sum_eq_len W] at hsum_le
          change psi E ≤ k
          have hexp := psi_exp E
          have hlen_E : E.length = E_fin.length := by rw [hE_eq, List.length_map]
          have hpow_E : 2 ^ E.length = 2 ^ E_fin.length := congrArg (2 ^ ·) hlen_E
          have hpow_pos : 1 ≤ 2 ^ E_fin.length := Nat.pow_pos (by omega)
          omega
        · -- `E_vis ≠ []`: take maximal disc `T ∈ E_vis`
          obtain ⟨T, hT_vis, hT_max⟩ := exists_list_max_fin E_vis hvis
          have hT_fin : T ∈ E_fin := (List.mem_filter.mp hT_vis).1
          have hT_v : discVisitsPeg W T np3 = true := (List.mem_filter.mp hT_vis).2
          have huT : u T = p0 := of_decide_eq_true (List.mem_filter.mp hT_fin).2
          let E'' := E_fin.filter (fun i => decide (T.val < i.val))
          have hE''_nd : E''.Nodup := nodup_filter_fin _ E_fin hE_fin_nd
          let K := E''.length
          have hno_vis_hi : ∀ d ∈ E'', ∀ (t : Nat) (ht : t ≤ k), W.stateAt t ht d ≠ np3 :=
            fun d hd t ht => by
              have hm := List.mem_filter.mp hd
              have hd_fin := hm.1
              have hTd := of_decide_eq_true hm.2
              have hnot_v : discVisitsPeg W d np3 = false := by
                cases hdv : discVisitsPeg W d np3
                · rfl
                · have hle := hT_max d (List.mem_filter.mpr ⟨hd_fin, hdv⟩)
                  omega
              exact (discVisitsPeg_eq_false_iff W d np3).mp hnot_v t ht
          -- Timestamp `tx3`: first step where `T` reaches `np3`
          obtain ⟨tx3, htx3_le, htx3_prop, htx3_min⟩ := exists_first_nat
            (fun t => if h : t ≤ k then decide (W.stateAt t h T = np3) else false) k (by
              obtain ⟨t, ht, hpt⟩ := (discVisitsPeg_eq_true_iff W T np3).mp hT_v
              exact ⟨t, ht, by simp only [ht, dite_true, decide_eq_true_eq]; exact hpt⟩)
          have hx3_T : W.stateAt tx3 htx3_le T = np3 := by
            simp only [htx3_le, dite_true, decide_eq_true_eq] at htx3_prop
            exact htx3_prop
          have htx3_pos : 1 ≤ tx3 := by
            by_cases h0 : tx3 = 0
            · subst h0
              rw [W.stateAt_zero, huT] at hx3_T
              exact absurd hx3_T.symm hnp3_0
            · omega
          let x3p := W.stateAt (tx3 - 1) (by omega)
          let x3 := W.stateAt tx3 htx3_le
          have hx3p_T : x3p T ≠ np3 := by
            have hm := htx3_min (tx3 - 1) (by omega)
            simp only [Nat.le_trans (Nat.le_succ (tx3 - 1)) (by omega : tx3 - 1 + 1 ≤ k), dite_true] at hm
            intro e
            have htr : decide (x3p T = np3) = true := decide_eq_true e
            change decide (W.stateAt (tx3 - 1) _ T = np3) = true at htr
            rw [htr] at hm; cases hm
          have hadj_x3 : HanoiAdj x3p x3 := by
            have hs := W.stateAt_step (tx3 - 1) (by omega : tx3 - 1 + 1 ≤ k)
            have heq : W.stateAt (tx3 - 1 + 1) (by omega) = x3 :=
              stateAt_congr_idx W (by omega) htx3_le (by omega)
            exact heq ▸ hs
          have hx3_ne : x3p T ≠ x3 T := by change x3p T ≠ W.stateAt tx3 htx3_le T; rw [hx3_T]; exact hx3p_T
          -- Timestamp `tx0`: last step before `T` first leaves `p0`
          obtain ⟨tx0s, htx0s_le, htx0s_prop, htx0s_min⟩ := exists_first_nat
            (fun t => if h : t ≤ k then decide (W.stateAt t h T ≠ p0) else false) k
            ⟨tx3, htx3_le, by simp only [htx3_le, dite_true, decide_eq_true_eq]; rw [hx3_T]; exact hnp3_0⟩
          have htx0s_pos : 1 ≤ tx0s := by
            by_cases h0 : tx0s = 0
            · subst h0
              simp only [Nat.zero_le, dite_true, decide_eq_true_eq] at htx0s_prop
              rw [W.stateAt_zero, huT] at htx0s_prop
              exact absurd rfl htx0s_prop
            · omega
          let tx0 := tx0s - 1
          have htx0_lt_tx3 : tx0 < tx3 := by
            apply Classical.byContradiction
            intro hnot
            have hle : tx3 < tx0s := by dsimp [tx0] at hnot; omega
            have hm := htx0s_min tx3 hle
            simp only [htx3_le, dite_true] at hm
            have htr : decide (W.stateAt tx3 htx3_le T ≠ p0) = true := by
              rw [hx3_T]; exact decide_eq_true hnp3_0
            rw [htr] at hm; cases hm
          have htx0_le : tx0 + 1 ≤ k := by omega
          let x0 := W.stateAt tx0 (by omega)
          let x0s := W.stateAt (tx0 + 1) htx0_le
          have hx0_T : x0 T = p0 := by
            have hm := htx0s_min tx0 (by dsimp [tx0]; omega)
            simp only [Nat.le_trans (Nat.le_succ tx0) htx0_le, dite_true] at hm
            exact Classical.byContradiction (fun hne => by
              have htr := decide_eq_true hne
              change decide (W.stateAt tx0 _ T ≠ p0) = true at htr
              rw [htr] at hm; cases hm)
          have hx0s_T : x0s T ≠ p0 := by
            simp only [htx0s_le, dite_true, decide_eq_true_eq] at htx0s_prop
            have heq := stateAt_congr_idx W htx0_le htx0s_le (by dsimp [tx0]; omega)
            change W.stateAt (tx0 + 1) htx0_le T ≠ p0
            rw [heq]; exact htx0s_prop
          have hadj_x0 : HanoiAdj x0 x0s := W.stateAt_step tx0 htx0_le
          have hx0_ne : x0 T ≠ x0s T := by rw [hx0_T]; exact hx0s_T.symm
          -- Timestamp `tz0`: last step before `N` first leaves `p0`
          have hvN_np2 : v N = np2 := rfl
          obtain ⟨tz0s, htz0s_le, htz0s_prop, htz0s_min⟩ := exists_first_nat
            (fun t => if h : t ≤ k then decide (W.stateAt t h N ≠ p0) else false) k
            ⟨k, Nat.le_refl k, by
              simp only [Nat.le_refl, dite_true, decide_eq_true_eq]
              rw [W.stateAt_len]; exact hnp2_0⟩
          have htz0s_pos : 1 ≤ tz0s := by
            by_cases h0 : tz0s = 0
            · subst h0
              simp only [Nat.zero_le, dite_true, decide_eq_true_eq] at htz0s_prop
              rw [W.stateAt_zero, huN] at htz0s_prop
              exact absurd rfl htz0s_prop
            · omega
          let tz0 := tz0s - 1
          have htz0_le : tz0 + 1 ≤ k := by dsimp [tz0]; omega
          let z0 := W.stateAt tz0 (by omega)
          let z0s := W.stateAt (tz0 + 1) htz0_le
          have hz0_N : z0 N = p0 := by
            have hm := htz0s_min tz0 (by dsimp [tz0]; omega)
            simp only [Nat.le_trans (Nat.le_succ tz0) htz0_le, dite_true] at hm
            exact Classical.byContradiction (fun hne => by
              have htr := decide_eq_true hne
              change decide (W.stateAt tz0 _ N ≠ p0) = true at htr
              rw [htr] at hm; cases hm)
          have hz0s_N : z0s N ≠ p0 := by
            simp only [htz0s_le, dite_true, decide_eq_true_eq] at htz0s_prop
            have heq := stateAt_congr_idx W htz0_le htz0s_le (by dsimp [tz0]; omega)
            change W.stateAt (tz0 + 1) htz0_le N ≠ p0
            rw [heq]; exact htz0s_prop
          have hadj_z0 : HanoiAdj z0 z0s := W.stateAt_step tz0 htz0_le
          have hz0_ne : z0 N ≠ z0s N := by rw [hz0_N]; exact hz0s_N.symm
          -- Timestamp `tz2`: first step after which `N` stays at `np2`
          obtain ⟨tz2p, htz2p_le, htz2p_prop, htz2p_max⟩ := exists_last_nat
            (fun t => if h : t ≤ k then decide (W.stateAt t h N ≠ np2) else false) k
            ⟨0, Nat.zero_le k, by
              simp only [Nat.zero_le, dite_true, decide_eq_true_eq]
              rw [W.stateAt_zero, huN]; exact hnp2_0.symm⟩
          have htz2p_lt : tz2p + 1 ≤ k := by
            by_cases htk : tz2p = k
            · subst htk
              simp only [Nat.le_refl, dite_true, decide_eq_true_eq] at htz2p_prop
              rw [W.stateAt_len] at htz2p_prop
              exact absurd rfl htz2p_prop
            · omega
          let tz2 := tz2p + 1
          let z2p := W.stateAt tz2p (by omega)
          let z2 := W.stateAt tz2 htz2p_lt
          have hz2p_N : z2p N ≠ np2 := by
            simp only [htz2p_le, dite_true, decide_eq_true_eq] at htz2p_prop
            exact htz2p_prop
          have hz2_N : z2 N = np2 := by
            have hm := htz2p_max tz2 (by dsimp [tz2]; omega) htz2p_lt
            dsimp only [tz2] at hm
            simp only [htz2p_lt, dite_true] at hm
            exact Classical.byContradiction (fun hne => by
              have htr : decide (W.stateAt (tz2p + 1) htz2p_lt N ≠ np2) = true := decide_eq_true hne
              rw [hm] at htr; cases htr)
          have hadj_z2 : HanoiAdj z2p z2 := W.stateAt_step tz2p htz2p_lt
          have hz2_ne : z2p N ≠ z2 N := by rw [hz2_N]; exact hz2p_N
          have htz0_lt_tz2 : tz0 < tz2 := by
            apply Classical.byContradiction
            intro hnot
            have hle : tz2 ≤ tz0 := by omega
            have hm : W.stateAt tz0 (by omega) N = np2 := by
              by_cases hseq : tz0 = tz2
              · have := stateAt_congr_idx W (by omega : tz0 ≤ k) htz2p_lt hseq
                rw [this]; exact hz2_N
              · have hm' := htz2p_max tz0 (by dsimp [tz2] at hle; omega) (by omega)
                simp only [Nat.le_trans (Nat.le_succ tz0) htz0_le, dite_true] at hm'
                exact Classical.byContradiction (fun hne => by
                  have htr := decide_eq_true hne
                  change decide (W.stateAt tz0 _ N ≠ np2) = true at htr
                  rw [hm'] at htr; cases htr)
            change z0 N = np2 at hm
            rw [hz0_N] at hm
            exact hnp2_0 hm.symm
          -- Universal bound (3.3): `psi (E.erase n) ≤ tz0`
          have h33 : psi (E.erase n) ≤ tz0 := by
            obtain ⟨q2, q3, hq32, hq20, hq2s, hq30, hq3s, hcovq⟩ := fin4_compl2 p0 (z0s N) hz0s_N.symm
            let W_tz0 := (walkData_cut n (Nat.le_succ n) (W.take tz0 (by omega))).2.1
            have hcut_z0 : ∀ i : Fin n, cutState n (Nat.le_succ n) z0 i = q2 ∨
                cutState n (Nat.le_succ n) z0 i = q3 := fun i => by
              have htop := (hanoiAdj_unique_disc hadj_z0 hz0_ne).2 ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ i.isLt
              rw [hz0_N] at htop
              rcases hcovq (cutState n (Nat.le_succ n) z0 i) with h | h | h | h
              · exact absurd h htop.1
              · exact absurd h htop.2
              · exact Or.inl h
              · exact Or.inr h
            have hih := hanoi4_walk_ge_psi_strong B n (by omega) p0 q2 q3 hq32.symm hq30 hq20
              hcut_z0 W_tz0
            have hlen_tz0 := (walkData_cut_len_eq n (Nat.le_succ n) (W.take tz0 (by omega))).2
            have hsub_er : ∀ x ∈ E.erase n, x ∈ pegEqVals (cutState n (Nat.le_succ n) u) p0 := fun x hx => by
              have hne : x ≠ n := fun e => not_mem_erase_self_of_nodup hE_nd (e ▸ hx)
              have hxE := List.mem_of_mem_erase hx
              have hx_lt := pegEqVals_lt u p0 x hxE
              exact (pegEqVals_cutState_iff (Nat.le_succ n) u p0 x).mpr ⟨hxE, by omega⟩
            have hpsi_er := psi_sub (nodup_erase_of_nodup hE_nd) hsub_er
            omega
          -- Universal bound (3.4): `psi (E.filter (< T.val)) ≤ countMoves(< T, W.take tx0)`
          let E_leT := E.filter (fun i => decide (i < T.val))
          have hE_leT_nd : E_leT.Nodup := nodup_filter_fin _ E hE_nd
          have h34 : psi E_leT ≤
              ((List.finRange T.val).map (fun i =>
                countDiscMoves (W.take tx0 (by omega)) ⟨i.val, Nat.lt_of_lt_of_le i.isLt (Nat.le_of_lt T.isLt)⟩)).sum := by
            obtain ⟨q2, q3, hq32, hq20, hq2s, hq30, hq3s, hcovq⟩ := fin4_compl2 p0 (x0s T) hx0s_T.symm
            have hTn : T.val ≤ n + 1 := Nat.le_of_lt T.isLt
            let W_tx0 := (walkData_cut T.val hTn (W.take tx0 (by omega))).2.1
            have hcut_x0 : ∀ i : Fin T.val, cutState T.val hTn x0 i = q2 ∨
                cutState T.val hTn x0 i = q3 := fun i => by
              have htop := (hanoiAdj_unique_disc hadj_x0 hx0_ne).2 ⟨i.val, Nat.lt_of_lt_of_le i.isLt hTn⟩ i.isLt
              rw [hx0_T] at htop
              rcases hcovq (cutState T.val hTn x0 i) with h | h | h | h
              · exact absurd h htop.1
              · exact absurd h htop.2
              · exact Or.inl h
              · exact Or.inr h
            have hih := hanoi4_walk_ge_psi_strong B T.val (by have := T.isLt; omega) p0 q2 q3
              hq32.symm hq30 hq20 hcut_x0 W_tx0
            have hlen_tx0 := (walkData_cut_len_eq T.val hTn (W.take tx0 (by omega))).1
            have hsub_leT : ∀ x ∈ E_leT, x ∈ pegEqVals (cutState T.val hTn u) p0 := fun x hx => by
              have hm := List.mem_filter.mp hx
              exact (pegEqVals_cutState_iff hTn u p0 x).mpr ⟨hm.1, of_decide_eq_true hm.2⟩
            have hpsi_leT := psi_sub hE_leT_nd hsub_leT
            omega
          -- Helper fact: `E''` count matches `(E.filter (T.val < ·)).length`
          have hE_hi_len : (E.filter (fun i => decide (T.val < i))).length ≤ K := by
            have hflt_nd : (E.filter (fun i => decide (T.val < i))).Nodup := nodup_filter_fin _ E hE_nd
            have hsub : ∀ x ∈ E.filter (fun i => decide (T.val < i)), x ∈ E''.map Fin.val := fun x hx => by
              have hm := List.mem_filter.mp hx
              obtain ⟨hx_lt, hux⟩ := (mem_pegEqVals_iff u p0 x).mp hm.1
              have hTx := of_decide_eq_true hm.2
              exact List.mem_map.mpr ⟨⟨x, hx_lt⟩,
                List.mem_filter.mpr ⟨List.mem_filter.mpr ⟨List.mem_finRange _, decide_eq_true hux⟩,
                  decide_eq_true hTx⟩, rfl⟩
            have hs := nodup_length_le_of_subset _ _ hflt_nd hsub
            simpa [K, List.length_map] using hs
          by_cases hTK : T.val < delta K
          · -- Case 2: `T.val < delta K`
            have hN_in_E'' : N ∈ E'' :=
              List.mem_filter.mpr ⟨hN_in_fin, decide_eq_true (by
                have hTn : T.val ≠ n := by
                  intro e
                  have hE''_nil : E'' = [] := by
                    cases hL : E'' with
                    | nil => rfl
                    | cons x _ =>
                        have hmem_x : x ∈ E'' := by rw [hL]; exact List.mem_cons_self
                        have hx := List.mem_filter.mp hmem_x
                        have hxt := of_decide_eq_true hx.2
                        have := x.isLt
                        omega
                  have hK0 : K = 0 := by dsimp [K]; rw [hE''_nil]; rfl
                  rw [hK0] at hTK
                  cases hTK
                change T.val < n
                have := T.isLt
                omega)⟩
            have h1_le_K : 1 ≤ K := by
              cases hE'' : E'' with
              | nil => rw [hE''] at hN_in_E''; cases hN_in_E''
              | cons _ _ => dsimp [K]; rw [hE'']; exact Nat.succ_le_succ (Nat.zero_le _)
            have hc2 := case2_psi_bound E hE_nd hn_in_E hTK hE_hi_len
            have hz2p_not_np3 : z2p N ≠ np3 := hno_vis_hi N hN_in_E'' tz2p (by omega)
            obtain ⟨b, hb_2, hb_c, hb_3, hcov_b⟩ :=
              fin4_fourth_peg np2 (z2p N) np3 hz2p_N.symm hnp3_2.symm hz2p_not_np3
            let S_hi := E''.erase N
            have hShi_nd : S_hi.Nodup := nodup_erase_of_nodup hE''_nd
            have hShi_len : S_hi.length = K - 1 := by
              have := erase_length_of_mem hN_in_E''; dsimp [S_hi, K]; omega
            have huv_Shi : ∀ d ∈ S_hi, z2 d = b ∧ v d = np2 := fun d hd => by
              have hd_in := List.mem_of_mem_erase hd
              have hd_neN : d ≠ N := fun e => not_mem_erase_self_of_nodup hE''_nd (e ▸ hd)
              have hd_ltN : d.val < N.val := by
                have := d.isLt
                have hne_v : d.val ≠ n := fun e => hd_neN (Fin.ext e)
                change d.val < n; omega
              have heq_last := (hanoiAdj_unique_disc hadj_z2 hz2_ne).1 d hd_neN
              have htop := (hanoiAdj_unique_disc hadj_z2 hz2_ne).2 d hd_ltN
              rw [hz2_N] at htop
              have hnd_3 : z2p d ≠ np3 := hno_vis_hi d hd_in tz2p (by omega)
              have hdz2 : z2 d = b := by
                rw [← heq_last]
                rcases hcov_b (z2p d) with h | h | h | h
                · exact absurd h htop.2
                · exact absurd h htop.1
                · exact absurd h hnd_3
                · exact h
              have hvn3 : v d ≠ np3 := by
                rw [← W.stateAt_len (Nat.le_refl k)]
                exact hno_vis_hi d hd_in k (Nat.le_refl k)
              have hdv : v d = np2 := (match hv' d with | Or.inl h => h | Or.inr h => absurd h hvn3)
              exact ⟨hdz2, hdv⟩
            let W_drop_tz2 := W.drop tz2 htz2p_lt
            have hlow_hi := walkData_subset_avoid_peg_lower (K - 1) S_hi hShi_nd hShi_len b np2 np3
              hb_2 hb_3 hnp3_2.symm W_drop_tz2 huv_Shi (fun t ht d hd => by
                rw [W.drop_stateAt]
                exact hno_vis_hi d (List.mem_of_mem_erase hd) (tz2 + t) (by omega))
            have hsum_drop := sum_map_subset_fin_le (countDiscMoves W_drop_tz2) S_hi (List.finRange (n + 1))
              hShi_nd (fun _ _ => List.mem_finRange _)
            rw [countDiscMoves_sum_eq_len W_drop_tz2] at hsum_drop
            have hpow_pos : 1 ≤ 2 ^ (K - 1) := Nat.pow_pos (by omega)
            change psi E ≤ k
            have htz2_def : tz2 = tz2p + 1 := rfl
            have h2k_drop : 2 ^ (K - 1) - 1 ≤ k - tz2 := Nat.le_trans hlow_hi hsum_drop
            omega
          · -- `delta K ≤ T.val`: Cases 3, 4a, 4b
            have hTK' : delta K ≤ T.val := by omega
            let s := troot (T.val + K + 1)
            obtain ⟨hs_pos, hc34⟩ := case34_psi_bound E hE_nd hn_in_E hTK' hE_hi_len
            have h38 : psi E ≤ tz0 + 2 ^ (s - 1) := Nat.le_trans hc34 (Nat.add_le_add_right h33 _)
            by_cases hK0 : K = 0
            · -- Case 3: `K = 0`, so `T = N`
              have hTN : T = N := by
                apply Classical.byContradiction
                intro hne
                have hT_lt : T.val < n := by
                  have := T.isLt
                  have hne_v : T.val ≠ n := fun e => hne (Fin.ext e)
                  omega
                have hmem : N ∈ E'' := List.mem_filter.mpr ⟨hN_in_fin, decide_eq_true hT_lt⟩
                have hpos : 0 < K := by
                  cases hE'' : E'' with
                  | nil => rw [hE''] at hmem; cases hmem
                  | cons _ _ => dsimp [K]; rw [hE'']; exact Nat.zero_lt_succ _
                omega
              have htx3_lt_tz2 : tx3 < tz2 := by
                apply Classical.byContradiction
                intro hnot
                have hle : tz2 ≤ tx3 := by omega
                have hz_at : W.stateAt tx3 htx3_le N = np2 := by
                  by_cases hseq : tx3 = tz2
                  · rw [stateAt_congr_idx W htx3_le htz2p_lt hseq]; exact hz2_N
                  · have hm' := htz2p_max tx3 (by dsimp [tz2] at hle; omega) htx3_le
                    simp only [htx3_le, dite_true] at hm'
                    exact Classical.byContradiction (fun hne => by
                      have htr : decide (W.stateAt tx3 htx3_le N ≠ np2) = true := decide_eq_true hne
                      rw [hm'] at htr; cases htr)
                have hTN_eq : W.stateAt tx3 htx3_le T = W.stateAt tx3 htx3_le N :=
                  congrArg (fun d => W.stateAt tx3 htx3_le d) hTN
                rw [hx3_T, hz_at] at hTN_eq
                exact hnp3_2 hTN_eq
              have htz0_lt_tx3 : tz0 < tx3 := by
                apply Classical.byContradiction
                intro hnot
                have hle : tx3 < tz0s := by dsimp [tz0] at hnot; omega
                have hm := htz0s_min tx3 hle
                simp only [htx3_le, dite_true] at hm
                have htr : decide (W.stateAt tx3 htx3_le N ≠ p0) = true := by
                  have hTN_eq : W.stateAt tx3 htx3_le N = np3 := by rw [← hTN]; exact hx3_T
                  rw [hTN_eq]; exact decide_eq_true hnp3_0
                rw [hm] at htr; cases htr
              obtain ⟨a, b, hab, hanp2, hac, hbnp2, hbc, ha_or, hb_or⟩ :=
                fin4_case3_split p0 p1 np2 np3 (z2p N) h10 hnp2_0 hnp3_0 h12.symm h13.symm hnp3_2 hz2p_N
              let A := pegEqVals (cutState n (Nat.le_succ n) z2) a
              let Bset := pegEqVals (cutState n (Nat.le_succ n) z2) b
              have hA_nd : A.Nodup := nodup_pegEqVals _ _
              have hB_nd : Bset.Nodup := nodup_pegEqVals _ _
              have hAB_len : n ≤ (nodupUnion A Bset).length := by
                have hsub_rng : ∀ x ∈ List.range n, x ∈ nodupUnion A Bset := fun x hx => by
                  have hxn := List.mem_range.mp hx
                  have hneN : (⟨x, Nat.lt_succ_of_lt hxn⟩ : Fin (n + 1)) ≠ N := fun e => by
                    have : x = n := congrArg Fin.val e; omega
                  have heq_N := (hanoiAdj_unique_disc hadj_z2 hz2_ne).1 ⟨x, Nat.lt_succ_of_lt hxn⟩ hneN
                  have htop := (hanoiAdj_unique_disc hadj_z2 hz2_ne).2 ⟨x, Nat.lt_succ_of_lt hxn⟩ hxn
                  rw [hz2_N] at htop
                  have hcov := fin4_cover_of_compl hz2p_N.symm hab hanp2 hac hbnp2 hbc (z2p ⟨x, Nat.lt_succ_of_lt hxn⟩)
                  rw [mem_nodupUnion_iff]
                  rcases hcov with h | h | h | h
                  · exact absurd h htop.2
                  · exact absurd h htop.1
                  · left; exact (mem_pegEqVals_iff _ _ x).mpr ⟨hxn, by change z2 ⟨x, _⟩ = a; rw [← heq_N]; exact h⟩
                  · right; exact (mem_pegEqVals_iff _ _ x).mpr ⟨hxn, by change z2 ⟨x, _⟩ = b; rw [← heq_N]; exact h⟩
                have hnd_rng : (List.range n).Nodup := List.nodup_range
                have hs := nodup_length_le_of_subset _ _ hnd_rng hsub_rng
                simpa [List.length_range] using hs
              have hcut_z2p_eq : cutState n (Nat.le_succ n) z2p = cutState n (Nat.le_succ n) z2 := by
                funext i
                exact (hanoiAdj_unique_disc hadj_z2 hz2_ne).1 ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ (fun e => by
                  have : i.val = n := congrArg Fin.val e; have := i.isLt; omega)
              have hpsiA : psi A + 2 ≤ tz2 - tz0 := by
                rcases ha_or with ha_eq | ha_eq
                · -- `a = p0`: reverse & cut `W.subwalk (tz0 + 1) (tz2 - 1)`
                  obtain ⟨q2, q3, hq32, hq20, hq2s, hq30, hq3s, hcovq⟩ := fin4_compl2 p0 (z0s N) hz0s_N.symm
                  have hlen_sub : tz0 + 1 ≤ tz2 - 1 := by omega
                  let W_sub := W.subwalk (tz0 + 1) (tz2 - 1) hlen_sub (by omega)
                  let W_rev := WalkData.symm hanoiAdj_symm W_sub
                  let W_cut := (walkData_cut n (Nat.le_succ n) W_rev).2.1
                  have hcut_z0s : cutState n (Nat.le_succ n) z0s = cutState n (Nat.le_succ n) z0 := by
                    funext i
                    exact ((hanoiAdj_unique_disc hadj_z0 hz0_ne).1 ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ (fun e => by
                      have : i.val = n := congrArg Fin.val e; have := i.isLt; omega)).symm
                  have hcut_end : ∀ i : Fin n, cutState n (Nat.le_succ n) z0s i = q2 ∨
                      cutState n (Nat.le_succ n) z0s i = q3 := fun i => by
                    rw [hcut_z0s]
                    have htop := (hanoiAdj_unique_disc hadj_z0 hz0_ne).2 ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ i.isLt
                    rw [hz0_N] at htop
                    rcases hcovq (cutState n (Nat.le_succ n) z0 i) with h | h | h | h
                    · exact absurd h htop.1
                    · exact absurd h htop.2
                    · exact Or.inl h
                    · exact Or.inr h
                  have hih := hanoi4_walk_ge_psi_strong B n (by omega) p0 q2 q3
                    hq32.symm hq30 hq20 hcut_end W_cut
                  have hz2p_eq : W.stateAt (tz2 - 1) (by omega) = z2p :=
                    stateAt_congr_idx W (by omega) htz2p_le (by omega)
                  have hih' : psi (pegEqVals (cutState n (Nat.le_succ n) z2p) p0) ≤
                      (walkData_cut n (Nat.le_succ n) W_rev).1 := by
                    have heq_psi : psi (pegEqVals (cutState n (Nat.le_succ n) z2p) p0) =
                        psi (pegEqVals (cutState n (Nat.le_succ n) (W.stateAt (tz2 - 1) (by omega))) p0) :=
                      congrArg (fun s => psi (pegEqVals (cutState n (Nat.le_succ n) s) p0)) hz2p_eq.symm
                    rw [heq_psi]
                    exact hih
                  have hcut_len := (walkData_cut_len_eq n (Nat.le_succ n) W_rev).2
                  have hA_eq : ∀ x ∈ A, x ∈ pegEqVals (cutState n (Nat.le_succ n) z2p) p0 := fun x hx => by
                    dsimp [A] at hx; rw [ha_eq] at hx; rwa [hcut_z2p_eq]
                  have hpsi_le := psi_sub hA_nd hA_eq
                  omega
                · -- `a = np3`: reverse & cut `W.subwalk tx3 (tz2 - 1)`
                  have hx3_neN : x3p N ≠ x3 N := by rw [← hTN]; exact hx3_ne
                  have hx3_Nnp3 : x3 N = np3 := by rw [← hTN]; exact hx3_T
                  obtain ⟨q2, q3, hq32, hq2n3, hq2s, hq3n3, hq3s, hcovq⟩ :=
                    fin4_compl2 np3 (x3p N) (by rw [← hx3_Nnp3]; exact hx3_neN.symm)
                  have hlen_sub : tx3 ≤ tz2 - 1 := by omega
                  let W_sub := W.subwalk tx3 (tz2 - 1) hlen_sub (by omega)
                  let W_rev := WalkData.symm hanoiAdj_symm W_sub
                  let W_cut := (walkData_cut n (Nat.le_succ n) W_rev).2.1
                  have hcut_end : ∀ i : Fin n, cutState n (Nat.le_succ n) x3 i = q2 ∨
                      cutState n (Nat.le_succ n) x3 i = q3 := fun i => by
                    have heq_N := (hanoiAdj_unique_disc hadj_x3 hx3_ne).1 ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ (fun e => by
                      have : i.val = T.val := congrArg Fin.val e
                      rw [hTN] at this; dsimp only [N] at this; have := i.isLt; omega)
                    have htop := (hanoiAdj_unique_disc hadj_x3 hx3_ne).2 ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩
                      (by rw [hTN]; exact i.isLt)
                    change x3p ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ ≠ x3p T ∧ x3p ⟨i.val, _⟩ ≠ x3 T at htop
                    rw [hTN, hx3_Nnp3] at htop
                    change x3 ⟨i.val, _⟩ = q2 ∨ x3 ⟨i.val, _⟩ = q3
                    rw [← heq_N]
                    rcases hcovq (x3p ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩) with h | h | h | h
                    · exact absurd h htop.2
                    · exact absurd h htop.1
                    · exact Or.inl h
                    · exact Or.inr h
                  have hih := hanoi4_walk_ge_psi_strong B n (by omega) np3 q2 q3
                    hq32.symm hq3n3 hq2n3 hcut_end W_cut
                  have hz2p_eq : W.stateAt (tz2 - 1) (by omega) = z2p :=
                    stateAt_congr_idx W (by omega) htz2p_le (by omega)
                  have hih' : psi (pegEqVals (cutState n (Nat.le_succ n) z2p) np3) ≤
                      (walkData_cut n (Nat.le_succ n) W_rev).1 := by
                    have heq_psi : psi (pegEqVals (cutState n (Nat.le_succ n) z2p) np3) =
                        psi (pegEqVals (cutState n (Nat.le_succ n) (W.stateAt (tz2 - 1) (by omega))) np3) :=
                      congrArg (fun s => psi (pegEqVals (cutState n (Nat.le_succ n) s) np3)) hz2p_eq.symm
                    rw [heq_psi]
                    exact hih
                  have hcut_len := (walkData_cut_len_eq n (Nat.le_succ n) W_rev).2
                  have hA_eq : ∀ x ∈ A, x ∈ pegEqVals (cutState n (Nat.le_succ n) z2p) np3 := fun x hx => by
                    dsimp [A] at hx; rw [ha_eq] at hx; rwa [hcut_z2p_eq]
                  have hpsi_le := psi_sub hA_nd hA_eq
                  omega
              have hpsiB : psi Bset ≤ k - tz2 := by
                have hb_n2 : b ≠ np2 := hbnp2
                have hb_n3 : b ≠ np3 := by
                  rcases hb_or with hb_eq | hb_eq <;> rw [hb_eq]
                  · exact hnp3_0.symm
                  · exact h13
                let W_drop := W.drop tz2 htz2p_lt
                let W_cut := (walkData_cut n (Nat.le_succ n) W_drop).2.1
                have hcut_v : ∀ i : Fin n, cutState n (Nat.le_succ n) v i = np2 ∨
                    cutState n (Nat.le_succ n) v i = np3 := fun i => hv' ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩
                have hih := hanoi4_walk_ge_psi_strong B n (by omega) b np2 np3
                  hnp3_2 hb_n3.symm hb_n2.symm hcut_v W_cut
                have hih' : psi Bset ≤ (walkData_cut n (Nat.le_succ n) W_drop).1 := hih
                have hcut_len := (walkData_cut_len_eq n (Nat.le_succ n) W_drop).2
                omega
              have hTn : T.val = n := congrArg Fin.val hTN
              exact bousch_case34a_combine h38 (by simpa [s, hK0, hTn] using case3_s_sub_le n)
                (psi_range_SS_le n) hAB_len (psi_cap_ge A Bset hA_nd hB_nd) (by
                  dsimp only [tz2] at hpsiA hpsiB htz0_lt_tz2
                  have htz2_k : tz2p + 1 ≤ k := htz2p_lt
                  omega)
            · -- Case 4 (`1 ≤ K`): hence `T.val < n` and `N ∈ E''`
              have h1_le_K : 1 ≤ K := by omega
              have hT_lt_n : T.val < n := by
                have hTn : T.val ≠ n := by
                  intro e
                  have hE''_nil : E'' = [] := by
                    cases hL : E'' with
                    | nil => rfl
                    | cons x _ =>
                        have hmem_x : x ∈ E'' := by rw [hL]; exact List.mem_cons_self
                        have hx := List.mem_filter.mp hmem_x
                        have hxt := of_decide_eq_true hx.2
                        have := x.isLt; omega
                  have : K = 0 := by dsimp [K]; rw [hE''_nil]; rfl
                  omega
                have := T.isLt; omega
              have hTn_le : T.val ≤ n + 1 := Nat.le_of_lt T.isLt
              have hN_in_E'' : N ∈ E'' := List.mem_filter.mpr ⟨hN_in_fin, decide_eq_true hT_lt_n⟩
              have hTN_ne : T ≠ N := fun e => by rw [e] at hT_lt_n; exact Nat.lt_irrefl n hT_lt_n
              have hz2p_not_np3 : z2p N ≠ np3 := hno_vis_hi N hN_in_E'' tz2p (by omega)
              have hz0s_not_np3 : z0s N ≠ np3 := hno_vis_hi N hN_in_E'' (tz0 + 1) htz0_le
              have htz2_ne_tx3 : tz2 ≠ tx3 := by
                intro e
                have heq_p := stateAt_congr_idx W (by omega : tz2p ≤ k) (by omega : tx3 - 1 ≤ k) (by dsimp [tz2] at e; omega)
                have heq_c := stateAt_congr_idx W htz2p_lt htx3_le e
                have hsame := (hanoiAdj_unique_disc hadj_z2 hz2_ne).1 T hTN_ne
                change z2p T = z2 T at hsame
                change z2p = x3p at heq_p
                change z2 = x3 at heq_c
                rw [heq_p, heq_c] at hsame
                exact hx3_ne hsame
              by_cases hord : tz2 < tx3
              · -- Case 4a: `tz2 < tx3`
                obtain ⟨a, b, hab, hanp3, had, hbnp3, hbd, ha_or, hb_or⟩ :=
                  fin4_case4a_split p0 p1 np2 np3 (z2p N) (x3p T) h10 hnp2_0 hnp3_0
                    h12.symm h13.symm hnp3_2 hz2p_N hz2p_not_np3 hx3p_T
                let A := pegEqVals (cutState T.val hTn_le x3) a
                let Bset := pegEqVals (cutState T.val hTn_le x3) b
                have hA_nd : A.Nodup := nodup_pegEqVals _ _
                have hB_nd : Bset.Nodup := nodup_pegEqVals _ _
                have hAB_len : T.val ≤ (nodupUnion A Bset).length := by
                  have hsub_rng : ∀ x ∈ List.range T.val, x ∈ nodupUnion A Bset := fun x hx => by
                    have hxT := List.mem_range.mp hx
                    have hneT : (⟨x, Nat.lt_of_lt_of_le hxT hTn_le⟩ : Fin (n + 1)) ≠ T := fun e => by
                      have : x = T.val := congrArg Fin.val e; omega
                    have heq_T := (hanoiAdj_unique_disc hadj_x3 hx3_ne).1 ⟨x, Nat.lt_of_lt_of_le hxT hTn_le⟩ hneT
                    have htop := (hanoiAdj_unique_disc hadj_x3 hx3_ne).2 ⟨x, Nat.lt_of_lt_of_le hxT hTn_le⟩ hxT
                    change x3p ⟨x, _⟩ ≠ x3p T ∧ x3p ⟨x, _⟩ ≠ x3 T at htop
                    have hx3_T' : x3 T = np3 := hx3_T
                    rw [hx3_T'] at htop
                    have hcov := fin4_cover_of_compl hx3p_T.symm hab hanp3 had hbnp3 hbd
                      (x3p ⟨x, Nat.lt_of_lt_of_le hxT hTn_le⟩)
                    rw [mem_nodupUnion_iff]
                    rcases hcov with h | h | h | h
                    · exact absurd h htop.2
                    · exact absurd h htop.1
                    · left; exact (mem_pegEqVals_iff _ _ x).mpr ⟨hxT, by change x3 ⟨x, _⟩ = a; rw [← heq_T]; exact h⟩
                    · right; exact (mem_pegEqVals_iff _ _ x).mpr ⟨hxT, by change x3 ⟨x, _⟩ = b; rw [← heq_T]; exact h⟩
                  have hnd_rng : (List.range T.val).Nodup := List.nodup_range
                  have hs := nodup_length_le_of_subset _ _ hnd_rng hsub_rng
                  simpa [List.length_range] using hs
                have hcut_x3p_eq : cutState T.val hTn_le x3p = cutState T.val hTn_le x3 := by
                  funext i
                  exact (hanoiAdj_unique_disc hadj_x3 hx3_ne).1 ⟨i.val, Nat.lt_of_lt_of_le i.isLt hTn_le⟩ (fun e => by
                    have : i.val = T.val := congrArg Fin.val e; have := i.isLt; omega)
                have hpsiA : psi A + 1 ≤ tx3 - tz2 := by
                  obtain ⟨q2, q3, hq32, hq2n2, hq2c, hq3n2, hq3c, hcovq⟩ :=
                    fin4_compl2 np2 (z2p N) hz2p_N.symm
                  have ha_n2 : a ≠ q2 := by
                    rcases ha_or with ha_eq | ha_eq <;> rw [ha_eq]
                    · exact hq2n2.symm
                    · exact hq2c.symm
                  have ha_n3 : a ≠ q3 := by
                    rcases ha_or with ha_eq | ha_eq <;> rw [ha_eq]
                    · exact hq3n2.symm
                    · exact hq3c.symm
                  let W_sub := W.subwalk tz2 (tx3 - 1) (by omega) (by omega)
                  let W_rev := WalkData.symm hanoiAdj_symm W_sub
                  let W_cut := (walkData_cut T.val hTn_le W_rev).2.1
                  have hcut_end : ∀ i : Fin T.val, cutState T.val hTn_le z2 i = q2 ∨
                      cutState T.val hTn_le z2 i = q3 := fun i => by
                    have hi_ltN : i.val < N.val := Nat.lt_trans i.isLt hT_lt_n
                    have hi_neN : (⟨i.val, Nat.lt_of_lt_of_le i.isLt hTn_le⟩ : Fin (n + 1)) ≠ N := fun e => by
                      have : i.val = n := congrArg Fin.val e; change i.val < n at hi_ltN; omega
                    have heq_N := (hanoiAdj_unique_disc hadj_z2 hz2_ne).1 ⟨i.val, Nat.lt_of_lt_of_le i.isLt hTn_le⟩ hi_neN
                    have htop := (hanoiAdj_unique_disc hadj_z2 hz2_ne).2 ⟨i.val, Nat.lt_of_lt_of_le i.isLt hTn_le⟩ hi_ltN
                    rw [hz2_N] at htop
                    change z2 ⟨i.val, _⟩ = q2 ∨ z2 ⟨i.val, _⟩ = q3
                    rw [← heq_N]
                    rcases hcovq (z2p ⟨i.val, _⟩) with h | h | h | h
                    · exact absurd h htop.2
                    · exact absurd h htop.1
                    · exact Or.inl h
                    · exact Or.inr h
                  have hih := hanoi4_walk_ge_psi_strong B T.val (by have := T.isLt; omega) a q2 q3
                    hq32.symm ha_n3.symm ha_n2.symm hcut_end W_cut
                  have hx3p_eq : W.stateAt (tx3 - 1) (by omega) = x3p :=
                    stateAt_congr_idx W (by omega) (by omega) rfl
                  have hih' : psi (pegEqVals (cutState T.val hTn_le x3p) a) ≤
                      (walkData_cut T.val hTn_le W_rev).1 := by
                    have heq_psi : psi (pegEqVals (cutState T.val hTn_le x3p) a) =
                        psi (pegEqVals (cutState T.val hTn_le (W.stateAt (tx3 - 1) (by omega))) a) :=
                      congrArg (fun s => psi (pegEqVals (cutState T.val hTn_le s) a)) hx3p_eq.symm
                    rw [heq_psi]
                    exact hih
                  have hcut_len := (walkData_cut_len_eq T.val hTn_le W_rev).2
                  have hA_eq : ∀ x ∈ A, x ∈ pegEqVals (cutState T.val hTn_le x3p) a := fun x hx => by
                    dsimp [A] at hx; rwa [hcut_x3p_eq]
                  have hpsi_le := psi_sub hA_nd hA_eq
                  omega
                have hpsiB : psi Bset ≤ k - tx3 := by
                  have hb_n2 : b ≠ np2 := by
                    rcases hb_or with hb_eq | hb_eq <;> rw [hb_eq]
                    · exact hnp2_0.symm
                    · exact h12
                  have hb_n3 : b ≠ np3 := hbnp3
                  let W_drop := W.drop tx3 htx3_le
                  let W_cut := (walkData_cut T.val hTn_le W_drop).2.1
                  have hcut_v : ∀ i : Fin T.val, cutState T.val hTn_le v i = np2 ∨
                      cutState T.val hTn_le v i = np3 := fun i =>
                    hv' ⟨i.val, Nat.lt_of_lt_of_le i.isLt hTn_le⟩
                  have hih := hanoi4_walk_ge_psi_strong B T.val (by have := T.isLt; omega) b np2 np3
                    hnp3_2 hb_n3.symm hb_n2.symm hcut_v W_cut
                  have hih' : psi Bset ≤ (walkData_cut T.val hTn_le W_drop).1 := hih
                  have hcut_len := (walkData_cut_len_eq T.val hTn_le W_drop).2
                  omega
                exact bousch_case34a_combine h38 (case4a_s_sub_le T.val K hTK')
                  (psi_range_SS_le T.val) hAB_len (psi_cap_ge A Bset hA_nd hB_nd) (by
                    have htx3_k : tx3 ≤ k := htx3_le
                    omega)
              · -- Case 4b: `tx3 < tz2`
                have htx3_lt_tz2 : tx3 < tz2 := by omega
                obtain ⟨b, hb_2, hb_c, hb_3, hcov_b⟩ :=
                  fin4_fourth_peg np2 (z2p N) np3 hz2p_N.symm hnp3_2.symm hz2p_not_np3
                let A := pegEqVals (cutState T.val hTn_le z2) np3
                let Bset := pegEqVals (cutState n (Nat.le_succ n) z2) b
                have hA_nd : A.Nodup := nodup_pegEqVals _ _
                have hB_nd : Bset.Nodup := nodup_pegEqVals _ _
                let S_mid := E''.erase N
                have hSmid_nd : S_mid.Nodup := nodup_erase_of_nodup hE''_nd
                have hSmid_len : S_mid.length = K - 1 := by
                  have := erase_length_of_mem hN_in_E''; dsimp [S_mid, K]; omega
                have hSmid_bounds : ∀ d ∈ S_mid, T.val < d.val ∧ d.val < n := fun d hd => by
                  have hd_in := List.mem_of_mem_erase hd
                  have hd_neN : d ≠ N := fun e => not_mem_erase_self_of_nodup hE''_nd (e ▸ hd)
                  have hTd := of_decide_eq_true (List.mem_filter.mp hd_in).2
                  have hd_ltN : d.val < n := by
                    have := d.isLt
                    have hne_v : d.val ≠ n := fun e => hd_neN (Fin.ext e)
                    omega
                  exact ⟨hTd, hd_ltN⟩
                have hAB_len : T.val + (K - 1) ≤ (nodupUnion A Bset).length := by
                  let L := List.range T.val ++ S_mid.map Fin.val
                  have hL_nd : L.Nodup := by
                    refine List.nodup_append.mpr ⟨List.nodup_range, nodup_map_fin_val S_mid hSmid_nd, ?_⟩
                    intro x hx y hy hxy
                    subst hxy
                    obtain ⟨d, hd, rfl⟩ := List.mem_map.mp hy
                    have hx_lt := List.mem_range.mp hx
                    have hdb := (hSmid_bounds d hd).1
                    omega
                  have hL_sub : ∀ x ∈ L, x ∈ nodupUnion A Bset := fun x hx => by
                    rw [mem_nodupUnion_iff]
                    cases List.mem_append.mp hx with
                    | inl hxT =>
                        have hltT := List.mem_range.mp hxT
                        have hltN : x < n := Nat.lt_trans hltT hT_lt_n
                        have hneN : (⟨x, Nat.lt_succ_of_lt hltN⟩ : Fin (n + 1)) ≠ N := fun e => by
                          have : x = n := congrArg Fin.val e; omega
                        have heq_N := (hanoiAdj_unique_disc hadj_z2 hz2_ne).1 ⟨x, Nat.lt_succ_of_lt hltN⟩ hneN
                        have htop := (hanoiAdj_unique_disc hadj_z2 hz2_ne).2 ⟨x, Nat.lt_succ_of_lt hltN⟩ hltN
                        rw [hz2_N] at htop
                        rcases hcov_b (z2p ⟨x, Nat.lt_succ_of_lt hltN⟩) with h | h | h | h
                        · exact absurd h htop.2
                        · exact absurd h htop.1
                        · left; exact (mem_pegEqVals_iff _ _ x).mpr ⟨hltT, by change z2 ⟨x, _⟩ = np3; rw [← heq_N]; exact h⟩
                        · right; exact (mem_pegEqVals_iff _ _ x).mpr ⟨hltN, by change z2 ⟨x, _⟩ = b; rw [← heq_N]; exact h⟩
                    | inr hx_hi =>
                        obtain ⟨d, hd, rfl⟩ := List.mem_map.mp hx_hi
                        have hd_in := List.mem_of_mem_erase hd
                        have ⟨_, hdn⟩ := hSmid_bounds d hd
                        have hd_neN : d ≠ N := fun e => not_mem_erase_self_of_nodup hE''_nd (e ▸ hd)
                        have heq_N := (hanoiAdj_unique_disc hadj_z2 hz2_ne).1 d hd_neN
                        have htop := (hanoiAdj_unique_disc hadj_z2 hz2_ne).2 d hdn
                        rw [hz2_N] at htop
                        have hd_n3 : z2p d ≠ np3 := hno_vis_hi d hd_in tz2p (by omega)
                        right
                        refine (mem_pegEqVals_iff _ _ d.val).mpr ⟨hdn, ?_⟩
                        change z2 d = b
                        rw [← heq_N]
                        rcases hcov_b (z2p d) with h | h | h | h
                        · exact absurd h htop.2
                        · exact absurd h htop.1
                        · exact absurd h hd_n3
                        · exact h
                  have hs := nodup_length_le_of_subset _ _ hL_nd hL_sub
                  simpa [L, List.length_append, List.length_range, List.length_map, hSmid_len] using hs
                have hpH : psi E + psi (List.range T.val) ≤ psi E_leT + psi (List.range (T.val + K + 1)) := by
                  let E_geT := T.val :: E''.map Fin.val
                  have hEgeT_nd : E_geT.Nodup := by
                    refine List.nodup_cons.mpr ⟨fun hmem => ?_, nodup_map_fin_val E'' hE''_nd⟩
                    obtain ⟨d, hd, hdT⟩ := List.mem_map.mp hmem
                    have hTd := of_decide_eq_true (List.mem_filter.mp hd).2
                    omega
                  have hEgeT_len : E_geT.length = K + 1 := by simp [E_geT, K]
                  have hEleT_lt : ∀ i ∈ E_leT, i < T.val := fun i hi =>
                    of_decide_eq_true (List.mem_filter.mp hi).2
                  have hadd := psi_add (K + 1) hE_leT_nd hEgeT_nd hEleT_lt
                    (by simpa using hTK') (by omega)
                  have hadd' : psi (nodupUnion E_leT E_geT) + psi (List.range T.val) ≤
                      psi E_leT + psi (List.range (T.val + K + 1)) := by
                    simpa [Nat.add_assoc] using hadd
                  have hE_sub : ∀ x ∈ E, x ∈ nodupUnion E_leT E_geT := fun x hx => by
                    rw [mem_nodupUnion_iff]
                    by_cases hltT : x < T.val
                    · left; exact List.mem_filter.mpr ⟨hx, decide_eq_true hltT⟩
                    · right
                      by_cases heqT : x = T.val
                      · subst heqT; exact List.mem_cons_self
                      · have hx_hi : T.val < x := by omega
                        obtain ⟨hx_lt, hux⟩ := (mem_pegEqVals_iff u p0 x).mp hx
                        refine List.mem_cons_of_mem _ (List.mem_map.mpr ⟨⟨x, hx_lt⟩, ?_, rfl⟩)
                        exact List.mem_filter.mpr ⟨List.mem_filter.mpr ⟨List.mem_finRange _, decide_eq_true hux⟩,
                          decide_eq_true hx_hi⟩
                  have hsub_psi := psi_sub hE_nd hE_sub
                  omega
                -- Combined lower bound on `W_tz2 := W.take tz2 htz2p_lt`
                let W_tz2 := W.take tz2 htz2p_lt
                have hwalk_tz2 : psi E_leT + psi A + 2 ^ (K - 1) + 1 ≤ tz2 := by
                  let W_0 := W_tz2.subwalk 0 tx0 (Nat.zero_le _) (by omega)
                  have hpsi_EleT : psi E_leT ≤
                      ((List.finRange T.val).map (fun i =>
                        countDiscMoves W_0 ⟨i.val, Nat.lt_of_lt_of_le i.isLt hTn_le⟩)).sum := by
                    obtain ⟨q2, q3, hq32, hq20, hq2s, hq30, hq3s, hcovq⟩ := fin4_compl2 p0 (x0s T) hx0s_T.symm
                    let W_cut := (walkData_cut T.val hTn_le W_0).2.1
                    have hcut_end : ∀ i : Fin T.val, cutState T.val hTn_le (W_tz2.stateAt tx0 (by omega)) i = q2 ∨
                        cutState T.val hTn_le (W_tz2.stateAt tx0 (by omega)) i = q3 := fun i => by
                      rw [W.take_stateAt]
                      have htop := (hanoiAdj_unique_disc hadj_x0 hx0_ne).2 ⟨i.val, Nat.lt_of_lt_of_le i.isLt hTn_le⟩ i.isLt
                      rw [hx0_T] at htop
                      rcases hcovq (cutState T.val hTn_le x0 i) with h | h | h | h
                      · exact absurd h htop.1
                      · exact absurd h htop.2
                      · exact Or.inl h
                      · exact Or.inr h
                    have hih := hanoi4_walk_ge_psi_strong B T.val (by have := T.isLt; omega) p0 q2 q3
                      hq32.symm hq30 hq20 hcut_end W_cut
                    have hlen_c := (walkData_cut_len_eq T.val hTn_le W_0).1
                    have hsub_0 : ∀ x ∈ E_leT, x ∈ pegEqVals (cutState T.val hTn_le (W_tz2.stateAt 0 (Nat.zero_le _))) p0 :=
                      fun x hx => by
                        rw [W.take_stateAt, W.stateAt_zero]
                        have hm := List.mem_filter.mp hx
                        exact (pegEqVals_cutState_iff hTn_le u p0 x).mpr ⟨hm.1, of_decide_eq_true hm.2⟩
                    have hpsi_sub := psi_sub hE_leT_nd hsub_0
                    omega
                  let W_mid := W_tz2.subwalk tx3 (tz2 - 1) (by omega) (by omega)
                  have hpsi_A : psi A ≤
                      ((List.finRange T.val).map (fun i =>
                        countDiscMoves W_mid ⟨i.val, Nat.lt_of_lt_of_le i.isLt hTn_le⟩)).sum := by
                    obtain ⟨q2, q3, hq32, hq2n3, hq2s, hq3n3, hq3s, hcovq⟩ :=
                      fin4_compl2 np3 (x3p T) hx3p_T.symm
                    let W_rev := WalkData.symm hanoiAdj_symm W_mid
                    let W_cut := (walkData_cut T.val hTn_le W_rev).2.1
                    have hcut_end : ∀ i : Fin T.val, cutState T.val hTn_le (W_tz2.stateAt tx3 (by omega)) i = q2 ∨
                        cutState T.val hTn_le (W_tz2.stateAt tx3 (by omega)) i = q3 := fun i => by
                      have hx3_st : W_tz2.stateAt tx3 (by omega) = x3 :=
                        (W.take_stateAt tz2 htz2p_lt tx3 (by omega)).trans (stateAt_congr_idx W (by omega) htx3_le rfl)
                      have hi_neT : (⟨i.val, Nat.lt_of_lt_of_le i.isLt hTn_le⟩ : Fin (n + 1)) ≠ T := fun e => by
                        have : i.val = T.val := congrArg Fin.val e; have := i.isLt; omega
                      have heq_T := (hanoiAdj_unique_disc hadj_x3 hx3_ne).1 ⟨i.val, Nat.lt_of_lt_of_le i.isLt hTn_le⟩ hi_neT
                      have htop := (hanoiAdj_unique_disc hadj_x3 hx3_ne).2 ⟨i.val, Nat.lt_of_lt_of_le i.isLt hTn_le⟩ i.isLt
                      change x3p ⟨i.val, _⟩ ≠ x3p T ∧ x3p ⟨i.val, _⟩ ≠ x3 T at htop
                      have hx3_T' : x3 T = np3 := hx3_T
                      rw [hx3_T'] at htop
                      dsimp only [cutState]
                      rw [hx3_st]
                      change x3 ⟨i.val, _⟩ = q2 ∨ x3 ⟨i.val, _⟩ = q3
                      rw [← heq_T]
                      rcases hcovq (x3p ⟨i.val, Nat.lt_of_lt_of_le i.isLt hTn_le⟩) with h | h | h | h
                      · exact absurd h htop.2
                      · exact absurd h htop.1
                      · exact Or.inl h
                      · exact Or.inr h
                    have hih := hanoi4_walk_ge_psi_strong B T.val (by have := T.isLt; omega) np3 q2 q3
                      hq32.symm hq3n3 hq2n3 hcut_end W_cut
                    have hlen_c := (walkData_cut_len_eq T.val hTn_le W_rev).1
                    have hcnt_rev : ∀ d, countDiscMoves W_rev d = countDiscMoves W_mid d :=
                      fun d => countDiscMoves_symm W_mid d
                    have hcut_z2p_T : cutState T.val hTn_le (W_tz2.stateAt (tz2 - 1) (by omega)) = cutState T.val hTn_le z2 := by
                      funext i
                      rw [W.take_stateAt]
                      have heq_p := stateAt_congr_idx W (by omega : tz2 - 1 ≤ k) (by omega : tz2p ≤ k) (by omega)
                      rw [heq_p]
                      have hi_ltN : i.val < n := Nat.lt_trans i.isLt hT_lt_n
                      exact (hanoiAdj_unique_disc hadj_z2 hz2_ne).1 ⟨i.val, Nat.lt_of_lt_of_le i.isLt hTn_le⟩ (fun e => by
                        have : i.val = n := congrArg Fin.val e; omega)
                    have hA_eq : ∀ x ∈ A, x ∈ pegEqVals (cutState T.val hTn_le (W_tz2.stateAt (tz2 - 1) (by omega))) np3 :=
                      fun x hx => by dsimp [A] at hx; rwa [hcut_z2p_T]
                    have hpsi_sub := psi_sub hA_nd hA_eq
                    have hih' : psi (pegEqVals (cutState T.val hTn_le (W_tz2.stateAt (tz2 - 1) (by omega))) np3) ≤
                        (walkData_cut T.val hTn_le W_rev).1 := hih
                    have hsum_rev : ((List.finRange T.val).map (fun i => countDiscMoves W_rev ⟨i.val, Nat.lt_of_lt_of_le i.isLt hTn_le⟩)).sum =
                        ((List.finRange T.val).map (fun i => countDiscMoves W_mid ⟨i.val, Nat.lt_of_lt_of_le i.isLt hTn_le⟩)).sum :=
                      congrArg List.sum (List.map_congr_left (fun i _ => hcnt_rev _))
                    omega
                  let S_lo : List (Fin (n + 1)) := (List.finRange T.val).map (fun i => ⟨i.val, Nat.lt_of_lt_of_le i.isLt hTn_le⟩)
                  have hSlo_nd : S_lo.Nodup := nodup_map_castLE T.val (n + 1) hTn_le (List.finRange T.val) (List.nodup_finRange T.val)
                  have hdisj_lt : ∀ d : Fin (n + 1),
                      countDiscMoves W_0 d + countDiscMoves W_mid d ≤ countDiscMoves W_tz2 d :=
                    fun d => countDiscMoves_subwalk_disjoint_add W_tz2 0 tx0 tx3 (tz2 - 1)
                      (Nat.zero_le _) (by omega) (by omega) (by omega) d
                  have hsum_lo : psi E_leT + psi A ≤ (S_lo.map (countDiscMoves W_tz2)).sum := by
                    have h1 := sum_map_add (List.finRange T.val)
                      (fun i => countDiscMoves W_0 ⟨i.val, Nat.lt_of_lt_of_le i.isLt hTn_le⟩)
                      (fun i => countDiscMoves W_mid ⟨i.val, Nat.lt_of_lt_of_le i.isLt hTn_le⟩)
                    have h2 := sum_map_le_of_le (List.finRange T.val)
                      (fun i => countDiscMoves W_0 ⟨i.val, _⟩ + countDiscMoves W_mid ⟨i.val, _⟩)
                      (fun i => countDiscMoves W_tz2 ⟨i.val, Nat.lt_of_lt_of_le i.isLt hTn_le⟩)
                      (fun i _ => hdisj_lt ⟨i.val, _⟩)
                    have h3 : (S_lo.map (countDiscMoves W_tz2)).sum =
                        ((List.finRange T.val).map (fun i => countDiscMoves W_tz2 ⟨i.val, Nat.lt_of_lt_of_le i.isLt hTn_le⟩)).sum := by
                      dsimp only [S_lo]; rw [List.map_map]; rfl
                    omega
                  have hT_ge1 : 1 ≤ countDiscMoves W_tz2 T := by
                    have h_pos := countDiscMoves_pos_of_ne (W_tz2.take tx3 (by omega)) T (by
                      rw [huT, W.take_stateAt, hx3_T]; exact hnp3_0.symm)
                    have h_sp := countDiscMoves_splitAt W_tz2 tx3 (by omega) T
                    omega
                  have hN_ge1 : 1 ≤ countDiscMoves W_tz2 N := by
                    have h_step := stepMoves_stateAt_eq W_tz2 tz2p (by dsimp [tz2]; omega) N
                    have hw1 : W_tz2.stateAt tz2p (by omega) N = z2p N := by rw [W.take_stateAt]
                    have hw2 : W_tz2.stateAt (tz2p + 1) (by dsimp [tz2]; omega) N = z2 N :=
                      congrArg (fun s => s N) ((W.take_stateAt tz2 htz2p_lt (tz2p + 1) (by omega)).trans
                        (stateAt_congr_idx W (by omega) htz2p_lt rfl))
                    have hs1 : stepMoves (W_tz2.stateAt tz2p (by omega)) (W_tz2.stateAt (tz2p + 1) (by dsimp [tz2]; omega)) N = 1 := by
                      dsimp only [stepMoves]; rw [hw1, hw2]; simp only [hz2_ne, ite_false]
                    omega
                  obtain ⟨np1, hnp1_0, hnp1_z0s, hnp1_3, hcov_np1⟩ :=
                    fin4_fourth_peg p0 (z0s N) np3 hz0s_N.symm hnp3_0.symm hz0s_not_np3
                  let W_0tz0 := W_tz2.subwalk 0 tz0 (Nat.zero_le _) (by omega)
                  have huv_Smid : ∀ d ∈ S_mid, W_tz2.stateAt 0 (Nat.zero_le _) d = p0 ∧
                      W_tz2.stateAt tz0 (by omega) d = np1 := fun d hd => by
                    have hd_in := List.mem_of_mem_erase hd
                    have hd_ltN := (hSmid_bounds d hd).2
                    have hd_neN : d ≠ N := fun e => not_mem_erase_self_of_nodup hE''_nd (e ▸ hd)
                    have hud : u d = p0 := of_decide_eq_true (List.mem_filter.mp (List.mem_filter.mp hd_in).1).2
                    have htop := (hanoiAdj_unique_disc hadj_z0 hz0_ne).2 d hd_ltN
                    rw [hz0_N] at htop
                    have hdn3 : z0 d ≠ np3 := hno_vis_hi d hd_in tz0 (by omega)
                    refine ⟨by rw [W.take_stateAt, W.stateAt_zero]; exact hud, ?_⟩
                    rw [W.take_stateAt]
                    rcases hcov_np1 (z0 d) with h | h | h | h
                    · exact absurd h htop.1
                    · exact absurd h htop.2
                    · exact absurd h hdn3
                    · exact h
                  have hlow_mid := walkData_subset_avoid_peg_lower (K - 1) S_mid hSmid_nd hSmid_len
                    p0 np1 np3 hnp1_0.symm hnp3_0.symm hnp1_3 W_0tz0 huv_Smid (fun t ht d hd => by
                      rw [W_tz2.subwalk_stateAt, W.take_stateAt]
                      exact hno_vis_hi d (List.mem_of_mem_erase hd) (0 + t) (by omega))
                  have hmid_le_tz2 : (S_mid.map (countDiscMoves W_tz2)).sum ≥ 2 ^ (K - 1) - 1 := by
                    have hm := sum_map_le_of_le S_mid (countDiscMoves W_0tz0) (countDiscMoves W_tz2) (fun d _ => by
                      have h1 : countDiscMoves W_0tz0 d ≤ countDiscMoves (W_tz2.drop 0 (Nat.zero_le _)) d :=
                        countDiscMoves_subwalk_le_drop W_tz2 0 tz0 (Nat.zero_le _) (by omega) d
                      have h2 := countDiscMoves_splitAt W_tz2 0 (Nat.zero_le _) d
                      omega)
                    omega
                  let S_all := S_lo ++ [T, N] ++ S_mid
                  have hSall_nd : S_all.Nodup := by
                    have hTN_nd : ([T, N] : List (Fin (n + 1))).Nodup := by simp [hTN_ne]
                    have h12_nd : (S_lo ++ [T, N]).Nodup := by
                      refine List.nodup_append.mpr ⟨hSlo_nd, hTN_nd, fun a ha c hc hac => ?_⟩
                      subst hac
                      obtain ⟨i, _, rfl⟩ := List.mem_map.mp ha
                      have hi := i.isLt
                      simp only [List.mem_cons, List.not_mem_nil, or_false] at hc
                      rcases hc with he | he
                      · have : i.val = T.val := congrArg Fin.val he; omega
                      · have : i.val = N.val := congrArg Fin.val he; dsimp only [N] at this; omega
                    refine List.nodup_append.mpr ⟨h12_nd, hSmid_nd, fun a ha c hc hac => ?_⟩
                    subst hac
                    have hcb := hSmid_bounds a hc
                    rcases List.mem_append.mp ha with ha1 | ha2
                    · obtain ⟨i, _, rfl⟩ := List.mem_map.mp ha1; have := i.isLt; change T.val < i.val ∧ i.val < n at hcb; omega
                    · simp only [List.mem_cons, List.not_mem_nil, or_false] at ha2
                      rcases ha2 with he | he
                      · rw [he] at hcb; omega
                      · rw [he] at hcb; dsimp only [N] at hcb; omega
                  have hsum_all := sum_map_subset_fin_le (countDiscMoves W_tz2) S_all (List.finRange (n + 1))
                    hSall_nd (fun _ _ => List.mem_finRange _)
                  rw [countDiscMoves_sum_eq_len W_tz2] at hsum_all
                  dsimp only [S_all] at hsum_all
                  rw [List.map_append, List.map_append, List.sum_append, List.sum_append] at hsum_all
                  simp only [List.map_cons, List.sum_cons, List.map_nil, List.sum_nil, Nat.add_zero] at hsum_all
                  have hpow_pos : 1 ≤ 2 ^ (K - 1) := Nat.pow_pos (by omega)
                  omega
                have hpsiB : psi Bset ≤ k - tz2 := by
                  have hb_n2 : b ≠ np2 := hb_2
                  have hb_n3 : b ≠ np3 := hb_3
                  let W_drop := W.drop tz2 htz2p_lt
                  let W_cut := (walkData_cut n (Nat.le_succ n) W_drop).2.1
                  have hcut_v : ∀ i : Fin n, cutState n (Nat.le_succ n) v i = np2 ∨
                      cutState n (Nat.le_succ n) v i = np3 := fun i => hv' ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩
                  have hih := hanoi4_walk_ge_psi_strong B n (by omega) b np2 np3
                    hnp3_2 hb_n3.symm hb_n2.symm hcut_v W_cut
                  have hih' : psi Bset ≤ (walkData_cut n (Nat.le_succ n) W_drop).1 := hih
                  have hcut_len := (walkData_cut_len_eq n (Nat.le_succ n) W_drop).2
                  omega
                exact bousch_case4b_combine h1_le_K hpH hAB_len (psi_cap_ge A Bset hA_nd hB_nd)
                  (psi_range_leD T.val (K + 1)) (by
                    have htz2_k : tz2 ≤ k := htz2p_lt
                    omega)
      · -- Case 0: `u N ≠ p0`
        let W_cut := (walkData_cut n (Nat.le_succ n) W).2.1
        have hcut_v : ∀ i : Fin n, cutState n (Nat.le_succ n) v i = p2 ∨
            cutState n (Nat.le_succ n) v i = p3 := fun i =>
          hv ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩
        have hih := hanoi4_walk_ge_psi_strong B n (by omega) p0 p2 p3 h32 h30 h20 hcut_v W_cut
        have hlen := (walkData_cut_len_eq n (Nat.le_succ n) W).2
        have hsub : ∀ x ∈ pegEqVals u p0, x ∈ pegEqVals (cutState n (Nat.le_succ n) u) p0 := fun x hx => by
          obtain ⟨hx_lt, hux⟩ := (mem_pegEqVals_iff u p0 x).mp hx
          have hxn : x ≠ n := fun e => by
            subst e
            exact huN hux
          exact (pegEqVals_cutState_iff (Nat.le_succ n) u p0 x).mpr ⟨hx, by omega⟩
        have hpsi_le := psi_sub (nodup_pegEqVals u p0) hsub
        omega


/-- Bousch's Theorem 2.9: any walk `u ~> v` in `H_4^n` whose target `v` avoids `p0` and a fourth peg takes at least `psi (pegEqVals u p0)` steps. -/
theorem hanoi4_walk_ge_psi {n : Nat} {u v : State 4 n} {k : Nat}
    (p0 p2 p3 : Fin 4) (h32 : p3 ≠ p2) (h30 : p3 ≠ p0) (h20 : p2 ≠ p0)
    (hv : ∀ i : Fin n, v i = p2 ∨ v i = p3)
    (W : WalkData (HanoiAdj (p := 4) (n := n)) u v k) :
    psi (pegEqVals u p0) ≤ k :=
  hanoi4_walk_ge_psi_strong n n (Nat.le_refl n) p0 p2 p3 h32 h30 h20 hv W

/-- Bousch (2014) lower bound on `H_4^n` extreme-state distance for ALL `n`: `phi4 n ≤ k`. -/
theorem hanoi_4_ext_dist_lower : ∀ {n k : Nat} {a b : Fin 4}, a ≠ b →
    Walk (HanoiAdj (p := 4) (n := n)) (extState a) (extState b) k → phi4 n ≤ k
  | 0, k, _, _, _, _ => by rw [phi4_zero]; exact Nat.zero_le k
  | n + 1, k, a, b, hab, hWalk => by
      obtain ⟨W⟩ := hWalk.toNonempty
      let N : Fin (n + 1) := ⟨n, Nat.lt_succ_self n⟩
      obtain ⟨tz0s, htz0s_le, htz0s_prop, htz0s_min⟩ := exists_first_nat
        (fun t => if h : t ≤ k then decide (W.stateAt t h N ≠ a) else false) k
        ⟨k, Nat.le_refl k, by
          simp only [Nat.le_refl, dite_true, decide_eq_true_eq]
          rw [W.stateAt_len]; exact hab.symm⟩
      have htz0s_pos : 1 ≤ tz0s := by
        by_cases h0 : tz0s = 0
        · subst h0
          simp only [Nat.zero_le, dite_true, decide_eq_true_eq] at htz0s_prop
          rw [W.stateAt_zero] at htz0s_prop
          exact absurd rfl htz0s_prop
        · omega
      let tz0 := tz0s - 1
      have htz0_le : tz0 + 1 ≤ k := by dsimp [tz0]; omega
      let z0 := W.stateAt tz0 (by omega)
      let z0s := W.stateAt (tz0 + 1) htz0_le
      have hz0_N : z0 N = a := by
        have hm := htz0s_min tz0 (by dsimp [tz0]; omega)
        simp only [Nat.le_trans (Nat.le_succ tz0) htz0_le, dite_true] at hm
        exact Classical.byContradiction (fun hne => by
          have htr := decide_eq_true hne
          change decide (W.stateAt tz0 _ N ≠ a) = true at htr
          rw [htr] at hm; cases hm)
      have hz0s_N : z0s N ≠ a := by
        simp only [htz0s_le, dite_true, decide_eq_true_eq] at htz0s_prop
        have heq := stateAt_congr_idx W htz0_le htz0s_le (by dsimp [tz0]; omega)
        change W.stateAt (tz0 + 1) htz0_le N ≠ a
        rw [heq]; exact htz0s_prop
      have hadj_z0 : HanoiAdj z0 z0s := W.stateAt_step tz0 htz0_le
      have hz0_ne : z0 N ≠ z0s N := by rw [hz0_N]; exact hz0s_N.symm
      obtain ⟨tz2p, htz2p_le, htz2p_prop, htz2p_max⟩ := exists_last_nat
        (fun t => if h : t ≤ k then decide (W.stateAt t h N ≠ b) else false) k
        ⟨0, Nat.zero_le k, by
          simp only [Nat.zero_le, dite_true, decide_eq_true_eq]
          rw [W.stateAt_zero]; exact hab⟩
      have htz2p_lt : tz2p + 1 ≤ k := by
        by_cases htk : tz2p = k
        · subst htk
          simp only [Nat.le_refl, dite_true, decide_eq_true_eq] at htz2p_prop
          rw [W.stateAt_len] at htz2p_prop
          exact absurd rfl htz2p_prop
        · omega
      let tz2 := tz2p + 1
      let z2p := W.stateAt tz2p (by omega)
      let z2 := W.stateAt tz2 htz2p_lt
      have hz2p_N : z2p N ≠ b := by
        simp only [htz2p_le, dite_true, decide_eq_true_eq] at htz2p_prop
        exact htz2p_prop
      have hz2_N : z2 N = b := by
        have hm := htz2p_max tz2 (by dsimp [tz2]; omega) htz2p_lt
        dsimp only [tz2] at hm
        simp only [htz2p_lt, dite_true] at hm
        exact Classical.byContradiction (fun hne => by
          have htr : decide (W.stateAt (tz2p + 1) htz2p_lt N ≠ b) = true := decide_eq_true hne
          rw [hm] at htr; cases htr)
      have hadj_z2 : HanoiAdj z2p z2 := W.stateAt_step tz2p htz2p_lt
      have hz2_ne : z2p N ≠ z2 N := by
        change z2p N ≠ z2 N
        rw [hz2_N]; exact hz2p_N
      have htz0_lt_tz2 : tz0 < tz2 := by
        apply Classical.byContradiction
        intro hnot
        have hle : tz2 ≤ tz0 := by omega
        have hm : W.stateAt tz0 (by omega) N = b := by
          by_cases hseq : tz0 = tz2
          · rw [stateAt_congr_idx W (by omega : tz0 ≤ k) htz2p_lt hseq]; exact hz2_N
          · have hm' := htz2p_max tz0 (by dsimp [tz2] at hle; omega) (by omega)
            simp only [Nat.le_trans (Nat.le_succ tz0) htz0_le, dite_true] at hm'
            exact Classical.byContradiction (fun hne => by
              have htr := decide_eq_true hne
              change decide (W.stateAt tz0 _ N ≠ b) = true at htr
              rw [hm'] at htr; cases htr)
        change z0 N = b at hm
        rw [hz0_N] at hm
        exact hab hm
      have hlow1 : psi (List.range n) ≤ tz0 := by
        obtain ⟨q2, q3, hq32, hq2a, _, hq3a, _, hcov⟩ := fin4_compl2 a (z0s N) hz0s_N.symm
        let W_cut := (walkData_cut n (Nat.le_succ n) (W.take tz0 (by omega))).2.1
        have hcut_z0 : ∀ i : Fin n, cutState n (Nat.le_succ n) z0 i = q2 ∨
            cutState n (Nat.le_succ n) z0 i = q3 := fun i => by
          have htop := (hanoiAdj_unique_disc hadj_z0 hz0_ne).2 ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ i.isLt
          rw [hz0_N] at htop
          rcases hcov (cutState n (Nat.le_succ n) z0 i) with h | h | h | h
          · exact absurd h htop.1
          · exact absurd h htop.2
          · exact Or.inl h
          · exact Or.inr h
        have hih := hanoi4_walk_ge_psi a q2 q3 hq32.symm hq3a hq2a hcut_z0 W_cut
        have hlen := (walkData_cut_len_eq n (Nat.le_succ n) (W.take tz0 (by omega))).2
        have hsub := psi_sub List.nodup_range (fun x hx => by
          exact (pegEqVals_cutState_iff (Nat.le_succ n) (extState a) a x).mpr
            ⟨mem_range_subset_pegEqVals_ext (n + 1) a x (List.mem_range.mpr (Nat.lt_succ_of_lt (List.mem_range.mp hx))),
              List.mem_range.mp hx⟩)
        omega
      have hlow2 : psi (List.range n) ≤ k - tz2 := by
        obtain ⟨q2, q3, hq32, hq2b, _, hq3b, _, hcov⟩ := fin4_compl2 b (z2p N) hz2p_N.symm
        let W_rev := WalkData.symm hanoiAdj_symm (W.drop tz2 htz2p_lt)
        let W_cut := (walkData_cut n (Nat.le_succ n) W_rev).2.1
        have hcut_z2 : ∀ i : Fin n, cutState n (Nat.le_succ n) z2 i = q2 ∨
            cutState n (Nat.le_succ n) z2 i = q3 := fun i => by
          have hneN : (⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ : Fin (n + 1)) ≠ N := fun e => by
            have : i.val = n := congrArg Fin.val e; have := i.isLt; omega
          have heq_N := (hanoiAdj_unique_disc hadj_z2 hz2_ne).1 ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ hneN
          have htop := (hanoiAdj_unique_disc hadj_z2 hz2_ne).2 ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ i.isLt
          rw [hz2_N] at htop
          have hcov_i := hcov (z2p ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩)
          rw [heq_N] at hcov_i
          dsimp only [cutState]
          rcases hcov_i with h | h | h | h
          · exact absurd (heq_N.symm ▸ h) htop.2
          · exact absurd (heq_N.symm ▸ h) htop.1
          · exact Or.inl h
          · exact Or.inr h
        have hih := hanoi4_walk_ge_psi b q2 q3 hq32.symm hq3b hq2b hcut_z2 W_cut
        have hlen := (walkData_cut_len_eq n (Nat.le_succ n) W_rev).2
        have hsub := psi_sub List.nodup_range (fun x hx => by
          exact (pegEqVals_cutState_iff (Nat.le_succ n) (extState b) b x).mpr
            ⟨mem_range_subset_pegEqVals_ext (n + 1) b x (List.mem_range.mpr (Nat.lt_succ_of_lt (List.mem_range.mp hx))),
              List.mem_range.mp hx⟩)
        omega
      have hphi := psi_range_phi4 n
      omega

/-- Exact closed-form equality `frameStewart 4 n = phi4 n` for ALL `n : Nat`. -/
theorem frameStewart_4_eq_phi4 (n : Nat) : frameStewart 4 n = phi4 n := by
  have hup := frameStewart_4_le_phi4 n
  have hwalk := hanoi_frame_stewart_upper (p := 4) (n := n) (by decide) 0 1 (by decide)
  have hlow := hanoi_4_ext_dist_lower (by decide : (0 : Fin 4) ≠ 1) hwalk
  omega

/-- Complete closed-form extreme-state distance `HasDist HanoiAdj (extState a) (extState b) (phi4 n)` in `H_4^n` for ALL `n : Nat`. -/
theorem hanoi_4_ext_dist_exact {n : Nat} (a b : Fin 4) (hab : a ≠ b) :
    HasDist (HanoiAdj (p := 4) (n := n)) (extState a) (extState b) (phi4 n) := by
  refine ⟨?_, fun k hW => hanoi_4_ext_dist_lower hab hW⟩
  rw [← frameStewart_4_eq_phi4 n]
  exact hanoi_frame_stewart_upper (p := 4) (n := n) (by decide) a b hab

/-- Complete solution to the 4-peg Frame–Stewart Conjecture (Bousch 2014):
    for ALL `n : Nat` and distinct pegs `a ≠ b : Fin 4`,
    `HasDist (HanoiAdj (p := 4) (n := n)) (extState a) (extState b) (frameStewart 4 n)`. -/
theorem hanoi_4_frame_stewart_optimal {n : Nat} (a b : Fin 4) (hab : a ≠ b) :
    HasDist (HanoiAdj (p := 4) (n := n)) (extState a) (extState b) (frameStewart 4 n) := by
  rw [frameStewart_4_eq_phi4 n]
  exact hanoi_4_ext_dist_exact a b hab

end HanoiSierpinski
