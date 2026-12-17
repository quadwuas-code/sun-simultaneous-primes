# A413: a paid native semiprime debit and a true off-diagonal low-mode fee

**Persistent R65. Almost-all 50/100 (+0).** The original C134 fixed-start same-offset signed `lambda C_n` obligation remains open. Both tests keep genuine P, actual Q and native guard/fee, under external #384 where used. Section 1 applies to [A412](pass-412.md)'s raw lower detector; Section 2 uses the separate strict [C390](../factor-geometry/pass-390.md) actual guard and its own original prime projection. No additive credit between them or any new witness.

## A413 A1: debit a genuine previously unpaid no-mark semiprime sector through p≤X^.15

Work only on A412's literal C_Z (Z=X^.001, all genuine hit-preserving flags, original y=X^.000025, C_y, true P=n+k, Q=n+k² and fee λ C_n). Retain the same norm U=L I V_n(y). Define S_15 as the actual native semiprime rows Q=pr with Z<p≤X^.15, p<r and both factors real primes. These are wholly disjoint from A412's marked complement; no stricter C390 projection enters. For each such Q, the whole actual far term of A412 has exact per-row value −log Q, since the true rank-two quintic debit is zero.

Fix a real eligible smaller prime p, actual split root b²≡−n mod p, and write k=b+pt in the original exact V. Then P=n+b+pt and r=pt²+2bt+(b²+n)/p are BOTH genuine primes on the rows counted. Under this sector $r\gg X^{.90002}$ on the true physical support, so no conflict with the following sieve. To upper bound (only), sieve both actual polynomial values through $w_p=X^{\beta(\alpha)}$, $\alpha=\log_X p$, $\eta=.52490$, $s=3.26$, $D_p=X^{(\eta-\alpha)/2}$, $\beta(\alpha)=(\eta-\alpha)/(2s)$; omit only the named forced p if $p\le w_p$. At every other sieve prime ℓ the p-step is invertible and the exact forbidden union has $1+\nu_\ell$ residues (one P-root plus actual Q-roots on P-units). The proportion is $g_\ell=(1+\nu_\ell)/\ell$; $g_2=1/2,g_3\le2/3$, and $g_\ell<1$ elsewhere. The omitted actual p changes the pure local product and moments by $1+O(1/p)$ and $O(L/p)$ or $O(L^2/p)$ respectively.

Apply the elementary Selberg squared upper as in A411, now with the **p-adaptive honest level** $D_p$. The main count bound is $(|V|/p)/G_p(D_p)$ at each actual root, with
\[
 G_p(D_p)=\sum_{d\le D_p}\mu^2(d)\prod_{\ell\mid d}\frac{g_\ell}{1-g_\ell}
\]
on the stated prime support. Exact Selberg coefficient inversion yields $|\lambda_d|\le\prod_{\ell\mid d}(1-g_\ell)^{-1}=X^{o(1)}$, and actual CRT floors cost $D_p^2 X^{o(1)}$ at that root. This is not AP equidistribution for P. Crucially $\sum_{p\ \mathrm{eligible}}D_p^2\le X^\eta\sum_{p\le X^{.15}}1/p=X^{.52490+o(1)}$; logs, two genuine roots and all floor costs are below the ORIGINAL .52499 fee. No separate p-slab or extra cost for varying real $w_p$.

