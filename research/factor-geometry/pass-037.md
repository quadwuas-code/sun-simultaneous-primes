# C037: Joint frequency bins lift the switched prime-divisibility level to .38/.36 in the pool

**55/100 (+0).** Two proofs for the arithmetic mode, one replacement for the oscillatory estimate of [C036](pass-036.md). These are rigorous **pooled** levels, not a bound for any individual $n$. No simultaneous primality is asserted.

## Scope of the distribution theorem

Keep C036's $T_d,\bar g(d)$, replacing $.20,.667$ by any fixed $c>0,y>2/3$ with $c+2y<2$. Either threshold may use $Y$ or $n$ as its base. Optionally restrict $q_2$ to a fixed band in powers of $Y$. Suppose $q_2\ll Y^\beta$ with $y\le\beta\le 1-c/2$ (the right endpoint always works from $q_2\le\sqrt{Q/q_1}$). For every fixed
$$0<D<\min(1/2,(2-\beta)/3),\qquad A,C>0,$$
we have
$$
 \sum_{d\le Y^D}^{\flat}\tau(d)^C|T_d-\bar g(d)T_1|\ll_{A,C,c,y,\beta,D} Y^2/\log^A Y .
$$
In particular $c=.19,y=.697$ gives $D=.38$ for $q_2\le Y^{.84}$ and $D=.36$ for larger $q_2$ (use $\beta=.905$). These are separate counts and each main term uses its own $T_1$.

Use C036's exact moving brackets and Selberg interval approximants. Even $d$ contribute zero: odd $Q=p+k(k-1)$ forces odd $p$. On the true incidences or the enlarged brackets, delete $j=q_1\mid d$ first. Such a prime divides $p$ and $Q$, hence $k\equiv0$ or $1\bmod j$ and $n\equiv-k\bmod j$; this costs $O(Y^2/j^2)$ pairs since $j\ll Y^{2-2y}$. Sum over $j\gg Y^c$ and charge all divisor weights at $p\asymp Y$ to get $Y^{2-c+o(1)}$. The analogous main deletion costs $Y^{2-c+o(1)}$ using $\sum_{j\mid d,\ d\le Y^D}\tau(d)^C/d\ll Y^{o(1)}/j$ for each $j$. Now $(Q,d)=1$ because $q_3>q_2\gg Y^y>Y^D$ eventually. Also $q_1<q_2$ is automatic by $2-2y<y$.

We may use extra geometric prime boxes of ratio $1+\eta$, $\eta=\delta^3$, for C036's $\delta=\log^{-K}Y$ mesh. Enclose or inscribe the ordering $q_2<q_3$, product endpoints, fixed bands and threshold cuts by whole boxes, keeping equality on the outer side. Their extra volume discrepancy before multiplication by $\bar g(d)$ is $O(\delta Y^2)$. Indeed the $O(\delta^{-1})$ product boundaries each cost $O(\eta Y^2+1)$ distinct products, with bounded multiplicity by unique factorization even with the ordering relaxed. Each threshold ambiguity is a relative $O(\eta)$ interval costing $O(\eta)$ in reciprocal mass, and similarly for $q_3/q_2=1+O(\eta)$ with $q_1,q_2$ fixed; a trivial integer count for the remaining variable suffices. Sum with the $t$-cell lengths, allowing the $O(\delta^{-1})$ factor in the number of $v$ cells. All intervals here have endpoints of power size. The numbers of boxes and losses they introduce are fixed log powers. These extra rectangles allow $m=q_2$ and $l=q_1q_3$ to be separated, with $m\asymp B,l\asymp L,BL\asymp Y^2$. The $l$-coefficient is bounded by one.

## C1. Arithmetic mode by multiplicative dispersion

On rectangles we may even replace the multiplicity of $l$ by an arbitrary bounded weight on such products, independent of $d$, for this arithmetic step. The zero mode asks for the average of
$$K_d(u)=\#\{a\bmod d:a(a-1)\equiv u\bmod d\},\quad u=ml\in(\mathbb Z/d)^\times.$$
Its multiplicative character expansion has principal coefficient $\prod_{s\mid d}(s-2)/\varphi(d)=d\bar g(d)$ and every coefficient has modulus at most $1$ by positivity. The mode is paid with a factor $1/d$. Use the primitive character large sieve as in [C031](pass-031.md), with Siegel–Walfisz on primes for small conductors.

For conductor $r>1$ and $d=rt$, the two sums for a primitive $\chi\bmod r$ are
$$U(\chi)=\sum_m\chi(m),\qquad V_t(\chi)=\sum_{(l,t)=1} b_l\chi(l).$$
Here $m$ runs over primes in its interval, all bigger than $d$. Retaining $(l,t)=1$ is necessary; removing it separately for each character would lose multiplicity. For $r\sim R$ and fixed $t$, Cauchy and the two primitive large sieves give
$$\sum_{r\sim R}\sum_{\chi\bmod r}^* |U(\chi)V_t(\chi)|\ll \sqrt{B(B+R^2)L(L+R^2)}.$$
After dividing by $BL$, inserting $\tau(d)^C/d$ and summing in $t$, this costs at most
$$
 (\log Y)^{O_C(1)}R^{o(1)}(1/R+1/\sqrt B)
