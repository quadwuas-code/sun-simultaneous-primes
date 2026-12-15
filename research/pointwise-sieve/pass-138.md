# B138: Pay the balanced bill and complete the short internal divisor lists

**R26. Team B 45/100 (+0).** The high-half target now has arbitrary inverse-log exceptions, as an internal deduction using preprint inputs. The new short projection is not a full Gaussian theorem.

## B1. Pay the actual balanced bill, hence improve the four-cell exceptional rate

For **each** fixed $0<\eta<10^{-4}$ retain the exact $X<n\le2X$ bill of [handoff 135](handoff-135.md), $S_*(n)$ through $\sqrt L$, $L=\log X$. With an absolute constant, outside $O(X^{.98})$ starts we obtain simultaneously in all four odd $P\bmod8$ cells
$$
 \boxed{\displaystyle
 \sum_{\substack{n/2<k\le n,\ P\equiv c\bmod8\\
                 Q=ab,\ a,b\ {\rm prime},\ a,b\ge X^{1-9\eta}}}
                 \Theta(P)\ \ll\ (\eta+1/L) X S_*(n)/L .}              \tag{A}
$$
Count sites once. Thus **one sufficiently small fixed $\eta>0$** puts the starts satisfying (H), in any cell, inside this power exception. In particular it meets every requested inverse-log rate, with the original $.0004$ threshold. The *other* errors in the handoff need not enjoy the power rate.

### Fixed-factor comparison with a power exceptional set

Apply [B137 (A)](pass-137.md). We show $S_z(n)\asymp S_*(n)$ off the stated exceptions, $z=X^{.000001}$. Between $\sqrt L$ and $L^2$ absolute comparison costs a constant by Mertens, since $g_p=O(1/p)$. For $L^2<p\le z$ use dyadic intervals $(Y,2Y]$, clipping the last. Center $g_p$ by its complete mean $1/(p-1)^2$ from [B135](pass-135.md), writing $u_p$ for the result. For $t=\lfloor .1L/\log(2Y)\rfloor$ we have
$$
 \mathbb E_{X<n\le2X}\left|\sum_{p}u_p(n)\right|^{2t}
       \ll (C t/Y)^t + C^{2t}(2Y)^{2t}/X
$$
with $p$ in that block and absolute $C$. Indeed in each expanded monomial replace the shell mean by the complete mean, paying the product of the suprema times $O((2Y)^{2t}/X)$; those suprema sum over the block to $O(1)$ before taking powers. The complete calculation is of independent centered variables by CRT. To see the first bound, symmetrize with independent copies by Jensen, give each difference an independent sign, and expand: even multiplicities only, bounded by $(2t-1)!!$ pairings times the $t$-th power of the sum of squared ranges, which is $O(1/Y)$ before taking powers.

Markov at $(\log Y)^{-2}$ gives exception fraction $O(X^{-.03})$ per block: $Ct(\log Y)^4/Y\le Y^{-.4}$ eventually since $t\le L\le\sqrt Y$, and $t\log Y\ge .09 L$. The incomplete-period term remains $\le X^{-.7}$ since $\log\log Y/\log(2Y)=o(1)$ uniformly. Union over $O(L)$ blocks. Their thresholds sum to $O(1/\log L)$ and the nonzero means and log expansion errors cost $O(1/L^2)$. This proves the comparison and (A). Absolute Mertens in the first part gives bounded factors, not $1+o(1)$ there.

### What changes for the actual prime pairs

By handoff 135, a deficient cell with $\mathcal L_c[F_0]/\mathcal L_c[R_0]\le .0065$ would require (H) up to $O_C(X/L^C)$ starts for **every fixed** $C>0$. Consequently, as an internal deduction using the preprint inputs of [B134](pass-134.md) and [B135](pass-135.md),
$$
 \#\left\{X<n\le2X:\min_{c=1,3,5,7}
     \frac{\mathcal L_c[F_0]}{\mathcal L_c[R_0]}\le .0065\right\}
                 \ll_C X/L^C .                                        \tag{A1}
