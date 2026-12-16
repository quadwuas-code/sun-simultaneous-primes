# C274: Fixed relative precision on the actual list and a spectral slot test

**R51 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [C273](pass-273.md), [Council 270](handoff-270.md). Under external #384, C1 bounds the true marked count on every row to a very small fixed relative tolerance and compares the signed center to the fee. C2 pays a family of sparse or low-norm relations among actual prime slots. Neither gives the required one-sided power bound.

## C1. Price the physical add-back and bound the genuine marked tests to fixed relative precision

Use [C261](pass-261.md) and external #384 on **each actual row**, including any genuinely unresolved A011-deficient row, without a typicality screen. Write \(C_n=|\mathcal C_n|\), \(G_z=\prod_{p\le z}(1-\nu_p/(p-1))\), \(A_i=\sum_{q\in\mathcal Q_i}1/(q-1)\), \(\mathcal B_i=\mathcal B_{11000,B_*}(\tau)\) of [C267](pass-267.md). Put \(\epsilon_1=10^{-85000},\ \epsilon_2=10^{-39000}\) (fixed, not powers of \(X\)). For all sufficiently large \(X\),
\[
 \begin{split}
 \frac{B_i(X)\Gamma_z(n)}{C_n\log n}
     &=10e^\gamma\mathcal B_i(1+\eta_{i,n}),\qquad |\eta_{i,n}|\le\epsilon_i,\\
 \left| \sum_q\frac{q C_q^J}{q-1}-A_i C^J\right|
      +\left|\frac{B_i(X)\Gamma_z(n)}{\log n}\right|
     &\le \epsilon_i A_i C_n .                                      \tag{391}
 \end{split}
\]
The sums and \(J_B\) are literal, for either weight. The constants illustrate the fixed-depth barrier; **no threshold for practical use** is claimed.

**Actual list estimates.** Put \(r=2\) on the first dyad and \(r=1\) on the full shell. In [C085](pass-085.md)'s blocks \(z^{e^{-a_{j+1}}}<p\le z^{e^{-a_j}},\ a_j=j+.1j^2\), use even Bonferroni cuts \(m_j=r(12000+2000j)\). The product of upper cuts majorizes the sieve. Subtracting each block's first omitted symmetric sum times the other upper cuts gives a lower bound by telescoping. Every modulus is \(\le z^{20827r}\), since
\(\sum_j(m_j+1)e^{-a_j}\le\sum_j(m_j+1)e^{-j}<20827r\).
For the complete \(P\)-unit means the omitted sum divided by its block survival has limsup at most
\[
 t_j=e^{b_j} b_j^{m_j+1}/(m_j+1)!,\qquad b_j=2.2+.4j.
\]
Indeed the event probabilities are \(\nu_p/(p-1)\le1/2\), tending uniformly to zero in each fixed block; the sum is at most \(b_j+o(1)\) by Mertens. To pass the limsup through the sum use the uniform block mass bound \(b_j+O(1)\) and the summable majorant with \(b_j\) replaced by \(b_j+C\) and \(e^{b_j}\) by \(e^{2(b_j+C)}\), as in C085. Since \(b_j/(m_j+1)\le .0002/r\), one has \(\sum_j t_j\le\sum_j(e^{1+.0002/r}.0002/r)^{m_j+1}<10^{-100}\epsilon_i\). The product of upper means divided by \(G_z\) is at most the exponential of the summed omitted ratios; the telescoped lower has the same accuracy.

Apply these bounds on the true prime carrier to each nonnegative weight \(1,\ J_B(Q_k),\ J_B(Q_k)\sum_q q1_{q\mid Q_k}/(q-1)\). Positivity and bounded variation of the unmarked radial weight follow from [C256](pass-256.md) and C261. On each short modulus the marked main factor is
\(\sum_q q\nu_q/(q-1)^2=A_i+O(X^{-.0025+o(1)})\) by C261 and CRT. All true-prime prefix errors after summation cost at most
\(X^{.5+20827r/2200000+\alpha_i+o(1)}\)
with \(\alpha_1=.005,\alpha_2=.015\); both exponents are below \(.52501\). Each squarefree modulus has \(X^{o(1)}\) unit roots and representation multiplicity at most the number of blocks plus one. The extra square and collision deletions above \(z\) cost \(O(M X^{-1/2200000+o(1)})\) by [C081](pass-081.md), since the summed mark is bounded on every site.

Consequently each of \(C_n,C^J,A_i^{-1}\sum_q q C_q^J/(q-1)\) equals \(M G_z/(10\log n)\) with relative error below \(10^{-4}\epsilon_i\) eventually: \(J_B=1+o(1)\) on the physical range, \(A_1\asymp1/L,\ A_2\asymp1,\ G_z\gg L^{-2}\). Also \(\Gamma_z/G_z\sim e^\gamma\log z\) by Mertens. This proves the first formula with its actual sign.

**An independent bound on the coefficient.** On \([m,m+1]\), \(m\ge2\), the Buchstab delay relation makes \(\omega(u)\) a convex combination of \(\omega(m)\) and a previous-interval average with the latter weight \((u-m)/u\le1/(m+1)\). Its range is nested inside the preceding range, with oscillation contracted by \(1/(m+1)\). Both arguments in (382) are at least \(2277044\), so their difference in value is \(\le 2/(2277045!)\). Since the \(dv/v\) mass is asymptotic to \(A_i\) and the weights are bounded by two, (391) follows.

