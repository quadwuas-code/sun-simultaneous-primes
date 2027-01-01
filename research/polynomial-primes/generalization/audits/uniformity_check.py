"""Exact finite checks for the signed-model audit. Run with assertions enabled."""

from fractions import Fraction
from functools import cache
from itertools import combinations
from math import gcd, lcm, prod


@cache
def factor(n):
    out = []
    p = 2
    while p * p <= n:
        e = 0
        while n % p == 0:
            n //= p
            e += 1
        if e:
            out.append((p, e))
        p += 1
    if n > 1:
        out.append((n, 1))
    return tuple(out)


def divisors(n):
    return [i for i in range(1, n + 1) if n % i == 0]


def mu(n):
    f = factor(n)
    return 0 if any(e > 1 for _, e in f) else (-1) ** len(f)


def phi(n):
    return prod(p ** (e - 1) * (p - 1) for p, e in factor(n))


@cache
def kernel(r):
    # Sum K_d(v) over d | r equals the number of roots of x^2 = v mod r.
    # Directly count all roots then invert this relation on the divisor poset.
    out = [0] * r
    for x in range(r):
        out[x * x % r] += 1
    for d in divisors(r)[:-1]:
        sub = kernel(d)
        for v in range(r):
            out[v] -= sub[v % d]
    return tuple(out)


@cache
def legendre(v, p):
    return 0 if v % p == 0 else (1 if pow(v, (p - 1) // 2, p) == 1 else -1)


def jacobi(v, n):
    return prod(legendre(v, p) ** e for p, e in factor(n))


@cache
def chi2(q, kind):
    # kind 1, -4, 8, -8 indexes the four real characters of the 2-adic units.
    a = (-1) ** ((q - 1) // 2)
    b = (-1) ** ((q * q - 1) // 8)
    return {1: 1, -4: a, 8: b, -8: a * b}[kind]


def expected_twist(j, h, r, rad, kind):
    result = Fraction(1)
    for p, e in factor(r):
        if p == 2:
            if j == 4:
                if kind != 1 or e > 3:
                    return 0
                result *= (1, 0, 1, 2)[e]
            else:
                if 2**e != abs(kind) or (h % 2 and e == 3):
                    return 0
                result *= chi2(h if h % 2 else h + 1, kind)
        elif e > 1:
            return 0
        elif rad % p == 0:
            if h % p:
                result *= Fraction(-1, p - 1)
        else:
            result *= Fraction(-legendre(-h, p), p - 1)
    return result


def check_twists():
    count = 0
    for r in (*range(1, 97), 105, 120, 168, 192, 240, 252, 280, 315):
        units = [a for a in range(1, r + 1) if gcd(a, r) == 1]
        ker = kernel(r)
        for rad in divisors(r):
            if rad % 2 == 0 or not mu(rad):
                continue
            for kind in (1, -4, 8, -8):
                if r % abs(kind):
                    continue
                def character(q):
                    return chi2(q, kind) * jacobi(q, rad)

                weights = tuple((q, character(q)) for q in units)
                for j in (1, 4):
                    for h in range(1, lcm(r, 8 if j == 4 else 1) + 1, 1):
                        if j == 4 and h % 8 != 3:
                            continue
                        expected = expected_twist(j, h, r, rad, kind)
                        for v in set((1, units[-1], units[len(units) // 3])):
                            actual = sum(sign * ker[(j * q * v - h) % r]
                                         for q, sign in weights)
                            assert actual == len(units) * expected * character(v), (
                                j, h, r, rad, kind, v, actual, expected)
                            count += 1
    return count


def check_progressions():
    count = 0
    for m in range(1, 40, 2):
        if not mu(m):
            continue
        for r in range(1, 81):
            d = r
            while d % 2 == 0:
                d //= 2
            i = (r // d).bit_length() - 1
            for j in (1, 4):
                for h in range(1, 33):
                    if j == 4 and h % 8 != 3:
                        continue
                    ker = kernel(r)
                    total = sum(ker[(j * m * (2 * k + 1) - h) % r] for k in range(r))
                    c = (1, 0, 1, 2)[i] if j == 4 and i <= 3 else int(i == 0)
                    assert total == r * c * jacobi(-h, d) * int(m % d == 0)
                    count += 1
    return count


def check_orthogonality():
    count = 0
    indices = [n for n in range(1, 42, 2) if mu(n)]
    for d, e in combinations(indices, 2):
        for a, b in ((1, 0), (8, 3)):
            assert sum(jacobi(-(a * k + b), d * e) for k in range(lcm(d, e))) == 0
            count += 1
    return count


def check_series():
    count = 0
    for n in range(1, 401, 2):
        coeff = sum(Fraction(mu(d), phi(d) * (n // d)) for d in divisors(n))
        expected = prod(Fraction(-1, p ** e * (p - 1)) for p, e in factor(n))
        assert coeff == expected
        count += 1
    return count


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run Python without -O")
    print(check_twists(), "unit means including all real twists on the test moduli")
    print(check_progressions(), "odd progression kernel means")
    print(check_orthogonality(), "complete period Jacobi cross terms")
    print(check_series(), "odd Euler product coefficients")
