"""Finite checks for structure.md. Standard library only, run without -O."""
from fractions import Fraction
from itertools import product
from math import gcd, prod


def roots(a, b, c, p):
    return sum((a*x*x + 2*b*x + c) % p == 0 for x in range(p))


def survives(a, b, c, s, x, y, p):
    w = ((x*y - 1) * pow(s, -1, p)) % p
    d = a*x*x + 2*b*x*s + c*s*s
    q = a*w*w + 2*b*w*y + c*y*y
    return gcd(d*q, p) == 1


def local_test():
    tests = 0
    for p in (3, 5, 7, 11):
        for a, b, c in product(range(p), repeat=3):
            if not (a or b or c):
                continue
            h = a*c - b*b
            e = roots(1, 0, h, p)
            ea = roots(a, b, c, p)
            assert ea == e - int(a == 0)
            for s in range(1, p):
                count = sum(survives(a, b, c, s, x, y, p)
                            for x, y in product(range(p), repeat=2))
                assert count == (p-e)*(p-ea) > 0
                tests += 1
    return tests


def joint_test():
    # One full period of the inverse condition and several local sieves.
    tests = 0
    for a, b, c in ((1, 0, 45), (9, 3, 14), (10, 1, 11), (15, 0, 23)):
        assert gcd(a, 2*b, c) == 1
        for s in (-16, -7, 8, 9, 15, 25):
            primes = [p for p in (3, 5, 7) if s % p]
            j = prod(primes)
            r = abs(s)
            count = 0
            for x in range(r*j):
                if gcd(x, r) != 1:
                    continue
                for y in range(pow(x, -1, r), r*j, r):
                    count += survives(a, b, c, s, x, y, j)
            h = a*c-b*b
            phi = sum(gcd(x, r) == 1 for x in range(r))
            assert count == phi*prod((p-roots(1, 0, h, p)) *
                                     (p-roots(a, b, c, p)) for p in primes)
            tests += 1
    return tests


def conductor_test():
    # Test the weighted local identities before passing to an infinite sum.
    tests = 0
    for p in (2, 3, 5, 7):
        for h in (1, 2, 3, 4, 7, 8, 16, 49, 625, 900, p**6, p**7, 3*p**8):
            e = roots(1, 0, h, p)
            unit = (p != 2 and h % p != 0)
            ratio = Fraction(p-e+1, p-e) if p != 2 and e else 1
            prev = list(range(1))
            partial = Fraction(1)
            m = 1
            for depth in range(1, 9):
                prev = [b + t*m for b in prev for t in range(p)
                        if ((b+t*m)**2+h) % (p*m) == 0]
                m *= p
                primitive = sum(gcd(m, 2*b, (b*b+h)//m) == 1 for b in prev)
                partial += ratio * Fraction(primitive, m)
                if not unit:
                    lifted = sum(((b+t*m)**2+h) % (m*p) == 0
                                 for b in prev for t in range(p))
                    tail = ratio * Fraction(lifted, m*p)
                else:
                    tail = ratio * Fraction(e, m*(p-1))
                assert partial + tail == (Fraction(3, 2) if p == 2
                                          else Fraction(p, p-e))
                tests += 1
    return tests


def obstruction_test():
    tests = 0
    for primes in ((3, 5), (3, 7, 11), (5, 7, 13), (3, 5, 7, 11)):
        modulus = prod(primes)
        for a, b, c in product((1, 2, 3, 15, 21, 35), (0, 1), (-5, 0, 11)):
            for scale in (1, 4):
                A = scale * a
                for offset in (0, 1, 7, 13):
                    def poly(k):
                        return A*(k*k + b*k + c) + offset
                    actual = sum(poly(k) % modulus == 0 for k in range(modulus))
                    assert actual <= gcd(A, modulus)*2**len(primes)
                    tests += 1
    return tests


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions must be enabled.")
    print("Prime local tests", local_test())
    print("Joint complete-period tests", joint_test())
    print("Prime-power identities", conductor_test())
    print("Quadratic obstruction tests", obstruction_test())
