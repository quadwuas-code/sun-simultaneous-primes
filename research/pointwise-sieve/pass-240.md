# B240: Ratio conductors and bidirectional shared-prime asymptotics

**R46 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B239](pass-239.md). B1 is classical. B2 uses the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Remove entire ratio conductor classes and arbitrary local tests

Use the classical [B237](pass-237.md) triangular test, after reduction to $F_2$ but before edge cuts. Put $q_\rho=d/\operatorname{cond}(\rho)$ also for the **ratio** $\rho=\chi\bar\psi$. One may remove every edge with $q_\rho\ge Q=X^{.02035}R^{-4}$. On each remaining class $q_\rho=v$ choose **one** arbitrary divisor $u=u_v\mid d$ per block and remove edges whose local component $\rho_u$ is in any list of size
$$
                      \le \min(Y,[u,v])/Q,
$$
where brackets denote the least common multiple. The complementary local factors are free subject to the exact class. Writing $\mathcal E$ for this entire deletion,
$$
 \boxed{\displaystyle\sum_{r,d}\left|\sum_{(\chi,\psi)\in\mathcal E}
            b_\chi\overline{b_\psi} J_{\chi\psi}\right|
                          \ll \mathcal W X^{-.00004}.}                 \tag{130}
$$
This keeps the signs inside each block. It applies to **all** moduli. On [B238](pass-238.md)'s nonexceptional moduli one may next apply [B239](pass-239.md) to the graph left by (130): its proof starts with any subgraph. On the other moduli one can use (127), or omit those blocks for the original divisor application only. Neither (J) nor its dense remainder has been proved.

### Project the ratio by dilating the whole input

For $l\mid d$ let $U_l$ be the unit scalars equal to one modulo $d/l$. Replace $F_2(y)$ by $F_2(\eta y)$ for $\eta\in U_l$. Its triangular form becomes
$$
 \sum_{\chi,\psi} b_\chi\overline{b_\psi}J_{\chi\psi}\rho(\eta)
       =\sum_{w\bmod d}|\widehat F_2(w)|^2 V(\eta w),\qquad
 V(z)=Y^{-2}\left|\sum_{j=1}^Y e_d(jz)\right|^2
$$
by normalized additive Parseval. Averaging against the conjugate of any one character of $U_l$ projects to that local ratio; by positivity the absolute cost is bounded by the untwisted average. With $a=(w,l)$, $\eta w$ ranges uniformly over the residues equal to $w$ modulo $ad/l$ and units modulo $l/a$. Dropping this last restriction costs at most $X^{o(1)}$ in the upper bound. On the whole progression the $V$ average is $\ll Y^{-1}+a/l$: open the square and the two indices must agree modulo $l/a$.

Thus for a list of size $\le\min(Y,l)/Q$ the cost is
$$
 \ll X^{o(1)} Q^{-1}\sum_w (w,d)|\widehat F_2(w)|^2
 \le X^{o(1)} Q^{-1}\sum_{q_\chi<Q}q_\chi|b_\chi|^2.
$$
Indeed transforms of different characters are orthogonal on each additive gcd slice by unit dilations, and $\widehat\chi(w)$ can be nonzero only if $(w,d)\mid q_\chi$ by summing over any prime where the additive character is trivial. Use ordinary Parseval for the remaining mass.

For $v\ge Q$ use $u=1$ and its one available character. For every $v$ impose $q_\rho=v$ by Möbius inversion over $v\mid e\mid d$, demanding $\rho_e$ principal. Together with the chosen list on $u$ this gives at most that same list size on $l=[u,e]$, by compatibility on the overlap. Since $[u,v]\mid l$, the preceding estimate applies with only divisor losses. By B237's conductor tail summed dyadically, the total cost is
$$
 \ll (T/D)S_*^2\left[D+S_*^2(1/Q+1/(BP))\right]X^{o(1)},
$$
proving (130) since $D\ll X^{.6851}$, $S_*^2/Q\ll X^{.68505}R^4$, and $BP\ge Q$. If $Q\le1$ there are no retained characters to begin with.

## B2. Shared-prime links in both directions: an asymptotic for every admissible short shift

