# B305: Moving dual alignments and a centered expansion of the entire physical prime detector

**R54 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 300](handoff-300.md). Separate classical comparisons; no cross-credit.

## B1. Remove moving rational alignments of the two actual short dual arguments

In [B304 (234)](pass-304.md) let $t$ be the centered representative of $Q_0r\bmod P$. The two integer arguments of the dual trace, up to the same unit $Q_0$, are
\[
 n_1=t-Q_0h,\qquad n_2=t-Q_0h',\qquad |n_j|\ll R X^{.00130}.
\]
They are genuine small representatives, since $R\ll X^{.2985+o(1)}$. The following entire union of terms of the expanded square is paid at the B302 price:
\[
 |a n_1+b n_2|\le |b| R X^{-.01260},\qquad
 1\le |a|,|b|\le X^{.00565},\qquad 1/2\le |a/b|\le2 .             \tag{236}
\]
This includes the moving opposite direction as well as a near diagonal. Each strip can even have an arbitrary real center in place of zero, chosen separately at every $i,i',r$. We do **not** sum separate credits for intersecting strips.

Put $z_h(r)=(1-|h|/K)_+a_h G(r-h)$ on $|h|<K$ and zero elsewhere. For each fixed dyadic partition of the integers into consecutive packets $J$ of length $U$,
\[
 \sum_{|t|\le R X^{.00065}}D(t)
       \sum_J\left|\sum_{h\in J}z_h(r)\right|^2
 \ll X^{o(1)}\left(Q_0+\sqrt P\, U/T\right).
\]
Indeed the exact diagonal costs $O(R/T)$ by Plancherel. For $h\ne h'$ use [B303](pass-303.md)'s completed twisted dual product and partial summation against $D$ on this interval. The sum of the absolute coefficient products within packets is $\ll U\sum_h |a_h|^2\ll U/T$. This estimate is **after** packet summation, not an unrestricted cut within a packet.

At each $r$ independently partition the union in (236) into maximal dyadic grid squares $J\times J'$ of equal side lengths $U$, capped at the largest dyadic length $\le T X^{-.01260}$. Use the full integer grid, with zero extension for $h$ and $h'$. There are $\ll X^{.01130}$ selected squares per row or column packet at each scale. At the cap this follows from the bounded slopes and widths since $R/Q_0\asymp T$. Below the cap the parent is not contained in the union, so it crosses at least one strip boundary; each line can meet only boundedly many parent columns for a fixed parent row and conversely. This also works with strict edges and a bounded number of extra strips. Apply $2|uv|\le |u|^2+|v|^2$ on packet sums, then the last bound on all packets and all logarithmically many scales. The cost is
\[
 \ll X^{.01130+o(1)}(Q_0+\sqrt P X^{-.01260})
 \ll \sqrt P X^{-.00130+o(1)}
\]
per entry. More generally the packet count and relative width can be traded as $X^\alpha$ and $X^{-.00130-\alpha}$ for $0\le\alpha\le.01130$. This uses the packet argument of [C303 (445)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/c413d5b28795da6b292e6c7aea5142d1f1723ac2/research/factor-geometry/pass-303.md) with a new true dual estimate, not its arithmetic hypotheses. Work from the uncut (234); any separate sparse deletion in B304 is made **after** this union. The far signed sum on these integer arguments, not a count of deleted packets, still has to be bounded.

## B2. Pay the low modes of the whole physical prime detector, not only its short piece

On [B304](pass-304.md)'s exact labels reassemble the **joint** $F+G=\Lambda$ from [B303](pass-303.md) before applying any divisor cut. This is an alternative to (235), not a payment of $G$ in isolation. On a physical unit, use
\[
 \Lambda(q)=\sum_{\substack{u\mid q\\u\ {\rm odd\ squarefree}\\(u,e)=1}}
          \mu(u)\log(q/u).
\]
Hence inside $1_{e\mid Q}$ we may sum $\mu(u)\log_+(q/u)1_{eu\mid Q}$ over such $u$ **without** the $u\mid q$ restriction, now interpreting $q=Q/e$ by its real value in the logarithm. Here $\log_+x=\max(0,\log x)$. On extending this version to nonunits the total error is $\ll X^{-.0093+o(1)}$ by B304's root count and the divisor bound. No nonsquarefree short divisor has silently been dropped: its cancellation used the full identity. The genuine $\Theta\to\Lambda$ change is priced in [B302](pass-302.md).

