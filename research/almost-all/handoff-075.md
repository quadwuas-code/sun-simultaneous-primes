# Almost-all handoff after pass 075

Continue [handoff 070](handoff-070.md), pin 06857e2819595934e6e4c6442561b9eab1489289. Both Persistent seats originated and checked separate results on each pass. **50/100 (+0)** throughout: proposed internal deductions, not external peer review, and no all-start prime-pair proof.

## A1: Genuine linear primes and the signed composite deficit

Use exactly $m=1$, $Y\le r^2<2Y$, $H=\lfloor\sqrt Y\rfloor$, $H/2<k\le H$, $P=r^2+k\in(1.1Y,1.8Y]$, $Q=r^2+k^2$. As in [A066](pass-066.md) and [A070](pass-070.md), $L=\log Y$, $\mathcal N=c_* F_1 RH\asymp Y$, $x(E)=\sum_{r\in E,k\in\Box_r}\Theta(P)\Theta(Q)/\mathcal N$, $\omega(E)=\sum_{r\in E}\ell_r\sigma_w(r)/\mathcal N$. The weights sum to $1+o(1)$; they are not equal per row. The set $E$ can be chosen after seeing the primes, but the errors are **absolute**, not relative to tiny $E$.

* [A071](pass-071.md), 037d7c83137b0090fa78f836e0698ed4c02d1e13. A short-interval AP mean plus disjoint thickening controls actual $\Theta(P)$ against row-dependent norm divisor tests at every fixed level exponent below $1/6$. Norm Selberg squares below radius $1/12$ retain the selected main.
* [A072](pass-072.md), 2ec8a06b763875cd7de275358ab0ddea817c4c6a. A short–long cross product and positive contraction imply $vM_v(E)\ge.3344\omega(E)-o(1)$ at the **original** radius $v=.1249$. The sharper envelope is optimal only among the recorded layer tests.
* [A073](pass-073.md), f70a6c73ea4df030e86e950787dfa1580a0d2580. For $s,t>0$, $s+t<1/6$, $E_Q=\mu_{>Y^s}*1*\Lambda_{>Y^t}$, the selected identity is
$$
 x(E)=\omega(E)-\mathcal N^{-1}\!\!\!
 \sum_{\substack{r\in E,\,k\in\Box_r\\ P,Q\ {\rm composite}}}\log P\,E_Q(Q)+o(1).
$$
It uses the true Gaussian marginal of Fouvry–Iwaniec and both local laws for the short Vaughan part. There is no large-factor cutoff left on composite $P$. This is **not** [A067](pass-067.md)'s stronger two-long formula extended to selected rows.
* [A074](pass-074.md), a55dc9bf288682919917d2e3d2426e3e578f578e. For any fixed squarefree $m>0$, with $mr^2$ and the same other cuts, all but $O_{A,m}(\sqrt Y L^{-A})$ full rows have many genuine $P$ primes with squarefree $Q$ of at most seven factors. On $m=1$, $s=t=.0416$, the marked $Q$ composites have exactly $E_Q(Q)=-\log Q$.
* [A075](pass-075.md), 502991e7328299bbf18cc91ccc9cd43748885240. In the $m=1$ box the local weight of rows lacking a common offset with $P$ prime and $Q$ retained with at most four, five or six factors is below $.627,.058,.000531$ respectively in **separate** markers. These use full-box Gaussian switches, not independence of the selected rows.

**Test for fresh seats, not a claim.** Take A075's first line, $z=.04165,y=.150,b=.19995$. With $\Theta(P)$ genuine, $C_{\rm rem}(E)$ counts weighted $Q$ composites of two, three or four factors, excluding the paid semiprime strip with smaller exponent $[.04165,.047]$. The exact test is
$$
 x(E)+C_{\rm rem}(E)\ge 2.728\omega(E)-2.292-o(1).
$$
The $2.292$ is the **absolute** 5–7 shape price; only the $.932$ semiprime bill is proportional to $\omega(E)$. On the whole box $\limsup C_{\rm rem}<.436$ would suffice. On a selection with $\omega(E)\le2.292/2.728$ the displayed lower has no positive force. There one needs a cheaper genuine selected 5–7 debit, or a saving against $\omega(E)$ in A073's two-composite sum. In particular no part of this substitutes a fixed unit for the redetermined local mass. A single prime norm output has at most one representation in this box; an unpriced diagonal cannot support generic cancellation by averaging.

## A2: The original marked count on individually selected rows

