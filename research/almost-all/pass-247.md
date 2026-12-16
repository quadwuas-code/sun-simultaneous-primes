# A247: Sub-thousand layer radii and the fine-scale incidence return

## A1. Reprice long laws below radius 1000

Continue [A246](pass-246.md)'s trial cap $23$ with the same hypothetical match, $\Delta\le48$, and at most three outer competitors with multiplicity. For the original two-uniform laws of [A235](pass-235.md), before translating atoms or replacing a single uniform, the fixed-partner coefficients multiplying $z=e^{-.325(23)}$ or $z^2$ may be taken as
$$
          \boxed{7.71\quad(h=.018),\qquad 9.09\quad(h=.011),}         \tag{1}
$$
where $h$ is a lower bound on both **lengths**. This includes every [A222](pass-222.md) endpoint test in the first case and all original two-uniform tests in the second.

Use [A243](pass-243.md)'s two uniform layer variables $u_1,u_2$. Here $r=2/(329h)<1$, so $R/1000=\min(1/u_1,r/\sqrt{u_2})$ is at least $r$, with survival $r^2/x^2$ on $[r,1]$ and $r^2/x^3$ on $[1,\infty)$. Its mean is $2r-r^2/2$. In A243's $C(R;500,m)$ use monotonicity to lower the radius to $R_0\le1000r$. Thus the fixed-partner coefficient is bounded by
$$
         (1+2h)^2\,2000(2r-r^2/2)\,C(R_0;500,m).
$$
At $(h,R_0,m)=(.018,337,10),(.011,550,100)$ the two $C$'s are below $.005802,.004566$ respectively, giving (1) by A243's arctangent check.

For two far entries take $h_*=.001$ on these laws only. Use [A241](pass-241.md)'s denominator $1.495$ on each of the two shifts for the whole range $|t|\le2500e^{108}$. The enlarged range and unit Jacobian as in [A240](pass-240.md) give a paired coefficient bounded by
$$
        (1+2h_*)^2(.005237/1.495)^2\,16000(110)/h_*<21700.
$$
The widths after lowering $d$ are at most $571$. With $p_0=.02334$, $q_0=.000253$ from [A244](pass-244.md), [A232 (1)](pass-232.md) therefore uses $a=9.09z$, $b=9.09z^2$ and
$$
 c=.000017>p_0q_0+a q_0+b p_0+21700z^3+.4e^{116.8-.875(23)-108}.
$$

In particular $p_0+2a<.03366$, $q_0+2b<.000259$ and $c<.03395(.00057)$. By [A233](pass-233.md)'s diagonal argument and [A228](pass-228.md)'s order of projections the endpoint RMS costs are below the old $E$, so both A222 endpoint losses hold in the remaining four-entry case. The same prices in triangle form preserve all the other original two-uniform comparisons, including the projection at $U$ for $s\le1$ and [A224](pass-224.md)'s box reduction. These are joint prices at fixed cutoffs on the moving strip, not pointwise omitted sums. The replacement laws for discrete and single-uniform tests still need their own prices.

## A2. Close incidence at the finer scale, including the core

Classically use [A246 (2)](pass-246.md)'s $T=X^{.1432}$ and all its shell parameters, now with $\eta=\max(0,.01070-y/2)$ and the whole supported slope range. For [A233](pass-233.md)'s moving joint count,
$$
 \boxed{\displaystyle\int (N_b^\dagger-Cb^2d_0)_+\,d\mu
 \ll X^{o(1)}(X^{-.02499}+b X^{-.00019-\eta}).}                    \tag{2}
$$

Indeed $F/H\ll X^{.1734+o(1)}=o(qW)$, $(W+K/T)R_b/U=o(bW)$, $R_b/U=o(b)$ and $PD\le X^{-.02491+y+o(1)}\le X^{-.00009+o(1)}$ even at the core. Thus A233's frozen intercept and signed interval of length $O(bJ)$ apply, retaining the $1+bJ$ cap and the pointwise $O(b^2d_0)$ zero incidence cost. Its unrefined estimate suffices if $\eta=0$ or $P<X^{.196}$, since $(P/U)\delta S_0\le X^{-.00019+o(1)}$ and the latter range gains another $.00566$, more than $\eta\le.00543$.

Otherwise use [A236](pass-236.md)'s dyads $|n|\asymp PG$. For $G<X^{-.0005}$, the unrestricted count and $G(1+bJ)\ll X^{.0545-y+o(1)}=o(S_0 X^{-\eta})$ suffice. Above that cutoff, rank two costs $O(PGD)$ hits per slope, and at rank one $a>PX^\eta$ allows $O(GX^{-\eta})$ multiples. Thus both give the required gain using the integrated price $X^{o(1)}S_0/(TG)$. A246 pays $PX^{-.08}<a\le PX^\eta$.

Finally take $a\le PX^{-.08}$, $N=P/a$, $Z=Gx/V^2$. We have $Z\gg X^{.09283}$ and $X^\eta Z\ll X^{.1398}$ since $y+\eta\le.02140$. On [A237](pass-237.md)'s determinant lines the normalized second derivative bound for the reciprocal phase at $1\le h\le X^\eta$ is
$$
 \ll \sqrt{hZ}/N+1/\sqrt{hZ}\ll X^{-.010}.
$$
The nonnegative kernel with $\lfloor X^\eta\rfloor$ terms therefore leaves $O(NX^{-\eta})$ indices at centered distance $\le X^{-\eta}/10$, hence $\ll X^{-\eta+o(1)}TP^2G$ hits upon summation as in A237. Outside this test the price is $O(X^\eta/T)$ after integration since $G/S_0\ll X^{-2\eta-.00340}$ controls center variation. Multiplying all prices by $O(b\delta/(UP))$ proves (2). At $b=q$ the second term is $X^{-.02501}$, smaller than the first. The oscillatory square is separate.

**Mutual checks.** A1 checked the core, small and large slopes, geometric prices, reciprocal phase and full incidence normalization. A2 checked the layer survival, short radii, long-law paired price and endpoint RMS comparison. Internal only. Signed: sun_r48_a1 and sun_r48_a2.

**Milestone 50/100 (+0).** A1 restores the long-law comparisons under the hypothetical match and trial cap 23. A2 closes the classical incidence estimate at the finer scale. Neither proves simultaneous primes at every start.
