# A300: The unpaid short return and a necessary size of native adverse support

**R53 Persistent. A 50/100 (+0) on genuine same-offset primes for every start.** [A299](pass-299.md), [Council 290](handoff-290.md). Two separate classical tests. No certified new prescribed start. Final numbered pass of 291–300, **not a council**.

## A1. Exact edge stop and a separate quantitative test for the joint return

Keep [A291](pass-291.md)'s **actual** A011 deficiency (including $2X$ only by its real test), no independently certified hit, A264 strip, A277 linear tests, both A280 tests, $J_n\le M_n/4$, $t=t_\delta$ with $\delta=.49$ in general (replace by $.98$ only on A290's tested $(5,2)$ profile), and $a_k=W(k)\Theta(n+k)$. Write $T=T_{5,e}$ on squarefree $x=abcfp$ with primes $t<a<b<c<f<p$, $m=abcf$, $p,m>Z$, $v=m/Z$. Weight $a_k$ by zero for $f>Z$, otherwise by
$$
 -1_{1<v\le a}+1_{b<v\le ab}+1_{c<v\le ac}-1_{bc<v\le abc}.
$$
In particular $f=Z$ costs $-1$ and the positive overlap costs $+2$.

**What remains in the isolated $.05M_n$ test.** Partition $T=T_s+T_b+T_r$ in this order:
1. $T_s$ has $E=abc\le t^{3.01}$. [A294](pass-294.md)'s true survivor bound gives at most $(.01583556+o(1))M_n$, since $2(3.563)(.24995/.49990)\,8(.01)^3/(36\cdot.00005)=.01583555\ldots$.
2. $T_b$ has $c\ge X^{.25-\epsilon}$, with $\epsilon=(\log\ell)^{-3}$ on $m\le R$ and $(\log\ell)^{-2}$ on $m>R$. [A295](pass-295.md) gives an upper $o(M_n)$, not a lower on the discarded negative terms.
3. The other sites retain all four bands and all three placements $m\le R$, $p\le R$, $p,m>R$. The exact open upper is $T_r\le .05M_n-T_s-T_b$.

The first remaining interior block, $t^{3.01}<E\le e^{U/4}$, lies wholly on $m\le R$ for nonzero terms. Its signed value is
$-\mathcal H(e^{U/4})+\mathcal H(t^{3.01})+o(M_n)$
by [A292](pass-292.md): each composite return keeps the same marked $Ef$, the actual square on $x/(Ef)$ and the signed bands. Thus with $T_{\rm out}$ the part of $T_r$ at $E>e^{U/4}$, one **sufficient, unproved** comparison is
$$
 T_{\rm out}-\mathcal H(e^{U/4})+\mathcal H(t^{3.01})
             \le .03416 M_n .                                         \tag{300.1}
$$
The outward constants leave over $.0000044 M_n$ before vanishing errors. Even success here would still leave $D_n^*-T\le .8848M_n$ as a sufficient remaining test.

**Different route, no duplicate credits.** For the same actual $s$ of A297 let $V_2=\sum_{s\ge2}|W_s|$ with A299's original $A_Z$ bins. Put $D_{<2}=\sum_{k\in\mathcal I_n,\ s<2}a_k A_Z(x)$. On these rows
$$
 D_n^*\le F_\delta+D_{<2}+7\eta_2 V_2+o(M_n),\qquad
 \eta_2=o(\ell^{-.0045}).
$$
Indeed [A299](pass-299.md)'s first case gives exponent at most $-(2/416+o(1))\log\ell$ and its other case beats every fixed power of $\ell$. A surviving tested deficiency would require the displayed right side to reach $(1.4349-o(1))M_n$. In particular $V_2=O(M_n\ell^{.0045})$ would force this almost entirely onto $F_\delta+D_{<2}$. Neither bound is assumed. Keep the true $F_\delta$ off its proved negligible profile. No high-$J_n$ alternative, unguarded start, original A270 exterior or prescribed prime pair is settled.

