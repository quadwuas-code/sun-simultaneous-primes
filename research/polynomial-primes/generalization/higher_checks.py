"""Finite checks for higher.md. Uses only the Python standard library."""
from cmath import exp, pi
from fractions import Fraction as F
from math import gcd, prod
from random import Random


def primes_before(n):
    return [p for p in range(2, n + 1) if all(p % a for a in range(2, p))]


def h(p, x):
    return F(1 - p * int(x % p == 0), p - 1)


def mean(values):
    values = list(values)
    return sum(values, F(0)) / len(values)


def check_ap():
    """Surviving reduced denominators in the top model."""
    Q = 17
    primes = primes_before(Q)
    squarefree = [d for d in range(1, Q + 1) if all(d % (p*p) for p in primes)]
    matches = 0
    for q in range(1, Q + 1):
        phi = sum(gcd(b, q) == 1 for b in range(q))
        for a in range(q):
            total = 0
            for d in squarefree:
                local = mean(prod(h(p, a + q*t) for p in primes if d % p == 0)
                             for t in range(d))
                assert local == (prod(h(p, a) for p in primes if d % p == 0)
                                 if q % d == 0 else 0)
                total += local
            assert total == F(q * int(gcd(a, q) == 1), phi)
            matches += 1
    return matches


def check_local():
    """Ramanujan expansion of the local tuple law and prime-column mean."""
    choices = [(lambda k: k**2, lambda k: k),
               (lambda k: k**3, lambda k: k**2),
               (lambda k: 2*k**4 - k, lambda k: -k**3, lambda k: 2*k**3 + k)]
    matches = 0
    for p in primes_before(29):
        for polynomials in choices:
            for n in range(p):
                vals = [tuple(n + f(k) for f in polynomials) for k in range(p)]
                nu = sum(any(x % p == 0 for x in row) for row in vals)
                direct = F(p - nu, p) * F(p, p-1)**len(polynomials)
                expanded = sum(
                    mean(prod(h(p, x) for i, x in enumerate(row) if mask >> i & 1)
                         for row in vals)
                    for mask in range(1 << len(polynomials)))
                assert direct == expanded
                matches += 1
        for f in [lambda k: k**3, lambda k: k**4-k, lambda k: 2*k**3+1]:
            rho = sum(f(k) % p == 0 for k in range(p))
            unit_avg = mean(1 + h(p, n + f(k)) for n in range(1, p) for k in range(p))
            assert unit_avg == 1 + F(rho - 1, (p-1)**2)
            matches += 1
    return matches


def check_differences():
    """Small disjoint-support and overlapping examples, including complex signs."""
    rng = Random(20270101)
    def weight():
        return complex(rng.randrange(-2, 3), rng.randrange(-2, 3))
    matches = 0
    for degree in (2, 3, 4):
        for H in (7, 90, 600):
            X, W = 6, 4
            K = range(X+1, 2*X+1)
            rows = range(H+1, 2*H+1)
            top = lambda k: k**degree + k
            low = lambda k: k**(degree-1)
            lam = {n: weight() for n in rows}
            g = {n+low(k): weight() for n in rows for k in K}
            def A(j, k):
                n = j-top(k)
                return lam[n] * g[n+low(k)] if k in K and n in lam else 0
            # Evaluate the squared norm of the short average before expansion.
            js = {top(k)+n for n in rows for k in K}
            left = sum(abs(sum(A(j, k+t) for t in range(1, W+1)))**2
                       for k in range(X+1-W, 2*X) for j in js)
            right = 0
            for r in range(1-W, W):
                inner = 0
                for k in K:
                    if k+r not in K:
                        continue
                    D = top(k+r)-top(k)
                    for n in rows:
                        if n-D in lam:
                            inner += (lam[n]*g[n+low(k)] *
                                      (lam[n-D]*g[n-D+low(k+r)]).conjugate())
                right += (W-abs(r))*inner
            assert abs(left-right) < 1e-6
            matches += 1
    return matches


def check_fourier():
    """Test the truncated autocorrelation identity behind (8), with signed phases."""
    rng = Random(19)
    matches = 0
    for H in (3, 130, 450):
        X = 5
        K = range(X+1, 2*X+1)
        f = lambda k: k**3 - k
        u = lambda k: exp(2j*pi*k*k/7)
        lam = {n: complex(rng.randrange(-2, 3), rng.randrange(-2, 3))
               for n in range(H, 2*H)}
        N = 3001
        R = max(abs(a-b) for a in K for b in K if abs(f(a)-f(b)) < H)
        c = {}
        for k in K:
            for n, z in lam.items():
                c[n+f(k)] = c.get(n+f(k), 0) + u(k)*z
        left = sum(abs(z)**2 for z in c.values())
        right = 0
        for t in range(N):
            arg = 2j*pi*t/N
            T = sum(u(a)*u(b).conjugate()*exp(arg*(f(a)-f(b)))
                    for a in K for b in K if abs(a-b) <= R)
            right += T * abs(sum(z*exp(arg*n) for n, z in lam.items()))**2
        assert abs(left-right/N) < 1e-6
        matches += 1
    return matches


if __name__ == "__main__":
    for check in [check_ap, check_local, check_differences, check_fourier]:
        print(f"{check.__name__} passed {check()} cases")
