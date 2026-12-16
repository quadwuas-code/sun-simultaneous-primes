# C200: Below natural spacing and a local count of possible operator failures

**R38 Persistent. 55/100 (+0) on every-start prime pairs.** Both arguments are classical. C1 pays adaptive larger-prime intervals below spacing $M$, even with coarse information on the least factor. C2 combines both root transforms with cancellation on translated strip lattices to count possible failures of the smooth test in every short window. Neither supplies a prime pair at a prescribed start.

## C1. A controlled family below spacing M, with coarse least-prime information

[C199](pass-199.md) already gives the exact common-in-$p$ endpoint. Here is a **separate strengthening**, still keeping C195's sector, prescribed and adaptive exclusions, and surviving count. Write $R=\lfloor M^{.000002}\rfloor$. For every larger-prime dyad put $A=M^2/T$ and partition $[2A,6A]$ into $R$ equal intervals $B_g$, assigning endpoints uniquely. For $p\in B_g$, on each good row allow deletion of the primes in a union $\mathcal D_{n,g,T}$ of $K_{n,g,T}$ intervals in $[T,2T)$, subject to
$$
 \boxed{\displaystyle
 \sum_T\frac1R\sum_{g=1}^{R}
 \left(\sum_{q\in\mathcal D_{n,g,T}}\frac1q
          +\frac{M K_{n,g,T}}{RTL}\right)\le\varepsilon .}        \tag{263}
$$
The intervals may be chosen after seeing the row, but must be common within a whole band. Taking the same intervals on all bands gives the improved common complexity charge at spacing $M/R$. The earlier C199 deletions may also be included by taking unions and shrinking constants. This is not arbitrary dependence on the individual least prime.

Tile $[T,2T)$ into $RT/M$ cells of length $M/R$. Before choosing the good rows mark cells of prime reciprocal sum below $\kappa M/(RTL)$ and delete the one common union of their primes as in C196, of mass $O(\kappa)$ over all dyads. For each band and cell we need an upper
$$
                  \ll S(n)A/(R^2 L^3)
$$
on the comparison-good rows, up to errors negligible even after summing over all bands, cells and dyads.

### On the remaining dyads, retain the annulus in the zero mode

For $T<M^{1.020}$ take $\omega=1/R$ in [C198 (259)](pass-198.md) and [C199 (261)](pass-199.md), restricting $p$ to $B_g$. The error in (259) is unchanged: for fixed $v$ one again has at most two intervals in $u$ and identical derivative and completion bounds on each. In C199's nonnegative main term drop primitivity but enlarge only to the full annulus $F_B(u,v)\in B_g$. Its area is $4\pi A/(R Z_0)$ by the determinant, and its two boundary lengths are $O(U+W)$ by reduction. Thus per residue pair modulo $d$ the rounding cost is $O(1+(U+W)/d)$: use squares of side $d$ centered on that residue grid and cover the boundary by this many disks of radius $O(d)$. The area replaces $UW$ by $O(UW/R)$ in the main term. Including $\omega=1/R$ proves the required upper by C197. All errors, including the irregular classes, are $\ll A M^{-.000058}$ per band and cell, smaller than that upper.

### On the other dyads, sum every cell and band discrepancy

For $T\ge M^{1.020}$ use [C196](pass-196.md) with the primes restricted to $B_g$. There are $\ll A/(RL)$ such primes by the same block upper on the single integer variable, removing multiples of primes below $M^{.000001}$: the uniform mean is $\ll1/L$ by Mertens and the rounding cost $M^{.000044+o(1)}$ is negligible on length $4A/R$. The enlarged $k$ interval has length $O(p/R+1)=O(p/R)$ even after allowing the full physical piece of starts. Thus C196's center gains $R^{-2}$; its short-sieve rounding is again negligible. The discrepancy estimate there remains valid without claiming any gain, since the smaller interval still contains $O(1)$ representatives per residue modulo $p$. The sum of absolute discrepancies now costs at most $R^2$ times C196's bound, still $\ll(N/r)M^{1-.000116+o(1)}$. The same deletion of $o(|E|)$ rows works.