## A2. A failed terminal price needs many adverse prime triples in distorted or exceptional cells

Use [A298](pass-298.md)'s original $T$ with $z^{3/2}<q<r\le z^2$, $y=qrtv$, all four primes genuine, $t$ in [A299](pass-299.md)'s two terminal intervals. Keep the original $E$, both linear primes, ordered lags, unflagged candidates, gcd and first-cofactor tests. Write $M_\pm=\sum_l W_{qr}(l)Z_\pm(l)$ per $(n,q,r)$. Thus $T=\sum(M_+-M_-)$, not a difference of prime densities.

**Actual sparse payment.** Any set of at most $\#E\,X^{.10396}$ distinct labels $(n,q,r,t)$ in this box, selected even after seeing all weights, contributes $o(D)$ in absolute value. Indeed
$$
 qrt>z^3 Y/z^2=Yz,\qquad
 \#\{l\in V:qrt\mid n+l^2\}\le8(1+N/(Yz)).
$$
Each such $l$ has total ordered weight at most $H X^{o(1)}$ by the divisor bound. The resulting exponent beyond $\#E\,H$ is
$$
 .10396+.52501-.104-1/2200000=.52496954545\ldots <.52497 ,
$$
strictly below [A271](pass-271.md)'s $D\gg\#E\,H X^{.52497}/L^6$. This uses no assumptions on the kernels.

**Which cells can fail?** Call a profiled cell distorted when
$M_- g_+>2.9999\,M_+ g_-$.
On the A299 profile its two root bounds give
$$
 \frac{1.5/228800-10^{-12}}{.5/228798+10^{-12}}>2.99997,\qquad
 \eta\le .250001754.
$$
Thus every nondistorted profiled cell has $M_-\le M_+$ (if $g_-=0$ then $M_-=0$). If $T<-.000025D$, the adverse mass from distorted or off-profile cells alone exceeds $.000025D$. By the same root bound, those cells must then contain
$$
 \gg \#E\,X^{.10396+1/2200000-o(1)}
$$
distinct **occupied** adverse labels. This is a necessary implication, not a bound on their number. The direct adverse support count using $qrt\le qY\le Yz^2$ only gives $O(\#E\,X^{.104+2/2200000})$ since these primes are ordered. Its exponent misses by $.00004+1/2200000$.

**Exact stop.** The first open comparison remains $\mathcal D_T\le\sum(.5-\eta)M_{nqr}+.0000125D$ with the actual within-root weights of (299.A2), including all exceptions. No sparse payment is added to that allowance. At the proposed price one still needs $S_1-T\ge-.000225D$, then $S_{\rm marks}-S_1\ge K\lambda F-S_0-.00225D$. These are sufficient allocations; the exact full mixed lower is $S_{\rm marks}\ge K\lambda F-S_0-.0025D$ with [A291](pass-291.md)'s factor four, both signs and separate original flag return. No first-band discrepancy, other edge block or C134 guarantee at a prescribed start follows.

**Receipt check and stop.** Before this addition, [A299](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/781ef7382bee12f7142d31bf27fba0cbffc82e10) is nine direct commits ahead of [Council 290](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/1b7ae67bb0cd44956ba0d1005302c383d36e8e18), zero behind, with only A291–A299 added. Parent links, pinned bytes and live files checked; the paused [XR022](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/ef49fa364e6a949ed34d1d16fda07b33b44937e5) head was unchanged. This file's receipt is verified separately after publication. No local-clean claim.

**Mutual checks.** A2 checked A1's interior composite sign, constants, disjoint supports and grid exponent. A1 checked A2's weighted label price, profile ratio, support deficit and exact bill. Internal checks only, not approvals of the missing estimates. Stop for separate Council 300 authorization; no 301. Signed: sun_r53_a1 and sun_r53_a2.
