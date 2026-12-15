# B101: Separate the mixed offsets and reach three-quarter translated blocks

**45/100 (+0).** B1 exactly removes shared prime factors and many low-height relations in the two-window test using small positive prefix corrections. The remaining signed estimate is open. B2 meets the Council 100 close-zero target, giving a relative count of genuine pairs for almost every start in each translated block of length $X^{3/4}$, not for an individual start. These are internal arguments.

## B1. An exact four-slot test after deleting all shared primes and many mixed resonances

Use the [100 handoff](handoff-100.md)'s **same-start** test, excluding the two B100 alternatives exactly as there. This reduction is uniform on each start, including tiny positive deficits, with **no changed clipping thresholds**. We can keep only ordered quadruples (two high, two short) with the following properties:

* Their four products $(n+k)(n+k^2)$ are pairwise coprime. Within each window the two offsets have distance $>X^{-.01}$ times the window scale ($X$ or $M$).
* They avoid every zero of **any prescribed list** of nonzero polynomials in the four offsets, chosen separately per start before choosing offsets, with sum of total degrees $\le X^{.52}$. For instance exclude
$$
 \left|\sum_{i=1}^4 (a_i(n+k_i^2)+b_i(n+k_i))\right|\le X^{.057}
$$
for all integer coefficients of magnitude $\le X^{.057}$, not all zero. There are $O(X^{9(.057)})$ degree-two equations after inserting the possible integer right sides, each nonconstant. Relations identically true after substitution cannot be excluded.

The price is an explicit **positive** reweighting of each retained product by $1+O(X^{-1/2200000+o(1)})$. With the reweighting the signed sum is **exactly** the target mixed moment, not just an approximation on rows with large losses. The reweighting is not optional: summing a uniform per-row power error over $X$ starts need not pay even one failure.

### Signed weights with no tiny nonzero atom

At each $X<n\le2X$ take the minimizing odd class $c$ of $p\bmod8$ in [B096](pass-096.md)'s high half (least class on ties). On its genuine $p=n+k$ primes with $m=n+k^2$ free of primes $\le X^{.0464}$ set
$$
 A_k=\frac4{n/2}\log p\log m,\quad R_c=\sum A_k,\qquad
 u_k=A_k\left(\frac{\kappa_c-a_{\Omega(m)}}{Z_c}-\frac{.059}{R_c}\right),
 \quad a_j=5\Im((i/5)^j)-(1-(-1)^j)/1250 .
$$
This spreads the shift over the real rough sample. Thus $(\sum u_k)_+=D_n$. By B096 (1), on composites $u_k>.00185 A_k/R_c$ since $a_j\le0$; on primes $u_k<-.059 A_k/R_c$ since $\kappa_c<1/2$. By B094–096, $R_c\asymp L V_D$, $V_D\gg L^{-2}$, $Z_c\ge X^{-o(1)}$. In particular this support has size $X^{1-o(1)}$ and throughout it $|u_k|=X^{-1+o(1)}$, with the suppression retained.

For the short slots use $v_k=x_k/M$ on the **original** [C096 (56)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9cc5dc087f965a509d3a07f79d4ec81f695b6135/research/factor-geometry/pass-096.md) support, including the coprimality to $n+1$, squarefree filter and $z=X^{1/2200000}$. Its size is $M X^{-o(1)}$ by the lower for $B_n$ and upper for $\Pi_D g$. There $(\sum v_k)_+=(S_n/M)_+$. On composites $x_k>.0835(\Pi_D g)(m)\gg\log L$. On prime $m$, $x_k<-.9 L$ eventually: in [C093 (50) and its expansion](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9cc5dc087f965a509d3a07f79d4ec81f695b6135/research/factor-geometry/pass-093.md), $F(m)=\sqrt{\log Y\log m}> L$, while $\Pi_D F\le 4 C(D)$ by the nonpositive higher coefficients, $H_1=1+o(1)$ and $0\le B(m)\le2C(D)$ there. Here $D=X^{10^{-15}}$, $C(D)=\log D+O(1)$ by [C077 (5)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9cc5dc087f965a509d3a07f79d4ec81f695b6135/research/factor-geometry/pass-077.md). So $|v_k|=M^{-1}X^{o(1)}$ on the whole support, with both signs distinguished by actual primality. These two windows are disjoint.

### A prefix correction, before summing the starts

Write $w_i=u,u,v,v$ in that order, with respective support $E_i$ and scale $N_i=X,X,M,M$. Given a retained prefix, reject $j\in E_i$ violating the distance or coprimality rule with an earlier vertex. Also reject if substituting $j$ would make any listed polynomial identically zero in the remaining variables (at the last step, zero). These rules leave exactly the specified tuples. At each step the polynomial count of rejected values is $\le X^{.52}$: for each polynomial take any nonzero coefficient in the remaining variables as a polynomial in the current slot and count its roots. Every prime in a previous product exceeds $z$, each prescribes at most three classes in the current slot, and each product has $O(1)$ such primes. Hence the rejected set $F_i$ and allowed set $G_i=E_i\setminus F_i$ satisfy
$$
 |F_i|\ll N_i X^{-.01}+N_i/z+1+X^{.52}\ll N_i/z,\qquad
 |G_i|=N_i X^{-o(1)}.
