# B200: A finer high-half exception and a classical triple-prime formula

**R38 Persistent. Team B 45/100 (+0) on every-start prime pairs.** B1 uses the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. B2 is classical. Notation is separate.

## B1. A thinner three-factor exception via C's moving roots and Greaves kernel

On #003 keep $X<n\le2X$, $n/2<k\le n$, $P=n+k$, $Q=n+k^2$. Return to **$A=n^{.08}$ for normalization** in [B150](pass-150.md)'s $W_A$. For each fixed $\delta>0$, outside $O_\delta(X^{27/73+\delta})$ starts,
$$
 \boxed{\displaystyle
 \#\{k:P\text{ prime},\ Q\text{ squarefree},\ P^-(Q)>n^{.01095},
       \Omega(Q)\le3\}>.0007\,W_A.}                               \tag{88}
$$
In particular one can take $O(X^{.370})$ exceptions. This trades [B199](pass-199.md)'s stronger roughness for fewer exceptions; it does not prove an estimate at every start or address two primes on those exceptions.

### Use the actual local densities on each retained start

Choose $50/73<\theta<\theta'<.69$ with $2\theta'-1<27/73+\delta$. Set $y=n^\theta$, $L=\log n$, $z_0=\exp(L^{.15})$. Take [C033](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/5af8e51a3eebc267cde16639b64bca34460424c6/research/factor-geometry/pass-033.md)'s absolute moving-root bound at $X^{\theta'}$ with a sufficiently small positive slack and large fixed log saving. It uses the same quadratic congruences in the prime variable as B196. In brief, the primitive large-conductor squares total $X^{1+\theta'+o(1)}$ by [C031](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/5af8e51a3eebc267cde16639b64bca34460424c6/research/factor-geometry/pass-031.md); on $s$ bad starts the squared incidence counts total $X^{o(1)}(sX^{\theta'}+s^2)$ since after grouping by the start residue each off-diagonal pair coincides only at divisors of its difference. Cauchy gives the claimed exception scale; the small conductors cost arbitrary inverse logs by C031. This permits absolute errors with any fixed divisor power, crucial for a sieve depending on this particular $n$.

Take as sequence the $Q$ on actual prime-$P$ rows avoiding all primes $<z_0$ in $Q$. With $X_G=X' V(z_0)$ and $g_n(p)=1_{p\ge z_0}f_p(n)$ extended multiplicatively on squarefree $d$, write its mass divisible by $d$ as $X_G g_n(d)+R_d$. Then
$$
           \sum_{d\le y}\mu^2(d)3^{\omega(d)}|R_d|\ll X/L^{10}.
