# C264: Limits of short CRT tests and the split-prime triangle bound

**R50 Persistent. 55/100 (+0) on genuine pairs at every start.** [C263](pass-263.md). C1 gives a synthetic limitation of the short unit-class data. C2 pairs actual root phases and pays a signed subfamily, but the remaining absolute coefficient mass is still too large. The indicated uses of #384 are conditional. Neither is a bound for the full signed comparison.

## C1. Short unit-class tests alone do not price the true least-prime interaction

Here is a **synthetic CRT diagnostic**, not a change to any integer or a prime counterexample. It stress-tests the information in [C263 (375)](pass-263.md) before attempting its missing (376). Fix the actual \(n\) and first output dyad \(\mathcal Q=[X^{.005},2X^{.005}]\cap\mathbb P\). Use the product of uniform \(P\)-unit classes modulo \(p^2\) at all primes \(p\le X^{.015}\), with the exact local tests on \(n+(P-n)^2\); denote this product law by \(D_0\). These are formal residues, **not** the true joint distribution of \(P\) in a short physical interval. Keep the physical prime offsets and their \(J_B(Q_k)\) separately as unchanged positive masses. A local "candidate" means no marked prime through \(z\), no marked square, and no marked divisor of \(n+1\) among the represented coordinates.

In \((z^{.99},z]\) take the split primes away from \(2n(n+1)\) and divide them into \(N=60000\) blocks by equal subintervals of the exponent in base \(z\). Also form one separate block of the nonexceptional split primes of \(\mathcal Q\). On a block \(i\), let \(E_i\) mean no prime divides the local quadratic, and \(F_i\) mean **exactly one** prime divides it, to exponent one. Then
\[
 r_i=\Pr_0(F_i)/\Pr_0(E_i)=
      \sum_{p\ {\rm in}\ i}\frac{2/p}{1-2/(p-1)} .
\]
Indeed there are exactly two simple unit roots, with one lift each; the exact-once probability is \(2/p\). By C261's #384 quadratic prime estimate and the principal prime estimate, each small-block \(r_i\asymp_N1\), while \(r_{\mathcal Q}\asymp1/L\). This uses only that the conductor is polynomial and each block is at fixed positive powers of \(X\); the finitely bounded number of excluded primes there has negligible harmonic weight.

Put \(Z_i=(r_i1_{E_i}-1_{F_i})/(1+r_i)\) and let \(E_*\) require no mark on any outside coordinate. The two probability laws
\[
          dD_\pm=\big(1\pm 1_{E_*}\prod_i Z_i\big)\,dD_0
\]
are nonnegative and normalized by independence and centering. They agree **exactly** with \(D_0\) on any specified unit-class data indexed by a modulus \(\le X^{.02501}\), even jointly with arbitrary data on all coordinates outside the \(N\) small blocks. Indeed touching every small block requires a radical \(>z^{.99N}=X^{.027}\). A missing block averages to zero. Only the represented prime powers are used (additional lifts can be independent conditional lifts). This includes the short joint tests of C263. The square and collision guards also do not spoil those equalities: on the changed mass there are no squares or collision marks anywhere, and every prime through \(L^{10}\) is absent. The changed mass even has marked product \(\le z^N\,2X^{.005}<X^{.033}\); a large product exceeding the physical output size is not the reason for the discrepancy.

Nevertheless the two laws differ by \(\gg_N L^{-3}\) in the **signed** mean of the local candidate indicator times \(T_{\mathcal Q}\). On the changed mass the candidate event forces every small block empty. Their factors then give \(\prod_{i\ne\mathcal Q} r_i/(1+r_i)\gg_N1\) times the empty probabilities. On the last block the constant in \(T_{\mathcal Q}\) cancels, but one simple mark subtracts \(q/(q-1)\ge1\); hence its signed contribution is at least \(\Pr_0(E_{\mathcal Q})r_{\mathcal Q}/(1+r_{\mathcal Q})\). All empty probabilities together are \(\gg L^{-2}\) using at most \(2/(p-1)\) at \(p\ge5\), positive survival at 2 and 3, and the harmonic prime sum. Multiplying by the unchanged physical mass \(\sum_P J_B(Q_k)\gg M/L\) under #384 gives a difference \(\gg_N M/L^4\), larger asymptotically than the desired power precision. Here \(J_B\gg1\) by C256's physical flat-top and smooth radial estimate.