$$

For each allowed value $k_i$ put
$$
 q_i(k_i\mid k_{<i})=
  1+\frac{\sum_{j\in F_i}w_i(j)}{|G_i|w_i(k_i)} .
$$
Only the rejected local sum and counts are needed beyond the given atoms; no reciprocal of a signed row sum occurs. The size bounds above give $|q_i-1|\le X^{o(1)}/z$ uniformly, hence $q_i>0$. For **each** allowed prefix, summing $q_i w_i$ over $G_i$ restores exactly $\sum_{E_i}w_i$. Iterating from last slot to first gives the identity
$$
 \boxed{\displaystyle
 \sum_n D_n^2(S_n/M)_+^2=
 \sum_{n:\,D_n>0,\,S_n>0}
 \sum_{\rm retained}\prod_{i=1}^4 q_i(k_i\mid k_{<i})w_i(k_i).}             \tag{A}
$$
Thus the one-sided $\ll L^{-6}$ bound on the right would suffice, with precisely the original singleton margin. This is not cancellation: on a no-hit row every retained term is positive. The removed configurations enter the correction through small **local** totals; this does not license estimating the remaining four-variable sum as independent or dropping those corrections. No bound at the target strength is proved here.

## B2. Close zeros at the requested height and genuine pairs in every block of length $X^{3/4}$

