# A175: Small conductors and four rough squarefree factors

## A1. Pay every small ordinary conductor, with prime powers allowed

Let $\Pi_s$ retain all nonprincipal waves of primitive conductor $c\le Y^{.002}$ on the [Council 170](handoff-170.md) strip, at all its denominators. We obtain **classically**
$$
 \boxed{\displaystyle \sum_D\mathcal T_D((\Pi_s\widehat f)^\vee)^4
                   \ll L^{.99+o(1)}=o(L).}                           \tag{1}
$$
This is additional to [A172](pass-172.md) and [A173](pass-173.md). All cuts in that council are retained, including both norm floors. The point is that the least-prime pairing of [A166](pass-166.md) can be used **inside** the three-corner argument, even at rapidly moving real frequencies. No fixed zero-free strip is assumed.

Fix $\chi$ as in [A174](pass-174.md) and put $A=A_\chi+Y^{-.005}$. Write $F(P)$ for the sum of (1a) there over squarefree $R_0<r\le R_1$, $(r,c)=1$, with $R_1=Y^{1/3}/c$, $R_0=R_1/L^{A_0}$ for the fixed strip parameter $A_0>0$. All $o(1)$ exponents below are uniform in $\chi$.

### Energy on the original plane

With $P=P(ab)$ and the sum over actual pairs in the sharp tests, we have
$$
                 \sum_{D,a,b}|F(P)|^2\ll A^2Y L^{-3+o(1)}.           \tag{1a}
$$
Drop $|\overline{\chi(P)}|\le1$ as a common factor, paying $c/\varphi(c)=L^{o(1)}$. Use [A168](pass-168.md)'s bounded product multiplicity, smooth compact majorant of the product box (within $.5<P/Y<3$), and its thinned norm upper square on the single plane. At frozen $s=P/Y$, the complete square mean before this norm mask is bounded by
$$
 \sum_{R_0<r\le R_1}^{\rm squarefree}
 \frac1{\varphi(r)}\left|\sum_{e\mid r}\mu(r/e)C_{e,\chi}(s)\right|^2
                  \ll A^2 L^{-2+o(1)}
$$
by Ramanujan orthogonality, the $O(1)$ rough marks per $r$ and the $O(1+\log(R_1/R_0))$ reciprocal totient mass. The thinned mask costs an additional $O(1/L)$ independently of those divisibilities.

For the transfer with the full real bandwidth, the integrated absolute amplitude per reduced center is $\ll V/\varphi(r)$ by the trivial $j$ count of A174. The sum of their squares is $\le Y^{.024+o(1)}$. As in A168, for a norm-square Fourier mode of denominator $d\le Y^{.0008}$, nonzero differences $|\alpha|\asymp\rho\le Y^{-.486}$ have $\rho\gg Y^{-2/3}/d$ and $O(1+\rho Y^{2/3})$ neighbors either way. At fixed real frequencies the partial summation loss is at most $Y^{.0125}$ as in [A161](pass-161.md). Thus the error per mode and dyad divided by $Y$ is
$$
 \ll Y^{.024+.0125+o(1)}(1+\rho Y^{2/3})
              (d\sqrt\rho+Y^{-1/2}/\sqrt\rho)\ll Y^{-.024}.
$$
Larger differences and the zero-frequency lattice error are negligible to arbitrary powers as there. The $Y^{.0008}$ terms of Fourier cost $\le d^2$ and divisor-size weights leave $O(Y^{-.02})$, absorbed since $A\ge Y^{-.005}$. This proves (1a).

### Pairing with a moving least prime

Put $p=P^-(P)$, $H(P)=1+\log p$, $J_*=\exp((\log L)^3)$ and let $\Delta$ be [A169](pass-169.md)'s log-unit divisor concentration. We claim
$$
 |F(P)|\ll A L^{-1+o(1)} H(P)\Delta(\operatorname{rad}P).             \tag{1b}
$$
Ignore $P$ not coprime to $c$ since then $F(P)=0$. Open the Ramanujan sums exactly as in A166 with $R_0,R_1$ replacing $Q_0,Q_1$, $C_{eh,\chi}$ replacing $C_{eh}$, and every summed factor coprime to $c$, so $c$ is included in the exclusion index of $H_l$ there. These restrictions preserve the pairing for $p<Y^{.042}$. Each difference of $H_l$ at arguments in ratio $L^{A_0}$ costs $L^{o(1)}$ by absolute harmonic summation with $t/\varphi(t)\ll\log L$.

For $p<Y^{.042}$ delete $pmh\le R_0/J_*$ in that paired formula. Uniformly in all these indices its bracket is $O_N(L^{-N})$ for every fixed $N$. Indeed with $\alpha=1/\log L$ the convolution in A166 has $\sum |g(n)|n^\alpha\ll(\log L)^C$ even for $l=cpmh$: away from $l$ the correction is absolutely summable and $\sum_{r\mid l,\ r\ {\rm prime}}r^{-1+\alpha}\ll\log\log L$ by splitting at $L^2$. Thus for $x\ge J_*$ the affine approximation in $\log x$ has error $\ll(\log L)^C x^{-\alpha/2}$ by harmonic summation and extension of the coefficients (bound the discarded log by $O(\alpha^{-1}n^{\alpha/2})$). Its affine part cancels as in A166.

