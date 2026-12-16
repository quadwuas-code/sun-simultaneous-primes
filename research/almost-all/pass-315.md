# A315: A signed first-crossing packet and genuine terminal-frequency cuts

**R55 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 310](handoff-310.md), [A314](pass-314.md). Separate classical comparisons; no new prescribed start.

## A1. Collapse the crossing prime, then pay a two-parameter family of actual packets

Keep [A314 (314.1)](pass-314.md)'s exact tested short row and notation. Write $s=v/q$, $p=P^-(s)$, $z_*=R/(Eds)$, so $Eds\le R$ and $1\le z_*<p$ on nonempty packets. All products below are over $\mathcal P_E$. Put
$$
 J_*=\{j:z_*<j<p\},\quad
 C_s=\prod_{j\ge p,\ j\nmid s}(1-g_j),\qquad
 D_*=\prod_{j\le z_*}(1-X_j)
           \left(\prod_{j\in J_*}(1-X_j)-\prod_{j\in J_*}(1-g_j)\right).
$$
For each fixed $E,d,s$ in the sum the **whole** part $\mu(v)c_E(v)U_v H_{E,q}$ summed over $q$ equals $\mu(s)C_s U_s D_*$. Indeed $q$ ranges exactly over $J_*$, and differencing the two products one prime at a time gives the earlier physical factors and later complete factors with increment $-(X_q-g_q)$. This retains the true small-prime screen and vanishes for an empty interval. Thus one measured prefix multiplies an actual survivor discrepancy, not an independent prime model. In particular $|C_s D_*|\le1$.

Let $b=1.5$ on all guarded rows, or $b=1$ instead on [A290](pass-290.md)'s tested $(5,2)$ profile. Put $J=\log\ell$, $\alpha=(\omega(d)-1)/\ell$, $\kappa=\omega(s)J/\ell$, and $\Phi_b(a)=a(1+\log(b/a))$ with $\Phi_b(0)=0$. For any fixed $\sigma>0$, the **absolute mass after this packet sum** is $o(M_n)$ on the union
$$
 \omega(d)>10\ell,\qquad
 \text{or}\qquad
 \kappa\ge b-1+\Phi_b(\alpha)+\sigma .                            \tag{315.1}
$$
In particular this pays every $\kappa\ge2+\sigma$ in general, or $1+\sigma$ on the second profile, and the much lower cut $.5+\sigma$ or $\sigma$ respectively for prime $d$.

**Proof.** Majorize $|U_s|$ by $\prod_{j\mid s}(X_j+g_j)$. Every expanded test fits $Eds\le R$; arbitrary packet subsets independent of $k$ are allowed. Grouped errors cost a fixed divisor power times at most $\ell^{O(1)}$ as in A314. Thus apart from negligible errors an upper is
$$
 8 I \sum_{E,d,s} g_E g_d\,2^{\omega(s)}g_s .
$$
Here $\sum_E g_E\ll\ell^{O(1)}$. For $\omega(s)\ge c\ell/J$ with bounded $c\ge0$ the last-label mass is $\le L^{-c+o(1)}$ uniformly, by the factorial series of $2\sum_{j<E}g_j=O(J)$ (use the full sum for $c=o(1)$ or any negative cutoff). For the divisor prime mass use $\sum_{j\le4X}g_j\le(b+o(1))\ell$ by [A289](pass-289.md)–A290. The factorial tail above $10\ell$ is $\le L^{-8+o(1)}$. Below it, $d>Z/E>X^{.49}$ forces a prime above $\exp(L/\ell^2)$. Fix all other primes and sum that prime over the band of log width at most $U/4$: [A278](pass-278.md)'s law costs $L^{-1+o(1)}$. The remaining $\alpha\ell$ slots cost $\le L^{\Phi_b(\alpha)+o(1)}$ by the factorial bound. Thus at each of $O(\ell)$ divisor arities (315.1) costs at most $I L^{-b-\sigma+o(1)}$ below the tail, negligible since $M_n\gg I L^{-b-o(1)}$.

