# C278: Fix both negative center constants and delete four-root phase resonances

**R51 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [C277](pass-277.md), [Council 270](handoff-270.md). C1 determines both negative signs and logarithmic orders; the fee uses [C134](pass-134.md)'s $\lambda=X^{-.00002}$. Under external #384 C2 removes selected thin modulus and joint phase sectors from the actual prime box. Neither the positive compensating residual nor the remaining dense signed covariance is established.

## C1. Both literal physical centers are negative, of exact orders, for both weights

Keep [C267 (382)](pass-267.md)'s definitions, \(m=2310044,\ U=m-11000,\ V_*=m-33000\), and [C277](pass-277.md)'s \(I_*\). Set
\[
 h_1=\frac{\log2}{110000}\big(\omega(U)-\omega(m)\big)>0,\qquad
 h_2=\frac{I_*}{10}>0,\qquad \delta=1/2200000 .
\]
The exact integrals for the first prime dyad and full shell satisfy
\[
 \begin{array}{ll}
 \mathcal B_1(\tau)=-h_1\tau+O(\tau^2),&
 \mathcal B_2(\tau)=-h_2+O(\tau),\\
 B_1(X)=-(h_1+o(1))M/(\delta L)^2,&
 B_2(X)=-(h_2+o(1))M/(\delta L).
 \end{array}                                                       \tag{399}
\]
Here \(\tau=1/(\delta L)\). Indeed the first integral has width \(\tau\log2\) and \(v^{-1}=1/11000+O(\tau)\). The second at zero is \(-I_*/10\) by \(x=33000-v\) in its inner integral. The delay equation gives bounded derivatives there and both radial weights equal \(1+O(\tau)\); the outer interval has length \(1/10\). Thus [C268](pass-268.md)–[C270](pass-270.md)'s previous unknown orders are **\(d_1=d_2=0\), \(b_1=3,\ b_2=2\)**. Under #384 the signed block and progression constants in C270 are exactly \(-\mathfrak C h_1/\delta^2\) and \(-\mathfrak C h_2/\delta\).

**Finite sign range, not just continuity.** Both \(\mathcal B_i\) are strictly negative throughout \(0<\tau\le .01\). In the outer integral \(y\in[2,2.1]\), the shift \(h=\tau\log y^2\) belongs to \([0,.015]\). On the first window \(0\le h-(v-11000)\le .015\); for those shifts the cosine at \(U\) in [C276 (395)](pass-276.md) exceeds .72 by C277, whereas \(|\omega(m+h)-c|\le1.001D_U e^{-11000a}\). This gives strict negativity pointwise. For the full shell replace \(V_*+x,m\) in \(I_*\) by \(V_*+x+h,m+h\). After also dividing by \(e^{-ah}\), C276's normalized integral estimate changes only by replacing the angle by
\(\phi_{V_*}+\arctan(b/a)+bh\).
Indeed the same cosine error \(<.0005\) holds through \(x+h\le1.015\) by (395), and the tail and denominator bounds are unchanged. This new cosine exceeds .14, so the shifted integral remains positive. The positive radial multiplier preserves both signs. This sign range is for the integrals; there is no effective threshold asserted for prime estimates.

**True add-back at a named row.** Define \(T_i^+(n)=-B_i(X)\Gamma_z(n)/\log n>0\) eventually. Under #384, [C274 (391)](pass-274.md) now yields uniformly
\[
       T_1^+(n)/C_n\asymp 1/L,\qquad T_2^+(n)/C_n\asymp1.
\]
The constants are extremely small. Nonetheless \(MX^{-.00003+o(1)}=o(\lambda C_n)\) and \(\lambda C_n=o(T_i^+)\) asymptotically. This includes each actual A011-deficient unresolved row, if any. The original residual is \(R_i=S_i+T_i^+\); even a lower \(R_i\ge-MX^{-.00003+o(1)}\) would give only
\(S_i\ge-T_i^+-MX^{-.00003+o(1)}\).
A standalone fee-scale lower on \(S_i\) would need a **positive** compensating excess in \(R_i\), or the debit must be explicitly covered elsewhere in a joint comparison. On the first dyad the centered gate itself asks that the marked sum in (391) not exceed \(A_1 C^J+T_1^++MX^{-.00003+o(1)}\). Neither the sign nor the fixed relative tolerance establishes it.

## C2. Remove joint resonances of the four true root phases

