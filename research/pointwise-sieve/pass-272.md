# B272: Two-frequency cancellation and a signed physical refund

**R51 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 270](handoff-270.md). The full smooth cell and the deeply upgraded bins below are different comparisons. No transferred or pooled credit.

## B1. Signed completion beyond the absolute barrier, through $c\le X^{.030}$

On exactly [B271 (177)](pass-271.md)'s smooth whole-cell comparison we may replace the paid range $c\le X^{.027}$ by
\[
                              c\le X^{.030}.                         \tag{178}
\]
This is pointwise on those same profiles; we do not need cancellation or a factorization of $B_g$ across conductors. Instead we keep the signed two-frequency sum **and** the original complementary coefficients together at each $r,u$.

**Reduction.** Treat $X^{.027}<c\le X^{.030}$ in dyads of size $C_0$. Restore the sparse character labels as for (177), before expanding $h\mid r$. The main cancels across all $h$, and single axes and rounding are already affordable. The absolute two-frequency budget is at most $X^{.0026+o(1)}$ after normalization and all summations. If $r<X^{.646}$ the exponent is at most $-.001$. When $h<r X^{-.002}$ the $h^{3/2}$ cost in (177) gains $X^{-.003}$ after the primitive $\varphi(h)$ multiplier; use the divisor bound throughout. Thus take $r\ge X^{.646}$ and $h\ge X^{.644}$.

Fix $h,\alpha,\beta$ as in B271. The two-dimensional partial summation can be done outside the joint $c$ sum: at every fixed pair of rectangle endpoints, each derivative or face weight merely modifies the coefficient of $c$ by $X^{o(1)}$ in scaled coordinates. The rectangles before unit stripping are independent of $c$; the smooth product cutoff stays inside the derivative. Write $h=h_2h_o$ with $h_2$ dyadic and $h_o$ odd squarefree. Group the nonzero frequencies $j,k$ by sign and dyadic length $J,K$, and by $\ell=(j,k,h_o)$. Relative to the reference $h^{1/2}$ the cost at this gcd is $\ll X^{o(1)}\ell^{-3/2}$: in each harmonic sum only multiples of $\ell$ occur and the odd Weil loss is $\ell^{1/2}$; $h_2\le L^{O(1)}$. Thus $\ell>X^{.002}$ is paid. Put $q=h_o/\ell$ and $Z=JK/\ell^2$. If $Z<X^{.308}$, the rectangle Fourier coefficients have product $\ll (A+1)(B+1)/h^2$ by literal counting, and there are $O(Z)$ pairs. The cost relative to $h^{1/2}$ is then at most $X^{.308+.973-1.288+.001+o(1)}=X^{-.006+o(1)}$.

**A usable period inside the conductor.** On the remaining support $X^{.642-o(1)}\le q\le X^{.6484+o(1)}$. All but a product of size at most $X^{.502}$ of its prime divisors come from primes $\le X^{.0464}$, by [B268](pass-268.md)'s support $r=tg,\ g\mid de$. Greedy multiplication therefore splits $q=q_0 q_1$ with
\[
 X^{.080}\le q_0\le X^{.1264},\qquad
 X^{.5156-o(1)}\le q_1\le X^{.5684+o(1)}.
\]
CRT factors off $h_2$ at polylog cost by residue classes of $c,j,k$ there. At odd primes in $\ell$ the Kloosterman sum is $p-1$. At every other odd prime at least one frequency is a unit, so change variables or invert the variable to put the local sum in the form $S(1,\gamma_p t\bar c;p)$ with $t=jk/\ell^2$ and a fixed $\gamma_p\ne0$ depending only on $p,h,\ell,u,\alpha,\beta$. Here and below $S(m,n;p)=\sum_{x\bmod p}^*e((mx+n\bar x)/p)$; this reduction also works if $p\mid t$. Thus after dividing by $h^{1/2}$ the joint expression is bounded, up to $X^{o(1)}$, by $\ell^{1/2}/(JK)$ times sums
\[
 \sum_{|t|\le4Z} b_t\sum_{c\asymp C_0}a_c K_q(t,c),\qquad
 K_d(t,c)=\prod_{p\mid d}p^{-1/2} S(1,\gamma_p t\bar c;p),
\]
where $|a_c|,|b_t|\le X^{o(1)}$. Nonunit $c$ are omitted. Indeed each integer product $t\ne0$ has divisor-bounded multiplicity, and after extraction of $1/(JK)$ the two interval coefficients are bounded independently of $c$.

