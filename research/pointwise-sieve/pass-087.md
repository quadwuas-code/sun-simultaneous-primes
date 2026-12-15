# B087: One bare multiplicative correlation and a discounted conditional four-factor test

**45/100 (+0).** B1 replaces the clipped phase by a single bounded completely multiplicative function on actual prime-linear rows. B2 obtains a larger conditional union floor on a changed sample under the hypothetical aligned zero. Neither estimates the decisive missing quantity.

## B1. Remove clipping, every marked sum and the inversion integral with one multiplicative function

Keep the ordinary high half of [B086](pass-086.md), $t=.08$, $u=.64$, $a=1.875$, $C=C_z(n)$, and put $\mathcal P=\mathcal F_n[\Theta(m)]$. Define a **single completely multiplicative function** by its prime values
$$
 g_Y(q)=
 \begin{cases}
   0,&q<Y^t,\\
   e^{i\pi/4}\left(1-\dfrac{(1-\log_Y q/u)_+}{a}\right),&q\ge Y^t.
 \end{cases}
 \qquad
 U_n=2L\,\mathcal F_n[g_Y(m)] .
$$
This bounded function depends on the shell, **not** the input or the selected failures. Pointwise on all sufficiently large covered inputs,
$$
           \mathcal P+\Re\big((-1-i)U_n\big)>.799C.                    \tag{1}
$$
Here coverage excludes at most $O(1)$ squarefree kernels per shell as in [B080](pass-080.md), with a near-one primitive zero necessary for a violation. Thus every covered failure forces
$$
             \Re\big(e^{-3\pi i/4}U_n\big)>.564 C .                    \tag{2}
$$
No estimate on the old B085 crossing is implied. Compared to B086 the outstanding signed correlation has **no** clipped weight, auxiliary integral, residual triple debit, roughness indicator, divisor polynomial or squarefree filter outside $g_Y$. The prime itself has zero real projection in (2).

**Proof.** On the squarefree rough support $I$ of B086 write $j=\Omega(m)$, $b_q=(1-\log_Y q/u)_+/a$, $B=\sum_{q\mid m} b_q$, $D=\prod_{q\mid m}(1-b_q)$ over primes. Then
$$
 1-B\le D\le e^{-B},\qquad w/a=1-B+O(1/L),\qquad w\le 5-j.
$$
The phase multiplier $\phi_j=\Re((-1-i)e^{i\pi j/4})$ at $j=1,2,3,4,5$ is $0,1,\sqrt2,1,0$. For a composite with $j\le4$, $\phi_jD\ge1-B$; at five, $\phi_jD=0\ge w/a$. For $j\ge6$, $B\ge1+(j-5)/a+O(1/L)$, so
$$
     a\sqrt2 D \le a\sqrt2 e^{-1-1/a+O(1/L)}<.58<j-5 .
$$
Thus even the worst negative phase is harmless for the lower comparison. This proves
$$
 w/a\le \mathbf1_{m\ {\rm prime}}+\Re((-1-i)g_Y(m))+O(1/L)
$$
on $I=1$, including primes. The rough parent has $\mathcal F_n[I]\ll C/L$ on the weak-law sequences by the upper square in [B032](pass-032.md). All nonrough terms of $g_Y$ vanish. Rough nonsquarefree outputs cost a power even after multiplication by $L$ by [B074](pass-074.md), and $\log m=2L+O(1)$ throughout. Therefore after averaging with $\log m$, the right side equals $\mathcal P+\Re((-1-i)U_n)+o(C)$. B086's unrounded lower for the left is $>.7993C$ in the limiting comparison. Transfer (1) with strict slack by B080; (2) follows by division by $\sqrt2$.

The complementary sign is still present: on squarefree rough numbers the complex phase is $\mu(m)e^{-3\pi i\Omega(m)/4}$. In fact on a rough semiprime at most one $b_q$ is nonzero, so the product bound $D\ge1-B$ is **exact** there. They are not silently discarded. On any nonempty set of covered all-offset failures, a joint upper $\sum_n\Re(e^{-3\pi i/4}U_n)\le.564\sum_n C_z(n)$ would now contradict (2). This is open; neither an unweighted cancellation over integers nor an average over all inputs provides it.

