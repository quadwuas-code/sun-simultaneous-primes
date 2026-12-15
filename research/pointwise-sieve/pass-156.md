# B156: Fill the #003 cores and let the reflected tests vary by row cells

**R30 Persistent. Team B 45/100 (+0) on the two-prime target.** The missing rational cores of the original B155 line now cost a vanishing relative error. The reflected sign admits start-dependent choices on locally predictable families. Neither the full four-factor bound nor the unrestricted start-dependent maximum is proved.

## B1. A short factor pays the coherent cores in full

With [B155 (14)](pass-155.md)'s original external [#003 strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L22) only, not #384 and not locally replayed, keep the actual $F,G^\dagger$ and put $v=n^2(\alpha-a/q)$. On **every** sufficiently large start we get
$$
 \boxed{\displaystyle\int_{\mathfrak K}F\overline{G^\dagger}=o(W_A),\qquad
 \mathfrak K=\bigcup_{n^{.165}<q\le n^{.184}}\ \bigcup_{a\bmod q}^*\{|v|\le n^{.002}\}.}       \tag{16}
$$
Thus (14)'s #003 line holds with **no holes**. This prices the requested cores, not the $.0281$ signed complement.

Let $q\asymp D$ be any dyad therein and $B=n^{.002}$. For B155's error $E$ we improve (15) to
$$
 \sum_{q\asymp D}\sum_a^*\int_{|v|\le B}|E(a,v)|^2\,dv
       \ll D^2 n^{3.5-.060+o(1)}B .                                  \tag{17}
$$
As in (15), it suffices to save $n^{-.030+o(1)}$ in the Euclidean norm over $(q,a)$ at each multiplicative height $|t|\le n^{50}$ before the sharp-cutoff kernel. Indeed the two Plancherel steps apply componentwise, and the nonstationary tail uses the norm triangle inequality. The dyadic boxes, labelings and separated weights are as in [B152 (9)](pass-152.md).

Any mark $d>1$ saves $d^{-7/8}\le n^{-.070}$ before lifting, and any tied block of length $M$ and multiplicity $j\ge2$ saves $M^{1-7j/8}\ll n^{-.060}$ by the trivial bound. The unmarked principal error has coefficient $\mu(q)/\varphi(q)$, so its squared coefficient summed over $(q,a)$ costs $n^{o(1)}$ instead of $D^2$. All meet (17).

In the remaining untied nonprincipal product choose the **shortest** of the four prime intervals, of scale $M=n^m$ with $.08-o(1)\le m\le .5+o(1)$. Let $S_\chi$ be its prime polynomial at the fixed height, with bounded coefficients independent of $q$. For this one factor we claim
$$
 \sum_{q\asymp D}\frac1{\varphi(q)}\sum_{\chi\bmod q}
   |\tau_q(\chi)|^2 |S_\chi|^2
 \ll n^{o(1)}(M+D^2)M\le D^2 M^{7/4}n^{-.060+o(1)},
$$
where $\tau_q$ is the ordinary Gauss sum. The left is the precise squared norm after the unit-phase expansion by character orthogonality. Indeed a character induced by a primitive one of conductor $f\mid q$ has $|\tau_q|\le\sqrt f$ by inclusion-exclusion on the primes of $q/f$ and complete periods. Removing primes dividing $q$ changes each primitive polynomial by $O(\log n)$, whose squared cost is $D^2n^{o(1)}$. Each primitive polynomial repeats $O(D/f)$ times with weight $\ll n^{o(1)}f/D$. For primitive characters at $f$ expand by their Gauss sums and use orthogonality over all characters: the squared sum is at most $\varphi(f)/f$ times the squared sum of the same polynomial at reduced additive frequencies modulo $f$. Distinct reduced fractions up to $2D$ have spacing $\gg D^{-2}$, so the additive Gram matrix on the interval has absolute row sums $O(M+D^2\log(2D))$ by geometric summation. Duality proves the first inequality. For the second the ratios are $M^{1/4}/D^2$ and $M^{-3/4}$, both $\le n^{-.060+o(1)}$.

Use the individual #003 bound on the other three factors. This proves (17). By B155 section 2 the squared $G^\dagger$ integral on these dyads with measure $dv/n^2$ costs $D n^{o(1)}$, so Cauchy bounds the error by $n^{.75-.030+o(1)}D^{3/2}B^{1/2}\le n^{.997+o(1)}$. This includes the coherent offset term. The continuous-singleton terms use B155 section 3 at radius $B$ and [B153 (11)](pass-153.md)'s progression and last-mark evaluations at both denominator endpoints, permissible below the half level. Subtracting the identical main terms proves (16).