For $h=1$ the remaining $m\mid\operatorname{rad}P$ lie in
$$
                 R_0/(pJ_*)<m\le R_1,                               \tag{1c}
$$
hence number at most $L^{o(1)}H(P)\Delta(\operatorname{rad}P)$. For $h>1$ and fixed $m$ the same log width applies to $h$; these $h$ are rough and at least $Y^{.042}$. Their reciprocal totient mass is $\ll L^{-1+o(1)}H(P)$ by the rough count on each dyad of [A167](pass-167.md). As $m/\varphi(m)=L^{o(1)}$, the total off (1c), including deleted terms, costs
$$
         \ll A L^{-2+o(1)} H(P)\,2^{\omega(P)}                      \tag{1d}
$$
when no divisor in (1c) exists. The deleted terms here use the bounded reciprocal mass over **all** rough $h$ and $N$ large. Since $2^{\omega(P)}\ll L\Delta(\operatorname{rad}P)$, these same estimates give (1b) everywhere for small $p$. For $p\ge Y^{.042}$ use the unpaired absolute bound $A L^{-1+o(1)}2^{\omega(P)}$ and $H(P)\gg L$.

### One economical edge

On the same pairs as (1a), the following union costs $\ll YL^{-1.02+o(1)}$:

* $p\ge\exp(L^{.02})$. Sieve the product plane against the norm zeros through $Y^{.000001}$ and also against $P=0$ up to $\exp(L^{.02})$. At odd primes the latter adds density $1/p+O(1/p^2)$ by the norm-line count in A168. The upper square of [A139](pass-139.md) with radius $Y^{.0004}$ therefore costs $L^{-1-.02+o(1)}$ by Mertens, with negligible mesh errors as in A168.
* $2^{\omega(P)}>L^{.9}$. With $Z=Y^{1/(\log L)^2}$, at least $.01\log L$ distinct primes above $Z$ already cost $O_N(YL^{-N})$: by injectivity and bounded multiplicity count integers divisible by that many such primes, using the factorial bound with reciprocal sum $O(\log\log L)$. Otherwise the primes through $Z$ number at least $1.25\log L$. Use A168's binomial moment at order $\lfloor.25\log L\rfloor$, keeping the norm sieve. The extra exponent $1-1.25+1.25\log(1.25)>.028$ suffices.
* $p<\exp(L^{.02})$ and a divisor as in (1c). Enlarge to the single strip $(R_0/(J_*\exp(L^{.02})),R_1]$. A168's support proof at these scales costs $YL^{-1.08+.02+o(1)}$: the eligible divisors have $O(L^{.02})$ dyads, stay above $Y^{.32}$ and below $Y^{.34}$, and the extra Bonferroni moduli are $Y^{o(1)}$.

On this union Cauchy with (1a) gives first moment $\ll AY L^{-2.01+o(1)}$. Off it, (1d) costs at most $AL^{-1.08+o(1)}$ per point and there are $\ll Y/L$ pairs by the norm sieve. Thus
$$
                \sum_{D,a,b}|F(P)|\ll AY L^{-2.01+o(1)}.             \tag{1e}
$$

### Three matching corners

The classical three-corner bound [A169 (1a)](pass-169.md) stays $\ll Y L^{-2+o(1)}$ when each $\Delta(\operatorname{rad}P_i)$ is multiplied by $H(P_i)$. Indeed its exceptional-set removal allows the extra $O(L^3)$. In its small-prime list calculation sort each $\log P^-(P_i)$ in dyads $[G_i,2G_i)$, including $[0,2)$ for $G_i=1$. Only $L^{o(1)}$ choices occur. If $G_i>\log Z$ for **that pass's** $Z$, its list is empty of primes, and $G_i\ll L$ suffices. Otherwise its unshared integer $m_i$ has no prime below $\exp(G_i)$ (use no restriction for $G_i=1$). For $1<G\le\log Z$,
$$
 G\sum_{\substack{m\le Y\\P^-(m)\ge e^G}}\frac{\Delta(m)}m
      \ll\sum_{n\le Y^2}\frac{\Delta(n)}n\ll L^{1+o(1)}.
$$
Indeed multiply $m$ by all integers $v<e^G$ with harmonic mass $\gg G$; $mv$ determines $m,v$ by the prime cutoff, and $\Delta(mv)\ge\Delta(m)$. Use A169's cited divisor concentration theorem. Thus all three $G_i$ are paid before dropping the remaining restrictions, leaving the same convergent shared-prime sum and sieve density.

Apply (1b) at those three corners and (1e) at the first. The normalized fourth sum for $F$ is
$$
 \ll A^4 L^{8-2.01-3-2+o(1)}=A^4 L^{.99+o(1)}.
