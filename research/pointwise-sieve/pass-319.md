# B319: Short character relations and a signed terminal parity class

**R55 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 310](handoff-310.md). Separate classical tests; no cross-credit.

## B1. All short multiplicative relations, via a parametrized collision curve

On [B312 (250)](pass-312.md), use the specific cuts of [B315](pass-315.md)–[B317](pass-317.md), then this test, then [B318](pass-318.md)'s arbitrary sparse scatter. At fixed $h,j,c'$ remove the **union** of
\[
 \chi^r\psi^s\in\mathcal D_{r,s},\quad
 (r,s)=1,\quad rs(r-s)\ne0,\quad D=\max(|r|,|s|)\le X^{.0100},
 \qquad |\mathcal D_{r,s}|\le X^{.0800}.                         \tag{264}
\]
For $(r,s)=(1,-1)$ even $X^{.1100}$ values are allowed. The lists cannot depend on $f,t$. Cost: $O(X^{-.0014+o(1)})$. In particular one can exclude order $\le X^{.0799}$ in every such combination for one prime or $\le X^{.0399}$ for two, by B316's divisor count. Primitive directions with $rs(r-s)=0$ at those order thresholds are already handled by B316–317. This includes the equal-character diagonal without mistaking it for the inverse-character diagonal.

**One relation.** By Bézout, for any prescribed value all solutions have the unique form $(\chi_0\xi^s,\psi_0\xi^{-r})$ as $\xi$ varies over characters. Assign overlaps to the first applicable relation, retaining any sublist independent of $f,t$. In B316's notation the associated polynomial equals
$\chi_0(x)\psi_0(x') H(x^s/(x')^r)$.
Since its coefficients $d_{\chi_0\xi^s}d_{\psi_0\xi^{-r}}$ are $O(1/P)$, Parseval gives $\sum_u^*|H(u)|^2\ll1$. Put $N=X^{.2998+o(1)}$ as in B314. The multiplicities $m(u)$ of this argument in the enclosing box $1\le f\ll F, |t|\le N$ on units satisfy
\[
 \sum_u m(u)^2\ll X^{o(1)}
   \{F^2(N^2/P+D^2\sqrt P)+D^3 FN\}.
\]

**Coincidences.** For another pair $g,t'$ denote the arguments by $y,y'$. Put $d=f^2Wh,\ e=g^2Wh$, so $x'=x-d,\ y'=y-e$. Exclude from the generic estimate pairs $f,g$ for which $(d/e)^{r-s}=1$ at any prime $p\mid P$. There are $O(DF)$ such pairs by polynomial root counting since $F=o(p)$. For each $t$ there are $O(D^2)$ choices of $t'$: the rational function $y^s/(y-e)^r$ is nonconstant of degree $\le2D$ at each prime, and $2N<P$. This gives the last term.

Otherwise at each prime there is a unique parameter $v\ne0$ with $x/y=v^r,\ x'/y'=v^s$, again by Bézout. Then
\[
                 y=\frac{d-v^s e}{v^r-v^s},\qquad x=v^r y .
\]
The denominator cannot vanish on a solution by the exclusion. Removing poles and nonunit sites omits $O(D)$ parameters. Every nonzero linear twist in $t,t'$ has, up to a constant, phase $(A v^r+B)(d-v^s e)/(v^r-v^s)$ with $(A,B)\ne(0,0)$ modulo $p$. This is nonconstant: compare Laurent coefficients at $0,r,s,r+s$. If $r+s=0$, constancy would instead require $Bd=Ae,\ Ad=Be$, hence $d^2=e^2$, excluded since $r=-s=\pm1$. A pole, possibly at infinity, has order $O(D)<p$. Thus [Fu–Wan, Theorem 4.6, degree one](https://arxiv.org/pdf/1303.3650#page=16) with trivial multiplicative character gives $O(D\sqrt p)$, as all degree parameters are $O(D)$ and an Artin–Schreier difference is impossible. The zero twist costs at most $p$.

Complete in both intervals. The two zero frequencies cost $O(N^2/P)$; frequencies nonzero as a pair at each prime cost $O(D^2\sqrt P\log^2 P)$ by CRT. If $P=pq$ and both frequencies vanish at $p$ alone, the normalized Fourier mass per interval on multiples of $p$ is $O(N/P+(\log P)/p)$ by the geometric series. Squaring and multiplying by $O(pD\sqrt q)$ still costs $\ll X^{o(1)}D^2\sqrt P$ since $N/P\ll X^{-.1458+o(1)}$ and $p\le X^{.2244+o(1)}$. This proves the multiplicity estimate.