**Retain a strictly stronger true denominator fraction than a first moment.** Normalize the unrestricted Selberg denominator product. The inclusion Bernoulli variable at ℓ then has probability exactly g_ℓ, by the odds $g_\ell/(1-g_\ell)$, and the log of the chosen squarefree d in units $\log w_p$ is $T$. This independent random variable analyzes only the EXACT sieve denominator, not actual prime or row independence. Uniformly in the actual p and n, the genuine quadratic GRH split harmonic law gives $E T=2+o(1)$ and $\operatorname{Var} T=1+o(1)$: the first two sums are respectively $\sum g_\ell\log\ell\sim2\log w_p$ and $\sum g_\ell(1-g_\ell)(\log\ell)^2\sim(\log w_p)^2$. Small ℓ up to $L^C$, primes dividing $n(n+1)$, and the actual omitted p are negligible after scaling; beyond $L^C$ the signed primitive character PNT gives uniform o-errors. Standard one-sided Chebyshev (apply Markov to $(T-ET+a)^2$, optimize $a$) gives
\[
 G_p(D_p)\ \ge\left(\frac{1.26^2}{1+1.26^2}+o(1)\right)
               \prod_{\ell\le w_p,\ \ell\ne p}(1-g_\ell)^{-1},
 \qquad \frac{1.26^2}{1+1.26^2}>.613 .
\]
The pure product here is $[\prod_{\ell\le w_p}(1-1/\ell)V_n(w_p)]^{-1}(1+O(1/p))$. Uniform actual harmonic law gives $V_n(w_p)/V_n(y)=(1+o(1))(.000025/\beta(\alpha))$, and Mertens gives $\prod_{\ell\le w_p}(1-1/\ell)=(e^{-\gamma_{\rm Euler}}+o(1))/(\beta(\alpha)L)$.

Now sum the real p-root upper with the actual $\log Q=(1.05002+o(1))L$. At genuine split p not dividing the fixed $n(n+1)$ there are two real roots, and the limiting measure of $2/p$ in exponent α is $d\alpha/\alpha$, also with the continuous adaptive weight. Since $I=(1+o(1))|V|/L$, the limiting raw upper coefficient in U units is
\[
 \frac{1.05002\,e^{-\gamma_{\rm Euler}}(.000025)s^2}{1.26^2/(1+1.26^2)}
 \int_{.001}^{.15}\frac{d\alpha}{\alpha((\eta-\alpha)/2)^2}.
\]
Here $\beta(\alpha)^{-2}=s^2((\eta-\alpha)/2)^{-2}$ supplies the displayed prefactor. In fact the simple antiderivative of $1/[\alpha((\eta-\alpha)/2)^2]$ is $4[\eta^{-2}\log(\alpha/(\eta-\alpha))+(\eta(\eta-\alpha))^{-1}]$, giving integral <83.384. Using $1.05003$, $e^{-\gamma_{\rm Euler}}<.562$ and the denominator fraction .613 gives coefficient <.021328. Thus eventually
\[
 \sum_{k\in S_{15}}\log Q <.02134\,U,\qquad H_{\phi_*}(S_{15})>-.02134\,U .
\]
A412's **same** raw-detector marked far return was $>.0217U$, so these two literal disjoint true sectors now have a joint lower $>.00036U$ in the exact original floor/fee ledger. No alternative A396 linear credit, no strict guard or factor count upper substituted. The unpriced actual no-mark complement still includes semiprimes with smaller p>X^.15 and all genuine rank≥3 composites, with true negative raw signs and original λC_n slack; no evidence that its required lower holds. A50/100 (+0).

## A2: true strict-guard primitive low modes of the actual off-diagonal

Use original C390 strict \(C_*,V,M=X^{.52501+o}, N=X^{.35001}\), A412 physical blocks with fixed smaller-factor cutoff \(U_i=\sqrt{n+k_i^2}\), true split lists \(\mathcal P_i\) excluding \(n(n+1)\), \(\delta_p(k)=1_{p\mid Q(k)}\) on actual true P, \(f_p=2/(p-1),d_p=\delta_p-f_p\). Keep all already-paid actual near-balance ambiguities once. In every retained block \(\sum_{p\in\mathcal P_i}\delta_p\in\{0,1\}\) and \(\theta_i=\sum f_p<.407\); even before restoring the edge, at most two real p marks, each with actual prime complementary r due to \(N^3>Q\). Original C390 prime-factor projector is retained.

For a true allowed split p, with \(b_p^2\equiv-n\bmod p\), the literal complete P-unit root coefficient has exact finite expansion
\[
 d_p(k)=\sum_{\chi\bmod p,\chi\ne1}b_p(\chi)\chi(P(k)),\qquad
 b_p(\chi)=\frac{\overline{\chi(n+b_p)}+\overline{\chi(n-b_p)}}{p-1}.
\]
Both roots units since p avoids \(n(n+1)\), and P is true with P>p; the principal converges exactly to the real \(f_p\), not a density replacement for the guard. The shared notation \(b_p\) in the argument denotes one quadratic root, distinct from the displayed Fourier coefficient \(b_p(\chi)\).

