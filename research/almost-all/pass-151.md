# A151: Crowded Gaussian frequencies and a uniform short-strip zero count

## A1. Charge the crowded additive frequencies to their actual Fourier mass

Use [A150 (1)](pass-150.md)'s $S\le T$, $Z_D$ and [A149](pass-149.md)'s original square test. Put
$$
 Z'_D=Y^{-.001}\min\{S^2,\sqrt{ST}\}.
$$
On **any subset** of the added denominators $Z_D<q\le Z'_D$ consisting of primes, with the same radius $Y^{-.988}$ and all reduced numerators, the union $\mathfrak P_D$ satisfies
$$
 \boxed{\displaystyle
    \sup_D\mathcal T_D(f_{\mathfrak P_D})\ll Y^{-.0002},
    \qquad \sum_D\mathcal T_D(f_{\mathfrak P_D})^4=o(\log Y).}             \tag{1}
$$
This holds for every input of A149, in particular the actual centered test. The new ceiling runs from order $Y^{.214}$ to $Y^{.2365}$. This is **not yet** a bound on all denominators through $Y^{.24}$.

### A synthesis inequality on a pair of squares

The next lemma permits composite $q$ too. Work on one clipped dyad $q\asymp Q$, $2\le Q\le T$, with fixed $g_q$ supported in primitive additive frequencies, as in [A143](pass-143.md). On the short square take $\sum_a|x_a|^2\le1$ and set
$$
 H_q(b)=S^{-1}\sum_{a:\,(N(a),q)=1} x_a g_q(P(ab)),\qquad
 P(k+ir)=k+r^2 .
$$
Leave the long vertex $b$ **unrestricted modulo $q$**. Suppose for every $q$ in this set, on its complete $b$-plane with probability measure,
$$
 \|H_q\|_2\le B\|g_q\|_2 .
$$
Then on any translated long square of side $T$,
$$
 T^{-2}\sum_b\left|\sum_q H_q(b)\right|^2
 \ll_\eta Q^\eta
 \left[(1+Q^3/T^2)B^2+\frac{Q^{3/2}}T B\right]\sum_q\|g_q\|_2^2 .
                                                                    \tag{1a}
$$
In particular a uniform price $B$ on a **single** complete plane now need only beat $1+Q^{3/2}/T$, up to small powers, rather than $1+Q/\sqrt T$.

Expand $H_q$ additively at $h/q$ on the two-torus, coefficients $c_q(h)$. For one unit $a$ the frequencies are $h=M_a(k,l)$, where $M_a$ is the transpose of multiplication by $a$ and $k$ is a unit modulo $q$. Their coefficients before weighting have modulus at most
$$
 |\widehat g_q(k)|\sqrt{2/q}
$$
with probability-normalized coefficients. Indeed the $r$-transform of $e(kr^2/q)$ has this bound by squaring and differencing: the surviving differences satisfy $2kd=0\bmod q$. Thus $h$ has reduced common denominator $q$. Let
$$
 \Lambda_h=\{v\in\mathbb Z^2:v=\lambda h\bmod q\text{ for some }\lambda\},
 \qquad \ell_h=\min_{0\ne v\in\Lambda_h}|v|.
$$
This lattice has determinant $q$ and $\ell_h\ll\sqrt q$ by pigeonholing multiples of $h$ on the torus. For $R\ge1$,
$$
 \sum_{\ell_h\le R}|c_q(h)|^2
 \ll_\eta Q^\eta\min(B^2,R^2/Q)\|g_q\|_2^2 .                           \tag{1b}
$$
The $B$ bound is Parseval. For the other bound fix $a,k$ and $0<|v|\le R$. The first coordinate of $M_a^{-1}v=\lambda(k,l)\bmod q$ determines $\lambda$. There are at most $d=(\lambda,q)$ choices for $l$, and $d$ divides both components of $v$. Summing over $d\mid q$, $d\le R$ costs $\ll\sum_d d(R/d)^2\ll_\eta Q^\eta R^2$ choices. Apply the coefficient estimate, sum over $k$ and use the triangle inequality in the restricted square norm since $\sum|x_a|/S\ll1$.

A neighborhood of $h/q$ of radius $O(1/T)$ contains at most
$$
 O\!\left(1+Q^3/T^2+Q^2/(T\ell_h)\right)
$$
of the frequencies. Indeed each neighbor $h'/q'$ gives $v=q'h-qh'$ of length $O(Q^2/T)$ in $\Lambda_h$ after lifting. Each $v$ fixes $q'$ modulo $q$ and then $h'$ modulo $q'$, costing $O(1)$ choices. Count lattice points along translates of the shortest vector: spacing along a line is $\ell_h$, between lines $q/\ell_h$. This proves the bound since $\ell_h^2\ll q$.

