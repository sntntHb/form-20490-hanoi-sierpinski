#!/usr/bin/env python3
"""Adversarial trace verifier for FORM-20490 (Hanoi / Sierpinski graphs).

Independent brute-force cross-checks of every computational and combinatorial claim
formalised in Proof.lean (Sections 1.1 - 1.10). Standard library only.
Exit code 0 iff every criterion passes. States are tuples s[0..n-1]; s[0] = smallest disc.
"""
import itertools, json, pathlib, re, sys

def states(p, n):
    return list(itertools.product(range(p), repeat=n))

def hanoi_adj(u, v):
    diff = [i for i in range(len(u)) if u[i] != v[i]]
    if len(diff) != 1:
        return False
    d = diff[0]
    return all(u[j] != u[d] and u[j] != v[d] for j in range(d))

def sier_adj(u, v):
    n = len(u)
    for h in range(n):
        if u[h] != v[h] and all(u[i] == v[i] for i in range(h + 1, n)) and \
           all(u[j] == v[h] and v[j] == u[h] for j in range(h)):
            return True
    return False

def hanoi_closed_nb(u, p):
    n = len(u)
    forbidden = set()
    res = [u]
    for d in range(n):
        src = u[d]
        if src not in forbidden:
            for q in range(p):
                if q != src and q not in forbidden:
                    v = list(u); v[d] = q
                    res.append(tuple(v))
        forbidden.add(src)
    return res

def sier_closed_nb(u, p):
    n = len(u)
    res = [u]
    for h in range(n):
        if all(u[j] == u[0] for j in range(h)):
            uh = u[h]
            # If h > 0, all j < h equal u[0] = target peg q, and u[j] becomes uh in v.
            if h == 0:
                for q in range(p):
                    if q != uh:
                        v = list(u); v[0] = q
                        res.append(tuple(v))
            else:
                q = u[0]
                if q != uh:
                    v = list(u)
                    for j in range(h): v[j] = uh
                    v[h] = q
                    res.append(tuple(v))
    return res

def closed_nbhds(p, n, adj_kind):
    V = states(p, n)
    idx = {s: i for i, s in enumerate(V)}
    nbr_fn = hanoi_closed_nb if adj_kind == "hanoi" else sier_closed_nb
    N = [frozenset(idx[w] for w in nbr_fn(V[i], p)) for i in range(len(V))]
    return V, N

def has_perfect_code(p, n, adj_kind):
    V, N = closed_nbhds(p, n, adj_kind)
    covered = [False] * len(V)
    def search():
        try:
            v = covered.index(False)
        except ValueError:
            return True
        for c in N[v]:  # codeword c must cover v; N symmetric
            if all(not covered[w] for w in N[c]):
                for w in N[c]: covered[w] = True
                if search(): return True
                for w in N[c]: covered[w] = False
        return False
    return search()

def is_perfect(code, p, n, adj_kind):
    V, N = closed_nbhds(p, n, adj_kind)
    idx = {s: i for i, s in enumerate(V)}
    C = {idx[c] for c in code}
    return all(len(N[v] & C) == 1 for v in range(len(V)))

def sier_code(p, n, z=0):
    def scan(u):
        s = None if n % 2 == 0 else z
        for x in reversed(u):  # largest disc first
            s = x if s is None else (None if x == s else s)
        return s
    return [u for u in states(p, n) if scan(u) is None]

def dominates(L, p, n, adj_kind):
    nbr_fn = hanoi_closed_nb if adj_kind == "hanoi" else sier_closed_nb
    cov = set()
    for c in L:
        for w in nbr_fn(c, p):
            cov.add(w)
    return len(cov) == p ** n

def addm(k, i, j): return i + j if i + j < k else i + j - k
def sv(x): return 1 if x == 0 else 0

def two_block_triples(p):
    k = p // 2; e = p - 2 * k
    T = []
    T += [(k + addm(k, i, j), i, j) for i in range(k) for j in range(k)]
    T += [(addm(k, i, j), k + i, k + j) for i in range(k) for j in range(k)]
    T += [(x, x, sv(x)) for x in range(p)]
    T += [(x, sv(x), x) for x in range(p)]
    T += [(k + addm(k, i, i), i, sv(i)) for i in range(k)]
    T += [(addm(k, i, i), k + i, k + sv(i)) for i in range(k)]
    T += [(0, 2 * k + r, c) for r in range(e) for c in range(p)]
    T += [(0, c, 2 * k + r) for r in range(e) for c in range(p)]
    T += [(2 * k + r, b, sv(b)) for r in range(e) for b in range(p)]
    return T

