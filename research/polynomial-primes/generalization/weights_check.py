"""Finite algebra diagnostics for weights.md. No asymptotic estimates are certified."""
from fractions import Fraction
from itertools import combinations
from math import gcd, isqrt


def primes(n):
    keep = bytearray(b"\1") * (n + 1)
    keep[:2] = b"\0\0"
    for p in range(2, isqrt(n) + 1):
        if keep[p]:
            keep[p*p::p] = b"\0" * len(range(p*p, n+1, p))
    return keep


def sqfree(n):
    return all(n % (j*j) != 0 for j in range(2, isqrt(n) + 1))


def divisor_transfer():
    checks = 0
    for b in (0, 1):
        for t in range(1, 18, 1 + b):
            h = 4*t-1 if b else t
            e = 2**b
            for u in range(1, 28):
                m = u*u + h
                for d in (1, 3, 5, 15, 21, 35):
                    for j in range(1, 35):
                        # Original square and product divisibility, compared with (11).
                        original = (m % (e*e) == 0 and m//(e*e) % j == 0
                                    and m//(e*e) % d == 0 and sqfree(j)
                                    and (not b or j % 2 == 1))
                        d1 = gcd(j, d)
                        v = j//d1
                        transformed = sqfree(e*d*v) and m % (e*d*v) == 0
                        assert original == transformed, (b,t,u,d,j)
                        checks += 1
    return checks


def local():
    checks = 0
    keep = primes(73)
    for ell in range(3, len(keep)):
        if not keep[ell]:
            continue
        for b in (0, 1):
            for t in range(ell):
                h = 4*t-1 if b else t
                alpha = sum((x*x+h) % ell == 0 for x in range(ell))
                roots = {x for x in range(ell) if (x*x+b*x+t) % ell == 0}
                assert len(roots) == alpha
                u = (1-Fraction(1,ell))*(1+Fraction(alpha,ell))
                g = Fraction(2*alpha, ell+alpha)
                assert u*(1-g) == (1-Fraction(1,ell))*(1-Fraction(alpha,ell))
                for d in range(1, ell):
                    overlap = any((x+d) % ell in roots for x in roots)
                    assert overlap == ((d*d + 4*t-b*b) % ell == 0)
                    checks += 1
    return checks


def cluster(x=2048):
    keep = primes(4*x*x+4*x)
    for b in (0, 1):
        ps = [p for p in range(x, 2*x) if keep[p]]
        masks = []
        close_input_hist = [0]*41
        for p in ps:
            mask = 0
            for k in range(x, 2*x):
                mask |= keep[k*k+b*k+p] << (k-x)
            masks.append(mask)
            for d in range(1, len(close_input_hist)):
                close_input_hist[d] += (mask & (mask >> d)).bit_count()
        pairs = [(masks[i]&masks[j]).bit_count() for i,j in combinations(range(len(ps)),2)
                 if ps[j]-ps[i] <= 128]
        brute = sum((sum((m >> k)&1 for m in masks)) for k in range(x))
        assert brute == sum(m.bit_count() for m in masks)
        print(f"b={b}, X={x}, prime shifts={len(ps)}, successful (p,k)={brute}, "
              f"same p with input distance 1..40={sum(close_input_hist[1:])}, "
              f"prime pairs within 128={len(pairs)}, shared-input count sum={sum(pairs)}, "
              f"second raw moment sum={sum(n*n for n in pairs)}")


if __name__ == "__main__":
    print("Divisor identity checks", divisor_transfer())
    print("Local factors and overlap checks", local())
    cluster()
