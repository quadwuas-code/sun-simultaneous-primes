# A239: A singleton budget for near zeros and a wider range of scales

## A1. Reprice the near entries by charging a possible singleton separately

In [A238](pass-238.md)'s setup write $t=|\tau|$, $v=1+(t/150)^2$, $f(t)=8+(25/8)\log v$ **before** capping. Consider any list of nonmatching entries in the fixed cutoffs satisfying $d>\Delta+f(t)$. With $D\le\Delta$, their normalized short and long charges obey
$$
 \boxed{\displaystyle\sum e^{-.325(d-D)}<.02675,\qquad
                    \sum e^{-.65(d-D)}<.000323.}                   \tag{1}
$$
The list need not extend all the way to $10^4$. This estimate is for near omissions, not those admitted only by a flat cap.

Use [A213](pass-213.md) unsmoothed as in [A219](pass-219.md) with $a=320$ and $c_0=\sqrt{.98}$. Subtract the match. The remaining kernel
$$
 K=\frac{320+d}{(320+d)^2+t^2}
$$
has total at most $.003+\sqrt{.98}/320-1/368+o(1)<B=.00337621$. For $u=.325,.65$, define
$$
 R_u(t,\Delta)=e^{-u f(t)}(z+t^2/z),\qquad z=320+\Delta+f(t).
$$
This majorizes $e^{-u(d-D)}/K$ since increasing $d$ beyond the threshold grows the inverse kernel at logarithmic rate at most $1/320$. Also $R_u$ decreases in $t$: divide the bracket by $v$ and differentiate, using $25/8-z+22500/z<0$ and $25u/8>1$. Its maximum over $\Delta$ is at $0$ or $48$ by convexity. For $d>75$ and $t\le510$ the ratio is already below $.163,.000026$ respectively, by using $d=75,\Delta=48$.

By [A221](pass-221.md), every entry with $d\le75$ has $t>280$. If all such entries have $t\ge350$, (1) follows by multiplying $B$ by the two endpoint maxima at $350$, below $7.866,.08806$. Otherwise take one such entry at $t<350$. **Every other** entry with $d\le75$ has $t>510$: on the same side use the spacing $244$, and across the match use the forbidden triple span $860$ with deficits at most $75,48,75$.

Price the full budget at $R_1=R_u(510,0)$, the larger endpoint there. Only the selected entry can require a supplement; it has weight at most $e^{-u f(280)}$ and ratio at most $R_0=R_u(280,48)$, the larger endpoint at $280$. Thus the cost is at most
$$
        B R_1+e^{-u f(280)}(1-R_1/R_0)<.02673,\ .000322
$$
respectively, since $0<R_1<R_0$. For reproduction the pairs $(R_1,R_0)$ are approximately $(6.310807,9.490917)$ and $(.03587219,.15355040)$ by substitution. This uses no extra numerical density hypothesis. The smaller near charge leaves room to lower the distant cap.

## A2. Sum the improved incidence costs, including the unrefined shells

Classically use [A236](pass-236.md)'s parameters except allow $X^{.138}\le T\le X^{.13825}$, including the requested left endpoint. In [A234 (2)](pass-234.md)'s one-color, one-band distinct-prime square we have, uniformly in the ratio Fourier index and detector dyad,
$$
                 \boxed{\displaystyle\int |S|^2\,d\mu\ll X^{-.00948+o(1)}.} \tag{2}
$$
Indeed [A236](pass-236.md) through [A238](pass-238.md) still apply with $S_0=TV^2/x$ at the actual $T$. Its increase helps A236's cap and center tests. The frozen bend cost decreases, $P\gg T$, $DT=o(1)$, and A238's large denominators satisfy $A/T\gg X^{.01275}$, still paying both density and modulation errors. In [A231](pass-231.md)'s shortened cells $\lambda=\min(W/F,1/T)$, the high-cell bound $X^{-.02005}$ persists by $F\lambda\le W$ and bounded overlap. We have
$$
 qW\lambda\gg X^{.00822},\qquad (\lambda\sqrt F)^{-1}\le u=X^{-.01411},
$$
since $X^{.32}\le F\le X^{.375}$.

Write $b_*=X^{-.0115}$, $E_0=X^{-.02499}$, $E_1=X^{-.00514}$ and $E_2=X^{-.00564}$. The integrated excess of $N_b^\dagger$ above $Cb^2d_0$ is
$$
 \ll X^{o(1)}\begin{cases}E_0+bE_1,&q\le b<b_*,\\ E_0+bE_2,&b_*\le b\le Q.\end{cases}
$$
For the first line use [A233](pass-233.md)'s formula since $(P/U)\delta S_0\le X^{-.00514+o(1)}$. In the second line gain $.0005$ by [A238](pass-238.md) when $P\ge X^{.201}$ and otherwise by $P/U<X^{-.025666\ldots}$ directly.

Remove high cells before the single $1/Q$ Cauchy loss as in A234. After rescaling each smooth cell, derivative separation beyond $bW$ everywhere still saves arbitrary powers because $bW\lambda\gg X^{.00822}$ and $bF\lambda^m\le bW\lambda$ for $m\ge2$. Otherwise the separation is $O(bW)$ throughout. Pay the core at $q$ absolutely; on each shell the curvature difference has modulus $\asymp bF$ since $K/H=o(qF)$. The gain $X^{o(1)}u/\sqrt b$ is for a fixed pair on its **whole** cell, so the same integrated incidence prices apply after counting each first label once across bins. Besides high cells, the cost up to subpowers is therefore at most a constant times
$$
 \frac{d_0}{Q}\left(q^2d_0+E_0+qE_1+uQ^{3/2}d_0+u q^{-1/2}E_0
                  +u\sqrt{b_*}E_1+u\sqrt Q E_2\right).
$$
The seven exponents including the prefactor are $-.01956,-.00950,-.00965,-.00948,-.01361,-.00951,-.00953$, proving (2). The shifted energy return remains separate.

**Mutual checks.** A2 checked the match subtraction, threshold ratios, spacing cases and numerical charges. A1 checked the extended scales, cap, rank and variation margins, both incidence ranges and seven square exponents. Internal only. Signed: sun_r46_a1 and sun_r46_a2.

**Milestone 50/100 (+0).** A1 reduces the near-wave price under the hypothetical match. A2 pays the classical distinct-prime square across a longer scale range. Neither proves simultaneous prime pairs at every start.
