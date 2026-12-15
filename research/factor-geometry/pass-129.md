# C129: Squarefree records and fixed lists of linear observables

**55/100 (+0).** The original near-square matching can ignore products with repeated or small prime factors after sampling; the remaining signed estimate is open. In the long-window comparison at $H/(M\log X)\to\infty$ one may include any fixed finite list of bounded linear observables. This does not price the remaining exceptional rows.

## C1. Keep the original matching but test only squarefree rough products

Make **exactly** [C125 (113b)](pass-125.md)'s draw, through the final choice at each row, including its nonzero slope and all coprime restrictions. Keep $d$ for the random prime there. Set $L=\log X$ and
$$
 \chi(m)=\mu^2(m)1_{P^-(m)>L^{2.2}},\qquad
 Y_{\rm good}=\sum_{\rm chosen} r_m c_m z_{a,b} C_{m,ab}\,\chi(mab).
$$
The flags are applied **after** drawing. In particular $r_m$ is not recomputed, no replacement pair is chosen and even zeroed records count toward the cap. Every contributing $m,a,b$ is now squarefree, the three are pairwise coprime, and all their prime divisors exceed $L^{2.2}$. We have
$$
 \boxed{\displaystyle
 \text{C125 (113b)}\quad\Longleftrightarrow\quad
 \exists K>0:\quad
 \Pr\{Y_{\rm good}\ge-KX^{-.5933}\ \text{and the original count}
                                  \le X^{.154}\}\ge \tfrac12 .}         \tag{121}
$$
Both sides require the bound on every sufficiently large shell. This is not a pointwise inequality between the two scores.

### A joint sieve for repeated and small primes