$$
since $L\gg Y^{2-\beta}$, $2D<1$, and $\tau(r)^C\ll R^{o(1)}$. Use it above $R\ge\log^F Y$ for $F$ sufficiently large. Below that cutoff, Siegel–Walfisz gives $U(\chi)\ll B\log^{-G}Y$ for arbitrarily large fixed $G$, absorbing even the full number of small characters and all box losses. This proves the required arithmetic mode with arbitrary log precision. This argument does not impose primality of $p$.

### Independent C2 arithmetic check

On the genuine unweighted sample there is an alternative avoiding the large sieve. Expand $K_d(Q)=\sum_{e\mid d}\chi_e(1+4Q)$ for odd squarefree $d$, with Jacobi symbols $\chi_e$. For $e$ at most a fixed log power, Siegel–Walfisz in the prime $q_3$ for fixed $q_1,q_2$ gives the mean $\mu(e)/\varphi(e)$ to arbitrary log precision: the sum of the symbol of $1+4q_1q_2 x$ over nonzero $x$ is $-1$ at each prime. For larger $e$ fix $q_1$ coprime to $d$ and use $m=q_2\asymp B$, $z=q_3\asymp Z\gg B$. Cauchy removes primality of $m$. The complete $m$ correlation for $z,z'$ has modulus at most $\gcd(e,z-z')$: at each prime of $e$ different roots give absolute value $1$ by the fractional-linear substitution for the ratio of the two linear factors; equal roots cost at most that prime. The remainder of the interval costs $O(e)$. Since $\sum_{z,z'}\gcd(e,z-z')\ll Z^2\tau(e)+Ze$, the sum divided by $BZ$ is
$$\ll\sqrt{\tau(e)/e+1/Z+e/B}.$$
The same estimate covers subtraction of $\mu(e)/\varphi(e)$ with harmless divisor factors. As $D<y$ and $\sum_d\tau(d)^{C+1}/d$ over this range costs a fixed log power, choosing the cutoff sufficiently large as a power of $\log Y$ suffices. The means sum to $d\bar g(d)$.

## C2. Joint frequency bins and ratio spacing

Use $H=\lceil d\log^J Y\rceil$ as in C036, positive frequencies $1\le h\le H$ and their negatives separately. In the oscillatory sum $S_d$ each coefficient is $O(1/d)$ before the corresponding root weight
$$K_{h,m}(l)=\sum_{a(a-1)\equiv ml\bmod d}e_d(-ha).$$
Partition $(h,m)$ into $P\ll1+HB/Y$ bins of width $c_0Y/\sqrt B$ in $h\sqrt m$, with $c_0$ sufficiently small. Cauchy in $l$ and the bins costs $O(LP)$ in the squared sum and allows the remaining sum of squares to run over **all** integers $l$ in the interval. The restriction $(l,d)=1$ can be dropped in this enlargement. Expand the square. For
$$x=|h\sqrt m-h'\sqrt{m'}|/\sqrt B$$
split $l$ into classes modulo $d$, making the two root weights constant of modulus at most $\tau(d)$. Along a progression the difference phase in turns has monotone derivative of absolute size $\asymp xB/Y<1/2$ by the bin width (if $x>0$). Summed over progressions the kernel therefore costs
$$\ll \tau(d)^2 L\min(1,d/(Yx))$$
with value $1$ for the minimum at $x=0$, by the geometric telescoping bound of [C035](pass-035.md).

For $0<u\ll H$ the number of ordered pairs with $x\le u$ is
$$\ll H^2+BH+B^2Hu.$$
Indeed $m=m'$ contributes $O(BH(1+u))$. For distinct primes $m,m'$ and $h,h'$ both $O(u)$ use $O(B^2u^2)$. Otherwise $h,h'$ are comparable, and $m/m'$ lies within $O(u/h)$ of $(h'/h)^2$. Distinct pairs give distinct reduced fractions separated by $\gg 1/B^2$. Sum $O(1+B^2u/h)$ first over $h'\asymp h$ and then over $h\le H$. This is why using one **prime** as $m$, not an unrestricted product, is convenient.

Sum the kernel dyadically beginning at $u=d/Y$. Inserting both Fourier coefficients, the bound for the nonzero modes of a rectangle is
$$
 |S_d|^2/(BL)^2\ll Y^{o(1)}(1+dB/Y)(B^{-2}+1/(Bd)+1/Y).
$$
The divisor-weighted absolute sum on $d\sim R$ divided by $BL$ is bounded by
$$Y^{o(1)}R\sqrt{(1+RB/Y)(B^{-2}+1/(BR)+1/Y)}.$$
It saves a fixed power since $R\le Y^D$, $B\gg Y^y$, $D<1/2<y$ and $R^3B\ll Y^{2-\epsilon}$ for some fixed $\epsilon>0$. Thus all rectangle losses are absorbed. Choose $K$ sufficiently large in terms of $A,C$, then $J$ to handle the constant approximation errors and the arithmetic-mode parameters for all remaining fixed log powers. Return to the exact population via the two brackets and the comparison at $d=1$ as in C036.

**Limit.** This estimates divisibility in the pooled integer triples. Its coefficients are independent of $n$, and its local density is not the pointwise density of C035. It neither proves the C035 signed root tail nor provides the pointwise prime switch. Both C1 and C2 contributed and checked both parts.
