# B142: Price heavy pairs and commute quadratic lifts

**R27. 45/100 (+0).** B1 prices a second region of the six-factor obstruction on every input. B2 treats a third layer on the progression selected by the sparse exceptional set. Neither is a prime-pair guarantee for all starts.

## B1. Four small marks price the complementary heavy pair on every start

Use [B141](pass-141.md)'s original $C_6(Y)$ with the same $a=.06$, $b=.499$, ordering the log exponents $x_1<\cdots<x_6$ and writing $t_i=x_1+\cdots+x_i$. Then on every sufficiently large $n$,
$$
  W_Y^{-1}\sum_{k\in C_6(Y),\ t_4\le T}w_6(k)
    < \begin{cases}
        .0212&T=.518,\\
        .0276&T=.520,\\
        .0678&T=.529.
      \end{cases}
$$
No central-divisor deletion or exceptional-kernel hypothesis. The tail $t_4\le T$ corresponds to $x_5+x_6\ge \log_nQ-T$. Unlike a count of unweighted rows, the price is quadratic in $T-.503$ near the lower endpoint.

**Marked upper.** With $t=t_4$, the original weight satisfies
$$
 w_6\le \left(3-\frac{\log_n Q-t}{b}\right)_+
       =\frac{(t-.503)_+}{b}+o(1)
$$
uniformly. Use the [B141](pass-141.md) integer square with **four** marked primes of product $n^t$, sifting $Q$ below $Y$ and $P$ through $n^r$, $r=(1-t)/2$ with a fixed slack taken to zero after the limit. Marks can now lie below the radius, so omit all four from the square: each is already constrained to a reduced root. Their omission changes the survival product by $1+o(1)$ since each exceeds $Y$. Grouped errors still save a power. The local mark density is at most $2^4$ divided by the product. The multiplier is at most $1/(r-2a)$ in units $W_Y$: in the independent forbidden-prime product, the union log size is bounded by the sum of the $P$-only and $Q$-only log sizes. Conditional on the latter, say $A$, the former fits with probability at least $e^{-\gamma}(r-A)_+/r+o(1)$ by the canonical comparison. Use $\mathbb E A\le 2a+o(1)$ and the same survival factor as B141. These bounds also pay the uniform weight error.

For two pairs of marked exponents of sums $v,w=t-v$, the first pair has both members above $c(w)=\max(a,.210-w)$ by the **original** triple condition, and similarly for the second. The harmonic integral on a pair thus gives
$$
 J(v,w)=\frac2v\,[\log((v-c(w))/c(w))]_+ ,
 \qquad v,w\ge .132 .
$$
Both sums exceed $.132$. We can discard crossing inequalities for an upper. Sum symmetrically over the labels and divide by $4!$, since the actual four least primes qualify in every labeling. Replacing the prime sums by Mertens integrals as in [B031](pass-031.md) gives the limsup upper
$$
 \frac{2}{3b}\int_{.503}^{T}
    \frac{t-.503}{(.76-t)/2}
       \int_{.132}^{t-.132}J(v,t-v)J(t-v,v)\,dv\,dt .
$$
For reproduction divide the outer interval into 300 equal cells $[l,u]$. Extend the inner interval through $u-.132$ and split into 400 equal cells $[s,h]$. On each rectangle take $v\in[s,h]$, $w\in[\max(.132,l-h),u-s]$, using the lower endpoints in the prefactors $2/v,2/w$ and the upper ones in both logarithms and in the arguments of $c$. Use $u$ in the outer denominator, integrating the linear numerator exactly. B141's 16-term rational logarithm upper gives respectively $<.02113,.02746,.06771$. All logarithm arguments here exceed one (the same upper works when clipped at one).

**A combined reduction.** Keep only sites in the original set satisfying
$$
                .0601<x_1<.320,\qquad t_4>.518,\qquad t_5>1.004 .
$$
The full weighted cost of discarded sites is below $.0534W_Y$. Indeed B141 pays $.0170$ for the high least factor, and the first bound above pays $.0212$. For the low least factor use the [B031](pass-031.md) actual-prime square with one mark and log-base-$n$ radius $(.499-.0601)/2$; Markov on the $Q$ auxiliary product gives the upper
$2\log(.0601/.06)/(1-.24/(.499-.0601))<.00736$.
Finally $t_5\le1.004$ forces $w_6\le .002/b+o(1)$. The same square without marks gives cost $\le .002/[b(1-.24/.499)]+o(1)<.00773$. These are union uppers, not an assumption of disjointness.

Hence the [140 handoff](handoff-140.md)'s original far test follows if its unchanged double limit is $\le .0186$ **on the kept sites**, still keeping the pair and triple restrictions. Conversely, as a necessary obstruction to an adequate five-factor supply, along any sequence with $|\mathcal U_5(Y)|\le .0001W_Y$, these kept sites would have to supply $>.0192W_Y$ in weight before the central cut, by the handoff's $.0729$ inequality. We have not bounded that interior contribution by $.0186$ or found a universal five-factor result.

## B2. A third layer from commuting quadratic permutations

