# C185: Two-factor supply above the fifth root of the offset scale

**55/100 (+0) on the every-start prime-pair target.** C1 raises the two-factor floor again and distinguishes two regimes for larger progressions. C2 removes a dual divisor band even on the remaining triple shapes. Both are classical internal estimates, not a proof of Sun's conjecture.

## C1. The cost of the last Greaves integral falls when the floor rises

Use [C183 (229)](pass-183.md)'s interval, progression and actual sector $E$, in particular **every** slope and arc with $|E|\ge(N/r)e^{-.18K}$. Write $H_{i,b}(n)$ for the number of offsets $k\in V=(2M,2.1M]$ with $P=n+k$ prime, $Q=n+k^2$ squarefree, $\Omega(Q)\le i$, $P^-(Q)\ge M^b$. Then classically
$$
 \boxed{\displaystyle
    \#\{n\in E:\min(H_{2,b_2}(n),H_{3,b_3}(n))\ge c S(n)M/L^2\}\gg |E|} \tag{233}
$$
for some absolute $c>0$ in each line:
$$
 \begin{array}{c|cc|l}
 r\text{ at most}&b_2&b_3&\text{classes}\\ \hline
 M^{.01}&.215&.49&\text{all}\\
 M^{.056}&.134&.466&\text{all}\\
 M^{.056}&.134&.49&\text{outside }O(r e^{-.20K}) .
 \end{array}
$$
In the last line the deleted classes can be chosen **independently of the slope and arc**. The second line requires no deletion at its stated lower floor. The offsets for the two counts can differ. Neither count forces $Q$ prime; no individual start is guaranteed.

### All the weighted sieve errors lie on the new support

Use [C184 (231)](pass-184.md)'s two parameter lines with $y=M^Y$ and Greaves parameters
$$
 \begin{array}{c|cc|ccc}
 Y & v& U & Yv & YU & Y(v+2U)\\ \hline
 1.109 & .194 & .805 & .215146 & .892745 & 2.000636\\
 1.075 & .125 & .868 & .134375 & .933100 & 2.000575 .
 \end{array}
$$
Both have $W(t)=\min\{(t-v)_+,U-v\}\le 2t^2$, $v>(1-U)/2$, $9(U-1/3)>2$. The degree and Greaves conditions of C183 follow. In addition to its earlier support check, note that in the **single** large marked prime term $p\ge y^{1/3}$ both Selberg factors are $\le\sqrt{y/p}\le y^{1/3}$. In the remaining error terms all primes are $\le y^{1/3}$. Thus no modulus used in [Greaves (3.24)-(3.26)](https://matwbn.icm.edu.pl/ksiazki/aa/aa47/aa4716.pdf#page=9) has two primes above $y^{1/3}$, and $YU$ is within the corresponding largest-prime bound in (231). The same exact weighted multiset on $E$ gives the distribution errors and the lower mass as in C183, now with $J\ge M^{.9344}$ even in the wider range.

For C183's outward rational replay with its same mesh and scale the two integer sums are respectively
$$
              (201152915736,199777684739),\qquad
              (316342958219,303008870106).
$$
The second line therefore has ample room for C183's $.006991$ kernel debit. For the first line we need a sharper bound.

### Only the first even kernel survives

Take [C065](pass-065.md)'s positive even-kernel integral, in its triangular variables $v_1,\ldots,v_i$ with $x=v_i\in(2,3)$, $v_j\ge3$ and $v_j<v_{j+1}+1$ for $j<i$. Thus
$$
 R_i=\prod_{j<i}(1-1/v_j)\le \frac{x}{x+i-1},\qquad
 t<T=R_i(1-2/x)\le\frac{x-2}{x+i-1}\le\frac1{i+2}.
$$
For $i\ge4$ the weight vanishes identically at $v=.194$. For $i=2$ we need $x>(2+v)/(1-v)$ and $3\le v_1<x+1\le4$. At fixed such variables with $T>v$, the inner integral satisfies
$$
 \int_v^T\frac{t-v}{t[R_i(1-1/x)-t]}\,dt
 \le\frac{x(T-v)^2}{2vR_i}
 \le\frac{4(1/4-v)^2}{2v}.
$$
For the last step the middle expression increases with $R_i$ on $T>v$, so insert $R_i=x/(x+1)$. Integrate against $dx/x$ and $dv_1/v_1$, using $\log u\le u-1$. The debit is at most
$$
 \frac{4(1/4-v)^2}{2v}\left(\frac{3(1-v)}{2+v}-1\right)\frac13
     =\frac{43904}{39903375}<.001101.
$$
This leaves a positive lower margin $>.00027$ in the first line. C183's repeat removal and pointwise upper now give the two-factor conclusion on a fixed fraction of each $E$ in both ranges; in the wider range $2-.134<1+.9344$ still suffices.

### Which three-factor conclusion holds where

For $r\le M^{.01}$ retain [C181 (225a)](pass-181.md) unchanged. For $r\le M^{.056}$ repeat its arbitrary-mask argument with the second part of C184 at level $M^{.967}$. Use [C175](pass-175.md)'s marked sieve with $D=.967$, $c_0=.466$, $U=.534$, and upper cutoff $M^{.425}$. Indeed $2<D/c_0<4$ and $1<(D-t)/.425<3$ on the mark band, and each mark remains the unique largest prime in its modulus. C181's displayed normalized lower constant now lies in $(.00208,.00209)$, using the logarithm series through $2z^5/5$ with tail at most $2|z|^7/(7(1-z^2))$ at $z=(u-1)/(u+1)$ for each argument $u$. The same exceptional allowance $O((N/r)e^{-.39K})$ therefore holds for this lower three-factor floor on every class. This proves the second line.

Finally by C175's original estimate there are $O(N e^{-.39K})$ rows failing the $.49$ conclusion in the whole interval. Exclude classes containing more than $(N/r)e^{-.19K}$ such failures. This gives the third line by counting, since on any remaining class the failures are $o(|E|)$. This last argument alone cannot cover all large classes at the original floor.

### Simultaneous phase filters

In (233) we may in fact intersect up to $\lfloor .01 K/\log L\rfloor$ arc tests on the progression with **independent real slopes**, measuring the occupancy of their intersection. On the two every-class lines we may also lower the required occupancy to $(N/r)e^{-.38K}$; on the last line retain $(N/r)e^{-.18K}$. Indeed each indicator on the progression has a representation of absolute Fourier cost $O(\log(2N))$ as in C183. Multiplying the representations costs $\le e^{(.01+o(1))K}$ since $\log(2N)=O(L)$. With the reciprocal $S$ factor the pooled divisor error is still at most
$$
                (MN/r)e^{(-.39+o(1))K},
$$
saving any log power on these sets. All comparison and repeat losses still fit, and the respective three-factor deletions remain negligible at the stated occupancies. This says nothing about whether a prescribed intersection is populated.

## C2. A transformed divisor on the shortest three slots

Take the full [C166 (196)](pass-166.md) test with every start, sharp $V$, both arbitrary masks, all $X^{.295}\le U,T,Z\le X^{.301}$ and $S\le X^{.030}$. Use [C184](pass-184.md)'s smoothing, low-frequency and low-modulus removals. In the remaining [C180 (224b)](pass-180.md) before combining $m=rl$, the entire contribution with
$$
 \boxed{\exists m\mid rjl:\ X^{.5114}\le m\le X^{.5246}}\tag{234}
$$
is $\ll MX^{-.0001}$ classically, including the squarefree composite moduli. Here $r,j,l$ are the three **dual** integers after joint sign reflection, not physical factors. In contrast [C172](pass-172.md) had a prime band with longer physical slots.

Use C172's exact [C170](pass-170.md) first-subset decomposition with small primes $\le X^{.0132}$ on the three dual slots, separating the smooth weights in all coordinates before the regrouping. As there, after enlarging the dyads by constants the cost is subpower with separate bounded-up-to-subpower weights on $m$ and $j_0=rjl/m$; no smoothness in $j_0$ is needed. Take $Q_0=X^q$ the scale of $m$, $J=D^3\Omega^3/(UTZ Q_0)$ that of $j_0$. In C180 use $j_0$ for $j$ and allow the same bin width $\Delta=Q_0/(\Omega X^{.04978})$ even when larger than one: the translating variable then ranges over $O(1+\Delta)$ instead of $O(1)$.

Write $\sigma=\log_X(UTZ)$ and keep $d,\tau,e$ from C184. Here $JC\ll X^{.235}$, so equal moduli are still paid by (224c), now with squared exponent
$$
 \max(.04978,q-\tau)+2\tau-1+2\min(0,.47499-\tau)\le-.00024+o(1).
$$
For distinct moduli, Poisson in $m$ again leaves only the nearest mode: the nonlinear derivative is $O(\Omega\min(1,\Delta)/Q_0)$. Hence the nonzero determinant has exponent $0\le e\le 2d-\max(.04978,q-\tau)+o(1)$. Use C180's $O(X^e)$ label multiplicity including the gcd, and take absolute values of each stationary integral at cost $\ll\Lambda^{-1/2}$, $\Lambda=Q_0 X^e/D^2$. The effective strip $\eta=\Lambda/\Omega$ has $J\eta=X^{d+2\tau-\sigma+e}\gg X^{.059}$; thus its trivial pair count is $O(J^2\eta)$ even with the nonsmooth selected coefficients. This gives (224d) with no strip saving, since $Q_0J$ is unchanged.

After multiplication by the equal-term scale the squared exponent is at most, writing $k_*=\max(.04978,q-\tau)$,
$$
 k_*+2d+4\tau-2\sigma-q/2+1.5e+2\min(0,.47499-\tau)\le .25533-q/2\le-.00037
$$
up to $o(1)$: insert $e\le2d-k_*$, $k_*\ge.04978$, $\tau\le.47512$. This proves (234). It does not price the complement or yield the original prime comparator. Use (232) on a full smooth box **before** any dual divisor selection; one may not impose its smooth-strip argument on the filtered remainder.

**Mutual checks.** C2 checked the support of C1's sieve errors, kernel debit, marked-sieve constant, exact populations, class deletions and simultaneous phase costs. C1 checked C2's dual factor separation, enlarged-bin loss, determinant count, trivial strip count and final exponents. Internal only. Signed: sun_r35_c1 and sun_r35_c2.
