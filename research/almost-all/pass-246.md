# A246: Compact mask savings and two primitive residue coordinates

## A1. Remove near supplements in the compact masks

In [A245 (1)](pass-245.md) **test** cap $23$ under the same classical hypothetical primitive match, $\Delta\le48$, and at most three outer competitors with multiplicity. Here we verify [A225](pass-225.md)'s last eight-mask step assuming [A222](pass-222.md)'s endpoint losses and [A224](pass-224.md)'s two compact boxes, not yet their reductions at this cap. For $h=10^{-7}$ the coefficient on $Q_1$ in [A232](pass-232.md)'s triangle price in these boxes satisfies
$$
                      \boxed{p_0+a<.03110.}                         \tag{1}
$$

Write the ordered leading frequencies as $(-V,0,U,W)$ after shifting the best to zero, and $z=e^{-.325(23)}$. For an endpoint match the gain $e^{-.325(\Delta-D)}$ applies to **both** the near and far short charges: normalize those slots at $\Delta$ first, leaving their partners at $D$. Thus the coefficient is at most $(.02334+38z)e^{-.325(1.13)}<.03110$ by A245.

For an interior match use [A244](pass-244.md)'s $B,\lambda,H$ with $u=.325$. Any leading neighbor within $820$ precludes a supplement on that wing: the match, neighbor and a supplementary entry would violate [A221](pass-221.md)'s triple span $>820$, since all have deficits at most $75$. In A224's first box the two interiors are separated by $U\le350$. Thus any remaining supplement on the other wing has distance $>860-U\ge510$ by A221's stronger triple with the match in the middle. In the second box both adjacent distances are at most $820$ for either interior, since $V\le325$, $535<U\le635$ and $W\le1035$. All such distances are relative to the match, not the projection.

Subtract the other three leading kernels as in A245 before adding back at most one supplement. Since $H(510)<.00165$, this gives
$$
 p_0\le\lambda\left(B-\sum_{t=635,1190,1350}\frac{500}{500^2+t^2}\right)+H(510)<.0094,
 \qquad .0094+38z<.03110.
$$
The kernel bounds use A245's sorted distances in both boxes. Keep the full paired price. A245's $h=10^{-7}$ bounds use widths $\le577$ after lowering $d$, so still give $q_0+b\le.000253+38z^2<.000266$ and
$$
 c\le .02334(.000253)+38z(.000253+.02334z)+2.64\cdot10^7 z^3
        +.4e^{116.8-.875(23)-108}<.00484.
$$
Thus the total omitted cost is below
$$
 .03110(2+2e^{-.65(1.13)})+.000266(2+2e^{-.32(1.13)})+.00484<.098.
$$
A245's same inside translations give $.114-.00002-.098-16(1350+75)2h>.011$ on the actual moving strip at fixed cutoffs. This is a conditional compact comparison only, with both $.0005$ floors unchanged.

## A2. Two residue coordinates on the primitive plane

Classically use [A243](pass-243.md)'s geometric prices in [A236](pass-236.md)'s shifted setup, now at
$$
 T=X^{.1432},\quad q=X^{-.02482},\quad Q=X^{-.01054},\quad
 b=X^{-y}\in[q,Q],\quad R_b=UbX^{-.00008},\quad D=X^\nu/R_b,
 \qquad S_0=TV^2/x\asymp X^{.049866\ldots}.
$$
Take $y<.02140$, $\eta=.01070-y/2$, $P\ge X^{.196}$ and $X^{-.0005}\le G\ll X^\nu/(b\delta)$. For $|n|\asymp PG$, $\|n\theta\|\le D$, write $|n|=ga$ with reduced nearest ratio $d/a$. On each dyad $A\le a<2A$ meeting $PX^{-.08}<a\le PX^\eta$, the sum of integrated geometric prices over these hits, before the $O(b\delta/(UP))$ factor, is
$$
                       \boxed{\ll X^{-\eta+o(1)}P^2 S_0.}           \tag{2}
$$
This is the large-primitive part only. Here $PD\le X^{-.02491+y+o(1)}$, $G/S_0\ll X^{-.02480+y}$ and $A\gg X^{.116}$.

Use [A238](pass-238.md)'s triples $(a,d,z)$ for each window pair, with $z=dk-ak'$ satisfying
$$
 |d-(c_i/c_{i'})a|\ll A/T,\qquad |z-a\alpha_{i'}+d\alpha_i|\ll PD.
$$
Use $\tau=X^{-\eta}$ for $A\le P$ but $\tau=X^{-2\eta}$ for $A>P$. Window pairs with at most $\tau A^2/T$ triples together supply at most
$$
 \ll T^2(\tau A^2/T)(PG/A)(1+P/A)\ll X^{-\eta}TP^2G
$$
hits by the determinant-line count, enough by the integrated bound $X^{o(1)}S_0/(TG)$.

Otherwise $PD=o(\tau)$ and $\tau A^2/T\to\infty$, so [A242](pass-242.md)'s triangulations give a unique primitive plane $sz=u'a-ud$ and $O(A^2/(sT))$ directions, with $1\le s\ll1/\tau$. Reduced slopes separated by $\gg A^{-2}$ span $\gg\tau/T$. Thus
$$
 |s\alpha_i-u|\ll sPD T/(\tau A)=o(sP),\qquad
 sk+u=la,\quad sk'+u'=ld,\qquad 0<|l|\asymp sP/A.
$$
In particular **$(l,s)=1$**: any common prime would divide $u,u'$ as well. For fixed $l$ both $a,d$ are prescribed modulo $s$, not just their ratio. Hence at most
$$
       O\big((1+A/s)(1+A/(sT))\big)=O(A^2/(s^2T))
$$
directions occur if $A>P$, since then $A\gg sT$ by $.196>.1432+2(.00543)$. Each determines at most one index pair at that $l$.

The error of replacing $ga/\kappa$ by $gs/l$ in the centered phase, divided by $G/S_0$, is $O(DT^2/(\tau A))\ll X^{-.034}$, since $D\ll X^{-.22657+y}$ and $y+2\eta=.02140$. Thus for fixed $g,s,l$, use A243's annuli for $\|gsx/(lV^2 c_i c_{i'})\|$: at radius $\rho\ge G/S_0$ there are $O(T^2\rho)$ window pairs by thickening, as $Gx/V^2\gg1$. The innermost integrated price is $\ll X^{o(1)}S_0/(TG)$, and farther annuli cost $O(1/(T\rho))$ each per hit. The summed price over windows is $\ll X^{o(1)}T$. There is no sum over normals for a given dense pair. Therefore with $j=1$ for $A\le P$, $j=2$ for $A>P$, the dense price is
$$
 \ll X^{o(1)}T\frac{PG}{A}\sum_{s\ll1/\tau}\frac{sP}{A}\frac{A^2}{s^jT}
 \ll X^{o(1)}P^2G
 \begin{cases} X^\eta,&A\le P,\\1,&A>P.\end{cases}
$$
The second sum is harmonic. Since $G/S_0\ll X^{-2\eta-.00340}$ this proves (2) without a distribution hypothesis on either modulation.

**Mutual checks.** A2 checked the two boxes, wing and endpoint savings, kernel prices and translated-mask margin. A1 checked the two density cuts, primitive normal, both residues, center error and integrated prices. Internal only. Signed: sun_r48_a1 and sun_r48_a2.

**Milestone 50/100 (+0).** A1 clears the compact masks at the trial cap, not yet its full reduction. A2 bounds the large primitive directions at the finer scale. Neither proves prime pairs at every start.