Use #003. Fix $0<\eta<.1$. For some $\xi=\xi(\eta)>0$, outside $O_\eta(X^{1-\xi})$ starts $X<n\le2X$ the following holds **simultaneously** for
$$
 X^{1/3+\eta}\le H\le X^{.49},\quad 0<|d|\le X^\xi,\quad
 (2d-1,4n+1)=1,\quad I\subseteq[H]\ \text{an interval}.
$$
Take integer shifts and lengths. Set
$$
 a=1-2d,\quad b=d(1-d),\quad P=n+k,\quad U=n+ak+b,\quad Q=n+k^2.
$$
Let $\nu_p$ count roots of $PUQ$ in $k\bmod p$, and $S_d(n;r)=\prod_p(1-\nu_p/p)(1-1/p)^{-3}\prod_{p\mid r}(1-\nu_p/p)^{-1}$. For any $r\le X^\xi$, $k\equiv c\bmod r$ with $(PUQ,r)=1$ on that class,
$$
 \boxed{\#\{k\in I:k\equiv c\ (r),\ k>X^\xi+1,\ P,U,Q\text{ prime}\}
  =\frac{|I| S_d(n;r)}{r(\log n)^3}+O_\eta(HX^{-3\xi}).}          \tag{B}
$$
Here $S_d(n;r)\gg 1/\log\log X$, so this gives an asymptotic on $|I|\ge HX^{-\xi/2}$.

Indeed $n'=n-2dk-d^2$, $k'=k+d$ satisfy $n'+k'=U$, $n'+(k')^2=Q$. We require $P,U,Q$, **not** a fourth prime $n-k$ (which equals $U$ at $d=1$). Both offsets are at least two and smaller than their respective starts, the three primes are distinct, and the other start is smaller for $d>0$, larger for $d<0$. One can keep $n'$ in the dyad by discarding $O(X^{.51})$ end starts for $\xi$ sufficiently small. The case $d=1$ gives the original triple and $d=-1$ its projected version, including [B236](pass-236.md)'s obstruction. But every retained $n$, even $2\bmod3$, admits an upward link: choose $d=(1-p)/2$ for an odd prime $p\ll\log X$ not dividing $4n+1$ (the product of all odd primes up to a sufficiently large constant times $\log X$ exceeds $4n+1$ by Chebyshev). There is **no** prescribed-start guarantee.

### The exact obstruction and model

Since $4b=1-a^2$, a common prime of $a,4n+1$ divides $U$ identically and is smaller than every $U$ in range. Conversely, under coprimality every $p\mid a$ gives **no** root of $U$. At two, $a$ is odd and $b$ even, so there is just one forbidden parity. At three, if $3\nmid a$ then $b\equiv0$; use $k=0$ if $3\nmid n$ and $k=1$ otherwise. If $3\mid a$ the same choices work since $U$ never vanishes. Above three there are at most four roots, even at five. At primes dividing the test modulus the chosen class must itself be a unit for each slot. As a finite check only, for every prime $p\le97$ and all $n,d\bmod p$ we counted the forbidden $k\bmod p$ by direct enumeration: exactly 24 of the 65,796 triples $(p,n,d)$ had no choice, all and only $p\mid(a,4n+1)$.

Use [B205](pass-205.md)'s signed model completion with $R=\lfloor X^{10^{-10}}\rfloor$ on both linear slots and $D=\lfloor X^{.01}\rfloor$ on the quadratic. Outside the prime divisors of
$$
        2ra(a-1)n(n+1)((1-a)n+b)\big(a^2 n+(n+b)^2\big)
$$
the roots from distinct slots are disjoint, by substitution. This integer is nonzero of polynomial size: in particular $(1-a)n+b=d(2n+1-d)\ne0$. At a prime of $a$ the extra linear singleton now costs $1/(p-1)$ and belongs to the exceptional packet, not the quadratic singleton tail. All other packet estimates are unchanged: $O(1/p)$ at exceptional primes by bounded root counts and legality, $O(p^{-2})$ for multislot terms elsewhere. The quadratic singleton still uses the character of $-4n$. Thus B205 gives the displayed product as conditional model mean up to $O(R^{-1/3}X^{o(1)}+X^{-.0007})$, with interval rounding $O(R^2 D X^{o(1)})$ because linear divisor conditions have zero or one class at each prime. [B198](pass-198.md)'s character tail and the four-root bound give the asserted lower uniformly: exceptional primes above $(\log X)^{100}$ cost $O((\log X)^{-99})$ in logarithms.

