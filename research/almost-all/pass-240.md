# A240: Lower the flat ceiling and project variable windows with smooth phases

## A1. Lower the flat cap to 29 by integrating the shifted budgets

Keep [A238 (1)](pass-238.md)'s classical exact hypothetical match, $\Delta\le48$, count of at most three outer competitors with multiplicity and all its other hypotheses. The same auxiliary $e=1$ trace conclusion on a positive-measure set of scales holds with the smaller ceiling
$$
          \boxed{\displaystyle f(v)=\min(8+(25/8)\log v,29).}        \tag{1}
$$
Thus the cap starts before $|\tau|=4400$. Keep the actual moving divisor strip and both $.0005$ floors. No zero hypothesis is asserted; neither #003 nor #384 is used.

### A continuous substitute for the fixed bins

Use the fixed cutoffs and limiting strip as in A238. The near omissions through the breakpoint cost $p_0=.02675$, $q_0=.000323$ by [A239](pass-239.md); entries within $144$ other than the match have $d>87$ by [A213](pass-213.md). Write $F$ for the remaining omitted entries, with $d>\Delta+29$. For two entries define $t=\tau_i-\tau_j$, $s=\alpha\tau_i+(1-\alpha)\tau_j-\omega$ and
$$
 M(t)=\min(1,1000/|t|),\quad N_h(s)=\min(1,2/(h|s|))^2,
 \qquad h=10^{-8}\ \text{or}\ .001,
$$
using one at zero. For each [A235](pass-235.md) law with both lengths at least $h$, the gain over the two exponential majorants is bounded above by $(1+2h)^2$ times the mean of $M(t)N_h(s)$ at the two endpoint slopes. For $|t|>1000$ this is [A234](pass-234.md)'s antiderivative. Otherwise its fixed-coordinate estimate uses slopes in an interval of length $.004$, so $s$ changes by at most four to either endpoint.

For each far frequency $\tau$ to be summed introduce an integration variable $b$ with $|b-\tau|\le10^4$. Its kernel is
$$
       K_b=\frac{500+d}{(500+d)^2+(b-\tau)^2},\qquad
           \sum_F K_b\le .003+\sqrt{1.25}/500+o(1)<.005237
$$
by A213 unsmoothed, uniformly on the bounded enlarged range. Replacing $\tau$ by $b$ in the product $MN_h$ loses at most a factor
$$
       D_h(b-\tau)=(1+|b-\tau|/1000)(1+h|b-\tau|/2)^2
$$
by triangle, multiplicatively for two replacements. For $u=.325,.65$,
$$
 e^{u(d-D-29)}\int_{|b-\tau|\le10^4}\frac{K_b}{D_h(b-\tau)}\,db
       \ge c_h,\qquad c_{10^{-8}}=1.8707,\quad c_{.001}=1.277.
$$
Indeed lower $d$ to $\Delta+29$ since the log derivative of $K_b$ is at least $-1/500$. Then the exponential is at least one. Scaling by the kernel width shows the integral decreases as the width grows; use $580\ge500+\Delta+29$. Right sums $\sum_{m=1}^{10000}1160/((580^2+m^2)D_h(m))$ exceed the stated constants (floor each summand to $10^{-10}$ if desired).

### Sum once or twice

Consequently each far slot with exponent $u$ costs at most $(.005237/c_h)e^{-29u}$ times ordinary integration of $MN_h$ in the replacement variable: multiply the preceding inequality by the original kernel product, shift its arguments as above, then sum $K_b$ at each fixed $b$. For one fixed partner, by centering the two superlevel intervals together (layer cake) and using endpoint coefficients at least $.329$, the integral is at most
$$
             2000\left(1.5+\log\frac{2}{329h}\right).
$$
Indeed integrate the strip factor to $2/(.329h)$, then its product with the inverse square. Including $(1+2h)^2$ gives fixed-partner coefficients $83e^{-29u}$ for $h=10^{-8}$ and $28e^{-29u}$ for $h=.001$, multiplying the other slot's majorant.

