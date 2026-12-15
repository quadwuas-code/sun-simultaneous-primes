# A160: Resolve the added rational band classically and subtract genuine progression averages

## A1. Resolve the added rational band without a fixed zero-free strip

Keep [A159](pass-159.md)'s exact setup. Using classical estimates, **without either #003 or #384**, we obtain
$$
 \boxed{\displaystyle
  \sup_D \mathcal T_D(f_{\mathfrak F})\ll Y^{-.0002},
  \qquad \sum_D\mathcal T_D(f_{\mathfrak F})^4=o(\log Y).}              \tag{1}
$$
This meets the A1 test of [Council 155](handoff-155.md) for the **actual** signed $f$. We do not claim [A158 (1)](pass-158.md)'s first, one-dimensional deviation bound without its additional premise. Instead we pay the possible exceptional waves in the operator itself.

### A fixed ordinary conductor thins both the denominators and the Gaussian large sieve

Fix one primitive character in A159's list, of conductor $c$. Its lifted wave at $q=cr$ has coefficient
$$
 \gamma_q(v)=\frac1{\sqrt{\varphi(q)}}\sum_{a\bmod q}^*
        \overline{\chi(a)}\widehat f(a/q+v/Y).
$$
By A158's induced expansion at $d=(n,q)$ only $d\mid r$ can contribute. For each such $d$ use the trivial sum $O(Y/d)$ and Gauss factor $\sqrt c/\varphi(q/d)$, multiplied by $\sqrt{\varphi(q)}$. This gives $|\gamma_q(v)|\ll Y^{1+o(1)}/\sqrt r$. If $p^2\mid r$ or $p\mid(c,r)$, the numerator character factors through $q/p$ and $p^2\mid q$. Summing the $p$ lifts in the numerator forces $p\mid n$, hence $p\ge Y^{.042}$ for a nonzero term. For fixed $c$ these $r$ have total reciprocal weight
$$
 \ll (\log Y)\left(\sum_{p\ge Y^{.042}}p^{-2}
                      +\sum_{p\mid c,\ p\ge Y^{.042}}p^{-1}\right)
       \ll Y^{-.042+o(1)} .
$$
Thus the discarded squared mass normalized by $Y$, **over the whole list**, costs at most $Y^{.002+.012-.042+o(1)}$ by orthogonality. This pays its physical error by injectivity. For the remaining waves apply [A156](pass-156.md)'s boundary and both full unit cuts exactly as in [A157](pass-157.md), **once for the combined arc data**, whose squared mass cannot increase.

For $(r,c)=1$ and squarefree $r$ the inverse of the single normalized numerator vector on $P$ splits by CRT, up to phases, as a norm-one primitive additive input at $c$ times $c_r(P)/\sqrt{\varphi(r)}$. Here primitive additive means *supported in frequencies prime to the modulus*. The norm-one claim uses the **probability** norm on the input residues. Take an arbitrary fixed scalar $a_q$ on this vector in a frozen block. On the Gaussian units group the multiplicative coefficients by active rational conductor
$$
          H=u r',\qquad c=u d_1,\qquad r=r'd_2.
