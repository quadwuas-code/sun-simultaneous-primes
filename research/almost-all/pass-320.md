# A320: A signed coefficient norm and aligned distant-pair energy

**R55 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 310](handoff-310.md), [A319](pass-319.md). Separate classical comparisons; no new prescribed start.

## A1. A small norm for the actual signed coefficients, not for the input

Retain [A310](pass-310.md)'s short guards and [A319](pass-319.md)'s exact $B'_r,D_\diamond,J,h$. Write $\mathcal S=\{R<r\le D_\diamond:r\ \text{squarefree},\ B'_r\ne0\}$. Then
$$
 \sum_{\mathcal S}|B'_r|^2/r\ll U J^4,\qquad
 |L_9+R_{10}|\ll \sqrt U J^2
       \left(\sum_{\mathcal S}|U_r f(n)|^2/r\right)^{1/2}+o(M_n).
 \tag{320.1}
$$
In particular no fixed positive power of $L$ is required in the coefficient loss. The second estimate uses the **unmodified** linear prime input in [A318](pass-318.md), not the masked input in [A317](pass-317.md).

**Signed low factors.** Split the triple label by $T\le\log E<2T$ for dyadic $T$. Set $r_T=\prod_{p\mid r,\ p\le e^{2T}}p$, $y=\log(r_T)/T$, $m=\omega(r_T)$ and $b_T$ the number of those primes with $\log p\ge T/3$. For any contribution to $B'_r$ from $E$, split $r=r_< r_>$ at $E$, so $r_>\mid d$ and $r_T\ge r/Z$. In the sum at $ru=Edve$ write
$$
 u=j u_0 u_1,\qquad j=E/(E,r),
$$
where $u_0$ uses primes below $E$ not dividing $rE$ and $u_1$ uses primes above $E$. Then $d=r_>u_1$, so $u_1\le Z/r_>\le r_T$ and the absolute $\rho_{u_1}/u_1$ mass is $\ll(1+y)^2$ by Mertens. For fixed $r,E,u_1$ the factors $e,v$ are uniquely assigned by size and the free low sum has sign $\mu(u_0)$ up to a common sign. If $m\le h/2$, **every** $u_0$ with $\omega(u_0)\le h/2$ fits the remaining cuts: $\omega(ve)\le h$, $Edv\le ZE^{1+h}$. Thus the sum in $u_0$ differs from $\prod_{p<E,\ p\nmid rE}(1-\rho_p/p)$ by at most $L^{-\kappa/2+o(1)}$ by the factorial tail with prime mass $O(J)$. There is no independent $ru$ cutoff to impose: $D_\diamond$ follows from those cuts. For $m>h/2$ use absolute mass $\ll T^2$ instead.

The missing triple factors cost $\sum_E\rho_j/j\ll(J+m)^2(1+b_T)$: each factor already in $r$ has unit cost, the others cost at most $2/p$, and the largest has log in $[T/3,2T]$. Hence, using $|A_{Z/d}(E)|\le8$, the part of $B'_r$ in this band is
$$
 \ll 1_{r_T\ge r/Z}(1+y)^2(J+m)^2(1+b_T)(1+T^2 1_{m>h/2}).
$$

**Square and sum.** On $Re^{aT}<r\le Re^{(a+1)T}$, $a\ge0$ integral, the support gives $y\ge a$, hence $(1+y)^4\ll e^{y-a/2}$. The sum of $e^y(J+m)^4(1+b_T)^2/r$ on this interval is $\ll T J^4$. Indeed expand in nonnegative divisor indicators; multiples of $d$ have harmonic mass $\ll T/d$. This majorizes the sum by $O(T)$ times the independent calculation with inclusion probabilities $1/p$, **for coefficients only**. The exponential normalizer is bounded since $\sum_{p\le e^{2T}}(p^{1/T}-1)/p\ll1$ by Mertens. The tilted prime probabilities are $\ll1/p$, giving fixed moments of $m$ of order at most the corresponding power of $J$ and bounded moments of $b_T$ by factorial expansion. Inserting $2^m$ costs at most $e^{O(J)}$, so $T^4 2^{-h/2}$ absorbs the exceptional part. Sum over $a$: the band norm is $\ll\sqrt T J^2$. The triangle inequality and $\sum_T\sqrt T\ll\sqrt U$ prove (320.1).

**Actual stop.** If the two other prices $T_{\rm out}\le .02916M_n$ and $C\le .8848M_n$ hold, survival still forces $L_9+R_{10}\ge(.52094-o(1))M_n$ by A310, thus input energy $\gg M_n^2/(U J^4)$ on $\mathcal S$. A little-oh there would pay even the $.0208M_n$ joint price. [A280](pass-280.md) only tests through $R$; none of this gives the energy upper, the sign, the other prices (including $F_\delta$ where required), an isolated nine-factor upper or a prescribed pair.

## A2. Only the aligned parts of critical modes on distant true pairs

