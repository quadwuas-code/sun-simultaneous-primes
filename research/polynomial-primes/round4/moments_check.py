"""Exact checks for the algebra of moments.md. Pure Python 3, standard library."""

from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations
from math import gcd, isqrt, prod


def prime_factors(n):
    f = []
    p = 2
    while p * p <= n:
        while n % p == 0:
            f.append(p)
            n //= p
        p += 1
    if n > 1:
        f.append(n)
    return tuple(f)


@lru_cache(None)
def divisors(n):
    return [i for i in range(1, n + 1) if not n % i]


@lru_cache(None)
def roots(m):
    v = [0] * m
    for i in range(m):
        v[(i * i) % m] += 1
    return tuple(v)


@lru_cache(None)
def kernel(r, t):
    # K_r via Mobius inversion of (5).
    return roots(r)[t] - sum(kernel(d, t % d) for d in divisors(r) if d != r)


def test_scale():
    count = 0
    for p in range(3, 100, 2):
        h = 4 * p - 1
        for r in range(1, 201):
            m = r * r + h
            for d in (1, 3, 5, 7, 15, 21):
                assert (m % (2 * d) == 0) == (m % (4 * d) == 0 and m % 8 == 4)
            if r % 2:
                k, q = (r + 1) // 2, m // 4
                n = p - k
                assert q == n + k * k and q % 2
                for D in (1, 3, 5, 15, 21):
                    assert (r % D == 0) == ((4 * q - h) % D == 0)
            count += 1
    return count


def test_local():
    count = 0
    for r in list(range(1, 90)) + [121, 125, 128, 169]:
        units = [t for t in range(r) if gcd(t, r) == 1]
        f = prime_factors(r)
        mean = Q(sum(kernel(r, (1 + 4 * (b - a)) % r)
                     for a in units for b in units), len(units) ** 2)
        twos = f.count(2)
        odd = [p for p in f if p > 2]
        expected = Q({0: 1, 1: 0, 2: 1, 3: 2}.get(twos, 0))
        if len(set(odd)) != len(odd):
            expected = Q(0)
        expected /= prod((p - 1) ** 2 for p in odd)
        assert mean == expected, (r, mean, expected)
        count += 1
        if odd and len(set(f)) == 1:
            p = odd[0]
            counts = {}
            for a in units:
                for b in units:
                    t = 1 + 4 * (b - a)
                    if not t % p:
                        i = (a % p, b % p)
                        counts[i] = counts.get(i, 0) + kernel(r, t % r)
            assert len(counts) == p - 2
            assert all(v == 0 for v in counts.values())
            count += len(counts)
    return count


def test_progressions():
    # Model class mean at 4q-h, for q odd, d|q, 4q=h (mod D).
    count = 0
    for p in (3, 5, 7, 11):
        h = 4 * p - 1
        for D in (1, 3, 5):
            if gcd(p * h, D) != 1:
                continue
            for d in (1, 3, 5, 7, 15):
                if gcd(d, D) != 1:
                    continue
                x = next(t for t in range(8 * d * D)
                         if t % 8 == 1 and (t + h) % d == 0 and t % D == 0)
                for R in (1, 3, 4, 8, 21, 60, 128):
                    lhs = sum(kernel(r, x % r) for r in divisors(8 * d * D) if r <= R)
                    rhs = sum(c * kernel(s, (-h) % s)
                              for j, c in enumerate((1, 0, 1, 2))
                              for s in divisors(d) if (s << j) <= R)
                    assert lhs == rhs
                    if R >= 8 * d:
                        assert lhs == 4 * roots(d)[(-h) % d]
                    if D == 1:
                        on_2d = sum(kernel(r, (-h) % r) for r in divisors(2 * d) if r <= R)
                        diff = 4 * on_2d - lhs
                        assert diff == sum((3 - (4 * s <= R) - 2 * (8 * s <= R))
                                           * kernel(s, (-h) % s)
                                           for s in divisors(d) if R / 8 < s <= R)
                    count += 1
    return count


def test_prefix():
    factors = (3, 5, 7, 11, 13, 17, 19, 23)
    count = 0
    for j in range(1, len(factors) + 1):
        for f in combinations(factors, j):
            for V in (1, 5, 12, 22, 79, 120, 300):
                if prod(f) <= V:
                    continue
                choices = []
                for i in range(1, len(f) + 1):
                    for a in combinations(f, i):
                        b = tuple(p for p in f if p not in a)
                        u = prod(a)
                        if u // a[-1] <= V < u and (not b or b[0] > a[-1]):
                            assert u <= V * 24
                            choices.append(a)
                assert len(choices) == 1 and f[:len(choices[0])] == choices[0]
                count += 1
    return count


def test_signed_weights():
    count = 0
    for j in range(1, 11):
        f = (3, 5, 7, 11, 13, 17, 19, 23, 29, 31)[:j]
        q = prod(f)
        # Regard the log-prime weights as independent formal variables.
        coeff = [0] * j
        marked = 0
        for mask in range(1, 1 << j):
            d = prod(p for i, p in enumerate(f) if (mask >> i) & 1)
            if d > isqrt(q):
                continue
            a = mask.bit_count()
            for i in range(j):
                coeff[i] -= (-1) ** (j - a if mask & (1 << i) else a)
            if a == 1:
                marked += 1
        assert coeff == [int(j > 1)] * j
        assert 1 - marked <= (j == 1)
        if j == 2:
            assert 1 - marked == 0
        if j == 3:
            assert 1 - marked >= -2
        count += 1
    vertices = [(Q(1, 4), Q(1, 4)), (Q(1, 4), Q(3, 8)), (Q(1, 3), Q(1, 3))]
    area = (Q(1, 3) - Q(1, 4)) * (Q(3, 8) - Q(1, 4)) / 2
    minimum = min(s * t * (1 - s - t) for s, t in vertices)
    assert area == Q(1, 192) and minimum == Q(1, 32)
    assert 1 - 2 * area / minimum == Q(2, 3)
    assert Q(39, 100) * Q(5, 2) + 3 * Q(34, 100) == Q(1995, 1000)
    return count


if __name__ == "__main__":
    for test in (test_scale, test_local, test_progressions, test_prefix, test_signed_weights):
        print(f"{test.__name__} passed, {test()} cases")
    print("Exact area and local constant identities verified. No asymptotic estimates checked.")
