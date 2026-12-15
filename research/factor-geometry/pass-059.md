# C059: A positive fraction inside individual start classes

**55/100 (+0).** Use [C058](pass-058.md)'s $Y,L,H,K,D$, Page character $\chi$ and conductor $w$ (or $w=1$ if absent). The modulus range here is $r\le\exp(L^{.30})/24$, leaving room to refine at 2 and 3 without changing the Page strip. Write $a\bmod r$ for the prescribed start class,
$$
 \mathcal B_r(a)=\{b\bmod r:((a+b)(a+b^2),r)=1\},\quad
 C_r(a)=r|\mathcal B_r(a)|/\varphi(r)^2.
$$
All implied constants in the positive proportions below are absolute. We count actual prime pairs with $H/2<k\le H$, not requiring the extra restriction $p\in I$ used in C058 for the first-moment lower bound. This is not an assertion for every start.

## C1. Which legal classes actually need a small factor?

If there is no Page zero, or $w\nmid24r$, work at $m=r$, $a'=a$. The C058 integral has combined arithmetic factor $\gg m$ for **every** $b\bmod m$ legal at $a'$: in the latter case an odd prime $\ell\ge5$ divides $w$ but not $r$ by real primitivity. Take all legal $b$ and put $\eta=1$.

If $w\mid24r$ and the zero is present, set $m=[r,w]\le24r$ and fix any lift $a'\bmod m$ of $a$. Among the legal $b\bmod m$ consider the signs
$$
 X=\chi(a'+b),\qquad Z=\chi(a'+b^2).
$$
Reduction to the legal classes modulo $w$ has constant multiplicity by CRT. Either:

1. $Z$ is not identically 1. Then at least $1/8$ of the legal $b$ have $X=Z=-1$. Take these $b$ and $\eta=1$.
2. $Z$ is identically 1. Then exactly half the legal $b$ have $X=-1$. Take those and $\eta=1-Y^{\beta-1}$.

Indeed apply [C055](pass-055.md)'s local sign calculation to this Page character. Its largest odd conductor prime $s$ tends to infinity along any unbounded sequence of shells with a Page zero, as the strip shrinks. If $s\nmid a'$ the four pairs are each represented in proportion $1/4+O(s^{-1/2})$, including the repeated-root case $a'\equiv-1\bmod s$. If $s\mid a'$, the $s$-component of $X$ is balanced and the component of $Z$ is constant 1. Thus $X$ is balanced independently of $Z$, while $\mathbb E Z\le1/2$ unless $Z$ is identically 1, again by C055. The latter case requires $w/(w,24)\mid a'$, hence $w/(w,24)\mid a$ because this divisor divides $r$.