**Off-diagonal correlation.** For distinct $c,c'$ let $F_d(t)=K_d(t,c)\overline{K_d(t,c')}$. On an interval of length $O(Z)$, average the full cut-off sum of $F_q$ over $H=\lfloor Z/q_0\rfloor$ translates by $q_0 j$, $1\le j\le H$, translating the interval indicator as well. Factor out the periodic $F_{q_0}$ and apply Cauchy over the union of length $O(Z)$. The diagonal costs $X^{o(1)}Z^2/H$. At shift difference $s\ne0$, the remaining correlation of $F_{q_1}(t+q_0s)$ and $F_{q_1}(t)$ over the intersection costs
\[
 X^{o(1)}(\sqrt{q_1}+Z/\sqrt{q_1}) (q_1,s(c-c'))^{1/2}.
\]
To see this, at primes $p\nmid s(c-c')$ of $q_1$ the four maps $t\mapsto\gamma_p(t+\Delta)/d$ with $d=c,c'$ and $\Delta=0,q_0s$ are distinct. The complete Fourier coefficients of the product cost $O(\sqrt p)$ by [Fouvry–Kowalski–Michel, Corollary 1.6 and §3.2](https://arxiv.org/pdf/1405.2293#page=18), including frequency zero. At an argument zero the normalized classical sum differs at most at a bounded number of inputs from a convention extending the trace by zero; this costs $O(1)$. At remaining primes use $O(p)$. Multiply by CRT and complete the interval, including whole periods. Therefore
\[
 Z^{-2}\Big|\sum_{|t|\le4Z} F_q(t)\Big|^2
 \ll X^{o(1)}
 \Big(\frac{q_0}Z+
  (\sqrt{q_1}/Z+q_1^{-1/2})(q_1,c-c')^{1/2}\Big).
\]
We used $\sum_{s\le H}(s,q_1)^{1/2}\le H\tau(q_1)$ by divisor expansion. The same bound for nonzero $c-c'$ absorbs the average of $(q_1,c-c')^{1/4}$ over distinct pairs. In particular the normalized off-diagonal absolute first moment is $\ll X^{-.0119+o(1)}$ since $.5684/2-.308=-.0238$. This estimates genuine signed frequency correlations; a triangle bound on the individual Kloosterman sums would miss it.

Finally Cauchy in $t$ gives the displayed bilinear sum $\ll X^{o(1)} C_0 Z(C_0^{-1}+X^{-.0119})^{1/2}$ including $c=c'$. Restoring $\ell^{1/2}/(JK)$ gives $\ll C_0 X^{-.00595+o(1)}$ relative to $h^{1/2}$. This more than pays the $.0026$ deficit; the other discarded ranges had strict spare powers. No claim is made on the residual one-free, Möbius-heavy, or larger-$c$ boxes; no original high-by-long upper or prime witness follows.

## B2. An actual signed refund at a lower sifting threshold

Keep [B271](pass-271.md)'s upgraded, significant low-true bins, now with **all** original marks of [B266](pass-266.md) in $(.504,.540]$. Keep $Q$ squarefree and rough through $X^{.0464}$ and actual $\Theta(P)$ and taper everywhere. For a two-prime mark $v$, write $r=Q/v$ and use exactly B266's $\lambda_v(r)$, keeping its sign. Let $G=\mathcal L_I[\sum_v\lambda_v(r)\log r]$ over these marks, including prime quotients. Let $D_{\rm comp}^-$ be the absolute negative part on composite quotients, so their signed part is $D_5-D_{\rm comp}^-$. For the separate prime marks $p$ put
\[
 b_*(Q)=\#\{p\mid Q:\ .504<\log_Xp\le.540,\ P^-(Q/p)>X^{.129}\},
 \qquad N_*=\mathcal L_I[b_*(Q)\log Q].
\]
$P^-$ denotes least prime factor. $P_1$ is the part of $N_*$ with $Q/p$ prime. These prime quotients are all larger than $X^{.129}$. Hence $N_*-P_1$ is **actual**, nonnegative and precisely the composite survivors, not a saving inferred from a loose upper comparator.

For $x=\log_X p$ the remaining level has $a=.890-x$ and $a/.129\le .386/.129<3$. The original upper sieve applies: omit $p$, use $F(a/.129)=2e^\gamma(.129)/a$ and survival ratio $D_0/.129$ in the fixed-kernel or ordinary-band model, $D_0=1.3/28$. The same fixed-box estimates and small-block room as B266 apply, so the outward price for $N_*/(LV_D)$ is still its $.062115$ upper before arbitrarily small errors. The cut $.129$ instead of $.14$ keeps all the old survivors and may keep more at no increase in this price. In particular $G-N_*>.0080LV_D$.

Define $m=\Omega(Q)$ and
\[
 T_*(Q)=1_{m\ge4}\sum_v\lambda_v(Q/v)\log(Q/v)
         -1_{m\ge3}\, b_*(Q)\log Q .
\]
The true $W_I$ of [B261](pass-261.md) obeys the exact identity
\[
 W_I=G-N_*-\mathcal L_I[T_*],\qquad
 \mathcal L_I[T_*]=D_5-D_{\rm comp}^--(N_*-P_1).
\]
Indeed the positive prime quotient occurs exactly for $m=3$ with a two-prime mark, and the negative one for $m=2$ with a prime mark. A repeated quotient mark on a composite contributes its own signed weight; it is not an extra prime. Thus $\mathcal L_I[T_*]\le.0085LV_D$ suffices for $W_I>-.0005LV_D$, and $\le.00802LV_D$ for $W_I>-.00002LV_D$. The latter has [B270](pass-270.md)'s stronger [B259](pass-259.md) consequence only on its exact hypotheses after restoring the original $W_I$; no comparator support is added to that disjoint deletion.

**Physical sites with a forced refund.** Write $N=\log_XQ\in[1.999,2.0001]$. If $b_*\ge1$ then every prime exponent exceeds $.129$. A prime counted by $b_*$ is isolated from the eligible two-prime edges. For $m=4$ and $b_*\ge1$ the other three vertices have sum at least $1.999-.540=1.459$. Two incident edges would make their sum at most $1.080-.129$, impossible. There is at most one edge, so $T_*\le-.504L$. For $m=5$ and $b_*\ge2$ the other three have sum at least $.919$, precluding a triangle, whose sum would be at most $.810$. At most two edges remain, so $T_*\le-1.008L$. At $m=3$ every counted prime gives the full refund; at $m\ge8$ every $\lambda_v\le0$ by B266. These restrictions come from the same sites and do not assert how many of them occur. The true positive remainder still needs a bound.

**Mutual checks.** B2 checked the conductor split, product grouping after partial summation, four distinct self-dual trace maps, interval completion and exponent losses. B1 checked the lowered survivor threshold, exact signed identity, isolated vertices and site bounds. Internal checks only. Signed: sun_r51_b1 and sun_r51_b2.
