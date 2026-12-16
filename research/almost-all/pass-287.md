# A287: A short kernel exception count and a conditional native prime-pair projection

**R52 Persistent. 50/100 (+0) on genuine same-offset primes at every start.** [A286](pass-286.md), [Council 280](handoff-280.md). Both arguments are classical, on their separate populations. The native projection conditions on observed labels, not a conjecture. No designated unresolved start is certified.

## A1. Counting genuine kernel exceptions to the short signed cancellation

Keep [A286](pass-286.md)'s short population, $D_n,y,z,t$, and $\ell=\log L$. For
$$
 \log Y=\ell^\nu/(\log\ell)^a,\qquad \nu>4,\quad a\in\mathbb R
$$
fixed in this sense, define the exceptional squarefree kernels $m\le2X$ by
$$
 \sum_{Y<q\le z,\ q\ {\rm prime}}\chi_m(q)/q >1.
$$
Here $\chi_m$ is the primitive character of the negative kernel, $n=mr^2$. With $A=L\ell/\log Y$ the number of exceptional kernels is at most $\exp((1+o(1))A)$. They contain at most $\sqrt X\exp((1/2+o(1))A)$ starts. On the others, Mertens alone across $(y,Y]$ gives
$$
 e^{D_n}\le (e+o(1))\frac{\log Y}{\log y}.                              \tag{287.1}
$$
In particular $\nu=11/2,\ a=1$ makes [A286](pass-286.md)'s $F$ at most $O(I G(z)/\log\ell)+o(M_n)=o(M_n)$. Thus [A282](pass-282.md)'s **entire** small-least-prime signed part of $B_n$ is negligible on the guarded rows outside that list, without assuming an unproved estimate on its members.

**Growing-moment proof.** Adapt [B038 §B1](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/52e5cb53d7a3f0df33273f1119b2cbcb6175694e/research/pointwise-sieve/pass-038.md)'s dual idea, not its fixed-band conclusion. Write $s$ for the number of exceptional kernels. Raise the prime sum to the integer power
$j=\lceil(1+\ell^{-1/2})L/\log Y\rceil$.
The resulting coefficients $c_d$ of $\chi_m(d)$ on $Y^j<d\le z^j$ satisfy $0\le c_d\le j!/d$ and $\sum c_d\le(\ell+O(1))^j$. Hence
$$
 s^2\le B\sum_{Y^j<d\le z^j}\frac1d
            \left|\sum_{m\ {\rm exceptional}}\chi_m(d)\right|^2,\quad
 B=\sum_d d c_d^2\le j!(\ell+O(1))^j\le\exp((1+o(1))A).
$$

For distinct kernels the product has nonprincipal primitive inducer of conductor $f$ dividing the common period $b\le64X^2$. Its interval sum is $O(\tau(b)\sqrt f\log(2f))$: for the primitive character the Fourier coefficients before normalization have modulus $\sqrt f$ on units by changes of variable and Parseval, and vanish off units by primitivity (multiply by a unit trivial modulo the reduced frequency denominator but nontrivial under the character). Summing the geometric progression bounds gives the logarithm. Restore missing unit conditions by inclusion-exclusion over primes of $b$ not dividing $f$. Also $\tau(b)\le\exp(O(L/\ell))$ by splitting primes at $\sqrt L$ and counting the larger factors with multiplicity. Thus partial summation bounds the off-diagonal after multiplication by $B$ by
$$
 \ll s^2 B X \exp(O(L/\ell))Y^{-j}=o(s^2).
$$
The diagonal gives $O(Bs\,j L)$, proving the asserted kernel bound since $\log(jL)=o(A)$. Finally $\sum_m\sqrt{2X/m}\ll\sqrt{Xs}$ over these kernels. This controls the size of a list, not whether a named deficiency is in it. The unmarked remainder, actual exceptional names, large-$J_n$ branch and old full projection comparison remain open.

## A2. Actual prime-pair projection: the joint low products cancel at row fee precision

Use [A286](pass-286.md)'s left side of (286.A2), denoted $\mathcal D_n'$; this is an alternative split of that same term. On a fixed $n,h,p$ root progression let $I(k)=1_{P_0,P_1\ {\rm both\ prime}}$, $b(k)=V_p(k)/(\log x\log y)$, zero off the original support. Put
$$
 \beta=\frac{\sum_k b(k)}{\sum_k I(k)}
$$
on that progression, zero for zero denominator. Thus $\beta$ is the **actual** signed cofactor/candidate mean on genuine prime-pair sites, including the zeros there; it is bounded by A284. The centered part $b-\beta I$ is retained with both genuine prime labels.

Define the true high-product term
$$
 T_{p,s}(k)=
 \sum_{\substack{d\mid P_0,\ e\mid P_1\\ psde>X^{.5249}}}
 \frac{\mu(d)\mu(e)\log(P_0/d)\log(P_1/e)}{\log P_0\log P_1}.
$$
Uniformly on each original selected row,
$$
 \mathcal D_n'=
 \sum_{h,p,k,s} w_h\mu(s)R_s(k)\log x\log y
      \left[b(k)-\beta I(k)+\beta T_{p,s}(k)\right]
 + O(H X^{.5249+o(1)}).                                             \tag{287.A2}
$$
Here $s$ is A286's squarefree opposite mark with its exact actual legal centering; $p$ still runs over A286's first least-prime list and the $k$ sum retains its root progression. In particular the price includes every $de\le X^{.1509}$ in the projected prime product and also longer products when $ps$ is smaller.

**Proof.** In $\beta I$ only, replace the two flags by $\Lambda(P_i)/\log P_i$. Each shift has $O((M/\sqrt X+1)L)$ positions with a higher power by counting integer bases separately for each exponent. At each position the number of possible $p$ is bounded by size. The sum $\sum_s|R_s(k)|\le\tau(y)+O(1)$ by A286's absolute Euler product, even off the graph. Thus this replacement is negligible here.

Expand both logarithmic derivatives by the exact Möbius divisor identity. For the low products $psde\le X^{.5249}$, the two extra divisibilities give one or zero classes modulo $[p,d,e]$ after fixing the root. If $(s,pde)>1$, $R_s$ vanishes there: a common prime divides $F_0,P_0$ or $P_1$. Otherwise A286's legal-lift expansion still has complete mean zero along the progression, with $O(C^{\omega(s)})$ discrepancy on every prefix. The remaining log factors have total variation plus supremum $O(L^2)$ over $V$ by monotonicity of the individual logs and $P_i\asymp X$. Partial summation and at most $X^{.5249+o(1)}$ product tuples per lag prove (287.A2).

This removal acts on the prime part of a real conditional projection, **not** on the full mixed term. The true cofactor deviation and signed high products in (287.A2) need a joint lower against A286's actual weighted center and the unchanged budget. Their signs are not supplied by the size of the discarded product range.

**Mutual checks.** A2 checked A1's growing moment, character orthogonality and partial sums, exceptional kernel count and transfer. A1 checked A2's actual means, higher powers, shared-prime zero, prefix bound and product exponent. Internal checks only. Signed: sun_r52_a1 and sun_r52_a2.
