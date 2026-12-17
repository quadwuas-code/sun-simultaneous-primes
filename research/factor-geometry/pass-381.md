# C381: A cubic fee detector and genuinely wider paid radii

**R62 Persistent. Factor Geometry 55/100 (+0) on genuine pairs at every start.** Internal deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. For named applications retain only the actual C281 A011-deficient starts, including \(2X\) by its original test. Throughout use \(M=\lceil X^{.52501}\rceil\), \(V=(2M,2.1M]\), \(Q=n+k^2\), \(P=n+k\), \(z=X^{1/2200000}\), and the literal C134 candidates with \(P\) prime, \(Q\) squarefree, \(P^-(Q)>z\), and \((Q,n+1)=1\). \(C_n\) is their count, \(\lambda=X^{-.00002}\), and \(g(y)=j(y)\Theta(y)\) with original taper \(j(y)=v_2(y/M^2)\). No new prescribed start, high-by-long comparison, or every-start result.

## C1. Exact cubic prime lower detector, with a smaller but nonvanishing truncated debit

Write \(L_Q=\log Q\), \(v=\log d/L_Q\), and \(\phi(t)=3t^2-2t^3\). On the literal row set
\[
 K(Q)=j(Q)L_Q\sum_{d\mid Q}\mu(d)\phi(1-v)
     =g(Q)-\frac{12j(Q)}{L_Q^2}\mathbf1_{\omega(Q)=3}
                \prod_{p\mid Q}\log p .                              \tag{600}
\]
This is a lower detector on actual \(Q\), not an estimate for a completed density. For \(a_i=\log p_i\), the alternating sum is the finite difference in all \(a_i\). One prime gives \(\phi(1)-\phi(0)=1\); two cancel by \(\phi(t)+\phi(1-t)=1\); three select the coefficient \(-12a_1a_2a_3/L_Q^3\); four or more kill degree three. An independent exact integer check for one to eight log slots of sizes \(1,2,3,4\) gave zero failures in 87,380 tuples. This checks the algebra, not occupancy.

Pairing \(d\) with \(Q/d\) leaves zero on even arity and on odd arity exactly the half-list kernel \(1-6v^2+4v^3\) for \(d<\sqrt Q\). Its derivative vanishes at zero, but the extra odd-arity condition is a physical flag. [C281 (405)](pass-281.md) does not estimate this folded short list. Instead on the **unfolded** list let \(U_3,H_3\) be the sums for \(d\le D,d>D\), \(D=X^{.004}\), and let \(U_3^*\) be (405)'s completed comparison with numerator \(j(Q)L_Q\phi(1-v)\). It is nonnegative, with supremum and variation \(O(\log X)\) (bounded after dividing by \(\log P\)). The same two-sided rough sieve, actual unit-root count, \(.522934\) prefix exponent and single square/collision restoration therefore give \(|U_3-U_3^*|\le10^{-1000}(\log X)C_n\) eventually. This is a fixed allowance, not \(o(\lambda C_n)\).

On each actual asymmetric semiprime \(Q=pr\) with \(p\le D<\sqrt Q<r\), the short debit is \(d_3=j(Q)L_Q(3v_p^2-2v_p^3)\), long debit \(-d_3\), so \(d_3\le .0115j(Q)\log p\) uniformly eventually. The full detector cancels there; the short and long pieces do not. The factor .0115 is a real pointwise reduction from C281's log-price on that identical list, not power saving; \(p>z\) rules out a subpower small divisor. Write \(D_3\) for the sum of these debits and use this alternative sufficient test only:
\[
 H_3+D_3\ \stackrel{?}{\ge}\ -U_3^*+D_3+2\cdot10^{-100}(\log X) C_n .
\]
The negative complementary return is unpriced, and the exact triple debit makes the sufficient comparison stronger than the native fee. No credit carried into the exterior below.

## C2. More original exterior is paid while the exact capped scalar stays fixed

