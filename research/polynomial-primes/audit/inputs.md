# Independent audit of the quadratic-polynomial inputs

1 January 2027 • Scope includes [the full draft](../round4/moments.md), with detailed checks of §§2–3 and 5 and the dependence of §6.1 on the smoothing parameters.

**Verdict.** I found no obstruction to (6), (8), (9), (11) or (12) as deductions from GMPP Propositions 2.2 and 2.4. Both estimates allow the coefficients used here. The saving survives the dyadic subdivisions, the prime shift weight and the division by four. The most important caveat is an incorrect numerical support restriction in a proof of one of the external inputs. I give a counterexample to that restriction and a repair below. I found no counterexample to either proposition or to the draft's average.

**Publication assessment.** A credible candidate for an application paper after revision. The strongest candidate for novelty is the full rough-factor distribution at the unequal scales \(p\asymp X,\ q\asymp X^2\), including the signed functional and the macroscopic offset range. The arithmetic estimates and the main sieve mechanism belong to GMPP. I found no earlier theorem directly giving this combination. Priority is uncertain, and I have neither formally verified the preprint nor audited every classical result it invokes.

## 1. What the preprint actually permits

The [arXiv history](https://arxiv.org/abs/2610.41356) listed only v1 dated 30 October 2026 when checked. I compared the unversioned and v1 statements and read the relevant parts of the [v1 source](https://arxiv.org/src/2610.41356v1) and PDF, especially §§2, 5, 7–8 and 9. I use \(Y\) for GMPP's global parameter. Their \(F\prec\prec G\) allows the multiplier \(Y^{o(1)}\).

| Potential failure | Check and consequence |
|---|---|
| Wrong sign or normalization | [Definition 1 and §2.2](https://arxiv.org/pdf/2610.41356v1#page=5) use \(k+h=m\), the positive square indicator and the negative sign in \(e_r(-\alpha k)\). Thus \(k=4q-h\), and the congruence for multiples of \(d\) uses \(-h\). There is no second copy of the negative square root. |
| Nonuniform \(H\) or sparse prime shifts | The propositions allow \(H\le Y^{1/2+o(1)}\). With \(H=\lceil17X\rceil\), \(Y=cX^2\), the exact \(\nu=1/2-\log H/\log Y\) is \(O_c(1/\log Y)\). Each \(h=4p-1\) occurs at most once and \(p<4X\). The weight is 1-bounded even on a short prime interval. No density, cancellation or squarefreeness of the shifts is required. |
| Varying smoothing | [§2.1](https://arxiv.org/pdf/2610.41356v1#page=4) permits nonnegative smooth cutoffs on \([1/2,1]\) with derivative costs of order \(\Delta^{-j}\) for polylogarithmic \(\Delta^{-1}\). The draft's \(\delta\) is a separate exponent parameter. In §6.1 take \(\Delta\asymp_{\epsilon,B}L^{-(B+3)}\) and fix \(\delta\) until after the limit. An identically zero minorant can be dropped. |
| Both marked coefficients must be squarefree | [Proposition 2.2](https://arxiv.org/pdf/2610.41356v1#page=5) imposes this and sums over coprime pairs. The inputs are \(2d_1,d_2\) with \(d_1,d_2\) odd, squarefree and coprime. The modified first coefficient is zero away from twice an allowed odd integer. |
| The large factor has a square divisor | [Proposition 2.4](https://arxiv.org/pdf/2610.41356v1#page=6) requires squarefreeness of the small coefficient only. [§8.1](https://arxiv.org/pdf/2610.41356v1#page=36) eliminates the large coefficient in the first Cauchy–Schwarz step. There is no coprimality requirement between the two variables, and \(m=4v\) is allowed. |
| Signed coefficients or cross-conditions | Both estimates accept independent divisor-bounded coefficients. Complex phases are explicit in the conjugates in [§5.2](https://arxiv.org/pdf/2610.41356v1#page=14) and §8.1. Splitting real and imaginary parts would also suffice. A weight depending jointly on the prime shift and output cannot in general be used. |

The positive-\(\nu\) assumption in GMPP's [§9.2](https://arxiv.org/pdf/2610.41356v1#page=49) is relevant to their sieve lemmas. The draft redoes the inclusion-exclusion step with interior exponents. It only needs Propositions 2.2 and 2.4. This distinction also avoids a need to extend their Type \(\mathrm I_2\) argument.

### Exact exponent margins

Write \(\eta=\delta/10,\ R=Y^{\delta/1000}\). Eventually \(|\nu|\le\delta/40\). For (8), the dyadic scales \(2D_1,D_2\) have exponents at most \(0.39+o(1),0.34+o(1)\). The two separate ceilings are \(1/2-\nu-\eta,3/8-3\nu/4-\eta\). For the joint ceiling,
\[
 (5/2)(0.39)+3(0.34)=1.995,\qquad
 2-\eta-1.995>0.0048 .
\]
This absorbs fixed multiplicative factors. In (12), allocating the entire small inclusion-exclusion divisor to \(l_1\) requires at most \(0.38+\delta/4<0.3805\) before the factor of two. The second input can reach \(0.34\).

For (9) take \(m\in[M,2M)\), \(N=Y/M\) exactly. On the nonzero support \(Y/2\le mu\le Y+H\), hence \(N/4\le u\le 2N\). The active \(N\)-range is consequently
\[
 \tfrac12Y^{\delta/4}\le N\le 4Y^{1/4-3\delta/4}.
\]
The margins against the open endpoints \(\nu+\eta\) and \(1/4-\nu/2-\eta\) are at least \(\delta/8\) and \(51\delta/80\) before fixed factors. Also \(\nu\le 1/6-2\eta\) and \(M,N>1\). The two aggregate errors before logarithmic losses are at most \(Y^{1-\delta/2000+o(1)}\) and \(Y^{1-\delta/4000+o(1)}\). Neither can be used with a freely varying \(\delta(X)\) without another uniformity argument.

## 2. The factor of four and the signed split

For odd \(p\), \(h\equiv3\bmod 8\). If \(2d\mid r^2+h\) for odd \(d\), the root is odd and \(r^2+h\equiv4\bmod8\). Thus the actual count on \(2d\) is exactly the count at \(4q\) with \(q\) odd and \(d\mid q\). The same substitution for the model would be false. Write \(C_s=\sum_h\gamma_h K_s(-h)\). The completed model on \(2d\) minus the required completed model is
\[
 \frac{\sqrt Y I_f}{8d}
 \sum_{\substack{s\mid d\\R/8<s\le R}}
 \left(3-\mathbf1_{4s\le R}-2\mathbf1_{8s\le R}\right) C_s ,
\]
up to a negligible Poisson remainder. The sign follows from subtracting the contributions \(1,0,1,2\) at \(1,2,4,8\) from four copies at 1. For (6) with \(D>1\), any factor of the squarefree \(D\) in the completed frequency kills its odd local term by \(K_\ell(0)=0\). All nonzero frequencies in these completions have a power margin from \([8Dd,r]\ll_D dR\ll_D Y^{0.73+\delta/1000}\).

The reduced Fourier coefficients of \(K_s\) have squared norm at most 2 by the Gauss bound. The additive large sieve and Cauchy–Schwarz give a cost per dyadic \(T\) of
\[
 Y^{o(1)}\sqrt Y\left(H/\sqrt T+\sqrt{HT}\right).
\]
In (6) the two terms save respectively at least \(\delta/2000\) and \(\delta/4\) in the exponent, up to \(o(1)\). The root-count rounding errors contribute \(\ll H Y^{1/2-\delta/2+o(1)}\). In (8) the remaining comparison only uses \(T\ll R\). Applying this additive-sieve estimate all the way to \(Y^{0.73}\) would fail. GMPP's factorable estimate, which already compares the two sequences on \(2d\), is what makes the shorter correction legitimate.

In (11) and (12) the short inclusion-exclusion divisor \(d\le V\) is made of primes strictly below \(Z\). It is coprime to each marked prime. In (11), \(U_0V=Y^{1/2-3\delta/4}\) fits (6). In (12) the representation \(d_1=l_1d\) is unique, and \(l_1\ne l_2\) is enforced by the coprimality in Proposition 2.2. In the long part \(d>V\), write \(d=ud'\). The conditions
\[
 V<u\le VZ,\quad u/P^+(u)\le V,\quad P^+(u)<P^-(d')
\]
identify exactly one increasing prefix. Inside the last inequality the finite sentinel for \(d'=1\) exceeds all factors since \(q<Y\) eventually. A cyclic Fourier expansion separates that inequality with total coefficient norm \(O(\log Y)\). For example, at a nonzero frequency \(a\bmod W\) its normalized coefficient is \(O(1/\min(a,W-a))\), for \(W>4Y\). The factors \(\mu(u)\) and \(\mu(d')\) stay on their own sides. All marked primes and the unrestricted quotient are in the large coefficient, with multiplicity bounded by a fixed divisor power. No removal of a hidden coprimality condition with this quotient is needed.

Finally, for the three large factors in increasing order, \(s\le1/3,\ t\le3/8+\delta/2\) have strict slack against \(0.34,0.38\). The use of positive actual counts for boundary cells is essential. Taking absolute values of the model term by term would lose the argument. The prime, semiprime and triple subtractions involve bounded multiplicity for fixed cells, and refining the grid after the asymptotic comparison is legitimate.

## 3. A real defect in the source, with a local repair

**The support bound in [GMPP (5.17), p. 19](https://arxiv.org/pdf/2610.41356v1#page=19) is too narrow for the Poisson step on [pp. 20–21](https://arxiv.org/pdf/2610.41356v1#page=20).** This concerns the derivation of a majorant, so the counterexample below is to that intermediate restriction. It does not disprove the final estimate.

Use GMPP's notation in this paragraph, with \(Y\) for the scale and \(\ell\) after the replacement by \(4\ell\). Put \(T_*=\sqrt Y|\ell|/(D_1D_2)\). Their transformed sum contains
\[
 \psi_f\!\left(\frac{n d_1 g b}{\sqrt Y\ell}\right),
 \qquad \psi_f(x)=\tfrac12 f(x^2),\quad n\equiv 2b'u\pmod{|\ell|}.
\]
The smooth majorant has \(D_1/2\le d_1\le 5D_1/2\) and \(D_2\le gb\le 2D_2\). The implied lower bound on \(|n|\) is \(T_* /(5\sqrt2)\), weaker than the displayed \(T_*/4\).

For an exact example take
\[
 \sqrt Y=H=4096,\quad D_1=512,\quad D_2=256,\quad
 d_1=994,\quad g=1,\quad b=503,\quad b'=499,\quad
 \ell=2012,\ u=250,\ m=0,\ n=12.
\]
Then \(m\equiv g^2bb'u^2,\ n\equiv2b'u,\ 2bu\equiv0\bmod\ell\). The argument of \(f\) is \(2223081/4194304\in(1/2,1)\), while \(|n|/T_*=96/503<1/4\). Choose \(f\) positive at that point. No other representative in the residue class belongs to the printed range.

This persists at arbitrarily large scales. Take \(D_1=Y^{0.39},D_2=Y^{0.34}\), \(d_1\) twice a prime near \(1.95D_1/2\), and distinct primes \(b,b'\) near \(1.95D_2\). Put \(g=1,\ell=4b\) and take \(n\) the closest multiple of 4 to \(0.21T_*\). Then \(T_*\to\infty\). Choose \(u=2v\) with \(b'v\equiv n/4\bmod b\). The same three congruences hold with \(m=0\) and the argument of \(f\) tends to \((0.21\cdot1.95^2)^2\in(1/2,1)\). The integer \(\ell\) is well inside the permitted range.

**Repair.** Replace \(T_*/4\) by \(T_*/8\) for both \(n,n'\) and retain the upper bound \(4T_*\). In the dyadic counting proof in §5.4 take factors \(1/16,16\) for the dual ranges and allow a factor 2 in the upper cutoff for \(|m|\). The proof of Lemma 5.9 uses only the order of magnitude, the exclusion of zero in each present \(n\)-sum and the inequalities \(g^2bn^2\ne4b'm,\ g^2nn'\ne4m\). The last two follow with these constants from \(D_2\le Y^{0.49}\) and \(0<\varepsilon<10^{-3}\). The divisor estimates, lattice count and final powers are unchanged. Alternatively narrow the initial dyadic intervals before enlarging the smooth supports.

Two other apparent problems resolve directly in the detailed proof.

* The [§2.4 sketch, p. 7](https://arxiv.org/pdf/2610.41356v1#page=7) prints \(D_1^{5/2}D_2^3<Y\). [Equation (5.18)](https://arxiv.org/pdf/2610.41356v1#page=19) and the next page bound the squared error by \(Y^{o(1)}H^2D_1^{5/2}D_2^3/Y\). Comparing with \(H^2Y/R\) gives the intended \(Y^2/R\). The draft uses the correct proposition.
* In [§8](https://arxiv.org/pdf/2610.41356v1#page=36), some majorizing sums suppress the squarefree support after the coefficients are dropped. Retain it when applying Lemmas 7.6–7.8, as explicitly required in §8.6. The first and second Cauchy–Schwarz steps allow this. The diagonal needs \(N\gg Y^\eta Y^\nu\), and \(N^2/H<Y^{-2\eta}\) gives the required margin for the remaining bounds. The \(R/\sqrt Y\) bound on \(\sigma_0\) up to \(Y^{o(1)}\) used here follows from the root-count expansion in Lemma 7.8. The draft's weaker pointwise estimate suffices for its separate repeated-factor estimate.

## 4. A shorter replacement for the narrow-band input

The following argument can eliminate the dependency of (1) and (3) on the fixed-row divisor analysis. The normalization mean is still needed to convert (3) into (2). This is an independent suggested simplification, outside what the original draft claims to have proved.

Let \(J\subset[X,2X]\) have length at least \(X/L^B\). For each prime \(r\) in either band of §5, count \(n\in J,\ 1\le k\le 2X\) with \(r\mid n+k^2\). Sieve \((n+k)(n+k^2)\) by primes below \(z_s=X^{1/1000}\), at level \(D_s=X^{1/100}\). The band primes satisfy \(D_s<r\ll_c X\), so this sieve majorizes all pairs in question, even when \(r>n\). For squarefree \(j<D_s\) and a specified pair of classes \(n\equiv a,\ k\equiv b\bmod j\), additive orthogonality at \(r\) gives
\[
 \frac{2X|J|}{rj^2}
 +O\!\left((1+X/(jr))\sqrt r\log^2(2r)\right).
\]
Indeed, the zero frequency gives the main term up to endpoint rounding. For the nonzero frequencies the linear progression sums in \(n\) have total absolute value \(O(r\log(2r))\) by the geometric sum and \((r,j)=1\). The quadratic progression sum in \(k\) costs \(O((1+X/(jr))\sqrt r\log(2r))\) uniformly, by splitting into complete periods and completing the last interval by Fourier inversion. Every complete Gauss sum here has magnitude \(\sqrt r\), by squaring and translating.

At \(\ell\mid j\) there are \(2\ell-2\) bad residue pairs, the union of \(n=-k\) and \(n=-k^2\) with two intersections. Consequently \(g(\ell)=(2\ell-2)/\ell^2\), and \(\prod_{\ell<z_s}(1-g(\ell))\ll L^{-2}\). The [Selberg upper sieve, §2](https://arxiv.org/pdf/math/0209360#page=11) gives at most twice this product times the starting mass plus the weighted remainder. In detail, the product times the usual sieve denominator is the probability that the product of independently included primes, each with probability \(g(\ell)\), is below \(\sqrt{D_s}\). Its expected logarithm is at most \(2\log z_s+O(1)\), so Markov gives probability at least \(1/2\) for large \(X\).

There are \(\le j\,2^{\omega(j)}\) bad pairs of classes modulo \(j\). With the sieve remainder weight \(3^{\omega(j)}\), the total error even over every candidate prime \(r\le C_c X\) is
\[
 \ll X^{o(1)}\sum_{j<D_s} j\sum_{r\le C_cX}(\sqrt r+X/\sqrt r)
 \ll_c X^{1.52+o(1)}.
\]
The main terms cost \(O_c(X|J|L^{-2}\sum_{r\ \mathrm{in\ bands}}1/r)\). The prime reciprocal sum is \(O_c(\delta+1/L)\) by dyadic division and Chebyshev's upper bound. This gives the required endpoint error uniformly for fixed \(B,c\), without changing to the complementary divisor. It also handles the bounded-overlap enlargement in §6.1 after summing over the finite set of scales. For the edges omit the condition at \(r\) entirely. In a strip of offsets of constant width \(W\ll X\) per row, a pair of classes has mass \(|J|W/j^2+O(X/j+1)\), including strips whose endpoints depend on \(n\). The same sieve gives \(O(|J|W/L^2+X^{1.01+o(1)})\).

## 5. Scope, other theorems and priority

* [Lyall–Rice, Theorems 1–2](https://arxiv.org/pdf/1103.5030#page=1) already supply the local constant for the polynomial difference \(x(x-1)\), with both primes allowed up to a common bound. At bound \(X^2\) their weighted error \(O_A(X^3/L^A)\) is larger than the target mass \(X^2\). [Tao–Ziegler, Theorem 1.4](https://arxiv.org/pdf/1603.07817#page=4) and [Matthiesen–Teräväinen–Wang, Theorem 1.1](https://arxiv.org/pdf/2405.12190#page=2) use the scale \(k\) around the square root of the row scale, or below it. The latter theorem with \(k\le X\) allows \(n\le X^2\), with error \(O_A(X^3/L^A)\) before normalization.
* [Granville–Mollin, Theorem 2](https://www.impan.pl/shop/en/publication/transaction/download/product/82930#page=4) treats \(x^2+x+A\) in a shorter \(x\)-range and for a positive proportion of integer shifts. [Baier–Zhao, Theorems 1–2](https://arxiv.org/pdf/math/0701577#page=2) require a shift range above the square-root scale by a power. [Zhou, Theorem 1.2](https://arxiv.org/pdf/1704.01908#page=2) has a logarithmically enlarged shift threshold and an unshifted monomial in the base variable. None gives this weighted prime-shift result directly.
* [GMPP Theorem 1.1](https://arxiv.org/pdf/2610.41356v1#page=2) tests primality of the shifted square itself. At the relevant odd root \(4q\) is composite. Its \(\Lambda\) weight vanishes for \(q\) an odd prime. [GMPP §§9–10](https://arxiv.org/pdf/2610.41356v1#page=49) already contain the model for almost-prime factors, the greedy split, and the treatment of the critical triple region. The transfer to the divided output and recovery of all labelled rough patterns are where a new application can plausibly be argued.
* The relevant [gln pair statement](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L22055-L22073) and [OpenAI Grand RH statement](https://github.com/openai/math/blob/main/lean/OAI/NumberTheory/Langlands/Challenges/GrandRiemannHypothesis.lean#L31-L46) tensor at a single place. In rank one this gives coefficients \(\chi_1(p)\chi_2(p)\). It gives no direct bound for the two-variable coefficient in this proof. The [gln prime-sum definition](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L19933-L19939) also fixes the data inside its asymptotic. No zero-free conjecture, gln inference or Grand RH input is needed here. I did not rebuild either verification library.

**Recommended presentation.** Isolate the two GMPP estimates, document the constant-factor repair, and present the endpoint sieve above as a standalone lemma. Lead with the factor-distribution theorem in the unequal-scale region. State explicitly that the row sum precedes the absolute value in the signed corollary. This rules out a claim about arbitrary exceptional rows. No conclusion here certifies the separate numerical proportion theorem.

[Independent finite checks](inputs_check.py) verify the omitted frequency, rational exponent inequalities, 84 complete-period sieve cases, and 11,250 signed inclusion-exclusion cases. They test identities only.

## Appendix. A possible strengthening of §7 for a separate review

**Status.** This is an additional proof strategy. It modifies the proofs of both GMPP estimates, so it must be checked separately before being presented as an established consequence. None of the audit findings above relies on it.

For fixed odd squarefree \(D\), fix arbitrary \(n\equiv a_0,\ k\equiv c_0\bmod D\) for which \(b_1=a_0+c_0\) and \(b_2=a_0+c_0^2\) are units. Write \(a=2c_0-1\bmod D\), \(\mathcal R=\{b\bmod D:b^2\equiv a^2\}\) and \(s_D=|\mathcal R|\). Select \(p,q\) in their two unit classes. On actual squares select the positive root \(x\equiv a\bmod D\). Use the model \(B_q/s_D\). A resulting asymptotic would have constant \(C_D\) for each admissible pair of classes. For the specific classes of §7 this would replace the factor \(2/3\) by 1.

**Main terms.** In the model computation at each \(\ell\mid D\), the mean number of roots modulo \(\ell\) equals the number of roots of \(a^2\). The lifting argument for units at higher powers is unchanged. The product gains \(s_D\), canceled by the normalization. In (7) the sum over \(s\mid d\) gains divisors \(t\mid D\), weighted by \(K_t(a^2)\), with truncation \(2^j t s\le R\) and denominator \(s_D\). Since \(\sum_{t\mid D}K_t(a^2)=s_D\), the comparison agrees for \(s\le R/(8D)\). For the full divisor tail in the factorable case, use the [quadratic large sieve in GMPP Lemma 3.3](https://arxiv.org/pdf/2610.41356v1#page=10) with the phases of the character sums absorbed into the modulus coefficient. Its cost per dyadic block is \(Y^{o(1)}\sqrt Y(H/\sqrt T+\sqrt H)\), sufficient even at \(T=Y^{0.73+o(1)}\).

**Factorable Type I.** Write \(x=Dy+a>0\) and \(S=\sqrt Y\), using \(\psi(z)=\mathbf1_{z>0}f(z^2)\). For squarefree \(d=2d_1d_2\) coprime to \(D\), Poisson summation in \(y\) gives weight
\[
 \frac{S}{Dd}\widehat\psi\!\left(\frac{t S}{D d}\right)
 e_d\!\left(t(\omega+a/D)\right),
 \qquad (D\omega+a)^2+h\equiv0\bmod d .
\]
The zero term is \(S I_f\rho_d(-h)/(Dd)\), with \(\rho_d(t)\) the number of roots of \(t\bmod d\). After this step use GMPP notation, so the first modulus already contains 2. In §5.2 restrict the prime indices used to couple roots to primes not dividing \(D\), since the second divisor is always coprime to \(D\). The extension counts at these primes are unchanged by the invertible affine substitution. Extending the first divisor in the nonnegative square is harmless even when a new first divisor shares factors with \(D\). For its outer Cauchy–Schwarz count, each residue \(\omega_1\bmod d_1\) permits \(O(1+H/d_1)\) choices of \(h\), and \(d_1\ll H\).

In the coupled sum set \(Q=d_1gbb'\) and \(s=b't-bt'\) as in §5.2. The zero frequency in \(h\) still imposes \(s\equiv0\bmod Q\). For \(\ell\ne0\) the complete sum including the fractional phase from the first Poisson step becomes
\[
 e_Q(as/D-\ell a^2)G(-\ell D^2,Q,s-2\ell Da).
\]
By [GMPP Lemma 5.4](https://arxiv.org/pdf/2610.41356v1#page=17), this equals
\[
 \sqrt{\frac{Q}{8D^2|\ell|}}\,
 e\!\left(-\frac{\operatorname{sgn}(\ell)}8+
               \frac{s^2}{4\ell D^2Q}\right)
 G(Q,4\ell D^2,2s-4\ell Da).
\]
The cross-term in the square cancels the extra initial phase exactly. Upon expanding the last Gauss sum the new twist \(e_D(-au)\) is independent of \(d_1,t,t'\), and disappears when taking absolute values in \(u\). The modulus and dual ranges have changed only by constants depending on \(D\). For the residual phase use \((Q,4\ell D^2)\le4D^2(Q,\ell)\) in the Gauss bound. In §5.4 use fixed \(D\)-dependent constants in the enlarged dual ranges. All the nonvanishing comparisons there allow this.

**Type II distinction between roots.** For \(b\in\mathcal R\), set \(\chi(x)=\mathbf1_{x\equiv a(D)}-\mathbf1_{x\equiv b(D)}\) on positive roots. It suffices to bound this signed actual square sequence alone. Indeed the desired single class equals \(s_D^{-1}\) times the total plus \(s_D^{-1}\) times the sum of these differences over \(b\). The total uses the original Type II comparison. The signed sequences can be treated by repeating GMPP §8 with only the actual-actual quadratic term. Its absolute value before Fourier transformation is bounded by the original positive \(\mathcal Q_{1,1}\). Thus the diagonal, large gcd, and large conductor bounds use the same estimates. The small coefficient is supported on units modulo \(D\), so \((n_0,D)=1\).

In the small-conductor Poisson formula use periods \(dn_0D\) in each root. The zero frequency vanishes exactly. Choose, by the Chinese remainder theorem, a multiplier congruent to \(+1\) or \(-1\) modulo each full prime power of \(dn_0D\) so as to exchange \(a,b\bmod D\), choosing \(+1\) elsewhere. This preserves every square and changes the sign of \(\chi\). For nonzero frequencies the transform cutoffs enlarge by the fixed factor \(D\), multiplying the bound on the dual quadratic form by \(D^2\), still within the power margin. For the first complete Gauss sum fix a root modulo \(n_0\) and a class modulo \(D\), then write \(x=v+n_0D y\), \(y\bmod d\). Its bound is \(O_D(\tau(n_0)(d,n_0)\sqrt{d(d,n_2)})\). For the second write \(x=v+D y\), \(y\bmod dn_0\), giving \(O_D(n_0\sqrt{d(d,n_1)})\). These follow by the same elementary Gauss bound as in Lemma 7.5. The product matches the required powers in §8.6.

In the special case \(a=0\), squarefreeness of \(D\) gives \(s_D=1\), so only the factorable Type I modification would be needed. The [finite checks](inputs_check.py) also test 22,898 root-class counts and 13,000 rational phase identities in this appendix. A full proof would need to write out the modified analytic estimates and verify the cutoffs and weights throughout.
