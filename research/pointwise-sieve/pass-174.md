# B174: Localize the physical edge and reduce independent phases to quadratics

**R33 Persistent. Team B 45/100 (+0) on the every-start prime-pair target.** B1 uses the [external #003 strip including its zeta case](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. B2's harmonic reduction has no prime hypothesis. Neither reduction alone settles the [Council 170](handoff-170.md) tests. Notation is separate.

## B1. Only a short integral of translated finite differences remains

Use [B173 (45)](pass-173.md)'s $\mathcal R$ (the **entire** second sum of [B169 (40)](pass-169.md)), retaining every start, sharp intervals, actual prime rows and all marks. Put
$$
 U=L^{.60},\quad Y=e^U,\quad K=\lceil C_0\log L\rceil,\quad
 Z=KU+3\log T
$$
for a sufficiently large fixed $C_0$. For the expectation below let $g,m$ be **independent random squarefree products**, selecting each prime $p\le z$ for $g$ and $z<p\le Y$ for $m$ independently with probability $f_p=\rho_p^*$. The empty product is one. With $G$ from [B172 (44)](pass-172.md), zero below $x=1$, put
$$
 \Phi_{m,g}(t)=\sum_{d\mid m}\mu(d)G(\exp(t-\log d),g).
$$
Then
$$
 \boxed{\displaystyle |\mathcal R|\ll
 \frac{n}{LU}\ \mathbb E\!\left[
      1_{\omega(gm)\le K}\int_0^Z|\Phi_{m,g}(t)|\,dt\right]
     +O(n L^{-1.15}).}                                               \tag{47}
$$
The independent model is an **upper bound after grouping with signs**. No signed independence of actual divisor events is assumed.

### Group before taking absolute values

On the actual row use $g=(Q,\mathcal W)$ and $m=\prod_{z<p\le Y,\ p\mid Q}p$. Remove $\omega(Q)>K$ by [B169](pass-169.md)'s moment with base eight: the absolute cost per row in (45) is at most $4^{\omega(Q)}(\log L)^{O(1)}$ by B173's bound on $G$ and the bounded marks, giving an additional factor $2^{-K}$ against the moment. Split $h=ad$ with $d\mid m$, $P^-(a)>Y$. All marks are in $a$, so
$$
 D_{ad}(P)=D_a(P)\mu(d)d/\varphi(d).
$$
Replace $d/\varphi(d)$ by one at negligible cost $O(L/z)$ per weight using the same moment. Relevant squarefree $a$ satisfy $n^{.498}/Y^K\ge n^{.497}$ as lower bound and $a\le D_1$.

For each such $a$ and each exact small-prime pattern $(g,m)$ with $\omega(gm)\le K$,
$$
 \boxed{\displaystyle
 \#\{k\in I:P\ {\rm prime},\ a\mid Q,\ {\rm exact\ pattern}\ (g,m)\}
 \ll \frac nL f_a\,\Pr(g,m).}                                         \tag{48}
$$
Indeed impose the reduced roots in $P$ modulo $agm\le D_1 Y^K\le n^{.54}$. In each class use [B170](pass-170.md)'s Selberg upper at radius $n^{.03}$, sieving $P$ through $n^{.001}$ and forbidding all roots of $Q$ for $p\le Y$, in both cases at primes not dividing $agm$. The survival product is
$$
 \ll\frac{1}{L}\frac{agm}{\varphi(agm)}
      \prod_{p\le Y,\ p\nmid gm}(1-f_p).
$$
The same expected log bound $(.003+o(1))L$ pays the Markov normalization. Survival is $\gg L^{-O(1)}$ by the at-most-three local exclusions and the nonvanishing small factors; $n^{.06+o(1)}$ rounding per class is negligible. Multiply by $n/(agm)$ and sum over $\varphi(agm)f_a f_g f_m$ reduced classes to obtain (48).

Now use $|D_a|\ll1$ and take the absolute value **outside the $d$ sum**. Only then forget the row restriction $\omega(Q)\le K$, retaining $\omega(gm)\le K$. By (48), up to the errors already specified, the upper is $\ll n/L$ times
$$
 \sum_a f_a\,\mathbb E\left[1_{\omega(gm)\le K}
 \left|\sum_{d\mid m}\mu(d)\psi(\log_n(ad))G(e^{t_a}/d,g)\right|\right],
 \qquad t_a=\log(D_1/a).
$$

### Far from the edge, three finite differences suffice

By Euler products and B170's reciprocal law,
$$
 \sum_a f_a\ll L/U,\quad
 \mathbb E 2^{\omega(m)}\ll U/\log z,\quad
 \mathbb E 2^{\omega(g)}\ll(\log L)^{O(1)},\quad
 \Pr(\omega(m)<3)\ll(\log z/U)(1+\log L)^2.
$$
For the last bound factor out the empty-product probability and sum the odds for at most two selections. If $t_a>Z$, then $G(e^{t_a}/d,g)$ is constant for all $d\mid m$ on the retained patterns. When $\omega(m)\ge3$, take three finite differences of the smooth $\psi$ at steps $\log_n p\le U/L$. This costs $O(2^{\omega(m)}(U/L)^3)$ times $\sup |G|$ by the third derivative bound. With fewer factors use the trivial $4\sup |G|$. As $\sup |G|\ll 2^{\omega(g)}(\log L)^{O(1)}$, the total is
$$
 \ll \frac nL(\log L)^{O(1)}\frac LU
       \left[ U (U/L)^3+1/U \right]\ll n L^{-1.15}.
$$

### Preserve the actual jumps near the edge

For $0\le t_a\le Z$ we have $\psi=1$ throughout. In any bin of length $\Delta=L^{-10}$ in this range, padding the last one,
$$
                 \sum_{a:\ t_a\ {\rm in\ bin}} f_a\ll\Delta/U .
$$
Insert $\log a=\sum_{p\mid a}\log p\gg L$. At each fixed $a/p$, summing $f_p\log p$ over a log interval of width $\Delta$ with $p>Y$ costs $O(\Delta)$ by $f_p\le 3/p$ and the #003 zeta prime estimate ([B150](pass-150.md)'s Perron argument with the principal pole). Sum the complementary weights at cost $O(L/U)$. This is where removal of **all** primes $\le Y$ from $a$ matters.

Thus $\sum_{a:\,0\le t_a\le Z} f_a|\Phi_{m,g}(t_a)|$ costs
$$
 \ll U^{-1}\left(\int_0^Z|\Phi_{m,g}(t)|\,dt+
          \Delta\big(\sup|\Phi_{m,g}|+\operatorname{Var}\Phi_{m,g}\big)\right).
$$
Use the integral plus length times variation on each full bin, supremum on the last. By B173 and translation the supremum plus variation is $\ll 2^{\omega(mg)}(\log L)^{O(1)}$. The expected rounding is negligible, proving (47).

## B2. Vary even the leading coefficient independently in every linear-prime cell

Use [B171](pass-171.md)'s $P$-atoms with fixed $C>0$ and degree $s\ge3$: an interval partition of each $H$- to $2H$-chunk into at most $W^C$ pieces and one modulus $\le W^C$ per piece, with an independent phase and coefficient of modulus $\le1$ in each residue cell. Here $A,f,v$ are **arbitrary one-bounded** as in [B173](pass-173.md). For each fixed $F>0$ there is a fixed $B=B(C,F,s)$ such that if
$$
                |T_b(A;u,v)|\ge W^{-F}
$$
for a $P$-atom $u$, some active cell has top coefficient $\beta$ satisfying
$$
 \boxed{\displaystyle 1\le q\le W^B,\qquad
                 \|q\beta\|\le W^B H^{-s}.}                          \tag{B}
$$
Here $q$ is an integer and lower-degree phases have $\beta=0$. In particular the union of **all** cells failing (B) costs $<W^{-F}$ in the original average, by zeroing the other cells first. This is a chunk-scale test, not a global tile-scale major arc.

### Fix a pair of cells before comparing the shears

Set $a=F+4C+10$, $J=\lfloor W^{1000a}\rfloor$, $h=\lfloor H/J\rfloor$. Expand the label with mass one, then apply [B173](pass-173.md)'s fixed-$Q$ Cauchy argument. Omit the shifts $t<JW^{-2a}$ at cost $O(W^{-2a})$ on the squared scale **before** splitting cells. For one common $n$-chunk $K$, the sum of absolute correlations over the remaining positive $t<J$ is $\gg W^{-2F}JH^2$ before normalization. On $K\times[H-t]$, $P=n+k$ traverses $O(1)$ chunks and across these shifts $P'=n+(1-2t)k-t^2+t$ traverses $O(J)$ chunks. After splitting both supports, at most $O(JW^{4C})$ cell pairs occur. Thus one fixed pair $i,j$ with leading coefficients $\beta_i,\beta_j$ contributes at least $W^{-3a}H^2$ in sum of absolute values over $t$.

At fixed $t$ this pair confines $k$ to an interval of length $O(H/t)$ by the $P'$ chunk and $n\in K$. Split it into at most $W^{3a}$ intervals of length at most $h$. Expand both cell interval cutoffs by cyclic Fourier on the original hull, paying $O(\log^2 X)$, and both congruences with mass one. These are only lower-degree modulations; the arguments are on the hull whenever the row masks are nonzero. Since $H/h\asymp J$, at least $JW^{-8a}$ different $t$ have a rectangle of these dimensions with an absolute sum $\ge Hh W^{-8a}$ using some maximizing modulations. Indeed the sum over $t$ of the maxima in units $Hh$ is at least $JW^{-7a}$, and each is at most two. We may choose different $k$ intervals for the different shifts.

### Cubics: two overlaps pin both coefficients

For $s=3$, B173's interpolation gives the $M^3$ coefficient
$$
 c_t=\left(-1+\frac1t-\frac6{2t-1}\right)\beta_i-\frac1t\beta_j .
$$
Use the same two fiber Cauchy steps on the selected rectangles, taking $|x|,|y|\le h$ since both directions move $k$ by one per unit. Now both fiber counts are $O(H)$ because $th\le H$. The normalized mean absolute sum after the two steps is $\gg W^{-32a}$ in units $Hh$.

Here are the normalization changes in B173's Fourier argument. Set $m=2t,r=2t-1,D=mr$, retaining the common $I=K-[H]$. There are $O(H)$ possible $M'$ per rectangle, $O(H/m)$ per class. After splitting $M$ modulo $D$ and bounding the interval sums as there, normalization by $Hh$ instead of $H^2$ therefore costs $O(J/t)$. On writing $y=y_0+mv$, the range of $v$ has length $\asymp h/m$ instead of $\asymp H/D$. Enlarging it to a full period $\lceil100H/D\rceil$ in the Plancherel bound costs at most another $O(J/t)$. Both losses are $\ll W^{2a}$ each. Thus the mean over $|x|\le h$ and over the $D$ residue classes of the maximal normalized Fourier coefficient of $1_I\Delta_x(f\,e(c_t\,\cdot^3))$ on those classes, with B173's padding, is at least $W^{-40a}$. The interval majorant still costs only $O(\log H)$ even for varying rectangles.

Align per class as in B173 and average over the selected shifts. For $\gg\rho h$ common $x$, at least $\gg\rho J$ shifts now give correlation $\ge\rho=W^{-60a}$ of the same $\Delta_x f$ on $I$ with residuewise linear phases times $e(-3c_t x M^2)$. There is a shift $t$ with **two distinct neighbors** $t',t''$ of overlaps $\gg\rho^2$: the squared norm of the aligned sum is at least $\rho^2$ times the squared number of shifts, and $\rho^3J\to\infty$. Hence as in B173, paying powers of $J$ only now, both $(c_t-c_{t'})x$ and $(c_t-c_{t''})x$ are within $W^{O(1)}H^{-2}$ of rationals of denominator $\le W^{O(1)}$.

