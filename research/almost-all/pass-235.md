# A235: An integrable far envelope and the shorter-window projection

## A1. The far ceiling need grow only twice logarithmically

Keep [A233 (1)](pass-233.md)'s classical hypothetical exact match with $\Delta\le48$, actual moving strip, both $.0005$ floors and all other hypotheses. In its count of at most **three** outer competitors, with multiplicity, use the same curve through $|\tau|=10^4$, then use
$$
 \boxed{\displaystyle f(v)=f_0+g(\log(v/v_0)),\qquad
 g\ge0\ \text{nondecreasing},\quad
 \int_0^\infty e^{-.324g(t)}dt\le1600.}                              \tag{1}
$$
Here $f_0=8+(25/8)\log v_0$ and $g(0)=0$. Then the same auxiliary $e=1$ trace lower $\gg\log Y'$ holds on a set of $y$ of measure $\gg1$. In particular take
$$
                     g(t)=4\log(1+t/400).
$$
The integral is $400/.296<1600$, and $g(t)\le t/100$ with $g(t)=o(t)$ at infinity. Neither the match nor the count is proved; a constant far curve is not covered.

### A joint price independent of the projected frequency

Use [A234](pass-234.md)'s modulated scale laws with component lengths at least $h=10^{-8}$. In its bins replace **both** powers by
$$
 \phi(r)=\exp(-.324g(\max(0,2\log r-.00023))).
$$
Indeed $\log(v/v_0)\ge2\log r_m-.00023$, and the inverse kernel majorant at $1500+\Delta+f_0+s$ has log derivative in $s$ at most $1/1534$. Thus even the short weight gains $e^{-(.325-1/1534)s}$ against this growth. No derivative of $g$ is required. For $n=|k|-1\ge1$ use $\phi(\max(1,n/8))$ from the larger bin. By integral comparison the far-far cost in A234 becomes at most
$$
 321000 AB\left[3+.8\left(1+\log8+.000115+800\right)\right]<.000074.
$$

Against one fixed entry, the sum over far short entries costs at most $a=.00201$ times its long majorant; in reversed slots use $b=.000000030$ times the short majorant. To see this, discard $\phi$ and **recenter** the length-$2500$ bins so their central bin is centered at the fixed frequency. The same $A,B$ bounds apply to the far entries in each bin by the shifted kernel, including partial bins. Use the trivial bound on the central bin. Elsewhere use A234's strip factor $1000/|t|$ times the mean of the two endpoint factors $K(s_\alpha)$, taking bin suprema.

Sort the two factors separately in decreasing order for each endpoint. In positions $2m-2,2m-1$ for $m\ge1$, zero-based and excluding the central bin, the strip factor is at most $.4/(m-1/2)$. The scale factor is at most $\min(1,N/m)^2$, $N=244000$. Indeed its centers are spaced by at least $2500\alpha$ or $2500(1-\alpha)$; allowing for the half-bin gives a distance at least $2500(.329)(m-1.5)$ for $m>N$. This suffices since $2/(h\cdot2500\cdot.329)<243162$. By rearrangement the multiplier on $A,B$ is at most
$$
 1+.8\left(2+\log N+.501\right)<12.93.
$$
Here $\sum_{m=2}^N(m-1/2)^{-1}\le\log N$ by midpoint convexity, and beyond $N$ sum $N^2/m^3$ with the correction $m/(m-.5)$. For laws with both lengths at least $.001$ one can instead use $N=5$ and $.55$ in place of $.501$, giving a multiplier below $4.34$ and $a<.00068$.

Consequently [A232 (1)](pass-232.md)'s **joint** bound holds for such a law with $p_0,q_0$ unchanged, the new $a,b$ above and
$$
              c=.000095>p_0q_0+a q_0+b p_0+.000074.
$$
For complex mixtures apply the triangle version to each component. Its coefficients on $Q_1,P_1$ are at most $.03392,.00056724$ respectively. On [A222](pass-222.md)'s actual two-uniform endpoint laws keep the RMS version: here $p_0+2(.00068)<.03395,\ q_0+2b<.00057$, so [A233](pass-233.md)'s diagonal argument costs at most the original $E$ plus $.000095$.

### Put all leading tests on these laws

Use [A228](pass-228.md)'s empty shell and the leading tests in [A233](pass-233.md). The same dropout cost $.0008$ works since both other-slot triangle bounds including omitted interactions are below $4.1$. At the new triangle prices the three-entry charges at $s=0,1$ are below $.104,.071$; the four-entry interior charge is below $.1054$, and the projection at $U$ costs below $.089$ at $s=1$, with the same relative monotonicity. In particular [A220](pass-220.md)'s $W\ge10^6,\ s\le1$ comparison retains $.2466-.1409-.089-.0061-.000001>.010$. The joint endpoint margins exceed $.009-.000095$.

All two-uniform tests already qualify, including their rotations and tilts. For [A215](pass-215.md)'s single full uniform replace the length $.05$ by $.05-h$ and convolve with a uniform of length $h$ on the inside, keeping the rotation. The density changes in $L^1$ by at most $2h/.05$ by averaging shorter intervals. For discrete masks spread each atom by two independent uniforms of length $h$ on a combined interval inside $[1,1.05]$ touching that atom, retaining its weight and modulating at the projected frequency. After this rotation the modulus of each order's derivative at fixed strip coordinate is bounded by the largest relative frequency plus $75$, up to $o(1)$. Thus:

