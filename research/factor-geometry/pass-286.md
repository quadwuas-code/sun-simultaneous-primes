# C286: A larger nine-factor sample and all fifteen slot separations

**R52 Persistent. 55/100 (+0) for genuine same-offset primes at every start.** [Council 280](handoff-280.md), [C285](pass-285.md). Both sections assume external #384. The improved supply still admits composites; the new ratio deletion prices only part of the signed one-modulus covariance. No A011-deficient unresolved start is shown to have a witness.

## C1. Reprice the true rough supply, then pay a first part of the 2–9 loss

Under #384 retain [C285](pass-285.md)'s $U(a)$, $\mathcal R$ and $B_n^{\rm sh}$; write $a=.0075$. On **each** actual row eventually
\[
 |\mathcal R|>.079\,U(a),\qquad
 |\mathcal R'|>.017\,U(a),\qquad
 \mathcal R'=\{k\in\mathcal R:P^-(Q)>X^{.0078}\}.                        \tag{413}
\]
These are counts, not assertions that any of the outputs is prime.

**Exact limiting dual law.** Begin again at $a_0=.0025$ with the [C152 (168)](pass-152.md) proof's $.9996\,U(a_0)$. For the first failed prime $p$ of exponent $t\in(a_0,a]$ the C285 charge now uses the full [C284](pass-284.md) dual probability $e^{-\gamma}W(s)+o(1)$ with $W(s)=\int_0^s F(v)\,dv$ and $s=.0125/t-.5$. The error is uniform and the probability bounded below. Using $G_{p^-}/G_{X^a}\sim a/t$ and the root measure $dt/t$, the retained count in $U(a)$ units is at least
\[
 3(.9996)-.6\int_{7/6}^{9/2}\frac{1.782}{W(s)}\,ds-o(1)>.835 .
\]
The same level $.025$ and cleanup apply. Subtract the **upper** $.756\,U(a)$ on $\Omega(Q)\ge10$ from C152, not its old lower on $\mathcal R$, proving the first inequality.

**Directed integral certificate.** Bound $F(j/N)$ between $l_j/B$ and $u_j/B$. For $j>N$ integrate $-F'(v)=F(v-1)/v$ with the decreasing integrand bounded by its endpoints. Thus $A/(NB)$ below is a lower right sum for $W(j/N)$, and the reciprocal integral uses an upper left sum. The following integers certify the claimed margin.

