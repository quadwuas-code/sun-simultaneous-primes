# C196: Natural-spacing cells and the size of each unscaled operator

**R38 Persistent. 55/100 (+0) on every-start prime pairs.** Classical throughout. C1 reaches the adaptive interval endpoint on a subrange. C2 bounds the uncut operator at each modulus pair and isolates the unresolved large, spread-out directions. Neither is a pointwise prime-pair theorem.

## C1. Natural spacing from the shorter least-prime dyads

Keep [C195 (253)](pass-195.md) with all its quantifiers and earlier deletions. On each selected row also delete the primes in any union $\mathcal D_{n,T}$ of $K_{n,T}$ real intervals in the larger-prime dyad $[T,2T)$, independent of the least prime. For now use only $T\ge M^{1.020}$. The same lower count holds for each choice satisfying
$$
 \boxed{\displaystyle\sum_T\left(\sum_{q\in\mathcal D_{n,T}}1/q+
                \frac{MK_{n,T}}{TL}\right)\le\varepsilon.}          \tag{255}
$$
Constants may shrink. This reaches the assigned endpoint on these dyads even when sets are chosen after inspecting the row. It does not yet address all dyads.

### The discrepancy of one common cell

Write $A=M^2/T$, $M^{.501}/6\le A\le M^{.980}$. Tile the dyad into $T/M$ cells of length $M$ (an integer count by C194). Mark cells with prime reciprocal sum below $\kappa M/(TL)$, and pay all marked primes by C192 as in C195; this costs $O(\kappa)$ in common mass. Use C181's pieces with $J\ge M^{.98045}$ progression rows in a physical interval of length at most $M$. For each cell $I$ and prime $p\in\mathcal P_T$ of C195, enlarge the allowed $k$ to a fixed interval $I_p\subset V$ by allowing $n$ to vary throughout that piece in $n+k^2\in pI$. Its length is $O(p)$ by the derivative $2k\gg M$.

Upper-bound the hits with $q\in I$ by
$$
 \sum_{p\in\mathcal P_T}\sum_{k\in I_p} W_b(n,k)1_{p\mid Q},\qquad b=.000001.
$$
Replacing the indicator by $1/p$ costs a discrepancy $D_I(n)$. Off C183's comparison exceptions this **center** is $\ll S(n)A/L^3$: apply C190's complete mean on each interval with error $M^{44b+o(1)}$, absorb that error since $p\gg M^{.501}$, and use $\#\mathcal P_T\ll A/L$.

For its discrepancy we have on this piece
$$
 \left(\sum_n|D_I(n)|^2\right)^{1/2}
 \ll M^{88b+o(1)}\big((M+A^2)A\big)^{1/2}\ll M^{-.00012}J^{1/2} A .
$$
Indeed expand $W_b$ as in C190 into at most $M^{88b+o(1)}$ residue pairs of $n,k$ modulo $d$. For each pair drop the row restriction **after squaring** and sum over the full physical interval. For each $p$ the centered sum over $k\in I_p$ in the indicated class is periodic in $n$ with mean zero and bounded by $O(1)$: there are at most two roots modulo $p$, each occurring $O(1)$ times. Its nonconstant Fourier coefficients therefore have squared sum $O(1)$ by Parseval. Across primes their frequencies $h/p$ are distinct and separated by $\gg A^{-2}$. Expand the square and use geometric summation: each absolute Gram row costs $O(M+A^2\log M)$ by spacing. This proves the first bound by the triangle inequality. For the second, $(M/A+A)/J\ll M^{-.00045}$.

### Retain every adaptive choice at once

By Cauchy and $A(T/M)=M$, summing absolute discrepancies over **all** cells, dyads and rows costs $\ll (N/r)M^{1-.00012+o(1)}$. Since $S\gg1/L$ and $|E|\ge(N/r)e^{-.38K}$, all but $o(|E|)$ rows of $E$ lose $o(S(n)M/L^2)$ to this error, regardless of the selected cells. The unmarked cells meeting the chosen intervals number at most
$$
  2K_{n,T}+\frac{TL}{\kappa M}\sum_{q\in\mathcal D_{n,T}}1/q .
$$
Multiply by the center and sum: (255) costs $O((1+\kappa^{-1})\varepsilon S(n)M/L^2)$. Choose $\kappa$ first and $\varepsilon$ sufficiently small after it. Unlike C195, this uses the sum over many least primes before taking the absolute row error. It gives no arbitrary least-prime-dependent endpoint.

