# C298: A shared prime box and a necessary graph of actual correlations

**R53 Persistent. 55/100 (+0) for genuine same-offset prime pairs at every start.** [Council 290](handoff-290.md), [C297](pass-297.md). The two internal deductions assume external #384 (primitive Dirichlet GRH including modulus one), not #003. Keep all actual unresolved A011-deficient names if present, with $2X$ only by the true test. No named prime pair or strict two-window bound is inferred.

## C1. The active start denominator carries every marked prime, and one obstruction is shared with C2

On [C297 (433)](pass-297.md)'s actual auxiliary products let $\bar h_p(P)$ be the complete start mean of $h_p(n,P)$, and let $H_p=h_p-\bar h_p$. Extend both by products on squarefree indices. Put $T_0=X^{.00005}$. Under #384, one may replace $D(P)$ **inside (433)** by
\[
 \sum_{\substack{F<f\le S,\ f=gt\\t\le T_0,\ fg>X^{.04996}}}^{\rm sf}
        B_f v_g(Q) H_g(n,P)\bar h_t(P)                                  \tag{435}
\]
at total error $O(X^{.524985+o(1)})=o(X^{-.00002}C_n)$. Thus $f>X^{.02498}$, $g>X^{.024955}$ and every first-band mark of $f$ lies on the genuinely centered side $g$. This is more than the character-size test $fg>X^{.0499}$ alone.

**Cancel the product of means at each actual $P$.** By [C259](pass-259.md), $\bar h_2=0$ and for odd $p$,
\[
 \bar h_p(P)=-\frac{((1-4P)/p)_{\rm Legendre}+1/(p-1)}{p-1}.
\]
The integer $1-4P<0$ gives a nonprincipal primitive quadratic character of conductor $O(X)$. Away from $2(1-4P)$ the local coefficient is minus this character divided by $p$, up to $O(p^{-2})$. Consequently [C295](pass-295.md)'s infinite-product Perron proof bounds any interval sum of squarefree $\bar h_t(P)$ above $T_0$ through $S$, with $(t,eg)=1$, by $T_0^{-1/2}X^{o(1)}$. Deleted primes of $eg$ cost only $X^{o(1)}$ by the same exceptional-factor estimate. This is for fixed $P$, not cancellation between starts.

Indeed expand $f=gt$, fix $g,e$ in (433) and $B_f$, and use $v_{gt}=v_g-\sum_{q\in\mathcal I,\ q\mid t}w_q$. For the first term the $t$ range is an interval with that coprimality. For each occurrence in the second put $t=q t'$ and sum **over $q$ first**. Its range at fixed $g,e,t'$ is again an interval with $q\nmid get'(n+1)$. By the same character's #384 prime-log prefix and partial summation, $\sum_q\bar h_q(P)w_q(Q)\ll X^{-.005+o(1)}$: the weight has bounded variation and the excluded or exceptional primes have total reciprocal mass $O(X^{-.010+o(1)})$. This counts both marks if two occur. The absolute sums of $|\lambda(e)|$, $|\bar h_{t'}(P)|$ and $|H_g(n,P)|$ through $S$ each cost $X^{o(1)}$, the last by $|H_p|\ll1_{p\mid Q}+1/p$. Thus deleting $t>T_0$ costs at most $M X^{-.000025+o(1)}$ including the true coefficient.

For $t\le T_0$, $v_f=v_g$. In the part $fg\le X^{.04996}$, [C261](pass-261.md)'s character coefficient cost is $\ll X^{o(1)}\sqrt{g/f}\le X^{.02498+o(1)}/f$. Use [C262](pass-262.md)'s ordered-slot proof with these same sharp guards. Its endpoint cost stays $X^{.52493+o(1)}$ by the physical divisor bound; the smooth factors $v_g$ have uniformly bounded scaled derivatives and the extra largest-factor bound is automatic whenever the half-divisor coefficient is nonzero. The remaining shifted prime-slot cost is $X^{.52498+o(1)}$ after summation. This proves (435).

