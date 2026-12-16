# C356: Three-factor lobe and a signed same-cell identity

**R59 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 350](handoff-350.md), [C355](pass-355.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Use the exact negative three-factor lobe before the upper square

Keep **only** $m=3$ in [C355 (548)](pass-355.md)'s $\mathcal H:s>0$ export. Use [C322](pass-322.md)'s $x_1<x_2<x_3$, $D=x_1+x_2+x_3$, $a=(x_1+x_2)/2$, $b\ge0$ and $G=\psi*g_{x_1,x_2}$. The forced band gives $D>.001998046875+2\alpha>.002$. Thus
\[
 (-C)_+=1_{b>D/2}\frac J\theta\{G(b-a-x_3)-G(b-a)\}
 \le 2J\,\mathcal T(x_1,x_2),                                       \tag{550}
\]
where $\mathcal T$ is the explicit upper below. Indeed at $b\le D/2$ the two lobes together give $C\ge0$. At $b>D/2$ we have $b>.001$, so $H(-b)$ in (482)'s sign split vanishes and the displayed difference is nonnegative. No density or pairing of the $b$ values has been assumed.

**Uniform loss from actual smoothing.** Let $h=1/15000$ and $Z$ be the sum of twenty independent uniforms on $[-h/2,h/2]$ representing [C314](pass-314.md)'s prescribed convolution before its last bump. Then for $x\le y$ put
\[
 \mathcal T(x,y)=\mathbb E\min\{x,((x+y)/2-|Z|)_+\}
  =x-2\{L((y-x)/2)-L((x+y)/2)\},
 \quad L(v)=\frac{\sum_{j=0}^{20}(-1)^j\binom{20}j((10-j)h-v)_+^{21}}{21!h^{20}} .
\]
Here $L(v)=\mathbb E(Z-v)_+$: integrate over $[0,h]^{20}$ after reflection about each midpoint and use inclusion-exclusion on the coordinates exceeding $h$. Symmetry gives the second equality. By [C317](pass-317.md)'s unimodality argument the convolution before the last bump peaks at zero, and the final probability average cannot raise its supremum. Dropping $G(b-a)\ge0$ and using $\theta\ge1/2$ proves (550).

The envelope is nondecreasing in both sorted inputs and is **strictly less** than $x$ for $0<x\le y$ with $y-x<20h$, by positive density of $Z$ in the interior. This improves the actual pointwise majorant on that subrange; it need not imply a positive count there. The other $m$, the exact $\mathcal S$ credit and the separate comparison on unmarked rows do not change.

## C2. Complete the signed common-prime, same-cell test to positive squares

Expand the two centered factors in [C350 (539)](pass-350.md). Keep the same CRT prime $S/2<p\le S$ on both sides and require $d=U-R,\ e=W-T$ in the **same** $I_{pj}=[jp,(j+1)p)$, $j\in\mathbb Z$. Call this signed subexpression $Z$; all original weights, cuts and graph restrictions stand. Write $D=X/V$, $k_p(d)=(p-1)(1_{p\mid d}-1/p)$, and
\[
 x_{pj}(U)=a_0(U)\sum_{\substack{R:\ U-R\in I_{pj}\\(U,R)\ {\rm admissible}}}
                a_0(R)c(U-R)k_p(U-R)
\]
with [C353 (545)](pass-353.md)'s full within-side rules. With $d\nu=E^0dt$ exactly as in [C343](pass-343.md),
\[
 Z=(V/X)^2\sum_{p,j}\iint
 \left|\sum_U x_{pj}(U)U^{i(t-t')}\right|^2\,d\nu(t)d\nu(t')
       +O(X^{.58493+\gamma+o(1)}).                                    \tag{551}
\]
This also holds restricting to any set of $(p,j)$, with the identical restriction on both sides.

**Return cost on this new carrier.** Put $B_j=(1+|j|p/D)^{-3}$. Since $D\gg p$, each cell has
$\sum_{d\in I_{pj}}|c(d)k_p(d)|\ll pB_j$
by Schwartz decay and its single multiple of $p$. The unrestricted square expands with $G(U,W)$, whose full absolute row costs $\ll M X^{o(1)}$ by (525). The same cell bound and $\sum_j B_j^2\ll D/p$ thus cost
\[
 \ll (V/X)^2 X M X^{o(1)}\sum_p pD
 \ll X^{.58501+\gamma+o(1)}
\]
even absolutely. The upper-lag tails cost arbitrary powers by (525) for each polynomially bounded coefficient sum. The lower-lag deletion has at most $O(X^{.52493})$ choices of $W$ per $U$. For each fixed $U,d,e$ the forbidden cross-side pairs, including $(U,W)>1$, force $W$ or $W-e$ divisible by one of $O(X^{.01875+o(1)})$ neighbors of the slot primes of $U(U-d)$. On the upper lag range this costs $O(X^{.01875+o(1)}(1+X^{.52518}/N))$ choices, $N=X^{1/3}$. The latter two deletions therefore replace $M$ by $X^{.52493}$ in the display using $G\ll X^{o(1)}$. These are direct costs after the matched-cell restriction, not reuse of an unconditioned signed deletion. The size of the surviving positive square is not yet determined.

**Mutual checks.** C2 checked C1's sign split, original smoothing and positive-part integral. C1 checked C2's cell norms, cross-side return and original two-height squares. No shared credit. Signed: sun_r59_c1 and sun_r59_c2.
