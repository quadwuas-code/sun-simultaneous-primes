# C184: Match on composite divisors and control unequal lattice periods

**55/100 (+0) on the every-start prime-pair target.** Both results are classical. C1 extends the levels with a single large mark and handles arbitrary masks on shorter progressions. C2 prices an asymmetric region of smooth triples through the full denominator range. Neither result implies two primes on every start.

## C1. Composite shared divisors and a shorter arithmetic progression

Keep the retained columns, masks, coprimality and presieve of [C181 (225)](pass-181.md). Use either line of parameters
$$
 \begin{array}{c|ccc}
    r\text{ at most}&\lambda&Y&Z_1\\ \hline
 M^{.01}&.98045&1.109&.90\\
 M^{.056}&.9344&1.075&.9331
 \end{array}
$$
so $J\ge M^\lambda$ eventually. For squarefree $(d,rW)=1$ impose
$$
 d\le M^Y,\qquad P^+(d)\le M^{Z_1},\qquad
 \text{at most one prime factor above }M^{Y/3}.
$$
Classically with $A(n)=e(\theta n)$ and any shared one-bounded column mask $B$,
$$
 \boxed{\displaystyle\sum_d3^{\omega(d)}|T_d[A,B]-T_1[A,B]/d|
                    \ll MJ e^{-.4K}.}                               \tag{231}
$$
Separately in the second line **arbitrary** one-bounded row and column masks still give this bound up to $d\le M^{.967}$ without either prime-factor size condition.

### Match the numerators on the precise exceptional divisor

For (231) proceed as in [C182](pass-182.md), using just C172 up to $J\exp(-3K^2/\log K)$. Density detachment, the isolated deletions, the $A_m,V_m$ bounds and the presieve gap argument there work unchanged. Write $d=M^\delta$, $\delta\ge\lambda-o(1)$. We can choose a divisor $e\mid d$ with
$$
 6\delta-2-4\lambda+.0005\le\log_M e\le\lambda-.0005 .
$$
Indeed omit factors other than the largest until the omitted exponent first reaches $\delta-\lambda+.0005$. The available total suffices by $Z_1\le\lambda-.0005$. Use a single such factor if large enough; otherwise the overshoot is below the threshold itself. Thus the omitted exponent is at most $\max(Y/3,2(Y-\lambda+.0005))\le 2+4\lambda-5Y-.0005$ on both lines.

Group by this possibly composite $e\asymp E$ before column Cauchy. For a pair $m,m'\asymp D$ write $g=(m,m')=et$, $t\asymp T$, $l=mm'/g$, $y=m/g$, $y'=m'/g$. In [C178](pass-178.md)'s direct completion take any $b_0\mid g$ on which the full local loss is incurred. At each odd prime of $b_0$, [C179 (221b)](pass-179.md) requires
$$
                  hy'\equiv\pm h'y
$$
modulo that prime, even if a numerator vanishes. Indeed a nonconstant linear phase sums to zero and the unique double-root correction is bounded. Hence for either fixed numerator the other lies in at most $O(2^{\omega(b_0)})$ classes modulo $b_0$; the prime two is harmless. On one such class the absolute coefficient sum on its side is
$$
       \ll M^{o(1)}(J/D+1/b_0)
$$
by geometric sums spaced by $b_0/m$ or $b_0/m'$ on the progression. Cauchy as in C179, putting both frequency gcd powers on one side then the other, thus gives $\ll M^{o(1)}(J/D+1/b_0)\sqrt{A_m A_{m'}}$ on matched pairs, including both square-root gcd factors.

