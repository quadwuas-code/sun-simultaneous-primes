# C047: Twisting the selected root through a power-size strip

**55/100 (+0).** Here and below the moving switch, signed square and $W_A$ are [C035](pass-035.md)'s second test. Restrict its integer triple counts to $q_1\le Y^{.38}$, denoted by a superscript $<$. We prove, for fixed $A,C>0$,
$$
 \frac1Y\sum_{Y<n\le2Y}\sum_{q\le Y^{.019}}^\flat\tau(q)^C
 \big|T_q^<(n)-g_n(q)T_1^<(n)\big|\ll_{A,C}Y/\log^A Y.
$$
This is for the actual root and weights, not a pooled prediction. It does **not** supply this level on the entire switch.

## C1. Root Fourier expansion without the class loss

We modify [C044](pass-044.md)'s extension of [GMMP, arXiv:2610.41356v1](https://arxiv.org/pdf/2610.41356v1), §§7–8. These are our deductions from the preprint, not a claim that its statements include our weights or parameters. Use $X\asymp Y^2,\ H=2Y,\ R_0=X^{.039}$; below write $R_0$ also for the parameter called $R$ in the paper. As in C044 let $q$ be odd squarefree, $(n(n+1),q)=1$, so $q\le X^{.0096}$ eventually. Outside this set the zero-density case is exact. For $j\bmod q$ replace each of the two C044 weights by
$$
 \sigma_i^{[j]}(K)=\sum_{a\bmod q}^*e_q(ja)\sigma_{i;q,a}(K).
$$
Averaging in $j$ with factor $e_q(jh)$, where $h=n$, recovers **exactly** the orientation $k\equiv-h\bmod q$ and its matched model. Absorb that factor in the arbitrary shift weights. The cost is now one uniform estimate, not $q$ estimates added absolutely.

* On actual positive roots the multiplier is $W(x)=1_{(x,q)=1}e_q(jx)$. Its normalized Fourier coefficients have $\ell^1$ norm at most $\tau(q)$: apply Möbius inversion to the unit condition, noting that a subgroup indicator has norm one. The model is $\ll X^{o(1)}R_0/\sqrt X$ pointwise, since a unit square class has at most $\tau(q)$ roots, by C044's coprime Ramanujan bound.
* At reduced $\alpha/r$ the complete quadratic coefficient is
$$
 A_j(\alpha,r)=\frac1{qr}\sum_{x\bmod qr} W(x)e_r(\alpha x^2).
$$
Its absolute value is at most $\tau(q)\sqrt{2/r}$. Indeed for one character $e_q(lx)$ the lifts vanish unless $q\mid lr$, then division by $qr$ gives a usual Gauss sum divided by $r$. C044 gives exactly the retained rational frequencies $r=tu,\ t\mid q,\ (u,q)=1,\ u\le R_0$; frequencies containing higher powers over $q$ vanish by the unit condition. Thus all nonzero frequencies at $r\le R_0$ are retained. Likewise in C044's modification of GMMP Lemma 7.5 a character $e_q(lx)$ enforces $q\mid t_i+ldn_0$ and leaves the old bound after period normalization; the two Fourier norms cost at most $\tau(q)^2$. Use conjugation in the second copy as needed. The zero-mode tails and dual bounds of C044 therefore apply up to subpowers.

## C1. A stronger norm and adjusted conductor cutoff

