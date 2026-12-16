# A363: Removing large inverse gcds and checking the physical cell budget

**R60 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 360](handoff-360.md), [A362](pass-362.md). Separate classical comparisons; no new prescribed start.

## A1. The large-gcd inverse tail is negligible on the true list

Let $g=(u,a_0)$ and $G_*=e^{20\ell^2}$ in [A362](pass-362.md). The part with $g\ge G_*$ costs $o(M_n)$ **absolutely**, counting all real marks and both signs.

Indeed $g=(u,c_0)$ since $v$ is a unit. On one dyad $V\le Q<2V$ put $C_0=\sqrt{X/V}$. At fixed $u\ll\sqrt V$ the nonzero multiples $c_0$ give $O(C_0/g)$ possibilities with no additive one. For each, $c_0v\equiv a_0\bmod u$ admits one class modulo $u/g$, hence $O(g)$ possibilities in $|v|<u$. Each fixes the remaining data, if admissible. Counting $u$ by multiples gives
$$
 \#\{\text{such sites in this dyad}\}
 \ll C_0\sqrt V\sum_{\substack{g\mid a_0\\g\ge G_*}}\frac1g.
$$
For $\alpha=1/\ell$ the divisor sum is bounded by
$$
 G_*^{-\alpha}\prod_{r\mid a_0,\ r\ {\rm prime}}(1-r^{-1+\alpha})^{-1}
 \ll L^{-20}\ell^{O(1)}.
$$
For $r\le L^2$ use $r^\alpha\le e^2$, Mertens and a bounded sum of quadratic errors; the $O(L)$ larger factors contribute $O(L^{-1})$ to the logarithm. Here $L=\log X$.

There are $O(U)$ dyads by [A361](pass-361.md), since $w>H_s e^{-U}$. Restore $a_k\ll L$, overlap at most two and $M_n\gg H_s L^{-1.90}$ by [A280](pass-280.md) and [A331](pass-331.md). This proves the claim without assuming independence of the flags. For $g<G_*$ the incomplete inverse is still weighted by the entire factorization and actual linear prime.

## A2. Terminal root rounding fits even on the smallest transport cells

At each $(n,h)$ partition the second offsets into disjoint integer intervals of $B_H$ sites, clipping the ends to the physical lag domain. Inside one interval $J$ freeze the genuine least prime $p'$, smallest companion $a_1$, $q',r'$, a joint root modulo $b=p'a_1q'r'$ of $p'a_1\mid x',\ q'r'\mid y'$, and a layer $18\le j\le21$. Call this a base cell. Keep [A361](pass-361.md)'s exact masks. Every true unit has one base cell, with at most sixteen roots for each tuple of tags. These primes are distinct. By [A352](pass-352.md) an eligible complementary five give $a_1^5\ll X^{.52402}$, hence $a_1\ll X^{.104804}$; also $p'<X^{.104805}$.

A terminal column $i$ fixes a prime $t'\in I_\pm$ of [A298](pass-298.md), distinct from the tags, and one root of $y'$ modulo $t'$. Its bare length and genuine count satisfy
$$
 N_i=\frac{|J|}{bt'}+O(1),\qquad 0\le C_i\le N_i .
$$
This is CRT including ramified roots, followed by **all** true tests at each actual offset, not a replacement of $C_i$ by a density. A bare site need not have the declared least prime, companion, layer, linear primes or prime fourth cofactor. Count a true site only at its unique terminal column.

Even an arbitrary loss of up to $X^{.0032}$ genuine copies **per column** costs $o(D)$ absolutely. Indeed $t'\le X^{.104}$ and $.104805+.104804+4/2200000+.104<.313611$, so there are $O(\#E\,H(M/B_H)X^{.313611})$ columns across all cells. Weights are $O(L^2)$, and $.52501-.316950+.313611+.0032=.524871<.52497$ by [A271](pass-271.md). In particular sparse columns up to this threshold can be paid, but the true denser columns retain their signs. No adverse-to-favorable comparison follows from the bare lengths.

**Mutual checks.** A2 checked A1's nonzero multiples, congruence count, divisor tail and restoration. A1 checked A2's distinct tags, smallest companion bound, terminal columns and native exponent. Internal checks only. Signed: sun_r60_a1 and sun_r60_a2.
