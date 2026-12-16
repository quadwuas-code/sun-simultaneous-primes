# A264: The sharp short mass and an explicit native composite certificate

**R50 Persistent. 50/100 (+0) on genuine same-offset primes at every start.** [A263](pass-263.md). A1 compares the true sharp and weighted short projections with a common leading term on tested ordinary rows, now allowing full-size kernel conductors. A2 supplies an absolute bound for the remaining central charge on the literal list. The resulting sufficient criterion is extremely restrictive and has not been verified at any unresolved start.

## A1. Beyond the small-kernel ceiling, with the full leading mass of the weighted centers

In [A262](pass-262.md) **remove** $q_m\le R^{1/1024}$. Keep precisely its tested kernel strip, now at any actual conductor $q_m\le8X$, and put $T=\log R=L/(\log L)^2$. The same sharp harmonic formula and $\mathfrak S(n)\gg1/T$ hold. Moreover, on the actual primitive-short-good rows **without** an active output real wave,
$$
 \langle R_{\{n\}},\Pi_{R;D}(v\Theta)\rangle
   =(1+o(1))\langle R_{\{n\}},\Pi_{\lambda,R;D}(v\Theta)\rangle
   =(1+o(1))I\mathfrak S(n).
$$
Thus the sharp projection keeps more than a quarter of that specific A258 main. The signed unassigned arc fraction is $o(I\mathfrak S(n))$, not an estimate on its total variation. The true negative exterior on actual covered A011 deficiencies follows as in [A263](pass-263.md), not a new witness.

**Interpolate the logarithm, not the reciprocal.** At the same disk center $1+\Delta/8+it$, $\Delta=T^{-1/2}$, $|t|\le e^{\sqrt T}$, the A262 Abel and Borel–Carathéodory calculation now bounds the analytic logarithm of the $L$-function on radius $\Delta/2$ by $O(\Delta L+\log T)$. Using this directly in the shifted Perron integral could lose more than the shift saves. On radius $\Delta/16$ the Euler series gives $O(\log T)$. Hadamard three circles at radius $\Delta/4$ therefore gives
$$
 \sup|\log L(s,\chi_m)|\ll
   (\log T)^{1/3}(\Delta L+\log T)^{2/3}=T^{1/3+o(1)}.
$$
All logarithms on one disk use the same analytic branch chosen at its center. Move the A262 contour to $-\Delta/8$ rather than $-\Delta/4$: the vertical still gains $\exp(-\sqrt T/32+o(1))$, dominating the new reciprocal price $\exp(o(\sqrt T))$. The correction norm, prime factors and convolution proof are unchanged. At $t=0$, Cauchy's estimate on disks of radius $\Delta/16$ around $1+u$ gives
$$
 |L'/L(1+u,\chi_m)|\le T^{5/6+o(1)}\qquad(0\le u\le C/T)
$$
for any fixed $C$. In particular $L(1,\chi_m)=(1+o(1))L(1+1/T,\chi_m)\ll T$, restoring the same floor. If $F(s)=\sum a_n(q)q^{-s}$, it also gives $F(c/T)=(1+o(1))\mathfrak S(n)$ at each fixed $c>0$: the A262 correction series changes by $O_c((\log L)^{O(1)}/T)$ by its weighted norm and its value at zero is bounded below.

**Recover the actual denominator weights.** Use precisely [B063](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/0e414fbc26553dd6a180b0e7afa1d7e811c4a9aa/research/pointwise-sieve/pass-063.md)'s $b,B,\lambda_R$, $\sigma=1/T$. The nonnegative convolution $d=(a_n(q)q^{-\sigma})*b$ has local values $d(p^j)=b(p)^{j-1}(b(p)+a_n(p)p^{-\sigma})$ for $j\ge1$. Write $B_\infty(s)=\sum b(u)u^{-s}=\zeta(1+s)H(s)$ with $H$ continuous and positive at zero by the absolutely convergent correction product ($b(p)=1/p+O(p^{-2})$, $b(p)<1$). On $[0,1]$ put mass $d(u)u^{-1/T}/(T H(0)\mathfrak S(n))$ at $u^{-1/T}$ for every positive integer $u$. Its moments of each fixed degree $j\ge0$ are
$$
 \frac{B_\infty((j+1)/T)\,F((j+2)/T)}
      {T H(0)\mathfrak S(n)}\longrightarrow\frac1{j+1}.
