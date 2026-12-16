# C303: A quantitative rough-composite return and adaptive deletion on true rational spikes

**R54 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 300](handoff-300.md), [C302](pass-302.md). Internal conditional results under external #384 (primitive Dirichlet GRH including modulus one), not #003. For named use retain the actual unresolved A011-deficient predicate, including $2X$ only by that test. No newly certified name, strict high-by-long upper or native C134 proof.

## C1. The positive return is large on the actual row

On [C302 (442)](pass-302.md)'s exact upper carrier, under #384, eventually
\[
                         W_0>125.6 B .                                  \tag{444}
\]
This is **not a surplus**. The adverse net boundary is large too. Set $u=.0004$, $\kappa=1.05002$, $A=\log(.011/.01003)$. On $s=1$ put
\[
 R=\sum_{q,k:s=1} h_q(y)\log y,\qquad
 D=\sum_{q,k:s=1}h_q(y)\sum_{p\mid y,\ U<p\le T_q}\log p .
\]
These letters are local. Here $h_q(y)\log y=\log Q$. Write $N_+=K_++E_+$ for the genuine prime-$y$ loss. Then
$W_0=R-D-N_++O(X^{.52462})$:
on composites the quotient restriction is automatic and on primes the entire weight is omitted. Repeated factors above $U$ cost $(M/U+M^{2/3})X^{o(1)}$ by [C081](pass-081.md)'s simple lifts and large-square determinant count, since $(k,n)=1$ on genuine $P$. We can likewise omit $p=q$ in $D$, since then $q^2\mid Q$. These are error estimates, not changes to the original carrier.

**Lower for $R$.** Use [C274](pass-274.md)'s upper and telescoped lower Bonferroni blocks at $U$ with $a_j=j+.1j^2$, even cuts $m_j=16+4j$. The level in units of $U$ is at most $17/(1-e^{-1})+4e^{-1}/(1-e^{-1})^2<30.58$. Because $q>U$ the complete means factor as $a_q$ times the block means. The true linear-prime prefix and bounded-variation weight $\log Q/\log P$ cost exponent $.5+.011+30.58u<.52324$. For each fixed block the mass tends uniformly to $b_j=1.1+.2j$ by [C282](pass-282.md)'s moving-root calculation. The limsup of the summed first omissions relative to their block survivals is bounded by
\[
 \sum_{j\ge0}\frac{e^{b_j}b_j^{m_j+1}}{(m_j+1)!}
 \le\sum_{j\ge0}(.188)^{17+4j}<10^{-11}.
\]
Indeed $b_j/(m_j+1)\le1.1/17$; for uniform domination as $j$ grows, use C274's $2b_j+O(1)$ crude block bound and exponential of twice that bound, still summable by Stirling. Upper products and their lower telescope thus give relative error below $10^{-9}$ eventually. There is no squarefree or collision deletion at this stage. Since $G_U/G_z\sim\delta/u$, the fixed (391) tolerance and the $q$ mass give
\[
             \frac RB\ge(1-10^{-8})\frac{\kappa A}{u e^\gamma}>135.98 .
\]

**Upper for $D$.** Use [C087](pass-087.md)'s joint integer Selberg square for $m=qp$, $p\ne q$. The mark requires $m\mid Q,(m,P)=1$, density $a_ma_{\rm unit}$ with $a_{\rm unit}=\varphi(m)/m$. Take fixed exponent $r=(.525-.02457)/2=.250215$, since $m\le X^{.02457}$. Off the marks, forbid divisors of $P$ through $X^r$ and of $Q$ through $U$. Every target survives. In C087's dual denominator keep label products through $X^r$; the resulting lower is
\[
 \frac{a_{\rm unit}}{G_U}\bigl(L\,\mathbb E(r-Z)_++O(1)\bigr)
 \ \ge\ \frac{a_{\rm unit}}{G_U}L(r-u+o(1)).
\]
Here $Z$ is the sum of independent dual labels $\log_X\ell$ with means of their indicators $a_\ell$ through $U$, so $\mathbb E Z=u+o(1)$ by C282. Neither mark is in that range. This is a complete-mean calculation, not prime independence. Thus the count per mark before rounding is at most
$(M/10)a_q a_p G_U/(L(r-u+o(1)))$.
All rounding including logs and both possible mark orders costs $X^{.02457+2r+o(1)}=X^{.525+o(1)}=o(B)$, not a fee-scale estimate.

Since $h_q(y)\le\kappa/1.03902+o(1)$ and $T_q\le X^{.01454}$, summing by C282 gives
\[
 \frac DB\le (1+10^{-8})\frac{\kappa A(.01454-u)}
                {1.03902\,u e^\gamma(r-u)}<7.414 .
\]
For outward checks use $.09231<A<.09232$ from C300's logarithm series and $1.781<e^\gamma<1.782$ from $H_{100000}-\log(100000)$ with error below $.00001$. Now $N_+<2.939B$ from [C300](pass-300.md)'s core and exterior estimates. This proves (444).