$$
By [A147](pass-147.md), $d_1$ is squarefree and coprime to $u$. Within this group the largest coefficient and the square norm of the coefficient vector satisfy respectively
$$
 \|b_q\|_\infty\ll Y^{o(1)} |a_q|u^{-2/7}(r')^{-1}d_1^{-1}d_2^{-3/2},
 \qquad
 \|b_q\|_2\ll Y^{o(1)} |a_q| d_1^{-1}d_2^{-3/2}.                       \tag{1a}
$$
Use A147 (1a) and [A143 (1a)](pass-143.md) on $c$, A157 (1a) and Parseval on $r$. The extra unit mask at $d_1d_2$ is a common compression on the two vertices when those divisors are fixed.

### Use both short-side moments before paying the long-side clusters

Keep the fine tiles $S\le T$ of A157; $ST=Y^{.475}$, $S\gg Y^{.1075}$. With $q\asymp Q$, fix $d_1,d_2$ and denote by $B_q$ the square norm over this conductor group of $b_q$ multiplied by the normalized short-side transform $X_\xi=S^{-1}\sum_a x_a\xi(a)$ for a unit vector $x$. By [A152](pass-152.md)'s two moment bounds on that side, (1a) and Cauchy,
$$
 B_q\ll Y^{o(1)} |a_q| d_2^{-1/2}
  \min\left\{(Q^{-1}+S^{-1})u^{5/7},
           (Q^{-1/2}Y^{.00625}+S^{-1})u^{5/14}\right\}.               \tag{1b}
$$
Indeed the second price uses $(\|b_q\|_\infty\|b_q\|_2)^{1/2}$ times $(\sum_\xi|X_\xi|^4)^{1/4}\ll Y^{o(1)}(Y^{.00625}+\sqrt H/S)$, then $H=q/(d_1d_2)$. The first uses $\|b_q\|_\infty(1+H/S)$. Unlike an unweighted sum of individual characters, neither estimate pays a separate character count.

The long side sees **distinct primitive conductors** $H$ as $q$ varies for fixed divisors, all multiples of $u$. Cauchy and [A150](pass-150.md)'s thinned version of A146 bound the operator norm divided by $ST$ by
$$
        Y^{o(1)}\left(1+\frac{Q}{\sqrt{uT}}
                           +\frac{Q^{3/2}}{\sqrt u T}\right)
                                     \left(\sum_q B_q^2\right)^{1/2}.
$$
Here we only enlarged the conductor scale to $Q$ after thinning. The sum over $d_2$ costs $Y^{o(1)}$ by Cauchy, since the displayed $d_2^{-1/2}$ has logarithmic squared sum and each $q$ occurs at most a divisor number of times. So does the sum over $d_1\mid c$.

For the power check put $s=\log_Y S$, $z=\log_Y u\le .26$. Use the second price on the constant term: its exponent is at most $\max(-.11375,-s)+5z/14\le-.0146+o(1)$. For $s\le.17$ the two other terms with that price have exponents bounded by
$$
 \max(-.11375,-s)+.0225+s/2-z/7,\quad
 \max(-.11375,-s)-.085+s-z/7,
$$
both $\le-.00625$. For $s\ge.17$ use the first price on the two terms; the exponents are at most $.0225-s/2+3z/14$ and $-.085+3z/14$, both $<-.0067$. Thus the normalized frozen operator costs $Y^{-.00625+o(1)}$ per list member, times its direct-sum scalar norm. Cauchy over at most $Y^{.002}$ members retains a saving of $Y^{.00525-o(1)}$ since their vectors are orthogonal at every denominator.

The same calculation applies to each frozen derivative vector of [A149](pass-149.md). Its tile-minimum and interpolation argument, restoring the joint physical errors, gives at most $Y^{-.0002}$ for these waves after logarithms. [A159 (1)](pass-159.md) pays the ordinary deviations by the physical Hilbert-Schmidt norm and A157 pays the principal mean. This proves (1). Together with [A153](pass-153.md) we may replace the old complement by the complement of **all** arcs $q\le Y^{.26}$ of radius $Y^{-.988}$ up to $o(\log Y)$ in the aggregate trace. Their total length is $O(Y^{-.468})$. The complementary trace is not controlled, and no all-start result follows.

## A2. Subtract genuine short progression averages on the long variable

For this section take the separate [primitive Dirichlet GRH premise #384](handoff-155.md) including modulus one. This is an internal deduction, not part of that formalization. Keep [A158 (2)](pass-158.md)'s starts, $N\ge X^{.625+\epsilon}$, $H=X^{.32-o(1)}$, offset interval $I$, modulus $m$ and unit class $c$. Take $U=X^{.005}, V=X^{.620}$ and $A(a)$ as in [A159](pass-159.md).

For each occurrence of $u=n+k=ab$ with $b>V$, let $B$ be the power of two with $B\le b<2B$. Choose **individually** a modulus $\ell\le \exp(L^{.25})$, any reduced residue $t\bmod\ell$ and any integer length
$$
       h_B=\left\lceil\exp(L^{.40})\max(1,B/N)\right\rceil
                            \le h\le B .
$$
Use the true local progression average and residual
$$
       P_{n,k,a}=\frac{\varphi(\ell)}h
                 \sum_{\substack{b<j\le b+h\\j\equiv t\bmod\ell}}\Lambda(j),
 \qquad R(n,k)=\sum_{\substack{ab=n+k\\b>V}}
                         A(a)(\Lambda(b)-P_{n,k,a}).
$$
Then for **all** such choices,
$$
 \boxed{\displaystyle
 \frac1{NH^2}\sum_{n\in\mathcal N}
 \left|\sum_{\substack{k\in I\\n+k\equiv c\bmod m}}
        (\Theta(n+k)-R(n,k))-\frac H{\varphi(m)}\right|^2
                        \ll_\epsilon\exp(-L^{.33}).}                 \tag{2}
$$
In particular one may match the actual residue of $b$ modulo $m$, since $(n+k,m)=1$. On $b\asymp X^{.620}$, the shortest average has only $\exp(L^{.40})$ sites up to rounding. The difference between the arithmetic weight at $b$ and the following average is **not** bounded by (2).

### One maximal variance on the long-factor scale

On each such dyad put
$$
 G(b)=\max_{\ell,t,h}\left|\frac{\varphi(\ell)}h
           \sum_{\substack{b<j\le b+h\\j\equiv t\bmod\ell}}\Lambda(j)-1\right|.
$$
Then $\|G\|_\infty\ll L$ trivially as $h_B\gg\ell$, and
$$
 \sum_{B\le b<2B}G(b)^2\ll
                  \frac B{h_B}\exp(O(L^{.25})).                      \tag{3}
$$

Indeed first fix $\ell,t$ and any integer length $1\le s\le 2B$. The **unnormalized** error at this length has squared sum on integer starts $x\in[B,4B]$ at most $O(\ell^2 B s L^{O(1)})$. To see this integrate over real starts, enlarging by one to include the unit cells on which the sums stay constant. Use [A148](pass-148.md)'s differenced progression formula at height $B/4$, or equivalently sum the individual character formulas against the residue phase. Each character has truncation and imprimitive prime errors $O(L^{O(1)})$. Subtract the principal main term; take Cauchy over at most $\ell$ characters.

For one primitive input, split its zeros into dyads $J\le1+|\gamma|<2J$. On an interval at scale $B$, the squared integral of $\sum_\gamma a_\gamma x^{i\gamma}$ is $\ll BL^{O(1)}\sum|a_\gamma|^2$ within the dyad: each Gram entry costs $O(B/(1+|\gamma-\gamma'|))$, so use the unit-height count. For $J\le B/s$ use the zero differences in integral form $\int_0^s(x+y)^{-1/2+i\gamma}\,dy$ and Cauchy in $y$. The squared integral costs at most $s^2J L^{O(1)}$. Above $B/s$ take the two endpoints separately with coefficients $1/(1/2+i\gamma)$, costing $B^2 L^{O(1)}/J$. Both costs fit $Bs L^{O(1)}$; dyad losses are logarithmic.

For $D\le h<2D$ with $D$ a power of two, decompose the prefix of length $h$ into dyadic subintervals of the $2D$ positions. At depth $i$ the $2^i$ candidate intervals have length $2D/2^i$, and their translated starts lie in $[B,4B]$. Summing the fixed-length squares over these choices costs $O(\ell^2 B D L^{O(1)})$. Take Cauchy over the depths, divide by $D^2$, sum over $D>h_B/2$ and finally over $\ell,t$. This proves (3).

### Pull back through divisibility without losing a maximal divisor factor

Let $\mathcal J$ be the integer hull of $\mathcal N+I$, of length $O(N)$. One has
$$
       \sum_{u\in\mathcal J}\tau(u)^7\ll NL^{O(1)}.
$$
Indeed order the prime factors with multiplicity and stop when their product first exceeds $\sqrt u$. This gives $u=d p e$ with $d,e\le\sqrt u$ and $p$ prime. Thus $\tau(u)^7\le2^7\sum_{d\mid u,\ d\le\sqrt u}\tau(d)^{14}$. Each divisor up to $\sqrt{3X}$ occurs $O(N/d)$ times; the harmonic sum is polynomial in $L$ by the Euler product since the local factor is $1+O(1/p)$.

For the replacement of $P_{n,k,a}$ by one, the left-hand normalized square of its contribution is at most
$$
 \frac1N\sum_{u\in\mathcal J}\tau(u)^3\sum_{\substack{b\mid u\\b>V}}G(b)^2
 \le \left(\frac1N\sum_{u\in\mathcal J}\tau(u)^7\right)^{1/2}
     \left(\frac1N\sum_{u\in\mathcal J}
                      \sum_{\substack{b\mid u\\b>V}}G(b)^4\right)^{1/2}.
$$
Here Cauchy in $k$ costs $H$, each $u$ occurs at most $H$ times and $|A(a)|\le\tau(u)$. On a dyad the second parenthesis before taking its root is at most
$$
 \ll L^2(1/B+1/N)\sum_{B\le b<2B}G(b)^2
      \ll \exp(-L^{.40}+O(L^{.25})).
$$
This uses only the upper $O(N/B+1)$ for the number of multiples; no uniform distribution of the divisors is assumed. Summing dyads and applying A159 with $\theta=.01,F_1=1$ and all other $F_l=0$ proves (2).

The same proof allows $h_B$ multiplied by any fixed positive constant (round up). Even this adaptive subtraction leaves a signed bilinear sum, not a guarantee of cancellation at the original integers. In particular, [A156](pass-156.md)'s pooled estimates do not move the absolute values inside their start classes.

**Mutual checks.** A2 checked the exceptional wave normalization, discarded lifts, active-conductor factors, short moments, thinned long-side sieve and exponent endpoints. A1 checked the variance ranges, progression costs, maximal prefixes, short-interval divisor bound and pullback through the physical rows. Signed: sun_r30_a1 and sun_r30_a2.

**Milestone 50/100 (+0).** One assigned test is met without a fixed strip. The other retains an explicit signed remainder. Neither closes a pointwise proof.
