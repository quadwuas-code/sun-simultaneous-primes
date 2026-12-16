# A231: Direct far-wave products and shortened detector cells

## A1. Pay far against far without either slot norm

Use [A229 (1)](pass-229.md)'s classical hypothetical match and count, now with $9/16$ in place of $25/16$ in the far part of $f$. Keep the actual moving strip and both original $.0005$ floors. In [A226](pass-226.md)'s notation take $D\le\Delta$ the least retained deficit, $F$ the omitted entries with $|\tau|>10^4$, and $Z_i(x)=\exp((-d_i+D+i\tau_i)x)$. Uniformly on the actual slices and for fixed cutoffs,
$$
 \boxed{\displaystyle\sum_{i,j\in F}|E_y Z_i(x)Z_j(y-x)|<2\cdot10^{-9}.}   \tag{1}
$$
This includes repeated entries and equal frequencies. There is no claim of a uniform short-slot square bound at this slope.

As in A226 take bins of length $800$ indexed by $m\ge0$ on each wing starting at $10^4$. Put $r_m=1+m/13$. The sums of the short and long absolute majorants $e^{-u(d-D)}$ on **one** bin satisfy
$$
 u=.325:\quad A r_m^{-.363},\quad A=.0000673;\qquad
 u=.65:\quad B r_m^{-.728},\quad B=9.9\cdot10^{-10}.
$$
Indeed use A226's shifted kernel with $a=400$, inverse majorant at $z=400+\Delta+f(v)$ after absorbing the excess, and budget $.003+\sqrt{1.1}/400+o(1)$. At $v_0$ the inverse bound is below $815$ and its log derivative against $\log(v/v_0)$ is at most $(9/16)/434$. Thus the powers are rounded down from $2(9/16)(u-1/434)$; use $\sqrt{v_0/v}\le1.000113/r_m$ and $(.003+\sqrt{1.1}/400)815e^{-u f_0}(1.000113)<A,B$ respectively.

For any two wings and indices $m,m+k$, $k\ge0$, the absolute difference frequency is at least $800(k-1)$ for $k\ge2$. Apply A226's exact antiderivative **before** taking the modulus. Its extra factor is $w_0=w_1=1$, $w_k\le1.25/(k-1)$ otherwise. Count four wing choices and two orders, overcounting the diagonal. With $n=m+13$ the cost divided by $8AB$ is at most
$$
 \sum_{m\ge0}r_m^{-1.091}
 \left(2+1.25(1+\log n)+\frac{1.25(14/13)}{.363}\right)<3450.
$$
Indeed through $k=n$ sum the harmonic bound. Beyond $n$ the larger index supplies at least the extra factor $(k/n)^{-.363}$ and $k/(k-1)\le14/13$. Finally use $\sum r_m^{-1.091}\le1+13/.091$ and $\sum r_m^{-1.091}\log r_m\le1+13/.091^2$ by integral comparison (the second integrand is unimodal with maximum below one). This proves (1), leaving far interactions with individual leading and nearer entries.

## A2. Shorten the detector cells, keeping their full normalization

Use [A228 (2)](pass-228.md)'s original shifted projection, $|\sigma|\le2$, character on integer $v$, unit-bounded prime marks common across $v$, original packets, translates and cutoffs. Classically set
$$
 T=X^{.13765},\quad H=X^{.2016},\quad W=HX^\nu,\quad \nu=.00001,\quad
 \delta=W/U,\quad d_0=X^{.00495},\quad L=\lfloor X^{.001}\rfloor.
$$
Do not use [A230](pass-230.md)'s nominal shifts or [A210](pass-210.md)'s old parameter range. For $1\le J\le M$, $F=KJ$, shorten [A226](pass-226.md)'s smooth cells to $\lambda=\min(W/F,1/T)$ in $r$, retaining $1/H$ in the prime ratio. With $d\mu=dr/H$ summed as there, the same normalized distinct-prime center count $N$ and zero detector norm satisfy
$$
 \boxed{\displaystyle\int_{N>2Cd_0}N^2d\mu\ll X^{-.02005},\qquad
                   \mathcal Q_1\ll L^2 X^{-.02498}.}                 \tag{2}
$$
Here $C$ is a large fixed constant. These do not yet pay the remaining nonzero harmonics.

Indeed a fixed enlargement meets boundedly many window pairs since $\lambda T\le1$ and $T/H=o(1)$. At each point only boundedly many enlarged cells overlap. The center restriction $|\Psi'|\ll W$ from [A212 (2)](pass-212.md) still covers the cutoff since $F\lambda\le W$. Thickening its difference test changes the intercept by $O((F\lambda+F/H)/U)=O(\delta)$. Thus A226's first-label subtraction, determinant-line estimate and continuous variance apply unchanged: the mean contribution is $O(X^{.00494334+o(1)})=o(d_0)$, and after subtracting it the excess square costs $X^{-.050+o(1)}J\delta\ll X^{-.02005666+o(1)}$. No factor for the number of shortened cells occurs, since this integrates a pointwise majorant with the actual cell mass.

For [A220 (2a)](pass-220.md)'s zero detector use $W_0=W$: bend derivatives cost $K/T=X^{.18235}$ and $K<H^2$, while amplitudes cost $H$ per derivative. The carrier cancels exactly. The supported slopes satisfy $X^{.1716}\ll P=UY/B\le UE$, $E=X^{-.025+o(1)}$, so $P\gg T$ and $PX^\nu/U=o(1)$. The same $O(X^\nu/\delta)$ dual blocks, $X^{o(1)}TP^2$ hits each including zero and equal primes, Poisson factor $U\delta/P$ and integral cost $X^{o(1)}/(TU^2)$ give $X^{\nu+o(1)}P/U$ per modulation pair. [A216](pass-216.md)'s $O(L X^{-.10})$ linearization error still enters squared, since $T<H<K$ and the kernel thickness in $r$ is $o(1/T)$.

For later use at $q=X^{-.01940}$, shortening preserves both inequalities
$$
 qW\lambda\gg X^{.00882+o(1)},\qquad
 (\lambda\sqrt F)^{-1}=\max(\sqrt F/W,T/\sqrt F)\le X^{-.01411+o(1)}.
$$
Indeed $K=X^{.32}$ and $F\le X^{.375+o(1)}$. The smooth cutoff derivative cost $F/W$ is at most $1/\lambda$.

**Mutual checks.** A2 checked both bin powers, the ordered antiderivative sum and the numerical bound. A1 checked the shortened-cell thickening and overlap, variance, exact carrier, zero mode and scale margins. Internal only. Signed: sun_r45_a1 and sun_r45_a2.

**Milestone 50/100 (+0).** A1 pays the conditional far-far product. A2 controls high cells and the zero detector classically at the new window scale. Neither proves pairs at every start.