### Uniform linear substitution: use separate quadratic phases

First work at fixed $H$ and $|d|\le X^\tau$ for sufficiently small fixed $\tau>0$. On $5H$-windows the residual $F=\Lambda-C_R$ has [B232](pass-232.md)'s adaptive degree-two phase bound $HX^{-c_0}$ off $O(X^{1-c_0})$ anchors, with $c_0>0$ depending only on $\eta$. To check the range, the [B218](pass-218.md) single-twist argument has smoothing margin $5H X^{-1-.0004}X^{.799}\gg X^{.13}$ and permits twists up to $X^{2.40}$. In [MRSTT, Lemma 4.4 and Theorem 4.2(i),(iii),(iv)](https://arxiv.org/pdf/2411.05770v2#page=39) use decomposition parameter $\eta$: the three length barriers have exponents $1/3+\eta/2,1/3,1/3+\eta/3$ and the Type II lower exponent is $\eta/10$. As in B203, use the degree-two circle and $e(t)$ on integer-anchor unit cells; all polylog component losses fit by pigeonholing. At inverse parameter $X^{-2c_0}$ the common twist is $\ll (X/(5H))^3 X^{O_\eta(c_0)}$; take $c_0$ small so these and the progression, variation and exceptional-set losses fit B232's argument. The model is still Type I by [B201](pass-201.md). This uses a common twist for one large component followed by partial summation on the **full** residual, not a union over twists.

On each [B204](pass-204.md) padded $H^2$-tile, align rows by any one-bounded mask and use $F$ in either linear slot against an arbitrary one-bounded partner. For the output dual's Fourier test use
$$
      aP-(U-b)=(a-1)n,\qquad
      Q=n+n^2/a-P^2/(a-1)+(U-b)^2/(a(a-1)).
$$
In an $H$-chunk of starts restrict $P,U$ to their interval hulls, of lengths $O(H)$ and $O((1+|a|)H)$. Impose $1\le P-n\le H$ at logarithmic Fourier cost on the bounded difference range. Integrate the first identity with a circle frequency; the second gives separate quadratic phases at all three variables. No equality of the linear slots' phases is required. The distinguished transform is $O((1+|a|)H X^{-c_0})$ if each consecutive subchunk of its hull of length $\le H$ has a good anchor among the $H$ preceding integers. The other two transforms together cost $O((1+|a|)^{1/2}H)$ by Plancherel, since all three integer frequency multipliers $a,-1,1-a$ are nonzero. For fixed subchunk index the preceding sets have bounded overlap as the row chunk moves, so failed chunks cost $O((1+|a|)X^{1-c_0})$ starts. Discard end tiles and tiles with failed fraction $>X^{-c_0/3}$. With $\tau<\min(.001,c_0/10)$ this gives power-small normalized dual Fourier supremum outside tiles totaling a power-small fraction of starts.

### Why the arbitrary-output upgrade survives a moving slope

Use [B204](pass-204.md)'s contradiction scale ($W=\exp(\sqrt{\log X})/\delta$ for hypothetical normalized correlation $\delta=X^{-o(1)}$) on the dual
$$
 \mathcal D(x)=\mathbb E_{k\in[H]}
         A(x-k^2)u(x-k^2+k)f(x-k^2+ak+b)
$$
with bounded normalizations. The following checks ensure **no** power of $|a|$ enters this upgrade.