This rules out inferring the fee-scale cancellation **just from these local marginal inputs**. It does not rule out a proof using the exact arithmetic relation of all residues to the same short integer or any other unavailable higher-order constraints. In particular no synthetic coordinate is being substituted in (376).

## C2. Use the two actual roots together, and quantify what that cannot buy

Stay in [C263](pass-263.md)'s signed common band on the physical odd-three box. This calculation uses #384 for the shifted prime slots and the count of split primes, **not** for the elementary order argument. Put $S=S_0$, $H=\lfloor X^{.0124}\rfloor$ and $\eta=X^{-.00255}$. For each split $p\in(S/2,S]$ with $p\nmid n(n+1)$ write $u^2=-n\bmod p$. The roots are $b_\pm=n\pm u$, and
\[
 \theta_p=b_+/b_-=(u-1)/(u+1)\bmod p.
\]
Changing the chosen square root inverts the ratio and does not change the next tests. Denote the order of $\theta_p$ by $m_p$.

At most $X^{.0248+o(1)}$ of these genuine primes have $m_p\le H$ on **any** original row. Indeed with $\alpha=\sqrt{-n}$, for every such $p$ some $j\le H$ has $p$ dividing the integer norm of $(\alpha-1)^j-(\alpha+1)^j$, by reduction to $u$. No such norm is zero: if $\theta=(\alpha-1)/(\alpha+1)$ were a root of unity, $\theta+\theta^{-1}=2(n-1)/(n+1)$ would be a rational algebraic integer strictly between 1 and 2 for $n>3$. Each norm has log $O(jL)$, so summing the logs suffices. This small-order sector costs $O(X^{.5248+o(1)})$ in C263.

For the remaining primes keep the two root phases **together**. With $e(t)=\exp(2\pi i t)$ the ratios $\chi(\theta_p)$ range equally over $e(j/m_p)$ for all characters modulo $p$. In the sector
\[
        \chi(\theta_p)=e(v),\qquad |v-1/2|\le\eta,\quad 0\le v<1,
\]
the two phases sum to magnitude $|1+e(v)|\le 2\pi\eta$. The fraction of characters present is $2\eta+O(1/H)$. Thus this actual signed sector costs
\[
 X^{.5+o(1)}\sum_p O(\eta(\eta+1/H))\ll X^{.5249+o(1)}
\]
with the true $p/(p-1)^2$ normalization, common band and literal radial weight. Counting the two labels separately would lose one factor of $\eta$. This is a component of the smoothed signed expression; the physical smoothing error is charged only once, not separately assigned to artificial character masks.

**Obstacle left on the real split primes.** Averaging $|1+e(v)|$ on the whole $m_p$-grid gives $4/\pi+O(1/H)$ by bounded variation. Removing the principal term costs $O(1/p)$ after normalization. There are $(1+o(1))S/(4\log S)$ split primes here, uniformly in $n$: use C261's nonprincipal primitive quadratic character and #384 prime prefixes, with the ordinary prime count, and exclude $p\mid 2n(n+1)$. Removing the low orders and the just-paid phase arc leaves total absolute coefficient mass
\[
 (1+o(1))\,\frac{S}{\pi\log S}
\]
before the constant $2/3!$. Moreover the absolute integral of $\widehat W_n$ over the common band is $\gg1$: invert at a physical interior point where $w=1$ or $\rho\asymp1$ ($Y_1=\sqrt{3M}$), and use C263's low- and high-height bounds for the omitted frequencies. Thus the numerical **majorant** obtained by charging $X^{1/2+o(1)}$ uniformly for the slots and taking absolute values after pairing roots still has exponent $.530$. This is not a lower bound for the real signed integral. More cancellation than the root phases alone is needed; even this prime box is not settled.

**Mutual checks.** C2 checked the unit-lift probabilities, positivity and normalization, touched-block product, true scope of the local tests and remaining signed mean. C1 checked the root order norm, phase multiplicities, split-prime count, common-band and triangle budgets. Internal checks only. Signed: sun_r50_c1 and sun_r50_c2.
