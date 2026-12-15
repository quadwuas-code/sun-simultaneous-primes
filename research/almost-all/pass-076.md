# A076: Paying for a dominant norm prime and isolating cheap marked offsets

## A1. Full-width switching even for very unbalanced norm factors

Keep [A075](pass-075.md)'s **first** square-start marker, $z=.04165,\ y=.150,\ b=.19995,\ D=.1666$. In $C_{\le4}$ discard exactly the semiprimes whose smaller factor exponent is $\le u$, giving $C_{>u}^{*}$ (all three- and four-factor terms remain). For **arbitrary** selected rows $E$ and fixed $z\le u\le y$,
$$
 x(E)+C_{>u}^{*}(E)\ \ge\
 3.660\,\omega(E)-2.292-\min\{T(u)\omega(E),\,U(u)\}-o(1),             \tag{1}
$$
where $T(u)$ is A075's rowwise integral with endpoint $u$, and
$$
 U(u)=\frac{2}{.333\,b}\int_z^u\frac{b-y+a}{a(1-a)}\,da
 =\frac{2}{.333\,b}\left[(b-y)\log\frac uz+
           (1+b-y)\log\frac{1-z}{1-u}\right].
$$
Thus at $u=.047$ we have $U<.358$ in place of $.932\,\omega(E)$ whenever the former is cheaper. The new alternative lower is **$3.660\,\omega(E)-2.650-o(1)$**, positive with fixed slack above local mass $.725$; on the full box the required composite mass if $x=o(1)$ rises from $.436$ to $1.010$. Even at $u=.056$ we have $U<.921$, leaving $.447$ on the full box after deleting a wider strip. The displayed decimal upper bounds follow by summing $2\sum_{i=0}^{19}v^{2i+1}/(2i+1)$ at $v=(t-1)/(t+1)$ for each logarithm of $t\ge1$, with tail bounded by $2v^{41}/(41(1-v^2))$. The $\omega(E)$ factor belongs on $T$, **not** on $U$ or $2.292$.

### Why the same switch works here

In fact [A075 (2)](pass-075.md) holds for every fixed $j\ge2$ and any fixed bounded nonnegative piecewise-continuous exponent weight on $a_i\ge z$ whose ambient discontinuities meet the limiting simplex in measure zero (use symmetric weights, with boundary values covered by upper cells). There is **no largest-factor restriction**. The application above is $j=2$: the two choices of smaller slot cancel $2!$ and yield exactly the integral $U$. The selected count is bounded by the whole-box count by positivity, independently of the previous rowwise upper. The rowwise argument extends to each fixed $u\le y<D$ since $D-u$ stays positive.

Here and below exponents are $\log p/L$, $L=\log Y$. The unsieved measure, multiplicity, nonunit completion, and small-character arguments of A075 are unchanged on fixed exponent bins. Bin cutoffs can be smoothly majorized in exponent, supported on slightly enlarged bins (still with exponents $\ge z/2$); let their extra widths go to zero after the large-$Y$ limit at each fixed mesh. Smaller boxes meeting a discontinuity are charged at their supremum. Smooth the physical domain as in A075. It remains to justify **large** character supports $q_0\asymp K>L^C$, up to $Y^{.333}$.

* Localize each generator smoothly to dyadic norm length; the lengths multiply to $\asymp Y$. If every length is $\le Y^{2/3}$, accumulate into two groups as in A075. Otherwise there is a unique long prime slot of length $M>Y^{2/3}$. Keep the other slots as prime generators. In this slot replace the indicator of rational prime norm by $\Lambda_{\mathbb Q(i)}((\pi))/\log N\pi$ on **all nonzero Gaussian integers** in its support.
* The order of operations matters. Make this replacement in the **completed discrepancy before expanding in characters**. The extra prime powers and inert primes in the slot cost $O(\sqrt M L^{O(1)})$ generators, hence $Y^{1+o(1)}/\sqrt M$ tuples up to log powers. At a fixed tuple the original summed divisor test with weights $\tau(e)^A$ costs $Y^{o(1)}$ by divisibility of $P$; the completed test costs at most this times $\prod_{p\mid Q}(1+2^A b_0(p))=Y^{o(1)}$; and the summed mean term costs at most a log power. This pays the extra tuples **without** a $K^{3/2}$ character loss. At small supports the extra tuples also cost negligibly after polylogarithmically many characters. The completed centered local factors still vanish on nonunits.
* Now use [A024](pass-024.md)'s threefold ideal identity in the long slot with cutoff $(4Y)^{1/3}$ (increase the constant if necessary). Its norms are $O(Y)$, and on any nonempty tuple $N\pi=o(Y)$ since another slot has norm at least $Y^{z/2}$. The factors have at most three truncated ideal Möbius slots and three free slots, one carrying a logarithm. In the principal Gaussian ring write each ideal factor by generators and divide by the constant associate multiplicity to restore each original generator. Localize the new slots dyadically, smoothly for free slots; the sharp Möbius truncations remain on short slots only. The $Y^{2/3}$ comparison here and above is on dyadic scales, not a sharp cut through their supports. Smooth norm weights depending on their product, including $1/\log N\pi$, separate in log norm at fixed log-power cost, as does the smooth physical window in angle and log norm.
* If each resulting length is at most $Y^{2/3}$, group **all** slots together, including the untouched primes, into two products $M_1,M_2\gg Y^{1/3}$ of product $\asymp Y$. Their squared coefficient masses are $\ll M_i L^{O(1)}$ by the ideal divisor moment in A024 (fixed number of slots). Thus the A075 bound relative to $Y$ is again, up to log powers,
$$
 K^{-1/2+\epsilon}(1+K/\sqrt{M_1})(1+K/\sqrt{M_2}).
