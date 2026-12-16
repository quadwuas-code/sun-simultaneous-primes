# A346: Sparse genuine prime progressions and an intersecting cap on missing layers

**R58 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 340](handoff-340.md), [A345](pass-345.md). Separate classical supports; no new prescribed start.

## A1. Pay the sparsely occupied true mixed prime progressions

Return to the **actual** completed [A342](pass-342.md) slice after the enlarged rim, on the same guards. No expanded sieve weights. Mark the full product $w=mfp$ and a root $r\bmod w$ of $n+r^2\equiv0\bmod w$. On these labels
$$
 R<w=RY/y<H_s e^{-3U/4},\qquad N_w=H_s/w>e^{3U/4}.
$$
The prime ranges recover $m,f,p$ uniquely from $w$, hence the lobe and its multiplicity. Within one such root, $k=r+jw$ must give **both** primes
$$
 n+r+jw,\qquad Q=(n+r^2)/w+2rj+wj^2.
$$
Write $C_{w,r}$ for the number of these actual sites in the short window passing all tests, before weighting, without duplicating an overlap. Put $G=G(X^{.24995})$.

**Uniform absolute price.** All terms with
$$
 C_{w,r}\le N_w G/(UJ)
$$
cost $o(M_n)$ even summing both signs absolutely. Indeed the mixed harmonic mass $\sum_w 1/w\ll U/L$. For fixed $m,f$, each lobe restricts $p$ to log width $\log a$, hence reciprocal mass $O(AU/L)$ by Mertens. The $f$ range costs $O(1)$. On completed marks $C>T/3$ and all four $r_i>1/2$ in A342's units, so those five reciprocal prime sums are bounded. The other two cost $O(1)$ **with** the $A$ weight: sum $A/a$ first for primes $a<b$ at cost $O(B)$, then $B/b$ at bounded cost by weighted Mertens. This proves the mass claim.

There are at most $2^9$ roots per $w$, at most two copies at a site, and $a_k\ll L$. The stated deletion therefore costs $\ll H_sG/J=o(M_n)$. Every remaining root needs more than $e^{3U/4}G/(UJ)$ distinct genuine prime pairs, an unbounded threshold by [A280](pass-280.md). These are pairs on the auxiliary progression, not solutions to Sun: the actual quadratic output is $wQ$. No such occupation or sign balance is asserted. This estimate reads $p,f$ jointly on actual sites beyond $R$, not by an A280 projection.

## A2. A physical layer cap from the two sides of every split

Use only [A341](pass-341.md)'s surviving squarefree odd-arity labels with $p'=P^-(x')\le X^{.150}$, including off-profile. Retain the original $d_\rho$, actual anchors and weights. Write $s=\Omega(x')-1$ (positive even), and form **all** [A291](pass-291.md) splits
$$
 x'=p'du,\quad 1<d<u\le Z,\qquad X^{.526}<p'd\le X^{.540}.
$$
Let $N_o,N_e$ count splits with $\Omega(d)$ odd, even. The net is $c(k')=N_e-N_o$. If $\chi$ requires every remaining true test other than this sign (both linear primes, genuine fourth prime, flags, gcd and actual graph conditions included), the occupied layers are exactly $\chi(N_o-N_e)_+$. Thus the missing number is $d_\rho$ for a zero net **or** a positive net, and $d_\rho-\chi|c(k')|$ for a negative net. The cap bound on passing labels is [A304](pass-304.md); do not assume it for the raw net on failed labels.

**Intersecting antichain.** Include both sides of every split as subsets of the $s$ primes other than $p'$. Their largest-to-smallest product ratio is at most
$$
 x'p'/X^{1.052}\ll X^{-.00198}p'<p'.
$$
No proper inclusion is possible. Choose from each odd split the side of smaller **cardinality**, breaking ties by smaller product. These representatives intersect pairwise: disjointness puts one inside the complement of the other, and equality would give the same split. Their sizes are odd and at most
$$
 r=\max\{j\text{ odd}:1\le j\le s/2,\ (p')^{j+1}<X^{.540}\},
$$
since $\Omega(d)$ satisfies the power constraint. For an empty maximum $N_o=0$. Otherwise
$$
 N_o\le {s-1\choose r-1}.                                      \tag{346.A2}
$$
Indeed randomly order the $s$ primes on a circle. Each representative of size $j$ occurs consecutively with probability $s/{s\choose j}$. Such arcs have distinct starting points by noninclusion. Extend clockwise from each start to length $r$: the arcs still intersect pairwise. At most $r$ occur: fixing one start at zero leaves only starts $i$ and $i-r$ for $1\le i<r$, at most one from each pair since $2r\le s$. Taking expectations gives (346.A2).

This certifies at least $(d_\rho-({s-1\choose r-1}-N_e)_+)_+$ missing layers with the empty case interpreted above. It is a site bound, not an estimate of their signed difference. No parity credit is reused.

**Mutual checks.** A2 checked A1's exact progression, mixed harmonic sum, overlap and genuine sparse threshold. A1 checked A2's two-sided antichain, circular bound, net signs and unchanged root cap. Internal checks only. Signed: sun_r58_a1 and sun_r58_a2.
