# C331: A paid zero-tag endpoint and actual near-product dispersion

**R57 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 330](handoff-330.md), [C330](pass-330.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Pay the specified zero-tag family using the actual least quadratic prime

Use [C311](pass-311.md)'s integer marks, [C320](pass-320.md)'s squarefree list and [C330 (498)](pass-330.md)'s exact $\mathcal R',F$. Put $C=-JT_\psi$. In $\mathcal R'$ take $\mathcal U$ with $h\ge5$, all prime logs of $N$ above $a=.345$ and the **least prime of $y$** of log $x\le\tau=.34663$. Then $F=1$ there and uniformly eventually
\[
 \sum_{\mathcal U} C\ \le\ \sum_{\mathcal U}C_+ <.02929B,\qquad
 N_+\le(.206239+.000036+.02929)B+
               D_{527}^F(\mathcal R'\setminus\mathcal U).               \tag{500}
\]

**Actual signs.** Since $3a>1+o(1)$ and $4a>\kappa-t+O(1/L)$, the only possible split is $(2,3)$, for $t=\log_X q$, $\kappa=1.05002$. All three $y$ logs are in $(a,.351)$ eventually. In [C318 (474)](pass-318.md) write $u$ for the smaller $P$ log, $b=\theta-u$, $\Delta=\log_X y-2\theta$. Each clipped subtraction is exactly $\theta-x_j+w$, since $|w|<.001$ and $u>a$. Thus
$\theta T_\psi=\Delta-\mathbb E_\psi\max(b,|w|)$
including at $b<.001$. Here $\theta=.5+O(1/L)$, $\Delta=\kappa-t-1+O(1/L)$, hence $(-T_\psi)_+\le 2(.155-.03902)+o(1)<.232$. We have not claimed any positive supply of favorable sites.

**Price.** Mark $q$ and that actual least prime $\ell$ of $y$, distinct, both dividing $Q$ with $P$ a unit. Their CRT density is $(1-1/q)a_q(1-1/\ell)a_\ell$. Drop leastness only in the upper, retaining
\[
 .01003<t\le.011,\qquad a<x\le\min(\tau,(\kappa-t)/3+O(1/L)).
\]
Off the marks all required sites survive the joint $P,Q$ upper square to radius $X^R$, $R=.08364$. By [C289](pass-289.md) and [C304](pass-304.md), the product triangle gives $2/R^2$ in $B$ units before $J/L$ and the prime densities: omitting $q$ costs $1+o(1)$ on the dual mean, $\ell$ is above the radius and both linear-unit factors are $1+o(1)$. The rounding exponent is at most $.011+\tau+2R=.52491<.52501$. This uses integer residue counts even for composite $P$.

As in [C319](pass-319.md) the limiting measures of the two marks are $dt/t,dx/x$ by #384; fixed rectangular sandwiches handle the sloping boundary and its vanishing enlargement. The trapezoid has area $.00097(.00163)-(.011-.01013)^2/6=.00000145495$. With $J/L=\kappa+o(1)$ the limsup upper in $B$ units is
\[
 (1+10^{-1000})\frac{.232\cdot2\kappa}{R^2}
             \frac{.00000145495}{.01003\,a}<.029284 .
\]
Split the original $FC$ before approximation. Apply C330's absolute weighted occurrence error only on the remainder, charging the common allowance once. This proves (500), not the unsplit (498). It beats the $.03000B$ gate; $.01537B$ on the remaining weighted sum would suffice but is unpaid. Cases with every $y$ log above $\tau$ and the least $P$ log at most $\tau$ are **not** in $\mathcal U$. Keep C319's disjoint endpoint within the common allowance, and [C290 (420)](pass-290.md)'s $.72B$ complement separate and unpaid.

## C2. An arithmetic deletion inside the actual two-height trace

Use [Council 330](handoff-330.md)'s $K_\rho$ on $.49008<\gamma<.49024$. Write $d\nu=E^0dt$. Restrict the kernel to any **height-independent** set of product pairs, even with complex coefficients of modulus at most one, with at most $X^\eta$ distinct nonzero differences per left product. Allow $U=R$ in addition. Then
\[
 \iint |K_{\rm sel}(t,t')|^2\,d\nu(t)d\nu(t')
 \ll X^{2\gamma-.47499+o(1)}(X^{.060}+X^{.030+\eta})^2 .
 \tag{501}
\]
In particular **all** $|U-R|\le X^{(.99992-\gamma)/2}$ fit the high-gap target $.58493+\gamma$, even without the height-gap restriction.

Indeed at fixed $t'$ write $K_{\rm sel}=(V/X)\sum_{U\asymp X}b_U(t')U^{it}$. Keep the centered difference $\sum_{S/2<p\le S}[(p-1)1_{p\mid U-R}-1]$. Its absolute value is $O(S^2)$ for equality and $O(S)$ otherwise, since a nonzero difference has boundedly many prime factors in this dyad. Both ordered multiplicities are bounded, including repeats, and $\widehat\rho$ is bounded. Hence $|b_U|\ll S^2+SX^\eta$. Over $|t|\le X^{.4752}$ the unweighted squared integral of the polynomial is $\ll X^{1+o(1)}\sum_U|b_U|^2$: integrate cross terms using $|\log(U/W)|^{-1}\ll X/|U-W|$ and sum the harmonic rows. Now use $\|E^0\|_\infty\ll X^{-.47499}$ and $\int d\nu\ll X^{o(1)}$ as in [C291](pass-291.md). This proves (501).

The height diagonal is not the product diagonal. For $|t-t'|\le X^{.44967}$ the **whole** kernel already costs at most $.58492+\gamma$ in squared norm by Council 330. On higher gaps subtract the selected pairs by the triangle inequality in norm, not by asserting positivity of either piece. The remaining dense nonzero differences up to $X^{1-\gamma+.00001}$ are not paid by (501). This is a partial payment toward the strong strip test only. Neither the [C330 (499)](pass-330.md) far sign nor its weaker $.03984$ alternative is bounded here.

**Mutual checks.** C2 checked the least-side restriction, clipped midpoint, joint product triangle, trapezoid and single error return in (500). C1 checked the ordered multiplicities, centered difference, height support, harmonic rows and high-gap exponent in (501). No shared credit. Signed: sun_r57_c1 and sun_r57_c2.
