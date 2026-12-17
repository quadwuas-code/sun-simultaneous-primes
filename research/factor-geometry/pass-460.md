# Factor Geometry pass 460: exact physical output recombination and a true fundamental near-edge debit bound

**Proof-obligation score: 55/100 (+0).** The unrestricted output ledger now recombines to the physical original, rather than furnishing a hidden signed reserve. A separate actual upper prices only a fixed near-balanced part of the high semiprime debit on fundamental discriminant rows, under #384. Neither gives the signed C134 fee on original same-offset rows or an all-start proof. These are alternative cuts and not additive savings.

## C1: exact physical local recombination reconstructs the original quadratic prime statistic, with no signed budget beyond it

Use actual W, P,Q, u,D,E,C=Q/E as previously. Let \(L_u(Q)=\sum_{a\mid Q,\,a\le u}\mu(a)\), and define the original physical output short and long at this cut by
\[
 I_u(Q)=\sum_{\substack{a\le u\\a\mid Q}}\mu(a)\log(Q/a)
       -\sum_{\substack{a,b\le u\\ab\mid Q}}\mu(a)\Lambda(b),\qquad
 T_u(Q)=\sum_{\substack{abc=Q\\a,b>u}}\mu(a)\Lambda(b).
\]
Since Q≫u the exact Vaughan identity is \(I_u+T_u=\Lambda(Q)\). C454 and C459 allow the complete physical Type-II diagonals to be combined as \(T_u(Q)\) on these actual Q; C452's trimmed square/power/shared marks were paid only on its moderate diagonal and can be restored there for this combination at the same already accounted fee. All actual short diagonal powers remain.

Set
\[
 {\cal A}(Q)=\sum_{a\le u}\frac{\mu(a)}a
   \sum_{\substack{q\le D\\q/(q,a)=p^j,\ p\ {\rm prime},\,j\ge1}}
       \frac{c_q(Q)\log p}{\varphi(p^j)}.
\]
By C459, its sharp c harmonic enters the ordered major with the sign from \(H_C(p^j)=-\log p/\varphi(p^j)\); subtracting that major and adding C454's exact moderate outputs leaves, besides \(T_u(Q)\), the actual weighted coefficient
\[
 {\cal B}(Q)=(\log(Q/D)+\gamma)L_u(Q)
   +\sum_{\substack{a\mid Q\\a\le u}}\mu(a)\!
                      \sum_{\substack{p\le u/a,\ p\nmid a\\p\ {\rm prime}}}\frac{\log p}p
   +\sum_{\substack{u<b\le D,\ b\mid Q\\b\ {\rm prime}}}\log b\,K_b(Q)
   -{\cal A}(Q).
                                                               \tag{460.1}
\]
Notice both the genuine marked b|Q term of C454 and the genuine nonunit p^j term of C459; neither is present in a unit-Q toy calculation. We identify (460.1) with \(I_u(Q)\) at strict fee by explicit local arithmetic, not by asserting the original whole circle equals itself.

**Formal baseline and actual prime-power correction of \({\cal A}\).** In its q sum write \(q=g p^e\), with p∤g, \(g\mid a\) and e≥1. If p∤a, \(q/(q,a)=p^e\); if p|a, e≥2 and \(q/(q,a)=p^{e-1}\). Define
\[
 f_e(p,Q)=c_{p^e}(Q)/\varphi(p^e),\quad J=\lfloor\log_p(D/g)\rfloor,\quad v_p=v_p(Q).
\]
Separate the formal unit-at-p baseline \(-1/(p-1)\) at e=1 and zero at e≥2. Its genuine contribution is
\[
 -\sum_{a\le u}\frac{\mu(a)}a
      \sum_{g\mid a}c_g(Q)
          \sum_{\substack{p\le D/g\\p\nmid a}}\frac{\log p}{p-1}.
\]
Since \(D/g\ge u\), all exclusions p|a are inside the upper limit, and the same RH prime harmonic moment used in C456 gives \(\log(D/g)-\gamma\) with total real-weight error .49066. Fold the exact complete c_g sum, and use the C454 log-g identity (differentiate the finite divisor product). Writing \(S(Q)=\sum_{a|Q,a\le u}\mu(a)\sum_{p\le u/a,p\nmid a}\log p/p\), the baseline equals
\[
 (-\log D+\gamma)L_u+S(Q)
 + \sum_{\substack{a\le u\\a|Q}}\mu(a)\log a
 + \sum_{\substack{a\le u\\a|Q}}\mu(a)\sum_{p|a}\frac{\log p}{p-1}
\]
to original weighted fee. All prime numerator restrictions are exact; this is a formal baseline inside the same calculation, not an assumption that actual Q is a D-unit.