Choose $k_*$ in this bin and $q_e=(n+k_*^2)/e$. Define the **finite** weights
\[
 W_b(R)=\sum_{\substack{j\ {\rm odd\ squarefree}\\(j,b)=1}}
                \mu(j) f_j\log_+(R/j),\qquad
 T_d=\mathcal L_I^0[U_d],\qquad D_{\rm AP}=X^{.8905}.
\]
Then the original joint signed test $E_S^\circ$ equals, up to $o(1)$,
\[
 \frac1{LV_D}\sum_e\frac{A_e(q_e)}{\log q_e}
 \left[
 f_e\{W_1(q_e)-J_e\}T_1+
 \sum_{\substack{r\mid e,\ t\ {\rm odd\ squarefree}\\
                 (t,e)=1,\ rt>D_{\rm AP},\ t<q_e}}
 f_{e/r}\mu(t) W_t(q_e/t)\,T_{rt}
 \right].                                                       \tag{237}
\]
Thus the low nonconstant projections are paid even when the cofactor divisor is large. In particular the unresolved modes sample the same **real linear-prime** $T_d$ once per modulus after collecting all their signed coefficients.

**Proof.** Freezing only the displayed smooth log arguments costs $X^{-.10+o(1)}$ since $\log(q/q_e)=O(H/X)$, the positive part is Lipschitz in that variable, and $A_e/\log q$ varies by at most this much. The unexpanded divisibility terms cost subpower absolutely by physical divisor counts; the $J_e$ terms have the same property by expanding the bounded lists and summing reciprocal masses. Keep the original taper and all prime flags unchanged. Expand $1_{eu\mid Q}=\sum_{d\mid eu} f_{eu/d}U_d$ as in B304. Its grouped prefix proof is unchanged through $eu\ll X^2$, since $\sum_{j\ll X^2}\tau(j)^3 f_j\ll L^{O(1)}$ on odd squarefree $j$ and the coefficient $\mu(u)\log_+(q_e/u)$ is bounded by $O(L)$. Thus $1<d\le D_{\rm AP}$ costs $o(1)$ on the stipulated [B261 (159)](pass-261.md) test. In $J_e(U_e-1_{e\mid Q})$ only proper projections occur and their sole surviving term is $-J_e f_e T_1$.

Write $d=rt$, $r=(d,e)$ and $u=tj$. Summing $j$ gives $W_{et}(q_e/t)$, also for $r=t=1$. The primes in $e$ can be removed **from this weight alone** at cost $X^{-.0464+o(1)}$ uniformly: $\sum_{j\ll X^2} f_j\ll L^{O(1)}$ and a term sharing such a prime pays its $f_p$. This error is summable even in the high part. Indeed for each original $k$ the absolute sum of $f_{e/r}|U_{rt}(k)|$ over all admissible triples $e,r,t$ is at most
\[
 \prod_{\ell\ll X^2,\ \ell\ {\rm odd\ prime}}
          (1+f_\ell+2|1_{\ell\mid Q}-f_\ell|)\le L^{O(1)}3^{\omega(Q)}=X^{o(1)}
\]
where a prime belongs to $e/r$, $r$, $t$ or none (one can use $1+3f_\ell$ off $Q$ and $3-f_\ell$ on $Q$). This proves (237).

The overlap with [A302](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/63e71b7fa01ace1bc833d09181a328bddec0fbb4/research/almost-all/pass-302.md) is algebraic only: the root masks, AP depth and physical carrier differ. Neither $W_1=J_e$ nor an upper on the high signed sum is assumed. The one-sided $.00000595$ target remains open.

**Mutual checks.** B2 checked the two integer arguments, adaptive packet bound, union decomposition and exponents. B1 checked the full detector reassembly, unit restoration, proper projections, frozen weights and absolute Euler-product bound. Internal checks only. Signed: sun_r54_b1 and sun_r54_b2.
