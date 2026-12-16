# A360: The two remaining one-sided separated tests

**R59 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 350](handoff-350.md), [A359](pass-359.md). Separate classical tests and notation, including two different $Q_{\rm sep}$; no new prescribed start.

## A1. A one-sided separated test without the Cauchy loss

Keep [A358](pass-358.md)'s true atoms $i$, their actual intervals $I_i$, and exactly the ordered distinct-site pair mask $\mathcal P$ remaining after [A359](pass-359.md). Put
$$
 b_i=1+\frac{\tau_i}{\pi}\int_{I_i}
       \operatorname{sinc}^2(\epsilon t/2)\sin(tz_i)\,\frac{dt}t,\qquad
 W_*=\sum_i w_i,\qquad
 Q_{\rm sep}=\sum_{(i,j)\in\mathcal P} w_iw_j b_i b_j .
$$
These integrals use the individual intervals, **not** the common-height kernel in (358.1). Then
$$
 \sum_{\rm actual} a_kK_m(s)
  =\mathcal J(|t|\le4/U)+\sqrt{Q_{\rm sep}}-W_*+o(M_n).             \tag{360.1}
$$
Indeed $0\le b_i\le2$. Up to $1/|z_i|$ the sine integral before normalization costs at most one, and above it partial integration with the decreasing multiplier costs at most two. The phase is nonzero by (357.1). The entire ordered square of $\sum_i w_i b_i$ differs from $Q_{\rm sep}$ by $o(M_n^2)$: same-site and near-phase deletions in A358 apply without $D_1|K_{ij}|$ since the discarded weight alone is $o(M_n^2)$ by its proof, and (359.1) likewise. Nonnegative square roots thus differ by $o(M_n)$ even if no atoms remain. Subtract the exact $W_*$ and use (355.1) with [A356](pass-356.md)'s sharp truncation and [A357](pass-357.md)'s integrated deletions.

**Open stop.** A sufficient actual test on [A331](pass-331.md)'s guarded rows is now
$$
 Q_{\rm sep}\ \stackrel{?}{\le}\ (W_*+.0098 M_n+.86H)^2.
$$
The unit shift encodes the original sign; this is a reduction, not a new pair-density law or a bound for the square. Unlike (358.1) the test does not penalize a large favorable middle integral. The completed $.0099M_n$ bound, the distinct $.0100M_n$ remainder, $.02916 M_n$ exterior and $.8848M_n$ composite bill including $F_\delta$ stay open. No high-by-long or every-start conclusion.

## A2. A direct one-sided test using the signs of the real prefixes

Let $P_\iota^*$ be [A357](pass-357.md)'s ordered signed pair count after [A359](pass-359.md)'s additional deletion. As in [A358](pass-358.md), use **all** jumps on the original frozen windows with genuine flags, profiled or not. Then
$$
 \mathscr U=
 \sum_\iota\omega_\iota\,\operatorname{sgn}(d_v)
                   \sqrt{(P_\iota^*)_+}+o(D),                       \tag{360.A2}
$$
where $d_v$ is the actual [A354](pass-354.md) prefix difference after [A353](pass-353.md), before the anchor-contact cut, and $\operatorname{sgn}(0)=0$.

Indeed uniformly even at small net,
$$
 |P_\iota^*-m_\iota^2|\ll R^2X^{-.00010+o(1)},\qquad
 |m_\iota-d_v|\ll R X^{-.000050+o(1)}
$$
by the two ordered-pair counts and [A356](pass-356.md). Since $|\sqrt{x_+}-\sqrt y|\le\sqrt{|x-y|}$ for $y\ge0$, the signed root in (360.A2) differs from $d_v$ by $O(RX^{-.000050+o(1)})$ per jump. Its aggregate error is $o(D)$ by A358's $\Gamma$ bound and [A271](pass-271.md). This eliminates the size denominator without converting the test into a two-sided requirement. It does **not** eliminate the unknown sign.

The original high-layer comparison needs an upper on the displayed signed sum of $.00000009D$ with the indicated negligible errors. Alternatively the stronger $\Gamma Q_{\rm sep}\le(.00000008D)^2$ would suffice. Neither bound follows: inside each [A355](pass-355.md) retained large jump $P_\iota^*=m_\iota^2(1+o(1))>0$, irrespective of the sign of $d_v$. The open comparison still concerns the actual signed aggregate across jumps, not just removal of equal or neighboring factors.

Keep the independent $.00000040D$ on all other narrow units, hence a sufficient combined $.00000050D$ with slack **if proved**, and the separate $.0000242D$ wider complement. Keep [A310](pass-310.md)'s original $\mathcal E$ once with its sign, both other native allocations on $S_1-T$ and $S_{\rm marks}-S_1$, factor four and flagged return. No C134, strict high-by-long or every-start conclusion.

**Receipt gate and stop.** Before this file both workers independently replayed [A351](pass-351.md) through [A359](pass-359.md) at [the ninth tip](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/3416fbde37a500b54f4cd21b34743f3eb99720a6): nine direct sole additions, nine ahead and zero behind [Council 350](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/398ee4b78ad010b4fa3641c6b74c4013791963df), unchanged handoff, live and pinned bodies matching 36,358 UTF-8 bytes and 384 LF. GitHub only. Independently replay all ten after publication, then stop for separate Council 360 authorization. No 361.

**Mutual checks.** A2 checked A1's shifted integral, nonnegativity, pair deletions and original sign. A1 checked A2's square-root error, mask restoration, sign and independent ledgers. Internal checks only. Signed: sun_r59_a1 and sun_r59_a2.
