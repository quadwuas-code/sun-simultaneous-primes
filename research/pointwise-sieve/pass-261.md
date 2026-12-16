# B261: A fixed high grid and an actual positive first cofactor term

**R50 Persistent. Team B 45/100 (+0) on every-start genuine pairs.** [Council 260](handoff-260.md), [B260](pass-260.md). These are the first two gates, not a prime witness or a bound on the full signed sum.

## B1. One global grid keeps the required number of true bad bins

Use an original [XR015, section 2](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-015.md) strict row $X<n\le2X$ and its chosen [B090](pass-090.md)/[B095](pass-095.md) physical high cell $C$: $n/2\le b<b+H_C\le n$, $H_C\ge X/L^J$, $L=\log X$, $8\le D\le L^J$ dyadic, $P=n+k\equiv a\bmod D$ with $a$ odd. Translate the cell to the **prime-label** axis $(n+b,n+b+H_C]$. Write $w(P)=W((P-n-b)/H_C)$ for the original fixed nonnegative smooth profile of positive integral, $A_C=\int_C w=H_C\int W$. Then
\[
 \|w\|_\infty/A_C\ll_W L^J/X,\qquad
 \|w'\|_\infty\ll_W H_C^{-1}.
\]
The constant-interval variant has zero variation on its interior. Keep $\Theta(P)=\mathbf1_{P\ \mathrm{prime}}\log P$, $Q=(P-n)^2+n$, the original through-$X^{.0464}$ roughness, $V_D$ at the original survival cutoff (not the dyadic modulus), and the original $Z_c$.

Anchor the disjoint grid $I_j=(jH,(j+1)H]$, $H=\lceil X^{.90}\rceil$, **once for all starts**. Use only its full bins inside $C$. The two possible boundary pieces cost $O_W(H/H_C)=o(1)$ of the old taper. Write $\alpha_I=A_I/A_C$, $A_I=\int_Iw$. Full bins with $A_I/H<.01A_C/H_C$ have total fraction at most $.01$. On every remaining full bin,
\[
 \sup_I|Hw/A_I-1|+\mathrm{Var}_I(Hw/A_I)\ll_W H/H_C.
\]
This follows by the derivative bound and the actual lower on the mean. Thus freezing the normalized taper costs $X^{-.10+o(1)}$ on any of the original divisor sums bounded sitewise by $X^{o(1)}$: this includes all genuine prime log weights, $\varphi(D)$, and the number of divisors of each physical $Q$. This loss is $o(L V_D)$ since $V_D\gg L^{-2}$. This estimate licenses neither freezing a prime flag nor pooling rows.

Use the exact nonnegative $T_I=\mathcal L_I[\Theta(Q)]$ with $\mathcal L_I$ as in [B251](pass-251.md), normalized by $\varphi(D)/A_I$ with the actual $w$. By [XR012, section 1](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-012.md), $T_C\le.016 LV_D$; the full bins contribute $\sum_I\alpha_I T_I\le T_C$. Markov at $.020 LV_D$ leaves at least $.19-o(1)>.18$ of the **old mass** in significant full bins of low true debit. If less than $.09$ is also AP-good, more than $.09$ is AP-bad there. Each $\alpha_I\ll_W H/H_C$; hence the same start must be bad in $\gg_W X^{.10}L^{-J}$ **distinct** global bins. The bins need not be common to different starts.

