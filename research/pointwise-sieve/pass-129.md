# B129: Price the high-half boxes and cancel a reflected coordinate with genuine gates

**45/100 (+0).** Using the GMMP preprint input, the original signed high-half weight beats a strict raw threshold over transposed boxes. B2 obtains a two-prime cancellation estimate averaged over the starting coordinate. Neither is a pointwise bound or a simultaneous Gaussian law.

## B1. Pay the actual signed high-half weight in transposed boxes

The ratio here concerns [B095](pass-095.md)'s **raw** $F_0,R_0$, not their projections and not the long-window $F$. Take the [B101](pass-101.md) shell convention, $L=\log X$, $z_0=X^{.0464}$, and write
$$
 R(Q)=1_{P^-(Q)>z_0},\quad
 A(Q)=R(Q)a_{\Omega(Q)},\qquad a_j=5\Im((i/5)^j)-(1-(-1)^j)/1250 .
$$
Thus $F_0=(\log Q) A$, $R_0=(\log Q)R$. As usual $P=n+k$, $Q=P+k(k-1)$. This result uses the [Grimmelt–Merikoski–Pandey–Pascadi (GMMP) preprint](https://arxiv.org/pdf/2610.41356v1#page=5), specifically the Type I and II estimates used in [A127](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/275c441ad0dce6cfa3699bf6375d44517be36f28/research/almost-all/pass-127.md), **not** a prime theorem applied to the even integer $4Q$.

Fix $B>0$ and a nonzero smooth $0\le\psi\le1$ compactly supported in $(0,1)$. Take
$$
 X/L^B\le U\le X/100,\quad (K,K+U]\subset(X/3,3X],\quad
 \mathcal P=\{P\in(P_0,P_0+U]\text{ prime}:P\equiv c\bmod8\}
$$
for any odd $c$, with the linear interval inside $(X,5X]$ and $X/2<P-k<3X$ on the box. Set $Y=(2.2K)^2$, $I=2U\int\psi$ and
$$
 \mathcal M=\frac{|\mathcal P| I}{\log Y}
              \prod_{\ell>2,\ \ell\ {\rm prime}}(1+(\ell-1)^{-2})
          \asymp_\psi U^2/L^2,\qquad
 [T]=\sum_{P\in\mathcal P}\sum_{k\ge1}\psi((k-K)/U)T(Q).
$$
Uniformly in these boxes,
$$
       \boxed{\quad [R]\le24.212\mathcal M,\qquad
                    [A]-.006[R]\ge.015\,\mathcal M .\quad}             \tag{A}
$$
This estimates a signed **aggregate**, not the result of testing the whole high half at a prescribed start. The margin is meant for the original $-.059 Z_c$ test.

### Transfer the missing orders, keeping the dyadic condition

Use $s=(2k-1)^2+h=4Q$, $h=4P-1$, $f(t/Y)=\psi(((1+\sqrt t)/2-K)/U)$. Its support is inside $(1/2,1)$ in scaled coordinates, derivatives of order $j$ cost $O_{j,\psi}((X/U)^j)$ and $I_f=I$ in A127 notation. Use $0<\eta<.0001$, $z=.25-4\eta$, $Z=Y^z$ and A127's $D(s)$: on even integers free of odd prime divisors below $Z$, it is one minus the number of prime divisors in $[Z,Y^{.5-4\eta})$, and zero elsewhere. Also take $T_3(Q)=R(Q)1_{\Omega(Q)=3,\ P^-(Q)<Z}$.

For $R,T_3$ on the model side write $s=2^j v$ with $v$ odd, impose $j\ge1$, and apply the same predicate to $v$. The physical gate is exact: even $s$ forces an odd square root and $s\equiv4\bmod8$. The three comparisons with the square model of A127 have power-saving errors:

* For $D$ use A127's squarefree inclusion and prefix decomposition. For $R$ take no mark and change the cutoff to $z_0$. In both, small indices use GMMP Proposition 2.1; otherwise the first descending prefix crossing $Y^{2\eta}$ lands below or at $Y^{.25-2\eta}$. Its least-prime comparison separates by the same cyclic Fourier expansion. Apply Proposition 2.4 with shift bound $24X$, $\nu=O(1/\log Y)$ and shift weights supported on these $4P-1$.
* For $T_3$ write $v=pv'$, $z_0<p<Z$ prime, $\Omega(v')=2$, $p\le P^-(v')$. This is a **single** least prime choice including repetitions. Take the prime as the squarefree Type II variable. Its exponent lies between $.0232+o(1)$ and $.25-4\eta$, strictly in the range on dyadic pieces. The other coefficient imposes evenness and the odd-part condition; separate the comparison with $P^-(v')$ at logarithmic cost exactly as for the prefix.

