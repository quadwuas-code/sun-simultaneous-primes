# A242: One shifted kernel budget and the index of the primitive plane

## A1. Use one budget for both sides of the lifted cutoff

In [A241 (1)](pass-241.md) replace the cap $28.5$ by
$$
                    \boxed{F_*=27.875.}                              \tag{1}
$$
All other hypotheses and the same auxiliary trace conclusion persist. This is classical, still under the exact hypothetical primitive match, $\Delta\le48$ and at most three outer competitors with multiplicity.

Write $z=e^{-.325F_*}$. For one far entry against a fixed partner take $h=10^{-8}$. At $|t|\ge11000$ A241 permits the denominator $3.023$ rather than $2.288$. Do not integrate the two pieces separately. In the lifted variable $t'=b-\tau_{\rm fixed}$, taking the corresponding sign, use
$$
 C(t')=\begin{cases}2.288,&|t'|\le21000,\\3.023,&|t'|>21000.\end{cases}
$$
Indeed a shift has magnitude at most $10^4$. Thus $C(t')$ never exceeds the denominator available to the original summand. Replace the latter by $C(t')$ **inside** the integral and sum the same kernel budget $.005237$ only once, even on the overlap.

Now $M(t')/C(t')$ is symmetric decreasing, so the layer-cake centering in [A240](pass-240.md) still works. The fixed-partner coefficient multiplying $z$ or $z^2$ and the other majorant is at most
$$
 (1+2h)^2(.005237)2000\left(\frac{1+\log21}{2.288}
           +\frac{.5+\log(2/(329h\cdot21))}{3.023}\right)<56.
$$
Keep A241's $24$ for $h=.001$ and its paired bound $5.69\cdot10^8 z^3$ before the distant tail. That tail costs at most $.4\exp(116.8-.875F_*-108)<7\cdot10^{-8}$.

In [A232 (1)](pass-232.md) use $p_0=.02675$, $q_0=.000323$, $a=56z$, $b=56z^2$ and
$$
 c=.000907>p_0 q_0+a q_0+b p_0+5.69\cdot10^8 z^3+7\cdot10^{-8}.
$$
Since the two leading triangle sums include unit terms, $.033263+.000324+.000907<.03392+.00056724+.000095$ and both individual coefficients decrease versus [A235](pass-235.md). Endpoint RMS uses $p_0+48z<.03234$, $q_0+48z^2<.000324$, leaving $>.009-.000907$. Thus A241's leading tests and transfer still apply, retaining the moving strip and both $.0005$ floors. This asserts neither zero hypothesis.

## A2. Keep the projected lattice index after finding the plane

In [A241](pass-241.md)'s classical shifted setup the rank-one test there holds. More strongly, for $X^{-.013}\le b\le Q$ and $P\ge X^{.1999}$,
$$
 \boxed{\displaystyle \int (N_b^\dagger-Cb^2d_0)_+\,d\mu
 \ll X^{-.00170+o(1)}(P/U)b\delta S_0.}                              \tag{2}
$$
This is a gain on the growing term beyond the assigned $.00124$, with $R,Q$ unchanged. The oscillatory square remains separate.

Use A241's reduction with $G\ge X^{-.0006}$, $a\le PX^{.00170}$ and near tolerance $X^{-.0052}$. The smaller dyads cost $G(1+bJ)\ll X^{.04386+o(1)}$ and outside the near test $GX^{.0052}\le X^{.043267}$, both below $S_0 X^{-.00170}$. The center variation remains $O(G/S_0)$. Rank two still saves $.00349$ up to subpowers and larger primitive denominators save $.00170$. The small-denominator argument is unchanged except $Z\ge X^{.0927}$ for sufficiently large $X$, still enough since the second term in [A237](pass-237.md)'s derivative bound is $(hZ)^{-1/6}$. Thus the new near-hit count with the desired $.00170$ gain would imply (2) and includes A241's narrower test.

In each remaining dyad $A\le a<2A$, $A\gg X^{.1499}$, take [A238](pass-238.md)'s triples $(a,d,z)$ with $z=dk-ak'$, $|d-(c_i/c_{i'})a|\ll A/T$ and $|z-a\alpha_{i'}+d\alpha_i|\ll PD$ for each window pair. Set $\tau=X^{-.00340}$. Pairs with at most $\tau A^2/T$ triples together cost
$$
 \ll T^2(\tau A^2/T)(PG/A)(1+P/A)\ll X^{-.00170}TP^2G.
$$
Here $PG/A$ counts positive multiples up to constants, and the last factor counts index pairs on a determinant line.

In the dense case rank three is impossible by A238's volume bound $O(A^2PD/T)=o(\tau A^2/T)$, and two distinct primitive directions occur. Write the primitive plane as $s z=u'a-u d$, $s>0$. **Retain the index $s$ in the number of available directions**, not just its upper bound: every projected triangle of triples and the origin has area zero or at least $s/2$, since its lifted cross product is an integer multiple of the primitive normal. Triangulating with all points as vertices gives
$$
          \#\{(a,d,z)\}\ll A^2/(sT),\qquad s\ll1/\tau.
$$
As in A238, $\tau A/T\to\infty$ forces angular spread $\gg\tau/T$. Thus $|s\alpha_i-u|\ll s PD T/(\tau A)\ll X^{-.00759+o(1)}$, so $sk+u=la$, $sk'+u'=ld$ with $0<|l|\asymp sP/A$. The centered near test implies
$$
           \left\|\frac{gs x}{l V^2 c_i c_{i'}}\right\|\ll X^{-.0052}
$$
since $Z/P\ll X^{.13141-.1999}$.

Fix $g,s,l$ before counting windows. A238's thickening by $1/T$ and derivative $\asymp Z$ in the second center give $O(T^2 X^{-.0052})$ pairs. Each dense pair has just one plane and at most one index pair for a fixed projected point and $l$. The cost is therefore
$$
 \ll T^2 X^{-.0052}\frac{PG}{A}
       \sum_{s\ll1/\tau}\frac{sP}{A}\frac{A^2}{sT}
 \ll X^{-.00180}TP^2G .
$$
The determinant index cancels the growth in the number of possible nonzero $l$. This proves (2) after the dyadic sums, without a distribution hypothesis on the two modulations.

**Mutual checks.** A2 checked the lifted cutoff, single kernel budget, centered integral, paired tail, triangle and RMS prices. A1 checked the new dyads, projected lattice index, angular spread, modulation errors and final multiplicities. Internal only. Signed: sun_r47_a1 and sun_r47_a2.

**Milestone 50/100 (+0).** A1 lowers the flat cap under the hypothetical match and competitor count. A2 exceeds the assigned classical incidence gain. Neither proves prime pairs at every start.
