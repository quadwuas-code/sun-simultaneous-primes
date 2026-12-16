# C287: A sharper cover of many-factor outputs and short zero packets

**R52 Persistent. 55/100 (+0) for genuine same-offset primes at every start.** [Council 280](handoff-280.md), [C286](pass-286.md). Under external #384, C1 improves the lower supply at a fixed nine-factor cap; C2 puts the bad-root character test on short vertical packets without assuming separation of zeros. These are distinct estimates. Neither establishes a hit at an unresolved A011-deficient start.

## C1. A three-part divisibility test nearly doubles the improved nine-factor supply

Keep [C286](pass-286.md)'s $a=.0075$, $U(a)$ and $\mathcal R$ (before the optional $.0078$ cut), still under #384. Replace [C152](pass-152.md)'s **one** triple test by the following cover. Uniformly for all sufficiently large $X$,
\[
 \#\{k\in\mathcal C_n:P^-(Q)>X^a,\ \Omega(Q)\ge10\}<.686\,U(a),
 \qquad |\mathcal R|>.149\,U(a).                                        \tag{414}
\]
The second assertion follows by subtracting the first from C286's $.835\,U(a)$; the old $.756$ upper is not paid twice.

**Pointwise cover.** Write $x_p=\log_X p$. Split prime factors of $Q$ into small $a<x_p<.23$ and large $x_p\ge.23$. For each row below sum $c(s-\log_X d)_+$ over divisors $d$ made of precisely $i$ small and $j$ large primes:
\[
 \begin{array}{c|c|c|c}
 i&j&s&c\\ \hline
 4&0&.505&.0561\\
 2&1&.415&.0725\\
 0&2&.495&1
 \end{array}
\]
At a rejected output take **any ten** factors. At least six are small since $\log_X Q<v=1.05003$. If $h$ are small with total exponent $u$, set $l=10-h$. The other total is at most $v-u$. Jensen on each subset family gives a combined lower
\[
 \sum_{i,j,s,c} c{h\choose i}{l\choose j}
       \left(s-\frac{iu}{h}-\frac{j(v-u)}l\right)_+ ,
\]
omitting unavailable families and zero numerators. On $ah\le u\le v-.23l$ this exceeds one. To check, evaluate only the two endpoints and the zeros of the three affine brackets inside the interval. For $h=6,7,8,9,10$ respectively the minima occur at $u=.06003,.30753,.55503,.82003,1.05003$ with values $1.03286217,1.01024844,1.010028145,1.000669352,1.001243628$. All unselected terms are nonnegative.

**Actual upper.** Apply the [C099](pass-099.md) marked integer Selberg square to each $d$, as in C152, with $t=.5095$ and $x=\log_X d<s$. Demand $P$ prime on the actual list, then upper-bound by sieving it to $X^{(.525-x)/2}$ jointly with $Q$ through $X^a$ off the mark. The radius exponent is at least $.010>a$. In [C087](pass-087.md)'s denominator $\mathbb E S_a=a+o(1)$ by the same root profile, so the retained linear log length is at least $(.525-x)/2-a-o(1)>(t-x)/2$. Thus the cost in $U(a)$ units, before rounding, is at most
\[
 (2+o(1))\,a_d\,c(s-x)/(t-x)
\]
with $a_d$ from (405). The common rounding $X^{.525+o(1)}$ is negligible. This is an upper on true rejected outputs, not a replacement of either prime flag in the debit.

For reproducibility, split exponents into cells of width $1/2000$, use the lower endpoints in the decreasing quotient, and allow all repetitions in its nonnegative integral. The limiting cell masses are $\log(1+1/k)$ by (406)'s prime argument. Divide the ordered sum by $i!j!$. The directed integer calculation below uses the three-term odd series and geometric tail to bound each log, and rounds up after each convolution. It gives $.685847561184<.686$ in total.

~~~python
from math import factorial as fac
B, T = 10**12, 1019
def up(x,y): return (x+y-1)//y
def loghi(k):
    x = 2*k+1
    return up(2*B*((105*x**4+35*x*x+21)*(x*x-1)+15),105*x**5*(x*x-1))
b = [0]+[loghi(k) for k in range(1,T)]
tax = 0
for i,j,s,w in [(4,0,1010,561),(2,1,830,725),(0,2,990,10000)]:
    f = [B]+[0]*(s-1)
    for r in range(i+j):
        lo,hi = (15,460) if r<i else (460,s)
        f = [up(sum(f[h-k]*b[k] for k in range(lo,min(hi,h+1))), B)
             for h in range(s)]
    z = sum(up(f[h]*(s-h),T-h) for h in range(s))
    tax += up(2*w*z,10000*fac(i)*fac(j))
assert tax == 685847561184
~~~