Use the same recombination as A127 and [A129](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/e83818e887a839346d867344fff23a2ece368b8b/research/almost-all/pass-129.md). More explicitly the large-denominator tail at $q>L^{30(B+2)}$ costs $O(X^2 L^{-15(B+2)})$ up to log summation by the two large sieves. At smaller moduli, after discarding $2^j>L^{300(B+2)}$, the odd parts have a bounded number of prime factors $\ge z_0$, with repeats negligible at cost $O(Y/z_0)$ integers for each $j$. Sort them and average the largest prime on units as in A127, with only polylogarithmic losses in the final-prime partial summation. In $T_3$ the least-prime condition is fixed once the first two primes are fixed. The linear prime class has uniform odd-unit averages by Siegel–Walfisz. At two, primitive levels above 32 vanish by averaging the lifts of $P\equiv c\bmod8$. Summing through 32 gives exactly the number of roots of $u^2\equiv s-h\bmod32$: four for $j=2$ since $s-h\equiv1\bmod8$, zero for $j=1$ or $j>2$. The odd factors are precisely those of $\mathcal M$.

Consequently the contribution for each order **in the recombined model** of $R$, divided by $\mathcal M$, is $H_i(1250/29)+o(1)$ in [B089](pass-089.md) notation. Indeed the model is $4|\mathcal P|$ times the odd product times the sum of $W(4v)=f(4v/Y)/(2\sqrt{4v})$ over the indicated odd parts. Integrating the last prime and using the other reciprocal prime measures gives the simplex with total $\log_Y v=1+O(1/L)$ and lower cutoff $\log_Y z_0=.0232+O(1/L)$, with the factor $1/i!$ for ordering. The narrow support causes no loss here: the last prime has scale at least $z_0$, so the prime number theorem with arbitrarily high log accuracy absorbs $Y^{1/2}/U$; the remaining fixed-dimensional shapes are continuous at these parameters. In $T_3$ dropping its extra cut gives an upper on the **recombined positive model**. Thus [B096](pass-096.md)'s parity sums below $12.106$ each and [B095](pass-095.md)'s $H_3<6.198$ give
$$
                         [R]\le24.212\mathcal M,\qquad
                         [T_3]\le6.198\mathcal M.
$$

### Improve the triangle debit and absorb only the small triples separately

In A127's evaluation of $D$, keep the two-coordinate domain $x,y\ge z$, $x+y\le1-z+o(1)$ for the first two **labeled** factors in the ordered-tuple upper. Split $x$ at $.375$. The upper for the triple and four-factor debit together in units of $\mathcal M$ becomes
$$
 \frac{\log(.375/z)\log((1-2z)/z)+
       \log((1-2z)/.375)\log((1-z-.375)/z)}{3z}
       +\frac{\log^3((1-3z)/z)}{8z}+o(1)<.537
$$
since $z\ge.2496$ and the left expression before $o(1)$ is below $.53623$ there and decreasing. This is just a rectangle cover of the reciprocal-prime integral with the last-prime factor bounded by $1/z$; it does not demand that either labeled factor actually be the smallest. Thus $[D(4\,\cdot)]\ge(.463-o(1))\mathcal M$.

Subtract the sites where $Q$ has two prime factors both $\ge Y^{.5-4\eta}$. By [A130](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/f8950f97426d13ae61ebe9a6be100ada0a9f281c/research/almost-all/pass-130.md)'s balanced upper at modulus one they cost $O((1+\eta L)U^2/L^3)$, with constant independent of $\eta$. Here are the range checks for our boxes. Ignore the linear congruence for this upper. In $Q=ab$ there are $O(1)$ branches $k=\lfloor\sqrt{ab}\rfloor-i$, since $n\asymp X$ and $k\gg X$. The product lies in an interval of length $O(XU)$, while $\sqrt{ab}-k=n/(\sqrt{ab}+k)$ lies in an interval of length $O(U/X)$ because $n,k$ vary by $O(U)$. In each dyadic box the product interval has area $O(XU)$; on each $a$-slice use [A128](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/4c1f7cb11793a6265ebe7fe577f476e727898a01/research/almost-all/pass-128.md)'s second-derivative discrepancy on the resulting $b$ interval, restricting the fractional part and the residue of $k$ together. This gives volume $O(U^2)$ per branch with the same power error. The three-factor upper square and $O(1+\eta L)$ dyadic boxes give the claim. For fixed $\psi$ choose $\eta$ sufficiently small so that $[D(4\,\cdot)]$ less this bill is at least $.46\mathcal M$ eventually.