For the prescribed lift and each selected $b$ the C058 first moment therefore gives
$$
 \sum_{Y\le n<2Y,\ n\equiv a'\ (m)} N_b(n)
 \gg \eta\,\frac{YH}{\varphi(m)^2 L^2},
$$
where $N_b$ counts successful offsets in that cell. Indeed for $w\mid m$ the character values in the integral are fixed. A minus sign gives a factor at least 1, and a plus on the quadratic value gives at least $1-Y^{\beta-1}$. The error in C058 is negligible even for this latter factor by its class-number estimate. Remove both logarithms using $p,q\le3Y$.

Consequently a positive fraction can only require the small-factor argument in this test if $w\mid24r$ and **all** lifts have $Z$ identically 1. If even one nonsuppressed lift exists, retaining just that lift costs at most 24 in the proportion. This identifies a potential obstacle to this argument, not the occurrence of an exceptional zero.

## C2. Uniform second moment for a fixed offset class, without logarithmic loss

Use [C058](pass-058.md)'s notation. Here the generic symbols $r,a$ are to be applied at the chosen $m,a'$ above. In fact for the second moment alone allow $r\le\exp(2L^{.30})$. For each admissible $(a,b)$ write $N_b(n)$ for the number of offsets $k\in V$, $k\equiv b\bmod r$ with $n+k,n+k^2$ both prime. Then
$$
 \sum_{\substack{Y\le n<2Y\\n\equiv a\bmod r}} N_b(n)^2
 \ll \frac Yr\, M_r^2,\qquad M_r=\frac{Hr}{\varphi(r)^2 L^2}.
$$
The diagonal is $\ll YH/r^2$, negligible. For distinct $k,j$ in this range the four shifts $k,k^2,j,j^2$ are distinct (both squares exceed $H$). Let $\Delta$ be the nonzero product of the six pairwise differences. For $5\le\ell\le Y^{.0001}$ prime, $\ell\nmid r$, let $\nu(\ell)$ count their distinct residues and put $g(\ell)=\nu(\ell)/\ell$. In the progression $n\equiv a\bmod r$, the conditions that the product of the four shifted values vanish modulo squarefree $d$ supported on these primes have count
$$
 \frac Yr g(d)+O(\nu(d)),
$$
with multiplicative notation, by CRT.

Here is the upper sieve with its uniformity explicit. Set $Z=Y^{.01}$, $h(\ell)=g(\ell)/(1-g(\ell))$, $G=\sum_{d\le Z}h(d)$, all divisor sums over the squarefree support above. Use weights
$$
 \lambda_d=\frac{\mu(d)}G\prod_{\ell\mid d}(1-g(\ell))^{-1}
 \sum_{\substack{m\le Z/d\\(m,d)=1}}h(m),\qquad d\le Z .
$$
The squared divisor sum majorizes the desired indicator since $\lambda_1=1$. The main quadratic form equals $1/G$: expand $1/g((d,e))=\sum_{t\mid(d,e)}1/h(t)$ in $g([d,e])$ and use $\sum_{t\mid d,\,d\le Z}\lambda_d g(d)=\mu(t)h(t)/G$ by divisor cancellation. The remainder is $O(Z^6)$ since $|\lambda_d|\le5^{\omega(d)}\le d$ and $\nu([d,e])\le de$. Also $G\ge\frac12\prod_\ell(1+h(\ell))$ for large $Y$: on normalizing the full product each prime occurs independently with probability $g(\ell)$, and the expected log of the product of the chosen primes is at most $.0004L+O(1)$ by Mertens, below half $\log Z$.

Consequently the count for each off-diagonal pair is at most
$$
 \ll\frac Yr\left(\frac r{\varphi(r)L}\right)^4
 \prod_{\substack{\ell\mid\Delta,\ \ell\ge5\\\ell\nmid r}}(1+15/\ell)
 +O(Z^6).
$$
Indeed $1-4/\ell\le (1-1/\ell)^4$, and a collision costs at most $1+3/(\ell-4)\le1+15/\ell$.

The displayed product has **bounded average even in the prescribed class**. Expand in squarefree $d\mid\Delta$ weighted by $15^{\omega(d)}/d$ subject to the displayed restrictions. The part $d>Y^{.1}$ costs $O(Y^{-.1}16^{\omega(|\Delta|)})=Y^{-.1+o(1)}$ per pair since $|\Delta|\ll Y^6$. For smaller $d$, each prime gives at most $9\ell$ residue pairs by taking the union of the six equalities (costs $1,2,2,2,1,1$ times $\ell$). Since $(d,r)=1$ and $rd=o(H)$, CRT bounds the number of pairs by $O((H/r)^2 9^{\omega(d)}/d)$. Now $\sum_d 135^{\omega(d)}/d^2$ converges. Summing, including the negligible total sieve remainder, proves the asserted second moment.

Thus if the first moment in one cell is $\gg \eta(Y/r)M_r$ with $0<\eta\le1$, then $\gg\eta^2Y/r$ distinct starts there have $N_b(n)\gg\eta M_r$, by discarding rows below a small multiple of that threshold and using Cauchy. No implicit constant depends on the cell.

## Joint consequences

For each selected lift, sum the successful start-cell incidences over the at least $|\mathcal B_m(a')|/8$ selected classes. Since each start meets at most $|\mathcal B_m(a')|$ cells, at least $\gg\eta^2 Y/m$ distinct starts each meet $\gg\eta^2|\mathcal B_m(a')|$ cells at the threshold $\gg\eta M_m$ (discard those below a sufficiently small multiple of the average incidence). Hence at least this many starts have
$$
 \gg \eta^3 C_m(a')\,H/L^2
$$
actual prime pairs. The same bounds hold with $m,a'$ replaced by $r,a$ up to absolute constants since $m/r\mid24$, and adding only primes 2 and 3 changes $C$ by bounded factors by local legality. For the cell-incidence count, at most 24 lifted cells collapse to any given class modulo $r$.

This is a uniform positive proportion in each start class with an available $\eta=1$ lift. The other case still carries explicit losses, possibly tiny, even though these classes too have some genuine successes by C058. A positive fraction is not all the starts, and lower bounds on it do not identify the actual zero set. Joint C1/C2 check.
