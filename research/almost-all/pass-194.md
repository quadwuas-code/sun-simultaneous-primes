# A194: Small character obstructions and long independent periods for true means

## A1. Transfer on the signed semiprimes, keeping the small characters

Use [A193 (1)](pass-193.md)'s box, cut and prime slots $p\in I$, $P=pq$. For arbitrary $|a_p|,|b_q|\le1$ on the two prime slots write
$$
 S_d=\sum_{\rm box,\ P=pq,\ d\mid Q} a_p b_q,\qquad
 M(\psi)=\sum_{p,q}a_p b_q\psi(pq)N(pq),
$$
where $N(P)$ is the length in the real variable $r$ at fixed $P$, zero off the cut. On it $N(P)=\sqrt{P-H/2}-\sqrt{P-H}$ with $H=\lfloor\sqrt Y\rfloor$. Write $g$ for [A067 (2)](pass-067.md)'s conditional norm law, $M(1)$ for the untwisted sum. Then classically
$$
 \boxed{\displaystyle
 \sum_{d\le Y^{.2499}}\mu^2(d)|S_d-g(d)M(1)|
 \ll YL^{-10}+L^2\sum_{1<s\le L^{100}}s^{-1.4}
            \sum_{\psi\bmod s}^{*}|M(\psi)| .}                    \tag{1}
$$
The star means primitive. This applies with $a_p=\overline{\chi(p)}p^{i\gamma}\log p/L$ and the analogous $b_q$ at the matching zero. The second term cannot then just be discarded by Siegel-Walfisz. If $|M(\psi)|\ll YL^{-120}$ for all indicated twists, it is $O(YL^{-10})$.

### The nonzero row frequencies need no prime theorem

Apply [A032](pass-032.md)'s row Poisson formula at $W=1$ in the full-width version of [A067](pass-067.md), as in [A132](pass-132.md). Both slots are units modulo all $d$ since $p\ge Y^{.32}$ and $q\gg Y^{.669}$. In [A047 A2](pass-047.md)'s pooled estimate take the first slot as short group and the second as long group, with no decomposition. On a dyadic pair the coefficients may absorb the two arbitrary bounded inputs: the mixed short moment and long primitive hybrid inequality use only their sizes and independence of the summation modulus. In the exponent checks of A067 take $\eta=0$, $\delta=.2499$, group exponents between $.32$ and $.331$. Then the spacing exponent is $2\delta-.5<0$. The three first squared prices have exponents at most $.5+2\delta,2\delta+.331,2.5\delta+.331$, the others at most $.68,.5,.5+\delta$, all strictly below one. Thus all nonzero frequencies together save a power after logarithmic smoothing. Smoothing at relative widths $L^{-B}$ for large fixed $B$ costs $O(YL^{-10})$: in the physical box use injectivity and Cauchy with the divisor second moment of $Q$ including its $O(\tau(Q))$ representation count; in the zero term use the $4^{\omega(d)}$ root bound divided by $d$, integrating the boundary widths. This works also for a sharp interval cut.

### Keep only the actual zero-mode obstruction

The zero term has factor $d^{-1}\#\{r\bmod d:r^2+(P-r^2)^2=0\bmod d\}$. In the unit character expansion the principal coefficient is $g(d)$. At nonprincipal support $s\mid d$ each coefficient is $\ll s^{-1.4}g(d/s)$ by [A029](pass-029.md)'s local square-root estimate and CRT. The sum of $g(d/s)$ over squarefree complementary moduli is $O(L^2)$ by $g(p)\le2/p$. This proves the indicated small-support cost.

For $L^{100}<s\le Y^{.2499}$ one has $\sum_{\psi\bmod s}|M(\psi)|\ll YL^2$. Indeed on each of $O(L)$ dyadic pairs the sharp $N(pq)$ separates at Fourier mass $O(L)$ in $\log(pq/Y)$: put each jump halfway between neighboring integer products and smooth within $1/(10Y)$ in the scaled product, using a compact cutoff. Integration by parts once and twice gives this mass. At a fixed frequency, character orthogonality on slots of lengths $A,B'\gg s$ costs $O(A^2),O((B')^2)$ in the respective second moments, so Cauchy costs $O(Y)$. Summing $s^{-1.4}$ above $L^{100}$ now suffices. Neither #003 nor #384 is used.

## A2. Long independent periods for the actual two-prime means

Use [A191](pass-191.md)'s $U=B^{1/3}$ and $F=F_{\rm bal}$. Take the external [#384 premise](handoff-190.md) as in [A192](pass-192.md). Fix any $x$ and any actual packet. Mark the least prime $U/2<p\le2U$, and put
$$
 V=U^2,\qquad I_p=(B/(20p),20B/p),\qquad
 H_p(v)=1_{\{v=qr,\ p<q<r\le2U,\ q,r\ {\rm prime}\}}.