On the physical box sites with a repeated prime factor above $z_0$ cost $O(X^2/z_0)$ by the same bounded number of branches and the reciprocal-square sum. Off repeats, let $D'$ be $D(4Q)$ minus the balanced indicator. Then
$$
                  A(Q)\ge .9984 D'-.0416 T_3(Q)-.001665 R(Q).
$$
Indeed $D'$ is nonpositive on semiprimes, and on triples and quadruples free of primes below $Z$ it is at most $-1$ since at most one prime can exceed the mark range. More factors at that cutoff are impossible. Below $Z$ the only extra order with large negative coefficient is three; every order $\ge5$ has $a_j\ge-.001664$. This pays no separate $.0416$ charge on a triple already debited by $D$. Finally
$$
        .9984(.46)-.0416(6.198)-(.001665+.006)(24.212)
                      =.01584222>.015 ,
$$
proving (A).

## B2. A two-gate cancellation estimate at a moving reflected residue

Here is an averaged result with **both primes genuine**. Keep [B125](pass-125.md)'s full short exponent range and real signs. The averaging below is on starts in a cell, **not** a claim of simultaneous validity of all tests on almost every start. Fix the [B127](pass-127.md) parameters and any
$$
      w\mid m,\qquad m\le W,\qquad n=a+mz,\quad k=b+mj,
      \qquad t=a+b,\quad c=a+b^2
$$
with both outputs units modulo $m$. This permits $m=[w,r]$ times any fixed product of reflected primes. In one full start cell and one full offset block $J$ of length $h$, put
$$
 T_p(n)=\frac m h\sum_{k\in J,\ k\equiv b\bmod m}
       1_{P\ {\rm prime}}1_{Q\ {\rm prime}}
              \left(1_{k\equiv n\bmod p}-\frac1p\right).
$$
For $2\le y<T=\exp(L^{.119})$ and any prescribed subset of primes $y<p\le T$, $p\nmid 2m$, obtain
$$
 \boxed{\quad
 \mathbb E_{n\equiv a\bmod m\ {\rm in\ cell}}
       1_{\rm good}(n)\sum_{p}\big|\widetilde T_p(n)\big|
       \ll L^{O(1)} B_t B_c/\sqrt y .\quad}                         \tag{B}
$$
Here $\widetilde T_p$ uses **only** B127's frozen linear replacement and still has the actual quadratic gate. Good starts are common with $O_\eta(X/W)$ exceptions, including incomplete cells. To return to $T_p$, assume $mT\le W$ (automatic in the stated fixed-product application) and use (B) **after summing blocks on the original interval**: B127 controls the total replacement error there, not separately on all blocks. In units $H$ its error for the sum over primes is $O(W^{-2+o(1)})$ at each good start since $T=W^{o(1)}$. Partial blocks and freezing fit the same error.

### Decimate the quadratic transform before major arcs

We need a relative bound on the **whole output polynomial**, in mean square on its own CRT variable. Use the [B128](pass-128.md) construction with two modifications. Choose the tile origin so that, except on $O(X/W)$ starts, the entire tile and its output range enlarged by $H^2$ on either side fit in a good [B119](pass-119.md) quadratic prefix box of length $6H^2$, for both positive upper weights of B125. Indeed take its base $H^2$ before the tile and average the initial lattice shift through $H^2$ choices. The dropped end tiles cost $O(H^2)$, and the B119 shell-edge band fits too. B127 is uniform for the resulting partition. Take the quadratic input on this box, zero elsewhere.

Set $g_c(l)=1_{c+ml\ {\rm prime}}$ with that support. In the B128 proof use its Fourier transform in $l$, centers $\alpha\in\mathcal R_R$, $R=\lfloor W^C\rfloor$ for a sufficiently large fixed $C$, and the smooth cutoff $\psi(H^2\theta/(mR))$ of B127 around each center. The output polynomial $G_c$ has coefficients
$$
 \frac1h\int_J \sum_l g_c(l)e(-\alpha l)
   \frac{mR}{H^2}\check\psi\left(\frac{R(n_0+s^2-c-ml)}{H^2}\right)ds,    \tag{B1}
$$
where $n_0$ is the cell's left endpoint. Use it at
$$
                             x=z+2bj+mj^2 .
