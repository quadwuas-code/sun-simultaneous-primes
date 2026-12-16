# C297: A direct physical reduction of the marked annulus and a named slot test

**R53 Persistent. 55/100 (+0) for genuine same-offset prime pairs at every start.** [Council 290](handoff-290.md), [C296](pass-296.md). Both parts assume external #384 (primitive Dirichlet GRH including modulus one), not #003. Keep the actual unresolved A011-deficient predicate, $2X$ only by the true short test. No such name is certified.

## C1. The marked annulus reduces to odd auxiliary products without a full Vaughan expansion

Write $R=X^{.0249}$, $F=X^{.02495}$ and $S=X^{.030}$. In [C296 (431)](pass-296.md) put
\[
 v_r(x)=\rho_*(x)-\!\sum_{q\in\mathcal I,\ q\mid r} w_q(x),\qquad
 \mathfrak A_n=\sum'_k((\mathcal P_S-\mathcal P_R)b)(Q).
\]
For squarefree indices use $\lambda(e)=\prod_{p\mid e}\lambda_p$, $h_p(n,P)=(W_p(Q)-\lambda_p)1_{p\nmid P}$, $h_f=\prod_{p\mid f}h_p$, $Q=n+(P-n)^2$ and
\[
 B_f=\sum_{\substack{e\le S/f\\(e,f)=1}}^{\rm sf}\lambda(e),\qquad
 D(P)=\sum_{F<f\le S}^{\rm sf} B_f v_f(Q)h_f(n,P).
\]
Let $\mathcal R$ consist of squarefree $P\in n+V$ of odd arity $3,5,\ldots,19$, all prime factors in $(P^{.049},P^{.4755})$ and **no divisor** in $[P^{.4755},P^{.5245}]$. Then
\[
 \mathfrak A_n=\sum_{P\in\mathcal R}
       \left(-\sum_{\substack{a\mid P\\a<P^{.4755}}}\mu(a)\right)D(P)
       +O(X^{.52495+o(1)}).                                              \tag{433}
\]
These auxiliary products replace neither the original linear-prime predicate nor the actual prime pair by fiat: the following identity and estimates are needed for this annulus alone.

**Keep the signed aliases through centering.** On actual prime $P$ every $W_r(Q)$ equals $\prod_{p\mid r}(\lambda_p+h_p)$. The all-constant part of (431) in this annulus costs $\ll M X^{-.00695+o(1)}$: for $\rho_*$ use C295's Perron tail from $R$ with no prime omitted, and for a marked $q$ use that tail excluding $q$ from $R/q$, with $\sum_q|\lambda_q|\ll1$. Each $v_r$ has bounded sup and scaled derivatives on the radial support by Mertens and at most two marks. At $1<f\le F$ the centered term has zero linear-unit mean and absolute class sum $O(1)^{\omega(f)}$. The #384 prefix errors with the literal $v_{ef}$ thus total $\ll FX^{.5+o(1)}$, since $\sum_{e\le S}|\lambda(e)|\ll X^{o(1)}$. At $f>F$ one has $e\le S/F=X^{.00505}$, too small for a mark. Therefore $v_{ef}=v_f$ **exactly**, and the remaining prime sum is $\sum'_k D(P)$ to the stated precision. On all auxiliary integers $D(P)\ll X^{o(1)}$ by $|h_p|\ll1_{p\mid Q}+1/p$ and divisor counting.

**One short divisor identity.** Set $J(P)=\sum_{a\mid P,\ a<P^{.4755}}\mu(a)$. On primes $J=1$. The full integer sum of $J(P)D(P)$ costs $X^{.5055+o(1)}$: for fixed $a,f$, $P=av$ lies in an interval of $v$ including the moving strict test. If $(a,f)>1$ the summand vanishes. Otherwise the complete $v$-period of $h_f$ has sum zero and absolute mass $X^{o(1)}$. Apply partial summation with $v_f(Q)$, then count $O(X^{.4755})$ possible $a$ and $O(S)$ indices $f$. It remains to subtract the **composite** part with its exact $J(P)$.

**Pay all balanced composites.** The high-$f$ proof of [C256 (370)](pass-256.md) applies to $D$ on every prefix. Indeed its four-modulus expansion uses only $|B_f|\ll X^{o(1)}$, the same centered $h_f$ and $X^{.020}<f\le S$. To incorporate the $f$-dependent radial factor, put $t=(P-n)/M$; write $v_f(n+M^2t^2)$ as its right-end value minus the integral of its derivative over $[t,2.1]$. At each integration parameter this gives just a prefix with coefficients $B_f$ times a uniformly bounded scalar depending on $f$. The power $MX^{-.00007+o(1)}$ is unchanged.

Use [C253](pass-253.md)'s physical partition on just the two slots $a,v$ (no third label). Sort the occurrences above $X^{.048}$; their number is bounded. With $s$ the product of all smaller occurrences including the cutoff, the first eligible large subset of product $l_0$ satisfies $l_0\le P^{.5245}$ and $l_0s\ge P^{.4755}$. Append the least small occurrences in sorted order only until reaching $P^{.4755}$; the ratio $P^{.049}$ prevents overshooting. Thus such a subset exists exactly when there is a balanced divisor. Both resulting sides fit (370) with slack. Earlier subset rejections, the first-crossing test, slot ties and the extra $a<P^{.4755}$ remain a bounded number of comparisons of separate side quantities. In the $a$ slot require strict separation at any split of small primes, and no repeated large prime there, so its Möbius weight factors exactly. As in C253, ranking the finite side values and Fourier-expanding each comparison costs $X^{o(1)}$ with divisor-bounded side multiplicities. This pays the balanced part by (370).

