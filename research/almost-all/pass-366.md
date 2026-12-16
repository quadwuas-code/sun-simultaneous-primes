# A366: An integer replay and a large common-divisor price on the signed residual

**R60 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 360](handoff-360.md), [A365](pass-365.md). Separate classical comparisons; no new prescribed start.

## A1. Directed-integer audit of the large-mark certificate

No change to [A365](pass-365.md)'s failed gate or list. Here is an independent check of its 1200 by 400 rectangle sum without floating-point logs. Use exact integers, $S=10^{18}$, $F=100000$, $D_0'=3840000$ (called D below), and $\operatorname{up}(a,b)=\lceil a/b\rceil$.

```text
Log(z):
    p = up(z*S,F); u = 1
    for w = 1,3,...,43:
        u += up(2*p,w)
        p = up(p*z*z,F*F)
    return u

Q2 = Log(up(F,3)); total = 0; cells = 0
for i = 0,...,1199:
    H = 1600*(i+1)
    for j = 0,...,399:
        T = D-(i+1)*(j+1); b = T-H
        m = min(H,D-i*j-3200*i)
        if m <= 76800: continue
        assert 10*(b-m) > 3*D
        a = m*(b-76800); c = 76800*(b-m); k = 0
        while a >= 2*c: k += 1; c *= 2
        q = k*Q2 + Log(up((a-c)*F,a+c))
        V = (400-j)^5-(399-j)^5; C = D-H+3*i*j
        total += up(3831*H^4*V*q*D,2304*2400*5*400^5*T^3*C*b)
        cells += 1
```

Here `^` means exponentiation. The integer $q$ bounds $S\log r$ from above by reducing $r$ by powers of two, then rounding the artanh argument up to $z/F\le.33334$. Its doubled tail starting at power 45 is below $2\cdot10^{-23}$, covered by the initial one. Each up-rounded power remains an upper. The variables $H,T,b,m,C$ represent $h,T_0,b_0,m_0,1-h+3ls/4$ in units of $1/D$. The replay gives 424313 cells and total 9696155334371169; dividing by $S$ gives $<.009697$. This checks only the previously priced end, not the middle inverse.

## A2. Price every large shared divisor touching an actual residual adverse unit

Keep [A365 (365.A2)](pass-365.md) with the original injection and both leftover lists unchanged. Mark an adverse $i\in R_B^*$ at second offset $u$ if some **other offset** $u+s$, $0<|s|\le B_H$, on either leftover list in the same $(n,h)$ satisfies
$$
 g=(\Psi(u),\Psi(u+s))\ge X^{.317},\qquad
 \Psi(u)=(n+u-h)(n+u)\,[n+(u-h)^2]\,[n+u^2].
$$
The total weight of all marked adverse copies is $o(D)$, once, without a degree assumption. This is a vertex price in the signed remainder; it does not invoke [A359](pass-359.md)'s pair deletion.

Indeed $s=\pm h$ is impossible: one site's nine-factor quadratic would equal the other's four-factor quadratic. Fix $n,h,s$. The inputs to any two compared forms differ by $d=s,s-h$ or $s+h$, all nonzero. A common prime of two linear values divides $d$; for two quadratics it divides $d(4n+d^2)$ by subtraction. For opposite types it divides $n+(n\pm d)^2$ by substitution. Thus $g$ divides
$$
 \prod_{d\in\{s,s-h,s+h\}} |d|(4n+d^2)\big(n+(n+d)^2\big)\big(n+(n-d)^2\big),
$$
a nonzero integer of polynomial size, since the genuine $\Psi$ is squarefree by [A339](pass-339.md). There are $X^{o(1)}$ possible divisors. For each, $\Psi(u)\equiv0\bmod g$ admits at most $6^{\omega(g)}$ classes, including every ramified case. Summing intervals of length $O(M)$ over $s$ and using bounded layers and logarithmic weights gives the absolute bill
$$
 \ll\#E\,H B_H(1+M X^{-.317})X^{o(1)}
 \ll\#E\,H X^{.52496+o(1)}=o(D).
$$
No zero-displacement comparison of distinct layers is made. All unmarked adverse and **all** remaining favorable weights keep their signs. Neither activation nor the concentration quota is recalculated.

**Mutual checks.** A2 independently reproduced A1's exact integer total, cell count and upward rounding. A1 checked A2's distinct shifts, resultants, squarefree root bound and vertex cost. Internal checks only. Signed: sun_r60_a1 and sun_r60_a2.