Retain [B141 (B)](pass-141.md)'s physical set $E$, selected progression $z=z_0+d_0Mt$, both signs, all marks and its notation. Write $C_0=mM/d_0$ (not the exponent in the original cutoff). Then its estimate holds, on the **same** progression, for the enlarged list
$$
 \boxed{\quad p\mid q,\qquad q_{\rm in}\mid d_0 M C_0^2,\qquad
                                      q/q_{\rm in}\le R_+ .\quad}       \tag{B}
$$
Here $M\mid C_0$ and they have the same prime support. This includes genuinely quadratic lift averages. The list fits the same clipping comparison, since $d_0 M C_0^2=R_+^{o(1)}$. As in B141 the conclusion reduces the original full trace, and is not a separate clipping of each adaptive sublist at $R$.

### Lift the critical residues until the derivative is a unit

Fix $j_0\bmod M$, let $\beta=(2b+2mj_0)/d_0$ and put $D=(\beta,C_0)$. This gcd does not depend on the lift of $j_0$ since the derivative changes by a multiple of $2C_0$. Average over the $D$ lifts $j_1\bmod MD$ of $j_0$, fixing $t=t_0+D^2v$ temporarily. Put
$$
 A=C_0/D,\qquad B=(2b+2mj_1)/(d_0D),\qquad d=d_0D .
$$
Then $(B,A)=1$. Writing $j=j_1+MDi$ the internal linear input above its base residue modulo $MD$ sees $i+dv$, while the quadratic input above its base residue modulo $d_0MD^2$ sees
$$
                          v+Bi+C_0 i^2 \pmod {A^2}.
$$
Use as origins the corresponding arguments at $i=v=0$; the displayed identity follows by direct expansion. Some coordinates may disappear entirely when $D$ contains the full local power of $C_0$. In particular no invertible derivative modulo two was assumed before this split. The density price in B141's exterior estimate is $D^{2\sigma}$, with the usual additional $p^\sigma$ at a pinned exterior mark. Its squared mean over $j_0$ is $L^{O(1)}$ by B141's divisor argument with $4\sigma$: for each $\ell^s\mid C_0$ the divisibility probability is $\le2/\ell^s$, also when $v_\ell(C_0)>v_\ell(M)$ since $j_0$ may equivalently be sampled modulo $C_0$.

### Separate all internal phases at once

On the lift space $\mathbb Z/A^2$ with uniform probability define
$$
      \pi_v(u)=v+B(u-dv)+C_0(u-dv)^2,\qquad
                P_v V=V\circ\pi_v .
$$
Each $P_v$ is unitary: the difference quotient is a unit at every prime of $A$. The operators $P_v P_0^{-1}$ commute. Indeed their substitution maps $\pi_0^{-1}\pi_v$ are
$$
 u\longmapsto u+(B^{-1}-d)v
       -C_0 B^{-1}\big(2B^{-1}uv+(B^{-2}-2dB^{-1})v^2\big)
                        \pmod {A^2}.
$$
This uses $A^2\mid C_0^2$. In either composition the only mixed correction is the same constant times the product of the two parameters. The trivial space at $A=1$ needs no inverses.

Consequently for any two internal functions $U,V$,
$$
 \mathbb E_i U(i+dv)V(v+Bi+C_0i^2)
             =\sum_s \varepsilon_s(v) U_s V_s,\qquad |\varepsilon_s(v)|=1,
$$
where each coefficient map is linear and preserves the squared norm summed over $s$. Indeed set $u=i+dv$, expand $P_0V$ in a common orthonormal eigenbasis and $U$ in the conjugate basis. This identity also holds with the exterior coordinates as parameters. Unlike a triangle inequality on lift frequencies it has **no** cost exponential in the number of internal primes.

Apply B141's exterior estimate to each $U_s,V_s$, ignoring the phase after taking absolute values. Cauchy over $s$ uses the two unchanged norms. At each $j_1,t_0$ the output norm is $\ll L^{O(1)}B_c$ by the full internal restriction at modulus $d_0MD^2$ and Parseval in the lift. Summing squares over exterior marks first at these common data costs just the same $O(\log R_+)$ multiplicity as in B141, including the pinned first-power average. Interior marking subtracts one coordinate mean as there. For the linear side average out unused digits; at fixed $j_0,t_0$ the mean of squared norms over the $D$ lifts $j_1$ is bounded by the squared norm at $z_0+j_0\bmod M$, since $z_0+d_0Mt_0+j_1$ runs uniformly over those lifts modulo $MD$. Thus this step does not incur a separate loss from fixing a high linear class. Cauchy in $j_0$ pays $D^{2\sigma}$ as above. An interior pinned mark has unit derivative there and does not change the linear average because $F-F_p$ ignores it.

The same reciprocal-square and interior-mark bounds as in B141 give $\ll\delta y^{-1/2+o(1)}\mathcal B$. This is still an adaptive estimate. Above the displayed cutoff the commutator need not vanish; the remaining denominator powers are not excluded by their rarity.

**Mutual checks.** B2 checked the marked root density, omitted sieve factors, symmetric simplex, directed logarithm sums and remaining budget. B1 checked the derivative scaling, quadratic permutation commutators, norm identities and averaging over lifts. Internal checks only. Signed: sun_r27_b1 and sun_r27_b2.