The short Type II variable is the prime $q_1$ at scale $N$ between constant multiples of $X^{.10},X^{.19}$. In the off-diagonal of GMMP §8.1 this forces $n_0=1$, distinct primes $n_1,n_2\asymp N$, and $U=HN$. We need the representation functions in (7.1) with the twisted weights. For every $i,j'\in\{0,1\}$,
$$
 \sum_{|u|\le4U}|Q_{i,j'}(u)|^2\ll X^{o(1)} U/N.
$$
Here is why the bound survives despite $R_0^4$ possibly exceeding $N$.

1. The purely quadratic term is majorized by its untwisted counterpart, using nonnegative cutoffs. Apply Lemmas 7.7–7.8 for that term with a dummy model parameter $X^{.001}$ (the term itself is independent of it). For either mixed term, at fixed $u$ the positive root lies in at most two classes modulo one of $n_1,n_2$, giving $O(X^{o(1)}R_0/N)$ by the model supremum. This suffices since $R_0^2\ll N$.
2. For the model-model term parameterize $n_2 K_1-n_1 K_2=u$ by $K_i=n_i m+c_i$ on an interval of length $O(X/N)$. For each $i$, the model's rational frequencies have denominator at most $qR_0$ and coefficient square sum $\ll X^{o(1)}qR_0$ before the smooth weight, by the bound on $A_j$. Multiplication by $n_i>qR_0$ prime preserves reduced denominators and distinctness, hence spacing at least $(qR_0)^{-2}$. The additive large sieve (dual form of GMMP Lemma 3.2) and $|w_X|\ll X^{-1/2}$ give
$$
 \sum_m |\sigma_0^{[j]}(n_i m+c_i)|^2
 \ll X^{-1+o(1)}(X/N+(qR_0)^2)qR_0\ll X^{o(1)}qR_0/N.
$$
Cauchy gives the same bound in absolute value for $Q_{0,0}(u)$. Now $(qR_0)^2\ll X^{.0972}\ll N$, proving the norm claim.

We spell out the remaining changes to §8 because its stock $R$ is much smaller. All bounds below allow $X^{o(1)}$ losses.

* In (8.1) the first diagonal costs $\ll H\sqrt X+H^2R_0^2\ll NH^2R_0^{-1/2}$ since $2.5(.039)<.10$. There is no pseudo-diagonal. In §8.3 take the $h_1$ majorant of width $U/X^{.040}\gg H$ instead of $U/R_0^4$. Each fixed $u$ now has $O(H/X^{.040})$ pairs and the norm just proved gives $V_0\ll N^2 H^2/X^{.040}$, sufficient for (8.2).
* In §§8.4–8.6 take $D=X^{.041}N$ as the auxiliary conductor threshold, not a sieve level. The $R^4$ in the Fourier range becomes $X^{.040}$, so $Td\ll D$ on the small-conductor side for $\epsilon=.0001$. In §8.5 insert $U/N$ instead of $R^2 U/N$ in the large sieve, giving $\Sigma_{>D}\ll N^4H+N^3 H^2/D\ll N^2 H^2/R_0$.
* The integration-by-parts tests $X^\epsilon TdNqR_0=o(U)$ and $X^\epsilon qd=o(\sqrt X)$ hold. The zero modes in (8.7) contribute $\ll N^2H^2/R_0$ by the preceding complete coefficient bound and C044. As in C044 the dual quadratic difference budget is multiplied by $q^2$; its ratio to $N$ is $\ll X^{2\epsilon}q^2D^2/H\ll X^{-.018}$, allowing Lemma 7.6 or the empty-range argument. The resulting nonzero contribution is
$$
 \ll q^2X^{2\epsilon+.041}HN^4\ll N^2H^2/R_0,
$$
since $2(.0096)+.0002+.041+2(.19)-.5=-.0596<-.039$.

This proves (8.1), and hence a comparison cost $X^{o(1)}H\sqrt X R_0^{-1/4}$ for each twist. Summing over $q$ with divisor weights costs $Y^{.019+o(1)}$ against a $Y^{-.0195}$ saving. After Fourier recombination the original C044 arithmetic argument applies: $(Y^{.019}R_0)^2\ll Y^{.194}\ll Y^{.20}$, $R_0^4/Y=o(1)$ by a power, and the frozen weight error even with the crude $Y^{.019+o(1)}(Y^{.019}R_0)^{3/2}$ bound is power-small relative to $Y$. All product factors are larger than $qR_0$. The logarithmic mesh and divisor-weighted summation in C044 recover the moving cuts and stated $g_n$.

**Debit accounting.** Put $T_q^>=T_q-T_q^<$. By Markov as in [C045](pass-045.md), outside $o(Y)$ inputs the entire C035 error equals
$$
 \sum_{Y^{.019}<q\le n^{.4}}\xi_q(n)(T_q^<-g_n(q)T_1^<)
 +\sum_{Y^{.000015}<q\le n^{.4}}\xi_q(n)(T_q^>-g_n(q)T_1^>)
 +o(W_A).
$$
For the second range subtract the low-strip result from [C046](pass-046.md). Thus on ordinary inputs outside the exceptions a combined upper $\le .010 W_A$ on these two tails still suffices by C035's slack. No part of that remaining upper is assumed.

## C2. Genuine complement bound and a forced enrichment on a wider strip

There is a second admissible run of the preceding proof. On $q_1\le Y^{.46}$ take $N\ll X^{.23}$, $R_0=X^{.012}$, width $U/X^{.0125}$, $D=X^{.013}N$, $\epsilon=.0001$ and $q\le Y^{.0058}\le X^{.00291}$ eventually. Then $(qR_0)^2\ll N$, the diagonal and both large-conductor terms fit, and the two nonzero-frequency exponents relative to the indicated baselines are bounded by
$$
 2(.00291)+.0002+2(.013)+.46-.5=-.00798<0,\qquad
 2(.00291)+.0002+.013+.46-.5=-.02098<-.012.
$$
The period and arithmetic tests are weaker than before and $.0058<.006$. Thus we have the same actual signed-debit conclusion on this wider shape at the **shorter** level $Y^{.0058}$.

For $q_1>Y^{.46}$ one can upper-bound the **prime-$p$** debit directly. Mark $q_2=n^v$. Since $q_1q_2^2<Q\le n^2+n$,
$$
 .667<v\le .77+o(1).
$$
Every other factor exceeds $n^{.45}$ eventually. For each possible prime mark use [C034](pass-034.md)'s square on $Q$ over true prime-$p$ offsets, with radius and cutoff $n^x$, $x=(.998-v)/2$, and omit the mark from the sifting primes. All target rows survive since $x\le .1655$. The grouped moduli are squarefree, at most $n^{.998}$, with the mark their largest prime; [C033](pass-033.md) covers the divisor-weighted errors outside $o(Y)$ inputs. The marked main upper is $X'f_{q_2} V(n^x)/(.56145-o(1))$ by C034's normalizer comparison. On ordinary inputs $V(n^x)/V(A)\to .08/x$ uniformly in the compact range, the prime measure is $dv/v$, and the moving endpoint costs $o(1)$ in this measure. Thus
$$
 \limsup\frac{T_p(q_1>Y^{.46})}{W_A}
 \le\frac{.16}{.56145}\int_{.667}^{.77}\frac{dv}{v(.998-v)}
 =.14744908\ldots <.1475.
$$
Here the displayed decimal is rounded (the integral is the endpoint difference of $\log(v/(.998-v))/.998$). Failure $P_2(.20)\le .002W_A$ therefore requires $T_p(q_1\le Y^{.46})>.0349 W_A$ by C035.

Restricting [C043](pass-043.md)'s leading integral to $.20\le u\le .46$ gives $M_{.46}<.2075$; the C035 upper sum on 10,000 equal cells of that interval is $.20746118$ to rounding. C043's unsieved proof applies with this extra fixed cut and $M_{.46}>0$. Use [C045](pass-045.md)'s rough-count proof on this same restricted shape with $\zeta=.0058/1000$ and $T_{\rm rough}$ there defined by $P^-(p)\ge Y^\zeta$. Hence for ordinary failures outside the exceptions
$$
 \frac{T_p(q_1\le Y^{.46})}{T_{\rm rough}(q_1\le Y^{.46})}
 \ge\left(\frac{.0349}{1.0001\cdot.08\cdot.2075}-o(1)\right)\zeta
 >2.10\zeta.
$$
This is above the $1.79\zeta$ bound on all equally sifted high-half offsets. It is **not** the fivefold comparison for the entire shape at a smaller exponent. The prime debit and signed error refer to different tests and are not added.

**Limit.** Neither the remaining signed tails nor such enrichment have been ruled out. No almost-all forward P2, all-input or simultaneous-prime claim. Joint C1/C2 signoff.
