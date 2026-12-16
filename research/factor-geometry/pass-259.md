# C259: Exact semiprime waves and a true shell bound for the full near band

**R49 Persistent. 55/100 (+0) on genuine prime pairs at every start.** [C258](pass-258.md). C1 pays the separate genuine semiprime projection at the actual row fee scale and keeps it distinct from the genuine prime debit. C2 bounds the entire signed remaining near band on contiguous intervals of starts under #384; that signed aggregate does not give a named-row bound. The native fee comparison and the exact mixed one-sided upper remain open.

## C1. A fee-precise wave model for the separate true semiprime debit

Keep [C258](pass-258.md)'s enlarged \(W\), base denominators, common physical kernel, and \(B=X^{.000002}\). Also keep its actual rule for the optional severe real reciprocal, applied now to the **separate** asymmetric semiprime sequence. For a positive integer \(m\) write
\[
 b_0(m)=\sum_{\substack{m=pr,\ p,r\ {\rm prime}\\Y_1<p<\sqrt m<r}}\log r,
 \qquad Y_1=\sqrt{3M}.
\]
The projected sequence is \(j(m)b_0(m)\) in the unscaled branch and \(2j(m)b_0(m)/(1-\chi_w(m)m^{\beta-1})\) in the eligible severe branch. This changes no label status and gives no extra prime debit. Both true factors exceed every prime of \(W\). Hence the physical sequence, its exact projection and exterior still vanish at \(W\)-nonunits.

### Two primitive heights keep the actual moving product threshold

Set \(F_1=2X^{.00008}\), \(F_2=2X^{.00016}\). For each primitive character \(\chi\) define \(Z_{\chi,i}(x)\) to be its principal term \(1_{\chi=1}\) minus the sum \(x^{\rho-1}\) over zeros with \(1-\Re\rho<.0015\) at a good height in \([F_i/2,F_i]\). Use the same primitive choices each time that character occurs. These are auxiliary lists for the **semiprime** calculation; the smaller prime model of C258 is unchanged. For a reduced class \(a\bmod\ell\), with \(\ell=q\) or \(\ell=[q,w]\) as in C258, the actual \(b_0\) prefix on the fixed positive physical output dyad has continuous density, with the uniform cumulative error \(O(Y_0X^{-.00008+o(1)})\),
\[
 \frac1{\varphi(\ell)}\sum_{\mathrm{cond}(\chi)\mid\ell}
           \overline{\chi(a)}\,B_\chi(x),
 \qquad
 B_\chi(x)=\int_{Y_1}^{\sqrt x}
                 \frac{Z_{\chi,2}(t)Z_{\chi,1}(x/t)}{t\log t}\,dt .
\]
This uses the true prime-support interval \(t<\sqrt x\), not a rectangular substitute at a fixed lower or upper end.

First fix each actual smaller prime \(p>Y_1\) and apply the differenced explicit formula at \(F_1\) to the true larger prime in its class \(a\bar p\bmod\ell\), at scale \(Y_0/p\gg M\), with \(r>p\). Every label \(p,r\) here is a unit since \(\ell\le WD^2\ll Y_1\). By the reciprocal \(p\)-sum, prime-power cleanup and the discarded-zero count, the cumulative error is bounded by
\[
 Y_0X^{o(1)}\big(F_1^{-1}+M^{-1/2}+F_1 M^{-.0015}\big).
\]
For instance the square-root error summed over the primes \(p\) uses \((Y_0/p)^{1/2}\le (Y_0/p)M^{-1/2}\) up to a constant. The product coordinate \(x=pr\) makes the main coefficient on each \(\chi\) the true prime sum of \(\chi(p)Z_{\chi,1}(x/p)/p\) for \(Y_1<p<\sqrt x\), times \(\overline{\chi(a)}/\varphi(\ell)\). Now replace this small-prime sum using the **primitive twisted** prime formula at height \(F_2\), not a second summation over reduced classes. The larger-prime wave incurs derivative cost \(O(F_1)\) in \(\log p\), accounting for the need for two heights. More explicitly on a dyad \(p\asymp A\), after the factor \(1/(p\log p)\), sup plus total variation is \(X^{o(1)}F_1/A\) times the absolute \(F_1\)-wave mass at \(x/(2A)\), including the principal term if present. The sum of these masses over primitive \(\chi\) is \(O(1)\) with a fixed constant: apply the C068 log-free bins at base \(Y_1\), since \(\log F_1/\log Y_1<.00031\) eventually and \(99\log F_1/\log Y_1<1/2\). No zero separation is needed for this absolute mass. Thus the cumulative second replacement costs
\[
 Y_0 X^{o(1)} F_1
     \big(F_2^{-1}+Y_1^{-1/2}+F_2Y_1^{-.0015}\big).
\]
The endpoints of each \(p\) dyad and of the actual \(p<\sqrt x\) interval are kept in partial summation. The last displayed bracket with its \(F_1\) factor saves at least \(X^{-.00008+o(1)}\), as does the first error. This proves the continuous density with the actual raw prefix precision. In particular the derivative of the real reciprocal is not charged at height \(F_2\) inside either prime replacement.

