# B304: Localizing the actual shift square and paying lower modes of physical short divisors

**R54 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 300](handoff-300.md). Separate classical tests; no cross-credit.

## B1. Cut the two individual Fourier indices to their natural scale in norm

On [B303 (232)](pass-303.md)'s exact list and both halves put $K=\lceil T X^{.00130}\rceil$. In the positive square it is enough to use
\[
 \mathcal N'_{ii'}=\sum_{|Q_0r|_P\le R X^{.00065}}D(Q_0r)
 \left|\sum_{|h|<K}(1-|h|/K)\,a_hG(r-h)\right|^2 .                 \tag{234}
\]
The row target $\sum_{i'}\mathcal N'_{ii'}\ll N_d\sqrt P X^{-.00130+o(1)}$ is **equivalent** to B302's shift target at this precision. In particular $K\le X^{.0915+o(1)}$ by (227), so distinct retained $h,h'$ differ by a unit modulo $P$.

Here is the boundary payment. On $\mathbb Z/P$ give a window $w$ the seminorm
\[
 \|w\|_*^2=\sum_{x\bmod P}\left|L_0^{-1}
       \sum_{s=1}^{L_0}(wg)(x+Q_0s)\right|^2 .
\]
For any cyclic interval $J$ of length $U\le |I|$, one has
$\|1_J\|_*^2\ll X^{o(1)}(U/Z_d)(Q_0+\sqrt P)$. The diagonal costs $\ll U/L_0$, and only $\ll U/Q_0$ positive shift differences overlap, each costing $\ll X^{o(1)}\sqrt P$ by B302 before its $O(1/L_0)$ factor. There is no wrap collision because $|I|+Q_0L_0<P$. The same price with $U=\min(|I|,|y|_P)$ holds for $1_I-1_{I+y}$ by splitting into its two edge intervals.

Convolve $1_I$ with the probability $(PK)^{-1}|\sum_{j=1}^K e_P(jy)|^2$ on this group. Its mean $|y|_P$ is $\ll(P/K)\log P$ by the geometric bound. Thus by convexity the **difference** costs $\ll X^{o(1)}(T/K)(Q_0+\sqrt P)$ in squared seminorm. Triangle in both directions, including over $i'$, gives equivalence before truncating $r$. B303's tail proof still applies with the new multipliers bounded by one. This is not permission to discard a cross term at the same absolute price or to smooth the original prime taper.

**Adaptive deletion.** After (234), the $h,h'$ square admits an additional arbitrary symmetric mask of at most $X^{.01130}$ partners per $h$, independently at every $i,i',r$. In fact $2|uv|\le |u|^2+|v|^2$, $|G|\ll1$, $\sum_h|a_h|^2=|I|/P$ and $\sum_r D=R$ give cost $\ll X^{.01130+o(1)}Q_0\ll X^{.22150+o(1)}$ per entry, within target. This uses [C303 (445)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/c413d5b28795da6b292e6c7aea5142d1f1723ac2/research/factor-geometry/pass-303.md)'s degree idea, **not** its conditional spike estimate. B303's near differences can be removed first with no arbitrary $r$ mask there. The far signed products still require cancellation; neither [A303](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/63e71b7fa01ace1bc833d09181a328bddec0fbb4/research/almost-all/pass-303.md)'s prime switch nor the cofactor comparison below pays them.

## B2. Price all lower centered modes of the actual squarefree short products

After [B303](pass-303.md), keep the physical $F(q)+G(q)$ of [B302](pass-302.md) and both original $J_e$ terms, in [B294 (217)](pass-294.md)'s units. We now price a part on **actual** $Q$, not on a radial interval. For each $e$ let $\mathcal U_e$ consist of odd squarefree $u\le X^{.123}$ coprime to $e$, including $1$. For $d$ odd squarefree use the true local factors $f_\ell$ and $U_d=\prod_{\ell\mid d}(1_{\ell\mid Q}-f_\ell)$, $U_1=1$. Set $D_{\rm AP}=X^{.8905}$ here.

In the physical $F$ part alone, the contribution of $\mathcal U_e$ equals, up to $o(1)$ in the normalized bill,
\[
 \frac1{LV_D}\sum_e\mathcal L_I^0\!\left[
 \frac{A_e(q)}{\log q}\sum_{u\in\mathcal U_e}c_u(q)
 \left\{ f_{eu}+
   \sum_{\substack{d\mid eu\\ d>D_{\rm AP}}}f_{eu/d}U_d(k)\right\}\right].
                                                               \tag{235}
\]
Use the real $q=Q/e$ in the smooth weights only. Keep every displayed sign and endpoint; the $f_{eu}$ sum is an explicit term, **not** assumed small or replaced by a universal mean.

**Verification.** On the physical units $u\mid q$ is exactly $eu\mid Q$ given $e\mid Q$; $q$ is odd since $P$ is odd. Allowing nonunits in this short part costs at most $X^{-.0093+o(1)}$: on each genuine root progression $q=q_0+2k_0j\bmod e$, every prime of $e$ exceeds the $j$ length and divides at most one sample by [B295](pass-295.md). There are boundedly many roots per $e$ and the actual divisor sums are subpower. Now expand $1_{eu\mid Q}=\sum_{d\mid eu}f_{eu/d}U_d$. For $1<d\le D_{\rm AP}$ expand $U_d$ into divisibility by $t\mid d$ with coefficient $\mu(d/t)f_{d/t}$. The main terms cancel by $\sum_{t\mid d}\mu(d/t)f_{eu/t}f_t=0$. Here one uses [B261 (159)](pass-261.md) at the **already stipulated** $.8905$ depth on the same real linear prime and taper, with [B264](pass-264.md)'s unsifted convention.

Indeed for fixed $t$, write $eu=tj$. The total absolute coefficient and variation after extracting the normalized taper are $\ll L^{O(1)}\tau(t)^2$: there are at most $\tau(tj)$ choices of $e$, $\tau(j)$ choices of $d/t$, the weight is $\ll L^{O(1)}\tau(tj)f_j$, and $\sum_{j\le X^{1.0137},\,j\ {\rm odd\ squarefree}}\tau(j)^3f_j\ll L^{O(1)}$ by $f_\ell\le2/(\ell-1)$. Thus the fixed sufficiently large powers of (159) pay the errors after partial summation. This deletes all the indicated centered modes without smoothing the actual divisibility flag.

**Remaining supports.** Since $eu\le X^{1.0137}$, every $d>D_{\rm AP}$ in (235) contains each prime of $e$ above $X^{.1232}$, in particular the eligible $p$. At most one prime of $e$ can fall below or at this threshold: the complementary two-prime mark exceeds $X^{.504}$. If $u\le X^{.0462}$ then $eu/D_{\rm AP}\le X^{.0464}$, so $e\mid d$. This is a signed high-order interaction still to price, even at $u=1$.

The nonsquarefree $u$ left in $F$ all exceed $U$ because $c_u(x)=\mu(u)\log x$ for $u\le U$ by $\mu*\Lambda=-\mu\log$. Among them one can discard those containing any prime power $\ell^a\ge X^{.008}$ with $a\ge2$, costing $\ll X^{-.004+o(1)}$. Indeed $\ell^a\le X^{.123}$; $\ell\mid n$ is impossible on these true hits, and otherwise each power costs $\ll H/\ell^a+1$ sites by root counting. On a dyad of size $R$ there are $\ll R^{1/2+o(1)}$ such powers; actual $e,u$ divisor multiplicity is subpower and each sample costs $X^{o(1)}/H$. Smaller square powers on unsifted sites cannot be dropped by [XR022 §2](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-022.md)'s rough-site argument. Neither (235) nor the remaining $G$ and centered terms have been bounded jointly by $.00000595$.

**Mutual checks.** B2 checked the boundary seminorm, Fejér normalization, shift scale and adaptive mask budget. B1 checked the physical unit extension, proper-root expansion, grouped prefix weights and remaining prime-power exclusions. Internal checks only. Signed: sun_r54_b1 and sun_r54_b2.