For each prime $p$ use the single atom $p$ if $p\le L^{2.2}$ and $p^2$ otherwise. By inclusion-exclusion $\chi(m)$ is the sum of the signs $(-1)^{\#\text{atoms}}$ over products of distinct atoms dividing $m$. Truncate to products $\le X^\alpha$. The exceptional set in $(X,5X)$ where this changes the value has size
$$
 \ll X^{1-.45\alpha}
       \prod_{p\le L^{2.2}}(1+p^{-.55})
       \prod_{p>L^{2.2}}(1+p^{-1.10})
 \ll X^{1-.45\alpha+o(1)}.                                             \tag{121a}
$$
Indeed any change needs a larger product dividing $m$; the log of the first product is $O(L^{.99})$, and the second converges. All coefficients before and after truncation are divisor bounded.

Write $c^\flat=\chi c,\ z^\flat=\chi z$ for [C123](pass-123.md)'s two slots, $z_j=\sum_{ab=j}z_{a,b}$. With **original** $R,B$ from [C120](pass-120.md),
$$
 \|R z^\flat-RB\|^2\ll X^{.99343+o(1)},\qquad
 \|R c^\flat+RB\|^2+
 \sum_{2\le e\le X^{.0132}}\|R(c^\flat1_{e\mid\cdot})\|^2
             \ll X^{.9847+o(1)} .                                      \tag{121b}
$$
For the first use $\alpha=.0146$ in C123's two-fold identity. Primes on the support are unchanged by the exact flag; prime powers and discarded gcd terms cost at most $X^{.5+o(1)}$ and $X^{.992+o(1)}$ by Parseval as before. On the free smooth terms use the truncated flag. The new moduli are lcms of the old ones with the atom products, at most $X^{1/3+.0146}<X^{.348}$. For each new modulus the number of old modulus and atom product choices is divisor bounded. Thus [C123 (109a)](pass-123.md) costs $X^{.988+o(1)}$, and (121a) costs $X^{1-.45(.0146)+o(1)}$.

For the second, $\chi$ **absorbs** the old $L^2$ presieve. By [C114](pass-114.md)'s full stopping identity at $X^{.19}$, $c^\flat+B$ in physical coefficients is the smooth log weight times $\chi$ times its expanded divisor sum. Take $\alpha=.034$. Including $e\le X^{.0132}$ the moduli are at most $X^{.19+.034+.0132}<X^{.24}$, so the smooth sums are annihilated to arbitrary accuracy by C120's plateau even after summing over $e$. For $e\ge2$ the prime term vanishes on multiples of $e$. The total exceptional cost is $X^{1-.45(.034)+o(1)}$ by (121a), since the sum of squared physical errors over all these restrictions loses only a divisor factor. This proves (121b).

### Removal of shared factors and return to the draw

In the full sum with $\chi(mab)$, coprimality of $m,ab$ makes the two flags separate. In its Möbius expansion, $2\le e\le X^{.0132}$ costs $\ll X^{.99235+o(1)}$ by (121b), Cauchy and the unrestricted divisor bound for $z^\flat$. For larger squarefree $e$ each slot costs $\ll X^{.9934+o(1)}$ in summed squared norm. Indeed [C127 (117)](pass-127.md)'s **large**-dilate argument holds for arbitrary divisor-bounded inputs with $R_*$; its comparison $\|R_*-R\|^2\ll X^{-.0066+o(1)}$ gives the same bound with $R$ by summing the physical restricted norms. Apply Cauchy once more. Finally (121b) and Young on the term $e=1$ give the comparison of the full filtered sum $S_{\rm good}$:
$$
        |S_{\rm good}+\|RB\|^2|
           \le\epsilon\|RB\|^2+O_\epsilon(X^{.99343+o(1)}).
$$

The matrix and conditional variance arguments of [C124](pass-124.md) and [C125](pass-125.md) apply without change: the squared-entry majorant still holds, as do the squared signed marginal estimates by the same Möbius argument on the two separately flagged coefficient vectors, and the conditional mean multiplicity is bounded using the **original** eligible list. Thus $\mathbb E|d^2Y_{\rm good}-S_{\rm good}|^2\ll X^{1.9868+o(1)}$ while the original count exceeds its cap with probability $o(1)$. This proves (121) by the same median comparison. The margin $.9935-.99343$ is fixed; no lower bound on the remaining signed squarefree sum follows from the deletion.

## C2. A local comparison with any fixed list of linear observables

Let $\mathcal C\subset\mathbb Z$ be a **fixed finite set** of $r\ge2$ distinct slopes including $0,1$. Put $I=n_0+[H]\subset(X,2X]$, $R_1=H/M$, $L=\log X$, and keep $V=(2M,2.1M]$ from [C128](pass-128.md). For arbitrary real $|h_c|\le1$ on the integers, $c\in\mathcal C\setminus\{1\}$, we obtain
$$
 \lim_{v\to\infty}\limsup_{X\to\infty}
 \sup_{\mathbf h}\left|
   \frac1{HM}\sum_{n\in I,\ k\in V}\Theta(n+k)
      (\Theta-\Lambda_v)(n+k^2)
      \prod_{c\ne1}h_c(n+ck)\right|=0                                 \tag{122}
$$
along **every** sequence with $R_1/L\to\infty$. Here $\Lambda_v$ is the normalized finite wheel of [C123](pass-123.md), not a prime weight. Taking $h_0$ to be row signs allows absolute row errors for any one choice of the other functions. The other functions are not selected separately on each row. In particular $h_{-1}$, if included, tests the reflected argument $n-k$. This is an actual linear-prime comparison, not the residual fourth bound.

### Insert the extra slopes before modeling the prime

Restrict $h_0$ to $I$ and all other functions to their natural ranges of length $O_{\mathcal C}(H)$. Use
$$
 U_{\mathbf h}(g)(y)=\frac1{R_1}\sum_{k\in V}
               g(y-d_k)\prod_{c\ne1}h_c(y-k^2+ck)
$$
with [C124](pass-124.md)'s $d_k,\mathcal P,\langle\cdot\rangle$. Linear input $g$ is supported on $n_0+\mathcal P$. In every expansion with paired offsets $k,k+t$ set aside $|t|\le D=2+\max_{c,c'\in\mathcal C}|c-c'|$.

In [C128 (120a)](pass-128.md)'s polarized dual, for $|t|>D$ the new slopes in $k$ at fixed $P=n+k$ are
$$
      c-1\ (c\ne1),\qquad c-1-2t\ (c\in\mathcal C),
$$
where $c=1$ in the second group is the boxed test input. They are distinct and nonzero. With $k'$ independent and $|t'|>D$, all $4r-1$ slope vectors including the signed zero remain distinct. C128's shear with $0\le z\le\binom{4r-1}{2}$ therefore works. All Cauchy and polar separation steps apply to this restricted dual, with constants and sieve complexity now depending on $\mathcal C$. When pairing $\Theta-g_*$ with $\Theta-g$ after clipping, each omitted $t$ costs $O_K(L/R_1)$ by the same second moments as on the diagonal: the second $P$ is just translated at fixed $k,t$, and all extra observables are bounded. The tail estimate (112a) already drops the bounded functions.