$$
It saves as there. If a length $V>Y^{2/3}$ remains, it is a **free** slot, since the untouched primes have product $O(Y^{1/3})$. Freeze every other generator. Apply A024's Poisson argument to that free generator with its smooth weights before separation. A nonunit frozen product kills the term; otherwise the zero frequency cancels, while $\sqrt V/q_0\gg Y^{1/3-.333}$ gives arbitrary power saving by smoothness. This pays the entire large-support sum.

The same dimension-one upper sieve at level $.333$ gives the claimed extension. This is a bound on a **whole-box** marginal distribution, not an assertion of independence between row failure and norm shapes. It does not eliminate the remaining semiprimes, triples or quadruples.

## A2. A cheaper subpopulation of the actual nine-total sample

Keep [A075 A2](pass-075.md)'s fixed squarefree $m$, $H=X^{.499}$, eligible smooth cell, row unit $J_r$, squarefree arguments, floors $.103,.060$ and marker $M=(1-\#\{q\mid Q:q<X^{.110}\}/2)_+$ (prime $q$). Let $D$ be **exactly** A075's charge and select only $D<1$. This selects offsets at the same $r$; do not replace their marginal distributions by independent rows. All the following bounds are on every sufficiently large eligible row.

Write $C_P,C_Q$ for the marked counts on this selection with $i=5$ and $j=5$ respectively, $C_B$ for those with $i,j\le4$ but $\max(i,j)\ge3$, and $C_2$ for $\max(i,j)\le2$. These disjoint counts use the same smooth row weights as A075. Then
\[
 .718 C_P+.794 C_Q+1.511(C_B+C_2)>.2228 J_r.                  \tag{A}
\]
In particular the selected marked mass exceeds $.1474 J_r$ (already more than the old $.11 J_r$ before removing anything). A sufficient **remaining composite-debit test** for a positive at-most-two count is that the first three bills on the left total at most $.2228 J_r$ on the row. That upper is **not** proved. The $C_2$ terms themselves need not be prime pairs.

### Recycle the charge on each actual offset

A075's integer ledger before halving gives $\sum (1-D)_+>.2228 J_r$ with the smooth weights, since replacing $1-D$ by its positive part can only help. Any selected point has $i,j\le5$, $i+j\le9$ and at most one marker prime. Write $d=599.985$. On $i=5$ the linear charge alone is at least $(238-o(1))/d$; on $j=5$ the norm charge alone is at least $(362-o(1))/d$. With a marker prime the norm charge alone is at least $146.92/d$ since $238-828(.110)=146.92$.

* If $M=1$, divide $1-D$ by $M$ directly. On $C_P,C_Q$ this is at most $1-238/d+o(1),1-362/d+o(1)$, and elsewhere at most 1.
* If $M=1/2$, the analogous three upper bounds are $2(1-(238+146.92)/d)+o(1)$, $2(1-362/d)+o(1)$, $2(1-146.92/d)$. The marker credit is added only to the **other side's** floor, not counted twice in the norm charge.

Rounding up gives (A). This argument strengthens the floor without assuming any new distribution estimate.

### Large-factor exclusions inside the test

Write $u,v$ for the largest prime exponents on $P,Q$, respectively. Within this selected test the indicated shapes have **strict** ceilings:

| Shape | $u<$ | $v<$ |
|---|---:|---:|
| $i=5$ | .561 | |
| $j=5$ | | .575 |
| $(5,4)$ | .467 | .575 |
| $(4,5)$ | .535 | .575 |

Indeed for $h$ retained factors with exponent sum $t$ the A075 numerator bounds are
\[
 R_h(t)=144h+121\binom h2-(666+387(h-1))t+522t^2,\qquad
 S_h(t)=238h-828t .
\]
Here the $P$ factors tested belong to a side of at least four factors and thus all have exponent below 1. The omitted single and pair signs in A075 are unchanged. Both polynomials decrease on $[0,1.01]$ for $h\ge3$. Drop the largest factor on the side being tested and apply the other side's nonnegative lower, or its full charge bound when positive. Up to $o(1)$, reaching the proposed ceilings would cost at least, in units of $1/d$,
\[
 \begin{split}
 R_4(.439)&=600.547362,\qquad S_4(.425)=600.1,\\
 R_4(.533)+S_4(1)&=600.503458,\qquad S_3(.425)+R_5(1)=600.1,\\
 R_3(.465)+S_5(1)&=600.26945 .
 \end{split}
\]
Each contradicts $D<1$. This deletes dominant-factor tails from the remaining bill, not the whole five-factor class.

**Mutual checks.** A2 checked A1's ideal identity, physical prime-power cost before expanding characters, grouped lengths, Poisson saving and both switched logarithmic bounds. A1 independently checked A2's positive-part mass, marker ratios, polynomial monotonicity and all large-factor ceilings. Both approve.

**Milestone 50/100 (+0).** A1 covers unbalanced norm shapes with an absolute whole-box bill. A2 reduces the selected residual on each eligible row, not the full composite loss. Neither gives simultaneous primes on every start.
