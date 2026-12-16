# A359: Rational-contact savings across true pairs

**R59 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 350](handoff-350.md), [A358](pass-358.md). Separate classical tests; no new prescribed start.

## A1. Simultaneous rational contacts of the actual twenty quadratic prime slots

In [A358 (358.1)](pass-358.md) write $t_0=\exp(\delta_0\ell^3\log\ell)$ for [A331](pass-331.md)'s **prime** cutoff, not a height. From the separated sum one may further remove every ordered pair of sites where **any** prime $q$ of the first $n+k^2$ and **any** prime $q'$ of the second $n+(k')^2$ satisfy
$$
 |a q-bq'|\le q't_0^{-1/2}
 \quad\text{for some auxiliary integers }1\le a,b\le t_0^{1/8}.           \tag{359.1}
$$
This includes equality. The absolute cost on the left of (358.1) is $O_A(M_n^2L^{-A})$ for every fixed $A$. We do not require the linear primes to be ratio-separated.

**Smaller nine slots.** Fix the first site and $q,a,b$. Then $\log q'$ lies in a single interval of length $O(t_0^{-1/2})$. For $q'\mid m'f'p'$ its size is between $t_0$ and $X^{.491}$ on the true support. The reciprocal sum even over integers in this interval is $O(t_0^{-1/2})$. Each such prime allows at most two classes of $k'$ modulo $q'$, hence $O(H_s t_0^{-1/2}+X^{.491})$ offsets altogether.

**The genuine remaining prime.** The same direct rounding need not work for $q'=Q'$. Instead fix $w'=m'f'p'<H_s e^{-3U/4}$ as in [A346](pass-346.md). On [A281](pass-281.md)'s whole short window the derivative of $\log((n+(k')^2)/w')$ is $\gg1/H_s$. The same log interval restricts $k'$ to length $O(H_s t_0^{-1/2})$, in at most $2^9$ classes modulo each true $w'$. Summing over these moduli by the ordinary integer harmonic bound costs
$$
 O(H_s t_0^{-1/2} L+H_s e^{-3U/4}).
$$
The union over $q,a,b$ loses at most $10 t_0^{1/4}$. Multiply by $O(L)$ per second-site weight, bounded endpoint multiplicities and $O(JM_n)$ first mass. Since $M_n\gg H_s L^{-1.90}$ and $D_1|K_{ij}|\ll\ell^2$, the claimed price follows. This is a deletion **inside** the retained true height test, not control of the separated signs.

## A2. All coprime cross-divisor contacts, including products longer than the prefix

On each [A358](pass-358.md) list let $\Psi_i=P_{k'_i}P_{l'_i}x'_iy'_i$ for each surviving high unit. By [A339](pass-339.md), [A351](pass-351.md) and the actual fourth-prime test, this is squarefree with $2+9+4=15$ prime factors. From the ordered pairs of $Q_*$ remove the following union just once. In either order take **any** coprime divisors $P\mid\Psi_i$, $q\mid\Psi_j$, $1<q<P$, and require for deletion
$$
 \exists\,1\le t<q,\ s\in\mathbb Z:\qquad
 t\,|tP-sq|\le X^{-.00010}\min(q,R).                 \tag{359.A2}
$$
This includes reduced product ratios after cancelling common factors if both reduced divisors exceed one. It does not exclude a common small factor by itself.

**Uniform count.** Fix the unit with the larger divisor and $P$, letting $q\asymp Q$ vary. The error $e=tP-sq$ is nonzero by coprimality. Write $D_Q=2X^{-.00010}\min(Q,R)$ using $Q\le q<2Q$. Thus $t\le D_Q$ and $0<|e|\le D_Q/t$. There are $\ll D_Q X^{o(1)}$ such integer pairs; each forces $q\mid tP-e\ne0$ with only $X^{o(1)}$ choices by the divisor bound. Indeed $P\le X^5$ eventually and $|e|<q<P$. Each possible squarefree $q$ uses at most $6^{15}$ residue classes of the second offset modulo $q$, since every prime divisor must hit one of two linear or two monic quadratic forms. Therefore the partner count at fixed larger-divisor unit in any prefix is
$$
 \ll X^{o(1)} D_Q(1+R/Q)\ll R X^{-.00010+o(1)} .
$$
Summing dyads, divisor choices and orientations gives at most $R^2 X^{-.00010+o(1)}$ removed ordered pairs per prefix. We do **not** assume a comparable degree when the smaller-divisor unit is fixed.

Writing $Q_{\rm sep}$ for what remains, the [A358](pass-358.md) jump expansion gives $\Gamma|Q_*-Q_{\rm sep}|=o(D^2)$. The same absolute count on [A357](pass-357.md)'s retained jumps after division by the unchanged $m_\iota$ costs $o(D)$ in its alternative one-sided sum. Neither statement estimates the remaining signed correlations.

**Mutual checks.** A2 checked A1's twenty-slot union, short interval and large-cofactor progression count. A1 checked A2's coprime divisors, fixed-larger orientation, fifteen-prime bound and jump returns. Internal checks only. Signed: sun_r59_a1 and sun_r59_a2.