Use [A146](pass-146.md)'s squared-sinc majorant on the long square and $2|uv|\le|u|^2+|v|^2$ on neighboring coefficients. Charge **each** coefficient its own neighbor count. The first two terms use Parseval. For the third sum (1b) over dyadic $\ell_h\asymp R$ after dividing by $R$; the bound $\min(B^2/R,R/Q)\le B/\sqrt Q$ proves (1a).

### One complete prime plane and the original box

For $q$ prime the choice $B\ll Q^{-1/2}(1+Q/S)$ works. On units in $b$, expand on the Gaussian multiplicative group as in A143. Its largest coefficient is $\ll q^{-1/2}\|g_q\|_2$, including the principal term. By character orthogonality
$$
 \sum_\chi\left|S^{-1}\sum_{a:\,(N(a),q)=1}x_a\chi(a)\right|^2
     \ll (1+q/S)^2
$$
since each residue occurs $O((1+S/q)^2)$ times. On nonunits each unit $a$ permutes that set. At fixed $P=u$ at most four $r$ give a nonunit by [A148](pass-148.md)'s monic quartic. Thus its square-norm cost is $\le2q^{-1/2}\|g_q\|_2$ per term before the normalized triangle inequality. This proves the choice without placing a modulus-dependent restriction on the physical long vertex.

In our range $B\ll Y^{-.0005}$, and
$$
 Q^{3/2}B/T\ll Q/T+Q^2/(ST)\ll Y^{-.001}.
$$
So (1a) gives normalized frozen operator norm $\ll_\eta Y^{-.0005+\eta}$ times the direct-sum input norm. To pass to the varying inputs use [A149](pass-149.md)'s argument with $F$ changed only by the short-vertex unit restriction. Indeed the omitted part on true vertices is, up to sign,
$$
 \sum_{\substack{1<d\mid N(a)\\ P^-(d)\ge Y^{.0005}}}\mu(d)F_d(ab)
$$
in A148 notation. Cauchy on these boundedly many terms, then $d\mid N(ab)$, gives exactly its normalized Hilbert-Schmidt cost $\ll_\eta Y^{-.00025+\eta}$; no claim that $d\mid N(a)$ is determined by $ab$ is required. The sharp boundary costs the same. Keep the same tile minima and Taylor expansion, then sum the squared block operator bounds and interpolate against A148's Hilbert-Schmidt estimate. This gives (1) after logarithms and dyad sums.

## A2. Recover the short-ordinate multiplier uniformly in the conductor

