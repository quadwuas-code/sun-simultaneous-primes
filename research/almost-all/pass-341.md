# A341: The genuine first-band rim and two balanced-composite deletions

**R58 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 340](handoff-340.md), [A340](pass-340.md). Classical, separate supports. No new prescribed start.

## A1. Both signs on the physical band rim cost $o(M_n)$

Keep [A331](pass-331.md)'s actual short guards, $a_k=W(k)\Theta(n+k)$, both tested $\delta$ choices and $2X$ only by its own deficiency test. Use [A335 (335.1)](pass-335.md) without changing its earlier deletions or multiplicities. Thus $x=n+k^2=mfpQ$, $m=Eu$, $E=abc$, $\Omega(x)=10$, $p\in[X^{.49},X^{.491})$ and $Q>Z$ with all ten primes genuine. Write $L=\log X$, $\ell=\log L$, $J=\log\ell$, $U=\ell^4$, $\eta=J^{-4}$, $Y=m/e^U$ and $y=Z/(pf)$. Delete the union where $\log p$ is within $\eta L+U/4$ of either band endpoint in logarithmic coordinates.

**Price.** Since $1\le y<Y<E^5/e^U<e^{U/4}$, the corresponding $\log f=\log Z-\log p-\log y$ lie in two intervals of length at most $\eta L+U/2$, at exponents in $[.009-o(1),.010+o(1)]$. Their total $g_f$ mass is $O(\eta+U/L)$ by [A278](pass-278.md), including endpoints. For each triple and $u$, upper sift after marking $Euf$ as in [A329](pass-329.md): the true $pQ$ survives sifting through $X^{.48990}$ outside the marks, and its ordering is unique. The second level $X^{.48990}$, preliminary $X^{o(1)}$ and $Euf\le X^{.010+o(1)}$ fit $X^{.49996}$. Thus with divisor-power multiplicity the absolute cost is
$$
 \ll I G(X^{.24995})(\eta+U/L)\sum_{E,u}g_{Eu}+o(M_n).
$$
We enlarge only for an upper, charging both negative intervals even if they overlap and summing over all eligible triples.

For clarity, in logs scaled by $4/U$ let $r$ be the smallest log in $u$. The other three exceed $.5$ (otherwise $\log u$ in these units is below $3$), and $4<T+\sum r_i<4T+r$ gives $T>1-r/4$, $r>16J^{-3}$ by $E\le D_0$. For fixed smallest prime and $a,b$, the $c$ slot therefore costs $O(r+1/U)=O(r)$ since $C>T/3>.8/3$. Each larger slot costs $O(1)$ and the smallest prime weighted by $r$ costs $O(1)$ by Mertens and $g_q\le2/(q-1)$. Each of $a,b$ costs $O(J)$ from $t$ to $D_0$. This proves the seven-mark bound $O(J^2)$; hence the price is $O((J^{-2}+J^2U/L)M_n)+o(M_n)=o(M_n)$ uniformly on the stated guards.

An interior occurrence at fixed $m,f$ leaves the **original** band open over all $1\le y<Y$, since the log displacement is $<U/4$. This does not supply any other prime or occupied site. Any actual return in the deleted rim stays in that ledger, never an extra credit.

## A2. Both physical balanced-composite deletions

Use [A340](pass-340.md)'s survivors at $p'\le X^{.150}$ only, with every profiled and off-profile label, true rows $n\in E$, actual lags $h$, frozen $A_l,T$ and all previous deletions. First remove the labels with either $P_{k'}$ or $P_{l'}$ equal to $ab$, $1<a<b$, $\delta=b-a\le X^{.49990}$. Next remove the remaining labels with $v'=y'/(q'r't')=ab$ and $1<a<b$, $\delta\le X^{.42090}$. Count each label once (first linear value first, then lexicographically first pair). These are genuine missing labels, distinct from [A339](pass-339.md)'s squares and A340's mixed gcd failures. The true tests require all three values prime.

For a fixed row and lag the linear case has $a,b\asymp\sqrt X$, so at fixed $\delta$ the increasing $a(a+\delta)$ gives $O(1+M/\sqrt X)$ possible offsets. The total is $O(X^{.52491})$. For the second case fix $m=q'r't'$ and $\delta$. In the maximal order of the real quadratic field of squarefree $m>1$,
$$
 \alpha=2l'+(a+b)\sqrt m,\qquad N(\alpha)=-4n-m\delta^2\ne0.
$$
The principal ideal of $\alpha$ divides that of this rational integer. Its possible ideals number $X^{o(1)}$ uniformly: each rational prime has at most two prime ideals above it and ramification index at most two, so the ordinary divisor bound suffices. Positive generators here are between $1$ and $X^{O(1)}$, with any two in one ideal differing by a unit factor. A positive quadratic unit $u>1$ has $u\ge(1+\sqrt5)/2$ by integral trace and norm $\pm1$, hence only $O(L)$ generators occur per ideal. Each determines $l',a,b$; summing over [A303](pass-303.md)'s $m\le X^{.104+4/2200000}$ and gaps costs $X^{.52490+4/2200000+o(1)}$.

By [A335](pass-335.md), $\sum_l A_lT(l,l')\le1$ and label and layer multiplicities are bounded. The two log weights are $X^{o(1)}$. Thus the total **absolute** charge is $\ll\#E\,H X^{.52491+o(1)}=o(D)$ by [A271](pass-271.md)'s $.52497$ floor. Subtract each deletion from both its screened list and its rejection, not from the true mass. No signed parity estimate follows, and the whole true signed $p'>X^{.150}$ complement retains its separate $.0000242D$ test.

**Mutual checks.** A2 checked A1's genuine rim intervals, seven-prime mass, sieve level and separate signs. A1 checked A2's fixed-gap count, quadratic norm, uniform ideal and unit bounds, and pooled fee. Internal checks only. Signed: sun_r58_a1 and sun_r58_a2.
