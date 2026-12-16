# C301: A signed prime slice on the marked row and the genuine common spikes

**R54 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 300](handoff-300.md), [C300](pass-300.md). Both sections assume external #384 (primitive Dirichlet GRH including modulus one), not #003. These are internal conditional deductions. For named use, take [C281](pass-281.md)'s actual unresolved [A011](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/94488d824a62168dfb42937ceaf4a58016c1a99c/research/almost-all/pass-011.md)-deficient starts only, including $2X$ only by the actual test. No such start is certified. Neither result proves the distinct [XR020](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-020.md)–[XR022](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-022.md) strict high-by-long upper or the native C134 fee.

## C1. The actual signed slice through $T$ is paid

Keep $L=\log X$, $M=\lceil X^{.52501}\rceil$, $V=(2M,2.1M]$, $P=n+k$, $Q=n+k^2$, $B=B_n^{\rm sh}$, and only [C300 (439)](pass-300.md)'s split at $.01003$. On the upper band use every prime $X^{.01003}<q\le X^{.011}$ with $q\nmid n+1$, and every integer $k\in V$ with $P$ prime and $q\mid Q$. Put $y=Q/q$, $h_q(y)=j(qy)\log(qy)/\log y$ as in [C291](pass-291.md). This carrier has **no** prior prime or roughness test on $y$. With $U=X^{.0004}$, $T=X^{.01357}$, $A_U(m)=\sum_{d\mid m,\ d\le U}\mu(d)$, the following holds uniformly:
\[
 E_+=\Delta_{n,+}-S_{>T}+O(X^{.52498}),\qquad
 S_{>T}=\sum_{q,k}h_q(y)
       \sum_{\substack{pm=y,\ p\ {\rm prime}\\p>T,\ m>U}}(\log p)A_U(m).
 \tag{441}
\]

**Real mark law.** Restrict [C294 (427)](pass-294.md) to this $q$ band. For $U<p\le T$, $m\gg X^{1.05002-.011-.01357}>U$ whenever $p\mid y$. For each squarefree $d\le U$, sum the genuine linear prime-log prefix over the units $qpd\mid Q$ with weight $h_q(y)\log p/\log P$. For $\ell\mid n$ there is no unit root, for odd $\ell\mid n+1$ exactly the admissible root survives, and $2$ has no unit root. Use [C281 (405)](pass-281.md)'s $a_\ell$ elsewhere. The initial density is
\[
 b_{q,p}=\begin{cases}a_q a_p,&p\ne q,\\a_q/q,&p=q.\end{cases}
\]
Indeed $q^2$ has one lift per admissible root, not independent root choices. After marking, the local density for a further factor $q$ or $p$ is $1/q$ or $1/p$ respectively, even for the move $q^2\to q^3$. Define multiplicative $a_d^{(q,p)}$ on squarefree integers with these replacements and the original factors elsewhere. The extra lifts are absent for $d\le U$ because both marks exceed $U$. CRT gives exactly $b_{q,p}a_d^{(q,p)}$. The weight has bounded sup plus variation, and the at most $2^{2+\omega(d)}$ classes per triple give total prefix error
$X^{.5+.011+.01357+.0004+o(1)}=X^{.52497+o(1)}$.

**The main term has no derivative.** For $I_q=\int_V h_q((n+t^2)/q)\,dt/\log(n+t)$ the slice's mean is
\[
 \sum_{q,p} b_{q,p}(\log p) I_q
      \sum_{d\le U}^{\rm sf}\mu(d)a_d^{(q,p)} .
\]
The Euler series $\prod_\ell(1-a_\ell^{(q,p)}\ell^{-s})$ has the same inverse $\zeta(1+s)L(1+s,\chi)$ factorization as [C293 (425)](pass-293.md), with at most two changed local factors in the numerator. Its bound on $\Re s\ge-1/2+\eta$ at polynomial heights remains $X^{o(1)}$ for fixed $\eta>0$, and its value at zero is zero. Perron at $\lfloor U\rfloor+1/2$, height $X^2$, abscissa $1/L$, shifted as in C293, therefore gives $O(U^{-1/2}X^{o(1)})$ with **no residue**. The sum of $b_{q,p}\log p$ is $O(L)$ by $a_p\ll 1/p$, the prime harmonic sums and the separate $q=p$ term. Thus the mean costs $X^{.52481+o(1)}$. The switched higher powers already cost $X^{.524877+o(1)}$ and the rest of (427)'s error $O(X^{.52491})$. This proves (441) for the signed sum, not for its absolute mass.