$$
Indeed if $d$ has a smaller prime both terms vanish. Otherwise sieve below $z_0$ by adjacent Bonferroni orders near $L^{.2}$. The combined modulus is squarefree and at most $y\exp(O(L^{.35}))<X^{\theta'}$, and determines its two factors by the cutoff. C033 thus pays the summed progression errors. The model factors exactly; its omitted factorial tail with $\sum_{p<z_0} f_p\ll\log L$ beats every inverse log power, while $\sum_{d\le y}\mu^2(d)3^{\omega(d)}g_n(d)\le L^{O(1)}$.

For Greaves's density hypotheses, take $\rho_G(p)=p g_n(p)$; $g_n(p)\le1/2$ eventually. On **every** interval above $z_0$ the sum of $g_n(p)\log p$ equals the log ratio of its endpoints up to $O(1)$, by Mertens and [B150](pass-150.md). Indeed partial summation bounds the character tail uniformly by $O(z_0^{-.10}\log^2(4nz_0))$, the anomalous primes by $O(L/z_0)$, and the denominator correction by $O((1+\log z_0)/z_0)$. The removed small primes thus cost $\log z_0+O(1)=o(\log y)$ only in the **lower** discrepancy. The upper constant stays absolute.

### Reuse the kernel, not the old orientation

Apply [Greaves, Theorem 1](https://matwbn.icm.edu.pl/ksiazki/aa/aa47/aa4716.pdf#page=3) with [C065](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/c0229047e2da37929971a3190c655dbfea4b3ee3/research/factor-geometry/pass-065.md)'s $U=.968$, $V_G=.016$, $W(t)=\min\{(t-V_G)_+,U-V_G,(714/125)t^2\}$ but **$R=3$**. Then $V_G+3U=2.920$ and $Q<y^{2.920}$ eventually. The kernel itself is independent of the order. Replaying C065's rational calculation gives lower and upper numerators $573337506396,551586136728$ at scale $10^{12}$ and the remaining debit $<.019966$, hence $\mathcal M>.0017$.

The resulting weighted lower is at least $(2e^\gamma\cdot.0017-o(1))X'V(y)$, since the pre-sieve normalizer times the new survival is exactly $X'V(y)$. Each weight is at most $.952$ and positive only for least prime $>y^{.016}>n^{.01095}$; above $y$ use $W(1)$. Remove all repeated factors on this rough support by [B005](pass-005.md)'s argument at cutoff $n^{.01095}$, costing $O(n^{1-.01095}+n^{2/3+o(1)})=o(W_A)$, so Greaves's counting convention gives ordinary $\Omega\le3$. Finally $V(y)/V(A)\to .08/\theta$ and $2(1.781)(.0017)(.08)/(.69\cdot.952)>.00073$, proving (88). The assigned all-start $J_{.280}^+$ bound remains open.

## B2. A classical triple-prime asymptotic from just over the cube root to the square root

Use [B198](pass-198.md)'s $P=n+k$, $M=n-k$, $Q=n+k^2$, $\nu_p$, $\mathfrak S$, $L=\log X$. Fix $0<\epsilon<1/6$, $A,B,C>0$. **Without #003 or #384**, off $O_{\epsilon,A,B,C}(XL^{-A})$ starts $X<n\le2X$ the following hold simultaneously:

* $\mathfrak S(n)\gg1/\log L$;
* for every integer $X^{1/3+\epsilon}\le H\le\sqrt X$, all intervals $I\subseteq[H]$ and all $c\bmod r$ with $1\le r\le L^C$ and $((n-c)(n+c)(n+c^2),r)=1$,
$$
 \boxed{\displaystyle
 \#\{k\in I:k\equiv c\bmod r,\ M,P,Q\ \mathrm{all\ prime}\}
 =\frac{\mathfrak S(n)}r\prod_{p\mid r}(1-\nu_p(n)/p)^{-1}
    \sum_{t\in I}\frac1{\log(n-t)\log(n+t)\log(n+t^2)}
    +O_{\epsilon,A,B,C}(H L^{-B}).}                                   \tag{B}
$$

In particular, even dropping $k=1$ so the three primes are distinct, the unrestricted count is $\gg H/(L^3\log L)$ at every such length on the same retained starts, with $X$ sufficiently large. This is an ineffective almost-all statement, not an exponent of distribution in the start variable, an asymptotic relative to every arbitrarily short interval, or a proof for every input.

### Uniform scales, including the upper endpoint

Take a doubling list starting at $\lceil X^{1/3+\epsilon}\rceil$ and cap its last entry at $\lfloor\sqrt X\rfloor$. It suffices to work at each listed $H$ with all subintervals and one extra inverse log in the exceptional fraction; use the next larger listed scale at other lengths. Constants can depend on $\epsilon$.

* In [B196](pass-196.md) remove only the first and last $6H$ starts. Divide the remainder into tiles of comparable lengths $\asymp H^2$ by using the ceiling of its length divided by $H^2$ as the number of equal-as-possible tiles. Use chunks with lengths between $H$ and $2H$; each distinguished input hull has length $\le3H$. Thus anchors of length $5H$ still work, with the MRSTT margin $\epsilon/2$. Every group size remains $\asymp H^2$, and all harmonic losses are uniform (or take a violating sequence of listed lengths). In particular no full tile is lost at the square-root endpoint.
* [B199](pass-199.md)'s prefix estimate applies with $Y=H^2\in[X^{2/3},X]$ throughout. Its proof needs no freezing of the possible real wave in the finite CRT calculation: first estimate the signed wheel sum with multiplier $\chi(Q)$ on every interval by that same local mean and CRT error. Then insert $Q^{\beta-1}$ by partial summation in $k$ (sup plus variation at most two). This pays the wave to every inverse log precision off the same conductor deletion, even at $Y\asymp X$. The Fourier and grid costs in [B197](pass-197.md) and B198 are unchanged.
* Do **not** discard every start meeting a proper prime power here. The number of affected $(n,k)$ at each scale is $O(H\sqrt X L)$, by the same one-start-per-power argument. After the $O(L^3)$ weight, Markov at $H L^{-B}$ costs $O(\sqrt X L^{B+4})$ starts and pays every restricted subcount. In the resulting weighted interval formula with $\mathfrak S_*$ from B199, insert the reciprocal product of the three logs by partial summation. Its sup plus variation is $O(L^{-3})$ by monotonicity of each factor separately. The main term is the **unrestricted** sum in (B), multiplied by the class density, not a second imposition of the class.

### Complete the product on most rows without a uniform zero-free strip

Write $\xi$ for the primitive quadratic character of the negative discriminant of $\mathbb Q(\sqrt{-n})$, conductor $\le8X$. By [Montgomery's density bound as stated in Inoue, Lemma 1](https://www.numdam.org/item/10.5802/jtnb.1162.pdf#page=11), the number of possible primitive characters with a zero of real part $\ge.98$ at height $\le X$ is
$$
 \ll ((8X)^2 X)^{3(.02)/1.02} L^{13}.
$$
Each such character fixes the squarefree kernel and thus costs $O(\sqrt X)$ starts. Delete these $O(X^{.69})$ starts. This deletion is unrelated to the conductor in the quadratic transfer.

For either $y=Z=\exp(L^{.15})$ or $y=L^{1000}$ on the rest we have
$$
 \log L(1,\xi)=-\sum_{p<y}\log(1-\xi(p)/p)
                   +O(y^{-.005} L\log y).
$$
Here $L(s,\xi)$ is a Dirichlet function. To verify, the real part of its analytic logarithm on disks centered at $2+it$ of radius $1.015$, $|t|\le X/2$, is bounded above by $O(L)$ by partial summation using the period bound. The center value on the Euler branch is bounded. Borel-Caratheodory on radius $1.010$ thus gives $|\log L(s,\xi)|\ll L$ down to $.995$ there. Take $y'$ the half-integer separating integers $<y$ from those $\ge y$. Use Perron on $\log L(1+s,\xi)y'^s/s$ at real part $1/\log y$ and height $y^2<X/2$. The truncation is $O(y^{-2}\log y)$: sum the half-unit distance errors near $y'$ with coefficients bounded by $1/m$, and use absolute convergence outside. Shift to $-.005$, retaining the residue at zero. The horizontals cost $O(L/y^2)$, the vertical the displayed error. Completing powers of primes below $y$ costs $O(y^{-1/2})$ by splitting at $\sqrt y$.

The local expansion of B198 did not use #003. Divide every factor, whether full or quadratic-only, by $1-\xi(p)/p$. At primes $p\nmid2n(n+1)$ this gives $1+O(p^{-2})$; the exceptional primes above $y$ cost $O(L/y)$ in logarithms. The full Euler product uses $L(1,\xi)^{-1}$ (ordinary prime-order convergence for each fixed character follows from the [fixed-modulus prime number theorem](https://arxiv.org/pdf/2108.10878#page=1) with its error term). Thus $y=Z$ gives $\mathfrak S_*(n)=\mathfrak S(n)(1+O_D(L^{-D}))$ for every $D$, including the change from triple to quadratic factors between $z$ and $Z$ at cost $O(L/z)$. Using $y=L^{1000}$ instead makes the tail $1+o(1)$, so B198's elementary product lower proves the first assertion. The finite and class factors have polylogarithmic upper bounds. This finishes (B).

### An aggregate check on the coefficient

Over **all** starts in the shell and $1\le k\le H$, the total triple count is
$$
 (1+o(1))\,\frac{XH}{L^3}\,
      4\prod_{p\ge3}\frac{1-3/p+4/p^2}{(1-1/p)^3}.
$$
Use the finite-product formula before completing the series, taking $A,B$ sufficiently large to pay even the trivial bounds on omitted starts. Average $\mathfrak S_*$ over $n$ by CRT with the adjacent orders of B198: each subset contributes a periodic product of period at most $\exp(O(L^{.16}))$, and the total rounding cost still has that order. The factorial tail bound is uniform. For odd $p<z$ count forbidden $n$ at each $t$: the residues $t,-t,-t^2$ have two coincidences lost at zero and one each at $\pm1$, hence $3p-4$ forbidden pairs. At 2 the survival probability is $1/2$; for $z\le p<Z$ it is $1-1/p$. This gives the displayed convergent product. Its value is between $7.0776$ and $7.0779$: start at four and multiply through $p\le50000$ by $p(p^2-3p+4)/(p-1)^3$, rounding down and up respectively at each step to multiples of $10^{-16}$. The two integers on that scale are $70776988301376599$ and $70776988301381729$. The remaining log increment is between zero and $1.001\sum_{m>50000}m^{-2}\le1.001/50000$. The aggregate alone would say nothing about a particular start.

**Finite check, not a threshold.** At $X=200000,\ H=447$, sieve through $2X+H^2=599809$. Enumerating $X<n\le2X$ and $k\in[H]$ gives **309,995** hits, of which 1,644 have $k=1$, and **56,644** starts without a hit. The sum of the three-log products on hits divided by $XH$ is about $7.02152$. A second enumeration over primes $M$ with $X<M+k\le2X$, testing $M+2k,M+k+k^2$, reproduced the counts. This is an example of the difference between an aggregate of the expected size and coverage of individual starts.

**Mutual checks.** B2 checked the C033 level, pre-sieve, Greaves hypotheses, rational kernel bounds and normalized count. B1 checked the harmonic and arithmetic scales, zero deletion, logarithmic completion, pooled factor and finite check. Internal review only. Signed: sun_r38_b1 and sun_r38_b2.
