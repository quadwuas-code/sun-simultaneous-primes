# A331: A true lower-lobe price and nested screens on the unique-start graph

**R57 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 330](handoff-330.md), [A330](pass-330.md). Separate classical comparisons; no new prescribed start.

## A1. The proposed lower positive sublist costs less than $.0512M_n$

Use [A310](pass-310.md)'s actual short deficiency (including $2X$ only by its A011 test), no certified hit, A264 strip, both A277 and both A280 tests, $J_n\le M_n/4$, $\delta=.49$ or $.98$ only on the tested $(5,2)$ profile. Keep $a_k=W(k)\Theta(n+k)$ on $(H_s/2,H_s]$, $U=\ell^4$, $\ell=\log\log X$, $Z=H_s e^{-2U}$, $t=e^{\delta\ell^3\log\ell}$, $D_0=e^{(.25-(\log\ell)^{-3})U}$. No new exceptions.

Use the full signed [A328 (328.1)](pass-328.md), $X^{.49}\le p<X^{.491}$. At $\Omega(x)=10$ write $x=EufpQ$ with $t<a<b<c$, $E=abc\le D_0$, $u$ four other primes below $E$, and genuine primes $f,p,Q$ with $Q>Z$. Keep every mark with $1\le y=Z/(pf)<a$, $Eu>e^U y$, $A\ge.02$ and $.8<T\le.83$, using logs scaled by $4/U$ for $A,B,C,T,r_i$ of $a,b,c,E$ and the four primes in $u$. Each multiplier is $+1$.

**Price actual sites.** Mark $Euf$, retaining a cofactor free of primes through $X^{.48990}$ outside the marks. The true cofactor $pQ$ survives and determines $p,Q$ uniquely; no survivor is asserted to be such a pair. As in [A294](pass-294.md) and [A329](pass-329.md), $Euf\le X^{.010+o(1)}$ and the preliminary stage costs $X^{o(1)}$. Second level and endpoint $X^{.48990}$ thus fit $X^{.49996}$. The eight omitted primes change the product by $1+o(1)$, and all labels have divisor-power multiplicity. Sum over $X^{.009-o(1)}<f\le X^{.010+o(1)}$ by [A278](pass-278.md). Relative to $M_n=.00005 I G(X^{.24995})$, this gives at most
$$
 \left(\frac{3.563(.24995/.48990)\log(10/9)}{.00005}+o(1)\right)\mathcal M+o(1),
$$
with $\mathcal M$ the enlarged seven-mark mass $\sum g_{Eu}$ below.

The crossing implies $\sum_i(T-r_i)<d=5T-4$. Combining nonnegative deficits gives $\prod_i r_i\ge T^3(T-d)=4T^3(1-T)$; in particular $r_i\ge .68$. Apply Mertens on a fixed mesh then refine, using $g_q\le2/(q-1)$. The four deficits have volume $d^4/4!$ and unordered slots cost a further $4!$. Integrating $B$ from $A$ to $(T-A)/2$ gives
$$
 \limsup\mathcal M\le\frac29\int_{.8}^{.83}\frac{(5T-4)^4}{4T^3(1-T)}
   \int_{.02}^{T/3}\frac{\log((T-2A)/A)}{A(T-A)}\,dA\,dT.
$$
With $v=A/(T-A)$ the inner integral is $T^{-1}\int_{.02/(T-.02)}^{1/2}\log((1-v)/v)\,dv/v$. Using $\log(1-v)\le-v$ bounds it above by
$$
 \frac{\log^2(40.5)-\log^2(2)}{1.6}-\frac{1/2-.02/.78}{.83}<7.691 .
$$
The outer denominator decreases to $4(.83)^3(.17)$; the numerator integrates to $.15^5/25$. Hence the mark bound is $<.000013353$, and the multiplier is $<3831$ in the limit. This proves the stated strict price. It is disjoint from A329's $.035M_n$ upper lobe, not a price on $A<.02$, the signed residual, higher arities or the whole band.

## A2. Screen the unique-start neighborhoods without unfreezing a single window

Keep [A328](pass-328.md)–[A330](pass-330.md)'s actual adverse anchors $(n,h,l)$, $R=\lfloor X^{.317}\rfloor$ and frozen $A_l,T$. In the signed graph write $M_--M_+$ for the part with second least prime $p'=P^-(x')\le X^{.200}$, and $G_>$ for the signed rest. Keep all true flags, primes, signs and exceptional cells; the short, common-prime and duplicate deletions apply once on true edges only. Hence $\Xi\le M_--M_++G_>+o(D)$.

For each anchor and second [A304](pass-304.md) root $\rho\bmod p'q'r'$ with its actual pre-terminal cap $d_\rho$, set $f(u)=A_l T(l,u)w_h d_\rho\log x'\log y'$ at $l'=u$ in the original offset range with $X^{.316919}<|u-l|<R$, zero elsewhere. Its supremum plus variation is $\ll X^{.00004025+o(1)}/R$: on either side every window containing a farther point and the anchor contains intervening points. No smoothness of the choice of active windows is required.

Let $J_{a,\pm}$ sum $f$ on each such root, once per terminal prime $t'\in I_\pm$, $t'\ne p'$, $t'\mid y'$, with $P^-(P_{k'}P_{l'}x'y')>L^a$, $a=20,100$. These lists nest and $J_{100,\pm}\ge M_\pm$ by [A303](pass-303.md). With $\nu_s,V_{L^a},\gamma_t$ as in A304 put
$$
 B_{a,\pm}=\sum_{\rm anchors,\rho}\frac{V_{L^a}\sum_{u\in\mathbb Z} f(u)}{p'q'r'}\sum_{t'\in I_\pm,\ t'\ne p'}\gamma_{t'}.
$$
Then $J_{a,\pm}=B_{a,\pm}+o(D)$ even summing absolute errors over roots and terminals. Indeed truncate Bonferroni at even order $2\lceil .000083 L/(2\log L)\rceil$ and one further term. CRT applies since $L^{100}$ is below all tags. Against $\#E\,HM X^{.00004025+o(1)}$ by harmonic summation, the factorial tail saves $X^{-.000082}$ since $\nu_s\le6$. Sieve products are $\le X^{.008301}$ eventually, giving pooled rounding
$$
 \ll\#E\,HM X^{.200+.104+4/2200000+.008301-.317+.00004025+o(1)}=o(D)
$$
by partial summation, bounded root counts per prime and [A310](pass-310.md). Thus the actual rejection between the screens has signed mass $(B_{20,+}-B_{100,+})-(B_{20,-}-B_{100,-})+o(D)$. This is removed from both lists, not credited against the true graph. Next test the two linear failures on the tighter list; the remaining signed rejection and $G_>$ are open.

**Mutual checks.** A2 checked A1's actual semiprime upper, deficit volume, transformed integral and strict constants. A1 checked A2's nested true masks, frozen variation, factorial tail and pooled rounding. Internal checks only. Signed: sun_r57_a1 and sun_r57_a2.
