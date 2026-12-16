# C218: A positive polynomial upper and a gradient slice

**R42 Persistent. 55/100 (+0) on every-start prime pairs.** Classically C1 preserves cancellations in nonnegative sums of low-conductor tests on the larger dyads. C2 bounds the terminal correlations using the area of a near-singular set. These do not yet close the assigned tests.

## C1. Positive sums of progression tests on the larger dyads

Take $T\ge M^{1.020}$ in [C207](pass-207.md). On each row, band and cell let
$$
 A_*(x,a)=\sum_{m\le D^4} A_m(x\bmod m,a\bmod m),\qquad |A_m|\le1,
$$
be **nonnegative on the legal pairs** of [C204](pass-204.md)'s common reference; the summands may have either sign. The reference draws a uniform legal offset and an independent uniform first-factor unit modulo the common lcm. With $A=M^2/T$, the semiprime hits of (243) before the optional deletions satisfy
$$
 \boxed{\displaystyle
 \sum_{\rm hits} A_*(k,p)
 \ll \frac{S(n) A}{R^2 L^3}\mathbb E_{\rm ref} A_*+e_{n,g,T,I}.} \tag{299}
$$
The nonnegative error has sum $o(B_n)$ over these dyads, bands and cells on all but $o(|E|)$ rows, uniformly in the choices. In particular we need not pay the reference absolute values of the summands separately.

At each prime power of the lcm extend $(k,p)$ to a random legal pair: keep each legal coordinate, resample each illegal coordinate independently and uniformly from its legal set, independently at different primes. Projecting this rule to $m$ uses only residues modulo $m$, by lifting and CRT. The expected pullback $\widetilde A_*$ is nonnegative, with summands still bounded by one. It agrees on actual hits. Under the uniform complete mean in $k,p$, conditional on all local bad flags $\ell\mid(n+k)(n+k^2)$ and $\ell\mid p$ used by the two upper sieves, the resampled pair has exactly the reference distribution. Indeed even after fixing every such flag on the lcm, each retained coordinate is already uniform on its legal set.

Use [C201](pass-201.md)'s enlarged $k$ intervals of length $O(p/R)$ and its offset sieve. Keep the actual first primes through the discrepancy step. At each $m$ expand in the $\le m^2$ residue pairs; fix also $n\bmod m$ for the pullback. The [C196](pass-196.md) discrepancy argument applies termwise to the corresponding fixed prime and offset subsets, taking absolute errors before the arbitrary coefficients. The multiplier $R^2\sum_{m\le D^4}m^3\ll M^{.000020}$ fits the $.00012$ saving. Thus the errors fit (299) by the same Markov argument.

For the $1/p$ center complete $k$ first, **before** enlarging the interval factor to $O(1/R)$ by positivity of the reassembled mean. Per $p$ before division by $p$, rounding costs $O(M^{.000044+o(1)}\sum_{m\le D^4}m^2)$ by C204's class expansion. Now majorize the prime sum in the band by the one-variable block upper for $p$ in C201. Completing $p$ costs the same rounding bound before its $1/R$ factor, expanding $p$ classes and bounding the completed offset sieve mean by a constant. Both errors are negligible since $A\gg M^{.501}$. The complete joint mean factors as $\mathbb E_{\rm ref}A_*$ times the two sieve means by the conditional calculation above. These are $\ll S(n)/L^2$ and $\ll1/L$ on comparison-good rows, proving (299). This gives an upper for bounded-complexity frequency sums, not arbitrary functions of the full reference unit.

## C2. Slice the gradient before paying a small determinant

Use a planar terminal sum as in [C215](pass-215.md), normalizing a square of side $R$ by the lattice density times $R^2$. Let its phase be $TF$, $F$ real. Suppose on a fixed enlargement
$$
 \|\nabla^2F\|\asymp K,\qquad R^{i-2}\|\nabla^i F\|\ll_i K\quad(i\ge2),