$$
Indeed $\theta$ multiplies $(n+k^2-c)/m$; the rational phase is $e(\alpha x)$. Outside the plateaus the same Weyl test on $j$ split modulo the order of the linear frequency forces a rational approximation for $m\zeta$, hence for $\zeta$ itself, in the indicated plateaus whenever the normalized kernel is large. Parseval in $z$ uses $\|g_c\|_2^2\ll H^2/m$, and shifts of $n_0$ still cost $O(R/H)$ in the slow phase. All class and denominator unions in B128 fit unchanged by increasing $C$ and, if needed, the fixed minor saving requested there. Thus its (B) holds with this polynomial, so
$$
 \widetilde T_p(n)=\mathbb E_j \mathcal F(z+j)G_c(z+2bj+mj^2)
       (1_{k\equiv n\bmod p}-1/p)+O(W^{-90A})                        \tag{B2}
$$
on the common good set. Here $\mathcal F$ is the frozen linear polynomial **for this $m$**. As before $\mathbb E_j$ is a complete mean.

We have
$$
             \|\mathcal F\|_2\ll L^{O(1)}B_t,\qquad
             \|G_c\|_2\ll L^{O(1)}B_c                               \tag{B3}
$$
on any cell having a good witness in this start class. The first is B128. For the second use duality as in its positive quadratic forms. At each $s$ in (B1) majorize the absolute kernel by a constant times
$$
             \frac{mR}{H^2}(1+(R(n_0+s^2-c-ml)/H^2)^2)^{-2}.
$$
Against one and any squared polynomial in $l$ of frequencies $\mathcal R_R$ and squared coefficient sum one (before squaring), use the B125 upper on that sign. For every resulting class of $l$ modulo $d\le R^2$, B119's prefix comparison on $c+ml\bmod md$ uses **the same** exact coefficient $\ll B_c/L$ on units and zero on nonunits. The additive errors $O(H^2\exp(-L^{.145}))$ absorb the kernel variation $O(mR/H^2)$ and $W^{O(C)}$ total expansion costs. The mean density after the normalized bump is represented by the complete unit product of B128 at $c+ml$ through $Z$, times the common coefficient and bounded integral: every prime of $md$ is below $Z$. Equivalently the class cost before the coefficient and integral is $m/\varphi(md)$ for units. The product costs $O(\log Z)$ pointwise. Cauchy in the positive measure proves (B3) after integrating. This avoids folding the rare sign into a global cutoff.

### One independent coordinate suffices in the averaged test

For $U=\mathcal F,G_c$ let $U_p$ retain precisely its frequencies whose reduced denominator is divisible by $p$. By orthogonality,
$$
                 \sum_p\|U_p\|_2^2\le O(\log R)\|U\|_2^2 .
$$
The product of the two remainders $U-U_p$ in (B2) is independent of the $p$-coordinate of $j$, and gives zero **on every start**. Write the difference as the two products with first factor $\mathcal F_p$, or first factor $\mathcal F-\mathcal F_p$ and second factor $(G_c)_p$.

For each of these products apply Cauchy over $z,j$ after bounding the centered expression by $1/p$ times the sum of the conditional and unconditional means of absolute values. In the complete model both arguments $z+j,x$ are uniform before conditioning. After conditioning on $k=n\bmod p$, $z+j$ is still uniform because $2$ is invertible. The law of $x$ has density at most two: modulo $p$ the corresponding $Q$ is $n+n^2$ with at most two preimages, and for higher digits the independent lifts of $z$ at fixed $j$ give uniform lifts of $x$. Other prime coordinates are unchanged.

These **second** moments are valid also for physical $z$ averaged in the cell, to additive error $X^{-\eta+o(1)}$. Expand a square and the conditioning indicator; each term uses a period dividing the product of two frequency denominators and $p$, at most $R^2 T$ (enlarge $C$ above $A$). The complete $j$-average leaves a periodic function of $z$ of at most this period. The cell contains $\asymp h/m$ choices of $z$, and even the trivial coefficient costs including the conditional normalization are $W^{O(C)}$. Drop the good-set indicator for these positive bounds only.

Consequently the left side of (B) is at most a constant times
$$
  \sum_p\frac{\|\mathcal F_p\|_2\|G_c\|_2+
        \|\mathcal F\|_2\|(G_c)_p\|_2}{p}
            +O(W^{-80A}) .
$$
Cauchy, (B3) and $\sum_{p>y}p^{-2}\ll1/y$ prove (B), since $B_tB_c\ge W^{-o(1)}$. The gain applies also in the suppressed band but does not by itself fund the union over all B125 interval and progression choices.

**Mutual checks.** B2 checked the mod-32 roots, least-prime Type II transfer, thin balanced cost and the .01584222 numerical margin. B1 checked both decimated energies, the single-coordinate cancellation, conditional lift densities and physical second-moment completion. Signed: sun_r24_b1 and sun_r24_b2.
