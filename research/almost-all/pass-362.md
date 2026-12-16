# A362: One oriented inverse and an exact physical Hall test

**R60 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 360](handoff-360.md), [A361](pass-361.md). Separate classical comparisons; no new prescribed start.

## A1. A single oriented incomplete inverse, not two independent tests

Use [A361](pass-361.md)'s true square list. On $V\le Q<2V$ we have $Q\gg\sqrt X e^{3U/4}$, $Q\nmid a_0$, so $-1$ is a square modulo the odd prime $Q$. By unique factorization in the Gaussian integers $Q$ splits. Exactly one of its two conjugate primes divides $k+i a_0$: both would give $Q\mid a_0$. Normalize that factor to $u+iv$ with $u>|v|$, $u>0$ (no diagonal since $Q>2$). Then $v\ne0$ and $(u,v)=1$.

Write the quotient as $c_0+i d_0$, avoiding confusion with the mark $c$. Its norm $w=mfp>1$ is squarefree, whence neither coordinate vanishes. We get
$$
 v c_0\equiv a_0\pmod u,\qquad d_0=(a_0-vc_0)/u,\qquad
 k=(Q c_0-a_0v)/u,\qquad 0<|c_0|\le\sqrt w\ll\sqrt{X/V}=o(u).
$$
For each oriented prime there is at most one such signed $c_0$, since it represents $a_0\bar v\bmod u$ in a range shorter than $u$. Conversely the congruence produces integral $d_0$ and $k=uc_0-vd_0$. Test $k$, $n+k$, the full factorization of $c_0^2+d_0^2$, all marks and the original aperture as in A361. This inverts the construction with no extra factor two: the conjugate gives the opposite root, not another admissible positive offset. Any reciprocal congruence deduced from the same equation is not a second random restriction. The signed kernel still counts both negative intervals.

## A2. Exact weighted Hall deficiency with physical collars

For each actual $(n,h)$ split [A361](pass-361.md)'s units into individual layer copies. Each adverse copy of weight $W_u$ may use **one** favorable copy in the same row and lag at distance at most $B_H$. For $\tau>0$ let $A_\tau$ be all adverse copies of weight at least $\tau$; the favorable side $P$ has **no** weight threshold. For any fixed subgraph of these edges put
$$
 d(\tau)=\max_{S\subseteq A_\tau}\big(|S|-|N(S)|\big).
$$
Then the minimum total unmatched adverse weight, summed over all rows and lags, is exactly
$$
 \mathcal D=\sum_{n,h}\int_0^\infty d(\tau)\,d\tau .                  \tag{362.A2}
$$
Indeed process adverse copies in decreasing weight order, using an augmenting path from each new copy whenever available. This attains the maximum size in every prefix by induction. A larger matching would supply an augmenting path by symmetric difference, necessarily from the newly added vertex by the preceding maximum; adding one vertex raises the maximum by at most one. Already matched adverse copies stay matched. In each prefix the unmatched count equals its maximal deficiency: from the unmatched adverse copies traverse alternating paths, reaching no free favorable; the reached adverse set has exactly this excess over all its neighbors. The opposite inequality is immediate. Thus one matching attains all thresholds together, and integrating proves the identity, including ties and empty rows.

**Full graph only.** Equivalently $d(\tau)$ is the maximum, allowing the empty family, of
$$
 \sum_{[a,b]}\left(\# A_\tau[a,b]-\#P[a-B_H,b+B_H]\right)
$$
over integer intervals with pairwise disjoint enlarged intervals. To see this, group selected adverse coordinates at successive gaps $\le2B_H+1$. Their integer neighborhoods fill precisely the enlarged hull in each group. Adding all threshold copies inside that hull's original endpoints cannot enlarge it. Conversely every such interval sum is at most the deficiency of its selected copies. Count only actual sites, even at row boundaries. Restricted edges require their own $N(S)$, not this full collar.

The signed contribution is unmatched adverse weight **minus** unmatched favorable weight up to [A361](pass-361.md)'s $o(D)$. Thus $\mathcal D\le.00000008D$ would suffice for the high test; this is not necessary and not proved.

**Mutual checks.** A2 checked A1's normalization, invertibility, squarefree cofactor and root multiplicity. A1 checked A2's threshold matching, actual capacities, interval collars and signed inequality. Internal checks only. Signed: sun_r60_a1 and sun_r60_a2.