$$
Independently for every $p$ choose an integer $d_p\le X^{.398}$, **with no joint lcm constraint**. Write $b_{p,a}$ for the exact mean of $H_p$ over $I_p\cap(a+d_p\mathbb Z)$. Then for
$$
 C(n)=2\log n\sum_{p\mid n}b_{p,(n/p)\bmod d_p}
 \quad\text{(sum over the marked prime range only)}
$$
we have
$$
 \boxed{Q_G(C)\ll X^{-.00031}/M,\qquad
 Q_G(F)=Q_G(F-C)+O(X^{-.00015}/M).}                                  \tag{2}
$$
Here [A190](pass-190.md) needed no #384 but allowed only pair lcm through $X^{.072}$. In (2) the cell averages can be taken on progressions with only $X^{.055334}$ terms or fewer at the top end for large $X$. This does not give (2)'s first estimate on the deviations.

### The unit mean, not a constant on every class

Fix $p$ and write $d=d_p$, $N=|I_p|$ (real length), $S_\chi=\sum_v H_p(v)\chi(v)$ for characters modulo $d$. The support is wholly inside $I_p$. Set $\beta_p=dS_{\chi_0}/(N\varphi(d))\ll X^{o(1)}$. We claim
$$
 \frac1V\sum_{v\in I_p\cap\mathbb Z}
      |b_{p,v\bmod d}-\beta_p 1_{(v,d)=1}|^2
 \ll X^{o(1)}\left(\frac dV+\frac1U\right).                           \tag{2a}
$$
On nonunits use Jensen on each cell: a nonzero value of $H_p$ there forces one of the two primes to divide $d$, leaving $O(U)$ possibilities. On units first replace the reciprocal cell size by $d/N$, making a pointwise error $O(d/V)$ in the mean. For every nonprincipal $\chi$,
$$
 2S_\chi=\left(\sum_{p<q\le 2U,\ q\ {\rm prime}}\chi(q)\right)^2
           -\sum_{p<q\le 2U,\ q\ {\rm prime}}\chi(q)^2
       \ll X^{o(1)}U
$$
by [A192](pass-192.md)'s #384 prime bound and the trivial diagonal estimate, including for imprimitive characters. Orthogonality bounds the normalized unit error by
$$
     \ll \frac1d \left(\frac dN\right)^2
        \frac1{\varphi(d)}\sum_{\chi\ne\chi_0}|S_\chi|^2
     \ll X^{o(1)}d/V .
$$
This proves (2a), including $d=1$.

### Return to the same positive packet

Write $C_0$ for $C$ with each mean replaced by $\beta_p1_{(n/p,d_p)=1}$. For arbitrary coefficients on the packet range,
$$
 Q_G(A)\le Q_1(A)\ll B^{-1}\sum_n|A(n)|^2.
$$
Indeed the absolute kernel in [A174](pass-174.md) has row sums $O(1)$ by decay at scale $D$ and each column integral in $dy/y$ is $O(1/B)$; apply Cauchy. Each $n$ has boundedly many marked prime divisors. Thus (2a) gives
$$
 Q_G(C-C_0)\ll X^{o(1)}(X^{.398}/V+1/U)
       \ll X^{-.00032}/M
$$
since $V=X^{.453333\ldots}$ and $M\le X^{.055}$.

Expand the unit cut by Möbius over $s\mid d_p$, $ps\mid n$, even when $p\mid d_p$. Those with $s\le X^{.036}$ give a divisor polynomial through $X^{.263}$ since $.68/3+.036<.263$; each coefficient is $X^{o(1)}$ and the same [A182](pass-182.md) proof applies (all losses absorb arbitrary divisor powers or $X^{o(1)}$, with strict slack). Alternatively $\beta_p\le d_p/\varphi(d_p)\ll\log X$ and the marked prime is unique at this length. Their square costs $\ll X^{-.0004}/M$.

For $s>X^{.036}$ the packet square costs at most
$$
  \frac{X^{o(1)}}B\sum_p\sum_{\substack{s\mid d_p\\s>X^{.036}}}
                    \sum_{\substack{n\asymp B\\ps\mid n}}G(x/n)+O(X^{-.24}).
$$
This follows by the same row Cauchy, freezing $\psi G$ in each column as in A169 and using the divisor bound on multiplicity. For $s\le X^{.06}$ use $O(B/(psM)+K)$ by [A174](pass-174.md)'s variation estimate. For larger $s$ count all multiples, $O(B/(ps))$. The normalized cost is $\ll X^{o(1)}(X^{-.036}/M+KU/B+X^{-.06})\ll X^{-.004}/M$. Triangle in the packet norm and Cauchy against $Q_G(F)\ll X^{o(1)}/M$ prove (2).

**Mutual checks.** A2 checked the true row length, nonzero price exponents, small-character coefficients and long-support orthogonality. A1 checked the sharp two-prime Parseval bound, nonunits, divisor polynomial and period margins. Internal checks only. Signed: sun_r37_a1 and sun_r37_a2.

**Milestone 50/100 (+0).** A1 retains actual low twists and does not bound the matching trace. A2 removes the empirical means, not the within-cell deviations. Neither proves a prime pair for every start.
