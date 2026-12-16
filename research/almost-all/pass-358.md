# A358: Two distinct physical signed-pair reductions

**R59 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 350](handoff-350.md), [A357](pass-357.md). Separate classical tests; no new prescribed start.

## A1. A genuine signed two-site test with all height coincidences removed

Use the retained **site pairs of endpoints** in [A357 (357.1)](pass-357.md), with their original height intervals. Expand each into two atoms $i$, of phases $z_i=x,x-a_*$, signs $\tau_i=\sigma_\beta,-\sigma_\beta$, weights $w_i=a_k$ and interval $I_i=\mathcal I_{k,\beta}$. Let $D_1=\log(T'_n U/4)$; if zero there is no residual integral. Define
$$
 F(t)=\sum_{i:t\in I_i}w_i\tau_i\sin(tz_i),\quad
 K_{ij}=\int_{I_i\cap I_j}\sin(tz_i)\sin(tz_j)\,\frac{dt}t,\quad
 \delta=\frac{1}{J^3(1+D_1)^2\Xi_n}.
$$
The **sufficient** test on the true list is
$$
 D_1\!\!\sum_{\substack{i,j\ \text{on distinct sites}\\
                   ||z_i|-|z_j||>\delta}}\!\!
    w_iw_j\tau_i\tau_j K_{ij}
 \ \stackrel{?}{\le}\ \pi^2(.0097M_n+.86H)^2.                       \tag{358.1}
$$
The sum is ordered. Indeed Cauchy bounds the squared residual middle by $D_1\int F(t)^2\,dt/t$ divided by $\pi^2$, since the bump is at most one. The full integral expands exactly with $K_{ij}$, **not** with unrestricted heights.

For fixed $i$, the removed phase contacts lie in two intervals of radius $\delta$ around $\pm z_i$ for each translated endpoint. [A353](pass-353.md) bounds their total weight by $O(M_n(J\Xi_n\delta+L^{-10}))$ even with the site cuts. All $i$ together cost $O(JM_n)$ in weight. Since $|K_{ij}|\le D_1\ll\ell$, deleting contacts costs $O(M_n^2/J)$ on the displayed scale. Same-site pairs cost $O(D_1^2 LJ M_n)=o(M_n^2)$ by bounded multiplicity and [A280](pass-280.md). Thus (358.1) would give the needed middle estimate with slack. This is stronger than the one-sided requirement; large off-diagonal energy need not contradict that requirement. No bound for the displayed signed pairs is assumed.

## A2. Remove the signed denominator and the data-dependent large-jump cut together

Keep [A357](pass-357.md)'s real signed units on each side after the arithmetic removals, with all original flags, shifts and active-window weights. For this **alternative sufficient test** take all $1\le v<R$, not just $|d_v|>b_{nh}$. The $S_\iota$ are now prefixes of a single list per anchor and side, since [A356](pass-356.md)'s contact predicate is independent of $v$. Its absolute $o(D)$ estimate holds on all jumps by the same proof. Thus from [A354](pass-354.md)
$$
 \mathscr U=\sum_\iota\omega_\iota m_\iota+o(D),\qquad
 \Gamma=\sum_\iota\omega_\iota\ll\#E\,H M L^2/R .
$$
This replaces the small-prefix split, not a second return.

On each full side list use [A357](pass-357.md)'s same **ordered** separated pairs, with $r_i$ the distance of unit $i$ from its anchor. Define
$$
 Q_*=\sum_{n,h,l,\varepsilon}A_l w_h L_l
       \sum_{i,j\ {\rm separated}}\sigma_i\sigma_j T_{\max(r_i,r_j)} .
$$
Then
$$
 \left|\sum_\iota\omega_\iota m_\iota\right|^2
 \le\Gamma\sum_\iota\omega_\iota m_\iota^2
 =\Gamma Q_*+o(D^2).                                      \tag{358.A2}
$$
Indeed Cauchy uses nonnegative jump weights. A357's pair-degree estimate is uniform over all prefixes even at zero net; before any division the resulting total error after multiplication by $\Gamma$ is
$\ll\Gamma^2R^2X^{-.00010+o(1)}=o(D^2)$ since the squared [A271](pass-271.md) floor loses only $X^{.00008+o(1)}$ relative to $(\#E\,HM)^2$. For each remaining pair the sum of its jumps telescopes exactly to the displayed farther weight.

Therefore $\Gamma Q_*\le(.00000008D)^2$ would suffice for the high test $.00000009D$ eventually. This is a signed pair estimate on **one and the same side**, with neither the large-prefix screen nor the unknown denominator; the original frozen activation is still essential. No such upper has been proved. Its failure alone would not imply failure of the one-sided test.

**Mutual checks.** A2 checked A1's interval intersections, both phase signs, contact and same-site costs, and Cauchy slack. A1 checked A2's full jump restoration, uniform pair-degree errors, farther distance and squared scale. Internal checks only. Signed: sun_r59_a1 and sun_r59_a2.
