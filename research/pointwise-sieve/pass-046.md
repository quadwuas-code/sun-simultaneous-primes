# B046: Beyond level .4 on the reverse switch and a necessary actual triple excess

**45/100 (+0).** B2 extends the prime-$Q$ switch on the full high half. B1 uses the new level to restrict the surviving triples and quantify their necessary enrichment if reverse P2 fails. Both checked both arguments. These are pooled, not pointwise.

## B1. The actual weighted triples in a failure scenario

Keep [B045](pass-045.md)'s full high half $Y<n\le2Y$, $n/2<k\le n$, $p=n+k$, $Q=n+k^2$, and put $c=.10$, $y=.23$, $Z=T_1\bar V(Y^c)$. On squarefree $p$ with $P^-(p)\ge Y^c$, let $N$ count prime divisors through $Y^y$ and put $W=(1-N/2)_+$. All sums below are on this parent.

* A positive proportion of distinct $n$ each have $\gg Y/\log^2 Y$ rows with $Q$ prime and $\Omega(p)\le3$, where at three factors the largest is $\le Y^{.435}$ and every pair has product $>Y^{.565}$.
* Write $P=Z^{-1}\sum_{\Omega(p)\le2}\Theta(Q)$. Define $A=Z^{-1}\sum_{\Omega(p)=3}W\Theta(Q)$ and its part $B$ where the largest factor is $\le Y^{.46}$. Unless $P>.001$, the **actual** $A,B$ are respectively more than $3.02$ and $1.45$ times the corresponding integer references below, simultaneously. An upper at either of those ratios would give reverse P2 via [B044](pass-044.md). Neither is established here.

Indeed, applying the B2 estimate below at $D=.421$ to the exact [B045](pass-045.md) sum, with [B032](pass-032.md)'s arrays and 10,000 cells, gives

$$
 Z^{-1}\sum W\Theta(Q)\ge 1-H_{4210}-
 \sum_{[l,r]}\frac{r-l}{2l}(1+U_{\lfloor1000(.421-r)/c\rfloor})-o(1)
 =.9869204624\ldots-.5727513990\ldots-o(1)>.41416 .
$$

Five or more factors contribute zero. The B045 four-factor upper is $<.02806$ in these units. For triples with largest factor above $Y^{.435}$, use the same two half-debits and mesh $.0001$ as there with $.565$ in place of $.54$. The integrals $M_3(c),M_3(y)$ for this cut are below $.97158,.08459$ respectively. Thus these triples and fours together cost less than

$$
 \frac{.2}{.56145\cdot.999}(.97158+.08459+.07774+.00093)+o(1)<.40467 .
$$

This leaves $>.009Z$ in genuine $\Theta(Q)$ mass; apply B044's per-input transfer. Instead charging just the fours gives $P+A>.38610$. Charging them and the original unbalanced triples at B045's $<.3418$ gives $P+B>.07236$.

For the references $A_0,B_0$, replace $\Theta(Q)$ by $\mathfrak S=\prod_{s\ {\rm prime}}(1+(s-1)^{-2})$, and **keep $W$ and all shape cuts, and the same $Z$**. This is an arithmetic reference, not a claimed prime asymptotic. Since $\bar V(Y^c)\sim \mathfrak S e^{-\gamma}/(c\log Y)$, the reference limits are $.05 e^\gamma$ times the sum of B045's two triple integrals for each shape. With mesh $.00001$ the all-triples upper integrals are $<1.19852,.23216$ (use $w=(1-u)/2$), and the integrals above the old $.46$ cutoff are $>.82850,.05022$. For the latter lower sums use only full cells and right endpoints throughout: $1/(u(1-u))$ and the logarithm are both nonincreasing. Hence $A_0<.12746$, $B_0<.04917$ eventually, and $P\le.001$ implies $A/A_0>3.02$ and $B/B_0>1.45$. The latter compares the very same balanced triples left unpaid in B045. Even the stronger all-triples ratio is below the roughly fourfold loss in the integer switch; a strict improvement on real prime rows is needed.

## B2. Crossing $.4$ with the genuine prime on the quadratic side

