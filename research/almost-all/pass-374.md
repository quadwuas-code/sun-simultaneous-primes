# A374: Actual signed rates on adaptive prime sets and genuine linear failures

**R61 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 370](handoff-370.md), [A373](pass-373.md). Separate classical comparisons; no new prescribed start.

## A1. Actual signed rates against a bounded same-prime measure

With [A373](pass-373.md)'s replacement let $S_{i,p}=\sum_j S_{j,p,i}$ and $r_{i,p}$ be its **weighted true success fraction** (zero for zero denominator). Keep [A371](pass-371.md)'s signs, including both negative end bins $N_{{\rm end},p}$ outside the middle. Then
$$
 \sum_p(P_{2,p}-N_{{\rm all},p})_+
 =\sum_p\left[S_{0,p}(r_{0,p}-r_{b,p}-r_{c,p})-N_{{\rm end},p}\right]_++o(M_n). \tag{374.A1}
$$
Indeed each success counts exactly once per lobe after the fourfold division. The cost of replacing the two negative denominators is bounded by (372.A1) since the rates are in $[0,1]$ and positive part is Lipschitz. No signed change of prime is permitted.

For **any** subset $\mathcal P$ of band primes, define
$$
 \rho(\mathcal P)=\frac{.49}{\log(10/9)}
   \sum_{p\in\mathcal P}\frac{g_p}{.5-\log_X p}.
$$
Then $\rho\le1+o(1)$ by [A278](pass-278.md) and partial summation, integrating $dt/[t(.5-t)]$ on $[.49,.491]$. Uniformly,
$$
 \sum_{p\in\mathcal P} S_{0,p}\le .006904\,\rho(\mathcal P) M_n+o(M_n).
$$
Indeed at fixed $j,p$ the full $f$ interval costs $(1+o(1))AU/[4L(.5-\log_X p)]$ by A278. Thus in [A365](pass-365.md)'s six-mark integral with weight $A/d$ replace $8600$ by $3831\rho$: $1.782\cdot8(.24995)\log(10/9)/(.00005\cdot4\cdot.49)<3831$ by A373. Errors remain pooled. Even on the enlarged lists $d\le\eta$ costs $O(\eta^3)$ in the limsup: for $D/2<d\le D$ the $c$ slot at fixed $a,b$ and each retained companion cost $O(D)$ by Mertens, as $DU\to\infty$ uniformly by A373; sum $O(D^3)$ dyadically. On the rest apply [A367](pass-367.md)'s fixed meshes with $C\ge\max(B,.98-5B/4)>1/2.296$. Integrating $A$ costs at most $.0199$. Thus the coefficient is at most
$$
 \frac{3831\cdot2.296\cdot.0199}{1728}(\log 2-5/8)<.006904 .
$$
This bounds the measure, not its genuine rate imbalance.

## A2. A signed loss on genuine linear failures in each physical block

In each represented [A373](pass-373.md) class and each sign, retain only slots with both linear values free of primes through $U^{6.4}$. Call the counts $J_\pm$ and suppress $\rho$. This deletes only true failures, since these linear values are $\asymp X$. Then
$$
 .013925 N_\pm\le J_\pm\le .040013 N_\pm. \tag{374.A2}
$$
Consequently on profile
$$
 .00088(N_+-N_-)\le J_+-J_-\le .05306(N_+-N_-),
$$
using $N_+\ge2.9999 N_-$. Thus over $94.69\%$ of this **rough signed lead** disappears on the specified failures; none of that loss is charged against the true comparison.

**Different radii for the two directions.** At each terminal root apply [A307](pass-307.md)'s complete calculation to A373's forbidden classes with the added two linear residues for $U<s\le U^{6.4}$. They are distinct since $s>|h|$, and every such $s$ is coprime to $bt'$. The new complete product divided by the old is $6.4^{-2}+o(1)$. For the complete random log divisor $T$ in base $U$,
$$
 \mathbb ET\le6+2(6.4-1)+o(1)=16.8+o(1),\qquad
 \operatorname{Var}T\le3+6.4^2-1+o(1)=42.96+o(1).
$$
With $f(T)=(21.8-T)_+$ the corrected lower square has mean at least $1-42.96/(4\cdot5^2)-o(1)$ in units of the new product by [A309](pass-309.md)'s orthogonal projection. For the upper square use $(25-T)_+$ without correction: Lipschitz variance bounds its mean by $1+42.96/8.2^2+o(1)$ in the same units. Both supports fit $U^{50}$ as $2(21.8)+6.4=50$. A373's local rounding, the product ratio and its $1\pm10^{-6}$ initial bounds give (374.A2), also off profile.

In A373's signed identity replace $N$ by $J$ and $F$ by $J-C$ together. These are still slots, not distinct eligible replacements. Every surviving wrong layer, prime, unused-copy or cofactor test stays in the latter failure set.

**Mutual checks.** A2 checked A1's same-prime identity, dyadic $d$ tail, measure and $.006904$ constant. A1 checked A2's two radii, actual linear exclusions, product ratio and signed loss. Internal checks only. Signed: sun_r61_a1 and sun_r61_a2.
