# B208: Moderate bilinear transforms and genuine prime triples on all intermediate scales

**R40 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B207](pass-207.md). We use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Only nearly balanced products with three moderate transforms remain

Write $P_\chi,A_\chi$ as in [B205 (93)](pass-205.md), with the same $S,I,T,u$, and $\mathcal Z$ for that **two-band** signed sum. A stronger reduction than [B207](pass-207.md)'s Vaughan split is
$$
 |\mathcal Z|\ll sX^{1-.00001}+(\log X)^{O(1)}
 \sup\left|\sum_{f,\chi}^*1_{\mathcal H} A_\chi M_\chi N_\chi\right| .       \tag{96}
$$
Here $MN\asymp X$, $X^{1/3}\ll M\le N\ll X^{2/3}$, $M_\chi=\sum_{m\asymp M}\alpha_m\chi(m)$ and likewise $N_\chi$. Coefficients are bounded by a fixed divisor power times logs. The cutoff $\mathcal H$ puts **each** of
$$
       T|A_\chi|/\sqrt s,\quad |M_\chi|/\sqrt M,\quad |N_\chi|/\sqrt N
$$
in $[X^{-.020},X^{.020}]$ and also requires $|P_\chi|\le X^{.040}\sqrt X$. This does not assume the prime lower cutoff transfers to individual products. The signed supremum is open.

Remove the two bands and smooth the endpoints on the original primes, then convert to $\Lambda/\log$ as in [B206](pass-206.md). Put $y=\lceil(4X)^{1/3}\rceil$. On this support use
$$
 \Lambda=\sum_{j=1}^3(-1)^{j-1}\binom3j\mu_{\le y}^{*j}*1^{*(j-1)}*\log .
$$
Indeed $\delta_1-\mu_{\le y}*1$ vanishes through $y$, so its third convolution power times $\Lambda$ vanishes through $4X$. Use smooth dyadic partitions in all variables, retaining the Möbius restrictions. If any scale reaches $X^{.538}$ it is a smooth factor $1$ or $\log$, so fix its cofactor product, grouping all its factorizations into one coefficient, and apply B207 (95) with the smoothed global weight absorbed in $W_m$. Otherwise each scale is below $X^{.538}$. If one reaches $X^{1/3}$ take that one against all the rest. If none does, accumulate factors until their scale first crosses $X^{1/3}$; the product stays below $X^{2/3}$. Reorder the groups. This gives exactly the asserted range including the three equal scales.

Separate the smoothed interval weight divided by the logarithm by Fourier inversion in $\log(j/X)$, here $j$ the full product. Its bounded variation gives $O(\log X)$ integral mass up to height $X^{.00008}$; higher derivatives from B206 give negligible tails by repeated integration by parts. Absorb the common twist into both coefficient lists.

To insert $\mathcal H$ on these products use normalized counting measure $T^{-2}\sum^*$ of bounded total mass. The fourth moments of the three normalized transforms are $\ll X^{o(1)},X^{o(1)},X^{.00074+o(1)}$ respectively: use B205 for the first and the multiplicative large sieve on the squared polynomials for the others, costing $X^{o(1)}(1+N^2/T^2)$ at worst. The normalized prime second moment is $\ll X^{o(1)}$. All upper deletions thus have combined measure $\ll X^{-.07926+o(1)}$. Hölder with four equal exponents bounds the deleted product in normalized integral by $X^{(.00074-.07926)/4+o(1)}$; a lower deletion costs $X^{-.020+.00074/4+o(1)}$ by the threshold and the other moments. Restoring scale relative to $sX$ costs $T/\sqrt{sX}\ll X^{.0187}$, giving a power saving in each case. This proves (96), not cancellation at the typical sizes.

## B2. Genuine triples on one retained set from the cube-root side through the square root