$$
The surviving rows have $D_n=0$ and $\gg X/L^3$ genuine high-half pairs in **each** full cell as in the handoff. Unlike an $o(H)$ exceptional set depending on an interval, this one shell deletion also costs negligibly inside any population of starts of size $\gg X/L^A$ for fixed $A$. In particular in a good [A135 column](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/258bb8eee88a095c842b14198b12600b54dbb820/research/almost-all/pass-135.md) on any of its logarithmic intervals lying over the shell, $k\mapsto P-k$ is injective. Deleting these bad starts therefore costs at most $O_C(X/L^C)$ sites, simultaneously on every such column, not just on average. This is **not** an estimate of the remaining [B125 (A3)](pass-125.md) charge or an all-input guarantee.

## B2. Fill the box first and count only outside active primes

Use [B136](pass-136.md)'s $A_p,B_p$, now with $V_p$ retaining the frequencies of [B129](pass-129.md)'s **original** $G$ of orders $q$ such that
$$
       p\mid q,\qquad q_{\rm in}:=\prod_{\ell\mid M}\ell^{v_\ell(q)}
                             \ \mid M.
$$
Take **any** integer $1\le M\le R^{1/10}$. Let $P_{M,p}$ keep the start frequencies involving at most $d$ distinct primes **outside $Mp$**, leaving the other coordinates unrestricted. Then, for every fixed $C'>0$,
$$
 \boxed{\displaystyle
 \sum_{p\in\mathcal S,\ p\nmid n}
       \frac{|P_{M,p}A_p|+|P_{M,p}B_p|}{p}
                     \ll_{C'} L^{-C'}\mathcal B .}                      \tag{B}
$$
The assertion holds simultaneously in $M$ and in the full [B131](pass-131.md) scope, with the same exceptional rate. The difference with the low-start projection $P_p$ of B136 is also paid on this input mask. That difference has $\omega(q)>d$ automatically. In particular the box now permits both arbitrarily many internal primes up to its size limit and unrestricted silent external primes; it need not contain the whole order. Neither the linear input nor its cutoff has been changed.

### Remove the sloping boundary in the internal divisor list

Keep exactly the coefficient formula [B129 (B1)](pass-129.md), including the same smooth bump of width $H^2/R$. Temporarily allow every denominator
$$
                q=q_0 q_1,\qquad q_0\mid M,\quad
                    (q_1,M)=1,\quad q_1\le R
$$
subject to $p\mid q$, so $q\le R^{1.1}$. The added list $q>R$ has coefficient energy $\ll L^{O(1)}B_c^2$ by the same dual positive comparison: its classes have moduli $\le m R^{2.2}$, still a fixed power of $W$. No new physical replacement theorem at this cutoff is needed.

For a fixed frequency $\lambda$ of $F-F_p$ and a quadratic frequency $\alpha$ of exact order $q>R$, the complete $j$ average of the two phases has modulus $\le(2m/q)^{1/2}$, even after any additional linear twist. Indeed square and shift by $h'$: the surviving shifts require $q\mid2mh'$. For fixed $\lambda$ and twist, the resulting $z$ frequencies are distinct as $\alpha$ varies. For $A_p$ expand the normalized restriction $p\,1_{k=n\bmod p}$ in $p$ such twists with the accompanying $z$ phases and multiply by $1_{p\nmid n}$ afterwards. Parseval, contraction under the start projection and $\sum|\widehat F|\ll D L^{O(1)}B_t$ therefore bound the complete $L^2_z$ norm of either added response, after projection, by
$$
                \ll L^{O(1)} \mathcal B\,DT\sqrt{2m/R}.