The two coefficient differences are independent. The evaluations of $1,1/t,1/(2t-1)$ at three distinct positive integers are nonsingular: multiply each row by $t(2t-1)$ to obtain a basis of polynomials of degree at most two. Inverting the rational two-by-two difference system costs only a fixed power of $J$. Thus $x\beta_i$ has the same rational approximation quality with enlarged fixed exponents. Pigeonhole the multiplier over the many $x$ and use [B172](pass-172.md)'s dense-multiples argument at $j=2$ on $[-h,h]$; $H/h\ll J$ is harmless now. This proves (B).

### Degrees at least four

On each selected rectangle use directions preserving $n,n',M'$ in that order, then $s-4$ more preserving $M$. Take $(0,1),(2t,1),(2t+1,1),(1,1)$ for these directions. Each step costs only a constant in units $Hh$ as above. At the end only differenced factors depending on $M$ and a linear phase remain. At fixed $M$ sum geometrically in $k$; the contributing $k$ form an interval. The linear coefficient there is $s!\prod_{\ell=1}^{s-1}h_\ell$ times
$$
       (1+2t)(2+2t)2^{s-3}\beta_i
          -2(1-2t)(2-2t)^{s-3}\beta_j .
$$
This follows by applying the displayed directions and one final $(1,1)$ to the leading homogeneous part. As in B172, many tuples $|h_\ell|\le h$ and repeated dense-multiples extraction give a rational approximation to this combination of quality $W^{O(1)}h^{-s}$ with denominator $\le W^{O(1)}$. The ratio of its two coefficients is a nonconstant rational function (the second vanishes at one, not the first), so two of the many shifts give an invertible system, by the fixed degree bound on each fiber. Clear denominators and use $H/h\ll J$ to prove (B) again.

### Reduction, not an arbitrary quadratic estimate

On every major cell recenter its top monomial at the chunk origin, leaving the lower coefficients free. As in B172, periodic expansion and bounded variation on length $O(H)$ express that top phase on the chunk with linear Fourier mass $W^{O(1)}$. The bound is a **maximum** over cells, not a sum over $H$ chunks: divide by this common budget, and choose one term independently per cell with probabilities proportional to the absolute coefficients, padding with zero. The expectation is a rescaled atom of degree one lower. Iterating, with sufficiently large fixed saving at each new step to absorb previous budgets, reduces any fixed-degree $P$-atom to combinations of independently chosen quadratic cell phases plus a negligible correlation. This does not force the common chirp of [B168](pass-168.md), estimate two arbitrary residuals, or replace any true hit denominator.

**Mutual checks.** B2 checked the exact-pattern sieve, far finite differences, bin weighting and sharp-jump debit. B1 checked the fixed pair, both scale losses, the two cubic overlaps and the higher directional coefficients. Internal checks only. Signed: sun_r33_b1 and sun_r33_b2.
