# B273: Interpolating the full frequency range and testing the physical return

**R51 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 270](handoff-270.md). B1 sharpens the whole-cell signed estimate. B2 keeps the upgraded-bin hypothesis separate; the two conclusions do not combine.

## B1. A uniform two-free-slot estimate through $X^{.0517}$

Keep [B271](pass-271.md)–[B272](pass-272.md)'s full comparison. Let $C_0$ be a dyadic scale of the actual complementary product $c$, hence $AB C_0\asymp X$. On the original conductor support and with no distribution hypothesis on the coefficients, we now pay
\[
                    c\le X^{.0517}.                             \tag{179}
\]
No change is made to the modulus deletions, original roots, physical taper or level. The improvement comes from using the true length of the frequency product for **each** $h,\ell$, not from a smaller upper on $B_g$.

Take $h=h_2\ell q$ and $Z=JK/\ell^2$ as in B272. Relative to $h^{1/2}$, the entire two-nonzero-mode contribution at these indices, summed over $c$, is bounded by
\[
 X^{o(1)} C_0\ell^{-3/2}
 \min(1,Z/Z_*)
 \min\!\left(1,C_0^{-1/2}
     +((q_0+\sqrt{q_1})/Z)^{1/4}+q_1^{-1/8}\right),
 \qquad Z_*=\frac{h^2}{AB\ell^2}\gg\frac{q^2 C_0}{X}.
\]
Here $q=q_0q_1$ is any coprime split. Indeed the product of the two normalized Fourier coefficients is bounded by a constant times $\min(1/(JK),AB/h^2)$ even on partial rectangles. Extract this common envelope **before** grouping by the nonzero product $t$; it replaces $1/(JK)$ in B272 and still leaves divisor-bounded coefficients independent of $c$. The second minimum uses B272's signed four-map estimate after Cauchy, including the $c=c'$ cost. If $Z<q_0$ or $q_1=1$, use the trivial estimate. The $q_0=1$ case of that argument is allowed: translate by ordinary integer shifts. No longer-period condition on $Z$ is needed because B272 retained the whole-period term.

After primitive inversion multiply by $\varphi(h)\le h$; thus $h^{3/2}\ell^{-3/2}\le X^{o(1)}q^{3/2}$. The $O(R)$ possible $r\asymp R$ cancel the $1/r$ scale, leaving the supremum of the resulting expression divided by $X$, up to subpowers: all $h,\ell$ and unit divisors per $r$ remain divisor-bounded in number. There is **no** further independent sum over $q$. For $q<X^{.50}$ use the trivial estimate, of cost $X^{.0517+.75-1+o(1)}$ at most.

For $q\ge X^{.50}$ multiply its prime divisors $\le X^{.0464}$ until the product $q_0$ reaches $X^{.150}$ or these primes are exhausted. In the first case $q_1\le X^{.4984+o(1)}$; in the second $q_1\le X^{.502}$ by the actual mark support. In either case $q_0\le X^{.1964}$ and $q_1\ge X^{.3036}$. Use $\min(1,Z/Z_*) Z^{-1/4}\le Z_*^{-1/4}$ in the preceding estimate. The total two-mode bound on this range is at most $X^{o(1)}$ times the supremum of
\[
 C_0^{1/2}q^{3/2}X^{-1}
 +C_0q^{3/2}X^{-1-.03795}
 +C_0^{3/4}qX^{-.68725}.
\]
At $C_0\le X^{.0517}$ and $q\le X^{.6484+o(1)}$ the three exponents are at most $-.00155,-.01365,-.000075$ respectively before subpowers. The $C_0(A+B+1)/X$ axes and rounding stay negligible; the zero frequency still cancels across the full $h$ sum, and the prior sparse-label restoration costs $O(X^{-.00005+o(1)})$ as in (177). Thus even after the logarithmic partitions we get $o(V_D)$.

This leaves the larger complements and boxes without such a free pair unpriced. In particular the first term of the last bound alone ceases to save at $C_0=X^{.0548}$ and the largest conductor. Improving the split only attacks the last two terms. A different diagonal, not a numerical rounding of this estimate, is needed beyond that point.