For [C124 (112c)](pass-124.md) the affine slopes at fixed $n$ become $c,c-2t$ for $c\in\mathcal C$, again distinct when $|t|>D$. Eliminate them by its weighted steps with [C126](pass-126.md)'s frozen CRT bounds. At each omitted $t$ bound the extra observables absolutely. The quadratic weight and the two linear weights are distinct polynomials in $n,k$ except that the two linear ones coincide at $t=0$; with the fixed majorants from (112c) the total cost is $O_{K,v,\mathcal C}(L/R_1)$. Thus (112) still holds, with the model bound independent of sufficiently large fixed $v$. The same quadratic-weight comparison for residuals of bounded inputs in [C125](pass-125.md) also holds.

### Local inverse for the dense inputs

Here are the changes needed for [C125 (114a)](pass-125.md) for this system. With every input one-bounded, if $\langle |U_{\mathbf h}(g)|^2\rangle\ge\gamma>0$, then **each** input $F$ satisfies (114a) with constants depending on $\mathcal C,\gamma$. Use a positive proportion of the $D<|t|\le R=\lceil3R_1\rceil$ as there. Target its first copy at slope $c_0$. After making another slope stationary, [KKL Lemma 4.4](https://arxiv.org/pdf/2407.08636v3#page=27) gives $2r-1$ directions:
$$
     (c_0-c)[\pm D_1]\ (c\ne c_0),\qquad
     (2t+c_0-c)[\pm D_1]\ (c\in\mathcal C)
$$
for $D_1=\lfloor c_{\mathcal C,\gamma} M\rfloor$ with sufficiently small constant. As before, the $k$ interval has length comparable to $M$ and translated supports fit in length $O_{\mathcal C}(H)$.

Unfold the first $r-1$ directions as differences $m_i$ of two independent elements of the respective multisets. Each has atom bounds $O_{\mathcal C,\gamma}(1/M)$ even when its multiplier is not a unit. For $\gg_{\mathcal C,\gamma} M^{r-1}$ integer tuples $\mathbf m$ of size $O_{\mathcal C}(M)$, the iterated multiplicative derivative $F_{\mathbf m}=\Delta_{m_1}\cdots\Delta_{m_{r-1}}F$, $\Delta_m F(x)=F(x)\overline{F(x+m)}$, has average box power $\gg_{\mathcal C,\gamma} H$ in the remaining $r$ directions over $t$. Apply [KKL Corollary 2.1](https://arxiv.org/pdf/2407.08636v3#page=13) with four summands. Each resulting direction separately has four independent coefficients $2t_i+c_0-c$ of size $O_{\mathcal C}(R)$, nonzero and with maximal atom $O(1/R)$. Thus C125's gcd count and Fourier argument apply without change, yielding
$$
                 \sum_J\|F_{\mathbf m}1_J\|_{U^d}^{2^d}
                        \gg_{\mathcal C,\gamma} (H/M)M^{d+1}
$$
for fixed $d\ge2$ on the partition into length-$M$ blocks. To undo the derivatives iterate
$$
  \sum_{|m|\le C M}\sum_J\|(\Delta_m A)1_J\|_{U^d}^{2^d}
                  \ll_{C,d}\sum_J\|A1_J\|_{U^{d+1}}^{2^{d+1}} .
$$
Indeed split the second factor by the $O_C(1)$ neighboring blocks and use C125's all-shifts Cauchy inequality on each block pair. This proves (114a) at $s=d+r-1$, common to all slots.

Finally C125's bounded approximation on the blocks now uses $r$ sets of duals. Fixing $k$ gives only $O_{\mathcal C}(H/M)$ intersections, and on each intersection all duals become translates in $y$ since each argument has coefficient one in $n$. Products of fixed complexity are covered by the same common-shift Gowers inequality. Each possible containing-interval endpoint still meets $O_{\mathcal C}(H/M)$ intersections since $k^2$ ranges over length $O(H)$ for that endpoint and each $k$ contributes only boundedly many nearby blocks. Thus the same [MRSTT Theorem 1.3(i)](https://arxiv.org/pdf/2411.05770#page=8) at fixed order and length $4M$ proves the dense comparison. Restore the genuine linear prime by (112) with the extra observables and weighted Cauchy. This proves (122).

**Mutual checks.** C2 checked the joint sieve tails, modulus budgets, stopping identity, large-dilate bound and original multiplicities. Both checked the signed marginal argument. C1 checked the slope count, omitted shifts, KKL hypotheses, repeated localization and containing-interval budget. These are internal checks, not external certification.