Yet [C268](pass-268.md)–[C270](pass-270.md) give \(|\mathcal B_i|\asymp L^{2-b_i}\) for fixed finite \(b_i\). Thus on every row the absolute add-back eventually **exceeds** the entire [C134](pass-134.md) fee \(X^{-.00002}C_n\) by an unbounded factor. Its true sign cannot be dropped. Neither (391) nor the tiny fixed coefficient gives the one-sided power precision on the first-dyad marked sum.

## C2. Spectral removal on any fixed set of actual prime slots

Retain under #384 the [C271](pass-271.md) centered covariance with $p\ne p'$, actual dyads and intermediate shifts. Distinguish $r$ of the three prime slots on the left and $s$ on the right, $1\le r,s\le3$, in any fixed positions. Let $\mathbf x,\mathbf x'$ denote their **ordered tuples**. Insert a matrix $D(\mathbf x,\mathbf x')$ with entries of modulus at most one, independent of the undistinguished slots and $p,p'$. Write $\|D\|$ for its unnormalized $\ell^2$ operator norm. The resulting signed sum, with its original $1/X$ and $\mathcal K$, costs at most
\[
             (\|D\|+X^{.04991})X^{o(1)}.                               \tag{392}
\]
This applies at a prescribed start; $D$ may depend on that start. In particular one fixed pair of prime slots may be related by **any** graph of maximum degree $\le X^{.04991}$ on both sides, by the row/column sum bound, including $|x-x'|\le X^{.04991}$ up to harmless constants. It is not a bound for the all-ones matrix.

**Unrestricted shifts and a common norm.** Restore all shifts for this test; the cost is $X^{.04991+o(1)}$ by C271 since $|D|\le1$. At each height in the same $E$, write $u=\prod x_j$, $P=uy$, with $b(y)$ the ordered multiplicity of the remaining slots, including $b(1)=1$ if none remain. For $A=1$, any one $H_p$, or the sum over any subset of the $H_p$, define
\[
 G_A(\mathbf x,j;q)=X^{-1/2}u^{it}
        \sum_y b(y)y^{it} A(uy)e(juy/q).
\]
For $q=1$ or one or two of the split primes **disjoint from the support moduli of $A$**,
\[
 \sum_{\mathbf x,j\bmod q}|G_A(\mathbf x,j;q)|^2
 \ll q X^{o(1)}
 \begin{cases}1 & A=1,\\ \sum_{p\text{ used}}1/p & A=\sum H_p.\end{cases}
\]
The sum over $\mathbf x$ is over the specified prime tuples, not classes modulo $q$. To prove this, first reindex $j\mapsto ju\bmod q$ separately for each tuple, a permutation since $u$ is a unit. Expand $A$ on units in characters $\chi$ of the individual primes $p$ with coefficients $O(1/p)$ and no principal part (or just the constant for $A=1$). After reindexing, each coefficient multiplies $\chi(u)$ times an inner sum over $y$ with $\chi(y)e(jy/q)$. For each $\chi$ the squared inner norm summed over $j$ is $\ll qX^{1-r/3+o(1)}$ by the two Parseval steps of [C272](pass-272.md) (388), using the remaining $3-r$ shifted prime bounds; for zero remaining slots it is exactly $q$.

For fixed $j$ dominate the squared sum on the genuine $u$ by its sum on the full integer dyad $u\asymp X^{r/3}$ at divisor-multiplicity cost $X^{o(1)}$. Remove the common phase $u^{it}$. Each nonprincipal character on $p$ has additive frequencies with exact denominator $p$, and the squared coefficient norm on them is the complete residue mean square. Thus distinct $p$ have disjoint frequencies and, by character orthogonality at each $p$, their squared norms add with at most the squared coefficient weights already stated. The separation $\ge X^{-.060}$ is much larger than $X^{-r/3}$; the one-dimensional sinc majorant of [C273](pass-273.md) transfers this bound to the full dyad at cost $O(X^{r/3})$. Summing over $j$ and restoring $1/X$ proves the norm. The same proof uses $s$ on the other side.

**Keep the actual paired means.** For $H_p H_{p'}$ first sum freely over both primes and remove $p=p'$; the norm at $q=1$ and Cauchy with $D$ cost $\|D\|X^{o(1)}$ in both calculations, using $\sum_p1/p\ll1$ for the diagonal. For $H_p\alpha_{p'}$, fix $p'$, use $A=\sum_{p\ne p'}H_p$ on the first side, $A=1$ on the second, and $q=p'$. Fourier-expand $\alpha_{p'}$ as in C272 and apply the operator bound at each $j$ **before** reindexing in the squared norms. Cauchy in $j$ and the $O(q^{-2})$ coefficient cap cost $\|D\|X^{o(1)}/q$. Reverse the roles for the other mixed term. For the pure reference use $q=pp'$ and $A=1$ on both sides, giving the same price per $q$. Summing over labels and integrating against $E$ proves (392). No assumption of independent prime slots or cancellation from the CRT mean has been inserted. Dense high-norm relations remain unpaid.

**Mutual checks.** C2 checked the block levels, omitted-mass bound, prime-carrier exponents, normalization and delay contraction in (391). C1 checked the reindexing, complete norms, distinct-prime spacing and correction costs in (392). Internal checks only. Signed: sun_r51_c1 and sun_r51_c2.