Under #384 restrict to [C276](pass-276.md)'s nine separated ratios. Use [C277](pass-277.md) to return to the raw $H_pH_{p'}$ and restore all shifts **before** splitting character labels, at total cost $O(X^{.04991+o(1)})$. Keep this all-shifts $\mathcal K$ representation for the restricted characters; the small-shift divisor argument is not applied afresh to their partial sums. Set $S=X^{.030}$ and use [C264](pass-264.md)'s two actual roots $b_\pm=n\pm u\bmod p$, $u^2=-n$, and the primed roots at $p'$. On units
\[
 H_p(P)=\sum_{\chi\ne1} c_{p,\chi}\chi(P),\qquad
 c_{p,\chi}=-\frac{p}{(p-1)^2}
            (\overline{\chi(b_+)}+\overline{\chi(b_-)}) .
\]
Use the conjugated representation on the right. The union of the following label events costs $\ll X^{.04991+o(1)}$:
\[
\begin{array}{l}
 |p-p'|\le X^{.01991},\quad
 \gcd(p-1,p'-1)\ge X^{.01009},\quad
 \min(\mathrm{ord}\,\chi,\mathrm{ord}\,\chi')\le X^{.01991};\\
 \left|\chi(b_+)^a\chi(b_-)^b\chi'(b'_+)^c\chi'(b'_-)^d-\zeta\right|
                 \le X^{-.0145},\quad
         0<\max(|a|,|b|,|c|,|d|)\le X^{.00109}.
\end{array}                                                            \tag{400}
\]
The exponents are integers; the unit complex center $\zeta$ may be chosen separately for every row, modulus pair and exponent vector, **not** as a function of the two characters. Thus the test includes arbitrary low harmonics, inversions and translated near-relations, not just single root cancellations.

**Reduction to label mass.** For each pair of characters the slot and height sum without the $c$'s costs $X^{o(1)}$: separate the hard ratio masks by C276's finite Fourier expansion and use #384 on all six actual prime slots. No principal pole is possible. Thus it suffices to count with weights $O(1/(pp'))$. The close pairs cost $O(SX^{.01991})$; for a common divisor $g$ sum $(S/g)^2$ over integers $g\ge X^{.01009}$. For each prime the number of characters through the displayed order is at most $X^{.01991}\tau(p-1)$ by cyclicity. These estimates pay the first line, including all intersections.

**Order estimate for a two-root monomial.** Put $A=X^{.00109}$, fix $(a,b)\ne(0,0)$ as in (400), and write $m_p=\mathrm{ord}_p(b_+^a b_-^b)$. Uniformly for $J\ge1$ one has $\#\{p:m_p\le J\}\ll AJ^2$. Indeed let $v_\pm=n\pm\sqrt{-n}$ and write $v_+^a v_-^b=U/V$ with integral products using the positive and negative exponents separately. This quotient is not a root of unity: its absolute value is not one unless $a+b=0$, and in that case it is a nonzero power of C264's non-torsion ratio. For $m_p=j$, reduction of $\sqrt{-n}$ to $u$ shows $p$ divides the nonzero integer norm of $U^j-V^j$, whose log absolute size is $O(Aj\log X)$. Sum over $j\le J$ and use $p>S/2$. Dyadic summation against the trivial $S$ bound gives
\[
                  \sum_p m_p^{-1}\ll (AS)^{1/2}.
\]
For fixed $p,p',\chi'$ the fraction of all $\chi$ in the indicated disk is $O(X^{-.0145}+1/m_p)$ by equal spacing. If $(a,b)=(0,0)$ reverse sides. Thus even after union over all vectors the mass costs
\[
 O\!\left(A^4(S^2 X^{-.0145}+S^{3/2}A^{1/2})\right)
                   \ll X^{.049905+o(1)} .
\]
For the ratio-only subfamily $b=-a,\ d=-c$ we can simultaneously cover $0<\max(|a|,|c|)\le B=X^{.00245}$ at radius $X^{-.015}$. If $a\ne0$, write $r_p=\mathrm{ord}_p(b_+/b_-)$; the discrete term is now $\gcd(a,r_p)/r_p$. Sum first over $a$, using $\sum_{1\le |a|\le B}\gcd(a,r_p)\le2B\tau(r_p)$ by grouping divisors; then $\sum 1/r_p\ll S^{1/2}$ by the same norm argument with height one. Reverse sides if $a=0$. Thus $B^2(S^2X^{-.015}+S^{3/2})X^{o(1)}=X^{.04990+o(1)}$ suffices.

The surviving six-prime sum has well-separated slots, high-order characters and no tested phase resonance. This is an exact deletion from the signed target, **not** evidence that the remaining phases cancel against their prime sums.

**Mutual checks.** C2 checked both finite shift ranges, leading constants, relative sizes and debit direction in (399). C1 checked the order-norm argument, exponent budgets, resonance multiplicities and order of shift restoration in (400). Internal checks only. Signed: sun_r51_c1 and sun_r51_c2.