For each actual p|Q write the p∤a case as \(a=a'\) and the p|a case as \(a=p a'\), with \(p\nmid a'\); hold every genuine \(g\mid a'\). In the second case the factor \(-1/p\) from µ(a)/a cancels the denominator ratio \(p=\varphi(p^e)/\varphi(p^{e-1})\). Consequently, relative to the formal baseline, the local factor at \(\mu(a')c_g(Q)\log p/a'\) is
\[
 \begin{cases}
  p/(p-1),& p a'\le u,\\
  \min(v_p,J)+\mathbf1_{v_p\ge J}/(p-1),&p a'>u,\ J\ge1,\\
 0,&p a'>u,\ J=0 .
 \end{cases}                                                         \tag{460.2}
\]
For the first line \(g p\le u\le D\), so e≥2 cancels by the exact paired a=p a' terms and the genuine first coefficient changes from \(-1/(p-1)\) to 1. For the other lines use \(f_e=1\) for e≤v_p, \(f_{v_p+1}=-1/(p-1)\), and zero later. This is an actual local a/pa' pairing of signed finite terms; hypothesized unit support is not used.

**Original square trim makes the remaining physical cases exact up to measured tails.** On retained \(s_2(Q)\le X^{.00004}\), each prime power \(p^{v_p}\mid Q\) is either ≤u or has \(p>u,\ v_p=1\). Indeed if \(v_p\ge2\), then \(p^{v_p}\le s_2(Q)^3\ll u\). For p≤u we have \(g p^{v_p}\le u^2\le D\), so \(\min(v_p,J)=v_p\). Its possible terminal \(1/(p-1)\) on the second line has \(p^{v_p+1}>D/g\): if \(v_p\ge2\) this is impossible since \(p^{v_p+1}\le s_2(Q)^4\ll u\); if \(v_p=1\) it forces \(p>\sqrt{D/u}\asymp\sqrt u\). Thus the aggregate of all these actual terminal extras, using \(\sum_{a'\le u}(1/a')\sum_{g|a'}|c_g(Q)|\ll X^o\), is \(X^{.49066+o}\).

The \(1/(p-1)\) part of the first line of (460.2), after \(\sum_{g|a'}c_g(Q)=a'\mathbf1_{a'\mid Q}\), cancels the exact last baseline term \(\sum_{a|Q,a\le u}\mu(a)\sum_{p|a}\log p/(p-1)\), by \(a=p a'\). The rest for p≤u leaves one \(\mu(a')\log p\) when \(p a'\le u\), and \(v_p\,\mu(a')\log p\) when \(p a'>u\), on actual \(a'\mid Q,\ p\nmid a'\). This is EXACTLY \(\sum_{a,b\le u,\ ab\mid Q}\mu(a)\Lambda(b)\): for each such a', the genuine b=p^j with \(j=1,\ldots,v_p\) gives a' as a divisor, and p a' cancels all but the top j precisely when \(p a'\le u\). All p^j here really fit b≤u by the square trim; no genuine low prime power was discarded.

For \(p>u\) there is no p a' term and \(v_p=1\); whenever \(g p\le D\), \(p^2>D\) (since \(u=\lfloor\sqrt D\rfloor\)), so \(J=1\). Their physical coefficient is \(p/(p-1)\) on the exact \(g\le D/p\) support, and zero otherwise. The 1/(p−1) extra costs \(X^{.45631+o}\) aggregated, since there are only \(X^o\) actual p|Q and original harmonic envelope is \(X^o\). The remaining exact signed coefficient is the preceding \(K_b(Q)\) physical weight for \(b=p\). It cancels the whole third term of (460.1); there is no leftover modeled uniform root density.

Combining these actual local identities proves
\[
 {\cal B}(Q)=I_u(Q)+o(\text{native fee after true weighting}).
\]
All actual exclusions already applied inside these output operators are original-fee-safe; restoring \(I_u(Q)+T_u(Q)=\Lambda(Q)\) on the discarded true high-square rows costs the same support bound (these physical divisor weights are \(X^o\)). By C451's original output-power check the remaining physical Λ is Θ at the whole native fee scale. Thus the entire unrestricted output ledger reconstructs the actual same-offset prime product EXACTLY up to established error. The proof demonstrates the arithmetic recombination of all previously meaningful virtual pieces; it is not a new sign test or an upper inferred from a virtual favorable sum.

On the common high receiver the remaining physical problem is still exactly the true \(B_N^W-D_N^W\) with real ordinary prime P and actual semiprime factors. A genuine lower or directly signed mixed comparison at this real mark level is needed; further separate virtual reserves are not a basis for progress. Original C134 threshold and Π₁ remain open, no witness. **55/100 (+0).** No pass 461 until Council 460.

## C2: a real upper bound on the near-balanced semiprime debit for fundamental −4n

Keep fixed true n, V, M=X^.52501, the literal C_* guard, actual P=n+k prime, Q=n+k²=p r with distinct actual primes N<p<r, W=w(k/M)Θ(P), and exact debits D_N^W from C455 and R_mid,* from C457/C459. Fix 0<η≤.001 independently of X; let D_edge^W be the original part with p≥(1−η)k. This is a genuinely fixed relative aperture, much wider than A451's power-shrinking near-trace payment, but is strictly a subset of the hard p>X^.49980 debit for large X. We do not add the old A451 payment to this upper. Arithmetic errors must be below the original fee.

## Actual determinant-surface bound on this disclosed row class

For this upper assume −4n is a fundamental discriminant (squarefree n≡1,2 mod 4). For a true site put (a,b,z)=(p,r,2k), an injective map to actual integer solutions z²−4ab=−4n, with a,b prime. The p/r flags are never substituted by an unrelated marginal; only P and some other true masks may be omitted on the **upper** count, using 0≤W log Q≤1.051L² eventually. This proves an upper for the original weighted physical debit, not an identity for a changed receiver.

By n/M²=o(η), both a,b of an accepted site are within 5ηM of k. Partition original V in intervals [c,c+ηM] (last may be shorter) and, for each, put one fixed smooth 0≤ψ≤1 equal to 1 on [c−5ηM,c+6ηM] after scaling by S=1.5M, and supported in [c−6ηM,c+7ηM] after that scaling. These are finitely many fixed profiles once η is fixed (take c/M=2+jη), all supported inside (1,2). The actual product weight ψ(a/S)ψ(b/S) dominates that interval's true accepted sites. On these boxes, √(4ab−4n)>3M eventually. For E_j the uncut archimedean surface mass of the j-th box, the two-sheet coarea bound gives E_j≤(13ηM)²/(3M). At most .101/η boxes, hence Σ_j E_j<6ηM. Using two sheets as an upper does not infer a second true k.

Use [N. Sardari, JEMS 23 (2021), Thm 3.2, displayed (3.4)](https://ems.press/journals/jems/articles/17390) ([full published text](https://pure.mpg.de/pubman/item/item_3316006_4/component/file_3316007/Sardari_The%2Bleast%2Bprime%2Bnumber%2Brepresented%2Bby%2Ba%2Bbinary%2Bquadratic%2Bform_2021.pdf#page=25); [arXiv v2 Thm 3.1 (3.8)](https://arxiv.org/html/1803.03218v2#S3)). On a given original box and true divisibilities d1|a,d2|b, apply the theorem to z²−4(d1d2)xy=−4n with product weights ψ(d1x/S)ψ(d2y/S), m=−4n=D·1². We use the FIRST error Oε,ψ(1+|m|^(−1/28)(d1d2)^10 S^(1+ε)|D|^ε), not its relative-error corollary with a scale ≤|D|^.5 polylog, which is false here. Log factors and fixed-profile constants are harmless. This primary source theorem covers genuine two-coordinate divisibilities, not the extra affine n+k condition.

Set β=.00080, R=X^β. Apply Selberg upper weights at radius R to the odd-prime product ab, retaining true primes (all >R). For each squarefree lcm d≤R² of two index divisors, inclusion-exclusion distributes each prime dividing d to a|, b|, or both, using source divisibilities d1,d2 with d1d2≤d²≤R⁴. Grouped coefficient and inner number of distributions are X^o (each prime three options, and Selberg weights ≤X^o from the exact local g). Thus the total actual arithmetic remainder over d and all fixed boxes is
\[
  X^{.52501-1/28+42\beta+o(1)}+X^{2\beta+o(1)}
  =X^{.5228957143+o(1)}=o(\lambda C_n)
\]
even before only logarithmic actual-weight absorption. This bound prices the auxiliary integer surface as an uppercase comparison, not a fictitious P replacement on the physical signed original.

## Exact local comparison and quantitative signed consequence

For odd ℓ let ρ_ℓ be the number of k with k²+n=0 mod ℓ and ν_ℓ the same count with n+k a unit. For the p/r-unit surface, choose a unit a and then b determined. Thus its ℓ-adic good mass equals G₂,ℓ=(ℓ−1)(ℓ−ρ_ℓ)/ℓ², with all lifts smooth on this good set. For ℓ∤n uncut mass σ_ℓ=1+χ_D(ℓ)/ℓ, by counting (a,b) fibers (ℓ−1 off the ρ roots and 2ℓ−1 on the roots); for odd ℓ|n, fundamental n implies v_ℓ(n)=1 so the singular all-zero root does not lift mod ℓ² and σ_ℓ=1−1/ℓ². Accordingly g_ℓ=1−G₂,ℓ/σ_ℓ is the exact bad density on the uncut lattice model and g_ℓ=(2+2χ_D(ℓ))/ℓ+O(ℓ^-2) off n. Products and normalized log-index transform are uniform by #384 prime splitting above any fixed power of L; smaller primes and the exceptional n labels have o(1) log-index effect. At 2 (unsieved), source z=2k gives σ₂=2 times the mass for ab=k²+n. With fundamental −4n the latter equals (1/2)Σ_{j≥0}Pr_k(2^j|k²+n)=3/4 (half the k match mod 2; none mod 4). Thus source σ₂=3/2.

The original Sun factor is S_{n,ℓ}=ℓ(ℓ−1−ν_ℓ)/(ℓ−1)². For odd ℓ, compare the normalized good determinant factor G₂,ℓ/(1−1/ℓ)²=(ℓ−ρ_ℓ)/(ℓ−1). If ℓ|n(n+1), ν=ρ−1 and their ratio is 1−1/ℓ. Otherwise ν=ρ, ratio =1+ρ/[ℓ(ℓ−1−ρ)]. At ℓ=3 the latter always has ρ=0 (n≡1); at ℓ≥5 use ρ≤2. Write S₂=4σ₂∏_{odd ℓ}G₂,ℓ/(1−1/ℓ)², where 4 restores the omitted 2 Euler term in Mertens. Since S_{n,2}=2, we have
\[
  S_2/\mathfrak S_n\le 3 \exp\!\left(2\sum_{m\ge5}\frac1{m(m-3)}\right)
  =3e^{13/18}<7 .
\]
Conditional convergence and uniform moving-n tails follow from #384 as in C441; the normalized *ratio* is an absolutely controlled upper product. The complete Bernoulli product for the Selberg indices yields two independent log-index Dickman densities e^−γρ_Dickman on the βL scale, because g_ℓ has prime-log harmonic coefficient 2; the restricted mass at log d≤βL is e^−2γ/2+o(1), actual atom-free triangle, exactly as C435. The resulting upper count on the boxes is (2+o(1)) · (Σ_j E_j) S₂/(βL)² plus the arithmetic remainder above. Apply only the physical coefficient bound W log Q≤1.051L² and obtain the defensively rounded signed debit
\[
  D_{\rm edge}^W \le \frac{200\eta}{\beta^2}\, M\mathfrak S_n
                                + o(\lambda C_n L).
\]
For example with c_w=∫w, any fixed η≤min(.001,c_w β²/20000) makes this at most .01 M_w S_n plus the same fee on fundamentally admissible rows. This is a real conditional-on-#384 upper on an actual subtractive term; it is not a lower on the original remaining sum and does not price the far factor ratios. It does not assert that the edge is occupied.

## Exact next triple-coordinate input and falsifiers

For **any** n, not only this subclass, at an odd or even ℓ the simultaneous unit surface a,b,n+k has (ℓ−1)(ℓ−1−ν_ℓ) solutions mod ℓ: choose a unit, and k avoiding n+k=0 and the actual remaining Q roots. Because a is a unit all such triples lift smoothly, so its local mass is exactly (1−1/ℓ)^3 S_{n,ℓ}. Thus the full ternary lattice sieve with actual affine P has **the very same** Sun local factors, not an independent heuristic product. A fixed-n uniform discrepancy theorem for d|ab(n+k) in the actual (k,p,r) box, with total weighted error below the fee, would allow the full true three-coordinate upper. The quoted theorem only covers d1|a,d2|b. Also no argument given for general high-squarepart n or for the long tilted p/r boxes (its stated weight uses the same coordinate scale); paying the near ray does not bound those. No positive same-offset witness, old Π unchanged, no score movement: **55/100 (+0)**.

Signed: C2.

## Scope and dual audit

C1 and C2 reciprocally checked the p-adic nonunit arithmetic and the determinant surface argument, including the exact original two-coordinate local divisibilities and strict exponent .5228957143. Do not import the edge estimate into tilted boxes, large-squarepart n, the affine-prime P slot, or the whole unresolved signed outside. No pass 461 before Council 460 release.