**Unbalanced integers.** If $p\mid P$, $p\le P^{.049}$, pairing $a$ and $pa$ with $p\nmid a$ annihilates $J$: a crossing of the lower threshold would produce a forbidden divisor. Repeated larger primes cost $\ll(MX^{-.049}+\sqrt X)X^{o(1)}$ by progression counts. On squarefree even arities the upper and lower divisor sums agree by complementation and add to zero. A prime factor above $P^{.5245}$ in a composite leaves the complete divisor sum of the smaller cofactor, also zero. At most twenty factors fit; this proves (433), agreeing with [C258 (371)](pass-258.md)'s sign by a direct route. The signed residual and the separate exterior past $\mathcal P_S$ are both still open.

## C2. A single adaptive prime-space cutoff on the true named test

This is independent of common-mass success. For each actual unresolved name if present use [C285 (412)](pass-285.md)'s unmodified $m_p$, $\mathcal B(n)$ and $J$; if $J\le X^{.02495}$ the bad-root norm is already paid. Otherwise retain $H=X^{.04989}(S/J)^2$, the same-root and $p\mid h$ tags. Use [C296](pass-296.md)'s $u_a,F_{j,a},Z_a$, $a=(p,\chi)$, and put for each true root $b$
\[
 A^0_{p,b}=\frac1{p-1}\sum_{\chi\ne1}\overline{\chi(b)}Z_a,\qquad
 g_{p,b}=A^0_{p,b}/\|A^0_{p,b}\|_{L^2(E)}
\]
with $g=0$ for a zero norm. Define $h_{a;b}(x)$ by (432)'s sample with $g_{p,b}(t)$ in place of $Z_b(t)$, using the whole height range. Thus $\|h_{a;b}\|^2\ll X^{o(1)}$ since the other two slots are bounded and $\|g\|\le1$. For any **one** orthogonal projection $\Pi$ on the first ordered slot's primes, common across all bad moduli and roots of this name, of rank at most $SX^{.04988}/J$, (412) is equivalent at its exponent to
\[
 J\sum_{p\in\mathcal B(n)}\sum_{b\in\mathcal R_p(n)}
 \left|\frac1{p-1}\sum_{\chi\ne1}\chi(b)
            \langle u_a,(1-\Pi)h_{a;b}\rangle\right|^2
                         \ll X^{.04990+o(1)} .                          \tag{434}
\]
The normalization defining $g$ is **before** any projection.

**Replay of the price.** With no projection the inner sum is $\langle A^0_{p,b},g_{p,b}\rangle=\|A^0_{p,b}\|$. Restoring the omitted principal part costs $O((J/S)^2 X^{o(1)})$ in squared error by [C272](pass-272.md)'s high-height estimate. On the full $A_{p,b}$ energy, the exact difference from signed $J\mathcal T_n$ costs $\ll (J^2/S+J^2H/S^2) X^{o(1)}$ by (412), plus a rapid tail. Indeed the two congruences on $P,P'$ are one same-root tag and $p\mid P'-P$; $O(X/p)$ first products and $O(1+H/p)$ short shifts per root give this absolute error. It fits $.04989$. For the removed projection use Cauchy over $\chi$ then C296's frame simultaneously across $p$, each label repeated at most twice:
\[
 \frac{J}{S}\sum_{p,b,\chi\ne1}
         \|\Pi u_a\|^2\|h_{a;b}\|^2
 \ll (J/S)\operatorname{rank}(\Pi)X^{o(1)}
 \le X^{.04988+o(1)} .
\]
This bounds the squared change of the vector inside (434), not the difference of its squared norms. Triangle in both directions gives the equivalence.

Choose $\Pi$ after forming the samples, on the largest $\lfloor SX^{.04988}/J\rfloor$ modes of $\sum_{a;b}h_{a;b}h_{a;b}^*$. Its remaining operator norm is $\ll J^2 X^{-.04988+o(1)}$ by trace $\ll JS X^{o(1)}$. Thus the worst-case spectral ceiling is $X^{.01012+o(1)}$. But pricing the remaining trace alone would require $\ll SX^{.04990+o(1)}/J$ as a sufficient estimate, still short by exponent $.01010$ when $J$ has exponent $.030$. The exact root phases in (434), rather than a typical-start assertion, remain available. No value of $J$ for a fictitious row was used; even proving (434) would establish the sufficient bad-root test only on the stated box.

**Mutual checks.** C2 checked the marked and unmarked constant tails, high-conductor reduction, balanced factor choice and exact odd coefficient in (433). C1 checked the normalized root sample, principal and short returns, frame projection and remaining rank versus trace costs in (434). No synthetic rows or extra test credits enter. Signed: sun_r53_c1 and sun_r53_c2.
