# C369: Sharp divisor frontier and the short unequal-CRT return

**R60 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 360](handoff-360.md), [C368](pass-368.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Return the genuine crossings to a sharp divisor frontier

For [C365 (568)](pass-365.md)'s same $U$, let $C_{\le b}$ restrict (560) to $v\le b$, $b=.457$. Uniformly eventually
\[
 \left|\sum_U C_{\le b}\right|<.000013 B,\qquad
 \sum_U C_{(b,.501]}\ \stackrel{?}{\le}\ .000007 B .               \tag{576}
\]
Only the first inequality is proved. The second would suffice for the full slice, not the entire unmarked residual.

**Real first excess.** In [C368 (574)](pass-368.md) expand $T_\xi-L_j$ in descending order. The exact terms are $\mu(m)1_{m\mid N}$ on $m>D_j(v)\ge m/P^-(m)$, multiplied by survival against **all** primes $X^\xi<p<P^-(m)$ and still carrying $S_\xi B_j$. Only now take absolute values, discard the intermediate survival and use C368's upper square for $S_\xi$. The actual products fit the $.52500$ rounding exponent there, before enlarging the density sum.

At fixed $v$ tilt by $m^{\lambda/(\eta L)}$ with $\lambda>0$. The medium density bound is $1120\exp(W(\lambda)-\lambda u_j(v))$ in limsup: the base product costs $(\eta/\xi)^2$, and integrating the tilted increment from zero rather than $\xi/\eta$ costs $W(\lambda)$. By [C367](pass-367.md), integrating $\exp(\lambda(v-b)/\eta)$ against the positive $d$ measure costs at most $2b/(\lambda\eta)$. Thus the relative limsup for this order is at most
\[
 990(.0163)(72)(1120)\frac{2b}{\lambda\eta}
      \frac{(.0063)^j}{j!}\exp(W(\lambda)-\lambda u_j(b)).
\]
This uses the real level at each divisor, not the worst endpoint across the entire interval.

| $j$ | $u_j(b)$ | $\lambda$ | Upper $W$ | Upper in $B$ units |
|---:|---:|---:|---:|---:|
| 0 | 22.04 | 3.70 | 28.151 | $1.1\cdot10^{-15}$ |
| 1 | 17.99 | 3.50 | 24.191 | $1.6\cdot10^{-11}$ |
| 2 | 13.94 | 3.15 | 18.532 | $3.6\cdot10^{-8}$ |
| 3 | 9.89 | 2.70 | 13.080 | $.00001113$ |

For example truncate $W$ through 24, bounding the remaining successive ratios by $3.7/25$. For each negative exponential take the reciprocal of the degree-160 positive exponential sum. Add $4\cdot10^{-10}$ for (574), $.00000170$ for (572), $2\cdot10^{-35}$ for (570) and its subtracted finished term, and $.00000006$ for (568). The sum is below $.00001293$, proving (576). Neither a sign nor a price on the final transition is inferred.

## C2. The exact short difference piece fits with the full original graph

For [C366](pass-366.md)'s $D_{\ne,\mathrm s}$, under #384,
\[
               |D_{\ne,\mathrm s}|\ll X^{.09461+2\gamma+o(1)}
                        \ll X^{.58493+\gamma-.00008+o(1)} .          \tag{577}
\]
This is the literal off-prime sum, not a square after allowing $p=q$.

**Mask replay.** Each $C_{p,\lambda}$ has the full distance, $\mathcal P$ and common-neighbor exclusions on $UR$, and likewise at $q$ on $WT$. For the cross-side ban the forbidden edges still form a matching, independently of $p,q,t,t'$. Use the empty term of [C368 (575)](pass-368.md) and add its six signed matrices as constructed in [C364](pass-364.md), entry $(-1)^k$ times the number of legal bijections on $k$ marked primes. The restriction on named full products for $k=5,6$ still changes only arbitrary-power inner tails: on the sharp lag band the two inner displacements $\le X^{1-\gamma+.00001}$ force every named gap $\le2X^{.52518}$, and the short kernel is bounded by its mass. Thus each row and column still needs at most four freely chosen neighbor primes per entry, giving norm $\le X^{.075+o(1)}$. The original real part, both weights, ordered multiplicities, sharp lag and gcd have all been retained. No prime adjacency has been replaced by a slot-matching condition.

**Exponent check.** The six nonempty contributions cost $O(X^{1.07335+o(1)})$, below the empty allowance since $.09461+2\gamma>1.07477$. Compare at the **same** $\gamma$: the saving is $.58493+\gamma-(.09461+2\gamma)=.49032-\gamma>.00008$. Taking the largest left exponent against the smallest target would lose this check. No longer height differences are estimated here.

**Mutual checks.** C2 checked C1's genuine first excess, local divisor tilt, numerical series and full error sum. C1 checked C2's matching replay, named tails and same-exponent comparison. No shared credit. Signed: sun_r60_c1 and sun_r60_c2.