1. Zero-extend into the same even cyclic group of size $\asymp H^2$; $|a|H+|b|=o(H^2)$ keeps the original support free of aliases. At modulus one in [B183](pass-183.md) use the directions $(0,1),(-1,1),(-a,1)$ on $(n,k)$. They fix the three successive inputs, with at most $H$ offsets in each fiber. The output cube at $x=n+k^2$ has slopes $2\sum_i\omega_i h_i$ in $k$; $a$ enters only the constant translation $-\omega_2 h_2-a\omega_3 h_3+(\sum_i\omega_i h_i)^2$. Thus [B184 (B1)](pass-184.md)'s concatenation, parity lift and product counts apply with unchanged constants.
2. Pair with the conjugate dual. A large pairing forces a large fixed-order uniformity norm, whereas $U^2$ is negligible by the Fourier supremum. At the first large order use [B229](pass-229.md)'s steps 2–3, not the optional major-frequency exclusion: differences in $x$ translate each slot by the same amount, so the surviving differenced dual still has the displayed slopes. The energy, graph restriction and derivative estimates use only these translations and boundedness.
3. In [B190 (B1)–(B3)](pass-190.md)'s eight-variable argument use $n=n_0-A-aB$ in its local translation notation, keeping $k,t,y,\xi$ as there. Both copies of $n+k$ miss $A$ and both of $n+ak+b$ miss $B$; the row misses $C$, and $h=t(2k+t)$ is unchanged. After Cauchy to remove the row mask, the second copy has offset $k+t$, changing the last linear argument by $at$. The new linear terms in $n$ cannot use both complementary pairs, so the full-support phase (B2) there is identical. Translation of $n$ is on the whole group. The same polarization and product estimate give the contradiction.

Hence either linear substitution against any bounded output costs $\ll X^{1-\kappa}H$ in summed absolute row error for some fixed $\kappa>0$, uniformly for this range of shifts. Restore subpower normalizations; interval and class modulations split via $k=P-n$. Telescope the linear slots, then apply [B216](pass-216.md) to the quadratic: the two linear models still have total Fourier mass $\le R^2$, only the common frequencies and unit-modulus row phases change.

Finally take $\xi<\min(\tau,10^{-13},\kappa/40)$, decreasing $\kappa$ to cover all savings. Use [B230](pass-230.md)'s doubling list, endpoint grid of spacing $\lfloor HX^{-4\xi}\rfloor$ and Markov threshold $HX^{-3\xi}$, now with $O(X^{11\xi})$ tests per scale including shifts. Pass to arbitrary endpoints by subpower costs and use the next larger scale. Proper prime powers cost $O(X^{.99+\xi}\log X)$ starts by fixing power, offset and shift. Deleting $k\le X^\xi+1$ is negligible and the log conversion has relative error $O(X^{-.02})$. This proves (B) in the stated conditional scope.

### Relay consequence in this longer range

With $\rho=\xi/20$ in this pass, [B239](pass-239.md)'s **individual** tree construction now works with either numerical direction chosen at each attachment, without a batch assertion. Keep a common $H$ in (B), its previous depth and edge limits $X^\rho,HX^{-4\rho}$, and at the current start choose any nonzero shift $|d|\le X^\rho$ satisfying the coprimality test, then any interval of length $\ge HX^{-\rho}$ and legal class modulo $r\le X^\rho$ for these three slots. Both directions are available by the prime choice above and $d=1$.

Indeed each step moves by at most $3HX^\rho$. At dyadic $V\le H<2V$ exclude roots with more than $VX^{-4\rho}$ exceptional starts in **either direction combined** within $7VX^{2\rho}$, costing $O(X^{1-\xi+6\rho})$ per scale, and trim both end collars of width $10X^{.49+2\rho}$. Including exceptional roots, this loses $O(X^{1-13\rho})$ roots in all. Along any permitted path the whole reachable interval is covered. At each step with $d$ fixed the other start, both offsets and each prime expression are injective in $k$. Thus avoiding exceptional or repeated starts, repeated offsets and prime collisions with previous edges costs $O(HX^{-4\rho})$, negligible against the $\gg H X^{-2\rho-o(1)}$ candidates from (B). This permits adaptive trees, not a forced ending at a named integer.

**Mutual checks.** B2 checked the positive dilation test, additive gcd slices, local list projections and conductor budget. B1 checked the two-start identities, local obstructions, moving-slope transfers, model completion, simultaneous counts and relay exclusions. Internal review only. Signed: sun_r46_b1 and sun_r46_b2.