Use [A318](pass-318.md)'s nonempty physical groups. As in [A310](pass-310.md) keep **all** distorted and off-profile cells on the unresolved A011-deficient set ($2X$ only by its own test), $G_n\le2\lambda C_n$. Both linear primes remain genuine; $W$ keeps the ordered lag, first least prime, actual negative net mark, unflagged tests and second $\Omega(y)=4$ with $q,r$ marked. Thus an actual terminal hit forces the genuine fourth prime. No moving-start discriminant, new prime hypothesis or unweighted rough replacement enters.

For each adverse split $t\in I_-$ keep **only** roots $\rho$ attained by some $l$ with $W(l)>0$ in this group. This preserves its entire adverse mass. Let $a_i'$ sum the number of these roots divided by $t$, so $a_i'\le a_i$ in [A319](pass-319.md). Drop $a_i'=0$ groups for an upper. For $r_i=b_i/a_i'<2.9999$ keep the exact signed contribution $\Xi_{\rm ex}^\dagger$. On the rest take
$$
 \theta_i=\min(1,(\sqrt{1+r_i}-1)^{-1}),\qquad d_i=\theta_i b_i-a_i'>0.
$$
Discount the favorable **subtraction** by $\theta_i$, an upper by positivity. Write $C^\dagger_{ita}$ for $\sum_\rho e_t(-a\rho)$ on the retained adverse roots and $-\theta_i C_t(a)$ on all favorable ones. Use A318's amplitude set $\mathcal A_i$; both discarded ends still cost $o(D)$ jointly since $|C^\dagger_{ita}|\le2$, even after data-dependent choices.

On $(t,a)\in\mathcal A_i$ with $\Re Z_{ita}>0$, $Z_{ita}=C^\dagger_{ita} A_i(a/t)$, put $m_{ita}=(\Re Z_{ita}/|Z_{ita}|)^2$; elsewhere put $m_{ita}=0$. Define $L_i=\sum_{m_{ita}>0}|C^\dagger_{ita}|^2/t^2$, $c_i=L_i/(4d_i)$. Parseval for the retained roots gives
$$
 c_i\le\frac{1+\theta_i^2r_i}{4(\theta_i r_i-1)}\le .50002 .
$$
Indeed the minimizing discount for this upper solves $r_i\theta^2-2\theta-1=0$ capped at one: the bound is $\theta_i/2$ for $r_i\ge3$ and at most $.50001251$ otherwise. After the cuts the normalized contribution is bounded by
$$
 -d_i\delta_i+\sqrt{L_i\sum_{t,a}m_{ita}|A_i(a/t)|^2}
 \le \frac{c_i}{\delta_i}\sum_{t,a}m_{ita}|A_i(a/t)|^2
$$
by discarding negative real terms, Cauchy and completing a square.

Consequently with $J,j,B_i$ from A319 and sum over the discounted groups,
$$
 \Xi\le\Xi_{\rm ex}^\dagger+\mathcal F^\dagger+o(D),\qquad
 \mathcal F^\dagger=\sum_i\frac{c_i}{N_i\delta_i}
 \sum_{|j-j'|>B_i}W_jW_{j'}\sum_{t,a\ne0}m_{ita}e_t(aJ(j-j')) .
 \tag{320.A2}
$$
Conjugate symmetry makes the kernel real. Freeze all multipliers before cutting distances. The block Gram norm in A319 cannot increase under $0\le m_{ita}\le1$ on frequency columns, so the same phase twists pay the sharp near mask. On the same originally regular groups this test costs no more up to $o(D)$, comparing the energies **before** the near deletion; no pointwise ordering of signed long pairs is asserted.

**Exact stop.** The joint upper $\Xi_{\rm ex}^\dagger+\mathcal F^\dagger\le .0000247D$ would suffice for $\Xi\le .0000248D+2\mathcal E$ since $\mathcal E=o(D)$; neither this new test nor (310.A2) is proved. Only on success would $T\ge-.000025D$ feed the sufficient prices $S_1-T\ge-.000225D$ and $S_{\rm marks}-S_1\ge K\lambda F-S_0-.00225D$. The native test remains $S_{\rm marks}\ge K\lambda F-S_0-.0025D$ with the independent flags and factor four. No prescribed-start conclusion.

**Receipt gate.** Both seats independently replayed [A311](pass-311.md) through [A319](pass-319.md) at [the ninth tip](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/76842d06f0afbf1d54b665e986f632a490e470af): nine direct sole additions, exact approved live/pinned bytes (56,587 bytes; 502 LF), unchanged Council 310 and frozen [XR022](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/ef49fa364e6a949ed34d1d16fda07b33b44937e5) head. Remote checks only. Replay this addition after publication, then stop for separate Council 320 authorization; no 321.

**Mutual checks.** A2 checked A1's low-label completion, cutoff compatibility, harmonic moment and exact input fee. A1 checked A2's occupied-root preservation, discount, angular contraction, long-pair comparison and rejection margin. Internal checks only. Signed: sun_r55_a1 and sun_r55_a2.