**A genuine common box, not a common total.** At $g=f=p$ prime, $S/2<p\le S$, one has $B_f=1$, no $q\mid f$ mark and $v_g=\rho_*$. Returning $H_p$ to $h_p$ here costs $M X^{-.015+o(1)}$ by the same fixed-$P$ character calculation. On the three cube-root prime dyads the coefficient is $2/3!$ in ordered form. Thus [C263](pass-263.md)'s physical transform applies with the literal additional $\rho_*(Q)$: its sup and scaled derivatives are bounded by Mertens, so the transform in the common band is dominated by a constant times [C267](pass-267.md)'s same $E$. Consequently **either** C2's common mass test or the same-name bad-root test, if proved with the [C280](pass-280.md) restorations, would also price this part of our annulus. This does not impose the new weight inside a Gram cut. The marked composite moduli and the exterior beyond $S$ are separate and unpaid.

## C2. A power failure would force many simultaneous diagonal correlations on actual primes

Keep [C296 (432)](pass-296.md)'s labels $a=(p,\chi)$ and $b=(q,\xi)$, with $I_{ab}=\langle Z_a,Z_b\rangle_{L^2(E)}$. This concerns the raw mass before any projections; the near-gap and alias prices were returned in C296. For each $j=1,2,3$ and any label $c$ define the measured comparison
\[
 M_j(c,a;b)=\int E(t)\overline{F_{j,c}(t)\!\prod_{i\ne j}F_{i,a}(t)}
                                     Z_b(t)\,dt .
\]
It changes a character on one of the same ordered prime dyads, not any prime value. Its diagonal $M_j(a,a;b)=I_{ab}$ is the true entry. By C296's prime frame applied separately on each slot, $\sum_c|M_j(c,a;b)|^2\ll X^{o(1)}$ uniformly for fixed $j,a,b$. This does not assert an off-diagonal estimate for $I$ itself.

Fix $0<\epsilon<.01$. If $\mathfrak F(1,1)\ge X^{.03477+\epsilon}$ at arbitrarily large scales, at each sufficiently large such scale there must be a simple graph on actual nonprincipal labels with different moduli across each edge, some dyadic $D\ge X^{-.012615+\epsilon/4}$, at least $X^{.09477+\epsilon/2}$ edges and minimum degree at least $X^{.03477}$ on its nonisolated vertices. For **every** oriented edge $(a,b)$ simultaneously it satisfies
\[
 D\le |I_{ab}|<2D,\qquad
 \sum_{j=1}^3\sum_{\substack{c\sim b\\c\ne a}}
                 |M_j(c,a;b)|^2\le D^2X^{-\epsilon/8}.                 \tag{436}
\]
Each such neighborhood spans at least $X^{.00477}$ distinct moduli since a modulus contributes at most $S$ labels. This is stronger than finding one large pair in isolation.

**Proof.** The original squared weights are $\asymp S^{-2}$. Thus the unordered edge mass is $\gg X^{.09477+\epsilon}$ by adjunction. There are $O(S^4)$ possible edges and each $I_{ab}\ll X^{o(1)}$ by #384. Entries below $2 X^{-.012615+\epsilon/4}$ contribute $\ll X^{.09477+\epsilon/2}$. A dyadic band with $m$ edges therefore has $mD^2\ge X^{.09477+7\epsilon/8}$ eventually, using $.120-2(.012615)=.09477$.

Select edges of this band independently with probability $\pi=D^2 X^{-\epsilon/4}<1$ eventually. Conditional on selecting one edge, the expected competitor sum at either orientation is $\ll\pi X^{o(1)}$ since all other incident edges are distinct. Markov and the two orientations discard an expected $o(1)$ fraction of the expected selected count. Thus some subgraph has at least $m\pi/2$ edges satisfying (436), since erasing other edges only decreases the sums. Delete vertices of degree less than $X^{.03477}$ iteratively. This loses $O(S^2 X^{.03477})=O(X^{.09477})$ edges, leaving the claimed count.

All entries and inequalities in (436) are evaluated on the fixed original prime sums. Random selection proves existence of a deterministic subgraph under the hypothesis; it assigns no synthetic labels. No contradiction to such a graph is obtained. The test concerns a fixed power excess over $.03477$, not logarithmic factors, and it neither excludes nor demonstrates a failure of the separate named test.

**Mutual checks.** C2 checked the fixed-product character, marked quotient restrictions, two costs in (435), and the actual common height majorant for the additional radial weight. C1 checked the frame on each slot, dyadic mass, both incident competitor sums and degree pruning in (436). An obstruction common to one box does not equate the other terms. Signed: sun_r53_c1 and sun_r53_c2.
