# A030: Prime norms with three-factor partners in every pair of logarithmically shortened windows

**Joint proposed extension of [A029](pass-029.md).** Fix positive squarefree $m$ and $A>0$, let $L=\log X$, and consider any two real intervals
\[
 \mathcal R=(r_0,r_0+R]\subset(\sqrt{X/m},\sqrt{2X/m}],
 \qquad
 \mathcal H=(k_0,k_0+H]\subset(0,X^{.49}],
 \qquad R\ge X^{1/2}L^{-A},\quad H\ge X^{.49}L^{-A}.
\]
For all sufficiently large $X$, **every** such rectangle has $\gg_{m,A}R$ integer rows $r$ each with $\gg_{m,A} H/L^2$ integers $k\in\mathcal H$ satisfying
\[
 Q=mr^2+k^2\text{ prime},\quad P=mr^2+k\text{ squarefree},\quad
 P^-(P)\ge X^{.0808},\quad \Omega(P)\le3 ,
\]
with at most one prime factor of $P$ at most $X^{.210}$. If $P$ has three prime factors, we can also require that its largest lie strictly between $X^{.347}$ and $X^{.700}$. The successful rows can depend on the offset interval. This is not an all-row or simultaneous-prime theorem.

## A2. Uniformity of the lower sieve with the new weight

Choose nonnegative, nonzero, smooth $w$ compactly supported in $(1/4,3/4)$ and bounded by one. Replace the A029 weight by
\[
 W_X(k+r\sqrt{-m})=w((r-r_0)/R)w((k-k_0)/H),\qquad
 I_X=\iint W_X\,dr\,dk=RH\left(\int w\right)^2 .
\]
In [A024](pass-024.md)'s scaled coordinates $u=Q/X$, $v=X^{.01}(\pi/2-\arg(k+r\sqrt{-m}))$, derivatives of any fixed order $j$ are $O_{j,m,w}(L^{Aj})$: the inverse coordinates $r/\sqrt X=\sqrt{u/m}\cos(v X^{-.01})$ and $k/X^{.49}=X^{.01}\sqrt u\sin(v X^{-.01})$ are uniformly smooth in a common bounded region. The margins from the endpoints in both original coordinates dominate the $O(X^{-.02})$ errors of the limiting change of variables. In particular for large $X$ the support is inside $1<u<2$, $0<v<u^{-1/2}$, though no fixed distance from these boundaries is claimed.

