# A314: First-crossing products and a simultaneous moving-label projection

**R55 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 310](handoff-310.md), [A313](pass-313.md). Separate classical comparisons; no new prescribed start.

## A1. All arities in a single narrow first-crossing interval

Keep [A313](pass-313.md)'s guards, $a_k,x,E,d,g_q$ and $U_v$ but now include **all** primes $\mathcal P_E=\{q<E:q\nmid E\}$, even below $w$. Use the full aperture $R$, not $R_*$. At each $E,d$ take squarefree products $v$ of primes in $\mathcal P_E$ with $q=P^-(v)$ and
$$
 Edv/q\le R<Edv .
$$
Set $c_E(v)=\prod_{j\in\mathcal P_E,\ j>q,\ j\nmid v}(1-g_j)$ and $H_{E,q}(x)=\prod_{j\in\mathcal P_E,\ j<q}(1-1_{j\mid x})$. Then
$$
 L_9+R_{10}=
 \sum_{k\in V_s} a_k\sum_{E,d,v}
    \mu(d)A_{Z/d}(E)\mu(v)c_E(v)
       1_{Ed\mid x} U_v(x) H_{E,q}(x)+o(M_n).                      \tag{314.1}
$$
Every prefix here has $\omega(v)\ge4$ since $E^4 Z<R$. All proper subproducts of $v$ fit the measured aperture when multiplied by $Ed$, even though $R<Edv\le qR<D_0 R$. The surviving small-prime screen $H_{E,q}$ is **physical** and can carry larger moduli if expanded. This is an alternative to (313.1), not another expense or a bound on $L_9$ alone.

**Remove the preliminary mask before expanding.** By [A309](pass-309.md)–[A310](pass-310.md) it suffices to represent $D^+$. Start on all $V_s$ with the exact $E,d$ weight $\mu(d)A_{Z/d}(E)1_{Ed\mid x}$ times $\prod_{j\in\mathcal P_E}(1-1_{j\mid x})$. On squarefree $x$ this requires exactly the prescribed three primes below $E$, and summing $d$ gives $A_Z(x)$ because all $d\le Z/E$ vanish. A nonzero term requires at least five primes since $Ed<X$; the [A304](pass-304.md) high-arity removal on this support costs $o(M_n)$. A nonsquarefree term surviving the product has $P^-(x)>t>w$ even if a mark repeats. Its total contribution is negligible by [A280](pass-280.md)'s rough square count and smallest-third mean square with a larger fixed divisor power: the site multiplicity is $\ll(1+\omega(x))^3 2^{\omega(x)}$. Apply this **before** splitting the product; no roughness is assumed separately for its summands.

**Stop exactly at the first crossing.** Process primes in descending order using
$1-1_{j\mid x}=(1-g_j)-(1_{j\mid x}-g_j)$. On each branch multiply the current modulus $Ed$ by every prime choosing the second term and stop as soon as it exceeds $R$. These stopped branches give the displayed sum exactly, with unprocessed primes still in $H_{E,q}$. On a fully processed branch with $Edv\le R$, every nonempty $v$ gives zero complete mean by [A277](pass-277.md)'s multiplicative densities, **for this calculation only**. Grouping the measured errors from [A280](pass-280.md) costs a fixed divisor power times $\ell^{O(1)}$: the actually tested factors split among $E,d$ and a subset of $v$, and all missing choices cost at most $\prod_{j<E}(1+g_j)\ll\ell^{O(1)}$ by Mertens. For $v=1$, the complete multiplier outside $g_{Ed}$ depends only on $E$, so [A308](pass-308.md)'s signed $d$ law applies to the full band. This proves (314.1). Neither completion nor formal independence controls the stopped terms; the joint $.0208M_n$ comparison remains open.

## A2. Pay the simultaneous physical projection off pure terminal denominators

Use [A313](pass-313.md)'s fixed-pair fibers $i$ with **all** their zeros and $\Xi=\sum W(Z_--Z_+)$. Bad fibers already cost $o(D)$ on the actual sites. On each good fiber write $l=l_0+pqr\,j$ with $j$ in its consecutive interval of length $N_i\gg X^{.52494}/(pqr)$. Put
$$
 Q_i=X^{.21044}/\sqrt p,\qquad R_i=Z_--Z_+-(g_{i,-}-g_{i,+}).
$$
Take the ordinary counting-measure orthogonal projection $\Pi_i$ on this finite interval onto **all** reduced modes $e(aj/d)$ for $d\le Q_i$ except when $d$ itself is a terminal prime from either list ($t\ne p$). Include $0/1$, and even multiples $d=bt$ with $b>1$ when they fit. Then
$$
 \|\Pi_i R_i\|_\infty\ll X^{-.000058+o(1)}.
 \tag{314.A2}
$$
This statement is about the joint projection, not a separate payment for each divisor. The available denominator is always at least $X^{.07544}$.

**Proof.** Let $\Phi$ have these modes as columns and $G=\Phi^*\Phi/N_i$. Reduced fractions are spaced by at least $Q_i^{-2}$ on the circle, so geometric summation gives $\|G-1\|_{1\to1}\ll Q_i^2\log(2Q_i)/N_i=o(1)$ (sum inverse distances in each column). Here $1$ is the identity. Hence $\|G^{-1}\|_{1\to1}\le 2$ eventually. For each terminal prime, each of its at most two moving roots is an interval-progression in $j$ of step $t$, even at a double root. At $d>1$ put $b=d/(t,d)>1$ by the exclusion. Its unnormalized coefficient against $a/d$ is bounded by a constant times the reciprocal distance of $at/d$ to the nearest integer. Over reduced $a\bmod d$, the nonzero residues after reduction to denominator $b$ occur at most $d/b$ times each. Thus the summed bound is $O(d\log(2d))$. The constant subtractions obey this too by step one. At $0/1$ use rounding against $g_{i,\pm}$, not the trivial size. Consequently
$$
 \|\Phi^*R_i/N_i\|_1\ll Y Q_i^2\log(2Q_i)/N_i
 \ll X^{.104+.42088+4/2200000-.52494+o(1)}.
$$
Apply $\Phi G^{-1}$ to get (314.A2).

**Actual mask.** By self-adjointness and $\sum W\ll\#E\,HM X^{o(1)}$, now
$$
 \Xi=\sum_{i\ {\rm good}}\left[(g_{i,-}-g_{i,+})\sum_{j}W(j)
      +\sum_j (W-\Pi_i W)(j) R_i(j)\right]+o(D).
$$
This includes the genuine ordered prime labels, four-factor test and arbitrary original deficiency mask, not a density for $E$. It gives no control of the second term: in particular $R_i$ is itself a sum of the excluded pure terminal waves and of waves beyond the cutoff. The actual signed test $\Xi\le.0000248D+2\mathcal E$ is still open. This replaces the A313 mean decomposition; neither its center nor its error is charged twice.

**Mutual checks.** A2 checked A1's full-screen expansion, first crossing, grouping, mean and preliminary squarefree removal. A1 checked A2's progression lengths, spacing norm, terminal multiples and projection cost. Internal checks only. Signed: sun_r55_a1 and sun_r55_a2.