## B2. A guaranteed actual refund on negative composite marks

On precisely [B272](pass-272.md)'s upgraded bins, the **actual** negative composite term satisfies
\[
 D_{\rm comp}^- > .00060LV_D .                                      \tag{180}
\]
Thus $D_5-(N_*-P_1)\le .00910LV_D$ suffices for the first test, or $\le .00862LV_D$ for the stricter conditional one. Neither upper is asserted. This is a refund **inside** B272's exact identity, not a disjoint addition to the old deletion and not obtained by postulating factor probabilities beyond the level.

For each two-prime mark $v$ of exponent $x$ pick three further primes of $r=Q/v$ with ordered exponents $y_1<y_2<y_3$. Require that every remaining prime of $r$ exceed the **upper endpoint** $t$ of the $y_3$ box in exponent. Hence at most one triple is counted per mark, even if several exponents occupy one box: these must be the three least primes of $r$. The same $Q$ can support several different $v$ because the signed debit really does count marks. All these quotients are composite.

Here is a reproducible lower sum. Set $z=.0464$, $D_0=1.3/28$. Partition $(.504,.540]$ into cells $(l,h]$ of width $.003$ and use exponent boxes of width $.002$ starting at $z$ with upper endpoints $i\le j\le t\le .0964$ for the three primes. Put
\[
 T=i+j+t,\quad B=.889-l,\quad b=.889-h,\quad s=\min(4,(.890-h-T)/t),\qquad
 d=\frac{(3b-T)B-(5B-1.1111)b}{(5B-1.1111)b}.
\]
Retain $s>2,\ d>0$. Indeed the three penalties in [B266](pass-266.md) sum to at least $3-T/b$, while $\eta\le5-1.1111/B$, so $-\lambda_v(r)\ge d$. Additional prime divisors can only increase this refund. Omit all five marked primes, lower-sieve the rest of the quotient through $X^t$ at remaining exponent $.890-x-y_1-y_2-y_3$, and use the monotone lower factor $\ge 3.56\log(s-1)/s$. The [B264](pass-264.md) small block and fixed-box estimates fit $.8904$ as before. Excluding the marked primes does not alter the limiting survival ratio; repeated factors are removed on the sifted list only, with bounded multiplicities by roughness. Thus on actual $\Theta(P)$ with the original taper we get, before arbitrarily small errors, a lower in $LV_D$ units of the sum of
\[
 \frac{.003(2-h)}h\log(l/z-1)\,
 \frac{D_0}{t}\,\frac{3.56}{s}\log(s-1)\,d\,
 \frac1{M}\prod_{u\in(i,j,t)}\log\!\frac{u}{u-.002}.
\]
The product is over three entries including repeats; $M$ is the product of factorials of equal-box multiplicities. The first logarithm is B261's unordered two-prime density factor. Distinct marked primes within the same exponent box have the indicated ordered simplex mass by the product band laws, since the limiting diagonal has measure zero.

**Outward arithmetic.** In $10^{-20}$ units round each rational prefactor and each multiplication down, first forming the two products $[.003(2-h)/h]\log(l/z-1)$ and $[3.56/s]\log(s-1)$, then multiplying the resulting factors with $D_0/t$, $d$ and the box logs in ascending $i,j,t$ order (divide by $M$ last). For a log reduce by powers of two to $1\le w<2$, adding the corresponding copies of $\log2$. Use $a=(w-1)/(w+1)$ and $2\sum_{j=0}^{12}a^{2j+1}/(2j+1)$ including for $\log2$, rounding $a,a^2$, each power recurrence by $a^2$, and each term before doubling down. The $10{,}637$ retained cells sum to $60{,}324{,}326{,}599{,}625{,}660$ units, leaving fixed room for (180). The same-mark upper on the remaining signed balance is still absent.

**Mutual checks.** B2 checked the two minima, conductor split and signed exponents. B1 checked the least-prime ordering, lower sieve, adverse endpoints, multiplicities and the exact integer lower sum. Internal checks only. Signed: sun_r51_b1 and sun_r51_b2.
