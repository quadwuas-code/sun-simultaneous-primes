# C337: Exact signed factor marginals and squarefree far products

**R57 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 330](handoff-330.md), [C336](pass-336.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Exact signed marginal formulas and two more families inside the paid square

Take the zero-tag $(3,2)$ and $(2,3)$ sites remaining after [C336 (510)](pass-336.md). No prime log of $N$ is below $\beta=102(.010/512)>\rho=.001$ there, by [C329](pass-329.md). Write $D(t)=\mathbb E_\psi(t+w)_+$ and $H=\theta C/J$. Then the following are **signed** identities on the actual sites:
\[
\begin{aligned}
 H_{32}&=D(\theta-z)-\sum_{i=1}^3[D(\theta-z-p_i)-D(p_i-\theta-z)],\\
 H_{23}&=\bar b-\Delta+\sum_{j=1}^3[D(x_j-\theta)-D(b-x_j)]
                         -G_{u,v}(x_1+x_2).                          \tag{512}
\end{aligned}
\]
Here $p_i$ are sorted $P$ logs and $z$ the smaller $y$ log in the first line. In the second use [C318](pass-318.md)'s $u,v,b,x_j,\Delta$, and $\bar b=\mathbb E_\psi\max(b,|w|)$. Thus at fixed totals and $z$ or $u$ only individual prime-log marginals are needed for these weighted contributions: $x_1+x_2=\log_X y-x_3$ uses the largest log, retaining its rank.

For the first line expand [C317](pass-317.md)'s $G(c-z)-G(c+z)$, equivalently the three $P$ differences at $\theta-z$ since those at $\theta$ cancel. For the second, the $P$-pair value at zero is $\theta-\bar b$ and at $x_j$ it is $D(\theta-x_j)-D(b-x_j)$ since $x_j>\rho$. Only the first $y$ pair can also enter, as $x_1+x_3\ge(\log_X y)/2>\theta+\rho$. Apply $D(t)=t+D(-t)$. No smoothed boundary or sign is discarded.

**Extra sites at the existing price.** In these remaining profiles suppose a $y$ log belongs to $(.345,.3455]$. Add either of the following to (510):
* $(3,2)$ with $p_1>.0831645$ and $p_3\ge.787$;
* $(2,3)$ with $u\ge.400$ and $x_3\le\theta-\rho$.

Indeed, the [C333](pass-333.md) quadratic cover coefficient on just this mark is at least $.232(2/3-.0005/.00402)>.1258$ before $J$. The original square is one: in the second case $x_2\le.3455$ when the indicated mark is the middle or largest, hence $x_1>.19$; if the mark is smallest this holds directly.

In the first case $z\in(.345,.3455]$. The unsmoothed first line of (512), evaluated with $z'=z-w$, is
$\min(p_1,(\theta-z')_+,(z'-(p_3-\theta))_+)$:
this is the two-factor tent on shifting past $p_3-\theta$, since $p_3>\theta$. Thus $H/\theta\le.119+o(1)$. In the second case $x_1>b+\rho$ and (512) reduces exactly to $H=\bar b-\Delta$, of either sign, giving $H/\theta\le.12196+o(1)$. Consequently their adverse parts are covered **without a new sum**. In particular the favorable part in this second case is the actual $J(\Delta-\bar b)_+/\theta$, not a count above a cutoff.

Call these two disjoint additions $\mathcal E'$. Retain any favorable terms from them as in (510). The remaining $.01790B$ comparison still needs the literal signed weighted population in (512) outside the paid sets together with the other arities and tagged part. No mass lower bound or independent $.72B$ payment follows.

## C2. Pay the repeated right products even with the actual moving masks

In [C336 (511)](pass-336.md) restrict each of $U,V,R,T$ individually to squarefree products, keeping the original masks, weights, phases and kernel. Then for the summed signed rectangles
\[
  |\mathcal R_>-\mathcal R_>^{\rm sf}|\ll X^{.0188+o(1)} .             \tag{513}
\]
This does not require any two of the four products to be coprime.

First retain all left slots. Let $f^e,D^e,y^e_{q,c}$ be [C291](pass-291.md)'s right sample, height function and RMS with repeated-slot products only. Then
\[
                         \sum_{q,c}^*(y^e_{q,c})^2\ll S X^{-1/3+o(1)} .
\]
Indeed in [C279](pass-279.md)'s nonprincipal transform an equal-slot constraint replaces two sums by a single prime sum on their intersection twisted by $\xi^2$ at $2t$. Even if principal, [C272](pass-272.md)'s main term is small throughout the true high band. The two remaining sums cost $X^{1/3+o(1)}$ together before $X^{-1/2}$. Inclusion-exclusion also uses the triple diagonal, trivially of that size. Unit Parseval proves the claim. The [C311](pass-311.md) centered packet diagonal for this part costs $.03475-1/3$ by the same frame and sampling.

**Whole retained center.** The mask factor $C_\alpha(U)$ in (511) is periodic modulo $h$ on the product range, with the same packet-center convention at both ends. Its discrete Fourier coefficients are bounded by a constant at zero and $O(X^{-.00226}/|k|)$ for $0<|k|\le h/2$ by cyclic first differences, as in [C323](pass-323.md). Denote the centered amplitude with $f^e$ and additional phase $e(kU/h)$ by $W^e_\alpha(k/h)$. For $|k|\le X^{.24}$,
\[
 \sum_\alpha w_p |W^e_\alpha(k/h)|^2
       \ll X^{.060-1/3+o(1)}(1+|k|X^{.01527}).
\]
In fact [C306](pass-306.md)'s Plancherel proof takes input heights up to $C(T+|k|X/h)$ on each $E_T$, costing $O((T+|k|X/h)X^{o(1)})$ before the weight. Multiply by $\min(M/X,1/T)$, sum dyads, apply Cauchy against $D^e$, then [C302](pass-302.md)'s centered Gauss columns. Only nonprincipal left characters enter. Summing in norm with the actual coefficients costs at most $.060-1/3+.01527+.24-.00452<-.0225$ in square, including the cheaper zero term.

For the tail use [C322](pass-322.md)'s full translated frame including $p\mid h$: all distinct frequencies have spacing at least $1/(hS^2)$, and the exceptional $O(1)$ primes dividing $h$ give at most $O(S)$ coincident copies of weight $O(1/S)$ each. The centered zero family alone has weight $O(1/S)$ per $k$. Thus the summed square over all $k$ costs at most $.52501-1/3+.030$ by the sample bound, losing $.030$ for multiplicity. Cauchy with the coefficient tail brings this down to $.52501-1/3+.030-.00452-.24<-.0225$.

The same bound holds after excluding repeated left slots by triangle and (511)'s proof with $f^e$ in place of $f$. For the mixed comparison the full center still costs $.060$ and the original diagonal $.03475$. Thus the center cross term costs at most $(.060-.0225)/2$; the short mixed cost is at most $.00010+.03475-1/6$. With (511) this proves (513), not separate estimates on each rectangle or any upper on the squarefree remainder.

**Mutual checks.** C2 checked both signed marginal expansions, tent support, actual mark coverage and clipping in (512). C1 checked the repeated right transform, periodic masks, shifted Plancherel, exceptional frequencies and mixed error in (513). No shared credit. Signed: sun_r57_c1 and sun_r57_c2.