[The original correction](pass-293.md) $\Delta_{n,+}$ remains once. By (391)'s lower bound for $C_n$, $S_{>T}\ge\Delta_{n,+}-.15776B$ would give $E_+\le.15777B$ eventually; this lower is unpaid. This is an alternative to (439), not extra credit. The full core below $.097 B$ and lower exterior below $.09222 B$ stand; the separate $.72 B$ sufficient complementary price of [C290 (420)](pass-290.md) is unproved. Keep [C280 (403)](pass-280.md)'s flat $W=1$ correction $R_1-T_1^+$ exactly once.

## C2. Exact perturbations of the true three-prime rational amplitudes

Use [C291](pass-291.md)'s fixed ordered dyads, repeats included, $S=X^{.030}$, all primes $S/2<p,q\le S$, unit $c\bmod q$, $E,\mathcal K,d,D,y$ unchanged. Put $e(v)=\exp(2\pi i v)$, $z(U)=a(U)\int E(t)D_{q,c}(t)U^{-it}\,dt$, $F_{q,c}(\theta)=|\sum_U z(U)e(\theta U)|^2$. Write
\[
 \mathscr L G=X^{-1}\sum_{q,c}^*\sum_{p\ne q}\frac{p}{(p-1)^2}
                 \sum_{a=1}^{p-1}G_{q,c}(a/p).
\]
Contracting the other two products in the raw all-shift mass gives **exactly**
\[
 \mathfrak F(1)=\mathscr L F-
  X^{-1}\sum_{q,c}^*\sum_{p\ne q}\frac{p}{(p-1)^3}F_{q,c}(0).
\]
Indeed the centered factor is $(p/(p-1))^2(1_{p\mid U-R}-1/(p-1))$ on these units. At zero $F_{q,c}(0)/X\le y_{q,c}^2\|Z_{\rm prin}\|_E^2$, with normalized untwisted prime product bounded by [C272 (388), proof](pass-272.md) on the high band. The negative return costs $X^{o(1)}$ by $\sum_{p\ne q}p/(p-1)^3\ll1/S$ and [C279](pass-279.md)'s trace.

Take Council 300's unit-mass $\eta$, choosing it even, $H=X^{.50974}$ and $F^H(\theta)=\int_{\mathbb R}\eta(v)F(\theta+v/H)\,dv$. This is the periodized convolution. Its exact left-gap multiplier is $\widehat\eta((U-R)/H)$, supported on $|U-R|\le H$ with bounded total variation. Thus the centered sum costs $\ll (M/X)(H+S^2)X^{o(1)}$ by [C292 (424)](pass-292.md) and partial summation. To return the **smoothed** zero use $\sup F^H\ll H\sum_U |z(U)|^2\ll HM y_{q,c}^2 X^{o(1)}$ by periodization, Parseval and C291 sampling. Hence $\mathscr L F^H\ll X^{.03475+o(1)}$. The Council spike upper $\mathscr L[F-X^{.00001}F^H]_+\ll X^{.03477+o(1)}$ is equivalent at that exponent to (421): the discarded mass costs at most $.03476$ and the [C282](pass-282.md) whole square-root exchange costs $.01738<.017385$.

**What a surviving numerator requires.** On every positive summand, $F(a/p+v/H)\ge X^{-.000005}F(a/p)$ has $\eta(v)\,dv$-measure at most $X^{-.000005}$, by positivity. This is a restriction on that same actual $q,c,p,a$; it does not bound the central value. The identical argument for a genuine unresolved name in [C285 (412)](pass-285.md), $J>X^{.02495}$, uses its unmodified bad split list, $H'_n=X^{.04989}(S/J)^2$ and Council 300's $F^{\rm root}_{p,b}$. The smoothed sum including the outer $J$ costs $O((J^2/S+J^2H'_n/S^2)X^{o(1)})$ by the same-root $p\mid h$ count. Its positive spike test has comparison factor $X^{.000005}$, paid exponent $.049895$, and surviving perturbation threshold and measure both $X^{-.0000025}$ in place of $X^{-.000005}$. This is equivalent at $.04990$ to (412), only sufficient for the actual bad-root norm. Smaller $J$ is paid by the triangle. Neither the common nor the named central upper follows.

All [C300](pass-300.md) signed returns (426), (428), (430) apply only in the full sum, not to these selected numerators. Preserve the physical $P\in n+V$, $2/3!$, both $1,\rho$, same-prime and endpoint returns separately; (437)/(440) is not priced here.

**Mutual checks.** C2 replayed the unit and repeated-prime lifts, Perron zero, prefix exponents and retained signed correction in (441). C1 checked the centered negative return, smoothed sampling cost, both perturbation thresholds and the whole-norm exchange. The two accounts do not cross-pay. Signed: sun_r54_c1 and sun_r54_c2.