In [A148 (3)](pass-148.md) the global count has multiplier $30/13$ but the short-ordinate count used $5/2$. We recover $30/13$ on both at the needed scales. This is a conductor-uniform adaptation of [Ye v2, Lemmas 2.1-2.2](https://arxiv.org/pdf/2610.15989v2#page=9), **not** an invocation of that paper's fixed-representation result with a growing conductor.

Write $L=\log X$, $X^{.1}\le T\le X$, $T^{2/3}\le U\le T$. For any primitive $\chi$ of conductor $e\le D=\exp(L^{.2})$, including zeta, any interval $J\subset[-T,T]$ of length at most $U$, fixed $.51\le\sigma<1$ and any fixed $\delta>0$, we have
$$
 \boxed{\displaystyle
  \#\{\rho:\ L(\rho,\chi)=0,\ \Re\rho\ge\sigma,\ \Im\rho\in J\}
       \ll_{\sigma,\delta} U^{30(1-\sigma)/13} X^\delta .}               \tag{2}
$$
This counts multiplicity. The loss must be kept: (2) alone is not log-free near one.

### A fourth moment at the real height

Uniformly for intervals $J'$ in $[-2T,2T]$ of length $O(U)$,
$$
 \int_{J'} |L(1/2+ir,\chi)|^4 dr\ll_\eta UX^\eta
 \qquad(\eta>0).
$$
Indeed subtract the two endpoint estimates of [Topacogullari, Theorem 1.1, (1.8)](https://link.springer.com/article/10.1007/s00209-020-02610-9), splitting at small ordinates and using $\bar\chi$ for negative ones. With $\theta=7/64$ the error is $O_\eta(e^2 T^{2/3+\eta/2})$, admissible since $e=X^{o(1)}$. The quartic main polynomial has coefficients $O(e^{O(1)})$: apply the same theorem at the five fixed heights $2,3,4,5,6$, where the integral is polynomially bounded in $e$ by partial summation using the character period. The linear map taking a quartic $P$ to the five integrals of $P(\log t)$ from 1 to these heights is invertible, by Rolle's theorem on the five successive intervals (apply to real and imaginary parts). For zeta one can use (1.3) of the same source. Thus the polynomial contributes $O(UL^4 e^{O(1)})$. No short-window fourth-moment hypothesis is left unpaid.

### Detector at square root of the cluster width

As in [A017](pass-017.md), put the mollifier length at $M=X^\kappa$ and now the exponential smoothing length at $Z=\sqrt U$, with $\kappa>0$ sufficiently small. Remove $|\Im\rho|\le L^2$, costing $O(L^3)$; the unit-height zero count is $O(L)$ uniformly. For clarity, the detector multiplies $L(s,\chi)$ by $\sum_{m\le M}\mu(m)\chi(m)m^{-s}$ and inserts $e^{-n/Z}$ on the product coefficients at $s=\rho$. Shift the Mellin line to $\Re u=1/2-\Re\rho$. The residue at zero vanishes; the zeta pole is negligible at these ordinates. Gamma decay truncates the shifted integral to $|\Im u|\le L^2$, and the series to $n\le ZL^2$, with negligible error. The term at 1 has modulus $1+o(1)$ and all terms $1<n\le M$ vanish.

For a shifted integral of modulus $\gg1$, we need
$$
 Z^{\sigma-1/2}\ll\sqrt M\int_{|v|\le L^2}
       |L(1/2+i(\Im\rho+v),\chi)|\,dv .
$$
Raise to the fourth power, use Holder and sum, paying only powers of $L$ for overlaps by the unit-height count. The preceding fourth moment gives at most
$$
 L^{O(1)}M^2 UX^\eta Z^{-2(2\sigma-1)}
   =L^{O(1)}X^{2\kappa+\eta}U^{2(1-\sigma)}
$$
such zeros. Crucially the moment is evaluated **before** translating any ordinate.

For the remaining zeros a dyadic series block $n\asymp P$ in $M<n\le ZL^2$ has modulus $\gg1/L$. Exactly as in [A018 (I)](pass-018.md), Fourier removal of $(n/P)^{-\Re\rho}$ perturbs ordinates by at most $X^\kappa$, costing $O(X^\kappa L)$ in restoring unit spacing. Translate and reflect these perturbed ordinates into $[0,O(U)]$ by a common twist/sign choice per block. This gives one polynomial of coefficient size $X^{o(1)}$ attaining $\gg P^\sigma/L$ there. Here only **polynomial** coefficients are translated.

Raise to a bounded integer power $h$ so that
$$
 U^{10/13}\le P^h\le U^{15/13}L^4.
$$
For $P\le U^{5/13}$ take the least power reaching the lower endpoint, otherwise take $h=2$; $h=O_\kappa(1)$. Split its support into $O_\kappa(1)$ dyads and normalize by the fixed-order divisor bound. One resulting block of length $B\asymp_\kappa P^h$ must reach $B^\sigma X^{-o(1)}$. Work separately with each such block.

Put $w=\log_U B$ and $a=1-\sigma$. Up to the above losses, [Guth-Maynard v2, (1.1) and Theorem 1.1](https://arxiv.org/pdf/2405.20552v2#page=1) give the common term $U^{2aw}$ and a choice between
$$
 U^{1+(1-2\sigma)w}\quad\text{or}\quad
 U^{(18/5-4\sigma)w}+U^{1+(12/5-4\sigma)w}.
$$
All can be paid at $U^{30a/13+o(1)}$ with the following choices on $10/13\le w\le15/13$ (endpoint errors $o(1)$).

* For $\sigma\le.7$ use the first choice: its largest exponent is $(23-20\sigma)/13\le30a/13$.
* For $\sigma\ge.7$ the last exponent is at most $(37-40\sigma)/13\le30a/13$. For $.7\le\sigma\le.75$ use the second choice through $w=11/13$ and the first above it. For $.75\le\sigma\le.8$ do the same at $12/13$. In each range the middle exponent increases and the first-choice exponent decreases in $w$; at the split, both fit by linearity in $\sigma$ and checking the two endpoints.
* For $\sigma\ge.8$ the middle term is dominated by the common term.

Taking $\kappa,\eta$ sufficiently small, then $X$ large, proves (2). In particular with $T=X^{.496+\kappa}$ and $U=X^{.370-\epsilon}$, $0<\epsilon<.01$, the moment fits and the limiting multiplier in [A017 (4)](pass-017.md) is
$$
  (30/13)(.496+.370-\epsilon)=1299/650-(30/13)\epsilon<2 .
$$
This is the missing density input, not yet the simultaneous pair-count assertion. The $7/8$ strip in [handoff 150](handoff-150.md) does not on its own control the bins at $\sigma=.7$.

**Mutual checks.** A2 checked the primitive additive support, short-vector count, neighbor lattice, Gauss and nonunit bounds and physical tile/box errors. A1 checked the uniform fourth moment and polynomial interpolation, contour alternatives, powered dyads and large-value splits including the $.75$ boundary. Signed: sun_r29_a1 and sun_r29_a2.

**Milestone 50/100 (+0).** A1 pays an added prime-denominator subband, not the full spectrum. A2 obtains a short-ordinate zero-density input, not yet the simultaneous pair count. Neither is an all-start theorem.
