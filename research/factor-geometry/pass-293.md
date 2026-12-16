# C293: A physical short-divisor return and the two matched gap masks

**R53 Persistent. 55/100 (+0) for true same-offset primes at every start.** [Council 290](handoff-290.md), [C292](pass-292.md). Assume external #384 (primitive Dirichlet GRH including conductor one), not #003. Retain [C281](pass-281.md)'s actual unresolved A011-deficient predicate, $2X$ only by the true short test. No such named row is certified.

## C1. The projected exterior is a genuine long Möbius sum plus a retained correction

On exactly [C291](pass-291.md)'s unfiltered $(q,k)$ carrier write $y=Q/q$, $I_q=\int_V h_q((n+t^2)/q)\,dt/\log(n+t)$ and $A=\sum_{d\in\mathcal D}\prod_{p\mid d}\lambda_p$ as in (422). Let $\Gamma^{(q)}=\prod_{p\ne q}(1+\lambda_p)$ in increasing prime order and put
\[
 \Delta_n=\sum_{q\in\mathcal I}a_q I_q(\Gamma^{(q)}-A).
\]
For **every** $X^{.001}\le U\le X^{.0139}$, uniformly on the same row,
\[
 E_n=\Delta_n+\sum_{q,k}h_q(y)
                 \sum_{\substack{d\mid y\\ d>U}}\mu(d)\log(y/d)
               +O(X^{.52491}).                                           \tag{425}
\]
The error is $o(X^{-.00002}C_n)$ by [C274](pass-274.md). Although $\Delta_n=o(B_n^{\rm sh})$, its available estimate does **not** discard it at that fee precision.

**Marked divisor law.** For a contributing $q$ we have $q\nmid 2n(n+1)$ and two simple unit roots. For squarefree $d$, the unit density for $qd\mid Q$ is $a_q a_d^{(q)}$ where $a^{(q)}$ is multiplicative and $a^{(q)}_p=a_p$ except $a^{(q)}_q=1/q$. Indeed $q^2$ has one lift per root, not two independent root choices. All other local tests retain their genuine unit roots, including those at divisors of $n+1$. For $d\le U$, apply the #384 true linear-prime prefix modulo $qd$ with $h_q(y)\log(y/d)/\log P$, of bounded sup and variation. Each modulus has at most $2^{1+\omega(d)}$ relevant classes; summing errors costs $X^{.5+.011+.0139+o(1)}$.

**Signed short sum.** Put
\[
 D_q(s)=\prod_p(1-a^{(q)}_p p^{-s})
       =\frac{H_q(s)}{\zeta(1+s)L(1+s,\chi)}
\]
with the primitive $\chi$ of [C292](pass-292.md). For fixed $\eta>0$ and $\Re s\ge-1/2+\eta$ the good local factors of $H_q$ are $1+O_\eta(p^{-1-2\eta})$ by $a_p=(1+\chi(p))/(p-1)$. Those at $p\mid2qn(n+1)$ cost $\exp(O_\eta(\sqrt L))$ together as in C292. Thus $D_q,D_q'$ cost $X^{o(1)}$ on that strip at polynomial heights by [C152](pass-152.md) and Cauchy with smaller $\eta$. At zero, $D_q(0)=0$ and $D_q'(0)=\Gamma^{(q)}$ because the $q$ factor in $\zeta(1+s)D_q(s)$ is one and all others at zero are $(1-a_p)/(1-1/p)$. Convergence follows from the #384 prime tail as in C292. In particular $\Gamma^{(q)}-A\ll X^{-\delta/2+o(1)}$ by that tail from $z$, the exceptional primes above $z$ costing $O(L/z)$, the omitted $q$ costing $O(1/q)$ and C292's truncation bound.

Apply C292's half-integer Perron argument to $D_q(s)\log y+D_q'(s)$, now starting at $1/L$ with absolute coefficient sum there $\ll L^{O(1)}$ by $a_p\ll1/p$ and the Euler majorant. The resulting short expression
\[
 \sum_{d\le U}^{\rm sf}\mu(d)a_d^{(q)}\log(y/d)
       =\Gamma^{(q)}+O(U^{-1/2}X^{o(1)})
\]
is uniform in the integration variable. Since $\sum_q a_q\ll1$ this error costs at most $X^{.52451+o(1)}$ after returning to the row.

Finally $\Lambda(y)=\sum_{d\mid y}\mu(d)\log(y/d)$. For the difference from $\Theta(y)$, squares $y=p^2$ have $p>M^{2/3}$ and $p^2\mid Q$; [C081](pass-081.md)'s determinant count applies directly since $(k,n)=1$ on the marked list, with no roughness needed in that count. Cubes and higher powers give $\ll X^{.362}$ occurrences even counting all $q$ and using at most one positive $k$ for each $(q,y)$. Thus subtracting the actual $K_n$ via (422) proves (425).