For two far slots use $h=10^{-8}$. First take $|t|\le2500e^{108}$. After replacement allow $|t|\le2500e^{108}+20000$. The two replacement variables map to $(t,s)$ with unit absolute Jacobian, so the product integral costs at most $2000(110)\cdot 8/h$. The complementary pairs cost at most $.4\exp(116.8-.875(29)-108)$ as in [A238](pass-238.md), using [A237](pass-237.md)'s explicit count. Thus, writing $z=e^{-.325(29)}$, the far-far total is below
$$
                 1.38\cdot10^9 z^3+3\cdot10^{-8}.
$$

In [A232 (1)](pass-232.md) take $a=83z,b=83z^2$ (replace $83$ by $28$ for the long scale laws), and
$$
 c=.000736>p_0q_0+a q_0+b p_0+1.38\cdot10^9 z^3+3\cdot10^{-8}.
$$
In triangle form $p_0+a<.033447$, $q_0+b<.000324$. Since the two leading triangle sums each include a unit term, the resulting charge is below A235's: $.033447+.000324+.000736<.03392+.00056724+.000095$. The single dropped-entry charges also decrease. For the two-uniform endpoint RMS tests $p_0+56z<.03395$, $q_0+56z^2<.00057$, so the old endpoint margin exceeds $.009-.000736$. All leading tests and A238's cutoff order and signed transfer now apply. This lowers a sufficient ceiling; it does not allow four competitors or decide the conjecture.

## A2. Return to the original sample, even with variable windows and smooth phases

Take [A235 (2)](pass-235.md)'s classical shifted rows $r_v=(v+\sigma)/V$, $|\sigma|\le2$, with arbitrary unit-bounded prime marks $c_p$ common across $v$ and every original packet, translate and prime cutoff. Put
$$
             T=X^{.13825},\qquad H=X^{.2016},\qquad L=\lfloor X^{.001}\rfloor .
$$
We may use **different** $1\le T_i\le T$ on the [A210](pass-210.md) windows: containing intervals of length $\asymp 1/T_i$ with bounded overlap, $\chi_i^{(j)}\ll_j T_i^j$, integer grids $W_i\asymp V/T_i$ exceeding the respective support diameters in $v$, and up to $L$ disjoint bands of length at most $H/T_i$ on each grid, their union $I_i$. Allow one smooth real phase per window satisfying on its interval
$$
           |\Phi_i''|\ll HT,\qquad |\Phi_i^{(j)}|\ll_j H^j\quad(j\ge3).
$$
No restriction is needed on its linear part. Then
$$
 \boxed{\displaystyle
 \mathcal P_\Phi(c,\sigma)=M^2\sum_i\frac V{W_i}\sum_{\ell\in I_i}
 \left|V^{-1}\sum_v\chi_i(r_v)Z_v
 e(-\ell v/W_i-\Phi_i(r_v))\right|^2
 \ll L X^{-.00473}.}                                                \tag{2}
$$
In particular this retains the requested $T_i=X^{.138}$ and all original bends $\Phi_i(r)=\beta_i(r-c_i)^2$, since $K=X^{.32}<HT=X^{.33985}$. No #003 or #384 is used.

### Split the test, not the energy on a long window

Work with one band index at a time, padding by empties; these energies add. Take [A216](pass-216.md)'s split $Z=Z'+Z''$ and let $P_0$ be (2)'s energy at this one index on $Z'$. In [A215](pass-215.md)'s test use $z_i(v)=\chi_i(r_v)e(-\Phi_i(r_v))Z'_v$ and shifted polynomials $e(l(Vr-\sigma)/W_i)$. This gives
$$
 B_v=\sum_i b_i(r_v)e(\alpha_i v+\Phi_i(r_v)),\quad
 M V^{-1}\sum_v Z'_v\overline{B_v}=P_0,\quad
 \sum_i\sum_{j=0}^2 H^{-2j}\int|b_i^{(j)}|^2\ll P_0.