**Do not double count.** Substitution in (442) cancels $E_+$ and gives $W_o-W_e=R-D-K_+-\Delta_{n,+}+O(X^{.52498})$. Consequently simply using (444) with the same gross prime upper cannot improve the $.15777 B$ test. The necessary new ingredient for this route is independent control of the **rough composites** relative to $R-D$, not another lower formed by subtracting that gross upper. [A300](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/5ba61dca3e1ce22537d8d9bbe460484451718856/research/almost-all/pass-300.md)'s two-edge support, [B300](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/06d513ddeb88cd58ec935124a2ae788dc26a44b6/research/pointwise-sieve/pass-300.md)'s different semiprime strip and [XR022 §3](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-022.md)'s linear Vaughan boxes do not provide that estimate. Keep the separate $.72 B$ sufficient complement unpaid and the original flat (403) add-back once.

## C2. Adaptive far-gap deletion on each actual rational spike

Use [C302](pass-302.md)'s $A_{p;q,c}$, now returning (443)'s paid character and amplitude changes **in norm first**. For each $\alpha=(q,c,p,a)$ with $a\in A_{p;q,c}$ put
\[
 B_j(\alpha)=X^{-1/2}\!\sum_{jS^2\le U<(j+1)S^2}
                     z_{q,c}(U)e(aU/p),\qquad w_p=p/(p-1)^2 .
\]
Then for each $\alpha$ choose any symmetric zero-one mask $G_\alpha(j,k)$ with at most $X^{.44974}$ ones per row, even after seeing every packet. One has
\[
 \mathfrak F(1)=\sum_\alpha w_p
       \sum_{j,k}(1-G_\alpha(j,k))B_j(\alpha)\overline{B_k(\alpha)}
          + O(X^{.03476+o(1)}).                                     \tag{445}
\]
This can remove remote interactions chosen **differently at every numerator**, not just the same short left gap. The remaining upper at $.03477$ is one-sided; it is not an absolute estimate.

**Proof.** For fixed $q,c,j$ extend by zero off that packet. The dual matrix on the different reduced $a/p$ has entries the interval sums of $e(U(a/p-a'/p'))$. Its absolute row sum is $O(S^2\log(2S))$ by the circle spacing $S^{-2}$ and geometric summation, including the diagonal, exactly as in [C292](pass-292.md). Thus even summing over all numerators before restriction,
\[
 \sum_{\alpha,j} w_p |B_j(\alpha)|^2
 \ll \frac{S}{X}X^{o(1)}\sum_{q,c}^*\sum_U|z_{q,c}(U)|^2
 \ll \frac{S^2M}{X} X^{o(1)}=X^{-.41499+o(1)} .
\]
Here the $q$ sum costs one $S$ by C291 sampling and C279. The removed terms have total absolute value **after packet summation** at most $X^{.44974}$ times this diagonal by $2|uv|\le |u|^2+|v|^2$, giving $.03475$. C301's zero and off-spike prices prove (445). Unlike [C291](pass-291.md)'s arbitrary $X^{.47974}$ individual partners, one may now select blocks totaling up to $X^{.50974}$ integer positions per packet and per frequency; no arbitrary cuts inside such blocks are claimed.

**Named alternative.** In the unmodified [C285 (412)](pass-285.md) test at $J>X^{.02495}$, the root expansion already uses $p\mid P'-P$. Even allowing a different symmetric mask on each actual bad root, any $O(H'_n/S)$ partners per first product cost $\ll (J^2/S)(H'_n/S)X^{o(1)}=X^{.04989+o(1)}$: there are $O(X/S)$ first products per root, with bounded multiplicities and subpower kernel. This includes the short band and permits further adaptive remote partners on that scale. The signed remainder at $.04990$ is unpriced and only sufficient for the bad-root norm.

This does not transfer [A301](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/6decb876a829d266851729ebff938e29614a79f1/research/almost-all/pass-301.md)'s actual terminal four-prime marks or [B301](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/b895ffd7cf7f8ef8e6391d79ca7712056b34705b/research/pointwise-sieve/pass-301.md)'s physical cofactor lifts to a prime-product covariance. [XR022 §3](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-022.md)'s $\mu\Lambda$ expansion has different coefficients. [C300](pass-300.md)'s full-sum restorations are not valid termwise on $G_\alpha$.

**Mutual checks.** C2 replayed the actual rough count, joint denominator, repeated marks, numerical lower and nonadditivity. C1 checked the reduced-frequency spacing, adaptive packet cap, same-root mask price and pinned scope differences. Neither signed target is settled. Signed: sun_r54_c1 and sun_r54_c2.