$$
and the amplitude is smoothly supported inside the square with derivatives of order $i$ bounded by $X^{o(1)}R^{-i}$. Let the primal fundamental cell have diameter $O(1/L)$ with $RL\gg1$. Put $Z=\sqrt{TK}$, and for $D>0$ let $P_D$ be the area fraction of this enlargement with $|\det\nabla^2 F|\le 4D$. All scales and their inverses are polynomially bounded in $X$. Then the absolute normalized sum costs at most
$$
 \boxed{\displaystyle X^{o(1)}\left[
  \frac{1}{RZ}+\frac ZL P_D+\frac{Z^2}{L^2}+\frac{K^2}{LRD}
 \right].}                                                        \tag{300}
$$
Unlike a uniform lower bound for the determinant on a tiny square, this pays for the near-singular set **in area**. The line estimate without testing the determinant is $X^{o(1)}((RZ)^{-1}+Z/L)$.

If $RZ<1$ or $Z>L$, use the trivial sum. Otherwise apply [C216](pass-216.md)'s smooth Poisson box argument at side $1/Z$, now in two dimensions: it suffices to bound the area fraction with $T\nabla F$ within $X^\epsilon Z$ of the dual lattice. Indeed the dual has separation $\gg L$ and arbitrarily many integrations by parts are available for each fixed $\epsilon>0$. We allow $X^{O(\epsilon)}$ losses below, then take $\epsilon$ arbitrarily small.

Cover by boundedly many smaller rectangles with coordinate axes in two primal lattice directions of length $\ll1/L$ before normalization, making a uniformly nonzero angle. Choose the first near a large absolute eigenvalue direction so $|F_{xx}|\asymp K$. Such directions follow by rounding sufficiently large constant multiples of $1/L$ times the desired vectors, then using unit vectors as the coordinate axes. The third derivative bound preserves the choice on each rectangle. In these coordinates the two partials $TF_x,TF_y$ must each be within $X^\epsilon Z$ of a grid of step $\gg L$. The coordinate determinant of the Hessian equals the physical one times a constant bounded above and below in magnitude.

For fixed $y$, on any $x$ interval of length $s$ the first grid test costs length
$$
 \ll X^\epsilon\big(s Z/L+Z/(TK)\big)
$$
by monotonicity and the derivative bounds. This proves the line estimate. To apply it on the small-determinant portion, cover $|\det\nabla^2F|\le D$ by $O_\epsilon(X^\epsilon)$ intervals per line inside $|\det\nabla^2F|\le 4D$. Indeed on subintervals of length $RX^{-\epsilon}$ Taylor approximate the physical determinant to error $<D/4$ by a polynomial of sufficiently high fixed degree using the scaled derivative bounds $O_i(K^2)$; take its sublevel set at $2D$. Integrate the lengths over $y$. This gives the first two terms of (300).

On the rest use $u=F_x$ in place of $x$. The Jacobian has size $\asymp K$ and $u$ ranges over an interval of length $O(KR)$. We may work on a rectangle in $(u,y)$: by taking the original rectangles small enough and extending the $x$ interval by a sufficiently large fixed factor inside the chart, monotonicity and $|F_{xy}|\ll K$ give the inverse on the product of the two projected ranges. At fixed $u$ the $y$ derivative of $F_y(x(u,y),y)$ is the coordinate Hessian determinant divided by $F_{xx}$. Its scaled derivatives of every order are $\ll_i K$, by implicit differentiation. On the portion retained this derivative has magnitude $\gg D/K$. Cover by dyadic sizes $a\gg D/K$ and intervals where the magnitude is comparable to $a$, by the same polynomial approximation applied to the derivative. The second grid test costs relative length at most
$$
 X^{O(\epsilon)}\min\{1,Z/L+ZK/(TRD)\}
$$
on the full $y$ interval, summing the interval errors. The first grid test in $u$ costs a fraction $\ll X^\epsilon(Z/L+1/(RZ))$. Multiply, using the trivial second test against $1/(RZ)$, to get (300).

This is a planar estimate at fixed cofactor. It does not yet average the determinants over difference directions or bound the full four-dimensional test (296).

**Mutual checks.** C2 checked the legal-coordinate pullback, positivity before majorization, row cost and rounding exponents. C1 checked the grid projections, inverse-coordinate domains, dyadic polynomial covers and near-singular factor in (300). Internal only. Signed: sun_r42_c1 and sun_r42_c2.
