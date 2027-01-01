"""Exact small checks for transfer.md. Run with plain Python 3, without -O."""

from collections import Counter
from fractions import Fraction
from itertools import combinations, product
from math import gcd, prod


def divisors_and_primes(limit):
    divisors = [[] for _ in range(limit + 1)]
    primes = [[] for _ in range(limit + 1)]
    for d in range(1, limit + 1):
        prime = d > 1 and len(divisors[d]) == 1
        for m in range(d, limit + 1, d):
            divisors[m].append(d)
            if prime:
                primes[m].append(d)
    return divisors, primes


def balanced(limit=12000, Z=7, V=13):
    """Check the three branches for every divisor and choice of zero to two marks.

    Squarefree k is imposed only at the second expansion. Keep small square
    divisors of q, which test the effect of the cross-coprimality condition.
    The arbitrary divisor cutoff is tested one divisor at a time.
    """
    divisors, primes = divisors_and_primes(2 * limit)
    sf = [all(n % (p * p) for p in ps) for n, ps in enumerate(primes)]
    mu = [(-1) ** len(ps) * squarefree for ps, squarefree in zip(primes, sf)]
    small = [[d for d in ds if sf[d] and all(p < Z for p in primes[d])]
             for ds in divisors]
    counter = Counter()
    failures_if_gcd_dropped = 0
    for e in (1, 2):
        for q in range(1, limit + 1, e):
            if any(q % (p * p) == 0 for p in primes[q] if p >= Z):
                continue
            gap = [p for p in primes[q] if Z <= p < V]
            for size in range(min(2, len(gap)) + 1):
                for marks in combinations(gap, size):
                    r = min(marks, default=1)
                    R = prod(marks)
                    for divisor in divisors[q]:
                        R1 = gcd(divisor, R)
                        R2 = R // R1
                        k, n = divisor // R1, (q // divisor) // R2
                        result, loose = 0, 0
                        for d2 in small[n]:
                            if r * d2 > V:
                                value = mu[d2] * (len(small[k]) == 1)
                                result += value
                                loose += value
                                counter[e, "first", size] += 1
                                continue
                            for d1 in small[k]:
                                l = k // d1
                                d0 = e * R * d1 * d2
                                value = mu[d1] * mu[d2] * sf[d0 * l]
                                result += value
                                if r * d1 * d2 <= V:
                                    assert d0 <= e * V**2
                                    assert d0 * l == e * R2 * d2 * divisor
                                    counter[e, "short", size] += 1
                                    loose += value
                                    continue
                                if not sf[d1 * d2]:
                                    assert not value
                                    continue
                                t = r
                                for p in primes[d1 * d2]:
                                    t *= p
                                    if t > V:
                                        break
                                assert V < t < V * Z and t // p <= V
                                t1, t2 = gcd(d1, t), gcd(d2, t)
                                assert t == r * t1 * t2
                                u1, u2 = d1 // t1, d2 // t2
                                assert r * t2 <= V // u2
                                assert p < min(primes[u1 * u2], default=limit + 1)
                                other = (R // r) * u1 * u2 * l
                                assert q == t * other * (n // d2)
                                separated = mu[d1] * mu[d2] * sf[t] * sf[other]
                                assert value == separated * sum(mu[a] for a in divisors[gcd(t, l)])
                                loose += separated
                                counter[e, "second", size] += 1
                        assert result == (len(small[q]) == 1), (e, q, marks, divisor)
                        failures_if_gcd_dropped += loose != result
    assert all(counter[key] for key in product((1, 2), ("first", "short", "second"), range(3)))
    assert failures_if_gcd_dropped
    print("Balanced branch terms", sum(counter.values()), "across", len(counter), "categories")
    print("Wrong answers if cross-gcd is omitted", failures_if_gcd_dropped)


def counterexamples():
    d1, D1, D2, b, bp, ell, u, n, root = 994, 512, 256, 503, 499, 2012, 250, 12, 4096
    assert (b * bp * u**2) % ell == 0 and 2 * b * u % ell == 0
    assert (2 * bp * u - n) % ell == 0
    test = Fraction(n * d1 * b, root * ell)**2
    ratio = Fraction(n * D1 * D2, root * ell)
    assert Fraction(1, 2) < test < 1 and Fraction(1, 8) < ratio < Fraction(1, 4)
    print("GMPP transformed test argument and support ratio", test, ratio)
    f, g = (2, 1, 1), (1, 0, 1)
    for a, b, c in (f, g):
        assert a * c - b*b == 1 and (a + 4 * b + 4 * c) % 5 == 0
    x, y, z = (f[i-2] * g[i-1] - f[i-1] * g[i-2] for i in range(3))
    assert (x, y, z) == (1, -1, -1)
    assert (y*y - 2*x*z) % 5 == 3 and (y*y - 4*x*z) % 5 == 0
    print("GM printed and corrected quartics", y*y - 2*x*z, y*y - 4*x*z)


if __name__ == "__main__":
    counterexamples()
    balanced()
