# A328: A signed physical return and one-sided fourth-prime neighborhoods

**R56 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 320](handoff-320.md), [A327](pass-327.md). Separate classical comparisons; no new prescribed start.

## A1. A moving physical return with at least ten prime factors

Use **the full** signed first band (324.1), with the same guards. This is an alternative to the sublist deletions of A325–A327. Keep $a_k$, $E=abc$, $p\in\mathcal B$ and all squarefree $Z/(pE)<f\le Z/p$, $P^-(f)>E$, requiring $Epf\mid x$. Write
$$
 y=Z/(pf),\quad u=\prod_{\substack{q\mid x,\ q<E\\q\ {\rm prime},\ q\nmid E}}q,\quad
 h=R/(Epf)=e^U y/E.
$$
Then
$$
 S_{\mathcal B}
 =-\sum_{k,E,p,f:\ u>h}a_k\,\mu(pf) A_y(E) A_h(u)+o(M_n).
 \tag{328.1}
$$
Here $E$ ranges over **all** allowed triples, not necessarily the first three. Do not impose a rough or squarefree test on $x$ on the right.

Indeed undo squarefreeness in the original $u=1$ sum at negligible cost as in [A324](pass-324.md): that product forces $P^-(x)>t$. Expand $1_{u=1}=\sum_{v\mid u}\mu(v)$ and pay exactly the terms $Epfv\le R$. All labels are disjoint; [A280](pass-280.md) pays the grouped errors. For fixed $E,p,v$ this cuts $f$ to an interval, so A324's clipped harmonic bound survives all eight prefixes. Other label masses cost $\ell^{O(1)}$ since $v$ uses primes below $E$ and the $p$ sum is bounded. For $u>h$ the full divisor sum vanishes, giving (328.1).

**First surviving sign.** Every term requires $\omega(u)\ge4$ by $E^4<e^U$ and $y\ge1$. Also $f>X^{.008}$, and if $\omega(u)\le5$ then $Eupf\le E^6 Z<X$, forcing another factor. Hence $\Omega(x)\ge10$. At equality $u$ has four prime factors, $f$ is prime, and the remaining factor $Q=x/(Eupf)>Z$ is prime. Every prime of $u$ exceeds $e^U y/E^4\ge e^{4\epsilon U}y>t$, and all proper divisors are below $h$. Thus $x$ is squarefree, $A_h(u)=-1$ and the contribution is $+a_k A_y(E)$.

For $1\le y<E$ the latter multiplier is positive precisely on $y<a$ or $bc\le y<E$, and then equals one, by the eight divisors of $E$. On the **upper** positive interval $a u>e^U$; thus $a>e^{4\epsilon U}$ and each prime of $u$ exceeds $e^U/(a E^3)>bc$. No other triple using one of them fits $D_0$: even multiplying it by $ab$ exceeds $e^{U/4}$. This identifies a real upper sublist, not a price on it, the lower interval or the higher arities.

## A2. One-sided neighborhood comparison on the recovered fourth-prime graph

Use [A326](pass-326.md)'s actual sites at each $(n,h)$, pooling **all** permitted $q,r$ and roots in $\mathcal H$, including every exceptional cell. Write $A_l=W(l)Z_-(l)$ and $B_l=W(l)Z_+(l)$ on the corresponding true label, zero otherwise. The label is unique at a nonzero site. Use every row, without testing its total sign. For each sliding integer window $I$ of length $R=\lfloor X^{.025}\rfloor$ call it active when $A(I)=\sum_{l\in I}A_l> R X^{-.00004025}$. Define symmetric nonnegative weights
$$
 T(l,l')=\frac1R\sum_{\substack{I\ {\rm active}\\l,l'\in I}}\frac1{A(I)}
 \le X^{.00004025}/R .
$$
The new sufficient estimate, summed over the true $n,h$ and the surviving pairs below, is
$$
 \mathscr G=\sum A_l T(l,l')(A_{l'}-B_{l'})\le .0000247D.
 \tag{328.A2}
$$
In fact before pair deletions this is $R^{-1}\sum_{\rm active}(A(I)-B(I))$. Each site belongs to $R$ windows and at most $O(\#E\,HM)$ windows touch the support. Thus $\Xi\le\mathscr G+o(D)$: inactive windows have negligible total **positive** part, not necessarily negligible negative part. Equivalently the favorable credit from $B_{l'}$ can never exceed that site's actual mass since $\sum_l A_l T(l,l')\le1$. No independence of the window weights is used.

**Arithmetic deletions.** Remove $|s|=|l'-l|\le X^{.024919}$ at absolute cost $\ll\#E\,HM X^{-.00004075+o(1)}=o(D)$. Also remove every common prime $\pi\gg X^{.00198}$ between the two pairs of quadratic outputs. More precisely test all primes of the first $x$ and the first terminal and fourth primes. For each anchor only boundedly many such primes occur, and either shifted quadratic gives at most two classes for $s\bmod\pi$. Thus the cost is
$$
 \ll\#E\,HM X^{.00004025+o(1)}(X^{-.00198}+R^{-1})=o(D).
$$
This works even when $s$ is larger than a least prime. Small common primes of $y,y'$ are allowed.

Now [A327](pass-327.md) recovers the full two terminal sites and their signs from $(v,v')$, leaving at most $2H$ common lags. Consequently any additional graph of outdegree at most $X^{.024919}$ on those ordered prime pairs costs $o(D)$ by the same bound as for short shifts, since there are $O(\#E\,M)$ vertices. These deletions never recompute $T$. If $\Xi\gg D$ positively, at least $\#E\,M X^{.02491975-o(1)}$ distinct adverse-to-adverse ordered fourth-prime pairs are necessary, by the weight bound and the lag count. This gives neither an upper on that graph nor enough opposite-sign credit. It replaces, not supplements, A326's square test.

**Mutual checks.** A2 checked A1's physical cutoff sign, clipped sums, unscreened return, arity and upper-lobe uniqueness. A1 checked A2's sliding weights, inactive-window sign, large common factors and graph payment. Internal checks only. Signed: sun_r56_a1 and sun_r56_a2.
