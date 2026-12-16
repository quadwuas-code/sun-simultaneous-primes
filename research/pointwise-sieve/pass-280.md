# B280: Collapse the two free slots and replay the signed site test

**R51 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 270](handoff-270.md). B1 and B2 retain their distinct scopes. The estimates below are internal proof checks, not a claim for every start.

## B1. Collapse the surviving two-free-slot family to one signed coefficient

Replaying [B270](pass-270.md)–[B279](pass-279.md) gives a further **uniform** deletion even on (191). In the union of genuine two-free-slot terms with $c\le X^{.0615}$ it is enough to retain
\[
 c=s^2 w_0,\quad s,w_0\text{ squarefree and coprime},\quad
 s<X^{.0074},\qquad w_0>X^{.0369}.                               \tag{193}
\]
This restriction is on the complementary product of convolution slots, not on the integer $Q=n+k^2$. Here are the exact coefficient and the estimate that permit it.

**Combine before estimating.** In each contributing balanced box the choice of two free slots with that small a complement is unique by B276/B278. Sum the boxes for each choice. The two selected variables $a,b$ run over the same original union of dyadic intervals of scale below $X^{.6485}$; all other slot cutoffs on free lengths and on truncated Möbius factors are automatic since $c\le X^{.0615}$. Write $\nu=\mu*\mu$ for Dirichlet convolution, not the pointwise square. In B270's order-three identity the $j=2$ contribution at $c$ is $-3\nu(c)\log b$. For $j=3$ there are two choices involving the large log slot, giving $2(\mu^{*3}*\mathbf1)(c)\log b=2\nu(c)\log b$, and one with the log in $c$, giving $(\mu^{*3}*\log)(c)=(\nu*\Lambda)(c)$. There is no pair at $j=1$. Symmetrize the ordered sum in $a,b$ and use $\nu(c)\log c=-2(\nu*\Lambda)(c)$, by differentiating $\mu*\mathbf1=\delta_1$ with the derivation $f(j)\mapsto f(j)\log j$. The total coefficient is exactly
\[
                       -\tfrac12\nu(c)\log(abc).
\]
The genuine taper and character depend on $abc$, so the symmetrization is legal even on the diagonal. This identity is before reassembly and Poisson, and respects every cutoff solely on $c$. It kills $p^3\mid c$ and gives $\nu(s^2w_0)=(-2)^{\omega(w_0)}$ on (193).

**Pay large square parts.** Use B273's fixed-conductor estimate for $C_0\asymp c$, $X^{.0517}<c\le X^{.0615}$, now restricted to $s\asymp T\gg X^{.0074}$. For each $q$ only units $c$ occur; the list has size $\ll N=C_0/T$. The diagonal in the Cauchy step costs $O(N)$ pairs. For each fixed $c$ the off-diagonal sum of $(q,c-c')^{1/4}$ over $c'=(s')^2 w'$ is at most
\[
 \sum_{\substack{b\mid q\\ b\ll C_0}} b^{1/4}
 \sum_{\substack{s'\asymp T\\(s',q)=1}}
 O(C_0/(T^2 b)+1)
 \ll X^{o(1)}(N+T C_0^{1/4}).
\]
Indeed $w'$ lies in a single residue class modulo $b$. Thus in B273's final three costs replace $C_0^{1/2}$ in the diagonal by $N^{1/2}$, and each off-diagonal size $C_0$ by at most $\sqrt{N(N+T C_0^{1/4})}\le N+C_0^{5/8}$, retaining the original $C_0^{-1/4}$ from $Z_*^{-1/4}$ in the mixed term. For $q\ge X^{.5}$ the resulting exponents are at most $-.00035,-.01125,-.000125$ before subpowers. Lower conductors are immediate. The axes and sparse labels are bounded as before. With B273 already paying $c\le X^{.0517}$ this proves (193).

**Exact open bill.** On (193) with $X^{.0517}<c\le X^{.0615}$, use the B274 exception through $.0547$, then B279 with $\beta=.234$ through $.057$, then with $\beta=.2216$ through $.0615$. All these prices are valid with the restricted coefficient above: the smooth reassembly changes the union only by already-paid long free terms, the real taper has no hard endpoint, unit and zero-mode accounting precedes the two-mode restrictions, and all small-label restorations leave the original B269 modulus deletions intact. The outstanding signed terms thus have one large prime or two in the residual conductor, with the corresponding stated thresholds. This says nothing favorable about their sign. The **sum** of these unpaid terms and all other remaining balanced boxes (including larger complements, too few free slots and genuine three-block configurations) must still be $<-.0041V_D$ if B269's specified far-sector comparison fails, or $<-.0201V_D$ there with zero true debit: all the new deletions cost $o(V_D)$ against B269's original $.0042,.0202$ margins. This is not a consequence of an arbitrary pair failure alone. The strict high-by-long upper and a witness for an individual unresolved start are not obtained.