The remaining signs belong to divisors of the **quadratic cofactor** on the actual marked row. They are neither [A290](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9332e2f0b8324d625cf3558c489efa612d5b0c8a/research/almost-all/pass-290.md)'s guarded short or two-edge terms, [B290](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/b06fbfbbf10cba5e3ae11953d87a468b65710f77/research/pointwise-sieve/pass-290.md)'s high least-prime return, nor [XR020 (7)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-020.md)'s expansion on the linear side. The signed upper $.250B_n^{\rm sh}$ for $E_n$ is still open.

## C2. Pay both sharp short-gap events, including their intersection

Write $\mathfrak F(B,D)$ for [C291](pass-291.md)'s raw ordered four-product expression with $B(U-R)D(V-T)$ in place of the left mask. Put $H_*=X^{.50974}$, $B(d)=1_{|d|\le H_*}$. Under #384,
\[
 \mathfrak F(1,1)
  =\mathfrak F(1-B,1-B)+O(X^{.03475+o(1)}).                            \tag{426}
\]
The two single-event prices follow from [C292 (424)](pass-292.md) and the side exchange (with $p,q$ interchanged and complex conjugation). Here is a separate proof for the intersection, not a positivity claim.

**Twisted short intervals.** In (424) one may insert $V^{i\alpha}T^{i\beta}$ for any two real shifts of polynomial size. Indeed the two contracted vectors now use $D_{q,c}(t+\alpha),D_{q,c}(t-\beta)$, respectively. The sampling derivative still acts only on $u^{-it}$. Their separate traces are $\ll X^{o(1)}$ by [C279](pass-279.md)'s unit Parseval and the nonprincipal three-prime bounds, even if a shifted height vanishes. Use the same operator bound between these two vectors and Cauchy over $c$. By partial summation the first gap may carry any weight of bounded sup and variation supported on a bounded number of intervals of length $O(h)$, with cost $(M/X)(h+S^2)X^{o(1)}$. One may exchange the sides.

**Smooth the opposite gap at scale $h$.** For $X^{.20}\le h\le H_*/2$ use $B_h(d)=\phi((|d|-H_*)/h)$, where $\phi$ is smooth nonincreasing, one through $-1$ and zero from $1$. On the actual products put
\[
 r=(X/H_*)\log(V/T),\qquad v=\log(T/X),\qquad
 (V-T)/H_*=e^v\frac{e^{rH_*/X}-1}{H_*/X}.
\]
In $(r,v)$ coordinates $B_h(V-T)$ has a smooth compact extension on a fixed rectangle with derivatives of order $j$ bounded by $O_j((H_*/h)^j)$: cut off $v$ on a fixed enlargement of the true range, then $r$ is bounded on the support and the absolute value is harmless at zero. Its Fourier integral has absolute cost $\ll A=H_*/h$: use Cauchy with $(1+|\xi|^2/A^2)^{-1}$ of $L^2$ norm $O(A)$, then Plancherel with derivatives through order two. Frequencies beyond $X^2$ are negligible to arbitrary power by higher derivatives. Each remaining mode separates as the allowed $V,T$ twists times a constant of modulus one. Thus a first gap weight on intervals of length $O(h)$ against $B_h$ or $B_{h/2}$ costs
\[
 \ll (M/X)(h+S^2)(H_*/h)X^{o(1)}\ll X^{.03475+o(1)}.
\]

**No unpaid boundary strip.** Begin with two $B_{H_*/2}$, paid by that argument. Telescope the product down by halving $h$ to $h_0\in[X^{.20},2X^{.20})$. At each step one difference is supported on the two $O(h)$ boundary intervals while the opposite weight is one of the two smooth cutoffs; sum over $O(\log X)$ steps. Expand $B=B_{h_0}+(B-B_{h_0})$ on both sides. The two single differences cost the same. In the double difference both gaps are nonzero, so the sum of absolute products $|C_p C_q|$ over $p\ne q$ costs $X^{o(1)}$ by C291. Choose $U$ in $O(X)$ ways, $R,T$ each within the respective boundary strips once $U,V$ are fixed, and $V$ within $X^{.5304}$ of $U$ by rapid kernel decay. This costs $\ll X^{-2}X X^{.5304}h_0^2 X^{o(1)}=X^{-.0696+o(1)}$. This proves (426).

The remaining signed upper at $.03477$ now concerns **both** gaps above $H_*$ with the original centered factors. The common matrix and the separate [C285 (412)](pass-285.md) named $.04990$ criterion are still open. [B292](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/a933fde3d27e3e8522f1614f11e3f3aa8744ddb1/research/pointwise-sieve/pass-292.md)'s two-free translated Gram, [A291](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/0a269c9f308fae99df60990af33ac141e61ae367/research/almost-all/pass-291.md)'s flagged edges and [XR022 §3](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-022.md)'s Vaughan dyads do not give the required ordered prime-product correlation.

**Mutual checks.** C2 checked the repeated mark, derivative sign, cutoff errors, correction and prime-power return. C1 checked the shifted trace, Mellin norm, two-sided telescope and final double difference. Neither result transfers the missing signed estimate. Signed: sun_r53_c1 and sun_r53_c2.