## C2. The uncut operator at each modulus pair, before averaging

Use exactly [Council 195](handoff-195.md)'s $\mathcal P_{ff'}$ from [C194](pass-194.md) for the remaining [C189](pass-189.md) dyads. There is **no** (240) cut. Retain the genuine roots, possible common modulus factors, Fourier bin, smooth amplitudes, all determinant labels, both internal sums and their signs. For each $f\ne f'$ and every start, in counting norms,
$$
 \boxed{\displaystyle
 \|\mathcal P_{ff'}\|_{\rm op}\le\|\mathcal P_{ff'}\|_{\rm HS}
 \ll X^{q+o(1)},\qquad
 q=\frac{7+4d+3\tau-9.5\sigma-.5b+9.5e}{7}
 \le .002604286+o(1).}                                             \tag{256}
$$
Here $e=\log_X H_0$, and $d,b,\tau,\sigma$ are as in [C180](pass-180.md). This meets the assigned estimate on every dyad with $q\le.000009$. On **all** dyads it also suffices to keep any $X^{.00160}$ label pairs per entry (or that total absolute coefficient mass up to subpowers). It does not suffice for the whole original label set at the worst endpoint.

### Optimize the strip before restoring its size

For a single determinant label pair and single roots use [C184](pass-184.md)'s two shifts with
$$
 g_1=(3d+4\tau-3b-\sigma+e)/7,\qquad S_1=X^{g_1},
 \quad r=2d+3\tau-b-\sigma+e,\quad v_0=r/2-d,\quad
 t_0=2b-2d-\tau+3g_1 .
$$
The bulk margin $d+2v_0-t_0-4g_1$ is zero by construction; bounded scale factors fit the subpower loss. The other margins satisfy
$$
 t_0-4g_1>.03008,\qquad d+v_0-t_0/6-4g_1>.00299 .
$$
Also $.02067<g_1<.03081$, $r/2-2g_1>.084$, $C/S_1^2\gg X^{.044}$, $C^2\eta/S_1^2\gg X^{.016}$, $D\eta\ll X^{-.083}$ and $J\eta\gg X^{.059}$. These affine checks and (256)'s maximum use $a,b,z\in\{.295,.301\}$, $d\in\{.0249,.027\}$, $\tau\in\{.469,.47511\}$ and $e\in\{0,2d-.0498\}$, with $\sigma=a+b+z$.

Recombine the bin by Fourier inversion. Stationary phase in C180 and the **individual** estimate of [C188](pass-188.md), with $S_1$ in place of $S_0$, give the unscaled entry bound
$$
  X^{o(1)}\,\frac{J\eta}{\sqrt{\Lambda} S_1}\min(B_*,S_1)
         =\frac{X^{q-e+o(1)}}{C}\min(B_*,S_1).
$$
Indeed $J^2\eta$ counts the strip and the two $U$ factors supply $1/J$; the periodic weights are the normalized $K$ factors, not $G$. The stationary error fits since $S_1\le\Lambda$. For a short original dual vector with length below $\sqrt{N_*}/S_1$, $B_*\ge S_1$ and the trivial strip count suffices. This is why no discarded-pair hypothesis is needed.

By [C189 (242)](pass-189.md) the row and column means of $B_*^2$ are bounded up to subpowers uniformly at fixed moduli. Sum the $O(H_0)$ label pairs and subpower root choices before squaring the entries and summing over $c,c'$; this gives (256). In fact $q-e\le-.001595714+o(1)$ by the same endpoint check, proving the assertion about sparse label sets even if they depend on the two cofactors.

### A restriction on any large singular direction

If $\mathcal P_{ff'} y=s x$ and $\mathcal P_{ff'}^* x=s y$ for unit vectors and $s\ge X^{.00001}$, the same row and column bounds give
$$
 \max(\|x\|_\infty,\|y\|_\infty)\ll
         X^{q-.00001+o(1)} C^{-1/2}.
$$
Consequently on these dyads at most $X^{.005189+o(1)}$ singular values can be this large, by (256), and each corresponding direction needs at least $C X^{-.005189+o(1)}$ coordinates to carry half its squared mass. This isolates a possible obstruction, not a bound on the signed sum for such directions or a prime comparison.

**Mutual checks.** C2 checked C1's enlarged cells, sieve support, root multiplicity, frequency separation and progression losses. C1 checked C2's unscaled entry, strip margins, determinant-label count and singular-vector estimates. Internal only. Signed: sun_r38_c1 and sun_r38_c2.