* In A215's compact triple the change is at most $9(2000+75)2h$. If using [A219](pass-219.md)'s compact triple with $W\ge10^9$, use two uniforms each of length $5\cdot10^{-7}$ instead: the change in the nine orders is at most $.018675$ and the distant self costs at most $(4\cdot10^6/W)^2$. These fit beside $.851+.106$. For A220's split atoms translate **both** members of each pair by the same two uniforms of length $h$ inside the interval. The phase reversal persists, and the additional triple variation $9(1500+75)2h$ fits beside $.851+.106+.0061+.0225$.
* In [A225](pass-225.md)'s compact masks the change is at most $16(3750+75)2h$. Even with the larger compact box of [A224](pass-224.md) this leaves $.114-.106-.00002-.001224>.005$. All placements use one common law across the strip, not separate laws for different orders.

The resulting test densities have bounded variation at the chosen leading cutoff, so apply A228's distant-pair transfer directly, without smoothing again. The limiting-strip replacement in A234 costs $o(1)$ only at fixed cutoffs. [A197](pass-197.md)'s signed sieve gives the stated conclusion without #003 or #384. This does not handle a fourth competitor or decide the upstream signed estimate.

## A2. Recover the original shifted projection on shorter windows

Take [A228 (2)](pass-228.md)'s original $M^2$-normalized energy with $r_v=(v+\sigma)/V$, $|\sigma|\le2$, character on integer $v$, any unit-bounded prime marks $c_p$ common across $v$, and every original packet, translate and prime cutoff. Keep [A210](pass-210.md)'s windows and bend allowance, one bend per window, now with
$$
 T=X^{.13765},\qquad H=X^{.2016},\qquad L=\lfloor X^{.001}\rfloor
$$
and up to $L$ disjoint bands of length at most $H/T$ per window. Then classically, without #003 or #384,
$$
 \boxed{\displaystyle
 \mathcal P(c,\sigma)=M^2\sum_i\frac V{W_i}\sum_{\ell\in I_i}
 \left|V^{-1}\sum_v\chi_i(r_v)Z_v
 e(-\ell v/W_i-\beta_i(r_v-c_i)^2)\right|^2
 \ll L X^{-.00473}.}                                                \tag{2}
$$
This is [Council 230](handoff-230.md)'s real-shift test. No nominal shifts are used.

For one color and one band index in [A232](pass-232.md), let $P_0$ denote its energy for the good part $Z'$ of [A216](pass-216.md). Use [A215](pass-215.md)'s projection test with shifted polynomials $e(l(Vr-\sigma)/W_i)$: convolution bounds its fixed derivatives after demodulation at cost $X^{o(1)}H^m$ since $lV/W_i\ll H$ and $T<H$. Period Parseval summed over the windows gives derivative energy $\mathcal E\ll P_0$. No estimate for separate arbitrary marks depending on $v$ enters. After Poisson the shift and the prime marks supply $e(-(k+\alpha)\sigma)\overline{c_p}$, constant in $r$.

In [A214 (2b)](pass-214.md) the ratio cell still has length $1/H$. The squared product of the two separated amplitudes at Fourier index $m$ integrates to $O((1+|m|)^{-4}\mathcal E^2)$, since the shortened sample cells have bounded overlap and the ratio change of variables is unchanged. Apply Cauchy with [A234 (2)](pass-234.md) and sum over $m$ and dyads. Thus the distinct-prime portion of $M\mathcal Q_G$ costs $\ll X^{-.00474+o(1)}P_0$. A232 removes the nonzero equal-prime portion. By [A231](pass-231.md) and A216's scaled pairing and Cauchy return,
$$
 P_0^2\ll X^{o(1)}\left(X^{-.00474}P_0+X^{-.02498}+X^{-.20}+M^2/U\right).
$$
The last three terms pay the constant detector mode, squared linearization and discarded pairing. Since $M^2/U\le X^{-.1166}$, this gives $P_0\ll X^{-.00473}$. Restore the discarded sample by grid contraction at cost $X^{o(1)}M^2/U$ in this normalized square before triangle. Sum over colors and band indices to obtain (2).

In particular [A217 (2)](pass-217.md)'s weighted sum with $c_p=e(ap/b)$ and $\sigma=a/b+j/J_*$ costs $\ll B_* L X^{-.00473}\ll X^{-.00033}$ at $B_*=X^{.0034}$. This includes $0/1$ and uses only bounded oversampling mass and $\sum_{b\le B_*}\varphi(b)/b\le B_*$. It does not pay the whole spectrum or remove the premise of [A203](pass-203.md)'s separate equivalence.

**Mutual checks.** A2 checked the integrable envelope, recentered-bin rearrangement, endpoint and compact prices, translated scale laws and distant transfer. A1 checked the shifted test polynomial, derivative Parseval, ratio separation, dyadic return, all detector and sample errors and weighted total. Internal only. Signed: sun_r45_a1 and sun_r45_a2.

**Milestone 50/100 (+0).** A1 permits a double-logarithmic far tail under the hypothetical match. A2 meets the classical shorter-window shifted projection target. Neither proves pairs at every start.