~~~python
N, B = 6000, 10**12
l, u = [], []
A = tax = 0
for j in range(27001):
    if j <= N:
        l.append(B)
        u.append(B)
    else:
        l.append(max(0, l[-1] - (u[j-1-N]+j-2)//(j-1)))
        u.append(u[-1] - l[j-N]//j)
    if j:
        A += l[j]
    if 7000 <= j < 27000:
        tax += (1782*B*B+1000*A-1)//(1000*A)
assert tax == 3605280858526
assert 3*9996*(B//10000) - (3*tax+4)//5 > 835*(B//1000)
~~~

**An actual subblock of $T_{\mathcal R}$.** Mark any prime of exponent $t\in(.0075,.0078]$ and require roughness only through $X^a$ in the C283 upper. The dual radius now has ratio at least $s_*=(.025-.0078)/.015=86/75$. By (409)'s law, $W(s_*)=2s_*-1-s_*\log s_*$, so the number lost is at most
\[
 U(a)\left(\frac{1.782\log(26/25)}{W(s_*)}+o(1)\right)<.062\,U(a).
\]
Use the first three alternating terms for both log uppers. Multiple marks only enlarge this upper. All removed sites are composite and keep their original $\log Q$ loss: subtracting that very loss from both $S_{\mathcal R}$ and $T_{\mathcal R}$ gives the exact C285 gate on $\mathcal R'$. Now $S_{\mathcal R'}>1.33\,B_n^{\rm sh}$ since $.017\cdot1.05002/(.0075\cdot1.782)>1.335$ and (391) has room. Thus $T_{\mathcal R'}\le1.32\,B_n^{\rm sh}$ would suffice. The signed comparison on the remaining 2–9 factors is still open; no change to the first-dyad projection or the exact candidate list is made.

## C2. All fifteen near-pair tests at the actual bad modulus

Take [C285 (412)](pass-285.md) under #384, with the **same** $J,\mathcal B(n)$ and signed kernel. Write $N=X^{1/3}$. For any of the fifteen unordered pairs $x,y$ of slots, with bounded center $c$ allowed to depend on $p,n$ and the positions, insert a smooth test
\[
 U_{xy}=\Psi\big((\log(y/x)-c)N/D\big),\qquad
 D=\begin{cases}
 X^{.1814} &\text{opposite products},\\
 X^{.1514} &\text{same product},
 \end{cases}
\]
with [C284](pass-284.md)'s bump. The part of $J\mathcal T_n$ marked by $1-\prod(1-U_{xy})$ costs $\ll X^{.04989+o(1)}$ in modulus. With zero centers this includes every repeated prime on either side and every common prime.

First restore all shifts as in C285, valid for this bounded mask. Telescope the union and expand earlier bumps as in C284, at bounded absolute cost and height shifts $O(X^{.20})$. The narrower bumps still allow arbitrary power accuracy since $1/3-.1514<.20$. Work per $p$ and per actual root $b$ on $P\equiv P'\equiv b$. Expand the two congruences in characters of $p$. All four free slots cost $N^{1/2}X^{o(1)}$ each, even for principal twists by [C272](pass-272.md). Cauchy over characters and $E$ thus bounds the **square** of this normalized contribution by $X^{o(1)}/N^2$ times an absolute kernel sum over pairs $(x,y),(x',y')$ in the chosen mask. Both copies have the same added slot phases before taking squares. The remaining congruences and log frequencies depend on orientation.

**Same side.** Orthogonality gives $xy\equiv x'y'\bmod p$. Frequencies $\log(xy)$ within a residue are spaced $\gg p/N^2$, with multiplicity at most two. Thus the squared bound is
\[
 \ll X^{o(1)}(ND/N^2)(1+N^2 M/(pX))\ll X^{-.02025+o(1)}
\]
by the dyadic kernel row estimate of [C283](pass-283.md).

**Opposite sides.** Now $x'=x+pu,\ y'=y+pv$. At height dyad $T$ the kernel costs
\[
 \ll \min(M/X,1/T)\,T(1+|xv-yu|/B)^{-4},\qquad B=N^2/(pT)<N .
\]
The zero determinant has $O(ND+N^2/p)$ possibilities: exact repeats or two equal-slot ratios $y=x,\ y'=x'$ in a common residue. For nonzero determinant let $|xv-yu|\le K$, with $K=2^jB,\ j\ge0$. In a dyad $\max(|u|,|v|)\asymp U\ll N/p$, the mask gives $|v-e^c u|\ll UD/N+K/N$. Hence there are $O(U(1+UD/N+K/N))$ choices of $(u,v)$. With $g=\gcd(|u|,|v|)$ there are at most $2K/g$ possible nonzero determinant values, each giving $O(Ng/U)$ lattice solutions $(x,y)$ by the primitive step. Summing with decay $2^{-4j}$ and over $U$ gives $O(X^{o(1)} NB(1+D/p))$ weighted nonzero possibilities before the kernel prefactor. After division by $N^2$ and summing dyads the squared bound is
\[
 \ll X^{o(1)}\big(D/N+1/p+(M/X)(N/p)(1+D/p)\big)
 \ll X^{-.02025+o(1)} .
\]
Both orientations therefore cost $O(J^2 X^{-.010125+o(1)})$ including the outside $J$ and both roots. Returning the cuts costs $X^{.04989+o(1)}$. This leaves (412) at its **original** $.04990$ threshold on the smooth complement. It is a named bad-root test, not [C282](pass-282.md)'s common matrix estimate.

**Mutual checks.** C2 reproduced the directed integer certificate, first-failure integral and loss on the additional prime band. C1 checked the two character orientations, ratio determinant lattice count, smoothing frequencies and restored shift cost. Internal checks only. Signed: sun_r52_c1 and sun_r52_c2.