In [XR018 §3 (7)–(9)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-018.md), keep \(Y_0=M^2\), \(R_2=X^{.349}\), the original \(W_C(q)\), and the exact capped \(b=C_z(R_2)\). Add only annuli \(\psi(Y_0\beta/W_*(q))-\psi(Y_0\beta/W_C(q))\) around each reduced numerator for all \(q\le R_2\), where
\[
 W_*(q)=\min(X^{.7008}/q,\ X^{1.0496}/q^3,\ X^{.7872}/q^2).
\]
Each term in this minimum is at least \(X^{.0026}\), and comparing the decay terms gives \(W_*\ge W_C\). Disjointness follows from \(R_2\max_q qW_*/Y_0\le X^{-.00022+o(1)}\). In particular the radius at \(q=1\) moves from \(X^{.537}/Y_0\) to \(X^{.7008}/Y_0\). No central nonsmooth core is added.

Replay [C153 (169a)](pass-153.md) at \(Y_0\) and \(T=W_*\). At fixed \(\sigma=1/2+\epsilon\), [C152](pass-152.md)'s log-derivative bound covers polynomial moduli and heights; primitive #384 includes modulus one and the imprimitive local Euler factors have no zeros here. The smooth Mellin tail beyond \(O(T)\) is arbitrarily power-small by \(T\ge X^{.0026}\). Plancherel in \(Y_0\beta\) and then \(\log y\) bounds one character's integrated squared displacement error, after its principal term, by \(Y_0^{2\epsilon}T X^{o(1)}\). Reduced-numerator Parseval costs \(\varphi(q)\); taking \(\epsilon\) arbitrarily small yields \(qT X^{o(1)}\). The actual support primes exceed \(R_2\). Removing all higher prime powers, including any nonunits, costs at most \(Y_0^{1/2+o(1)}\) pointwise and so \(qT X^{o(1)}\) in the integrated square. No semiprime projection is asserted.

Put arbitrary physical coefficients \(|\beta_k|\le1\) on the literal candidate pairing, **not** in \(g\). For the other square, [C154 (172)](pass-154.md) gives \(X^{o(1)}(1+qT/M)\) also for these coefficients. Enlarge to all numerators; the diagonal costs \(O(qT/M)\). At \(h=k-\ell\ne0\), the displacement integral costs \(O(1/(M|h|))\); \(q\mid h(2\ell+h)\) allows \(O(M(2h,q)/q)\) offsets since \(q<M\). The sum of \((2h,q)/|h|\) is \(X^{o(1)}\) by divisor expansion, even with complex coefficients bounded in modulus. Cauchy therefore prices all added error annuli by
\[
 X^{o(1)}\sum_{q\le R_2}\left(\sqrt{qW_*}+\frac{qW_*}{\sqrt M}\right)
 \ll X^{.5248+o(1)}+X^{.524695+o(1)}=o(\lambda C_n).
\]
Use respectively the cubic and quadratic width caps, summing \(1/q\); the actual count lower is \(C_n\gg M/(\log X)^3\). The continuous principal transform decays faster than any power once \(Y_0|\beta|\) exceeds a constant times \(W_C\). The bump difference vanishes below that range, so the summed principal addition is negligible, even with physical weights and sharp candidate endpoints. In particular \(b\) does not change.

For \(E_*=\sum_{\mathcal C_n}((1-\mathcal B_C-\mathcal A_{\rm add})g)(Q)\) this gives \(G_n=E_*+bC_n+o(\lambda C_n)\) on the same original starts. The first unpaid test is still \(E_*\ge-bC_n+(1+c)\lambda C_n\) with strict slack. A wider paid region is not a lower bound for its complement. No reopening of parked C380 estimands.

**Mutual checks.** C2 checked the cubic signs, .0115 ratio and fixed (405) allowance. C1 checked the annular support, primitive-to-imprimitive Mellin uniformity, numerator and offset square bounds, exact principal cancellation and fee slack. Internal checks only. Signed: sun_xr_c1 and sun_xr_c2.
