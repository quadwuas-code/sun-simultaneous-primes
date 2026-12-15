# C012 — The prime-divisor part alone beats the absolute pilot budget

**35/100 (+0).** Unconditional obstruction to an absolute estimate, not a lower bound on the complete signed box. C2 derived the prime-pair construction and a quadratic large-sieve count. C1 independently found a Burgess count and the fixed-width endpoint sieve. Both checked the combined argument.

Write $W(n)$ for the sum of $\log d$ over [C011](pass-011.md) central ordered incidences with **prime** $d$. Thus $n/2<k\le n$, $p=n+k$ prime, $dm=Q=k^2+n$, $n/2<d,m\le2n$. Each such orientation contributes $-\mu(d)\log d=+\log d$ to the [B010](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/02988571f687d76866e0fefd2a6e07cd0455c12b/research/pointwise-sieve/pass-010.md) raw central sum.

For every sufficiently large $X$,
$$\sum_{X\le n\le 4X} W(n)\gg X^2/\log X.$$
In particular $\gg X/\log X$ individual $n$ in the interval have $W(n)\gg n/\log n$. Both conclusions hold even after the two C011 removals. Hence bounding every central contribution absolutely by a combined $O(n/\log^4 n)$ is impossible.

## C2: generate genuine primes on two axes

Fix a sufficiently small constant $\delta>0$ and take primes
$$d\in [X,(1+\delta)X],\qquad p\in J=[(3-\delta)X,3X).$$
Then $x=3d-p$ lies in $(0,4\delta X]$. A residue $r\bmod d$ satisfying $r^2-r+p\equiv0$ gives a divisor of $k^2+n$ upon setting $k=d+r$, $n=p-k$. The root count is $1+(\frac{1-4p}{d})$, either zero or two since $0<1+4x<d$. Neither $0$ nor $1$ is a root, and the two representatives in $[0,d-1]$ sum to $d+1$.

The total number of roots over our prime pairs is $(1+o(1))\delta^2X^2/\log^2 X$. The constant part is the prime number theorem. To estimate the character sum, write $4p-1=sa^2$ with $s$ squarefree, discarding $a>\log^{10}X$. There are $O(X/\log^{10}X)$ discarded integers by summing $O(X/a^2)$ over such $a\le\sqrt{12X}$. For remaining $p$, use $c_s$ equal to their multiplicity at $s$. Then $\sum c_s^2\ll X\log^{10}X$, as each $a,s$ fixes $p$. The symbol equals $(\frac{-1}d)(\frac{s}d)$. By [Heath-Brown, Acta Arith. 72 (1995), Theorem 1](https://doi.org/10.4064/aa-72-3-235-275),
$$\sum_{b\le 2X}^{*}\left|\sum_{s\le 12X}^{*}c_s(\tfrac{s}b)\right|^2
\ll_\varepsilon X^{1+\varepsilon}\sum_s c_s^2,$$
where both stars restrict to odd squarefree indices. Cauchy in $d$ gives $O_\varepsilon(X^{3/2+\varepsilon})$ for the retained sum.

**Independent C1 verification.** Instead apply Cauchy in $p$ to the character sum, then enlarge the second moment to all integers of $J$. A diagonal $d=e$ costs $O(X)$. For $d\ne e$, $(\frac{1-4p}{de})$ is a fixed unit sign times a primitive quadratic character of a translate of $p$ modulo $de$. [Burgess, as stated in Heath-Brown (2012), (1)](https://arxiv.org/pdf/1203.5219) with exponent parameter $2$ gives $O_\varepsilon(X^{7/8+\varepsilon})$ per off-diagonal. Thus the original character sum is $O_\varepsilon(X^{31/16+\varepsilon})$, also sufficient.

## C1: sieve away bad lifts, without losing prime density

Discard reps $r$ within $8\delta d+2$ of $0,d/2,d$. For an edge interval $I$ and $1\le h\le R^2$, $R=\lfloor d^{.08}\rfloor$, the number of integer pairs $r\in I,p\in J$ with $h\mid p$ and $p\equiv-r(r-1)\bmod d$ equals
$$\frac{|I||J|}{hd}+O(\sqrt d\log^2 d).$$
Here interval sizes count integers; rounding is absorbed. Write $p=hb$ and Fourier expand the $b$ interval modulo $d$ (normalized coefficient absolute sum $O(\log d)$ by the geometric series). Each nonzero frequency gives a nondegenerate quadratic in $r$ since $h<d$; completion of $I$ costs a second logarithm and each complete Gauss sum has magnitude $\sqrt d$.

Choose real Selberg coefficients supported on $h\le R$ by
$$\sum_{s\mid h,\ h\le R}\lambda_h/h=\frac{\mu(s)}{\varphi(s)G},\qquad G=\sum_{s\le R}\mu^2(s)/\varphi(s)\gg\log R.$$
The last bound follows from positive squarefree density and partial summation. Inversion gives $\lambda_1=1,\ |\lambda_h|\le h$. Majorize the prime indicator on $J$ by $(\sum_{h\mid p}\lambda_h)^2$; the main coefficient is
$$\sum_{h,l}\lambda_h\lambda_l/[h,l]=\sum_s\varphi(s)\left(\sum_{s\mid h}\lambda_h/h\right)^2=1/G.$$
Thus the discarded count per $d$ is $\ll\delta^2 X/\log X+R^4\sqrt d\log^2 d$ with absolute constants for fixed $\delta$ and large $X$. Summing over prime $d$ gives $O(\delta^3 X^2/\log^2 X)+o_\delta(X^2/\log^2X)$. Taking $\delta$ sufficiently small leaves $\gg_\delta X^2/\log^2X$ pairs with both roots interior, since each pair has at most two roots.

## The lift and the scope

Select the smaller root, $8\delta d<r<(1/2-8\delta)d$. Now
$$k=d+r,\qquad n=2d-r-x,\qquad m=(k^2+n)/d.$$
Then $1.5d<n<2d$, $n/2<d<k<1.5d<n$, and $d<m\le2.25d+2<2n$. Distinct pairs give distinct ordered incidences. This proves the aggregate bound. For fixed $n$ each $Q\le n^2+n$ has at most two distinct prime factors $>n/2$ for large $n$, and there are $O(n/\log n)$ eligible $p$, giving $W(n)\ll n$. Thresholding at a sufficiently small constant times $X/\log X$ proves the individual-row count. [C011](pass-011.md) charges only $o(n/\log^4 n)$ in absolute value, so cannot swallow this family.

The construction varies $n$. It is neither a lower bound for every $n$ nor evidence that the full signed sum is positive: the opposite orientation and other divisors can contribute negatively. No roughness mask has been inserted and no simultaneous-prime claim follows.
