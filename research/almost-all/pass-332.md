# A332: A joint physical prefix price and the actual linear rejection

**R57 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 330](handoff-330.md), [A331](pass-331.md). Separate classical comparisons; no new prescribed start.

## A1. Both positive lobes together on the near-complete prefix, with every negative retained

Use [A331](pass-331.md)'s guards and the full ten-factor part of [A328 (328.1)](pass-328.md). For $m=Eu$ take **all** marks with $m>e^Ubc$, not just $y\ge bc$. Write $P_0,P_1,N$ for their true $a_k$ sums on $1\le y<a$, $bc\le y<E$, and the two negative intervals $b\le y<ab$, $c\le y<ac$ respectively, counting negative overlap twice. Always keep $y<m e^{-U}$ and every original condition. The signed price is
$$
 P_0+P_1-N<.0349M_n-N,\qquad 0\le N<.0698M_n .
$$
This **replaces** [A329](pass-329.md)'s upper-lobe price. Every upper-lobe mark is included by the strict crossing. No lower for $N$ is inferred.

Indeed $au>e^U$ independently of $y$, and every prime $q\mid u$ exceeds $e^U/(aE^3)>bc$. Thus $qab>e^Ub/E^3>D_0$, so the triple is the only eligible triple here. For fixed $k,E,u,f$ the cofactor $pQ$ admits only one ordering $p<Q$ with $Q>Z>p$. Both positive ranges are disjoint, with multiplier one; bound their **union** by the same survivor count as A329. This count already forgot the location of $p$ inside the band and used only $au>e^U$ in the seven small marks, not $y\ge bc$. For clarity the four deficits have sum below $A-4(1-T)$, so A329's bound $(h_4/5+(33/7)h_5/6)/90<.000009083$ applies, including its integrable $A\to0$ tail. Multiplication by $3831$ suffices. The two negative intervals together cost at most twice this same survivor count. In particular $T>12/13$ by $A\le T/3$, disjoint from A331.

After removing only A329 and A331's positives, this physical sublist of the signed residual costs $P_0-N<.0349M_n-N$, leaving $.0851M_n$ as a sufficient upper on the rest for the $.12M_n$ residual test. If using the joint price instead, do not add A329 again. Neither bound estimates the needed negative share on the complement.

## A2. Price the actual two-linear failure by three marked moments

On [A331](pass-331.md)'s tighter list let $U_\pm$ be the weighted union where at least one prime $s\in(X^{.001},X^{.00150}]$ divides $P_{k'}P_{l'}$. Every entry is rejected: both values exceed the band. Write $B_\pm=B_{100,\pm}$. Then
$$
 .482B_\pm-o(D)\le U_\pm\le .572B_\pm+o(D).                  \tag{332.A2}
$$
These inequalities also hold on subcollections of whole anchor/second-root/terminal labels, charging one pooled absolute error.

Indeed $s>|h|>0$ separates the two residues. The root step is a unit since $p'\gg X^{.00198}$ by [A286](pass-286.md) and $q',r',t'$ are outside the band. For $j=1,2,3$ distinct unordered marks, A331's weighted CRT therefore multiplies the main terms by
$$
 \sum_{s_1<\cdots<s_j}\prod_i(2/s_i)
 =\lambda_*^j/j!+o(1),\qquad \lambda_*=2\log(1.5),
$$
by Mertens and $\sum_s s^{-2}=o(1)$ on the band. The factorial error stays $o(D)$ by the bounded harmonic cost, and even **three** marks give rounding
$$
 \ll\#E\,HM X^{.200+.104+4/2200000+.008301+.00450-.317+.00004025+o(1)}
 \le\#E\,HM X^{-.00015}=o(D)
$$
eventually. The first two Bonferroni terms give $.482126\ldots$ from below, the first three $.571005\ldots$ from above, proving (332.A2) with fixed slack.

On a profiled part with $B_+\ge2.9999 B_-$ this yields $U_+-U_-\ge .8739 B_- -o(D)$. For $J^\circ_\pm=J_{100,\pm}-U_\pm$ it also gives $J^\circ_+-J^\circ_-\ge .7659B_- -o(D)$ there. Keep $\mathcal L_\circ=J^\circ_+-J^\circ_-$ **exact** over all parts, not this lower bound plus a second credit. Put $F^\circ_\pm=J^\circ_\pm-M_\pm\ge0$. The actual sector test is
$$
 F^\circ_+-F^\circ_-\le\mathcal L_\circ+.0000005D,
$$
with $G_>\le.0000242D$ still separate. Neither is paid by these removals. Next isolate first least-prime failures of $x'$ and failures of the fourth prime on the surviving labels, counting intersections once.

**Mutual checks.** A2 checked A1's common survivor list, unique mark, two negative ranges, constants and no double charge. A1 checked A2's distinct linear roots, three-moment support, both signed margins and unchanged graph test. Internal checks only. Signed: sun_r57_a1 and sun_r57_a2.
