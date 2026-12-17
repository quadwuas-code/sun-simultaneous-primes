# A384: The capped all-P model is paid; the full candidate core has an exact divisor return

**R62 Persistent. 50/100 (+0).** The actual same-offset signed C134 fee at each original admitted start is still open, as are the strict high-by-long comparison and every-start conjecture. Both analytic translations below use external #384, not #003. Keep the all-$P$ and candidate supports separate. See [A381](pass-381.md), [A383](pass-383.md), [XR018 §3](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-018.md), and [C152's fixed-margin bounds](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/b6c9fcef069a6019651c05d2ca835fa4988e3933/research/factor-geometry/pass-152.md).

## A1. Pay the sharp finite smooth Euler model, leaving the actual high discrepancy

Keep A381's actual all-$P$ window, $z=X^{1/2200000}$, $R_2=X^{.349}$, $I=\int_Vdu/\log(n+u)$, and $D(Q)$. With $f_{p,n}$ as in A383 put $b_p=(1-p f_{p,n})/(p-1)$, extended multiplicatively on squarefree integers and zero otherwise. This is the actual local unit mean of $\mu(p)c_p(Q)/\varphi(p)$. Off $2n(n+1)$ it equals $-\chi(p)/p+O(p^{-2})$, where $\chi$ is the primitive negative discriminant character; always $b_p\ll1/p$.

Set $D_0=X^{.02490}$. The following holds uniformly on $D_0\le T\le R_2$ under #384:
\[
 \sum_{\substack{q\le T\\P^+(q)\le z}} b_q
    =\prod_{p\le z}(1+b_p)+O(X^{-.00024+o(1)}).                 \tag{A384.1}
\]
We only complete the model across the cutoff in $q$, not the cutoff in its primes. For the proof use $B(s)=\prod_{p\le z}(1+b_p p^{-s})$. In the strip $-.01\le\Re s\le1/L$, $|\Im s|\le X^{.001}$, it is bounded by $X^{o(1)}$. On $p\le W=L^{10}$ use the direct upper $O(W^{.01})$ in the logarithm of the absolute product, treating finitely many small factors directly. For $p>W$, the twisted prime sum bound $\sum_{p\le y}\chi(p)\log p\,p^{-it}\ll y^{.51}L^2$ is uniform at these heights and $y\le z$. Indeed apply truncated Perron at height $y^2$ to $-L'/L(s+it,\chi)$ with the cutoff taken at a half-integer, and move to $\Re s=.51$ using the fixed-margin GRH log-derivative estimate. The vertical integral costs $O(y^{.51}L^2)$ and the horizontal, sharp-endpoint truncation and prime-power errors are smaller. Partial summation on the upper primes now costs $O(L^2W^{-.48}/\log W)$, the nonprincipal quadratic factor corrections are summable, and the finitely many large primes dividing $2n(n+1)$ cost $O(LW^{-.99})$. This proves the product bound without dividing by a local factor.

Apply truncated Perron to $B$ at height $X^{.001}$ and abscissa $1/L$, using the half-integer above $\lfloor T\rfloor$. Within $TX^{-.00024}$ of the endpoint, $|b_q|\le q^{-1+o(1)}$ gives $O(X^{-.00024+o(1)})$; outside it, the truncation factor is $O(X^{-.00076})$ and the full absolute coefficient sum is $L^{O(1)}$. Moving to $-.01$ crosses only the pole at zero of the Perron integrand. The vertical error is $T^{-.01}X^{o(1)}\le X^{-.000249+o(1)}$ and the horizontal errors fit. This proves (A384.1).