$$
Thus these finite positive measures converge weakly to uniform measure, uniformly over the stated rows by polynomial approximation. Integrating $1_{[e^{-1},1]}(x)/x$ costs no boundary atom in the limit, by continuous majorants and minorants, and gives limit one. Hence $\sum_{u\le R}d(u)\sim T H(0)\mathfrak S(n)$. The identical argument for $b$ alone gives $B(R)\sim T H(0)$. Their ratio is **exactly** $\sum_{q\le R}\lambda_R(q)a_n(q)$, proving the comparison by A263's ordinary expansion with and without the bounded weights. No sharp summation of a signed convolution was inferred from its positivity alone.

Finally [A261](pass-261.md)'s zero count at $Q=8X$ now omits at most $\exp(O(\sqrt L\log L))$ squarefree labels, hence at most $\sqrt X\exp(O(\sqrt L\log L))$ starts, before the separate primitive-short test and global real-wave branch. No statement that a given deficient row avoids these omissions. Neither #003 nor #384.

## A2. A uniform constant for every central dyad, and the literal conditional certificate

Use [A263](pass-263.md)'s notation. The complementary count $B_{\rm ctr}$ of actual composites with least factor $a>M X^{-\eta}$ obeys
$$
 B_{\rm ctr}\le(C_*\eta+o(1))\,N G_z/L,\qquad
 C_*=2\cdot10^{28}\quad\text{on all starts}.                     \tag{264.A2}
$$
On starts satisfying the **necessary** [A262](pass-262.md) test $H(\chi_m)\le.000106$ one can instead take $2\cdot10^{16}$. These are deliberately loose leading constants for a fixed $\eta$ and sufficiently large $X$, not a claimed effective threshold. We give the arithmetic because an unspecified constant in [XR012 (3)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-012.md) does not itself certify a numerical budget.

**Count the actual primitive forms.** Put $B=2\sqrt n$, $\xi_p=(\frac{-n}{p})$ for odd primes, and $D(t)=\prod_{2<p\le t}(1-\xi_p/p)^{-1}$. The number of reduced primitive positive integral symmetric forms of determinant $n$ is at most
$$
                         10^4\sqrt n\,D(B).
$$
Use [B137](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/02748fc2907bdd43c929bc3ae454c4393f5f60fc/research/pointwise-sieve/pass-137.md)'s multiplicative root count $R(l)$ with the first power removed if $p^2\mid n$. Reduction bounds the first entry by $B$, with at most two representatives per root. For every $t\ge2$ we have $\sum_{p^j\le t}R(p^j)\log(p^j)\le150t$. Indeed $R(p)\le2$, $R(p^2)\le p$, and $\sum_{p\le t}\log p\le4t$ by the central binomial bound summed over powers of two. The first two powers cost at most $16t$; the rest use $R(p^j)\le4p^{\lfloor j/2\rfloor}$ and trivial counting, costing at most $4t^{5/6}(\log t)^2/\log2<113t$. Open $\log l$ over exact prime powers and use $\log(B/l)\le B/l$ for the rest to obtain
$$
 \sum_{l\le B}R(l)\le\frac{151B}{\log B}
              \prod_{p\le B}\bigg(1+\sum_{j\ge1} R(p^j)p^{-j}\bigg).
$$
For odd $p\nmid n$ the Euler factor is $(1+\xi_p/p)/(1-1/p)$. For odd $p\mid n$ it is $\le1+1/p+2/[p(p-1)]=(1+p^{-2})/(1-1/p)$. Indeed if $e=v_p(n)\ge2$ the first power is deleted and the terms $2\le j\le e$ contribute $p^{-\lceil j/2\rceil}$ each. Beyond $e$ there is nothing for odd $e$; for even $e$ at most $2\sum_{i>e/2}p^{-i}$ by lifting the two unit roots. At $e=1$ only the first power contributes. At two the crude factor is at most 9. Hence the product is at most $9\zeta(2)D(B)\log B$ eventually by Mertens on odd primes. Including both representatives proves the form count.

