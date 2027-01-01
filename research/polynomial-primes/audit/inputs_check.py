"""Independent arithmetic checks for inputs.md. No external data or packages."""
from fractions import Fraction as F
from math import gcd, prod


def factors(a):
    p = 2
    while p * p <= a:
        while a % p == 0:
            yield p
            a //= p
        p += 1
    if a > 1:
        yield a


def support_counterexample():
    # GMPP (5.17), ell after the change of variables ell <- 4 ell.
    S, D1, D2, d, b, bp = 4096, 512, 256, 994, 503, 499
    ell, u, n, m = 4*b, 250, 12, 0
    assert D1 < d < 2*D1 and D2 < bp < b < 2*D2
    fac = list(factors(d*b*bp))
    assert len(fac) == len(set(fac))
    assert ell * S <= D1 * D2**2
    assert (m - b*bp*u**2) % ell == 0
    assert (n - 2*bp*u) % ell == 0 and (2*b*u) % ell == 0
    z = F(n*d*b, S*ell)**2
    ratio = F(n*D1*D2, S*ell)
    assert F(1, 2) < z < 1 and F(1, 8) < ratio < F(1, 4)
    assert 4*S*ell < (ell-n)*D1*D2  # No alternative representative enters.
    print(f"GMPP (5.17) omitted support: f argument {z}, scaled |n| {ratio}.")


def slacks():
    # delta in (0,1/500), nu in [-delta/40,delta/40] eventually.
    # Compare exponents before fixed dyadic and denominator factors.
    delta = F(1, 500)
    eta, nu = delta/10, delta/40
    x, y = F(39, 100), F(34, 100)
    assert F(1, 2) - nu - eta > x
    assert F(3, 8) - 3*nu/4 - eta > y
    assert 2 - eta - 5*x/2 - 3*y == F(3, 625)
    assert delta/4 - nu - eta == delta/8
    assert 3*delta/4 - nu/2 - eta == 51*delta/80
    assert F(3, 8) + delta/2 < F(38, 100)
    assert F(38, 100) + delta/4 < x and F(1, 3) < y
    assert x+y+eta/100 < F(4, 5)
    print("Type I and II exponent margins checked.")


def band_sieve():
    # In a full square of side jr, test the local sieve's CRT main term.
    cases = 0
    for j in range(1, 32):
        ps = list(factors(j))
        if len(ps) != len(set(ps)):
            continue
        expected_classes = prod(2*p-2 for p in ps)
        for r in (3, 5, 7, 11, 13):
            if gcd(r, j) != 1:
                continue
            count = 0
            for k in range(j*r):
                for n in range((-k*k) % r, j*r, r):
                    count += ((n+k)*(n+k*k)) % j == 0
            assert count == r*expected_classes
            cases += 1
    print(f"Endpoint sieve local density and complete periods: {cases} cases.")


def signed_transfer():
    # Check all three rough transfers on every integer, including products
    # with repeated factors, with signed marks and an explicit sentinel.
    limit, V, Z = 7500, 5, 13
    sentinel = limit+1
    cases = 0
    for q in range(1, limit+1, 2):
        ps = set(factors(q))
        eligible = sorted(p for p in ps if p >= Z)
        small = sorted(p for p in ps if p < Z)
        ds = [(1, 1, sentinel, 1)]
        for p in small:
            ds.extend([(d*p, -mu, min(p, lo), p) for d, mu, lo, hi in ds])
        one = sum((-1)**(p//2) for p in eligible if p < 80)
        two = sum((-1)**(p//2 + t//3) for p in eligible for t in eligible
                  if p != t and p < 80 and t < 50)
        small_terms = sum(mu for d, mu, _, _ in ds if d <= V)
        large_terms = 0
        for u, mu, _, hi in ds:
            if not (V < u <= V*Z and u//hi <= V):
                continue
            for dp, mup, lo, _ in ds:
                if lo > hi and q % (u*dp) == 0:
                    large_terms += mu*mup
        for coef in (1, one, two):
            assert (small_terms + large_terms)*coef == (not small)*coef
            cases += 1
    print(f"Signed sieve and sentinel identities: {cases} cases.")


def root_swap():
    # A possible extension in inputs.md, including non-coprime d and D.
    cases = 0
    for D in (3, 5, 7, 15, 21, 35):
        for d in range(1, 22):
            modulus = d*D
            masses = {}
            for x in range(modulus):
                masses[(x % D, x*x % modulus)] = masses.get((x % D, x*x % modulus), 0)+1
            for (a, t), v in masses.items():
                for b in range(D):
                    if b != a and (b*b-a*a) % D == 0:
                        assert masses.get((b, t), 0) == v
                        cases += 1
    print(f"Optional extension, signed complete sums by root class: {cases} cases.")


def reciprocity_phase():
    # Exact rational identity before and after shifted Gauss reciprocity.
    cases = 0
    for D in (1, 3, 7, 15):
        for a in range(D):
            for Q in (6, 11, 15, 22):
                for ell in (-7, -2, 1, 2, 5):
                    for s in range(-12, 13):
                        diff = F(a*s,D*Q)-F(ell*a*a,Q)
                        assert diff+F((s-2*ell*D*a)**2,4*ell*D**2*Q) == F(s*s,4*ell*D**2*Q)
                        cases += 1
    print(f"Optional extension, shifted Gauss phase: {cases} cases.")


if __name__ == "__main__":
    support_counterexample()
    slacks()
    band_sieve()
    signed_transfer()
    root_swap()
    reciprocity_phase()
    print("Finite identities only. No asymptotic estimate is established by this script.")