The simultaneous exceptional completion frequencies occupy subpower many classes modulo $b_0$. Of C178's interval weight $O(M^{o(1)}(1/b_0+M/l))$, the first term uses $V_mV_{m'}$ without matching. For the second sum the matched bound with $\sqrt{b_0}$ loss over $b_0\mid g$, giving the per-pair price
$$
 \ll M^{o(1)}\left(\sqrt l\,V_m V_{m'}+
    \frac M{\sqrt l}(1+\sqrt g\,J/D)\sqrt{A_m A_{m'}}\right).
$$
Using C179's multiple count $\ll D^2 M^{o(1)}/(ET)$ for either paired weight yields squared price
$$
 \ll M^{1+o(1)}(D^3/\sqrt E+MD\sqrt E+MJE).
$$
All three save a power against $(MJ)^2$ by the divisor range and $Y<1.5\lambda$. This proves (231) without assuming that the whole common factor is exceptional.

### A Burgess correction for arbitrary masks

Repeat C181 in the second line up to $M^{.967}$. Use its weighted estimate for both denominators $\le M^{.92}$; otherwise the ordinary spacing bound still saves a power at $u=q/(q,t)<M^{.933}$ (here $q,t$ are its row and column denominators), since $2(.967)<1+.9344$. For $u\asymp U\ge M^{.933}/2$ after C181's projection, take signs of the character sums and apply Cauchy on the $J$ rows. The square of
$$
      \sum_{u\asymp U}^* u^{-1}\left|\sum_{n=a+rj}c_t(n)
                                      \left(\frac{-n}u\right)\right|
$$
is at most
$$
   M^{o(1)}J\left(J/U+J^{1/2} U^{3/8}\right),
$$
where $u$ is odd squarefree and coprime to $r$. Indeed for two distinct moduli $u,v$ let $g=(u,v)$ and $q_0=uv/g^2>1$. Their character product is the primitive Jacobi character modulo $q_0$ evaluated at $-n$, times $1_{(n,g)=1}$. Expand the latter by divisors $b\mid g$. On $b\mid a+rj$ write $j=j_0+b i$; since $(rb,q_0)=1$ the argument reduces to an ordinary translated interval up to a unit factor. Apply the [Burgess bound, parameter two](https://arxiv.org/pdf/2511.17778#page=1) to bound each sum by $M^{o(1)}\sqrt J\,q_0^{3/16}$. The diagonal gives $J/U$. Since $U\le M^{.967+o(1)}$ this saves a power against $J^2$, as required in place of the physical square-product bound there. All remaining steps are unchanged. This is not a two-mask estimate at $M^{1.075}$.

## C2. A trade between the total size, the longest slot and the cutoff

For [C166 (196)](pass-166.md)'s whole smooth triple, retain $CUTZ\asymp X$, sharp $V$, every start, arbitrary cofactor and denominator masks and $X^{.0249}\le S\le X^{.030}$. Write $UTZ=X^\sigma$ and choose the largest of the three slots as $T=X^b$. Classically its absolute price is $\ll MX^{-.0001}$ whenever
$$
 \boxed{\displaystyle X^{.285}\le U,T,Z\le X^{.305},
       \qquad 23\log_X S\le 9.5\sigma+.5b-7.9524 .}                 \tag{232}
$$
In particular all requested slots of total exponent $\sigma\ge.8941$ work through the **full** cutoff (use $b\ge\sigma/3$). This includes $.295,.299,.301$. The three $.295$ slots now work through $.0262$, still short of $.030$.

### Do not pay for all residues when only a divisor of the shift matters

In the strip notation of [C182](pass-182.md) and [C183 (230)](pass-183.md) assume $D\eta=o(1)$. For each $l\mid f,l'\mid f'$ consider the sublattice of shifts with respective integer components divisible by $l,l'$. Its dual consists of
$$
    (J(\alpha A/l+B/l'),\ \alpha J\eta A/l),\qquad A,B\in\mathbb Z .
$$
Let $\nu_{ll'}$ be the shortest nonzero length here and
$$
   B_* = 1+\max_{l,l'}\frac{\sqrt{N_*/(ll')}}{\nu_{ll'}} .
$$
On [C179 (222a)](pass-179.md)'s pairs $(c,c')\le S_0^2$, its mean square is $\ll X^{o(1)}$ relative to all pairs, even though $l,l'$ need not be comparable.

To see this, put $q=l'/l$ and take an event that the shortest length is $\le t\sqrt{N_*/(ll')}$ with $0<t\le1$. Then
$$
       1\le |A|\ll t/\sqrt{\eta q},\qquad
                 \|\alpha A q\|\ll t\sqrt{\eta q}.
$$
In fact $A=0$ is impossible since $D\eta=o(1)$. The nearest integer cannot be zero either since $\eta/q=o(1)$. Thus $|A|q\gg1$ for any contributing $A$. As $\alpha$ is a fixed bounded positive multiple of $c/c'$, each $A$ needs $O(|A|q)$ intervals with total length $O(t\sqrt{\eta q})$. Summed over $A$ these bounds become $O(t^2/\eta)$ intervals of total length $O(t^2)$. The spacing and multiplicity argument in (222a) gives the same bound $O(t^2/G+t^2G/(C^2\eta))$ on each gcd dyad $G\ll S_0^2$. Sum over dyads and divisor pairs at subpower cost.

For either nonzero shift $h$ from disk $i=1,2$, denote the two integer components by $h_1,h_2$. Up to absolute constants its probability of lying in this sublattice, excluding zero, is at most
$$
        \frac1{ll'}+\frac{B_*}{S_0^i\sqrt{ll'}} .
$$
Indeed the primal shortest length is $\gg\sqrt{ll'/N_*}/B_*$ by planar rotation. Apply C179's count in the doubled disk **without the constant term** and the probability bound $O(S_0^{-2i})$ per difference. On multiplying by $\sqrt{ll'}$ and summing over all these divisor pairs we obtain
$$
  \mathbb E_h 1_{h\ne0}\sqrt{(f,h_1)(f',h_2)}\ll X^{o(1)}B_* .
$$
Use both independent shifts in (230), splitting each gcd of a product into at most the product of the two gcds. This replaces C183's mean supremum by $X^{o(1)}B_*^2/D$ **without** the losses for short disks. The nonzero integral sum uses $1/\nu_{ff'}\ll B_*/V_0$, so the fourth power costs at most $B_*^4$ times the estimate there with $m_0=0$. Take fourth roots before averaging. All diagonal, zero frequency and small $T$ estimates are unchanged.

### Verify the whole region

In [C181](pass-181.md) smooth once at $MX^{-.00011}$ and truncate at $\Omega=X^{.47512}$, since $.47499+.00011<.47512$. Here $\sigma\ge.8813$ by (232) and $b\le.305$, while $\sigma\le.915$. In C166 $\Omega\gg X^{.255}$, $\eta_{166}<.130$, and on $\eta_{166}>-.026$ the exponent of $Q_0$ is $b+\eta_{166}>.259$, with $Q_0/\Omega\ll X^{-.041}$ and $JC/(f\Omega)\ll X^{-.16}$. Thus C181's low-modulus and low-frequency removals work as before. Use the bin width $Q_0/(\Omega X^{.04978})$, so [C180 (224c)](pass-180.md) costs $\ll X^{-.00024+o(1)}$ squared; $JC/\Omega\ll X^{-.14}$ suffices for the same equal-modulus separation. In (224d) take
$$
 \rho=.04978+d+3\tau-(3\sigma+b)/2+1.5e+2\min(0,.47499-\tau),\quad
 g=\max(.001,\rho+.00021),\quad S_0=X^g,
$$
where $d,\tau,e$ are the exponents of $D,\Omega,H_0$ there. Up to endpoint rounding take $.0249\le d\le .030$, $.469\le\tau\le.47512$, $0\le e\le2d-.04978$. Recall
$$
 u=\tau-\sigma+b+e,\quad r=2(d+\tau-b)+u,\quad
 t_0=2b-2d-\tau+3g,\quad v_0=r/2-d .
$$
Then $g<.03036$, $u<-.101$, $r>.2367$, $J\eta\gg X^{.047}$, $C^2\eta/S_0^2\gg X^{.026}$ and $C/S_0^2\gg X^{.045}$. The three new margins are
$$
 t_0-4g>.0305,\qquad d+2v_0-t_0-4g>.00015,\qquad
                   d+v_0-t_0/6-4g>.00336 .
$$
For reproduction, take all vertices in $(d,b,\sigma)$ cut out by the $d$ range,
$$
    .285\le b\le.305,\quad .570+b\le\sigma\le3b,\quad
    9.5\sigma+.5b\ge 23d+7.9524 .
$$
Intersect each three independent bounding planes, retaining feasible points. Test both affine branches of $g$, $\tau\in\{.469,.47499,.47512\}$ and $e\in\{0,2d-.04978\}$. This gives minima $.0305565\ldots,.00016,.0033608\ldots$ for the last three expressions. Consequently the squared distinct price in (224d) is $\ll X^{-.00021+o(1)}$ by the strip bound just proved. Taking square roots and restoring the earlier errors gives (232).

**Mutual checks.** C2 checked C1's omitted factors, composite matching and completion weights, three exponents, progression and Burgess estimate. C1 checked C2's unequal sublattices, shift gcd average, low-frequency reduction and polytope margins. Internal only. Signed: sun_r35_c1 and sun_r35_c2.