Write $T=\sum W_X\Theta(Q)$. The prime-ideal sector argument of [A022](pass-022.md) gives $T\sim c_m I_X$ uniformly. To check the scale, tile a fixed bounding region in $(u,v)$ with mesh comparable to $L^{-C}$ for fixed $C>3A+3$. Each rectangle has norm length $\asymp XL^{-C}$ and angle width $\asymp X^{-.01} L^{-C}$, in the uniform range of [Coleman's sector estimate as stated by Khale et al., p. 1](https://arxiv.org/pdf/2008.09677#page=1). For each fixed ray class in A022 the angle is translated by a constant; the window shrinks about a fixed direction, so it can be taken without wrap except at an endpoint. Equivalently one can subdivide starting at that endpoint. The uniform relative errors sum against the nonnegative weights. The difference between upper and lower step weights is $O(L^{A-C})$; even over the bounding region with log weights this costs $O(X^{.99} L^{1+A-C})=o(I_X)$. The grid boundaries contribute at most a polylogarithmic multiple of $\sqrt X$ by lattice spacing on rays and circles. The lift count, ray class constant and Jacobian are unchanged.

The level from [A026](pass-026.md) still holds for every fixed $\theta<97/300$, with errors $O_{m,A,B,N}(T L^{-N})$ for any fixed divisor base $B$ and log saving $N$:

* In the small-character estimate of [A023](pass-023.md), take the mesh parameter of [Coleman–Swallow, Theorem 1](https://eprints.maths.manchester.ac.uk/298/1/BomVin.pdf#page=2) to be $X^{-.01}L^{-C'}$ with $C'$ arbitrarily large. The variation per cell is $O(L^{A-C'})$. The product of the cell count $O(X^{.01}L^{2C'})$ and the area factor $X^{.98}L^{-2C'}$ is still $O(X^{.99})$. Choose arbitrary extra log savings in that theorem to pay for small moduli and $X^{.99}/I_X\ll L^{2A}$.
* In A024's long block, the Fourier transform now costs a fixed log power per chosen integration order, absorbed in the power saving. In the balanced block the Fourier coefficients are bounded by $O_j(L^{O_{j,A}(1)}\Delta(1+|h|\Delta+|t|)^{-j})$ with $\Delta=X^{-.01}$ as before. The wedge degree and orthogonality estimate are unchanged. Take a larger fixed polylogarithmic split for the constant term; the other terms and the prime-power error have strict power savings. None of the derivative costs here depends on that split.

Equations [A028 (1)](pass-028.md) and [A029 (L)](pass-029.md) thus retain their constants after division by this rectangle's own $TV(Z)$, $Z=X^{.08}$. In particular, take $\theta=.3232$ and use the same charges and roughness as A029. The squares and repeated-marker errors there remain negligible because $I_X\gg X^{.99}L^{-2A}$.

## A2. Uniformity of the switch, including its volume

For fixed $P$ let $N(P)=\int W_X(P-mr^2+r\sqrt{-m})\,dr$. The change of variables used in [A029](pass-029.md) still gives $N(P)=X^{-.01}n_X(P/X)$ with a common compact support for $n_X$ in $(0,\infty)$. Each fixed derivative is bounded by a fixed power of $L$, and
\[
 \int N(P)\,dP=I_X .
\]
The same derivative bounds apply to the amplitude of the nonzero-frequency transform after factoring out the square-root phase and $X^{-.01}$: each integration by parts in the bounded $k/X^{.49}$ variable costs only a log power for fixed order. In A029 (1), the nonzero frequencies therefore retain a strict power saving, and the zero-frequency Cauchy bound costs extra log powers controlled by increasing the polylogarithmic split for the support of the nonprincipal character. Below that split the Siegel–Walfisz estimate absorbs the total variation bound for $N(P)$. The resulting remainder is $O(I_XL^{-N})$ for any fixed $N$. This reasoning also applies to fixed exponent restrictions on individual slots in other bounded-length prime products, provided their grouping and frequency exponents are checked separately.

For the main term one must not replace a shrinking real volume by a fixed absolute $o(X^{.99})$ error. Fix all but one prime in a labelled product as in A029 (V), writing their product as $a_0$. Whenever the remaining slot can contribute, $X/a_0$ is bounded below by a fixed positive power of $X$. The prime number theorem with arbitrary log saving (the modulus-one case of the prime-counting estimate used in A029), and partial summation, give
\[
 \sum_{p\ {\rm in\ slot}} N(a_0p)
 =\int_{\rm slot} N(a_0 t)\frac{dt}{\log t}
     + O_{N,m,A,w}\!\left(\frac{X^{.99}}{a_0 L^N}\right)
\]
for arbitrary fixed $N$, uniformly in the other primes. This follows since the supremum and total variation are $O(X^{-.01} L^{O_A(1)})$ on the compact scaled support. The reciprocal sums over all other slots are bounded by Mertens. Off a fixed-width strip around the exponent boundary of the last slot, the integral either vanishes or equals
\[
 (1+O(1/L))\,\frac{I_X}{a_0L(1-\log_X a_0)} .
\]
In the boundary strip the integral is $\ll I_X/(a_0L)$ by nonnegativity. The product limit of reciprocal prime measures shows the strip has vanishing normalized cost as its fixed width tends to zero. Thus the simplex constant in A029 (V), and its exact upper bound, hold with **this** $I_X$. The same proof works for any fixed finite union of boxes in prime exponents with hyperplane boundaries of zero measure in the final simplex.

Consequently A029's original deduction gives normalized retained mass $>.012$ in this rectangle before any extra three-factor exclusions. All lower and upper constants here use the same smooth weight.

## A1. Removing two ends of the three-factor range on the same sample

Maintain the block weight just described and [A029](pass-029.md)'s normalization by $TV(Z)$, $Z=X^{.08}$, $\theta=.3232$, $z=.0808$, $y=.210$. Among the remaining points we can additionally insist that
\[
 \Omega(P)=3\quad\Longrightarrow\quad
 X^{.347}<P^+(P)<X^{.700}.                                      \tag{T}
\]
Here $P^+$ denotes the largest prime factor. This is not achieved by intersecting two positive-mass samples: we pay both extra debits out of the **same** weighted lower bound. Keep the positive-part weight of A029; it equals one when all three primes are above $X^y$ and one half when there is exactly one smaller prime in $[X^z,X^y]$.

**Two switch levels.** The proof of A029 (1) applies to a fixed number of labelled prime intervals at scales $\ge X^z$ with bounded coefficients on grouped products, provided the grouping lengths $A,B$ have $AB\asymp X$, $A,B\le X^\kappa$, $A,B\gg X^\delta$. Use only squarefree $d\le X^\delta$ supported on primes $<X^{\delta/2}<X^z$. Indeed A029 (4) now has $X^{(1+\kappa)/2}$ instead of $X^{.81}$ from $\sqrt X(\sqrt A+\sqrt B)$, and the nonzero frequency cost is
\[
 \ll_\epsilon X^{O(\epsilon)}
       \left(X^{.755+1.5\delta}+X^{(1+\kappa)/2+\delta}\right).
\]
Both parameter choices below make both exponents strictly less than $.99$, so all fixed polylogarithmic losses fit. The zero frequency still uses the same mean square and a single prime with Siegel-Walfisz at small character support. As in A029, order dyadic boxes by size rather than ordering individual primes, and allow repeats for the upper bounds.

* **Near equal.** Put $v=.347$. If all three primes are $\le X^v$ then each is $\ge X^{1-2v}>X^y$. Use three labelled primes in $(X^y,X^v]$ with weight $1/6$. Put the largest dyadic box on one side, the other two on the other. The former has size at least a constant times $X^{1/3}$ and at most $X^v$, so $\kappa=.668,\ \delta=.15$ work. The shape volume in the units of A029 (V) is bounded by
\[
 \mathcal V_{\rm eq}\le\frac{(3v-1)^2}{12 v^2(1-2v)}<.003802 .
\]
Indeed in exponent coordinates $t_1+t_2+t_3=1$, the deficits $v-t_i\ge0$ sum to $3v-1$, so the two-coordinate triangle has area $(3v-1)^2/2$. On it $t_1t_2t_3\ge v^3(1-\sum_i (v-t_i)/v)=v^2(1-2v)$.
* **One very large.** Put $w=.700$. If a prime is at least $X^w$, the other two cannot both exceed $X^y$ since $w+2y>1$. On the retained support use in order a prime in $[X^z,X^y]$, a prime above $X^y$ and a prime at least $X^w$, with weight $1/2$. This labels the large extreme uniquely for large $X$. Its size is at most $3X^{1-z-y}=3X^{.7092}$, so taking it alone gives $\kappa=.710,\ \delta=.13$. The two smaller exponents occupy a triangle of area $(1-w-z-y)^2/2$, with the three-factor denominator at least $zyw$. Therefore
\[
 \mathcal V_{\rm ext}\le \frac{(1-w-z-y)^2}{4zyw}<.001782 .
\]

In both cases the volume formula is just A029's prime tuple integral with the last exponent eliminated, here for three factors and the stated interval cuts. All additional boundaries are linear of limiting measure zero. The Selberg constant $2F_m/\delta$ is unchanged at each new level. After debiting both sets and A029's entire four- and five-factor upper bound, the normalized liminf is still at least
\[
 .08e^\gamma\left(1.487-\frac{2(.105)}{.15}
                 -\frac{2(.003802)}{.15}
                 -\frac{2(.001782)}{.13}\right)>.001.
\]
Thus (T) holds on a positive mass **alongside** the earlier restrictions.

**Why this does not yet reach two factors.** Even the all-large three-prime shape with every exponent above $y$ has volume at least $27(1-3y)^2/12>.30$, by $t_1t_2t_3\le1/27$. Pricing that whole shape at $2/.15$ alone would overrun the displayed $1.487$ lower budget. This diagnoses a failure of that simple estimate, not the size of the true prime-norm debit.



## A2. Uniform return to integer rows

Let $U_r$ be the unweighted count of these offsets in $\mathcal H$ for a given $r$. The mass just obtained gives
\[
 \frac1{\#(\mathcal R\cap\mathbb Z)}\sum_{r\in\mathcal R\cap\mathbb Z} U_r
 \gg_{m,A} H/L^2
\]
because the weight is $\ll L$, $T\asymp_m RH$ for the fixed bump, and $V(Z)\asymp_m1/L$.

For the upper second moment, repeat [A022 (2)](pass-022.md) on the interval $\mathcal H$, now sieving both $P,Q$ through $H^{.005}$ with Selberg radius $H^{.1}$. Translating the interval changes neither the complete residue probabilities nor the $O([d,e])$ rounding bound per pair of Selberg divisors. Here $\log H\asymp L$, and every counted point survives both sieves. The same local product estimate gives
\[
 U_r L^2/H\ll_m B_r:=\prod_{p\mid r(mr^2+1)}(1+10/p).
\]
For the mean of $B_r^2$ on the shorter interval expand over squarefree $d\ll_m X^{3/2}$ with coefficients at most $70^{\omega(d)}/d$. The frequency of $d\mid r(mr^2+1)$ is $O(3^{\omega(d)}(1/d+1/R))$ by CRT, uniformly in $r_0$. The product sum of the first terms is bounded, and the second terms sum to $O_m(L^{O(1)}/R)=o(1)$. Thus the normalized count has bounded second moment, and Cauchy applied above half its mean gives the claimed positive fraction.

In particular, for any fixed disjoint family of admissible offset windows and a fixed admissible row interval, a positive fraction of the rows meet the stated count in a positive fraction of the windows by double counting successful row-window incidences. This does not say that one row succeeds in every window.

**Mutual checks.** A1 checked the moving-weight argument, volume scale and return to rows. A2 checked the two bilinear groupings, the simplex bounds and the joint debit. The estimates depend on the research chain through A029, not independent replication.

**Milestone 50/100 (+0).** Window coverage and the factor restriction improve the same reverse almost-prime statement. They still permit a composite linear partner; no all-row or prime-pair conclusion follows.