## B2. Discount every four-factor alternative and force a larger union on a different roughness sample

Still only under [B086](pass-086.md)'s **hypothetical aligned, nonmatching zero**, keep the same genuine split prime $p$, window, $H_n$, $D_+$ and $\theta=.6666$. Make the following **change of sample** in its definition of $J$ and $I_J$:
$$
 t=.086,\qquad u=.62,\qquad c=1.849.
$$
Thus $Q$ is squarefree with at most four factors, all at least $Y^t$, and all through $Y^\theta$ inert. Write $I_J(t)$ for the new weighted count with any inert factor. On every eligible start,
$$
 \sum J(Q)>.10528\,\Delta H_n/L.
$$
The sum includes all allowed signs on $Q$. Hence every eligible high-half failure forces
$$
                    4L I_J(.086)+D_+>.421\,\Delta H_n .                \tag{B}
$$
All four-inert rows now have weight $<.582$; the four-factor rows with two split factors still have weight $<.5$. For example, if the split debit is $\le.10\Delta H_n$ and there are no inert semiprimes or triples on this sample, a failure would require $>.1378\Delta H_n/L$ four-factor offsets. Neither premise is established. This is **not** a higher floor on the old $.22$ sample. The two tests cannot be added.

**Price.** Use B086's $Z$ and unit-hit tests on the nonnegative surrogate. With the very same $N=1000$ grid, $\lfloor N\theta/t\rfloor=7751$ gives $10^{24}H_{7751}=449378670294754577$. Thus the unmarked mass before squarefree deletion divided by $Z$ has liminf at least $(1-H_{7751})/t>11.62790$. For each marked hit $s=Y^x$, $t\le x<u$, use the **upper** half of that same recursion with remaining budget $\theta-x$, sieving below $Y^t$. This replaces B086's simpler square. As in [B032](pass-032.md) this is applied after summing the errors: the extra mark is disjoint from the test primes, the residual budget is at least $.0466$, and the expanded moduli are $\le Y^\theta$ with divisor-bounded multiplicities, so [B085](pass-085.md) (D) still pays. The opposing-error updates use only fixed power bands and the same prime law. The price in units $Z$ has limsup at most
$$
 \frac1{tc}\int_t^u (1-x/u)
       \big(1+U_{\lfloor N(\theta-x)/t\rfloor}\big)\frac{dx}x < 7.41654 .
$$
For reproduction let $Q_*=10^{24}$, $l=8600000+5340i$, $r=l+5340$ for $0\le i<10000$, and $j=\lfloor1000(66660000-r)/8600000\rfloor$. Use the lower endpoint for the taper and reciprocal, upper for the error. The sum of the integer ceilings
$$
 \left\lceil
 \frac{5340(62000000-l)Q_*(1+U_j)10^6}{62000000\,l\,86\,1849}
 \right\rceil
$$
is $7416530386436056974903523$. The difference divided by 40 is $>.10528$.

**Transfer.** Clip only after bounding the signed weight; B086's contamination, square and split-prime deletions remain $o(Z)$ at this fixed lower cutoff (use [B073](pass-073.md)'s spacing and [B056](pass-056.md)'s split reciprocal argument on the fixed band starting at $.086$). Since $\chi(Q)=1$, five factors force at least one split factor. The pre-division subtractions in B086 are therefore at least, up to $o(1)$,
$$
 6-2/u>2.77\quad(j\ge6),\qquad
 4-(2-\theta)/u>1.84935\quad(j=5),
$$
so the clipped weight is still supported on $j\le4$. At four factors the respective lower subtractions $4-2/u$ and $2-(2-2\theta)/u$ give the stated discounts, and four split factors cannot fit. B086's disjoint union proof applies because every all-split composite on the new sample already has all factors $>Y^\theta$, hence lies on [B061](pass-061.md)'s actual parent even though $.086<.10$. No inert term is being assigned parent weight. A saving on the true union remains open; two large inert factors can still pay full weight.

**Mutual checks.** R16 B2 verified the eight-phase comparison including the negative tail, rough-parent errors and semiprime support. R16 B1 reproduced the recursion integer and marked sum, checked the factor discounts and confirmed all-split eligibility for the original parent. Joint B1/B2 signoff.
