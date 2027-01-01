"""Outward integer bounds for the sieve integral in scales.md. Python 3, no dependencies.

N is a multiple of 40000. Prefix[k][i] bounds Q times the sum of the
cellwise bounds for density k on cells with indices strictly below i.
All printed inequalities are checked using integer arithmetic.
"""

import sys

# v in units of 10^-4, floor on the lower bound in percent.
CASES = ((1151, 3), (1131, 8), (1101, 16), (1001, 32))


def certify(v_num, N=80_000):
    assert N % 40_000 == 0 and 1001 <= v_num <= 1151
    v = v_num * N // 10_000
    w = N // 4 - v // 2
    z = w - v
    u = 2 * w - N // 10_000
    b = N // 2 - 2 * v
    T = w // 2
    assert 2 * T == w and 0 < z < T < v < w < b < u
    assert 2*z > v and 2*b + u < N and 3*b < N

    # Exact exponent checks, including slack for constants and dyadic blocks.
    m = 1_000_000
    nu = (v_num - 1) * 100
    eta = 5
    assert (nu + eta) * N < v*m and w*m < (m//4 - nu//2 - eta) * N
    assert (u + v)*m < (m//2 - eta)*N
    assert 2*v*m < (m//4 - eta)*N
    assert 3*v*m < (m//2 - eta)*N
    for x, y in ((u, 2*v), (b+v, b)):
        assert x*m < (m//2 - nu - eta)*N
        assert y*m < (3*m//8 - 3*nu//4 - eta)*N
        assert (5*x+6*y)*m < 2*(2*m-eta)*N

    G = [(z, v)]
    S = [(w, b)]
    C = [(w, u)]
    E = [(z, v), (w, N+1)]  # extend past 1 to evaluate the prime atom
    # F, g, s, c, choose(g,2), choose(s,2), gc, choose(g,3), choose(g,2)c,
    # g choose(s,2), gs. Each entry lists the terms from deleting a marked label.
    other = [[], [(G, 0)], [(S, 0)], [(C, 0)], [(G, 1)], [(S, 2)],
             [(G, 3), (C, 1)], [(G, 4)], [(C, 4), (G, 6)],
             [(G, 5), (S, 10)], [(G, 2), (S, 1)]]
    atoms = [E, G, S, C] + [[] for _ in range(7)]
    n = len(other)
    # Track exactly zero or one low labels. Deleting a low label consumes one.
    terms = [[] for _ in range(2*n)]
    for j, extra in enumerate(other):
        for intervals, k in [(E, j)] + extra:
            for a, d in intervals:
                if a < T:
                    assert a == z and d > T
                    terms[n+j].append((a, T, k))
                    a = T
                for off in (0, n):
                    terms[off+j].append((a, d, k+off))
    lo = [[0]*(N+2) for _ in terms]
    hi = [[0]*(N+2) for _ in terms]
    Q = 10**12
    for i in range(z, N+1):
        for j, steps in enumerate(terms):
            atom = (j >= n) == (i < T) and any(a <= i < d for a, d in atoms[j % n])
            lower = upper = Q*N*int(atom)
            for a, d, k in steps:
                if i < a:
                    continue
                lower += lo[k][i-a] - lo[k][max(0, i+1-d)]
                upper += hi[k][i+1-a] - hi[k][max(0, i-d)]
            lo[j][i+1] = lo[j][i] + lower//(i+1)
            hi[j][i+1] = hi[j][i] + (upper+i-1)//i

    # Count balanced splits by convolution. Indices on complementary cells
    # sum to N-1. Keep a total of at most one low label across the two sides.
    Dlow = Dhigh = 0
    for i in range(u, N//2):
        j = N-1-i
        for f, g in ((0, 0), (0, n), (n, 0)):
            for a, d, sign in ((f, g, 1), (f+1, g, -1), (f, g+1, -1),
                               (f+4, g, 1), (f, g+4, 1), (f+1, g+1, 1)):
                left, right = (lo, hi) if sign > 0 else (hi, lo)
                Dlow += sign * (left[a][i+1]-left[a][i]) * (left[d][j+1]-left[d][j])
                Dhigh += sign * (right[a][i+1]-right[a][i]) * (right[d][j+1]-right[d][j])

    def values(prefix):
        return [prefix[i][N+1]-prefix[i][N] + prefix[i+n][N+1]-prefix[i+n][N]
                for i in range(n)]

    coeff = [1, -1, 0, -1, 1, 1, 1, -1, -1, -1, 0]
    triples = list(zip(values(lo), values(hi), coeff))
    lower = sum(a*(l if a > 0 else h) for l, h, a in triples)*N*Q - Dhigh
    upper = sum(a*(l if a < 0 else h) for l, h, a in triples)*N*Q - Dlow
    return lower, upper, N*Q**2


if __name__ == "__main__":
    cells = int(sys.argv[1]) if len(sys.argv) > 1 else 80_000
    for v_num, percent in CASES:
        lower, upper, den = certify(v_num, cells)
        assert 100*lower > percent*den and lower <= upper
        # At the documented resolution, also check the margin needed for
        # passage to the logarithmically weighted sum in review.md.
        if cells == 80_000:
            assert 10_000*lower > (100*percent+5)*den
            assert (100*percent+5)*999 > 100*percent*1000
        print(f"v={v_num}/10000   {lower}/{den} <= mass <= {upper}/{den}")
        print(f"   {10**6*lower//den}/10^6 <= mass <= {(10**6*upper+den-1)//den}/10^6")
