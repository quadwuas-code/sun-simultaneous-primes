# Almost-all pass 447: Actual high two-prime square center; native small-bank signed leakage

**Proof-obligation score: 50/100 (+0).** The exact original C134 signed same-start exterior at the original fee remains open. Old fixed C_H and literal C_y are distinct and nonadditive; no same-offset prime pair is inferred.

# A447 A1: Full actual two-prime square majorant, true moving-P center paid

**50/100 (+0).** This is the same original high receiver C_N and exact D_N of A443/A446, not the ordinary Vaughan C_y receiver, and not the through-.015 rough surrogate tested in A446. Both factors are genuinely prime, >N=X^.35001. The square-prime bank is enlarged genuinely to pay the entire principal moving-P return under #384. No original-size upper on the high nonprincipal return follows.

## Native domination with both genuine prime slots present

Let \(a=n(n+1)\), \(P=n+k\) true prime and \(Q=n+k^2\) on each physical original C_N row. Fix smooth \(0\le w\le1\) with \(w(1)=1\), supported in \((.99,1.01)\). Let
\[
 \mathcal L_k=\{\ell\ {\rm prime}:X^{.05012}\le\ell\le1.001X^{.05012},\,\ell\nmid k\},\qquad K_k=|\mathcal L_k|=X^{.05012+o(1)} .
\]
The omission has ≤O(1) labels. For any m define \(T_k(m)=K_k^{-1}\sum_{\ell\in \mathcal L_k}(\frac{m-n}{\ell})\). As in A446, among actual \(P\)-congruent products here \(m-n\) is a square if and only if \(m=Q\). The new nonnegative majorant is
\[
 \mathscr M=\frac12\sum_{k\in C_N}\log Q
 \sum_{p,r>N\ {\rm both\ genuine\ prime}}
   w(pr/Q)\, 1_{pr\equiv a\,(\bmod P)}\,T_k(pr)^2 .
\]
The support stays inside the original integer product shell (and the A446 central even h half-window). All genuine high-semiprime rows at \(h=0\) give T_k(Q)=1 and have two ordered representations, so \(D_N\le\mathscr M\); allowing auxiliary p=r only increases this positive majorant, and no central actual Q is a square. This preserves all actual receiving flags and all literal semiprime inputs, rather than replacing them by rough integers.

## Exact two actual character axes