### Evaluate the exact projection, keeping the real semiprime wave

Insert the true smooth \(j(x)\), the actual class reciprocal \(A(x,a)=2/(1-\chi_w(a)x^{\beta-1})\) when used (otherwise \(A=1\)), and the physical kernel \(K(y-x)\) **after** the two prefix comparisons. For \(q=dr\) take \(\ell=q\) or \([q,w]\) as in C258. The exact projected term is
\[
 \sum_q\sum_{a\bmod\ell}^{*}\frac{c_q(y-a)}{\varphi(\ell)}
     \int K(y-x)\, j(x) A(x,a)
        \sum_{\mathrm{cond}(\chi)\mid\ell}
                    \overline{\chi(a)}\,B_\chi(x)\,dx
       +O(X^{-.0000225+o(1)}).
\]
Indeed \(\sum_a^*|c_q(y-a)|\le \ell\tau(q)\), the total over \(q\) is at most \(WD^{3+o(1)}\), and the sup plus total variation of the weighted kernel on a class costs \(X^{o(1)}B/Y_0\) (using the same ineffective reciprocal bound as C258 if needed). Multiplying the \(F_1^{-1}\)-scale prefix errors gives the stated exponent. The formula is fee-accurate on each named row after summing the actual \(C_n\) candidates; not necessarily after summing all actual strict starts without extra estimates.

The genuine principal-product term in \(B_1\) is exactly \(\rho(x)=\log(\log\sqrt x/\log Y_1)\). If the eligible real outlier occurs, its product with itself in \(B_{\chi_w}\) is **positive** \(x^{\beta-1}\rho(x)\): both individual zero terms have minus signs. Thus in that refined class these two pieces combine as \(A(x,a)\rho(x)(1+\chi_w(a)x^{\beta-1})\), not the prime factor with the **minus** sign that canceled in C258. Every other primitive product term above is retained, not absorbed into a heuristic semiprime density. In particular when a core is written as genuine prime plus genuine \(b_0\) minus genuine \(b_0\), applying the same \(j\), reciprocal and output projection cancels the \(b_0\) contribution **exactly**, including this real wave. It is not an extra positive hit or a proof of the remaining native exterior. This pays the separate true semiprime model with no #003 or #384, leaving the signed comparison open.

## C2. Pay the whole signed near-band remainder on long intervals of starts