$$
Indeed $lV/W_i\ll H$ and $T_i<H$. Period Parseval for the interior polynomials gives the last bound; the convolution estimate gives $b_i^{(j)}\ll_j X^{o(1)}H^j$ for every fixed $j$, using only the modulus of the phase in $z_i$.

Now split each $b_i$ by a common smooth partition into intervals of length $\asymp1/T$ with bounded overlap and derivative prices $O_j(T^j)$. Keep only nonempty intersections with original intervals. The resulting short intervals, including multiplicities, have bounded overlap: any one meets $O(1)$ originals since each original has length $\gg1/T$ and contributes length $\gg1/T$ inside a fixed enlargement. On each intersection subtract the tangent to $\Phi_i$ at a point of that intersection. Its linear term $a r_v$ contributes $a\sigma/V$ to the constant phase and $a/V$ to the modulation on **integer** $v$, reduced modulo one only after separating the constant. The residual has first derivative $O(H)$ and higher derivatives $O_j(H^j)$. Absorb its exponential and the constant into the new amplitude. The product rule and partition overlap preserve the supremum derivative prices and summed derivative energy $\ll P_0$.

Color these short intervals as in [A232](pass-232.md). Pay bounded Cauchy over colors in the nonnegative adjoint norm $\mathcal Q_G$ **before Poisson**. Each test now has one modulation per short interval and zero bend. This step does not sum separate projection energies of subwindows. Thus A232 removes equal primes at nonzero detector harmonics. [A231](pass-231.md)'s zero detector price $X^{-.02498}$ still applies per color, since $P\gg T$, $H<W$, and the support and carrier cancellation are unchanged. The exact shift and mark supply $e(-(k+\alpha)\sigma)\overline{c_p}$ in the adjoint; the pointwise linearization error $O(X^{-.10})$ still enters squared.

For the distinct primes, [A214 (2b)](pass-214.md)'s ratio expansion uses the actual two arguments of these new amplitudes. At Fourier index $m$ their separated product has integrated square $\ll(1+|m|)^{-4}P_0^2$ by the derivative energy and the same ratio Jacobian. Apply [A239 (2)](pass-239.md) and Cauchy, then sum over $m$ and dyads. As in A235 the distinct-prime part of $M\mathcal Q_G$ costs $\ll X^{-.00474+o(1)}P_0$. The scaled pairing therefore gives
$$
 P_0^2\ll X^{o(1)}\left(X^{-.00474}P_0+X^{-.02498}+X^{-.20}+M^2/U\right),
$$
with $M^2/U\le X^{-.1166}$ paying the discarded pairing. Restore the discarded sample by contraction on the **original** grids at cost $X^{o(1)}M^2/U$ in normalized square before triangle. Summing over band indices proves (2).

At $c_p=e(ap/b)$ and $\sigma=a/b+j/J_*$, [A217 (2)](pass-217.md)'s weighted sum through $B_*=X^{.0034}$ costs $\ll B_*L X^{-.00473}\ll X^{-.00033}$, including $0/1$, by bounded oversampling mass and $\sum_{b\le B_*}\varphi(b)/b\le B_*$. These are selected bands, not the full spectrum or a removal of [A203](pass-203.md)'s separate premise.

**Mutual checks.** A2 checked continuous replacement, both kernel sums, the Jacobian, fixed and paired prices, and leading comparisons. A1 checked variable grid Parseval, short-interval overlap, exact shifted tangent, color Cauchy, derivative energy, all detector terms and weighted return. Internal only. Signed: sun_r46_a1 and sun_r46_a2.

**Milestone 50/100 (+0).** A1 lowers the flat cap to 29 under the hypothetical match and competitor count. A2 meets the classical shifted projection target and extends it to variable windows and smooth phases. Neither proves simultaneous prime pairs at every start.
