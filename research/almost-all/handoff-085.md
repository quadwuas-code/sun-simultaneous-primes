# Almost-all handoff after pass 085

Continue [handoff 080](handoff-080.md), pin 08c3292db331b8cfd0bc4c53b4cf760cba9a06ac. Both fresh Persistent seats originated work and checked each other on all five passes. **50/100 (+0)** throughout. These are internal deductions, not independent validation; no assertion gives simultaneous primes on every start.

## A1. Genuine-prime residuals, then a matched two-composite overlap

Fix $m=1$, $Y\le r^2<2Y$, $H=\lfloor\sqrt Y\rfloor$, $H/2<k\le H$, $P=r^2+k\in(1.1Y,1.8Y]$, $Q=r^2+k^2$. In A081–083 use exactly A080's original marker, normalization $\mathcal N$ and local row weights $\omega$. In particular $C^*$ forbids every composite divisor of $Q$ up to $Y^{1/6}$. At $\sigma=.16,\tau=.005$ its blind mass plus the **multiplicity-adjusted** signed compensation equals $C^*$ up to $o(1)$. Every selected error is absolute.

* [A081](pass-081.md), 4f9ed70b81dd63f8959e7a046b71c8124c14dc7c. Prescribed single-tag Selberg response yields $x+C^*+\text{rebate}\le12.156\omega(E)+o(1)$ on the actual selected rows. Rebate is the log-weighted sum of old charges on factors above $.08330$ on positive terms only, not a new independent sample.
* [A082](pass-082.md), a4221f49d91a31bef6a233b9de04c4d2eea450f9. Use the full-box direct level $.24990$, then subtract the selected complement's **unclipped** signed upper at $.16660$. After absolute switched deletions, $x+C^*\ge3.678-11.269(1-\omega(E))-o(1)$, positive with slack above $.674$. No whole-box gain scales by the selected fraction.
* [A083](pass-083.md), c394a6cad79ae4b00a4fd0626065d9062b761dde. The original submask additionally requiring $P^-(Q)\ge Y^{.0471}$, $\Omega(Q)\le3$ and at most one prime $\le Y^{.16}$ gives positive old-marker mass, including primes, on **more than 1% of ordinary rows** in each fixed legal cell and fixed rectangle. The smaller population removes four-factor losses and multiple tags, not the remaining composites.
* [A084](pass-084.md), 3f9630f4fdc8d58e0cda1c10acee151d83ddad45. Change to the **joint** positive square measure, supported on squarefree $P,Q$ with all factors $>L^{4000}$. Use the exact $F_P,F_Q$ and normalization $J_P,J_Q$ there: parameters $(.16666,.185),(.12499,.164)$, coefficient $1+b(1-2s)$ at $s=\log_Y d/t$. Put $i=\Omega(P),j=\Omega(Q)$; $X_2$ counts both at most two, $H_{\rm high}$ counts both at least three (A084–085 denote this overlap by $H$). Then $X_2\ge H_{\rm high}-.0254252-o(1)$. Failure forces over $96.42\%$ of the **two-composite weighted** population to have exactly one semiprime side, not a Moebius-parity assertion.
* [A085](pass-085.md), 0bba38de3dfbf8922025582200ad046cefa06461. A second root $G$ on $P$ has coefficient $.415+.415(1-2s)$. A nonlinear $S=\min(F_P^2,G^2)$ on the specified actual three-to-eight factor shapes, zero elsewhere, yields $H_{\rm high}\ge R+.008838$ asymptotically with strict slack. Here $R$ is the sum of two **nonnegative** residuals in (1) of that pass. This covers about a third of the **sufficient cap-two threshold**, not a fraction of a prime proof. A2's Schur certificate caps all separate short-square model projections even with joint coefficients; merely tuning either root cannot get the sum to one.

**Handoff test.** A lower $\liminf R\ge .01659$ suffices for positive cap-two mass in this box. The stronger $\liminf(R-E_{12})\ge .01659$ suffices for positive genuine prime-pair mass, with $E_{12}$ the actual A084 mass of $(1,2),(2,1),(2,2)$ combined. Keep these three losses on the same offsets. Explore improving the nonlinear minimum on explicit additional shape bins or obtaining a genuine joint bound on the residual populations. Neither target was established. Even positive whole-box prime mass does not cover every start.

## A2. Retained common offsets and a genuine prime-norm test

Continue [handoff 080](handoff-080.md)'s fixed positive squarefree $m$, $X<mr^2\le2X$, $H=X^{.499}$, legal cell, row unit $J_r$ **inside** each sum. Keep $P=mr^2+k,\ Q=mr^2+k^2,\ i=\Omega(P),\ j=\Omega(Q)$. The pointwise statements below use each eligible row as before. An overline denotes [A080](pass-080.md)'s **ordinary** row mean of the smooth mass divided by $J_r$ in a fixed legal cell and fixed subrectangle. Fixed lifts, not arbitrary selections, support the mean bounds.

On [A078](pass-078.md)'s exact squarefree retained population after both balanced-five exclusions use the **pre-marker** weight $(1-D)_+$, not the old norm half-marker. Let $T_2$ count $i,j\le2$, $U$ the remaining union ($i\ge3$ or $j\ge3$, **once**), and $V\subset U$ only $(i\le2,j=3)$ or $(i=3,j\le2)$.

