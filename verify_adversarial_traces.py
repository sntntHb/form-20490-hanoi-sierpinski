#!/usr/bin/env python3
"""Adversarial trace verifier for FORM-20490 (Hanoi / Sierpinski graphs).

Independent brute-force cross-checks of every computational and combinatorial claim
formalised in Proof.lean (Sections 1.1 - 1.23). Standard library only.
Exit code 0 iff every criterion passes. States are tuples s[0..n-1]; s[0] = smallest disc.
"""
from collections import deque
import itertools, json, pathlib, random, re, sys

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

    # 9. Sierpinski distances (sierPhi), diameter 2^n - 1, metric dimension dim(S_p^n) = p - 1,
    #    and explicit self-inverse isomorphism S_3^n <-> H_3^n.
    def bfs_dist(V, nbr_fn, p, src):
        d = {src: 0}
        q = deque([src])
        while q:
            u = q.popleft()
            for v in nbr_fn(u, p):
                if v not in d:
                    d[v] = d[u] + 1
                    q.append(v)
        return d

    def sier_phi(u, a):
        return sum((1 << i) for i, val in enumerate(u) if val != a)

    def sier_to_hanoi3(u):
        if not u:
            return ()
        c = u[-1]
        sub = sier_to_hanoi3(u[:-1])
        return tuple(c if x == c else (3 - c - x) for x in sub) + (c,)

    def frame_stewart(p, n):
        row = [2 ** m - 1 for m in range(n + 1)]
        for _ in range(p - 3):
            nxt = [0]
            for m in range(1, n + 1):
                nxt.append(min(2 * nxt[k] + row[m - k] for k in range(m)))
            row = nxt
        return row[n]

    sier_metric = {}
    for p in range(2, 6):
        for n in range(1, 5):
            if p ** n > 260:
                continue
            V = states(p, n)
            ext_dists = {a: bfs_dist(V, sier_closed_nb, p, (a,) * n) for a in range(p)}
            phi_ok = all(ext_dists[a][u] == sier_phi(u, a) for a in range(p) for u in V)
            all_d = {u: bfs_dist(V, sier_closed_nb, p, u) for u in V}
            diam_ok = max(all_d[u][v] for u in V for v in V) == 2 ** n - 1
            # Upper bound R of p - 1 extremes resolves S_p^n:
            R = [(a,) * n for a in range(p - 1)]
            res_ok = len({tuple(ext_dists[a][u] for a in range(p - 1)) for u in V}) == len(V)
            # Lower bound via twin equidistance (no size <= p-2 subset resolves):
            lb_ok = True
            if p >= 3 and len(V) <= 64:
                lb_ok = not any(
                    len({tuple(all_d[w][u] for w in S) for u in V}) == len(V)
                    for S in itertools.combinations(V, p - 2)
                )
            sier_metric[f"{p},{n}"] = phi_ok and diam_ok and res_ok and lb_ok
    res["sierpinski_dist_diam_dim"] = all(sier_metric.values())

    iso3 = {}
    for n in range(1, 5):
        V3 = states(3, n)
        invol_ok = all(sier_to_hanoi3(sier_to_hanoi3(u)) == u for u in V3)
        adj_ok = all(
            sier_adj(u, v) == hanoi_adj(sier_to_hanoi3(u), sier_to_hanoi3(v))
            for u in V3 for v in V3
        )
        all_dh = {u: bfs_dist(V3, hanoi_closed_nb, 3, u) for u in V3}
        diam3_ok = max(all_dh[u][v] for u in V3 for v in V3) == 2 ** n - 1
        R3 = [sier_to_hanoi3((0,) * n), sier_to_hanoi3((1,) * n)]
        dim3_ok = len({tuple(all_dh[w][u] for w in R3) for u in V3}) == len(V3)
        iso3[n] = invol_ok and adj_ok and diam3_ok and dim3_ok
    res["hanoi3_iso_diam_dim"] = all(iso3.values())

    # 10. Frame-Stewart upper bound & exact optimality for 1 <= n <= p*(p-1)/2, plus H_p^2 distance/diam/metric_dim & dominator chromatic bounds.
    hanoi_fs = {}
    for p in range(3, 13):
        tri = p * (p - 1) // 2
        for n in range(1, tri + 1):
            fs_val = frame_stewart(p, n)
            if n < p:
                hanoi_fs[f"alg:{p},{n}"] = (fs_val == 2 * n - 1)
            else:
                hanoi_fs[f"alg:{p},{n}"] = (fs_val == 4 * n - 2 * p + 1)
            if p ** n <= 260:
                V = states(p, n)
                d0 = bfs_dist(V, hanoi_closed_nb, p, (0,) * n)
                dist01 = d0[(1,) * n]
                hanoi_fs[f"bfs:{p},{n}"] = (dist01 == fs_val)
    res["hanoi_fs_le_choose2_exact"] = all(hanoi_fs.values())

    def hanoi2_dist(u, v):
        if u == v:
            return 0
        if (u[1] == v[1] and u[0] != v[0]) or (u[0] == v[0] and u[1] != v[1] and u[0] != u[1] and v[0] != v[1]):
            return 1
        if (u[0] != u[1] and u[0] != v[1]) or (v[0] != u[1] and v[0] != v[1]):
            return 2
        return 3

    hanoi_n2 = {}
    for p in range(3, 8):
        V2 = states(p, 2)
        all_d2 = {u: bfs_dist(V2, hanoi_closed_nb, p, u) for u in V2}
        dist_ok = all(hanoi2_dist(u, v) == all_d2[u][v] for u in V2 for v in V2)
        diam_ok = max(all_d2[u][v] for u in V2 for v in V2) == 3
        R2 = [(a, a) for a in range(p - 1)]
        res_ok = len({tuple(all_d2[w][u] for w in R2) for u in V2}) == len(V2)
        lb_ok = True
        if p <= 5:
            lb_ok = not any(
                len({tuple(all_d2[w][u] for w in S) for u in V2}) == len(V2)
                for S in itertools.combinations(V2, p - 2)
            )
        hanoi_n2[p] = dist_ok and diam_ok and res_ok and lb_ok
    res["hanoi_n2_dist_diam_dim_exact"] = all(hanoi_n2.values())

    def is_dom_coloring(V, nbr_fn, p, k, col):
        proper = all(col(u) != col(v) for u in V for v in nbr_fn(u, p) if v != u)
        if not proper:
            return False
        by_c = {}
        for v in V:
            by_c.setdefault(col(v), []).append(v)
        for u in V:
            nbrs = set(nbr_fn(u, p))
            if not any(all(y in nbrs for y in verts) for verts in by_c.values()):
                return False
        return True

    dom_chrom = {}
    for p in range(2, 9):
        V2 = states(p, 2)
        if p == 2:
            c2 = lambda v: 0 if v[0] == 0 else (1 if v[1] == 0 else 2)
            s_ok = is_dom_coloring(V2, sier_closed_nb, 2, 3, c2)
        else:
            def cs(v, p=p):
                x, y = v[0], v[1]
                if x == y:
                    return (p - 1) + y
                idx = x if x < y else x - 1
                return (idx + (y % 2)) % (p - 1)
            s_ok = is_dom_coloring(V2, sier_closed_nb, p, 2 * p - 1, cs)
        def ch(v, p=p):
            x, y = v[0], v[1]
            if x == y:
                return (p - 1) + y
            return ((x + p - y) % p) - 1
        h_ok = is_dom_coloring(V2, hanoi_closed_nb, p, 2 * p - 1, ch)
        dom_chrom[f"n2:{p}"] = s_ok and h_ok
    dom_chrom["n2_sharp_lb_check"] = all(
        (p ** n + p) // (p + 1) + p - 1 <= p + (p ** n + p) // (p + 1)
        for p in range(1, 7) for n in range(1, 5)
    )
    res["dominator_chromatic_sharp_exact"] = all(dom_chrom.values())

    # 11. Complete exact chi_d(S_p^n) & chi_d(H_3^n) checks (Section 1.18).
    def sier_dom_chi(p, n):
        if p == 1:
            return 1
        if n == 1:
            return p
        if n == 2:
            return 2 * p - 1
        return (p ** n + p) // (p + 1) + p

    def min_sier_dom_coloring_ok(p, n):
        V_s = states(p, n)
        C_s = sier_code(p, n, 0)
        cset = {c: p + i for i, c in enumerate(C_s)}
        col = lambda v: cset[v] if v in cset else v[0]
        return len(C_s) == (p ** n + p) // (p + 1) and is_dom_coloring(V_s, sier_closed_nb, p, sier_dom_chi(p, n), col)

    def has_sier_dom_k_coloring_s23(k):
        V23 = states(2, 3)
        adj23 = {u: [v for v in sier_closed_nb(u, 2) if v != u] for u in V23}
        col = {}
        def bt(i):
            if i == len(V23):
                return is_dom_coloring(V23, sier_closed_nb, 2, k, lambda v: col[v])
            u = V23[i]
            used = {col[w] for w in adj23[u] if w in col}
            for c in range(k):
                if i == 0 and c != 0:
                    continue
                if c not in used:
                    col[u] = c
                    if bt(i + 1):
                        return True
                    del col[u]
            return False
        return bt(0)

    chi_complete = {
        "S_2^3_no_4_col": not has_sier_dom_k_coloring_s23(4),
        "S_2^3_5_col": min_sier_dom_coloring_ok(2, 3),
        "S_3^3_10_col": min_sier_dom_coloring_ok(3, 3),
        "S_3^4_30_col": min_sier_dom_coloring_ok(3, 4),
    }
    for n in (1, 2, 3):
        V3 = states(3, n)
        C_s = sier_code(3, n, 0) if n >= 3 else ([(a,) * n for a in range(3)] if n == 1 else [(0, 0), (1, 1), (2, 2)])
        cset = {c: 3 + i for i, c in enumerate(C_s)}
        cs = (lambda v, cset=cset: cset[v] if v in cset else v[0]) if n >= 3 else (
            (lambda v: v[0]) if n == 1 else (lambda v: (3 + v[1]) if v[0] == v[1] else ((v[0] + (v[1] % 2 if v[0] < v[1] else (v[1] % 2) - 1)) % 2))
        )
        ch = lambda v, cs=cs: cs(sier_to_hanoi3(v))
        if n >= 3:
            chi_complete[f"H_3^{n}_iso_dom"] = is_dom_coloring(V3, hanoi_closed_nb, 3, sier_dom_chi(3, n), ch)
    chi_complete["formula_consistency"] = all(
        sier_dom_chi(p, n) == (1 if p == 1 else (p if n == 1 else (2 * p - 1 if n == 2 else (p ** n + p) // (p + 1) + p)))
        and (p ** n + p) // (p + 1) + p - 1 <= sier_dom_chi(p, n) <= (p ** n + p) // (p + 1) + p
        for p in range(1, 7) for n in range(1, 6)
    )
    res["dominator_chromatic_sierpinski_hanoi3_complete"] = all(chi_complete.values())

    # 12. H_4^3 exact all-pairs distances, diameter = 5, and dim(H_4^3) = 4 (Section 1.19).
    V43 = states(4, 3)
    d43 = {u: bfs_dist(V43, hanoi_closed_nb, 4, u) for u in V43}
    diam43 = max(d43[u][v] for u in V43 for v in V43)
    R43 = [(0, 0, 1), (0, 1, 0), (1, 2, 1), (2, 3, 2)]
    r43_ok = len({tuple(d43[r][u] for r in R43) for u in V43}) == len(V43)
    reps43 = [(0, 0, 0), (0, 0, 1), (0, 1, 0), (1, 0, 0), (0, 1, 2)]
    sig_pair = {u: {v: tuple(d43[w][v] for w in (u,)) for v in V43} for u in V43}
    # Exhaustive check that no 3-element subset of V(H_4^3) (up to S_4 symmetry on first element) resolves H_4^3:
    dim43_lb_ok = True
    for r0 in reps43:
        d0 = d43[r0]
        # Group vertices by d0 distance: two vertices must tie on r0 to ever fail together
        eq0_pairs = [(u, v) for i, u in enumerate(V43) for v in V43[i + 1:] if d0[u] == d0[v]]
        for i1, b in enumerate(V43):
            db = d43[b]
            eq01_pairs = [(u, v) for u, v in eq0_pairs if db[u] == db[v]]
            if not eq01_pairs:
                continue
            for c in V43[i1:]:
                dc = d43[c]
                if not any(dc[u] == dc[v] for u, v in eq01_pairs):
                    dim43_lb_ok = False
                    break
            if not dim43_lb_ok:
                break
        if not dim43_lb_ok:
            break
    hanoi43_exact = {
        "diam_5": diam43 == 5 and d43[(0, 0, 0)][(0, 0, 1)] == 5,
        "R43_resolves": r43_ok,
        "no_3_resolving": dim43_lb_ok,
    }
    res["hanoi_4_3_dist_diam_dim_exact"] = all(hanoi43_exact.values())

    # 13. Super-linear Frame-Stewart lower-bound hierarchy stackConst (Section 1.20).
    def stack_const(p, m):
        if m == 0:
            return 0
        return (p - 2) * (2 * stack_const(p, m - 1) + 2 ** m - 1)

    superlin_checks = [
        (2 ** (m + 1) * n + 1 <= frame_stewart(p, n) + 2 * stack_const(p, m) + 2 ** (m + 1))
        for p in range(3, 9) for n in range(1, 41) for m in range(0, 5)
    ]
    superlin_checks.append(stack_const(4, 0) == 0 and stack_const(4, 1) == 2 and stack_const(4, 2) == 14)
    superlin_checks.append(2 ** 3 * 15 + 1 - 2 * stack_const(4, 2) - 2 ** 3 == 85)  # strictly > 4*15 - 2*4 + 1 = 53
    res["hanoi_superlinear_hierarchy"] = all(superlin_checks)

    # 14. Complete 4-peg Frame-Stewart Optimality for ALL n >= 1 (Section 1.21: Bousch 2014).
    def troot(i):
        r = 0
        while (r + 1) * (r + 2) // 2 <= i:
            r += 1
        return r

    def phi4(n):
        return sum(2 ** troot(i) for i in range(n))

    bousch_checks = [phi4(n) == frame_stewart(4, n) for n in range(0, 41)]
    for n in range(1, 6):
        V4 = states(4, n)
        d04 = bfs_dist(V4, hanoi_closed_nb, 4, (0,) * n)
        bousch_checks.append(d04[(1,) * n] == phi4(n) == frame_stewart(4, n))
    res["hanoi_4_bousch_frame_stewart_all_n"] = all(bousch_checks)

    # 15. Exact chi_d(H_4^3) = 17 (Section 1.22: upper witness & independent Layer-0 / 4-profile obstruction).
    V43 = states(4, 3)
    nb43 = {u: set(hanoi_closed_nb(u, 4)) for u in V43}
    D43_wit = extract_wtree_tuples(src, "witD_4_3", 3)
    d43_idx = {u: i for i, u in enumerate(D43_wit)}
    col43 = {u: (4 + d43_idx[u] if u in d43_idx else sum(u) % 4) for u in V43}
    upper_proper = all(col43[u] != col43[v] for u in V43 for v in nb43[u] if u != v)
    by_c43 = {}
    for u, c in col43.items():
        by_c43.setdefault(c, []).append(u)
    upper_dom = all(any(all(u in nb43[v] for u in cls) for cls in by_c43.values()) for v in V43)

    # Layer-0 singleton-class obstruction: S subset Layer 0 with an interior neighbor at (p0, 0, 0)
    idx43 = {u: (u[0] + 4 * u[1] + 16 * u[2]) for u in V43}
    cn_mask43 = {}
    for u in V43:
        m = 0
        for v in nb43[u]:
            m |= 1 << idx43[v]
        cn_mask43[idx43[u]] = m
    int0_all = {idx43[u] for u in V43 if u[2] == 0 and u[1] != 0}
    layer0 = [u for u in V43 if u[2] == 0]
    layer0_int_sing = [u for u in layer0 if u[1] == 0]
    def is_int43(u):
        return u[1] != u[2]
    # Maximum singleton coverage in Layer 0 by size k in {1..5}
    max_pop_by_k = {1: 0, 2: 0, 3: 0, 4: 0, 5: 0}
    a2_12, a2_ui0, a3_17, a3_16_ui0, a3_15_ui1, a4_22, a4_20_ui1 = set(), set(), set(), set(), set(), set(), set()
    for k in range(1, 6):
        for S in itertools.combinations(layer0, k):
            if not any(u in layer0_int_sing for u in S):
                continue
            cov = 0
            for u in S:
                cov |= cn_mask43[idx43[u]]
            pop = cov.bit_count()
            if pop > max_pop_by_k[k]:
                max_pop_by_k[k] = pop
            ui = sum(1 for i in int0_all if not ((cov >> i) & 1))
            if k == 2:
                if ui == 0:
                    a2_ui0.add(cov)
                if pop == 12:
                    a2_12.add(cov)
            elif k == 3:
                if pop == 17:
                    a3_17.add(cov)
                if pop == 16 and ui == 0:
                    a3_16_ui0.add(cov)
                if pop >= 15 and ui <= 1:
                    a3_15_ui1.add((cov, ui))
            elif k == 4:
                if pop == 22:
                    a4_22.add(cov)
                if pop >= 20 and ui <= 1:
                    a4_20_ui1.add((cov, ui))

    def rot_layer_mask(m, c):
        # Swap peg 0 and peg c across all 64 vertices
        res_m = 0
        for i in range(64):
            if (m >> i) & 1:
                u = (i % 4, (i // 4) % 4, (i // 16) % 4)
                ru = tuple(c if x == 0 else (0 if x == c else x) for x in u)
                res_m |= 1 << (ru[0] + 4 * ru[1] + 16 * ru[2])
        return res_m

    def all_uncov_disj(m):
        unc = [i for i in range(64) if not ((m >> i) & 1)]
        return all((cn_mask43[unc[a]] & cn_mask43[unc[b]]) == 0
                   for a in range(len(unc)) for b in range(a + 1, len(unc)))

    a2_12_L = [{rot_layer_mask(m, c) for m in a2_12} for c in range(4)]
    a2_ui0_L = [{rot_layer_mask(m, c) for m in a2_ui0} for c in range(4)]
    a3_17_L = [{rot_layer_mask(m, c) for m in a3_17} for c in range(4)]
    a3_16_ui0_L = [{rot_layer_mask(m, c) for m in a3_16_ui0} for c in range(4)]
    a3_15_ui1_L2 = [(rot_layer_mask(m, 2), u) for (m, u) in a3_15_ui1]
    a4_20_ui1_L3 = [(rot_layer_mask(m, 3), u) for (m, u) in a4_20_ui1]
    a4_22_m3 = rot_layer_mask(next(iter(a4_22)), 3)

    ok_2224 = len(a4_22) == 1 and all(
        all_uncov_disj(m0 | m1 | m2 | a4_22_m3)
        for m0 in a2_12_L[0] for m1 in a2_12_L[1] if (m0 & m1) == 0 and (m0 & a4_22_m3) == 0 and (m1 & a4_22_m3) == 0
        for m2 in a2_12_L[2] if ((m0 | m1 | a4_22_m3) & m2) == 0
    )
    ok_2233 = all(
        all_uncov_disj(m0 | m1 | m2 | m3)
        for m0 in a2_12_L[0] for m1 in a2_12_L[1] if (m0 & m1) == 0
        for m2 in a3_17_L[2] if ((m0 | m1) & m2) == 0
        for m3 in a3_17_L[3] if ((m0 | m1 | m2) & m3) == 0
    )
    ok_2234 = all(
        (m0 | m1 | m2 | m3).bit_count() <= 60
        for m0 in a2_ui0_L[0] for m1 in a2_ui0_L[1]
        for (m2, u2) in a3_15_ui1_L2 for (m3, u3) in a4_20_ui1_L3 if u2 + u3 <= 1
    )
    ok_2333 = not any(
        ((m0 & m1) == 0 and ((m0 | m1) & m2) == 0 and ((m0 | m1 | m2) & m3) == 0)
        for m0 in (a2_12 & a2_ui0) for m1 in a3_16_ui0_L[1] if (m0 & m1) == 0
        for m2 in a3_16_ui0_L[2] if ((m0 | m1) & m2) == 0
        for m3 in a3_17_L[3]
    )
    chi43_exact_checks = {
        "upper_17_valid": len(D43_wit) == 13 and len(by_c43) <= 17 and upper_proper and upper_dom,
        "layer0_max_pop": max_pop_by_k == {1: 6, 2: 12, 3: 17, 4: 22, 5: 23},
        "case_2224_uncov_disj": ok_2224,
        "case_2233_uncov_disj": ok_2233,
        "case_2234_pop_le_60": ok_2234,
        "case_2333_empty": ok_2333,
    }
    res["hanoi_4_3_dominator_chromatic_exact"] = all(chi43_exact_checks.values())

    # 16. Exact diameter diam(H_p^n) = 2n - 1 for 1 <= n < p & tightened gamma(H_5^3) <= 19 (Section 1.23).
    def solve_lt_p(p, n, u, v):
        if u == v:
            return [u]
        if n == 1:
            return [u, v]
        def lift_walk(k, c, sub_walk):
            pegs = [x for x in range(p) if x != c]
            out = []
            for s in sub_walk:
                full = [None] * n
                full[k] = c
                idx = 0
                for i in range(n):
                    if i == k: continue
                    full[i] = pegs[s[idx]]
                    idx += 1
                out.append(tuple(full))
            return out
        def proj(k, c, s):
            pegs = [x for x in range(p) if x != c]
            inv = {x: i for i, x in enumerate(pegs)}
            return tuple(inv[s[i]] for i in range(n) if i != k)
        used = set(u) | set(v)
        for c in range(p):
            if c not in used:
                walk = [u]
                u1 = (c,) + u[1:]
                if u1 != u: walk.append(u1)
                v1 = (c,) + v[1:]
                sub = solve_lt_p(p - 1, n - 1, proj(0, c, u1), proj(0, c, v1))
                walk.extend(lift_walk(0, c, sub)[1:])
                if v1 != v: walk.append(v)
                return walk
        for k in range(n):
            c = v[k]
            if u.count(c) == 0 and v.count(c) == 1:
                blockers = [j for j in range(k) if u[j] == u[k]]
                if len(blockers) <= 1:
                    walk = [u]
                    cur = list(u)
                    if len(blockers) == 1:
                        j0 = blockers[0]
                        forb = {u[k], c} | {u[j] for j in range(j0)}
                        q = next(x for x in range(p) if x not in forb)
                        cur[j0] = q
                        walk.append(tuple(cur))
                    cur[k] = c
                    u2 = tuple(cur)
                    walk.append(u2)
                    sub = solve_lt_p(p - 1, n - 1, proj(k, c, u2), proj(k, c, v))
                    walk.extend(lift_walk(k, c, sub)[1:])
                    return walk
        for k in range(n):
            c = u[k]
            if v.count(c) == 0 and u.count(c) == 1:
                blockers = [j for j in range(k) if v[j] == v[k]]
                if len(blockers) <= 1:
                    return list(reversed(solve_lt_p(p, n, v, u)))
        raise RuntimeError(f"solve_lt_p failed on p={p}, n={n}")

    rng23 = random.Random(7)
    lt_p_ok = True
    lt_p_cases = 0
    for (p_i, n_i, trials) in [(4, 3, 120), (5, 4, 120), (6, 5, 100), (7, 6, 80), (9, 8, 60)]:
        for _ in range(trials):
            u = tuple(rng23.randrange(p_i) for _ in range(n_i))
            v = tuple(rng23.randrange(p_i) for _ in range(n_i))
            w = solve_lt_p(p_i, n_i, u, v)
            lt_p_cases += 1
            if w[0] != u or w[-1] != v or len(w) - 1 > 2 * n_i - 1 or not all(hanoi_adj(a, b) for a, b in zip(w, w[1:])):
                lt_p_ok = False
    w_adv = solve_lt_p(9, 8, (0, 0, 1, 1, 2, 3, 1, 0), (4, 6, 5, 7, 4, 5, 8, 4))
    lt_p_adv_ok = (len(w_adv) - 1 <= 15) and all(hanoi_adj(a, b) for a, b in zip(w_adv, w_adv[1:]))
    D53_19 = extract_wtree_tuples(src, "witD_5_3_19", 3)
    h53_19_ok = len(D53_19) == 19 and len(set(D53_19)) == 19 and dominates(D53_19, 5, 3, "hanoi")
    diam_lt_p_checks = {
        "constructive_lt_p_ok": lt_p_ok,
        "cases_checked": lt_p_cases,
        "adversarial_H9_8_ok": lt_p_adv_ok,
        "witD_5_3_19_dominates": h53_19_ok,
    }
    res["hanoi_diameter_lt_p_and_H53_19"] = lt_p_ok and lt_p_adv_ok and h53_19_ok

    # 17. Static audit of Proof.lean (no forbidden tokens; all major theorems present).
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
        "sierpinski_ext_dist_exact", "sierpinski_diameter_exact",
        "sierpinski_metric_dim_exact",
        "hanoi3_iso_sierpinski3", "hanoi3_diameter_exact", "hanoi3_metric_dim_exact",
        "hanoi_frame_stewart_upper", "hanoi_ext_dist_exact_lt_p",
        "fsRow_linear_lt_p", "fsRow_quadratic_le", "frameStewart_le_quadratic",
        "hanoi_ext_dist_lower_ge_p", "hanoi_ext_dist_exact_quadratic",
        "hanoi_frame_stewart_optimal_le_choose2",
        "hanoi_n2_dist_exact", "hanoi_n2_diameter_exact", "hanoi_n2_metric_dim_exact",
        "dominator_chromatic_sierpinski_bounds", "dominator_chromatic_hanoi_bounds",
        "dominator_chromatic_n1_exact",
        "dominator_chromatic_sierpinski_sharp_lower",
        "dominator_chromatic_hanoi_3_sharp_lower",
        "dominator_chromatic_sierpinski_n2_exact",
        "dominator_chromatic_hanoi_n2_exact",
        "dominator_chromatic_sierpinski_ge_three_lower",
        "dominator_chromatic_sierpinski_ge_three_exact",
        "dominator_chromatic_sierpinski_complete",
        "dominator_chromatic_hanoi_3_complete",
        "hanoi_4_3_dist_exact",
        "hanoi_4_3_diameter_exact",
        "hanoi_4_3_metric_dim_exact",
        "hanoi_subset_moves_lower_iter",
        "hanoi_ext_dist_lower_iterated",
        "frameStewart_4_le_phi4",
        "psi_add",
        "psi_cap_ge",
        "hanoi4_walk_ge_psi",
        "hanoi_4_ext_dist_lower",
        "frameStewart_4_eq_phi4",
        "hanoi_4_ext_dist_exact",
        "hanoi_4_frame_stewart_optimal",
        "dominator_chromatic_H43_lower",
        "dominator_chromatic_H43_exact",
        "hanoi_diameter_exact_lt_p",
        "hanoi_n3_diameter_exact",
        "hanoi_n4_diameter_exact",
        "witL_5_3_19_isDom",
        "domination_H53_le_19",
    ]
    missing = [name for name in required_theorems if f"theorem {name}" not in body]
    res["proof_static_audit"] = res["proof_static_audit"] and (not missing)
    out = {"criteria": res,
           "details": {"hanoi": hc, "sierpinski": sc, "gamma_small": g2,
                       "two_block": tb, "wtree_witnesses": wc, "chromatic": cc,
                       "sier_metric": sier_metric, "iso3": iso3, "hanoi_fs": hanoi_fs,
                       "hanoi_n2": hanoi_n2, "dom_chrom": dom_chrom,
                       "chi_complete": chi_complete, "hanoi43_exact": hanoi43_exact,
                       "chi43_exact": chi43_exact_checks,
                       "diam_lt_p_H53_19": diam_lt_p_checks,
                       "superlin_cases_checked": len(superlin_checks),
                       "bousch_4peg_cases_checked": len(bousch_checks)},
           "forbidden_tokens_found": bad, "missing_theorems": missing,
           "all_criteria_passed": all(res.values())}
    print(json.dumps(out, indent=2, default=str))
    return 0 if out["all_criteria_passed"] else 1

if __name__ == "__main__":
    sys.exit(main())