## B2. A row-dependent test with many progression cells

Keep [B155 (B)](pass-155.md)'s entire notation, hypotheses and blocks, including #003 but not #384. Fix $I=(0,H]$. The ratio $E(n;I,r,j)$ uses the **actual** same-offset two-prime denominator, full reflected sign and value one on a missing hit. In any retained block $\mathcal B$ take cells
$$
 C=\{n\in V:n\equiv a\bmod d\},\qquad
 V\subseteq\mathcal B\text{ an interval},\quad |V|\ge H d L^9 .
$$
Thus $d\le R^4$ eventually. In each cell choose its own list $\mathcal L_C$ of at most $K$ pairs $(r,j)$ with $r\mid d$, $r\le R$ and $((a+j)(a+j^2),r)=1$, where $K$ is fixed. Lists, moduli and cell boundaries may all be chosen after seeing the data. For disjoint cells, uniformly,
$$
 \boxed{\displaystyle
  \frac1U\sum_C\sum_{n\in C}\max_{(r,j)\in\mathcal L_C}E(n;I,r,j)=o_{\eta,K}(1).}       \tag{B}
$$
Take the empty maximum to be zero. In fact one may sum over overlapping cells with nonnegative **cell** weights $w_C$ multiplying the inner sums, provided $\sum_C w_C |C|\le U$. No bounded total number of cells is needed. For instance, a row can choose a different legal residue depending arbitrarily on its class modulo a period as large as $\lfloor R^4/(2L^9)\rfloor$, subject to $r$ dividing the chosen period. Shorter periods can be changed many times across the block.

### Localize before choosing the menus

It is enough to establish the uniform $o(1)$ mean of **one** prescribed legal ratio on each $C$. In B155 section 1 enlarge $V$ by $5H$, still inside the original enlarged block. The bad anchors in the enlargement and exceptional starts in $V$ are each $O(UW^{-c})$ for some fixed $c>0$, hence $o(|V|/d)$ even without distributing them by class, since $R^4=W^{o(1)}$. This holds simultaneously for all cells without summing exceptional sets.

Use B155 sections 2-3 with row interval $V$, shift step $d$ and $J=\lfloor L^8\rfloor$. The enlargement $4HdJ$ costs $O(|V|/L)$, and $dJ=o(H)$ on the offset side. The reflected lattice and the offset progressions have at least $X^{.04}$ terms. In [B154](pass-154.md)'s box take $t=dh$, $D=\operatorname{lcm}(2,2t-1,2t-2,2t)$, $T=\lfloor H/(100dD)\rfloor$. We still have $dD\le16d^4J^3\le R^{17}$ eventually, so $T\ge H/W^2$ and $TdD\le H$. In the shift moments of B154 the larger step changes only $\log d\le4L^{.110}$, still $o(J)$. All distinct-form sieve bounds, anchor estimates and periodic reductions therefore have the same uniform constants. In particular [B153](pass-153.md)'s sign still omits only the primes of $2r$, **not** those of $2d$, and the adaptive menus are not inserted inside any of the Cauchy steps.

After summing the legal lifts and aligning the row phase as in B155 section 4, the signed count has mean absolute value
$$
 o\!\left(\#\{\text{legal lifts modulo }d\}
                   \frac H d\left(\frac d{\varphi(d)L}\right)^2\right)
$$
on $C$. The [B125](pass-125.md) lower has the same scale times the local product with primes dividing $d$ omitted. The latter's log still has bounded first absolute moment: CRT rounding for the quadratic-character sum below $X^{.015}$ costs $O(dX^{.030}/|V|)=o(1)$ in mean square. Discard the small-product fraction as in B155, then send the product threshold to zero. This gives the required uniform one-test estimate. Sum over at most $K$ tests per cell and apply the cell budget to get (B).

### What an obstruction has to evade

If a selector chooses a bias at least a fixed $\delta>0$ on a positive fraction of the block, its witnesses cannot be predicted there by any bounded list on these cells. In each cell the relative frequency of any **one** eligible witnessing label among all starts of the cell is $o_\delta(1)$, by the one-test estimate and Markov. Thus even the best fixed-size list captures only a vanishing total fraction on a disjoint tiling. This does not control a selector dispersed over growing lists, and is not the council's full maximum.

**Mutual checks.** B2 checked the primitive conductor multiplicity and Gauss normalization, shortest-factor range, double Plancherel and progression endpoint subtraction. B1 checked the progression localization, ranges of all shifts, bad-anchor cost, uniform product normalization and menu budget. Internal checks only. Signed: sun_r30_b1 and sun_r30_b2.