$$
Use the triangle inequality for the fourth norm over dyads and characters; $\sum_\chi A\ll\log L$ by A174. Restore the combined input smoothing and repeated-lift errors by orthogonality, injectivity and bounded multiplicity as in [A165](pass-165.md). This proves (1), not a claim about every individual dyad.

## A2. Reduce to four rough squarefree factors, still at the same shift

Keep [A174](pass-174.md)'s scales, $V_0=B^{1/3}/4$ and exact centered test. Set
$$
 T_1=X^{.238+.5\epsilon},\qquad z=\exp(L^{.8}\sqrt{\log L}),\qquad
 \rho(n)=1_{P^-(n)>z}.
$$
Let $C_{T_1}$ be the marked part of [A171](pass-171.md) with cutoff $T_1$ instead of $R$, and $Z=\Lambda-C_{T_1}$ the unmarked part. Write $Z(n)=\sum_i\sum_{ab=n,\ a,b>V_0} f_i(a)g_i(b)$ by A174's split at $T_1,V_0$, absorbing all signs. **Classically** we have
$$
 \boxed{\displaystyle
 \mathcal B(V,V)=\frac1{BD}\sum_{i,j}\sum_{\substack{h\in\mathcal H,\ ab+h=cd\\a,b,c,d>V_0\\ P^-(abcd)>z,\ \mu^2(abcd)=1}}
 W_h(ab) f_i(a)g_i(b) f_j(c)g_j(d)+o(\delta e^{-9\lambda}).}       \tag{2}
$$
The bounded list now has coefficients $\exp(o(\lambda))$ on the surviving support, not merely $X^{o(1)}$: each integer $\ll B$ with this floor has $O(\lambda/\sqrt{\log L})$ prime factors counted with multiplicity. All four variables are pairwise coprime and coprime to $h$. We are not sieving the shifts themselves.

### A short divisor polynomial buys the roughness of both legs

Take $r=\lfloor .0004\lambda/\sqrt{\log L}\rfloor$ and truncate the elementary inclusion-exclusion for $\rho$ at $r$ distinct primes, calling the result $\rho_r$. Since $z^r\le X^{.0004}$, the product $\rho_r C_{T_1}$ is an allowed [A174 (2)](pass-174.md) polynomial. In fact each new modulus is an lcm $\le z^r T_1<T$, with at most a divisor-square number of decompositions and hence a fixed divisor-power coefficient bound, absorbed by increasing the divisor order. Applying that result with $F=\Lambda$ replaces both $V$ legs by $\Lambda-\rho_r C_{T_1}$ at the error in (2).

This equals $\rho Z$ unless a small-base prime power carries $\Lambda$ or more than $r$ primes $\le z$ divide the argument. For $v=0,h$ use the measure $|A_M(x/n)|$ on $n\asymp B$. All fixed moments of our divisor bounds at $n+v$ cost $\ll(B/M)L^{O(1)}$ by A174. The first exception has measure $\ll\sqrt B L$ even without the detector. The second costs
$$
 \ll \frac BM\frac{(C\log L)^r}{r!}
       \ll \frac BM\exp(-c\lambda\sqrt{\log L})
$$
for absolute $C,c>0$. Indeed count each product $d$ of $r$ distinct such primes in the residue $n\equiv-v\bmod d$, costing $O(B/(Md)+K)\ll B/(Md)$ by $d\le X^{.0004}$, then use Mertens and Stirling. Cauchy against the fourth moments on both legs therefore pays the replacement by $\rho Z$ even after the $E=e^{10\lambda}$ shift loss.

### Delete the remaining repeated primes

For $z<p\le X^{.1}$ the same progression calculation bounds the measure with $p^2\mid n+v$ by $O(B/(Mp^2))$, summed cost $O(B/(Mz))$. Above $X^{.1}$ the trivial count costs $O(B X^{-.1})$. Finally a prime common to $n,n+h$ must divide $h$, so it is $<DE$. For each fixed $h$ there are $O(L)$ such candidates above $z$; the same progression estimate for $p\mid n$ costs at most $O(B/(Mz))$ per candidate. All these losses are negligible even against the absolute expansions by the preceding moment argument, since $\tau_{10}*\tau_{10}=\tau_{20}$. This proves (2). Thus imposing the squarefree and coprimality restrictions, or dropping them again while retaining the four separate roughness restrictions, is harmless at this precision. Cancellation in the remaining sum is not proved.

**Mutual checks.** A2 checked the complete energy, sharp bandwidth losses, coprimality correction, economical edge and least-prime weighted three-corner estimate. A1 checked the marked cutoff and lcm budget, truncated inclusion-exclusion, weighted moments, square and common-prime removals and surviving coefficients. Signed: sun_r33_a1 and sun_r33_a2.

**Milestone 50/100 (+0).** The small-conductor projection is paid, not the full spectrum. A2 removes small factors and repeated primes, not the resulting signed correlation. No every-start pair is proved.