The remaining short products still need a signed upper on their **actual** survivor discrepancies. This does not pay the joint $.0208M_n$ bound, the original separate caps or an isolated prime edge.

## A2. Enter the pure terminal denominators on the real two-prime graph

Use [A313](pass-313.md)'s **original** $W$ on its good fibers. Open [A314](pass-314.md)'s $R_i$ before projection, now in the physical $l$ coordinate. Put $T_*=Y/z^2$, take each prime $T_*<t\le Y$ and $a\in\{1,\ldots,t-1\}$. Write $e_t(u)=\exp(2\pi iu/t)$. For each $n,h$ choose arbitrary $|c_{t,a}|\le1$ fixed across $l$ (they may depend on the entire observed row), and set
$$
 F_t(l)=\frac1t\sum_{r:\ r^2-r+n+l=0\bmod t}
                   \sum_{a\ne0} c_{t,a}e_t(a(l-r)),\qquad
 m_t=\frac1{t^2}\sum_{a\ne0}c_{t,a}e_t(-an)\sum_{r\bmod t}e_t(-ar^2).
$$
Here $r$ is a running root, not the small tag. For $c=1$ the signed sum of $F_t$ on $I_-,I_+$ omitting $t=p$ is exactly $R_i$ by finite Fourier inversion. Thus these are the previously excluded frequencies, not a test on a different carrier.

**Simultaneous payment.** For $\sum_{t,a}|c_{t,a}|^2\le X^{.20791}$ per $n,h$, replacing the selected signed $F_t$ packet by the same signed $m_t$ costs $o(D)$, even after absolute values around each site's summed difference. If also $\sum |c_{t,a}|\le X^{.15594}$ the entire packet costs $o(D)$. For example one may delete any $X^{.05194}$ numerators per terminal prime without a residual mean.

Indeed $r$ determines $l=r-r^2-n\bmod t$, so $m_t$ is the complete mean and $|m_t|\le t^{-3/2}\sum_a|c_{t,a}|$ by the quadratic Gauss sum (square the modulus and use the bijection to sum and difference). The complete mean square of $F_t$ is at most $4\sum_a|c_{t,a}|^2/t^2$ by Cauchy on at most two roots per $l$, multiplicity at most two of $r\mapsto-r^2-n$, and Parseval. Distinct centered terms have zero complete correlation by CRT. For $\mathcal J$ ranging over intervals in the prime list,
$$
 \sum_{l\in V}\max_{\mathcal J}\left|\sum_{t\in\mathcal J}(F_t(l)-m_t)\right|^2
 \ll L^2\left(M T_*^{-2}\sum_{t,a}|c_{t,a}|^2+Y^4\right).
$$
Split each interval into at most two dyadic blocks per level and apply Cauchy over levels. At each level sum the block squares: diagonal means as above, all incomplete periods together at most $O(Y^4)$ by $|F_t|\le2$, period $\le Y^2$ and at most $Y^2$ ordered pairs. This also handles the moving endpoints and the omitted singleton $p$.

The RMS exponent is at most $(.20791-.208+4/2200000)/2<-.000044$, since $Y^4/M\ll X^{-.10901}$. Use Cauchy on the actual weights $W\ll X^{o(1)}$, with one label set at each nonzero $n,h,l$, and [A271](pass-271.md)'s fee. For the second claim use $T_*^{-3/2}X^{.15594}\ll X^{-.000058}$. This argument uses the true translated polynomial, not the conditional tuple frame of [C310](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/dbb966c9925e5df869072ffad9c3e87de2f8ed3a/research/factor-geometry/pass-310.md). The dense $c=1$ packet is **not** covered. Retain it minus any paid packet with all nonnegligible means and the negative A313 center; $\Xi\le.0000248D+2\mathcal E$ is open.

**Mutual checks.** A2 checked A1's signed prime telescoping, measured prefix and arity exponents. A1 checked A2's moving-root inversion, Gauss mean, maximal CRT estimate and weight return. Internal checks only. Signed: sun_r55_a1 and sun_r55_a2.