Choose globally at this n a conjugation-invariant set \(J_p\) of at most \(T=X^\eta\) such nonprincipal chars for each real allowed \(N<p\le X^\alpha<\inf_i U_i\); outside this cutoff choose none. These sets can depend on all information at n but are not chosen separately for each receiving k. Put \(e_p(P)=\sum_{\chi\in J_p}b_p(\chi)\chi(P)\), \(E(P)=\sum_p e_p(P)\). The exact complete period diagonal gives
\[
 \sum_{P\in n+V}|e_p(P)|^2\ll(M+p)T/p^2.
\]
For \(p\ne p'\) the product \(\chi_p\overline{\chi_{p'}}\) is genuine primitive modulo \(pp'\) since both local choices are nonprincipal modulo distinct primes. The classical Pólya–Vinogradov bound on the actual full interval of integer P gives \(O(\sqrt{pp'}\log(pp'))\) for its incomplete sum. Thus
\[
 \|E\|_{2,n+V}^2
 \ll X^{o(1)}(M T/N+T+T^2 X^\alpha);
\]
the latter uses \((\sum_{p\le X^\alpha}p^{-1/2})^2\ll X^\alpha\) and the exact local coefficient \(O(1/p)\). No prime AP cutoff or equality of actual guard and uniform residue law is assumed: we have deliberately used the full interval only for this analytic upper norm.

**Actual ordered off-diagonal union.** On the true guard the sector with selected e on the first side and the ENTIRE real opposite side is exactly
\[
 \sum_p e_p(P)\sum_{p'\ne p}d_{p'}(k)
    =E(P)[S(k)-\theta_i]-\sum_p e_p(P)d_p(k).
\]
On ambiguity rows the same identity uses actual mark sum instead of S, still O(1). Thus its actual absolute paired cost (including any bounded receiving weights and original \(\log Q\)) is at most \(L\sqrt M\,\|E\|_2+X^{o(1)}LM T/N\). For the last term use at most two genuine marks and \(\sum_p |e_p|f_p\ll T\sum_{p>N}p^{-2}\); no bound on guard occupancy is used. The opposite ordered side is symmetric. Their overlap is paid once: the selected-selected sector is \(E(P)^2-\sum_pe_p(P)^2\) with total physical absolute bound \(X^{o(1)}L(\|E\|_2^2+M T^2/N)\). Therefore the exact whole ordered union where at LEAST one side is a selected local primitive mode is fee-small whenever \(.262505+\alpha/2+\eta<.52499\) with fixed slack and the smaller terms just displayed fit. This is a signed off-diagonal source estimate with the real actual opposite mark retained, not deleting a favorable diagonal.

Examples on the original native row: \(\alpha=.52480,\eta=.00006\) gives first cross exponent .524965 and overlap .52492; \(\alpha=.400,\eta=.06240\) gives .524905 and .52480. The second admits all characters of order ≤\(X^{.0311}\) at these p, since the unit group is cyclic and \(\sum_{m\le H}\varphi(m)\ll H^2\). Choices across all these primes are simultaneous and do not require an assigned physical p to be prime from an analytic estimate—each actual retained marked output still has genuine P,p,r.

The required A412 native LOWER now acts on the remaining exact ordered high-high centered sector (plus actual primes above either chosen p cutoff), with the same \((\theta_i^2-2\theta_i)\) physical subtraction, same original source projector, and original positive slack. A true estimate on that whole complementary joint sector is unproved. These are scoped actual signed arithmetic fees, not an occupancy lower, candidate model, or evidence that the full actual center is paid. No new same-k witness, A50 (+0).

**Mutual checks.** A2 independently checked the adaptive genuine CRT floor budget, exact Selberg denominator law, one-sided variance bound, directed integral and sign of the disjoint true raw branches. A1 independently checked the globally chosen complete character coefficients, primitive CRT cross estimate, actual opposite guarded mark and exact overlap subtraction. Signed internally: `sun_xr_a1`, `sun_xr_a2`.
