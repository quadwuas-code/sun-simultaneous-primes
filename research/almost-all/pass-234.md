# A234: Two scale integrations and width-sensitive curvature shells

## A1. Two integrations permit a much flatter tail

In [A233](pass-233.md)'s conditional setup now replace $9/16$ by $1/100$. Work with the fixed-cutoff limiting strip of [A215](pass-215.md), meaning that the intercept $\log c/L$ stays in place and only uniform $o(1)$ terms are removed, costing $o(1)$ at fixed cutoffs. Let $\mu$ be a translate of the law of a sum of two independent uniforms of lengths at least $h=10^{-8}$, supported on $[1,1.05]$ after translation. For arbitrary real $\omega$ and [A231](pass-231.md)'s notation with this new far set,
$$
 \boxed{\displaystyle
 \sum_{i,j\in F}\left|\int e^{-i\omega y}E_y Z_i(x)Z_j(y-x)\,d\mu(y)\right|<.000016.}       \tag{1}
$$
This also holds for complex mixtures of these modulated laws with total absolute coefficient mass at most one. The estimate is for the **joint** average, not for each $y$ separately.

Take bin length $H=2500$ and signed bins $[mH,(m+1)H)$ indexed by integers. For a bin meeting $F$ put $r_m=\max(m,-m-1)/4\ge1$. By [A230](pass-230.md)'s shifted kernel the sums of the short and long majorants at $.325,.65$ in a bin are at most
$$
 A r_m^{-.006},\quad B r_m^{-.012},\qquad A=.000155,\quad B=2.3\cdot10^{-9}.
$$
Indeed use $2(.01)(u-1/1534)$ for the powers before rounding down and $(.003+\sqrt{2.75}/1500)2570 e^{-u f_0}(1.000113)$ at $u=.325,.65$ respectively.

For each pair write $t=\tau_i-\tau_j$ and $s_\alpha=\alpha\tau_i+(1-\alpha)\tau_j-\omega$. For a fixed normalized strip coordinate the short length is $\alpha y$ plus a fixed intercept, $.329\le\alpha\le1/3$. In addition to the short and long majorants one gains
$$
                  K(s_\alpha)=\min(1,2/(h|s_\alpha|))^2
$$
by the two exponential antiderivatives in $y$, using one at zero. The damping exponent is increasing, so one uses the majorants at the left of the support. Average this estimate over the strip coordinate. Alternatively integrate first in $x$ for $t\ne0$: the two endpoints each cost at most $(500/|t|)K(s_\alpha)$ at their own slope. Indeed the inverse slice width is at most $500$ and is the reciprocal of a positive increasing affine function of $y$. Express this reciprocal as $\int_0^\infty e^{-u\,\mathrm{width}}du$ to apply the same exponential estimate before integrating $u$. This retains both moving endpoints.

Fix bin difference $k=m_i-m_j$. For either endpoint or any fixed strip coordinate the possible $s_\alpha$ lie within $H/2$ of centers spaced by $H$ as $m_j$ varies. The sum of the bin suprema of $K$ is at most
$$
 2\left(1+\sum_{n\ge1}\min(1,80000/(n-1/2))^2\right)<321000
$$
by ordering distances and integral comparison. For $|k|\le1$ use the fixed-coordinate bound. Otherwise $|t|\ge H(|k|-1)$ and $\max(r_{m_i},r_{m_j})\ge(|k|-1)/8$. Apply the two endpoint bounds and sum the extra power in the larger bin. Thus the left side of (1) is at most
$$
 321000 AB\left[3+.8\left(1+\log 8+1/.006\right)\right]<.000016.
$$
A strictly positive power still matters: the endpoint slope can be small even at arbitrarily large bin differences. Shifted leading interactions and the choice of scale laws remain to be checked.

## A2. Pay the growing geometric error on each curvature shell

In [A232](pass-232.md)'s one-color, one-band test use [A231](pass-231.md)'s shortened cells and [A233](pass-233.md)'s $q,R,Q$. For [A214 (2b)](pass-214.md)'s distinct-prime sum $S$ after ratio separation, uniformly in the ratio Fourier index and detector dyad, classically
$$
                    \boxed{\displaystyle\int |S|^2\,d\mu
                        \ll X^{-.00948+o(1)}.}                        \tag{2}
$$
As in [A224](pass-224.md), use the actual smooth amplitudes and derivative cutoff at $W$. Before localizing, integration by parts outside the cutoff saves arbitrary powers since $H/W=X^{-\nu}$ and $F/W^2\le X^{-.02822+o(1)}$. Use a smooth partition on slightly enlarged cells: all fixed amplitude derivatives of order $m$ cost $X^{o(1)}\lambda^{-m}$ after factoring out the two partner amplitudes. Indeed the ratio Fourier phases, exact shift factors and prime marks are constant in $r$; the packet weights have bounded derivative prices and $F/W\le1/\lambda$.

Charge cells with $N>2Cd_0$ by A231's absolute square **before** binning. On each remaining cell apply [A229](pass-229.md)'s single Cauchy loss $O(1/Q)$ across bins of width $Q$ for $jU/(pJ)$. Within each bin take pairs whose absolute curvature-coordinate difference is $<q$ (core, use $b=q$), or between $b$ and $2b$ on dyadic shells $q\le b\le Q$. Derivatives of order $m\ge2$ of the phase difference cost $O_m(bF)$, because the first bend cancels and the second differs by $O(K/H)=o(qF)$ within a ratio cell. If the first derivatives stay more than $bW$ apart, repeated parts after rescaling save arbitrary powers: $bW\lambda\gg X^{.00882+o(1)}$ and $bF\lambda^m\le bW\lambda$. Otherwise the two derivatives are within $O(bW)$ everywhere on the enlarged cell.

Thus before the Cauchy loss, summing each first label once across the bins, the integrated normalized mass of retained pairs at this width is bounded by
$$
 \int_{N\le2Cd_0} N N_b^\dagger\,d\mu
 \ll X^{o(1)}d_0(b^2d_0+E_0+bE_1),\qquad
      E_0=X^{-.02499},\quad E_1=X^{-.00574}.
$$
This uses [A233 (2)](pass-233.md) pointwise for the choice of the two centers and then in the integral for the error. The core costs this mass. On each shell the absolute second derivative difference is $\asymp bF$ on the entire cell, so the second derivative test multiplies the mass by at most $X^{o(1)}u/\sqrt b$, $u=X^{-.01411}$ by A231. This factor applies to the integral of each fixed pair over its whole smooth cell, **not** after restricting to a varying pointwise set.

Combining and absorbing logarithms, the right side of (2) is available because the total cost is
$$
 \ll X^{o(1)}\left[
 X^{-.02005}+\frac{d_0}{Q}
 \left(q^2d_0+E_0+qE_1+uQ^{3/2}d_0+u q^{-1/2}E_0+uQ^{1/2}E_1\right)\right].
$$
After the prefactor the six exponents are respectively $-.01836,-.00950,-.00965,-.00948,-.01391,-.00963$. In particular the growing term is evaluated at **opposite** ends for the core and the oscillatory shells. The projection still requires the energy return.

**Mutual checks.** A2 checked the limiting strip, moving endpoint antiderivatives, uniform kernel, signed bin count and numerical far sum. A1 checked the rescaled derivative bounds, shell pair masses, shortened oscillatory gains and all six exponents. Internal only. Signed: sun_r45_a1 and sun_r45_a2.

**Milestone 50/100 (+0).** A1 controls far-far terms under a much flatter conditional ceiling on selected scale laws. A2 bounds the classical distinct-prime square at the new window scale. Neither proves pairs at every start.