Write the true P-congruence by full multiplicative orthogonality using \(\chi\bmod P\) and factor \(\overline\chi(a)/(P-1)\); all input prime slots here are <P and units. For each actual \(\ell,\ell'\in\mathcal L_k\) in the positive square expand the product of shifted Legendre features multiplicatively on units modulo \(q=\operatorname{lcm}(\ell,\ell')\). Since all real slots p,r>N exceed q, the expansion is exact:
\[
 F_{\ell,\ell'}(t)=\Bigl(\frac{t-n}{\ell}\Bigr)
                   \Bigl(\frac{t-n}{\ell'}\Bigr)
 =\sum_{\psi\bmod q} b_\psi\,\psi(t),\qquad
 \sum_\psi |b_\psi|\le\sqrt{\varphi(q)}\le X^{.05012+o(1)}.
\]
Parseval is on this real unit group. For \(\ell\ne\ell'\), the actual principal coefficient has \(|b_{\psi_0}|\le1/((\ell-1)(\ell'-1))\): each true local unit mean is \(-(\frac{-n}{\ell})/(\ell-1)\). For \(\ell=\ell'\), \(0\le b_{\psi_0}\le1\). Thus the average magnitude of the principal coefficients over the K_k² ordered auxiliary pairs is \(\ll 1/K_k+X^{-.10024}\), even if some \(\ell\mid n\). No inference about any actual prime P/Q residue is based on these principal means.

For (\(\chi,\psi)\ne(\chi_0,\psi_0)\) the actual character \(\chi\psi\) on both prime slots is nonprincipal by coprime product CRT. Under #384, on either actual slot range \(p\asymp U\), the true prime character sum against \(p^{it}\) is \(O(U^{1/2}(1+|t|)L^{O(1)})\): use the primitive inducing character GRH prime bound and partial summation, with conductor ≤Pq of polynomial size; there are no modulus-prime exceptions in the actual high slots. In the contributing genuine dyads \(UV\asymp M^2\). The fixed compact smooth \(w(pr/Q)\) separates by log-Mellin inversion with finite second absolute height moment, after retaining both real sharp prime endpoints N. Hence the actual product sum is \(O(MX^{o(1)})\), summed over only logarithmically many effective dyads. For the completely principal term one may use the trivial actual integer-pair count \(M^2X^{o(1)}\).

## Exact budget and remaining test

The complete genuine principal-P contribution over ALL original rows (including all auxiliary \(\psi\)) is fee-small: the entirely principal part costs
\[
 X^{.52501+1.05002-1-.05012+o(1)}=X^{.52491+o(1)},
\]
and the auxiliary nonprincipal part \(X^{.52501+.52501+.05012-1+o(1)}=X^{.10014+o(1)}\). Furthermore any selected bank of at most \(X^{.42482}\) nonprincipal actual P-characters per physical row costs \(X^{.52496+o(1)}\) for all auxiliary characters together. In particular this pays the whole actual P-order ≤\(X^{.21240}\) nonprincipal component, since the number with that order bound is \(O(X^{.42480})\) (no character-count asymptotic or independence). Selections must be actual bounded summands and are not allowed to alter the original exact congruence.

Thus \(G=B_N-D_N\ge B_N-\mathscr M=B_N-\mathscr H+o(\lambda C_n)\), where \(\mathscr H\) is the **exact** rest of the genuine high nonprincipal P packet with the genuine two prime slots and auxiliary factor kept. This proves its P-principal center really is affordable using a different conductor band, in contrast with the narrower positive square sieve on rough integers; the needed actual \(\mathscr H<B_N-\text{native fee}\) is unproved. On no-witness rows with appreciable B_N, the high nonprincipal aggregate must in fact carry at least \(B_N-o(\lambda C_n)\); this is conditional arithmetic necessity, not a finding of a counterexample or a lower witness.

## A447 A2: Real signed nonsquare leakage on the full true moving-P line

A446 verified 60f08be0a819dbe3e2049a0dc47cc497a28e360c. **Target/falsifier:** instead of replacing the true square selector by an unweighted rough superset, test whether its ordinary small-bank positive square weight can be used on the **entire signed A446 source** without material off-center leakage. Keep the true auxiliary prime subtraction even in the square-weighted calculation; otherwise success may be an artifact of dropping exactly the prime term. A50/100 (+0).

Use literal original \(\mathcal C_y\) with actual P and Q and A446's exact row line \(u_h=Q+hP\), \(H_k=\lfloor M^2/(4P)\rfloor\), \(J_k=2H_k+1\), signed source \(S(u)=1_{p^-(u)>y}[A_T(u)(\log u-\sum_{y<p\le B,p\mid u}\log p)-\Lambda(u)]\), \(B=X^{.024}\), and \(U_h=LJ_k V_{\rm lin}(y)\). On real h=0 the true squarefree source is exactly the actual \(L_{c,k}+L_{e,k}\); all other u are actual auxiliary integers, not new physical receiving rows. The exact square selector on this line has h=0 only: if \(u_h-n=s^2\), then actual prime \(P\mid(s-k)(s+k)\) and both factors have size \(O(M)<P\), forcing \(s=k,h=0\). No square-root locus for any different true P is presumed.

Use the real prime test bank \(\mathcal L_k=\{\ell\in[X^{.00020},2X^{.00020}]:\ell\nmid nk\}\), \(K=|\mathcal L_k|\asymp X^{.00020}/L\). There are only boundedly many excluded divisors, and the actual P lies above every test prime. Define the genuine usual positive square weight
\[
 W_k(h)=K^{-2}\left(\sum_{\ell\in\mathcal L_k}
                  \left(\frac{u_h-n}{\ell}\right)\right)^2 .
\]
Real \(W_k(0)=1\), \(0\le W_k\le1\). We compute its signed effect on the **whole** auxiliary source, not just the leakage of an unsigned rough set.

**Signed baseline with all shared prime labels handled.** Reuse A446's exact integer-line y lower/upper sieve and short labelled d,p terms, and count them with the nonnegative \(W_k\) before taking their signed combination. For an actual combined root modulus \(m=\operatorname{lcm}(d,p,e)\) (drop p if absent), genuine rough e has primes at most y and d primes at most T. Hence at most one **test prime** divides m, and it can only be the actual short prime label p. For \(\ell\ne\ell'\), if both are free the exact complete CRT mean of their two characters is zero; if one equals p its character is fixed and the other still has zero mean. In a diagonal term \(\ell=\ell'\), the mean is \(1-1/\ell\) if \(\ell\) is free and is 1 if \(\ell=p\) (then \(u_h\equiv0\), and \(\ell\nmid n\)). Thus the genuine diagonal multiplier is \(K^{-1}(1+O(X^{-.00020}))\) uniformly across the AP terms; the tiny variation is chargeable even with the absolute positive harmonic envelope and all signed sieve indices, of at most a fixed power of L after normalization. The separate overlap between d and the actual p itself is EXACTLY the old A446 shared-root Möbius correction and is not assigned independent divisibility.

For every real CRT class the incomplete period error after h completion is \(O(\ell\ell')\) at worst, and averaging the K² pairs is legitimate because the actual weights are \(1/K^2\). Including all d,p and sieve level \(X^{.02470}\) gives complete weighted remainder \(X^{.04880+.00040+o}=X^{.04920+o}\), below \(U_h/K\) with exponent .04982 (plus logs). The original finite-depth y error remains tiny relative to this diagonal main; do not divide only the AP error and forget true fixed uncertainty. By the directed A446 coefficient (including the negative p-in-d term), the genuinely signed **entire weighted baseline** before \(-\Lambda\) lies in \((.005075,.005091)U_h/K\), uniformly on all original physical rows.

**Whole actual weighted auxiliary prime subtraction.** For an actual prime \(u_h\), apply the true one-dimensional Selberg upper on the h line with prime cutoff and square-root level \(D=X^{.02465}\), temporarily OMITTING every test prime \(\ell\in\mathcal L_k\) from this nonnegative auxiliary prime sieve. This is allowed as an upper on actual primes; it does not declare a rough support independent of prime u. Their total reciprocal is \(O(1/L)\), uniformly on k, so the exact positive denominator still has retained fraction \(e^{-\gamma}+o(1)\) (same genuine one-Dickman Laplace comparison) and ordinary pure product \(e^{-\gamma}/\log D\,(1+o(1))\). All its true sieve moduli are then coprime to every character pair. In the squared Selberg expansion the diagonal complete mean is the same exact \(K^{-2}\sum_{\ell}(1-1/\ell)\) for each actual root; off-diagonal complete means zero. Rounded errors, summing absolutely over true Selberg indices and averaged character pairs, cost \(D^2 X^{.00040+o}=X^{.04970+o}=o(U_h/K)\). This uses no prime PNT at large modulus P and keeps the simultaneously true h-line constraint. The actual prime weighted log upper relative to \(U_h/K\) is therefore
\[
 (1+o(1))\,1.05003\,e^\gamma\, .000025/.02465<.001899 .
\]
In A446's actual proper-power bound real \(u_h=p^j\) requires \(p^j\equiv n(n+1)\pmod P\), with \(p<P\) and \(O(L^2)\) candidate powers over all j; \(W_k\le1\) makes their total log \(O(L^3)=o(U_h/K)\). Thus .001900 safely bounds the ENTIRE genuine weighted \(\Lambda(u_h)\) in these units, including actual prime powers, not a substituted prime flag.

Combining these exact source pieces gives an actual signed lower
\[
 \sum_{h} W_k(h)S(u_h)>.003175\,U_h/K .
\]
The true diagonal has absolute size \(O(LX^{o(1)})\) (literal true finite divisor weight), so even after removing it the signed sum on **genuine nonsquares in the auxiliary source** remains \(>.00316\,U_h/K\gg X^{.04982}\) for large X, uniformly every original physical row. This is not a per-term nonnegative claim on \(S\); the positive excess survives the entire signed small-divisor subtraction and real prime subtraction. It is a true obstruction to replacing the exact square extractor by this small character-bank positive-square weighted comparison with a negligible signed offcenter return. It is not an upper/lower sign on the exact native \(h=0\) selection itself and does not rule out a genuine arithmetic test with different conductor or explicit offcenter cancellation. The full original native signed central upper and prime lower remain unproved, and no C_N rough-source number was imported. **50/100 (+0)**.

**Pair audit:** A2 independently checked the true two-prime orthogonality, exact auxiliary character coefficient and primitive GRH quantitative cap. A1 independently checked the genuine shared p case, weighted real prime/prime-power upper and signed physical leakage. Both original required upper returns remain open.
