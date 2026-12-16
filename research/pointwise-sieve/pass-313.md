# B313: Fixed-root reciprocal sparsity and exact terminal cancellation

**R55 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 310](handoff-310.md). Separate classical tests; no cross-credit.

## B1. A larger fixed-slope deletion from the actual reciprocal products

In [B312 (250)](pass-312.md) hold the first label, $v'$ and external data as there. For each $h,c'$ the genuine additive factor is a character of the unit
\[
                 \xi=h/(zz')\bmod P .
\]
At each $p\mid P$ its multiplier is $(a+b)(P/p)W^2$. This is a unit: the two slopes have the same nonzero numerator, and $A_i+A_{i'}\ll X^{.0763+o(1)}<p$ by [B292](pass-292.md). On the exact weighted list, **any** set of at most $X^{.2622}$ values of $\xi$ per $h,c'$ can be removed at absolute cost
\[
                         \ll X^{-.0014+o(1)} .                    \tag{252}
\]
The set may even vary with $j$ but not with $f,t$. In particular it can contain all rational residues with numerator and denominator of absolute value $\le X^{.1310}$ (in either sign), or the inverse image of a short list under the actual additive multiplier. This is one union budget, not separate payments.

Indeed $P\ge X^{.4456-o(1)}$ by [B300 (227)](pass-300.md), $R\ll X^{.2985+o(1)}$ by [B302](pass-302.md), and $|z|,|z'|\ll X^{.2998+o(1)}$ by (250). At fixed $h,j,c'$ and fixed $\xi$, the nonzero integer $zz'$ has one prescribed residue and hence $\ll X^{.5996-.4456+o(1)}$ possible lifts. Each such integer gives at most a divisor cost in ordered signed pairs. Crucially,
\[
                 f=(z-z')/(Wh),\qquad t=z-fWj
\]
are then **unique**. Count only admissible $f,t$; there is no need to treat $f$ as an independent weight on a full residue field. Thus a single value contributes at most
$X^{.1540+o(1)}/(F\sqrt P)\le X^{-.2636+o(1)}$
after summing $c',h,j$, even when that value is chosen separately for each of them. Here use $F\ge X^{.1948-o(1)}$, both unchanged subpower coefficient weights, $D(t)\le1$, bounded clean kernels and $\sum_{h,j}|a_j^w a_{j-h}^w|\ll\log^2P$. The half-window and $T=P/Z_d$ are fixed before varying $f$. This proves (252), improving on paying only $\sqrt P X^{-s_*}$ individual modes by absolute size at a fixed $f$.

This uses [C310](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/dbb966c9925e5df869072ffad9c3e87de2f8ed3a/research/factor-geometry/pass-310.md)'s discipline of keeping the actual same labels, not its conditional frame estimates. The expansion prior to the deletion still includes both kernels, all endpoint weights and the signs. On the remaining values one must bound the signed sum, not merely count reciprocal residues; the full $s_*$ saving is not established.

## B2. An exact terminal packet on both profiles, with the physical mark restored

Keep [B305 (237)](pass-305.md) on its actual stipulated bins, including ordinary profiles. In this test take any $3\le z\le X^{.0002}$, $M=\prod_{2<p\le z}p$, $g=(Q,M)$ and $c_e=A_e(q_e)/(LV_D\log q_e)$. Write its odd squarefree cofactor divisor as $ts$, with $(t,eM)=1$, $s\mid M$. Consider precisely the terminal packet
$1<R=q_e/t\le z$, taking every $s$ and every $r\mid e$; $s\ge R$ automatically gives zero. Its signed contribution in (237) is exactly
\[
 \sum_e c_e\,\mathcal L_I^0\!\left[
 1_{e\mid Q}
 \sum_{\substack{t\ {\rm odd\ squarefree}\\(t,eM)=1,\ 1<q_e/t\le z}}
 \mu(t)U_t[Q]\,K_g(q_e/t)\right],\qquad
 K_g(R)=\sum_{u\mid g}\mu(u)\log_+(R/u).                          \tag{253}
\]
Here $t\gg X^{1.1093-.0002}>X^{1.109}$ eventually, so $rts$ always exceeds the actual prefix depth and misses both [B310](pass-310.md) priced sectors and [B312](pass-312.md)'s self packet. The whole $r$ sum therefore restores $1_{e\mid Q}$ by $\sum_{r\mid e}f_{e/r}U_r[Q]$ without guessing a single root count.

For any $R$ the finite identity behind the remaining sum is
\[
 \sum_{s\mid M}\mu(s)U_s[Q]W_{ts}(R/s)
   =\sum_{u\mid g}\mu(u)W_{tM}(R/u).
\]
Indeed split the summation index of $W_{ts}$ into a divisor $j$ of $M$ coprime to $s$ and a part coprime to $tM$. For $u=sj$ the coefficient is $\mu(u)\sum_{s\mid u}U_s[Q]f_{u/s}=\mu(u)1_{u\mid Q}$. For $R\le z$, only the unit term in $W_{tM}$ survives. This uses neither [B306](pass-306.md)'s small-kernel limit nor a fictitious Euler product on the terminal range.

In particular at $g\le R$, $K_g(R)$ equals $\log R$ for $g=1$, $\log p$ for $g=p$ prime and **zero** for every $g$ with at least two distinct prime factors, by the full Möbius sum. This is a real cancellation across incidences on each such site. For $g>R$ the clipping is essential: if $g=pq$ with $p,q>R$, the answer is $\log R$. As in [A310](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/4af76c39ed295ca549ad37364d1a3d985dc95a19/research/almost-all/pass-310.md), recover all moving divisor roles before taking absolute values; its short-row prices do not transfer. Neither the clipped terminal sum nor its compensating remainder is bounded here.

**Mutual checks.** B2 checked the additive unit, integer lift count, multiplicity and exponent ledger. B1 checked the terminal support, exact convolution, full physical mark restoration and clipped cases. Internal checks only. Signed: sun_r55_b1 and sun_r55_b2.