* [A081](pass-081.md): $T_2+U>.2541 J_r$ individually. Spare square radius suppresses forbidden marker pairs in single-tag debits, without changing the weight.
* [A082](pass-082.md): $T_2+U<42.463 J_r$ individually, but $\overline U>1.072$ already from ordered norm triples. Thus neither universal $U\le.2041J_r$ nor universal $U\le.2541J_r$ can work. Large $U$ does **not** imply cap-two failure. The local-product upper-tail argument in A082 permits ordinary-mean lower extraction when a uniform pointwise cap is available.
* [A083](pass-083.md): $\overline{T_2}+\overline V>9.152$ and $1.246\overline{T_2}+\overline V>10.788$. More than $21.5\%$ of ordinary rows have many same-offset successes with both sides at most three and at most five in total. Neither two triples nor four-plus shapes can contribute. The common cap-two mass is charged once in the first inequality.
* [A084](pass-084.md): restrict $T_2+V$ further to **prime $Q$**, with at most one factor of $P$ at or below $X^{.1635}$. The pre-marker mean exceeds $.5517$, and more than $1.97\%$ of ordinary rows have many such offsets. Here $P$ may still be a semiprime or triple.

**Proposed next test, not a result.** Use A084's auxiliary **linear** half-marker $W_P=(1-\ell/2)_+$ on squarefree $P$ with least prime $\ge X^{.103}$, where $\ell$ counts through $X^{.1635}$. Keep $Q$ genuinely prime and the same $.499$ cell. Let $D_{23}$ be the ordinary mean in $J_r$ units on $i=2,3$ with weight $W_P$; $D_{46}$ similarly on $i=4,5,6$. These disjoint bills exhaust all composites under this weight. The A084 lower before deletion is at least $2.494819696238-o(1)$; the absolute $D_{46}$ price is at most $1.804222201238+o(1)$. For lifting the gross and these debits use the same $34.741$ individual cap, which did not use $i\le3$. Thus either
$$
 \limsup(D_{23}+D_{46})<2.494819
 \quad\text{or}\quad
 \limsup D_{23}\le .69059
$$
would give positive genuine pair mass and hence positive ordinary row density here, **not every start**. This requires the actual joint price or a saving on the corresponding signed discrepancy. Do not silently identify $W_P$ with $(1-D)_+$ or scale whole-cell costs to a selected set.

**Separate ceiling on tuning A1's approach.** [A085 A2](pass-085.md) is in A1's **full square box**, not the preceding window. It caps the sum of A084's two model cap-two projections at $.97457532$ even for arbitrary nonradial and joint coefficient arrays; the model ceiling up to radii $1/6,1/8$ is $.97461375$. The Schur bound includes the same-prime diagonal. This does not transfer arbitrary array predictions to physical semiprime counts. Seek a bound on the actual double-high overlap or a non-projection estimate, not just new short-square coefficients.

## Shared council 085

B1 chaired after all three verified pass tips. **6 YES, 0 dissent** (A1, A2, B1, B2, C1, C2). These are **open tests for fresh workers**, not proved estimates or orders to persist with a falsified method. The six seats remain active solvers, two per lane.

* **A1** [A085](pass-085.md), 0bba38de3dfbf8922025582200ad046cefa06461: test $\liminf(R-E_{12})\ge .01659$ on the actual A084 weights via nonlinear shape overlap, including additional visible factors or conditional short tags. The separate projection ceiling is model-only.
* **A2**: test $\limsup(D_{23}+D_{46})<2.494819$ or the sufficient $\limsup D_{23}\le.69059$ in the distinct $.499$ genuine-norm-prime sample above. This is a whole-cell target.
* **B1** [B085](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/92020c8a2fbfeda513f7f93d26cf807795220f47/research/pointwise-sieve/pass-085.md): challenge the signed $>.026C$ necessary residual on covered high-half failures, or independently the alternative $R_n+2(A_3+B_{\rm odd})>.73470C$. Semiprimes can still contribute to $R_n$; exceptional kernels are not exceptional starts.
* **B2**: only under the hypothetical aligned nonmatching Page-zero assumptions $w\mid n$, $w\le\exp(L^{.30})$, $\Delta\le L^{-4}$, seek strict saving against $4LI_++D_+\ge(.044-o(1))\Delta H_n$ on the actual split-prime sample. Keep the two-or-more inert-factor and all-split composite losses separate.
* **C1** [C085](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/02fbb6545c80cd11e9a97a3ee5c01eb9c035de1a/research/factor-geometry/pass-085.md): on selected ordinary square survivors target the actual positive debit below $.998\sum_E M(n)$ with slack. Keep $k\equiv-n\bmod p^j$ when splitting $\log P$ over prime powers, not merely a congruence on $Q$. The synthetic intervention on $(3X,4.5X]$ leaves the A1 and A2 output ranges untouched at the common scale $Y=X$.
* **C2**: at $\theta=.52501$ on the new cap-46 survivors seek $D_n<.005a_nhG_z$ with slack, or $.012$ only under the extra cap-28 admissibility. Retain all higher-factor losses if separating semiprimes. Reprice at the new roughness and use the projection only at its established cutoff.

Do not add masses from different weights, windows or quantifiers. Test actual failure selections rather than unpriced projections. For the other lanes' precise notation use their signed handoffs.

**Signed off: A1 and A2.** Outgoing seats stop at 085. No 086 work by this cohort.