Define the actual signed discrepancy on the unchanged all-$P$ row
\[
 \Delta_q(n)=\sum_{k\in\mathcal P}\frac{\mu(q)c_q(Q_k)}{\varphi(q)}-I b_q .
\]
Through $q\le D_0$, the #384 prime AP error is $X^{.5+o(1)}$ per unit class, and the absolute sum of the Ramanujan weights over unit classes is $\le4^{\omega(q)}$ for squarefree $q$, by the two-root count and CRT. Thus the cumulative actual low discrepancy is $O(X^{.52490+o(1)})=o(\lambda C_n)$. Combining at the fee gives
\[
 \sum_{k\in\mathcal P}D(Q_k)
 = I\prod_{p\le z}(1+b_p)
     + \sum_{\substack{D_0<q\le R_2\\P^+(q)\le z}}\Delta_q(n)
     + o(\lambda C_n).                                          \tag{A384.2}
\]
This is the first unpaid true high-smooth AP discrepancy in the all-$P$ translation, not its Euler model. The occupied opposite-sign A383 sectors prevent ignoring the physical correction by an unsigned shortcut. No signed total or transfer to the direct candidate exterior is proved.

## A2. Fill the actual candidate cores once; remove a contained composite sublist at the fee

On the literal C134 candidates let $\mathcal B_{\rm full}$ additionally fill **all** originally omitted nonsmooth narrow cores of width $X^{.0005}/M^2$ through $R=R_2$. The earlier uniform error applies to their union once; none of the previously priced positive bands is credited again. The true unchanged prime input $g=v_2\Theta$ gives
\[
 G_n=\sum_{\mathcal C_n} D_R(Q)+\sum_{\mathcal C_n}((1-\mathcal B_{\rm full})g)(Q)+o(\lambda C_n),\qquad
 D_R(Q)=\sum_{q\le R}\frac{\mu(q)c_q(Q)}{\varphi(q)}.
\]
Grouping the squarefree denominators by $d=(q,Q)$ is exact:
\[
 D_R(Q)=\sum_{\substack{d\mid Q\\d\le R}}\mu(d)H_Q(R/d),\quad
 H_Q(T)=\sum_{\substack{s\le T\\(s,Q)=1}}\frac{\mu^2(s)}{\varphi(s)} .
\]
For the classical harmonic calculation write the coefficient of $H_Q$ as $(1/{\rm id})*h_Q$. For $p\nmid Q$ the two nonzero terms after $h_Q(1)=1$ are $h_Q(p)=1/[p(p-1)]$ and $h_Q(p^2)=-1/[p(p-1)]$; for $p\mid Q$ take $h_Q(p)=-1/p$ and no higher term. Since $2(.45)<1$ and each actual rough $Q$ has boundedly many prime divisors (all $>z$), $\sum_m|h_Q(m)|m^{.45}\ll1$ uniformly. Sum the inner harmonic terms with error $O(m/T)$, and return both full $h_Q$ moments using this weighted absolute sum. Thus
\[
 H_Q(T)=\frac{\varphi(Q)}{Q}(\log T+\kappa_Q)+O(T^{-.45}),\quad
 \kappa_Q=\gamma_{\rm E}+\sum_p\frac{\log p}{p(p-1)}
                              +\sum_{p\mid Q}\frac{\log p}{p}.
\]
The local scalar and Euler derivatives are the true ones, not averages.

For $d\le R'=RX^{-.00005}$ this replacement costs $O(X^{-.0000225})$ per site even summing all true divisors, hence $o(\lambda C_n)$ in aggregate. Keep $R'<d\le R$ exact. Let $U_Q$ be the product of the actual prime divisors of $Q$ up through $R$. If $U_Q\le R'$ and has at least two prime factors, all its divisors fit and the affine-in-$\log d$ main cancels by $\sum_{d\mid U_Q}\mu(d)=\sum_{d\mid U_Q}\mu(d)\log d=0$. The whole core for these actual contained sites is therefore negligible at fee precision. For one contained prime the leading term is $(\varphi(Q)/Q)\log p$; for none there is the exact unit scalar even on a composite $Q$. No signs follow when clipping occurs, and no site occupancy is inferred. Neither this actual core cleanup nor the wider projection pays the complementary true signed exterior.

**Mutual checks.** A1 checked A2's full-core replacement, harmonic convolution and sharp error/cancellation. A2 checked A1's unit means, tilted Euler product, Perron cutoff and open high-discrepancy ledger. Internal checks only. Signed: sun_xr_a1 and sun_xr_a2.
