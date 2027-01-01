"""Independent rational enclosure by exact prime-category counts.

Run with Python 3.10+ and assertions enabled. No external libraries.
Optional argument is a positive multiple of 40000 for the mesh size.
"""

from fractions import Fraction
from itertools import product
from math import comb
import sys


PREC = 10**12
ROWS = ((385, 30), (387, 80), (390, 160), (400, 320))


def exponents(beta):
    # Units of 10^-6. Parameters start from the claimed output exponent.
    m, eta = 10**6, 5
    nu = m // 2 - 1000 * beta
    v = nu + 100
    w, b = m // 4 - v // 2, m // 2 - 2 * v
    u, z = 2 * w - 100, w - v
    assert 0 < z < w // 2 < v < w < b < u
    assert 2*z > v and v + z == w and 2*w > u and 2*b + u < m
    margins = [v - nu - eta, m // 4 - nu // 2 - eta - w,
               m // 2 - eta - max(3*v, u+v), m // 4 - eta - 2*v,
               740000 - m // 2 - 2*v]
    for x, y in ((u, 2*v), (v+b, b)):
        margins += [m//2-nu-eta-x, 3*m//8-3*nu//4-eta-y,
                    2*m-eta-5*x//2-3*y]
    assert min(margins) > 0 and 6*(nu + 2*eta) < m
    return (z, w//2, v, w, b, u), min(margins)


def poly(g):
    return 1 - g + comb(g, 2)


def unbalanced(profile):
    j, k, s, c1, _ = profile
    g, c = j + k, c1 + s
    return poly(g)*(1-c) - comb(g, 3) + (1-g)*comb(s, 2)


def density(profile, bands, parents, N, up):
    # Return the first cell index, the cell bounds, and a bound at t=1.
    left = sum(n*a for n, (a, b) in zip(profile, bands))
    right = min(N, sum(n*b for n, (a, b) in zip(profile, bands)))
    if sum(profile) == 1:
        p = PREC*N
        if up:
            values = [(p+i-1)//i for i in range(left, right)]
        else:
            values = [p//(i+1) for i in range(left, right)]
        return left, values, PREC*profile[-1]

    # Numerators at all grid vertices, including both boundaries.
    # For a fixed category, a translated window sum is affine in the
    # fractional cell position, even at a support cutoff after zero padding.
    sums = [0]*(right-left+1)
    for j, (a, b) in enumerate(bands):
        if profile[j] == 0:
            continue
        smaller = list(profile)
        smaller[j] -= 1
        start, pre = parents[tuple(smaller)]
        assert left == start + a
        end = len(pre) - 1
        length = b-a
        for i in range(len(sums)):
            sums[i] += pre[min(end, i)] - pre[max(0, i-length)]
    if up:
        vertices = [(v+t-1)//t for t, v in enumerate(sums, left)]
        combine = max
    else:
        vertices = [v//t for t, v in enumerate(sums, left)]
        combine = min
    # An affine function divided by a positive affine function is monotone.
    cells = [combine(a, b) for a, b in zip(vertices, vertices[1:])]
    return left, cells, vertices[-1] if right == N else 0


def side(bands, N, up):
    u = bands[-1][0]
    lengths = [2] + [(N-1)//a + 1 for a, b in bands[1:]]
    profiles = [p for p in product(*(range(t) for t in lengths))
                if sum(p) and sum(x*a for x, (a, b) in zip(p, bands)) < N]
    parents, full, parts = {}, {}, {}
    for size in range(1, 1 + max(map(sum, profiles))):
        current = {}
        for p in profiles:
            if sum(p) != size:
                continue
            start, vals, full[p] = density(p, bands, parents, N, up)
            pre = [0]
            for x in vals:
                pre.append(pre[-1]+x)
            current[p] = start, pre
            lo, hi = max(u, start), min(N-u, start+len(vals))
            if lo < hi:
                key = p[0], p[0]+p[1]  # number in J and number in G
                if key not in parts:
                    parts[key] = [0]*(N-2*u)
                acc = parts[key]
                for i in range(lo, hi):
                    acc[i-u] += vals[i-start]
        parents = current

    split = 0
    for (j, g), a in parts.items():
        for (k, h), b in parts.items():
            if j+k > 1 or poly(g+h) == 0:
                continue
            split += poly(g+h) * sum(a[i]*b[-1-i] for i in range(N//2-u))
    return full, split


def check(beta, kappa, N):
    cuts, margin = exponents(beta)
    assert all(t*N % 10**6 == 0 for t in cuts)
    z, T, v, w, b, u = [t*N//10**6 for t in cuts]
    bands = ((z, T), (T, v), (w, b), (b, u), (u, N+1))
    low, dlow = side(bands, N, False)
    high, dhigh = side(bands, N, True)
    assert dlow <= dhigh and low.keys() == high.keys()
    lower, upper = -dhigh, -dlow
    for p in low:
        assert 0 <= low[p] <= high[p]
        c = unbalanced(p)*N*PREC
        lower += min(c*low[p], c*high[p])
        upper += max(c*low[p], c*high[p])
    den = N*PREC**2
    assert lower <= upper and 2000*lower > (2*kappa+1)*den
    assert (2*kappa+1)*999 > 2*kappa*1000
    print(f'beta={beta}/1000   positive-volume profiles through t=1: {len(low)}'
          f'   minimum transfer margin: {margin}/10^6')
    print(f'{lower}/{den} <= mass <= {upper}/{den}')
    print(f'{lower*10**8//den}/10^8 <= mass <= {(upper*10**8+den-1)//den}/10^8')


def continuation():
    a = Fraction(1, 4) - Fraction(1, 500)
    triples = (1-3*a)**2/(12*a*a*(1-2*a))
    quads = (1-4*a)**3/(144*a**4)
    lower = 1 - 2*triples - 3*quads
    assert lower > Fraction(16, 25)
    print(f'Continuation integral >= {lower} > 16/25 before endpoint subtraction.')


if __name__ == '__main__':
    N = int(sys.argv[1]) if len(sys.argv)>1 else 40000
    assert N > 0 and N % 40000 == 0
    for row in ROWS:
        check(*row, N)
    continuation()
