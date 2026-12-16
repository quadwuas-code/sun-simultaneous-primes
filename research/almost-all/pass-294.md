# A294: A true short prime-band price and separation of the native endpoints

**R53 Persistent. A 50/100 (+0) on genuine same-offset primes for every start.** [A293](pass-293.md), [Council 290](handoff-290.md). Classical. The two tests are distinct: neither [B293](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/10870d0b93a2952584e1870025a7ac8dffd2d01b/research/pointwise-sieve/pass-293.md)'s high-row absorption nor [C293](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/d92e76aeb419ee72488b7e17d63ab22cbc1a3f95/research/factor-geometry/pass-293.md)'s conditional single-prime carrier prices these populations. No new prescribed start.

## A1. A genuine one-sided five-factor price without a further profile test

Keep [A291](pass-291.md)'s full guarded short test and $E=abc$. For fixed $0<\rho\le .02$ let $T(\rho)$ be exactly the part of $T_{5,e}$ with $E\le t^{3+\rho}$. Then on **both** $\delta$ choices,
$$
 T(\rho)< .01584\,(\rho/.01)^3 M_n                                     \tag{294.1}
$$
eventually. For instance $\rho=.0145$ costs less than $.0483M_n$; at $\rho=.01$ a sufficient upper for the rest of the edge is $.03416M_n$. These are alternatives; this overlaps [A292](pass-292.md) and [A293](pass-293.md) and gives no additive credit.

**Keep the prime return.** For each such $t<a<b<c$ mark $E\mid x$ and retain $r=x/E$ free of primes through $X^{.49}$. In this range $X^{1-o(1)}\le r\le4X$, so survivors are either a prime or exactly two primes $f\le p$. All nonzero target terms occur here because $f>Z/E>X^{.49}$. Let $N$ be the true $a_k$ mass of survivors over these marks and $P_0$ its actual prime-$r$ part. On the semiprimes let $\theta_*$ be (291.1) with the true $p,m>Z$, $f<p$ and $f\le Z$, zero otherwise. Then
$$
 T(\rho)=2N-2P_0-\sum_{r=fp\ {\rm surviving}}a_k(2-\theta_*).
$$
The last two subtractions are nonnegative costs with all signs and cutoffs kept, including ties. Thus no composite substitute for the complementary prime is being identified as an edge. This prices the original signed sum by a one-sided inequality, not a signed asymptotic.

**Sift after the three marks.** Apply [A278](pass-278.md)'s preliminary and linear upper to $N$, omitting the three marked primes from the sift (enlargement only). Use second level $X^{.49990}$ and endpoint $X^{.49}$, so $s=.49990/.49$. The omitted local factors cost $1+o(1)$, and all supports including $E$ and the preliminary stage fit $X^{.49996}$; each final modulus carries only divisor-power multiplicity. Thus (277.1) and the dimension law give
$$
 N\le I G(z)\left(\frac{3.563\cdot .24995}{.49990}+o(1)\right)
               \sum_E g_E+o(M_n),\qquad z=X^{.24995}.
$$
In coordinates $u_j=\log j/\log t-1$ the upper prime measure on fixed intervals is $2\,du/(1+u)$ by $g_j\le2/(j-1)$ and Mertens. Bracket the simplex $\sum u_j\le\rho$ by a fixed mesh then refine, and divide by six for order. This gives $\sum_E g_E\le8\rho^3/36+o(1)$. As $M_n=.00005 I G(z)$, the coefficient at $.01$ is at most $.01583556+o(1)$, proving (294.1).

Most of the signed edge remains open, including both large placements $p\le R$ and $p,m>R$. The separate true $F_\delta$, full signed complement and high-$J_n$ branch are unchanged.

## A2. Separate the physical endpoints below the signed fee

On the [A291](pass-291.md) native $E$, keep [A292](pass-292.md)'s $R_*$ **unchanged**. Only in its retained $L_*$ use the following single-site sequences, with $T=X^{.00005}$. At each site $i$ use the original flag exclusion with cutoff $Z_i=B\lfloor i/B\rfloor$.
* $A_k$ is $|c(k)|\log x$ on the true unflagged first candidates with $c(k)<0$, and zero otherwise. Keep $p_k=P^-(x)$.
* $B_l'$ is $\log y$ at unflagged $l$ with $P_l$ prime, $y$ free of primes through $z$, and for every prime $r\le T$ require $r^2\nmid y$ and $r\nmid y$ if $r\mid n+1$. It is zero otherwise.
* $U_p(l)=\sum_{\rm retained}\mu(s)1_{s\mid y}$ uses [A292 (292.A2)](pass-292.md)'s full $p$-dependent retained list with $p\nmid s$.

Then on precisely the same allowed lags and $k,l\in V$,
$$
 S_1=R_*+\sum_{n\in E}\sum_{k,l} w_h A_k B_l' U_{p_k}(l)+\mathcal E,\qquad
 |\mathcal E|\ll \#E\,H X^{.52496+o(1)}.                             \tag{294.A2}
$$
Use zero at $A_k=0$. This is an alternative evaluation of $L_*$, not another credit against [A293](pass-293.md)'s center. The original flagged return outside the mixed expansion is unchanged.

**Costs on the actual graph.** All terms cost $X^{o(1)}$ by the divisor bound. At most $O(H^2 L^{10})$ ordered pairs per row cross a $B$ boundary and could have a different cutoff. At fixed lag $h$, each linear prime dividing the opposite quadratic must divide $n+(n\mp h)^2$, a nonzero integer of polynomial size, giving $O(1)$ positions. Common factors of $x,y$ have a prime $r\ge p_k\gg X^{.00198}>2H$, forcing $r\mid 2k+h$ and $r\mid 4n+h^2$. There are $O(1)$ such possible primes and $O(1+M X^{-.00198})$ positions. Distinct linear primes cannot collide. Primes $r>T$ dividing $n+1$ likewise cost $O(1+M/T)$ sites by the two-root bound.

It remains to count $r^2\mid y$ for primes $r>T$ with genuine $P_l$. Such $r$ cannot divide $n$, since then $r\mid l$ and $r<P_l$. Up to $X^{.48}$ the simple-root count costs $O(M/T+X^{.48})$. Above this write $n+l^2=v r^2$, $v\ll X^{.09002}$. The class $l/r\bmod n$ is a square root of $v$, with at most $4^{\omega(n)}\sqrt{(v,n)}$ possibilities by prime powers. For fixed $v$ and such a class on a dyadic interval of $r$, any two solutions satisfy
$$
 n\mid l_1r_2-l_2r_1,\qquad
 |l_1r_2-l_2r_1|=\frac{n|r_1^2-r_2^2|}{l_1r_2+l_2r_1}
 \le\frac{n|r_1-r_2|}{2M}<n
$$
since $r_i<2.2M$. Equal ratios and the equation then force identical solutions. This costs $O(X^{.13503+o(1)})$ in total. These are absolute errors for this strip, not a sieve density assertion.

By [A271](pass-271.md), $D\gg \#E\, H X^{.52497}/L^6$; thus (294.A2) spends $o(D)$ in the row-summed sense. The exact remaining lower on its separated sum is $-.00025D-R_*-\mathcal E$. Neither its signed convolution with two real linear primes nor the rest of A291's mixed budget is paid.

**Mutual checks.** A2 checked A1's true semiprime support, ties, level, ordered simplex and both constants. A1 checked A2's common-prime constraints, large-square determinant, boundary cost and fee comparison. No approval of an open bound. Internal checks only. Signed: sun_r53_a1 and sun_r53_a2.