**One quantitative gate for these particular survivors.** In (185) write $q=SP$ as before, choose $m\mid S$ as in B279, $f=S/m$ and $Q_1=P$. On the indicated exceptions $P>X^{.4432}$; hence $fm^2=Sm\ll X^{.220}$ since $q\le X^{.6484+o(1)}$ and $m\le X^{.01431}$. For each common block let $F_{v,c}(z)$ denote the product in (185) including $U_{v,c}$, not $a_{v,c}$. A sufficient new estimate is the **one-sided** upper
\[
 \Re\!\!\sum_{v^2c\ne(v')^2 c'}a_{v,c}\overline{a_{v',c'}}
 \sum_{|z|\le4Z_d}F_{v,c}(z)\overline{F_{v',c'}(z)}
 \ \le X^{-.0683+o(1)} d\, Z_d N_d^2,\qquad N_d=(M/d)C_0 .
\]
Use the actual coefficients of the rectangular summation, not all bounded tests. Indeed the diagonal is already paid by B277 with $M\gg X^{.007}$. After Cauchy and the summable $d^{-3}$ weight, the displayed bound would replace the off-diagonal loss by $X^{-.03415+o(1)}$ against a maximum normalized exponent $.0615+1.5(.6484)-1=.0341$. This gate is **not proved**. At the top scale with $P$ of exponent $.502$ and $Z$ of exponent $.3583$, B277's translated absolute correlation estimate at $d=1$ offers only $(.3583-.251)/2=.05365$ before the last square root. This is a deficit in that estimate, not evidence of a genuine adverse sum.

## B2. Replay the signed cofactor gate as one common phase per twist

Retain [B266](pass-266.md)–[B270](pass-270.md)'s significant low-true, $.8905$-good fixed-kernel or ordinary-profile bins, actual $\Theta(n+k)$, dyadic class, old taper and normalization, and squarefree through-$X^{.0464}$ rough $Q=n+k^2$. Keep the **full** $(.504,.540]$ mark band and old $.502$ loss cutoff. No conclusion below concerns the AP-bad population of B1.

For the [B279](pass-279.md) test let $D(Q)=\sum_{p\mid Q,\ p\le X^{.749}}1$, $\xi=\exp(2\pi i/7)$, and write $B_2(Q)$ for the sum of $\lambda_v^+\log(Q/v)$ over the actual two-prime marks. Write $B_1(Q)=b_*(Q)\log Q$ for the unsigned prime-mark survivor debit from [B272](pass-272.md). An equivalent exact form of the **unpaid** twists in (192) is
\[
 T_j=\frac{\Re\,\mathcal L_I\!\left[
 \xi^{jD(Q)}\big(\xi^{-2j}B_2(Q)-\xi^{-j}B_1(Q)\big)\right]}{LV_D},
 \qquad j=1,2,3.                                                 \tag{194}
\]
This removes all mark dependence from the oscillating count itself. Indeed each marked prime is below the cutoff, so $d_v=D(Q)-\Omega(v)$. It does not give independence from the two amplitudes. In particular removing the multiplicities, restoring a different survivor threshold, or averaging the count without the marked factors would not be (194).

**Independent checks of the two routes.** On any eligible mark a prime quotient has exponent $\ge1.459$, while a composite one has a factor of exponent $\le .74805$. Thus the flag gap in [B277](pass-277.md) and the zero count in B279 detect the exact same physical event. The first [B271](pass-271.md) stress box makes the actual two-prime incidence test meaningful, but even $vp_3$ there already exceeds the AP depth. The independent continuum and the exact label switch in [B276](pass-276.md) supply neither an actual lower on that four-factor box nor the missing upper on $J_I$.

In the original B272 bracket $D_5-D_{\rm comp}^--(N_*-P_1)$ the [B273](pass-273.md) least-three and [B274](pass-274.md) fourth-moment refunds are alternatives. Replaying the all-small-triples correction gives $>.00122LV_D$. The [B275](pass-275.md) signed truncation includes these negative marks already: its three integer costs alternate to $549930147150691035$ in $10^{-20}$ units. It leaves the zero-or-one-small-factor signed balance after the prime-mark refund unpaid at $.00299$ or $.00251$ in $LV_D$ units. That count uses $.0864$, **not** the $.749$ in (194). The [B278](pass-278.md) 19th-root alias price is also separate: the checked upper $1106941595319522$ in the same units is not a credit in (192).

For (194), $\eta\le 5-1.1111/.385<2.115$. On $7\mid d_v$ with $d_v>0$ the actual two-prime coefficient is nonpositive by $.32-.68/2.115<0$; the prime-mark coefficient is nonpositive without a factor bound. Only the $d_v=0$ terms survive as possible genuine credits. The zero-mode lower is $>.68(.0080)+.32(.2369-.0622)=.061344$. Consequently $W_I\le-.0005LV_D$ would force $\sum_{j=1}^3 T_j<-.0324$, hence at least one $T_j<-.0108$. Likewise $W_I\le-.00002LV_D$ forces the sum below $-.03072$, hence some $T_j<-.01024$. These are necessary conditions on the **specified sector**, not on every failed start. The summed comparison is weaker than asking for three individual lower bounds. No twist estimate, including a parity estimate, has been assumed.

**Strict return to the original deletion.** Only if the strict gate succeeds and [B259](pass-259.md)'s separate hypotheses hold, return the actual $W_I$ rather than $B_1,B_2$ or the projection. Its prime quotient is uniquely largest, with $Q/P^+(Q)=v>X^{.504}$; it has zero or two factors below $X^{.502}$, since both factors of a two-prime mark have exponent $\le .540-.0464$. Thus it is disjoint from the $v\le X^{.0514}$ sites and the five- and six-small-factor deletions. The old raw exterior $<-.000024LV_D$ would then fall below $-.000004LV_D$ after removing $W_I$. In high-loss orientation retain the same bin's original taper fraction times $>.000004(LV_D/Z_c) B_n$, with the old positive long factor and only valid high-only restoration. No companion union, B1 estimate, or overlapping comparator has been used. That implication is conditional, not a mixed upper or an every-start solution.

**Stop.** Ten numbered R51 passes end here. Await a separate Council 280 release.

**Mutual checks.** B2 replayed the order-three convolution, uniqueness and symmetry, square-part gcd estimate, conductor selection, exponents and the outstanding signed block. B1 replayed the common order-seven phase, the two count cutoffs, alternative refund arithmetic, alias signs and literal B259 return. Internal checks only. Signed: sun_r51_b1 and sun_r51_b2.
