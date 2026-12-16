# A322: Short winding costs and the signed packet annulus

**R56 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 320](handoff-320.md), [A321](pass-321.md). Separate classical comparisons; no new prescribed start.

## A1. The measured diagonal and short windings below the length barrier

On [A321](pass-321.md)'s guarded row put $H=H_s$, $D_*=H e^{-\ell^2}$ (local notation). Use **all** $vp\in\mathcal S$ with $X^{.49}\le p<X^{.491}$. In
$$
 \mathscr Q=\sum_{v,p}\frac pv\sum_{p\mid x(k),\,p\mid x(k')}
            a_k a_{k'}K_v(n,k)K_v(n,k')
$$
there is a nonnegative diagonal. Off it, $k'=k+ap$ with $a\ne0$, or $k'=ap-k$ with $ap\ne2k$. These alternatives cannot overlap: if $p\mid 2k$ then $p\mid n$ and $p\mid n+k$, impossible on the true flag. Keep both signs of the winding when admissible and the signs of both $K_v$.

For $vp\le D_*$, remove even a data-dependent selection of second sites covered, for each $(v,p,k)$, by $s$ intervals of total length $B$ satisfying $B+s vp\le 4D_*$. The absolute cost is $\ll_A H^2L^{-A}$ for every fixed $A$. This includes the diagonal **in this range** and $0<|k'-k|\le D_*$; likewise any fixed finite number of windows of winding length $O(D_*/p)$ for either formula (with the corresponding fixed implied constant).

Indeed $|K_v(n,k')|\le\sum_{d b=v,\,d\mid x(k')}d\rho_b$. Imposing the $p$ and $d$ conditions by CRT gives at most $2\rho_d(B/(pd)+s)$ sites per term. Thus the selected inner absolute sum with $a_{k'}$ is $\ll L\tau(v)^C D_*/p$ for an absolute $C$. For fixed $k$, at most two primes in the band divide $x(k)\le4X$. The total cost is consequently
$$
 \ll L D_*\sum_{v\le X^{.011}}^{\rm sf}\frac{\tau(v)^C}v
                \sum_k a_k|K_v(n,k)|
 \ll H D_* L^{O(1)}.
$$
The last step expands the same majorant at $k$: the $b$ sum costs a polylogarithm, and $\sum_d\tau(d)^C A_d\ll H L^{O(1)}$ here by [A280](pass-280.md) and the local Euler factors. No new prime-distribution assertion was used. The distant signed pairs and the **whole** $vp>D_*$ sector, including its diagonal, remain in the test $\mathscr Q=o(M_n^2/(UJ^4))$.

## A2. Signed high packet harmonics of the first annulus are negligible

On [A321](pass-321.md)'s actual surviving modes keep all the original ordered edges, genuine linear primes, fourth-prime implication and occupied exceptions. For the annulus $D_0<|b-b'|\le D_1$ with $D_0=\lfloor X^{.000078}\rfloor$, $D_1=\lfloor X^{.000100}\rfloor$, restore the tiny and both-heavy pairs **only here** at $o(D)$ by A321. Index packets from zero. Zero-pad $H_b$ to length $2P$ and set, on centered residues,
$$
 \widehat H(s)=\sum_{0\le b<P} H_b e(bs/(2P)),\qquad
 \Lambda_s=2\sum_{D_0<d\le D_1}\cos(\pi ds/P).
$$
Since $D_1<P$, no spurious wraparound occurs. The actual annulus contribution equals
$$
 \sum_i\frac{c_i}{N_i\delta_i}
 \sum_{\rm surv}\frac1{2P}\sum_{|s|\le X^{.000041}}
       \Lambda_s|\widehat H(s)|^2+o(D).
 \tag{322.A2}
$$
This uses a transform in packet position, **not** completion of the selected terminal numerators. Each $\widehat H$ retains both real-phase branches.

Indeed cyclic Fourier inversion gives the full signed sum. For $|s|>X^{.000041}$ geometric summation gives $|\Lambda_s|\ll P X^{-.000041}$, so Parseval bounds the omitted absolute spectral cost per mode by $O(P X^{-.000041}\sum_b H_b^2)$. Summing by A321's genuine packet Gram estimate and $PB\asymp N_i$ gives $O(\sum_i N_i X^{-.000041+o(1)})=o(D)$. This uses cancellation across distances; the unsigned pair list is not paid.

The small modulations in (322.A2), **with signs**, remain. At $s=0$ the multiplier after division by $2P$ is $(D_1-D_0)/P\asymp X^{-.000020}$; the available Gram bound alone misses the $.000040$ exponent loss in the fee. Keep (322.A2) jointly with the remaining more distant signed products, $-\mathcal V$ and $\Xi_{\rm ex}^\dagger$ against $.0000247D$. No bound at that scale or individual solution is claimed.

**Mutual checks.** A2 checked A1's disjoint root alternatives, adaptive interval CRT and measured divisor weights. A1 checked A2's cyclic embedding, signed multipliers, Gram normalization and remaining fee scale. Internal checks only. Signed: sun_r56_a1 and sun_r56_a2.