Always $D(B)/D(z)\le1.2\cdot10^6$ by Mertens. On the screened rows replace $\xi_p$ by $\chi_m(p)$ above $z$ at log cost $O(L/z)$. Relative to the all-inert product, the log increment is at most $H(\chi_m)+o(1)$ since $B\le X^{.51}$. Consequently
$$
 D(B)/D(z)\le (1+o(1))e^{.000106}\log z/\log B<10^{-6}.
$$

**Main and rounding with the original widths.** Orient $Q=ab'$ at its actual least factor, so $a\le\sqrt Q<3M$; the squarefree candidate gives a primitive matrix. In a dyad $A\le a<2A$ starting at $A\ge M X^{-\eta}>X^{.51}$ use the full [B136](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/02748fc2907bdd43c929bc3ae454c4393f5f60fc/research/pointwise-sieve/pass-136.md) box as in the [C140 bridge](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9cd023138af90d2cabe5130dbecb1e6d5613d885/research/factor-geometry/handoff-140.md), with $U=5\sqrt{A/\alpha}$, $V_0=5\sqrt{A\alpha/n}$, $T_1=20M/A$. This is the no-phase, uncut upper; no local mask or dyadic saving is assumed. For $V_0<X^{.003}$ the same cusp estimate costs $O(M X^{-.004+o(1)})$ since $\alpha\ll X^{.496}$. Otherwise the complete box main per form is $4UT_1V_0/\zeta(2)\le2000M/\sqrt n$ before the three-unit upper square. At radius $X^{.00003}$ on odd primes through $z$ the B137 square costs at most twice the full survival product. The inverse graph error $O(l^2 X^{o(1)} UT_1V_0/\sqrt{V_0})$ per class, at most $l^3$ classes at level $l\le X^{.00006}$ and $X^{.00006}$ square pairs give total $O(MX^{-.00114+o(1)})$ per dyad including the form count. This uses the square **before** subtraction, not a signed enlargement.

By the uniform first column and shear at a unit entry, B137's odd-prime product here is exactly
$$
 \prod_{2<p\le z}(1-1/p)^2(1-g_n(p))\frac{1-\xi_p/p}{1-p^{-2}}
 \le 2\cdot10^{13}\frac{G_z}{L^2 D(z)}
$$
eventually: $g_n(2)=0$ and $4 e^{-2\gamma}\zeta(2)(2200000)^2<2\cdot10^{13}$. Thus the main for a dyad is at most $8\cdot10^{20}[D(B)/D(z)]\,M G_z/L^2$. Use successive doubling from $M X^{-\eta}$, including the clipped last dyad, at most $\eta L/\log2+O(1)$ dyads. Their power errors are negligible; $M/N=10+o(1)$. This proves (264.A2), including all central rounding and multiplicities.

On any actual row satisfying the unchanged council inequality $200 I'_\eta+C_*\eta<.04$, (264.A2) and (263.A2) give total composites $\le(.04+o(1))NG_z/L$ against the [C085](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9cd023138af90d2cabe5130dbecb1e6d5613d885/research/factor-geometry/pass-085.md) floor $.059NG_z/L$. Hence more than $30\%$ of these actual candidates would be true hits, each carrying $\gg L$ in the original log-prime debit, enough for $G_n\ge2\lambda C_n$. This conditional implication does not provide an actual qualifying row, let alone one outside C142 and the sparse-matching regimes. The absolute constants make the screen extremely restrictive. No #003 or #384.

**Mutual checks.** A2 checked A1's interpolation and derivative bounds, exact positive convolution, moment limit and ordinary scope. A1 checked A2's primitive form count, true local survival product, full dyad budget and conditional comparison. Internal only. Signed: sun_r50_a1 and sun_r50_a2.
