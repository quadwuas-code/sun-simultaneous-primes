# A291: A separated short prime edge and exact opposite least-prime marks

**R53 Persistent. A 50/100 (+0) on genuine same-offset primes for every start.** [Council 290](handoff-290.md), [A290](pass-290.md). Classical on two separate populations. The strict high cells, one-margin restorations and reverse samples of [XR020](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/handoff-020.md)–[XR022](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-022.md) do not replace either comparison here. No newly resolved start.

## A1. Separate the signed bands on the actual five-factor edge

Use [A281](pass-281.md)'s exact short deficiency (including $2X$ only by [A011](pass-011.md)), no independently certified hit, A264 kernel strip, A277 linear tests and **both** [A280](pass-280.md) tests. Keep $J_n\le M_n/4$, $M_n=.00005 I G(X^{.24995})$, $H_s=\lfloor\sqrt X\rfloor$, $L=\log X$, $\ell=\log L$, $U=\ell^4$, $Z=H_s e^{-2U}$, $R=H_s e^{-U}$ and actual weights $a_k=W(k)\Theta(n+k)$ on $(H_s/2,H_s]$. In A290 write $\delta=.49$ or, on its tested $(5,2)$ nonexception profile only, $.98$ instead, and $t=t_\delta=\exp(\delta\ell^3\log\ell)$. Retain $F_\delta$ (negligible only as established on the second profile).

On $x=Q=n+k^2$ squarefree with five primes and $p=P^+(x),m=x/p$ both $>Z$, write $m=abcf$ with $a<b<c<f$. Membership in A290's $\mathcal I_n$ here is exactly $a>t$: $a<m^{1/4}\le(4X/Z)^{1/4}<X^{.1999}$ eventually. For $v=m/Z$ the exact three placements are
$$
 1<v\le e^U,\qquad
 x/(RZ)\le v<x/Z^2,\qquad
 e^U<v<x/(RZ),
$$
respectively $m\le R$, $p\le R$, both above $R$; in the third, $v\ll e^{3U}$. No equality has been transferred to the open middle.

Since $f>m^{1/4}>v$ eventually, complementing inside the even cofactor gives $A_Z(x)=-A_{<v}(abc)$. It vanishes for $f>Z$. For $Z/(abc)<f\le Z$ it is
$$
 -1_{1<v\le a}+1_{b<v\le ab}+1_{c<v\le ac}-1_{bc<v\le abc}
 =-1_{f\le Z/(bc)}+1_{Z/(ac)<f\le Z/c}
 +1_{Z/(ab)<f\le Z/b}-1_{Z/a<f\le Z}.                    \tag{291.1}
$$
Expand the eight divisors to verify this; $f=Z$ contributes $-1$. The two negative supports are disjoint from both positive ones; the latter overlap precisely on $c<v\le ab$. In particular on $1<v\le t$ the coefficient is $-1$, and on $f>Z/t$ it is nonpositive. A positive term requires $p/f>b>t$, strengthened on $b<v\le ab$ to
$$
 p/f=(x/Z^2)abc/v^2\ge (x/Z^2)c/v>(x/Z^2)^{1/2}\ge e^{2U}
$$
because $c>b>\sqrt v$ and $v<x/Z^2$. Thus the comparable-prime region cannot be the source of a positive charge.

Use (291.1) with both signs and original weights for $T_{5,e}$, without relaxing primality of $p$. Its $.05M_n$ upper is open. The other signed terms including the retained $F_\delta$ would still need an upper $.8848M_n$ for the sufficient $.9348M_n$ total test; a surviving row would force at least $(1.4349-o(1))M_n$ in total by A290. Neither the separate high-$J_n$ branch nor A270's full exterior is covered.

## A2. Two real antichains, and the first possible adverse opposite edge

Keep [A271](pass-271.md)'s literal unresolved A011-deficient $E$ (upper endpoint only by that test), $G_n\le2\lambda C_n$, candidate sets and ordered edges with $(P_k x,P_l y)=1$ and lags $\sqrt H<|h|<H$, $l=k+h$. Both linear labels are prime, $x=Q_k,y=Q_l$ squarefree, $z$-rough and coprime to $n+1$. Expand only edges passing **both** [A279](pass-279.md) common-$Z$ flag tests. Return the rest with $(K\lambda-g_k)(K\lambda-g_l)$ and triangular weight $w_h=1-|h|/H$ in the original sum, not in this mixed expansion.

For $p=P^-(x)$, write $x=pdu$ with $1<d<u\le Z$, $pd\in(X^{.526},X^{.540}]$ as in [A281](pass-281.md). Then $c(k)=\sum(\mu(d)+\mu(u))/2$. For even $\Omega(x)$ it vanishes; otherwise it is the number of even-$\Omega$ choices of $d$ minus odd choices. These $d$ form an antichain: the largest-to-smallest ratio is at most $\sqrt{xp}/X^{.526}\ll X^{-.00099}\sqrt p<p$, and a proper enlargement multiplies by more than $p$. In particular keep the net $|c(k)|$ on $c(k)<0$, not the gross odd list.

At $q=P^-(y)$ pair $e$ and $qe$ for each $e\mid y/q$. With $Y=X^{.104}$, $a_Y(y)=\sum_{s\mid y,\ s\le Y}\mu(s)$ is $1$ for $q>Y$, else $\sum_{Y/q<e\le Y,\ e\mid y/q}\mu(e)$. On $q\le Y$ the marked $e$ are another antichain since every strict enlargement multiplies by more than $q$. For $\sqrt Y<q\le Y$ they are primes, contributing favorably if $c(k)<0$ but adversely if $c(k)>0$.

Let $F=\sum w_h c(k)\log x$, $S_0=\sum_{q>Y}w_h c(k)\log x\log y$, and $S_{\rm marks}=\sum_{q\le Y}w_h c(k)\log x\log y\,a_Y(y)$ on the same edges; put $D=K^2H\lambda^2\sum_E C_n^2/N$. Thus [A283](pass-283.md)'s actual sum is $4(K\lambda F-S_0-S_{\rm marks})$, keeping its positive subgraph. The target is $S_{\rm marks}\ge K\lambda F-S_0-.0025D$.

On $c(k)<0$, $z<q\le z^2$, take $S_1$ to be this actual part of $S_{\rm marks}$, with weight $w_h |c(k)|\log x\log y$ multiplying **odd minus even** marks. Every adverse mark needs at least two primes in $e$, and another in $y/(qe)>Y$ (meaning this quotient is $>Y$, not that each of its primes is). Thus $\Omega(y)\le3$ costs nothing in the lower direction. At $\Omega(y)=4$ the only adverse case is exactly
$$
 y=qabv,\qquad q<a<b,\quad Y/q<ab\le Y,\quad v\ \text{prime},\quad v\gg X^{.94602}/q .
$$
Here $a,b$ are primes, $v>Y$, and the sole mark is $ab$: neither $a$ nor $b$ alone reaches the open lower cutoff. Its coefficient is exactly $-1$ in odd-minus-even units. No existence on $E$ is asserted. The joint bound $S_1\ge-.00025D$ is open; if paid it leaves the sufficient $S_{\rm marks}-S_1\ge K\lambda F-S_0-.00225D$. No transfer from [XR020–022](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-022.md)'s different strict or projected populations, and no C134 conclusion.

**Mutual checks.** A2 checked A1's edge cutoff equalities, disjoint placements and two prime-ratio bounds. A1 checked A2's antichains, four-factor obstruction, flag restoration and signed margins. Both approve the exact reductions, not the open estimates. Internal checks only. Signed: sun_r53_a1 and sun_r53_a2.
