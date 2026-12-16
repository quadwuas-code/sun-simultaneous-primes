# C376: Frozen audit of exact-one signs and the marked return

**R61 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 370](handoff-370.md), [C375](pass-375.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Independent coefficient audit of exact-one inversion

Audit [C371 (580)](pass-371.md) on one fixed admissible integer incidence, not on its density. Put $r=|H_y|$. If $r=0$ the incidence is absent at every order. For $r\ge1$, fix a final divisor $D\mid N$ and $\ell\in H_y$ with $\ell\nmid D$. In $\sum_j(-t)^j L_j$ the coefficient of its particular $-J F_\ell(x_D)$ must be
\[
                         \mu(D)(1-t)^{r-1}.                          \tag{590}
\]
Indeed every $A\subseteq H_y\setminus\{\ell\}$ forces the unique choice of shifted subset $B=A\cap\{p:p\mid D\}$ and base $d=D/\prod_{p\in B}p$. Its sign before $(-t)^{|A|}$ is $\mu(d)(-1)^{|B|}=\mu(D)$. This independently recovers the $t=1$ cut. Counting only $A$ disjoint from $D$ would substitute $r-1-|H_y\cap\{p:p\mid D\}|$ for $r-1$, failing already when $r=2$ and $D$ contains the other hit. At $j=1$ there is no factor $1/2$.

**Finite sign regression.** Enumerated all $0\le h\le8$, with $H_y$ and $D$ arbitrary bit masks on $h$ slots: $87,381$ pairs and $167,481$ eligible triples including the distinguished bit. For each triple the following check passed all $2,620,201$ subset visits and $1,293,729$ coefficient comparisons. Here $|D|$ denotes bit count. This tests only the combinatorics, not site occupancy.

~~~text
w[0:h] = 0
for A in subsets(H_y minus {ell}):
    d = D minus A; B = D intersect A
    assert disjoint_union(d, B) == D
    w[|A|] += (-1)^(|d| + |B|)
for j = 0,...,h-1:
    assert w[j] == (-1)^|D| * binom(r-1, j)
~~~

The jump is open at $.457-x_f$ and closed at $.457$ because the shifted divisor must strictly exceed $.457$. The plateau includes $.4909-x_f$ by the fixed support. Neither a linear prime in $I$ nor the separate $q$ mark counts in $H_y$. The two orders give equal upper shoulders but can have different jumps. The frozen [C375](pass-375.md) gate remains unmet.

## C2. Audit only: marked matching, exterior and all-lag gcd ledger

Recheck [C371 (581)](pass-371.md)–[C372 (583)](pass-372.md) on [C370 (579)](pass-370.md). The lag Fourier coefficient uses the integer sums on both signed intervals. Period $X$ gives zero unless the integer difference of lags is zero, even for real $X$. Before partition, the signed matching expansion counts a configuration with $j$ forbidden edges by $\sum_{k=0}^j(-1)^k\binom jk$. The common-neighbor ban makes these edges disjoint. For $k=5,6$ every label includes a full product; on the two inner Schwartz cuts the greatest product gap is at most $X^{.52518}+2X^{.50993}<2X^{.52518}$. Thus the frozen full-product test changes only one rapidly decreasing tail. Choosing the last prime in each opposite named triple costs at most one choice since $N^2\gg X^{.52518}$. This verifies the four free choices and $4(.01875)=.075$ in [C364](pass-364.md).

Here are the integrated nonempty-label **square** exponents, rounded up before the graph. Both columns use the same $g_l$, same Fourier subset and same $Y=X^{.56}$. A row in the first column is not a bound for the difference of the two.

| Source | Primes summed before squaring | Squared first, summed over primes |
|---|---:|---:|
| Both annuli through $c_0V$ | .918 | .888 |
| Nonprincipal up to $Y$ above $c_0 V$ | .987 | .957 |
| Principal there | 1 | .970 |
| Above $Y$ | .99024 | .99024 |
| Within-side deletion | .999 | .969 |

The first two rows use [C347](pass-347.md) and [C362](pass-362.md): the respective leading costs $.120,.090$ add to $.150-1/3+\gamma$ plus $\gamma$ or $.56$. The whole high tail in either case costs $1+.060+\gamma-.56$. The deletion prices use [C348](pass-348.md), [C350](pass-350.md) and [C363](pass-363.md): $.52501+1+.080-2/3$ plus $.06002$ or $.030$. Triangle in norm and the one graph factor therefore fit $1.075$. On a subset, physical interval degree is invalid: summing over every $h=jr$ with the harmonic weight costs $O(1+(M/r)\log X)$, also at $h=0$. With the matrix this gives exponent below $.817$.

For the empty label the mixed deletion exponent is at most $(.999+.58501+.49024)/2=1.037125$. The two exterior savings against $.58493+\gamma$ are $.49025-\gamma$ and $.00001$, respectively. No comparison here absorbs the larger $.58501+\gamma$ on the middle. The [C375](pass-375.md) freeze stands.

**Mutual checks.** C2 independently reproduced all sign-regression counts and checked endpoints. C1 checked the marked exponents, matching multiplicities and all-lag prices. No shared credit. Signed: sun_r61_c1 and sun_r61_c2.