[B042](pass-042.md) (1) holds for every fixed **$D<8/19=.4210526\ldots$**, with its full squarefree sum, arbitrary fixed log savings and divisor weights. In particular the divisor cutoff $.399$ in the matched genuine two-prime expansion of [B044](pass-044.md) can be raised to $.421$, simultaneously with [B045](pass-045.md)'s full $1.014$. This remains a pooled result.

### Separation

Keep B042's arithmetic mode and replace its angular approximations as detailed below. For the radial interval in $v=\sqrt Q/Y$ use smooth upper and lower brackets supported in a fixed compact subinterval of the positive axis with transition widths $\log^{-K'}Y$ and derivatives of any fixed order bounded by log powers. For lower brackets one may first bracket the radial indicator against the **true nonnegative** angular count, then apply the angular minorant. The area losses are harmless with $K'$ sufficiently large, and partial summation retains the arithmetic-mode bound.

Use B042's unequal Vaughan identity with $\mu$ cutoff $U=Y^{20/19}$ and $\Lambda$ cutoff $V=Y^{9/19}$, always retaining $(ml,d)=1$. In $(\mu_{>U}*1)*\Lambda_{>V}$ take the second group as shorter. In $(\mu_{\le U}*\Lambda_{\le V})*1$ whenever the first group exceeds $U$, take the last variable as shorter. In both cases the shorter variable is between $\gg Y^{9/19}$ and $\ll Y^{18/19}$ because $ml\asymp Y^2$ and the middle convolution's first group is at most $UV$. Thus [B041](pass-041.md)'s four Type II terms save a power: in particular $R/B\ll Y^{D-9/19}$ and $R^{5/2}B/Y^2\ll Y^{5D/2-20/19}$ for $d\asymp R$. Its derivation requires only that the shorter variable be large compared with $R$ and the longer at least of order $Y$, apart from the displayed power tests: the ratio spacing proof is unchanged even with $B<Y^{1/2}$, and the longer variable here is still larger than $Y$. Smooth radial weights follow by partial summation.

### Poisson with all nonunits accounted for

The remaining sums have $m\asymp M\ll U$ with divisor-bounded coefficients up to logs, and $l\asymp L=Y^2/M$ unweighted or weighted by $\log l$ (absorbed in the smooth amplitude). Let $e_s(x)=\exp(2\pi i x/s)$. For odd squarefree $d$ take the positive angular frequencies $h\asymp H$, $H\ll d\log^F Y$; negative frequencies are conjugate. Use angular coefficients $O(1/d)$ with derivative $O(\log^{O(1)}Y/(Hd))$ after removing the root twist, as specified below. This permits partial summation in $h$.

For $(m,d)=1$ impose $(l,d)=1$ by inclusion-exclusion, writing $l=bw$, $b\mid d$, $c=d/b$. In the root equation $a(a-1)\equiv ml\bmod d$, the roots modulo $b$ give at most $\tau(b)$ twists linear in $h$. Modulo $c$ Poisson summation on $w$ gives for each integer $j$ a factor
$$
 c^{-1}\sum_{a\bmod c}e_c\big(j\overline{mb}a(a-1)-h\bar b a\big)
$$
times the integral with phase $h\sqrt{mbw}/d-jw/c$ in turns. Bars denote inverses at the indicated modulus. On putting $x=\sqrt{mbw}/Y$ the phase is
$$
 (hY/d)(x-\rho x^2),\qquad \rho=jY/(hm).
$$
Thus only $j\asymp J_0=HM/Y$ positive need be kept. Outside a fixed enlarged range integrate by parts to arbitrary order using derivative $\gg (HY/d)(1+|j|/J_0)$ on the support; $HY/d$ grows by a fixed power. Inside, the integral is
$$
 \frac{L}{b}\sqrt{\frac d{HY}}\, e_1\left(\frac{mh^2}{4dj}\right) A(h),
 \qquad |A(h)|+H|A'(h)|\ll Y^{o(1)} .