More precisely, for fixed sufficiently large $A,B$, use as the AP-bad threshold
\[
 \sum_{\substack{d\le X^{.6485}\\d\ {\rm odd,\ squarefree}}}\tau(d)^B
 \sum_{\substack{u\bmod Dd\ {\rm unit}\\u=a\bmod D\\(u-n)^2+n=0\bmod d}}
 \max_{J'\ {\rm prefix\ of}\ I}
 \left|\sum_{\substack{P\in J'\\P=u\bmod Dd}}\Theta(P)
        -\frac{|J'|}{\varphi(Dd)}\right|>H L^{-A}. \tag{159}
\]
The maxima can vary by class; no common offending prefix is assumed. For a set of $s$ different obstructing names choose a single witnessing cell per name. The total left side over their bad incidences is then $\gg_W s X L^{-A-J}$. The next test is the joint squared discrepancy over the shared grid after primitive splitting, not a separate full-shell charge per bin. This step alone gives no upper for $s$ or guarantee for one prescribed name.

## B2. The genuine marked unit clears the first parity screen, not the site bound

Keep the **already covered** significant AP-good, fixed-kernel or ordinary-profile subcells of [XR020 section 1](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-020.md) and [XR021 section 1](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-021.md), with actual $\Theta(P)$, odd dyadic condition, old taper, through-$X^{.0464}$ rough $Q$, and $T_I\le.020 LV_D$. This is not an inference about all B1 bins. Work on squarefree sites: [XR022 section 2](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-022.md) removes the others at $o(LV_D)$ even with a divisor-power multiplicity. For $v\mid Q$, $X^{.504}<v\le X^{.540}$, $r=Q/v$, set
\[
 a_Q(v)=1_{\Omega(v)=2}-(\log Q/\log r)1_{\Omega(v)=1}.
\]
If $r$ is prime it is the unique largest, $r\gg X^{1.460}$. For prime $v$ there are no factors at most $X^{.502}$; for a two-prime $v$ both factors are at most $X^{.4936}$, their product above $X^{.502}$. [B251](pass-251.md) gives site net $-\log Q$ or $+\log r$, respectively. Consequently the desired sector is exactly
\[
 W_I=\mathcal L_I\Big[\mathbf1_{Q\ {\rm squarefree}}\sum_v a_Q(v)\sum_{e\mid r}\mu(e)\log(r/e)\Big],
\]
using $\Lambda(r)=\Theta(r)$ on this support. The inner divisors are of $r$, not $v$. Multiple marks on a composite quotient do not supply several site credits: each such inner sum vanishes.

**The directed unit.** First restrict $x=\log_X v$ to $(.504,.510]$ and keep just $e=1$, allowing all quotients. The prime and unordered two-prime harmonic densities there are $dx/x$ and $\log(x/.0464-1)dx/x$. Indeed, for the latter integrate $dt/(2t(x-t))$ from $.0464$ to $x-.0464$, with the diagonal negligible. The actual joint reduced roots and marked sieve of XR020–021 give the lower factor $f(s)$ on positive two-prime marks and upper $F(s)$ on negative prime marks, $s=(.648-x)/.0464$. Marks and sieve primes are disjoint; use XR019's ordinary two-sieve split with extra grouped exponent below $.0004$ and arbitrarily small fixed error before taking the limit. The old $.6485$ AP input pays grouped errors. At $s_*=.138/.0464$ the monotone envelopes satisfy $f(s_*)=2e^\gamma\log(s_*-1)/s_*>.814$ and $F(s_*)=2e^\gamma/s_*<1.198$. With $1.99L<\log Q<2.001L$, $\log(.504/.0464-1)>2.288$ and $\log(.510/.504)>.01183$, the lower before arbitrarily small errors in $LV(X^{.0464})$ units is
\[
 (1.48\cdot.814\cdot2.288-2.001\cdot1.198)\,.01183>.00424.
\]
The log floors follow, for example, from 40 positive odd terms of the $\operatorname{atanh}$ series. This gives $>.004LV_D$ for that actual gross unit since $V(X^{.0464})\ge V_D$. It is **not** a lower on $W_I$: the rest of the band, nonunit divisors with $ve\le X^{.648}$, and the entire signed large-product remainder are still due. In particular a quotient with every prime above $X^{.144}$ has only the unit in the low range even when composite. The old $Z_c$ and positive $B_n$ are unchanged; no mixed credit is taken.

**Mutual checks.** B2 checked the global grid, old taper normalization and incidence lower. B1 checked the squarefree atom, the unordered density, the outward numerical inequalities and the gap to a true prime quotient. Internal checks only. Signed: sun_r50_b1 and sun_r50_b2.