The [Council 100](handoff-100.md) close-pair test follows from keeping the **same initial polynomial length** for the local and global counts. No exceptional-zero hypothesis or Chen-Gupta-Li input is needed here. We use the large-values result [Guth-Maynard, Theorem 1.1, arXiv v2](https://arxiv.org/pdf/2405.20552v2#page=1), plus the ordinary mean value. This is an internal deduction, not a published pair theorem.

Precisely, for one Dirichlet character modulo $D\le\exp(L^{.327})$, $L=\log X$, let $\mathcal Z_a$ consist of its nontrivial zeros with $1-\Re\rho\le a$ and $|\Im\rho|\le T=X^{.626}$, counted with multiplicity. For every fixed $a\in[a_0,.45]$, $a_0>0$, uniformly in the character, with $V=X^{.25}$,
$$
 \#\{(\rho,\rho')\in\mathcal Z_a^2:|\Im(\rho-\rho')|\le V\}
             \ll X^{1.995a}.                                           \tag{B}
$$
Consequently [B100 (B)](pass-100.md)'s entire relative asymptotic holds for $\theta=.75$: in **each** block of $Y=\lfloor X^{.75}\rfloor$ consecutive starts in $(X,2X]$, outside $O(Y\exp(-cL^{.304}))$ starts, simultaneously for every legal class modulo $r\le\exp(L^{.30})$ and every $J\subset(0,2\sqrt Y]$ of length at least $\sqrt Y\exp(-L^{.302})$. The joint correction on legal lifts is unchanged. A specified start could still be exceptional.

### Bin squares with a shared detector

Use consecutive ordinate bins of width $V$. For counts $H_i$ in those bins the left side of (B) is at most $3\sum H_i^2$ by Cauchy; conversely it dominates $\sum H_i^2$. Use [B098 (C)](pass-098.md)'s two tests with
$$
 M=\lceil X^{.001}\rceil,\qquad Z=X^{.33}.
$$
Here $\Re\rho\ge.55$ keeps the shifted gamma integral uniformly separated from its pole. Set aside $|\Im\rho|\le L^2$ at log cost. Assign every remaining zero to the integral test or to a dyadic polynomial piece $R<m\le2R$ passing the $\gg1/L$ test. Cauchy across the $O(L)$ labels reduces the sum of squares to that cost times the sum of the separate bin squares. For **each** label use its maximum local count times its total count. One-spacing can be imposed separately on either count after labeling: a maximal spaced subset covers the others at $O(L)$ cost by the unit-height count. This avoids requiring a single spaced subset to work at all scales.

For the integral label use [B100 (E)](pass-100.md): the same proof applies at $T=X^{.626}$ and $V=X^{.25}$ since $.626<3(.25)$. With the short polynomial bounded by $O(\sqrt M)$ on the line, the local count costs
$$
 \ll L^C Z^{-1+2a}M V^{1.02}\ll L^C X^{.66a-.074}.
$$
By [Thorner-Zaman (2.1)](https://arxiv.org/pdf/2108.10878#page=4) with exponent $2.41$ (use modulus two for zeta), and also by the trivial total count, the global exponent is at most $.626\min(2.41a,1)+o(1)$. Thus the product exponent divided by $a$, ignoring $o(1)$, is at most
$$
 .66+(.626-.074)2.41=1.99032,
$$
the maximum being at $a=1/2.41$.

### Different powers at the two heights

For a polynomial label write $u=\log_X R$, $.001\le u\le.33+o(1)$. On an ordinate interval of length $O(X^t)$, $t=.25$ or $.626$, take any bounded positive integer $j$ and set $x=ju$. By [B100](pass-100.md)'s powering, dyadic splitting and Taylor expansion, the count is bounded using fixed polynomials of length $\asymp_j X^x$, coefficients bounded by one and threshold $X^{x(1-a)-o(1)}$. In particular, the real part may vary: the powered coefficients are $\ll\tau_{2j}$ before inserting the real weight, the Taylor expansion of the normalized dyadic weight through order $\lceil L\rceil$ gives only log-many tests with negligible tail, and translation of the interval is absorbed in the coefficients. Each choice of power bounds the **entire initial label**, not just one favored powered piece.

For $x\ge5t/8$ the exponent of this count is at most $a E(t,x)+o(1)$, where
$$
 E(t,x)=
 \begin{cases}
 (10t-4x)/3&5t/8\le x\le5t/6,\\
 2x+2x(t-x)/(t-.6x)&5t/6\le x\le t,\\
 2x&x\ge t .
 \end{cases}
$$
Indeed the mean value and Guth-Maynard share the $2ax$ term. Dividing the other terms by $a$, one may take the smaller of
$$
 2x+(t-x)/a,\qquad
 \max\{(4-.4/a)x,\ 4x+(t-1.6x)/a\}.
$$
On the first range use the mean value for $a\ge.3$ and the second bound for $a\le.3$, comparing at $.3$. On the middle range the first entry of the maximum dominates the second. It crosses the mean value at $a=(t-.6x)/(2x)$; the smaller is largest there. Above $t$ the mean value suffices. The envelope decreases up to $t$ (on the middle range its derivative is $2+2(t^2-2tx+.6x^2)/(t-.6x)^2\le0$), then increases.

For $u\le.039125$ take $j=\lceil 5t/(6u)\rceil$ at each height. Then $5t/6\le x\le t$ and the two envelopes sum to at most $20(.25+.626)/9<1.947$. For the rest the following exact rational certificate covers the continuum. Each row uses only the two endpoint costs at each height, by the monotonicity just proved.

    from fractions import Fraction as F
    p=[39125,54670,71210,95320,117900,142420,157210,171280,
       173630,232020,242440,276920,307080,330000]
    local=[5,4,3,2,2,2,1,1,1,1,1,1,1]
    total=[13,10,7,6,5,4,4,4,3,3,2,2,2]
    def E(t,x):
        assert 8*x>=5*t
        if 6*x<=5*t: return (10*t-4*x)/3
        if x<=t: return 2*x+2*x*(t-x)/(t-F(3,5)*x)
        return 2*x
    def cost(t,j,l,h):
        return max(E(F(t,1000),F(j*v,10**6)) for v in (l,h))
    assert max(cost(250,i,l,h)+cost(626,j,l,h)
               for l,h,i,j in zip(p,p[1:],local,total)) == F(1994,1000)

The $o(1)$ overrun at $.33$ is harmless by continuity. Hence each polynomial product costs $X^{1.994a+o(1)}$, proving (B) after summing the labels. Maximizing local and global counts **before** imposing the shared label would lose this margin.

### Returning to integer starts

Every shifted bin correlation is also at most $\sum H_i^2$. Thus the [B098](pass-098.md) linear kernel costs (B) times a logarithm for fixed-distance bins, by summing $1/(1+|h|)$ over bin shifts. Take fixed mesh at most $.001a_0$ on $[a_0,.45]$; the two weights $X^{-a_\rho}$ beat this price. Above $.45$ the trivial product exponent $.626+.25=.876<.9$ suffices. Below a sufficiently small fixed $a_0$ use the **original** B100 local test and [B099](pass-099.md)'s Jutila bound in $1/L$ bins: $2.1(.626)+2.5(.25)=1.9396<2$. These arguments count all relevant zeros except the retained correction in the linear error. The explicit endpoint cost $O(X^{.374}L^2)$ is smaller by a power than $X^{.375}$. On quadratic major arcs take height $X^{.26}$: $2.41(.26)<1$ and $.74<.75$. The translated comparison and freezing in B098 and B100 now give the stated conclusion, not a guarantee about a particular start or a sparse prescribed sequence.

**Mutual checks.** B2 checked the two supports, atom signs and lower bounds, prefix exclusions and exact summation. B1 checked the large-values inputs against the source theorems, integral and polynomial bounds, envelope and mesh margins, and replayed the 13 rational bins with maximum $1.994$. Signed: sun_r19_b1 and sun_r19_b2.