**Weighted return.** Cauchy against $m$, dividing by $F\sqrt P$ and restoring the unchanged B313 envelope, costs per value
\[
 X^{o(1)}\{N/P+D P^{-1/4}+D^{3/2}\sqrt{N/(FP)}\}
      \ll X^{o(1)}D X^{-.1114}.
\]
Thus $.0200+.0800+.0100-.1114=-.0014$, and the larger quotient list fits separately at $D=1$. The earlier physical mask only lowers this absolute bound. Taking B318 last lets its lists vary with $f$ without altering these polynomials. The remaining transform need not cancel just because these relations are absent.

## B2. A real parity alignment inside the compensated terminal profiles

On the small-kernel squarefree profiles of [B318 (263)](pass-318.md), before rounding, suppose
$g<z$, $\omega(g)\le2$ and every prime of $h$ exceeds $z^6$. Then for every retained nonzero mark
\[
                   \operatorname{sgn}(c_e\Phi(g,h))=\mu(Q).
                                                                    \tag{265}
\]
This is the sign of the **reduced coefficient** including the arithmetic $b>1$ compensation, not a pointwise relative-error claim on the initial prime sum. In particular different eligible mark arities on that same site cannot cancel one another inside this class.

**Radial accuracy.** Write $\delta=\log_Xz$ and $w(x)=\delta\rho(\delta x)$ for the density of [B315](pass-315.md). On the required range $x\le\log_z q<5551$ it equals the recursion extended to all real $x$ by
\[
 w(x)=0\ (x\le1),\qquad xw(x)=1+\int_0^{x-1} w(t)\,dt\ (x>1).
\]
Indeed multiplying the $j$-fold convolution by its argument singles out any one of the $j$ factors, replacing $1/u$ by one; neither cutoff binds above on the required range. Thus $w(x)=1/x$ on $(1,2]$ and $w(2+t)=(1+\log(1+t))/(2+t)$ on $0\le t\le1$. The chord at $0,1$ and tangent at $3/4$ for $\log(1+t)$ show that $1/2\le w(2+t)\le4/7$ (use $\log(7/4)<4/7$). Thereafter each unit interval takes values in the preceding range since $xw(x)=kw(k)+\int_k^x w(t-1)\,dt$ on $[k,k+1]$, $k\ge3$.

On $[3,4]$ the upward excursion from $w(3)$ is at most $(4/7-w(3))/4<.0018$. The chord gives
$w(3)-w(2+t)\le (2\log2-1)(1-t)/6$,
so the downward excursion is at most $(2\log2-1)/36<.0108$. Here $.693<\log2<.694$; both log bounds follow for example by [B294](pass-294.md)'s series. Thus the oscillation is below $.013$. On $[k,k+1]$, $k\ge4$, any two values differ by at most $1/(k+1)$ times the previous oscillation: apply the same averaging identity between the two arguments. The nested ranges therefore converge to a constant $C\in[1/2,4/7]$ and
$|w(x)-C|\le .312/(k+1)!$ for $k\le x\le k+1$, $k\ge3$.

**Signed return.** Let $u\in[0,1]$. For each $c\mid h$ with $j\ge1$ prime factors, $\log_z(gc)-u\ge6j-1$. There are at most 926 prime factors of $h$. Since $h>1$ while the $c=1$ term is zero,
\[
 \sum_{c\mid h}\mu(c)w(\log_z(gc)-u)=-C+E(u),\qquad
 |E(u)|\le .312\sum_{j\ge1}\binom{926}{j}/(6j)!<.402.
\]
The first two terms total less than $.40155$ and the successive ratio after the second is $<.00003$. In particular $.098<C-E(u)<.974$ uniformly.

Put $G_g(u)=\sum_{d\mid g}\mu(d)(u-\log_z d)_+$. For $g=1$ this is $u$; for a single prime with log $y$ in base $z$ it is $\min(u,y)$; for two primes it is [C317](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9785b518ee6711249325677140bafbe773260def/research/factor-geometry/pass-317.md)'s raw nonnegative triangle, of integral $y_1y_2>0$ since $y_1+y_2<1$. No conditional C estimate is used. Substituting $v=\delta u$ in (263),
\[
 \frac{\Phi}{\delta\mu(h)}
 =I_g\log_zg-\int_0^1 G_g(u)(C-E(u))\,du .
\]
For $g$ prime the tag equals one because $g\le z-1$ and the frozen ratio differs by $o(1)$ in absolute value; the answer is positive since $\int G_g=y-y^2/2\le y$. For zero or two prime factors the answer is negative. This gives $-\mu(q)$ before the mark and (265) by [B291](pass-291.md)’s $\operatorname{sgn}c_e=-\mu(e)$. Neither an excess of even over odd sites nor any population of such sites is established. Other profiles, the nonterminal incidences and the signed total remain open.

**Mutual checks.** B2 checked B1's parametrization, exceptional pairs, local twists, CRT and exponent budget. B1 checked B2's recursion, oscillation constants, signed tail, clipped endpoint, mark signs and parity. Internal checks only. Signed: sun_r55_b1 and sun_r55_b2.