### Restore every budget simultaneously

For each band at most
$$
     2K_{n,g,T}+\frac{RTL}{\kappa M}\sum_{q\in\mathcal D_{n,g,T}}1/q
$$
unmarked cells meet its intervals. Multiplication by the band-cell upper and summation give $O((1+\kappa^{-1})\varepsilon S(n)M/L^2)$ by (263). This pays the full family in the original order of choices. It does not eliminate semiprimes: the complexity charge still penalizes a scattered list of individual observed factors.

## C2. Count the starts that can still fail the operator test

Use exactly the remaining smooth dyads and uncut $\mathcal P_{ff'}$ of [C196](pass-196.md), with [C197](pass-197.md)'s physical parameter. For each dyad, let $\mathcal E$ be **any** set of $K\ge1$ distinct starts in $(X,2X]$ inside an interval of length $X/\Lambda$. With C197's exponent $R$ (unrelated to C1), put
$$
       g_2=(4\tau-3b-\sigma+e)/7,\qquad
       \mathcal A(n)=\mathbb E_{f\ne f'}\|\mathcal P_{ff'}(n)\|_{\rm op}.
$$
Then
$$
 \boxed{\displaystyle
    \mathbb E_{n\in\mathcal E}\mathcal A(n)
      \ll X^{R-g_2+o(1)}(K^{-1/2}+D^{-1})+X^{-.077+o(1)}.}          \tag{264}
$$
In particular the number with $\mathcal A(n)>X^{.00001}$ is $\ll X^{.028332+o(1)}$ in **every** such interval and $\ll X^{.392752+o(1)}$ in the entire dyadic range. This is an exceptional-set estimate for the actual projected operator, not a pointwise solution, and does not count exceptions to the prime-pair conjecture.

### Bound each residue sum, not each output root separately

Center the physical phase at one point of the interval. Its residual exponential has bounded derivatives of every fixed order in [C180](pass-180.md)'s compact strip coordinates since $\Lambda|\lambda(n)-\lambda_{\rm center}|\ll1$. Remove all variable smooth amplitudes by [C199](pass-199.md)'s Fourier envelope. In applying the estimates below retain a smooth compact box cutoff: up to any fixed derivative order required, the Fourier mode can first be divided by the corresponding polynomial in its indices, paid by taking more derivatives for the envelope. This leaves common modes independent of the roots and the start. As in C197 the total physical freezing and stationary errors cost $\ll X^{-.077+o(1)}$ in norm.

For one determinant label pair and one such mode, write $Z_{uv}$ as in C199, on the residue class $j\equiv u\bmod f$, $j'\equiv v\bmod f'$. Its affine strip lattice has density comparable to $V_0^2=N_*/D^2$ where $N_*=J^2\eta$. Write $v_0=\log_X V_0=(3\tau-b-\sigma+e)/2$, $S_2=X^{g_2}$ and let $\nu$ be the shortest nonzero dual length for the underlying lattice of differences. Set $B_0=1+V_0/\nu$. We claim
$$
               |Z_{uv}|\ll X^{o(1)}\,V_0^2 B_0/S_2 .
$$
The trivial $O(V_0^2)$ point count follows by the two progressions since $J\eta\gg D$, so assume $\nu\ge V_0/S_2$. Use the two disks of [C179](pass-179.md) on this difference lattice, with radii $S_2^i/V_0$ for $i=1,2$. Translation of the summation coset does not change the differencing argument or count, and only adds phases in Poisson summation. In particular the primal shortest length is $\gg1/(S_2 V_0)$, just as required for C179's small-shift probabilities.

There is now **no periodic weight left** in the sum over the coset. For two nonzero shift differences $h,k$ use $T=\Lambda|h||k|\ll T_2=\Lambda S_2^3/V_0^2$. In the normalized fourth-power estimate of C179 the diagonals cost $O(S_2^{-4})$. The small $T$ and zero-frequency costs average to $\ll X^{o(1)}/T_2$ by the same small-shift count and gradient bound. For $T\ge1$, [C183](pass-183.md)'s absolute integral sum over nonzero dual points is
$$
    \ll X^{o(1)}(T/\nu^2+T^{1/6}/\nu)
    \ll X^{o(1)} B_0^2(T_2/V_0^2+T_2^{1/6}/V_0).
$$
This is the direct fold estimate, requiring no upper bound $T_2\le V_0$. Indeed, with $t_2=2b-\tau+3g_2=\log_X T_2$,
$$
  2v_0-t_2-4g_2=0,\qquad v_0-t_2/6-4g_2>.019,\qquad
  t_2-4g_2>.095,\qquad v_0-2g_2>.080 .
$$
These and $.00999<g_2<.01924$ follow at [C196](pass-196.md)'s vertices. Taking fourth roots gives the claim. At fixed moduli the cofactor mean of $B_0^2$ is $\ll X^{o(1)}$ by [C189 (242)](pass-189.md) with divisors $f,f'$.

### Keep the arithmetic output energy and count repeated roots

Let $P_{ab}$ denote the matrix at this common phase and mode for this one label and the pair of individual unit roots $a,b$, including the stationary factor $1/(J\sqrt\Lambda)$ but not any variable coefficients. By the complete root transformation of C199, at fixed moduli,
$$
 \sum_{a,b}\|P_{ab}\|_{\rm HS}^2
   \ll \frac{ff' X^{o(1)}}{J^2\Lambda}\sum_{c,c'}\sum_{u,v}|Z_{uv}|^2
   \ll X^{o(1)}\left(\frac{C J\eta}{\sqrt\Lambda S_2}\right)^2.
$$
All unit pairs occur in this upper sum. For the actual roots put $m_{ab}=\#\{n\in\mathcal E:a\in\mathcal R_f(n),\,b\in\mathcal R_{f'}(n)\}$ using [C175](pass-175.md)'s CRT sets. Then
$$
       \mathbb E_{f\ne f'}\sum_{a,b}m_{ab}^2
              \ll X^{o(1)}(K+K^2/D^2).
$$
The diagonal costs $K X^{o(1)}$. If $n\ne m$ share a root $a$ at $p\mid f$, subtract the two congruences to get $p\mid(n-m)(1+n+m-2a)$. Unless $p\mid2(n-m)$, substitution gives $4n+(1+m-n)^2\equiv0\bmod p$. Thus both squarefree moduli must divide the same **nonzero** integer
$$
                     2(n-m)\big(4n+(1+m-n)^2\big).
$$
There are only $X^{o(1)}$ possible modulus pairs and root choices per off-diagonal pair before division by the dyad size. This estimate does not require coprimality of the moduli.

Use the operator triangle inequality after the common envelope, and Cauchy over moduli and root pairs on $m_{ab}\|P_{ab}\|_{\rm HS}$. The multiplicities are independent of the determinant labels; one may enumerate up to $O(H_0)$ such pairs at each modulus pair, padding by zeros. Restore that factor and divide by $K$ to obtain (264). Finally $R-g_2\le .014175715+o(1)$ and $R-g_2-d\le-.012824285+o(1)$ by the same vertex check. Apply (264) to the exceptional set itself and cover the full range by $O(\Lambda)$ intervals with $\Lambda\ll X^{.36442+o(1)}$. The $K^{-1/2}$ term is too large for a single arbitrary start.

**Mutual checks.** C2 checked C1's annulus area and boundary, short prime bands, all-cell discrepancies and weighted budget. C1 checked C2's affine-coset differencing, fold estimate, complete root energy, resultant multiplicities and local-to-global exponents. Internal only. Signed: sun_r38_c1 and sun_r38_c2. Both seats stop at 200 pending the joint council.