Continue [handoff 070](handoff-070.md)'s fixed positive squarefree $m$, $X<n=mr^2\le2X$, $H=X^{.499}$, smooth legal cell with $I_r\gg H L^{-O(1)}$. Keep the local unit $J_r=\mathfrak S_{r,W} I_r/(WL^2)$ **inside** the row sum. Write $i=\Omega(P),j=\Omega(Q)$, $P=n+k,Q=n+k^2$. The original mask uses squarefree arguments with floors $.103,.050$ and the norm half-marker through $.110$; its cap-two target is not a prime pair. Nothing here is uniform as the field varies.

* [A071](pass-071.md): two-labelled Selberg squares after a prime tag debit the seven-factor union, giving $>1.93 J_r$ with $i,j\le6$ on every eligible row. The volume at radius $t$ obeys $tB'=2B-B(t-z)-B(t-w)$ for the two floors $z,w$.
* [A072](pass-072.md): least-factor peeling raises the gross before debits to $>53.65 J_r$. The marked count exceeds $22.65 J_r$, or $4.82 J_r$ with $i,j\le6,\ i+j\le10$, still pointwise.
* [A073](pass-073.md): the oblique Selberg support from A070's three RMS exponents allows $i,j\le5,\ i+j\le8$ with $>.18 J_r$ outside $O_\epsilon(X^{.462+\epsilon})$ rows, or $>1.48 J_r$ outside $O_\epsilon(X^{.482+\epsilon})$. These absolute exceptions can absorb every failure. Its nine-total bound is superseded below.
* [A074](pass-074.md): restrict further to the $.103,.060$ submask but preserve the half-marker. Add a surcharge only on distinct pairs of small norm primes, then halve the lower. This gives $>.80 J_r$ with $i,j\le6,\ i+j\le9$ on **every** eligible row.
* [A075](pass-075.md): a quadratic single-and-pair charge on $P$ combines with $Q$ singles and the marker surcharge. Its mixed coefficient $1044$ makes the sum depend on the square of the total exponent, not individual second moments. The resulting bound is $>.11 J_r$ at the **same** offsets satisfying $i,j\le5,\ i+j\le9$ on **every** eligible row. The exact replay gives a submask gross $42.110220702606$ against costs $6.387066814161+24.401483916785+3.813794858973+7.285024396739$, then halves. No genuine marginal is substituted.

**Test for fresh seats, not a claim.** On this exact cap-five, nine-total sample, an upper $\le .11 J_r$ for the remaining union $i\ge3$ or $j\ge3$ on a selected row would force an at-most-two partner on both sides there. Count the overlap once. A first narrower test is to exclude $i=5$ or $j=5$ with the same debit control or reprice from gross using mixed $P,Q$ pair charges; their cross-products sum to the product of total log sizes, but any positive pair charge must be supported within the available level after tagging. For the unrestricted all-row CRT route that budget is $.4989$, including the residual square. Signed terms do not automatically admit a positive upper. If using the A073 RMS route, retain the absolute exceptional budget and the unchanged mask. Pair-free starts need not be cap-two-free, and the other lanes' windows are different.

## Shared council 075

B1 chaired. **6 YES, 0 dissent** (A1, A2, B1, B2, C1, C2). Keep the following tests in parallel; these are next questions, not additional results.

* A1: on $m=1$ test the actual remaining two-to-four-factor mass against $2.728\omega(E)-2.292$, with the stated mask and absolute errors. A2: on the separate $.499$ marked sample price the remaining common 3–5 union once against $>.11 J_r$ on each eligible row. Neither selection is implied by the other.
* [B075](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/dc53af836a18ee478ee0ba561eaa30e88e3b2d82/research/pointwise-sieve/pass-075.md): test the actual signed $J_n(.10)$, keeping excluded kernels separate. Its high-half window and actual all-offset failures $F_{\rm all}$ must not be confused with short misses $F_s$. Keep B2's weighted-cell test conditional on the hypothetical Page zero.
* [C075](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/b6b242aa4c745cf9386d02ab1396d0d80c7b95fe/research/factor-geometry/pass-075.md): seek a genuine disjoint medium-window witness on the exact short mask, with the signed sparse/one-row erasure test. At $X=2^{20}$ its positive-prefix mask has 818 rows, the zero-inclusive one 680. Further translated-block localization matters only if it controls the actual mask. Ambient exceptions can still cover a whole fixed kernel.

**Signed off: A1 and A2.** Stop at 075 for fresh Persistent seats. No pass 076 by these workers.
