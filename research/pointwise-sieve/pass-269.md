# B269: Exclude true root-phase resonances and price the full four-factor overdraw

**R50 Persistent. Team B 45/100 (+0).** [Council 260](handoff-260.md). The first result is classical on a specified full-cell profile. The second uses the distinct upgraded low-true subcells. Neither settles the prime-quotient inequality or the all-start theorem.

## B1. Remove simultaneous resonances of the two actual root phases at a named row

On [B268](pass-268.md)'s full physical comparison there is a further classical deletion. It concerns **evaluated roots**, not merely the abstract character order. There is some fixed $\sigma>0$ such that, at cost $o(V_D)$ on each actual name, the primitive sum may be restricted as follows. For $r=tg$ write $g=g_0g_1$ as in B267. For every root in (167) take the actual unit $u\bmod r$ combining $a\bmod t$ and the chosen root modulo $g$. Its companion $u'$ agrees with $u$ at $t g_0$ and uses the other root at **each** prime of $g_1$. Write $e(\xi)=\exp(2\pi i\xi)$ and
\[
                 e(\xi)=\chi(u),\qquad e(\xi')=\chi(u').
\]
For every retained label with a root, these choices are defined, and simultaneously
\[
 \|j(A\xi+B\xi')\|_{\mathbb R/\mathbb Z}>X^{-.324}
 \quad(1\le j\le X^{.024},\quad
     0<\max(|A|,|B|)\le X^\sigma) .                                  \tag{174}
\]
All three indices are integers. In particular the phase of the ratio of the paired roots has order $>X^{.024}$. This is **not** an assertion of cancellation against the actual prime transform $T(\chi)$.

**Discard a thin set of original moduli first.** Use $\epsilon$ from the tiny block, reducing it at construction so $\epsilon<.0004$. Take $\sigma=\epsilon/10000$, $K=\lceil1/\epsilon\rceil$ and $\kappa=.001/K^2$. Discard a grouped $q$ if any $p\mid q$, $p\ge X^\epsilon$, divides $2n(n+1)$ or fails the local test below, or if two such primes have $(p-1,p'-1)>X^\kappa$. These deletions are before primitive grouping. Their cost in the signed discrepancy is bounded by the sum of $L^{O(1)}\tau(q)^{O(1)}/q$ on discarded $q$: use integer counting in every true progression $Dq$, since $Dq\ll H_C$ by a power, plus the elementary root bound. The harmonic cost for pairs of primes is
\[
 \ll\sum_{d>X^\kappa}^{X}\left(\sum_{1\le k\le X/d}\frac1{1+kd}\right)^2
 \ll L^2 X^{-\kappa},
\]
and the ramified or nonunit primes cost $O(L X^{-\epsilon})$. Summing other factors of squarefree $q$ costs only fixed logarithms by Mertens.

**Local test on a single name.** For $Y\le p<2Y$, $p\ge X^\epsilon$, with two genuine roots $u_p,v_p$, require that $u_p^A v_p^B$ have order $>p^{.499}$ for the entire box of pairs in (174), in either orientation. Put $\alpha=n+i\sqrt n$, $\beta=\bar\alpha$, the two complex roots of $(s-n)^2+n$. Then $\alpha^A\beta^B\ne1$: if $A+B\ne0$ use the modulus; otherwise $\alpha/\beta$ is not a root of unity since its twice-real-part $2(n-1)/(n+1)$ is rational and not integral for $n>3$. For any integer $1\le l\le(2Y)^{.499}$ the algebraic integer
\[
 \alpha^{lA_+}\beta^{lB_+}-\alpha^{lA_-}\beta^{lB_-},
 \quad A_\pm=\max(\pm A,0),\quad B_\pm=\max(\pm B,0)
\]
has nonzero rational integer norm of log size $O(lX^\sigma L)$. If the local test fails, the prime divides one such norm by reduction at a split root. Hence at most $O(X^{3\sigma}Y^{.998} L)$ primes in this dyad fail, a power saving in reciprocal mass even after summation. Nonsplit primes need no test: they have zero root count. Thus every discarded progression above is paid. Regroup the remaining coefficients exactly by (167), with the same small-conductor error, and reapply (169), (172) on their unchanged support bounds. The numerical model is not being recomputed after a deletion of sites.

**Count the evaluated phases.** For fixed $r$ and choice of roots and $(A,B)$, the unit $u^A(u')^B\bmod g_1$ has order
\[
 M\ge g_1^{.499}X^{-.0005}.
\]
Indeed the least common multiple of the local orders is at least their product divided by the product of all pairwise gcds, and there are at most $K$ primes. Over all characters at $g_1$, evaluation at this unit is uniform on the $M$-th roots: in the product of cyclic prime groups the image has that order and all fibers have equal size. Hold the character at $tg_0$ fixed; its only effect is a phase translation. For fixed $j$, the proportion violating (174) is at most $2X^{-.324}+2(j,M)/M$, also for translated grids. Sum over $j\le X^{.024}$ using $\sum_{j\le H}(j,M)\le H\tau(M)$. On $R_*\le r<2R_*$, $g_1\ge R_* X^{-.0004-o(1)}$. The number of labels failing any test is consequently at most
\[
 X^{2\sigma+o(1)}\left(R_*^2X^{-.300}+R_*^{1.501}X^{.0247}\right).
\]
This counts all characters as an upper for primitives and all root choices at subpower cost. Since $R_*\le X^{.6484+o(1)}$, the exponents before $2\sigma$ are at most $.9968$ and $.9979484$. Apply (169) to remove these labels even with absolute values. Thus if the old far-sector comparison fails, the retained sum still has to be $<-.0042V_D$ (or $<-.0202V_D$ with the additional zero true debit). No ratio of synthetic roots and no averaging over starting rows occurs. The surviving phases could still correlate with $T(\chi)$; (174) does not bound that correlation.

## B2. Pay all four-factor excess on the same bins by changing the weight, not the prime target

Keep the same upgraded $.8905$-good, fixed-kernel or ordinary-profile low-true bins and the **unmodified** four-factor companion union of [B267](pass-267.md). A different trade from (173) pays its *entire* four-factor overdraw:
\[
 W_I+\mathcal L_I[1_{\mathcal A_4}R]>.0025 LV_D-D'_{3:8}.          \tag{175}
\]
The cost is a wider true composite remainder, **not** a stronger estimate of $W_I$ alone. In (168) change only the $6$ in $\eta$ to $9$, calling the resulting weight $\lambda'$. It still equals one for prime $r$, but now is nonpositive only as guaranteed for $\Omega(r)\ge9$. Here $D'_{3:8}$ is the positive part weighted as in B266 on actual quotients with three to eight prime factors. Its sites have five to ten factors in $Q$.

**Weighted reserve.** Repeat B266's entire marked calculation with that $\eta$ only. The 72-cell lower and upper at its $10^{18}$ scale are $171166127054580963$ and $62114553916555977$, so the gross model margin is $>.10905$ in $LV_D$ units. The positive charge on the four-factor sites also grows. For the three-small part $\lambda'\ge\lambda$; cases with $i+j<3$ still cost at most $R$ by the old proof using only $\lambda'\le1$. For $i+j=3$ the exact same B268 integral applies, replacing only $h(x)$ by
\[
                         h'(x)=(2-x)/(6.0009-8x).
\]
This denotes a new increasing function, not a derivative. The denominators are the new $\eta\beta$ with $\beta=.889-x$. For $j=3$ use B268's cube maximum. For $j=2$ use its same box expression at half widths: steps $.0005,.0005,.001$ in $x,t,u$, taking $s$ at $y+u+.002$ and the third denominator at $x-u-.001$. The $523524$ boxes use $i+k<72$ and $2u+t<.502$ in B268's grid notation.

**The previously unpriced single-mark part $j=1$, $i=2$.** Use $u=A$, $x=B+C$, so $.504<x\le.540$, $z<u\le.502-x/2$. The larger omitted pair must fit, $A+C\le.502$. Thus $x+u-.502\le B\le x/2$, with $B>u$ automatic. The fourth prime is upper-sieved as in B268. Integrate the true ordered harmonic factor $dB/[B(x-B)]$ exactly to get
\[
 3.563D_0\iint
       \Phi(x+u,h'(x))\log\!\left(\frac{.502-u}{x+u-.502}\right)
               \frac{du\,dx}{ux}
\]
as an upper before arbitrarily small errors. For lower corners $x=.504+.0005i$, $u=.0464+.0005l$ with $0\le i<72$, $l\ge0$, $2u+x<1.004$, take full square boxes. Put the first argument of $\Phi$ at $x+u+.001$ and every other argument at the lower corner: the log decreases in both variables, $\Phi$ decreases in its second argument, and its first argument has been increased. This gives $28080$ upper boxes.

With B266's upper log convention and each final contribution rounded upward at $10^{18}$, the three-, two-, and one-mark upper sums in order are $633692334815253$, $16268330651707861$, $89414878188635688$. Their combined $.106316901175158802$ leaves $>.00273$ before the fixed small-block and vanishing errors. This proves (175) with the actual physical marks and no signed duplication. One may not combine its rebate with (173), reinstate the old five-factor cap, or subtract the positive companion sector as though it had cost zero. Neither this extension nor the original target is a bound on the full mixed sum.

**Mutual checks.** B2 checked the root norms, thin arithmetic exclusions, phase count and order of the deletions. B1 checked the changed weighted penalty, the ordered single-mark domain, all three outward charges and the cost of the wider residual. Internal checks only. Signed: sun_r50_b1 and sun_r50_b2.