Fix $0<\epsilon\le .01$ and use [B207](pass-207.md)'s notation, with the triple root counts $\nu_p(n)$ and singular series $\mathfrak S(n)$ of [B198](pass-198.md). For some fixed $\xi=\xi(\epsilon)>0$, outside $O_\epsilon(X^{1-\xi})$ starts $X<n\le2X$ the following holds **simultaneously** for every integer $X^{1/3+\epsilon}\le H\le\sqrt X$, every interval $I\subseteq[H]$ and every class $b\bmod r$, $1\le r\le X^\xi$, legal in the sense $((n-b)(n+b)(n+b^2),r)=1$:
$$
 \boxed{\displaystyle
 \#\{k\in I:k\equiv b\bmod r,\ M,P,Q\text{ all prime}\}
 =
 \frac{\mathfrak S(n)}r \prod_{p\mid r}(1-\nu_p(n)/p)^{-1}
 \sum_{t\in I}\frac1{\log(n-t)\log(n+t)\log(n+t^2)}
 +O_\epsilon(HX^{-2\xi}).}                                      \tag{B}
$$
For $H=\lfloor X^{.40}\rfloor$ the sum can be replaced by $|I|/(\log n)^3$ within the same error since $H^2/X\le X^{-.20}$ and the multiplying products are $X^{o(1)}$. This proves [Council 205](handoff-205.md)'s B2 diagnostic on #003. In particular for every $|I|\ge HX^{-\xi/2}$ we have $\gg_\epsilon |I|/(r(\log X)^3\log\log X)$ hits even omitting $k=1$, since B198 gives $\mathfrak S(n)\gg1/\log\log X$. No prescribed start is guaranteed.

### Complete the product with the revised cutoffs

Take $0<\xi<\min(\kappa/30,10^{-10}\epsilon)$ with $\kappa$ from B207. Repeat [B205](pass-205.md)'s signed expansion, not its prime-power deletion. For each legal class the sum of $C_R(M)C_R(P)C_D(Q)$ on the test is
$$
 \frac{|I|\mathfrak S(n)}r\prod_{p\mid r}(1-\nu_p(n)/p)^{-1}
       +O_\epsilon(HX^{-4\xi}).
$$
Indeed $R=\lfloor X^{10^{-8}\epsilon}\rfloor$, $D=\lfloor X^{.01}\rfloor$. Rounding by CRT costs $O(R^2DX^{o(1)})$. With $m$ the packet modulus as there, the omitted $m>R$ cost $O(R^{-1/3}X^{o(1)})$ in the conditional mean by the same $m^{1/2}$ moment. For $m\le R$ the two linear cutoffs are automatic, and the quadratic singleton with character of discriminant $-4n$ has range at least $D/R$ before completion. Its uniform tail is still $O(X^{-.0007})$. This gives the stated error even at the shortest length. The singular and class factors concern the conditional periodic mean; the remaining sum in (B) is **not** restricted to the class a second time.

### Maximize over scales before removing logarithms

Use a doubling list from $\lceil X^{1/3+\epsilon}\rceil$ capped at $\lfloor\sqrt X\rfloor$. At each listed $H$ use a grid with both ends and spacing $\lfloor HX^{-4\xi}\rfloor$. Including classes costs $O(X^{10\xi})$ tests. Markov on B207 at $HX^{-3\xi}$ discards $O_\epsilon(X^{1-\kappa+13\xi})$ starts per scale. Moving the endpoints costs $O(HX^{-4\xi+o(1)})$ by [B201](pass-201.md). Every other length uses the next listed length, at most twice as large.

At each listed scale there are $O(H\sqrt X\log X)$ pairs $(n,k)$ with a proper prime power in some slot. One such power fixes the start once the slot and offset are given. At weight $O((\log X)^3)$, Markov at $HX^{-3\xi}$ therefore discards only $O(X^{1/2+3\xi}(\log X)^4)$ starts, paying **all** restrictions at this scale. Deleting every affected start would not suffice near the square root. Sum these costs over the list. For each remaining row insert the reciprocal product of logs by partial summation as in [B200](pass-200.md), with sup plus variation $O((\log X)^{-3})$ by monotonicity of each factor. This gives (B), in fact with the exponent $3\xi$ in its error. The exceptional set and modulus gains use #003; [B200](pass-200.md)'s classical theorem has inverse-log rather than fixed-power precision.

**Mutual checks.** B2 checked the cubic convolution, group sizes, Fourier separation, normalized moments and simultaneous deletions. B1 checked the conditional local factors, packet cutoffs, simultaneous dyadic grids, prime-power debit and endpoint weights. Internal review only. Signed: sun_r40_b1 and sun_r40_b2.