Thus $S_{\mathcal R}>11.70\,B_n^{\rm sh}$ by $.149\cdot1.05002/(.0075\cdot1.782)>11.706$ and (391). Only the **same** C285 exact remaining loss $T_{\mathcal R}$ is at issue; $T_{\mathcal R}\le11.69\,B_n^{\rm sh}$ would suffice and is not proved. No change to (403), no reduction below nine factors, and no primality inference is claimed.

## C2. A short vertical zero packet that preserves the genuine bad-root test

Work on the original unmasked [C285](pass-285.md) energy with #384. The following change is an alternative to C286, not a claim for its partially deleted sums. For $N=X^{1/3}$ choose $\tau=.01012$ or $.02525$. In each original slot smooth its scaled interval indicator **inward** on width $\Delta=X^{-\tau}$ by fixed smooth transitions $w_j(v)$. Set $g_j(v)=w_j(v)/\log(Nv)$, $\widehat g_j(s)=\int g_j(v)v^{s-1}dv$. For $\chi\ne1\bmod p$ define
\[
 R_{j,\chi}(t)=-\!\sum_{\substack{\rho=1/2+i\gamma\text{ of }L(s,\chi)\\
                       |\gamma+t|\le X^{\tau+.00001}}}
 N^{i(\gamma+t)}\widehat g_j(1/2+i(\gamma+t)),
\]
counting multiplicities. For the actual normalized slot $U_{j,\chi}=N^{-1/2}\sum_x\chi(x)x^{it}$ one has
\[
 |R_{j,\chi}|\ll X^{o(1)},\qquad
 \int E|U_{j,\chi}-R_{j,\chi}|^2\ll X^{-\tau+o(1)}.                      \tag{415}
\]

**Proof.** The changed endpoints cost $O((\Delta+1/N)X^{o(1)})$ in squared norm by the single-prime spacing of [C284](pass-284.md). For the smoothed slot insert $\Lambda(m)/\log m$ on integers. Prime squares cost $\ll N^{-1/4}X^{o(1)}$ after normalization by [C272](pass-272.md) at $2t$ even for principal $\chi^2$; powers of order at least three cost $\ll N^{-1/6}X^{o(1)}$ by counting. Mellin inversion now integrates
$N^{s-1/2}\widehat g_j(s)(-L'/L)(s-it,\chi)$ on $\Re s=2$ with measure $ds/(2\pi i)$. Shift to $1/4$; the crossed residues give the displayed **minus** sign. The transform on this strip is
$\ll_k(1+|u|)^{-1}(1+\Delta|u|)^{-k}$ for $u=\Im s$, by variation and higher derivatives in log coordinates.

For clarity, at center $2+iv$ the Euler product gives a constant lower modulus and the disk of radius $1.99$ a polynomial upper by partial summation of the periodic nonprincipal character. At polynomial heights Jensen's formula therefore counts $O(\log X)$ zeros within radius $1.95$. Remove them inside a zero-free-boundary radius in $(1.90,1.95)$ by disk Blaschke factors. The remaining analytic logarithm has real part bounded above by $O(\log X)$ and bounded below at the center by a constant. The disk derivative estimate as in [C152](pass-152.md) bounds its derivative by $O(\log X)$ within radius $1.80$. Each factor contributes $1/(s-\rho)$ plus $O(1)$. Thus #384 gives $O(\log X)$ on the new vertical, and $O(\log^3 X)$ on horizontal cuts at distance $\ge(\log X)^{-2}$ from zero heights, available within one unit of either packet end. The old vertical tails, horizontal costs and endpoint ambiguity are negligible to any power by the transform bound; the new vertical costs $N^{-1/4}X^{o(1)}$. The packet sup follows also from the smoothed prime estimate. This proves (415).

For $\tau=.01012$ replace $A_{p,b}$ in C285 by
$(p-1)^{-1}\sum_{\chi\ne1}\overline{\chi(b)}\prod_j R_{j,\chi}$.
The squared norm of the difference, summed over the bad roots and multiplied by $J$, costs $\ll J^2(X^{-\tau}+S^{-2})X^{o(1)}\ll X^{.04988+o(1)}$ by telescoping, (415) and the omitted principal term. Hence the triangle preserves the $.04990$ test, including the $.04989$ cut return. The bad set still uses the **original** $m_p$. The short packets are exact to this tolerance; their threefold character correlation at the prescribed roots remains unpriced.

**Mutual checks.** C2 checked the ten-factor cover and its hinge minima, radius, multiplicities, upper certificate and revised supply. C1 checked the inward smoothing, power terms, Mellin residue sign, disk radii, tail and summed squared packet budget. Internal checks only. Signed: sun_r52_c1 and sun_r52_c2.