$$
The bound also works for any sublist of the added orders. Physical completion of each square costs $X^{-\eta+o(1)}$ in normalized units as in [B133](pass-133.md). Markov at $R^{-1/8}\mathcal B$ permits the union over $M\le R^{1/10}$, $p\le T$, and all the original $W^{O(A)}$ choices by taking B129's fixed $C$ in $R=\lfloor W^C\rfloor$ sufficiently large compared with $A$. This justifies filling the divisor list at a negligible cost even **after** the projection.

### A common average instead of a uniform linear restriction

Freeze $z\bmod M$ on the filled list. The $j\bmod M$ average is retained; higher digits there are unused after linear averaging. For $p\nmid M$ perform the B136 external argument, removing the $p$-coordinate first for $A_p$ as there. For $p\mid M$ keep the conditional or unconditional average on $j\bmod M$ instead; the output filter at $p$ subtracts the average on that coordinate from the full internal projection. There are only $O(\log R)$ such marked primes.

For precision let $a_*$ be the full power part over the active external primes of $2m$ (after removing $p$ when required), $r$ the regular active external part, and $\beta$ a silent external frequency as in B136. Freeze $z,j$ at $a_*$. The restricted quadratic energy bound B136 (B1) holds at **each** $x\bmod M$: sum the full internal list first, inserting $M\,1_{l=x\bmod M}$, then invert only $a_*$ and, if needed, the external first power $p$. For $p\mid M$ subtraction of the internal $p$ mean costs at most two. The squared energy sums over external $p$ of B136 hold for each common internal residue, using the same first-power average or denominator multiplicity.

One cannot simply bound the linear norm on every residue modulo $M$ by inverting its divisors. Instead, at each regular active $j\bmod r$ apply Cauchy **jointly** over $j_M=j\bmod M$ and the matching silent frequencies $\beta$. The linear squared coefficient sum averaged over $j_M$ costs only $L^{O(d)}B_t^2$: by Parseval it is bounded by the squared linear norm restricted modulo $a_*r$ alone. Indeed $z+j_M$ is uniform on the internal coordinates; when $p\mid M$ and $j_M$ is conditioned modulo $p$, $F-F_p$ is independent of the entire $p$-coordinate. The preimage bound of [B135](pass-135.md) applies to $a_*r$.

Thus the remaining factor, after Cauchy against the regular quadratic pushforward density, is bounded by
$$
         \sqrt{\tau(r)}
         \left(\mathbb E_{j_M}
                \sum_\beta \|V^{[M,a_*]}_{r,\beta}\|_2^2\right)^{1/2}.
$$
Here the norm is over the regular active output, with the internal output fixed at $x=z+2bj_M+mj_M^2\bmod M$ and other frozen data as above. In the conditional internal case use its stated law of $j_M$. Now sum these squares over the regular active sets as in B136, and over external $p$ where appropriate, **before** averaging in $j_M$. The residue $x\bmod M$ is common for all external $p$. The multiplicity of active supports remains $\le L^{O(d)}$, with no charge for the number of internal primes.

The remaining centered moment argument of B136 applies at each frozen $z\bmod M$ in the external variables. For external $p$ this gives both square sums and the single-prime bound there, so [B133](pass-133.md) and the same physical completion prove (B). For internal $p$ just the individual $4s$ bounds $L^{O(d)}\mathcal B$ suffice: Markov at $y^{1/8}\mathcal B$ and $\sum_{p\mid M,\ p>y}1/p\ll(\log R)/y$ pay their contribution. The enlarged lists still have fixed-power-of-$W$ costs. To subtract the low-start part, B136 applies to the original box mask with its order filter, since the internal restrictions in that proof involve only the few active bad powers and the mask is independent of all numerators. The unrestricted complement is not estimated here.

**Mutual checks.** B2 checked the dyadic CRT moments, uniform constants, surviving threshold, exceptional rates and column deletion. B1 checked the Gauss tail with fixed twists, simultaneous modulus union, internal marked conditioning and joint Cauchy before the external sums. Signed: sun_r26_b1 and sun_r26_b2.