$$
Indeed the quadratic coefficient is independent of $h$ for fixed $j$. Translate to the stationary point $1/(2\rho)$ and differentiate the smooth amplitude, using the quadratic second derivative bound before and after differentiation.

Put $g=(j,c)$. The Gauss sum vanishes unless $g\mid h$. Write $j=gJ$, $h=gr$, $c=gq$. The normalized Gauss sum has magnitude $q^{-1/2}$ and, up to a factor independent of $r$, phase
$$
 e_q\big(-(J+mr)^2\overline{4Jmb}\big).
$$
Together with the stationary phase its quadratic part becomes exactly
$$
 e_{4bJ}(mr^2\bar q)
$$
by reciprocity since $(q,4bJ)=1$. All remaining twists are constant or linear in $r$. The formulas include trivial modulus one.

By completion of the quadratic sum in $r$ (partition into intervals of length at most the reduced denominator and use the Gauss bound with an arbitrary linear twist), its cost after partial summation is at most
$$
 Y^{o(1)}\left(\frac H g\sqrt{\frac{(m,4bJ)}{4bJ}}+\sqrt{4bJ}\right).
$$
For fixed $b,j,g$ the gcd square root sums to $\ll M Y^{o(1)}$ over $m\asymp M$, by summing over divisors of $4bJ$ dividing $m$. Since there are $O(J_0/g)$ choices of $j$ for fixed $g$ on a nonempty range, the cost after the $1/d$ coefficient, divided by $ML$, is at most
$$
 \frac{Y^{o(1)}}d\sum_{b\mid d}\sum_{g\mid c}
 \sqrt{g/b}\frac{J_0/g}{\sqrt{HY}}
 \left(\frac H g\sqrt{\frac g{bJ_0}}+\sqrt{\frac{bJ_0}g}\right)
 \ll\frac{Y^{o(1)}}d\,\frac H{\sqrt Y}
 \left((M/Y)^{1/2}+(M/Y)^{3/2}\right).
$$
The last factor including $H/\sqrt Y$ is $\ll Y^{D-8/19+o(1)}$. This pays the log losses after summation over moduli.

### Angular brackets and signed cutoff

Precisely, for an angular interval $I\subset[0,1]$ take nonnegative upper/lower cutoffs for its **real** indicator, expanding or shrinking its ends by at most $\log^{-K'}Y$ (a narrow interval may take lower cutoff zero). Periodize each scaled translate $(a+I)/d$ on the unit circle. At any $\sqrt Q$ the true angular test is the sum of the exact translated indicators over all roots and their periods, with the half-open endpoint convention matching the floor. Overlaps of smoothed translates do not invalidate either inequality. Each Fourier coefficient is $e_d(-ha)\widehat{\psi}(h/d)/d$ for a cutoff $\psi$; differentiation on a retained dyadic frequency interval costs $O(\log^{O(1)}Y/H)$ on the transform alone. To make truncation harmless even after summing over all moduli, put $\delta'=\log^{-K'}Y$ and convolve the indicator expanded or shrunk at both ends by $\delta'/2$ with $r=\lceil\log Y\rceil$ copies of the probability box of width $\delta'/r$ centered at zero. The transform is bounded by $O(1)\min(1,r/(\delta'|\xi|))^r$ at $\xi=h/d$. With $F>K'+4$ the absolute tail past $d\log^F Y$ is smaller than every power of $Y^{-1}$. The mean differs from $|I|$ by $O(\delta')$.

Finally in B044's low-linear-divisor model with $e\le Y^{.421}$ we have $L=Y/e\ge Y^{.579}$, and for the nonzero modes $d'=d/(e,d)\ge Y^{.578}$, $|h|\le Y^{.0145}$. Thus $\sqrt{d'|h|}/L\ll Y^{.51425-.579}$ and the other term is smaller; the zero-mode error also saves a power. The model still matches throughout the $d\le Y^{1.014}$ strip. What remains unpaid on that smooth support is the high-high signed tail with $e>Y^{.421}, d>Y^{1.014}, (e,d)\le Y^\eta$ for any fixed $\eta>0$; the needed **strict** normalized liminf $>-1$ does not follow.
