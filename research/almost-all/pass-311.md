# A311: A tighter short multiplicity and a physical occupancy barrier

**R55 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 310](handoff-310.md), [A310](pass-310.md). Separate classical comparisons. No new prescribed start.

## A1. The common-pair multiplicity is at most five even before the level cut

Keep exactly [A310](pass-310.md)'s short guards (A011 deficiency, including $2X$ only by that test, no certified hit, A264 strip, both A277 and both A280 tests, $J_n\le M_n/4$), taper $a_k=W(k)\Theta(n+k)$ and $\delta=.49$ or $.98$ only on the stated $(5,2)$ profile. Use [A309](pass-309.md)'s $U,\epsilon,t,D_0$ and [A310](pass-310.md)'s surviving $L_9$. Write
$$
 x=n+k^2=m_7fp,\qquad m_7>e^{(1+\epsilon)U}>D_0^4,\quad
 h=Z/f,\quad Z/D_0<f\le Z<p,\quad P^-(m_7)>t.
$$
Here $f,p$ are genuine primes and $m_7$ is the product of seven distinct smaller primes, so this decomposition is unique. Form $\mathcal T$ of all triples of those seven primes with product $P^+(m_7)<E\le D_0$, **before** testing $h$. This includes exactly the geometric marks: all four other primes are $<E$, $u=m_7/E>B/E$, and [A309](pass-309.md)'s proper-divisor and shelf checks apply. Empty lists contribute zero. With $A_v(d)=\sum_{b\mid d,b\le v}\mu(b)$,
$$
 L_9=\sum_k a_k K_9(h),\qquad
 K_9(h)=-\sum_{E\in\mathcal T} A_h(E).
 \tag{311.1}
$$
Indeed $h\ge E$ contributes zero, including equality, and for $1\le h<E$ the negative prefix is $-1+\#\{\text{singles}\le h\}-\#\{\text{pairs}\le h\}$ as in [A291](pass-291.md).

Two triples intersect in at least two primes: otherwise their products cover at least five of the seven and $m_7\le D_0^4$. Given two triples $abc,abd$, any triple omitting their common pair must be $acd$ or $bcd$; in that event every triple lies in the same four-set. Such a family has at most four terms, each in $[-1,2]$. Otherwise fix a common pair $d=ab$, $a<b$, and let $r$ count its extensions $c$; thus $r\le5$ and $K_9=-rA_h(d)+\sum_c A_{h/c}(d)$ exactly. For $r\le2$ the positive sum is at most four. For $r\ge3$ **every extension exceeds $d$**: if one were $\le d$, the other $r-1$ are $\le D_0/d$ and the remaining $5-r$ primes are $<D_0$, whence
$$
 m_7\le d^2(D_0/d)^{r-1}D_0^{5-r}=D_0^4 d^{3-r}\le D_0^4,
$$
impossible. In fact $d^{r-1}\le D_0^5/m_7$. Consequently for $r\ge3$ the complete step function is
$$
 K_9=r(1_{b\le h<ab}-1_{1\le h<a})
       +\sum_c(1_{c\le h<ac}-1_{bc\le h<abc}).
$$
No extension contributes $+2$, so the common-pair positive multiplicity is at most five, improving Council 310's seven. The four-set cap of eight is separate.

Split the legal $m_7f\le R$ from the rest. On $m_7f>R$ every prime outside any given triple exceeds $h e^{4\epsilon U}$, since deleting it leaves product $\le D_0^4$ and $h<m_7e^{-U}$. Thus all primes at most $h$ are common. With none, $K_9=-\#\mathcal T$; with one, zero; with two $a,b$, it is $\#\mathcal T\,1_{h<ab}$; with three, just one signed prefix remains. In particular the off-level multiple-positive case needs a common pair and not just a count of admissible marks. A cap on multiplicity is not a cap on their weighted mass: $L_9\le .005M_n$ and all other A310 return prices remain unproved.

## A2. A first physical occupancy barrier for the two-prime transport

Take [A310 (310.A2)](pass-310.md)'s actual $\Xi=M_-^{\mathcal H}-M_+^{\mathcal H}$, including distorted **and** off-profile cells. Use [A304](pass-304.md)'s original layers $1\le i\le a_\rho(l)$, with both genuine linear primes, net $c(k)<0$, all original flags and gcd checks, $p=P^-(x)$, $z^{3/2}<q<r\le z^2$, and $y=qrtv$ with $t\in I_\pm$ and $v$ prime. A genuine site has just one such terminal and cannot have both signs. Keep both orientations of $h=l-k$. On each $h$, partition $V\cap(V+h)$ into fixed boxes of length at most $2X^{.52494}$. Within a box hold fixed the pair $P_k,P_l$, the labels $p,q,r,i$ and $l\bmod pqr$. On this fiber
$$
 n=P_l-l,\qquad y=P_l+l^2-l,\quad x=P_k+(l-h)^2-(l-h).
$$
Require $n\in E$ and $(n,q,r)\in\mathcal H$ afresh, including $2X$ only by the actual A011 test. A genuine opposite sign needs some $\delta=l'-l=n-n'\ne0$ divisible by $pqr$. The primality of $v$ cannot transfer: if $v\mid y'$ then $v\mid\delta(l'+l-1)$, with both factors nonzero and smaller in absolute value than $v\gg X^{.94602-4/2200000}$, impossible.

**A uniform bound even before the final matching test.** For $n\in E$ let $d_E(n)$ count other $n'\in E$ within $2X^{.52494}$. Among rows with $d_E(n)\le X^{.00194}$, the entire mass of genuine adverse layers having even a possible distinct same-fiber row is $o(D)$. Indeed for fixed ordered $n,n'$ there are $X^{o(1)}$ choices of $p,q,r$ from divisors of $|n-n'|$. On the original $n,h$ row their two quadratics give at most eight root classes modulo $pqr$. Thus even ignoring every other test, the total is
$$
 \ll \#E\,H X^{.00194+o(1)}(1+M X^{-.00198}z^{-3})=o(D)
$$
by [A286](pass-286.md)'s $p\gg X^{.00198}$, $M=\lceil X^{.52501}\rceil$, and [A271](pass-271.md)'s $D\gg\#E\,H X^{.52497}/L^6$. We used the actual $w_h\log x\log y$ and layer multiplicity at most $X^{o(1)}$. This costs **matchable** mass only, not all adverse mass. On a singleton $E$ the same-fiber matching has exactly zero throughput.

For any genuine injection write $U,F$ for the remaining adverse and favorable masses, including untouched cells. Then $\Xi=U-F+E_{\rm mov}$, where $E_{\rm mov}$ sums the matched adverse minus favorable log weights with $w_h$. The derivative of $\log x\log y$ along this fiber is $O(L/M)$; at most $\#E\,HM X^{o(1)}$ actual layers can move, so $E_{\rm mov}\ll\#E\,H X^{.52494+o(1)}$. The sparse-row barrier still leaves the signed test $U-F+E_{\rm mov}\le .0000248D+2\mathcal E$ open. No actual deficient pair or nonempty $E$ is assumed.

**Mutual checks.** A2 checked A1's triple family, extension bound, prefix signs and off-level cut. A1 checked A2's moving quadratics, true cofactor, divisor bound, occupancy exponent and weight motion. Internal checks only. Signed: sun_r55_a1 and sun_r55_a2.