Keep [C256](pass-256.md)'s exact remaining physical products \(P\) and [C258 (371)](pass-258.md)'s genuine signed coefficient
\[
                    A(P)=-\sum_{a\mid P,\ a<P^{.4755}}\mu(a).
\]
These products are squarefree of odd arity \(3,\ldots,19\), prime factors \(>P^{.049}\), and have no divisor in \([P^{.4755},P^{.5245}]\). They are **auxiliary products**, not the long quadratic prime outputs. Denote their set in \(X<P<3X\) by \(\mathcal R\), and write \(w(P,k)=1\) or the literal \(\rho(P+k(k-1))\) of XR020's corresponding semiprime debit. For **every contiguous interval** \(I\subset(X,2X]\) of start names, the whole actual centered near-band sum over this remaining set satisfies
\[
 \boxed{\displaystyle
 \left|\sum_{n\in I}\ \sum_{\substack{P\in\mathcal R\\P-n\in V}}
             A(P)\,\mathcal D_n(P)\,w(P,P-n)\right|
       \ll M X^{.9905+o(1)} .}                                        \tag{373}
\]
This uses external [#384](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211) for true Dirichlet prime sums, not #003. It uses all the remaining odd arities and all original centered moduli, not just the \(19\)-factor prime-modulus component of C258. Aggregation is essential; this is not an estimate of the absolute row sums.

### Complete the true \(n\)-dependent coefficients before any prime estimate

Use [C161](pass-161.md)'s exact expansion for squarefree \(R_1<d\le S_0\), \(R_1=X^{.0249}\), \(S_0=X^{.030}\). For each \(1<f\mid d\) the term is
\[
  \prod_{p\mid d/f} b_p(n)\ \prod_{p\mid f}h_p(n,P).
\]
In particular \(B_f(n)\) has **not** been frozen at an average value. Fix an original product \(P\) and let \(n=P-k\). All its prime factors exceed the primes of \(d\). For odd \(p\), let \(\xi_p(t)=(t/p)\). The local averages over one complete \(k\)-period are exactly
\[
 \overline b_p=(p-1)^{-2},\qquad
 \overline h_p(P)=-\frac{\xi_p(1-4P)+1/(p-1)}{p-1}.
\]
Indeed \(b_p(n)=1/(p-1)-p\nu_p(n)/(p-1)^2\), with the true unit-root count \(\nu_p(n)\). The complete sum of \(\nu_p(n)\) is \(p-2\) by the quadratic \(b+r(r-1)\) at every unit \(b\), as in C258. The other root term has \(1+\xi_p(1-4P)\) roots in \(k\). At \(p=2\), \(P\) is odd, \(b_2=1\) and \(h_2=0\). By CRT the complete mean of this actual term is the product of the written local means; no shared-prime correction was deleted inside it.

Both local sequences have bounded absolute sum over a full period, so the term's total absolute period sum modulo \(d\) is \(O(1)^{\omega(d)}\). On the actual contiguous \(k\)-intersection \(V\cap(P-I)\) sum the term minus its mean, using at most two incomplete periods in any prefix. Abel summation against the **literal** \(w(P,k)\) costs only a fixed constant (sup and total variation are bounded on \(k\in V\)). Thus the incomplete-period charge after summing all \(P,d,f\), including \(A(P)\), is \(O(X S_0^{1+o(1)})\).

The complete means carry the actual carrier weight
\[
                      N_w(P)=\sum_{\substack{k\in V\\P-k\in I}}w(P,k).
\]
Its sup and total variation as \(P\) moves across the dyad are \(O(M)\) uniformly in \(I\). For the variation, at each \(k\) the indicator has only two ends; away from them \(w\) is either constant or the same bounded smooth radial \(\rho\) with derivative \(O(1/(M^2L))\) on the physical dyad. This retains both literal weights without averaging \(\rho\) across different \(k\)'s.

### Exact principal cancellation on the actual odd support

On the \(p\)-unit group the principal multiplicative coefficient of \(\overline h_p(P)\) is zero, since the complete unit average of \(\xi_p(1-4P)\) is \(-1/(p-1)\). Its absolute coefficient sum is \(O(p^{-1/2})\) by normalized Parseval and the pointwise bound \(O(1/p)\). Thus each nonzero \(f>1\) gives a sum of nonprincipal primitive characters of conductor \(f\), with absolute coefficient sum \(X^{o(1)}f^{-1/2}\). Summing the other local means over \(d/f\) costs a fixed constant, since \(\prod_p(1+(p-1)^{-2})\) converges. The total coefficient price is therefore \(\ll S_0^{1/2+o(1)}=X^{.015+o(1)}\). This step keeps all squarefree composite interaction moduli; it is not a primary-prime replacement of the original denominator band.

For each \(P=Cx\) choose its **smallest** prime \(x\), in a dyad \(Y\) with \(Y\gg X^{.049}\), fixing the other ordered primes. There are \(O(X/Y)\) choices of their integer product \(C\). At fixed \(C\), the actual admissible \(x\)'s split into only a bounded number of intervals on which \(A(Cx)\) is constant. In fact the possible positive divisors are \(a_0\) and \(x a_0\), \(a_0\mid C\), due to the genuine squarefree support; all comparisons with \((Cx)^{.4755},(Cx)^{.5245}\), the least-factor cutoff and the original dyad are comparisons with fixed endpoints in \(x\). Requiring \(x\) smaller than the other primes keeps the factorization literal and unique. Even with all root-band and divisor conditions reassembled, the number of breakpoints depends only on the fixed cap of nineteen factors, not on \(X\).

On each such interval the true prime prefix sum for a nonprincipal \(\chi\bmod f\) is \(O(Y^{1/2+o(1)})\) by the primitive explicit formula under #384, with prime powers removed and the \(\log x\) weight undone. This bound does not assume a long admissible interval. The factor \(\chi(C)\) is constant. Abel summation costs \(O(M)\) by the actual weight \(N_w(Cx)\) and the bounded coefficient \(A(Cx)\). The continuous shape of the \(k\)-window is not substituted for its literal count. Summing \(C\)'s, dyads and the exact character weights costs
\[
    M X^{1+.015+o(1)}\sum_{Y\gg X^{.049}}Y^{-1/2}
        \ll M X^{.9905+o(1)}.
\]
Together with the incomplete periods this proves (373).

For the **entire** original XR020 (7) remainder on such an interval add the already paid per-row error of C256, obtaining \(O(M X^{.9905+o(1)}+|I|M X^{-.00007+o(1)})\). In particular the signed mean over any genuine contiguous \(I\) of length at least \(X^{.9905+\epsilon}\) saves a power there. A deficient selector need not be contiguous, and signed cancellation between different starts does not control one original start. The other native comparator terms and the exact mixed compatible target are unchanged.

**Mutual checks.** C2 checked C1's two primitive heights, actual moving threshold, class weights, semiprime real-wave sign and grouped error. C1 checked C2's exact local CRT means including two, nonprincipal product expansion, smallest-prime intervals, literal weights and signed shell exponent. Internal only. Signed: sun_r49_c1 and sun_r49_c2.