def F(p):
    k = p // 2
    return 2 * k * k + 2 * p + 2 * k + 3 * ((p - 2 * k) * p)

def extract_wtree_tuples(src, def_name, arity):
    m = re.search(rf"def {re.escape(def_name)} : WTree .*?:=\s*\n([^\n]+)", src)
    if not m:
        return None
    line = m.group(1)
    if arity == 3:
        return [tuple(int(x) for x in grp) for grp in re.findall(r"\.leaf \((\d+), (\d+), (\d+)\)", line)]
    return [tuple(int(x) for x in grp) for grp in re.findall(r"\.leaf \((\d+), (\d+), (\d+), (\d+)\)", line)]

def main():
    src = pathlib.Path(__file__).with_name("Proof.lean").read_text(encoding="utf-8")
    res = {}

    # 0. Sanity-check fast neighbor generators against direct pairwise adjacency predicates.
    nbr_ok = True
    for p in range(1, 5):
        for n in range(1, 4):
            if p ** n > 64: continue
            V = states(p, n)
            for u in V:
                if set(hanoi_closed_nb(u, p)) != ({u} | {v for v in V if hanoi_adj(u, v)}):
                    nbr_ok = False
                if set(sier_closed_nb(u, p)) != ({u} | {v for v in V if sier_adj(u, v)}):
                    nbr_ok = False
    res["neighbor_generator_sound"] = nbr_ok

    # 1. Hanoi perfect-code classification on small instances.
    hc = {}
    for p in range(1, 6):
        for n in range(1, 4):
            if p ** n > 130: continue
            got = has_perfect_code(p, n, "hanoi")
            hc[f"{p},{n}"] = got == (p <= 3 or n <= 2)
    res["hanoi_perfect_code_iff"] = all(hc.values())

    # 2. Sierpinski explicit code sierCode is perfect and achieves gamma(S_p^n) = (p^n + p)/(p + 1).
    sc = {}
    for p in range(1, 6):
        for n in range(1, 5):
            if p ** n > 700: continue
            code = sier_code(p, n)
            sc[f"{p},{n}"] = is_perfect(code, p, n, "sier") and len(code) == (p ** n + p) // (p + 1)
    res["sierpinski_sierCode_perfect"] = all(sc.values())

    # 3. Exact small domination numbers: gamma(H_p^2)=p, gamma(H_2^3)=4 > 3=gamma(S_2^3).
    g2 = {}
    for p in range(1, 6):
        ext = [(a, a) for a in range(p)]
        ok = dominates(ext, p, 2, "hanoi")
        V = states(p, 2)
        ok = ok and not any(dominates(list(S), p, 2, "hanoi")
                            for S in itertools.combinations(V, p - 1)) if p > 1 else ok
        g2[p] = ok
    g2["2,3_gt"] = (not any(dominates(list(S), 2, 3, "hanoi") for S in itertools.combinations(states(2, 3), 3))) \
        and dominates(sier_code(2, 3), 2, 3, "sier") and len(sier_code(2, 3)) == 3
    res["domination_small_exact"] = all(g2.values())

    # 4. Two-block list dominates H_p^3 and has length F(p).
    tb = {}
    for p in range(4, 17):
        T = two_block_triples(p)
        tb[p] = len(T) == F(p) and all(max(t) < p for t in T) and dominates(T, p, 3, "hanoi")
    res["two_block_dominates_H3"] = all(tb.values())

    # 5. Size inequality (p+1)F(p) < p^3 for p in {8,10} and all 12 <= p <= 500; fails at 9, 11.
    res["size_inequality"] = all((p + 1) * F(p) < p ** 3 for p in [8, 10] + list(range(12, 501))) \
        and not ((9 + 1) * F(9) < 9 ** 3) and not ((11 + 1) * F(11) < 11 ** 3)

    # 6. Adversarial verification of all kernel-checked WTree dominating-set witnesses in Proof.lean.
    expected_wits = [
        ("witD_4_3", 4, 3, 13, False),
        ("witD_4_4", 4, 4, 49, True),
        ("witD_5_3", 5, 3, 20, True),
        ("witD_6_3", 6, 3, 28, True),
        ("witD_7_3", 7, 3, 36, True),
        ("witD_9_3", 9, 3, 62, True),
        ("witD_11_3", 11, 3, 92, True),
    ]
    wc = {}
    for name, p, n, exp_len, strict_lt in expected_wits:
        D = extract_wtree_tuples(src, name, n)
        if D is None or len(D) != exp_len:
            wc[name] = False
            continue
        in_range = all(len(t) == n and all(0 <= x < p for x in t) for t in D)
        dom_ok = dominates(D, p, n, "hanoi")
        sep_ok = ((p + 1) * len(D) < p ** n) if strict_lt else ((p ** n + p) // (p + 1) == len(D))
        pack_ok = (p ** n + 1 <= len(D) * (1 + p * (p - 1) // 2))
        wc[name] = in_range and dom_ok and sep_ok and pack_ok
    res["wtree_witnesses_verified"] = all(wc.values())

    # 7. Sierpinski sphere-packing bound against the perfect code sizes.
    res["sierpinski_lower_bound_consistent"] = all(
        p ** n <= len(sier_code(p, n)) * (p + 1) for p in range(1, 6) for n in range(1, 5) if p ** n <= 700)

    # 8. Chromatic numbers chi(H_p^n) = chi(S_p^n) = p: proper p-colorings and disc-0 p-clique.
    cc = {}
    for p in range(1, 7):
        for n in range(1, 5):
            if p ** n > 700: continue
            V = states(p, n)
            h_ok = all((sum(u) % p) != (sum(v) % p)
                       for u in V for v in hanoi_closed_nb(u, p) if v != u)
            s_ok = all(u[0] != v[0]
                       for u in V for v in sier_closed_nb(u, p) if v != u)
            clique = [tuple([a] + [0] * (n - 1)) for a in range(p)]
            c_ok = all(hanoi_adj(clique[i], clique[j]) and sier_adj(clique[i], clique[j])
                       for i in range(p) for j in range(p) if i != j)
            cc[f"{p},{n}"] = h_ok and s_ok and c_ok
    res["chromatic_exact_checked"] = all(cc.values())

    # 9. Static audit of Proof.lean (no forbidden tokens; all major theorems present).
    body = re.sub(r"/-.*?-/", "", src, flags=re.S)
    body = re.sub(r"--[^\n]*", "", body)
    bad = [t for t in ["sorry", "admit", "axiom", "native_decide", "implemented_by", "extern",
                       "unsafe", "debug.skipKernelTC", "import "] if re.search(r"\b" + re.escape(t.strip()) + r"\b", body)]
    res["proof_static_audit"] = not bad
    required_theorems = [
        "exists_perfectCode_hanoi_iff", "no_perfectCode_hanoi_of_ge_four_ge_three",
        "exists_perfectCode_sierpinski", "perfectCode_dichotomy_hanoi_vs_sierpinski",
        "sierpinski_dom_lower_bound", "hanoi_strict_sphere_packing",
        "domination_sierpinski_exact", "domination_H1_exact", "domination_Hp1_exact",
        "domination_H2_exact", "domination_Hp2_exact", "domination_p2_hanoi_gt_sierpinski",
        "domination_Hp3_exact", "H43_dom_lower_bound", "domination_H43_exact",
        "hanoi_H3_two_block_dom", "twoBlockDom_isDom",
        "domination_strict_separation_p4_ge_four",
        "domination_strict_separation_p8", "domination_strict_separation_p10",
        "domination_strict_separation_all_p_ge_twelve",
        "domination_strict_separation_all_p_ge_five",
        "domination_hanoi_vs_sierpinski_complete",
        "chromatic_hanoi_exact", "chromatic_sierpinski_exact",
    ]
    missing = [name for name in required_theorems if f"theorem {name}" not in body]
    res["proof_static_audit"] = res["proof_static_audit"] and (not missing)
    out = {"criteria": res,
           "details": {"hanoi": hc, "sierpinski": sc, "gamma_small": g2,
                       "two_block": tb, "wtree_witnesses": wc, "chromatic": cc},
           "forbidden_tokens_found": bad, "missing_theorems": missing,
           "all_criteria_passed": all(res.values())}
    print(json.dumps(out, indent=2, default=str))
    return 0 if out["all_criteria_passed"] else 1

if __name__ == "__main__":
    sys.exit(main())
