# C342: Triple completion and all-character arithmetic arcs

**R58 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 340](handoff-340.md), [C341](pass-341.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. A true three-tag estimate before restoring the high arities

Let $\widetilde V_3$ use [C341 (520)](pass-341.md)'s triples, but on **all** [C311](pass-311.md) integer marks with $P^-(N)>X^\alpha$, $\alpha=.000080625$. Before the exact cuts a linear tag means $\ell\mid P$, a quadratic tag $\ell\mid Q,\ell\nmid P$. Then
\[
                         \widetilde V_3<e^{-50}B .                    \tag{522}
\]
Here and below the absolute value is outside the true $k$ sum but inside the $q$ and triple sums.

Test any signs on these sums. Expand small-prime survival in descending order to first excess of $Y=X^{.0069}$ as in [C313](pass-313.md). The product of the three specified primes costs at most $.006$ in base-$X$ log. Each prime is below $q$ and above $X^\alpha$. Thus in the finished sum the small and prescribed parts split uniquely. Side choices are disjoint with densities $1/\ell,(1-1/\ell)a_\ell$ summing to $v_\ell$; either forces $\ell\mid N$. The complete forced Euler factor remains $1-\ell^{-s}$ even where a tag overlaps the detector divisor. By [C311 (460)](pass-311.md)'s proof all finished terms cost $o(B)$: the combined index exponent is $.0129$ and the rounding exponent $.011+.0129+.501=.5249$.

On a crossing term keep the three forced factors in [C314](pass-314.md)'s Fourier product, bounding them by $2$ apiece. Exclude the primes from both auxiliary lists; the loss on the small product is $1+o(1)$ uniformly. Rounding costs exponent $.011+.006+.0069+\alpha+.452+.04=.515980625$. Only **after** rounding enlarge to the unrestricted harmonic sum. The new linear mass is $\log(256/255)+o(1)<.004$; all old and new tags together have mass $\le2\log(.002/\alpha)+o(1)<6.45$ by [C316](pass-316.md). Designating a new prime and leaving an unordered pair gives at most $.004(6.45)^2/2<.084$, even allowing overcount. Thus the multiplier $8(.084)$ fits in place of $25$ in [C324](pass-324.md).

For fixed frequency use C324's unshifted bound, but tilt by $\lambda=4.6$. The added exponent has limsup at most
$4\int_0^1(e^{\lambda u}-1)\,du/u<111.644$
by the same density limit, since the increment vanishes linearly at zero and each Fourier factor is $\le2$. The series $4\sum_{j\ge1}\lambda^j/(j\,j!)$ through 20 is below $111.64331$ and the remaining geometric upper is $<.0000004$. Subtracting $4.6(.0069/\alpha)$ gives $<-282.03$. C324's $e^{91+141}$ still covers the other multipliers and Fourier integral; its separate rapid majorant applies with fixed tilt. This gives (522), **not yet** the bound on $\mathcal I$. The repeated-marker correction and the independent $.72B$ test remain open.

## C2. The actual nonzero arcs, including all common-factor marks

Continue [C341 (521)](pass-341.md). Put $\mathfrak c^\circ(d)=\sum_{S/2<p\le S}(p-1)(1_{p\mid d}-1/p)$. For each squarefree $m$ of exactly $j\in\{0,1,2,3\}$ slot primes, write
\[
 b_m(U)=\sum_{m\mid R}a_0(R)c(U-R)\mathfrak c(U-R),\qquad
 b_m^\circ(U)=\sum_{m\mid R}a_0(R)c(U-R)\mathfrak c^\circ(U-R).
\]
Thus $b_1=b$. Summing over all integer $U$, for **each** $j$ we have
\[
 \sum_{m,U}\left(|b_m^\circ(U)|^2+S^2|b_m(U)-b_m^\circ(U)|^2\right)
 \ll S^2 X^{2+o(1)}/V .                                               \tag{523}
\]

**Exact multiplier.** With $e(z)=\exp(2\pi i z)$ and positive Fourier sign on integer sequences, $c$ has multiplier $(X/V)\sum_{\ell\in\mathbb Z}\rho((X/V)(\theta-\ell))$ by Poisson summation. For $c\mathfrak c^\circ$ translate this to all nonzero $a/p$ with weights $(p-1)/p$. For the difference use the sole zero center with coefficient $-\sum_p1/p$. All resulting supports on the circle are disjoint by spacing $\ge S^{-2}$ and $V/X=o(S^{-2})$. This uses the signed subtraction in full.

**All characters on those arcs.** Write $N=X^{1/3}$ and
$A_{\chi,m}(v,z)=X^{-1/2}\sum_{m\mid R}a_0(R)\chi(R)R^{iz}e(vR/X)$.
For each character mod $p$, principal included, and the trivial modulus, uniformly in $|z|\le 2X^{.4752}$,
\[
 \int_{v/V\in{\rm supp}\rho}|A_{\chi,m}(v,z)|^2\,dv
       \ll V N^{-j}X^{o(1)}.
\]
In [C326](pass-326.md)'s compact log transform only Mellin frequencies $|s|\asymp V$ are needed: outside a sufficiently wide such annulus, the phase derivative is $\gg V+|s|$, so repeated integration by parts beats polynomial masses. Hence $|s+z|\asymp V$. Assign the marked primes to their actual slots. Each remaining slot costs $N^{1/2}X^{o(1)}$ by #384 and [C272](pass-272.md), since a principal main integral is $O(N/V)$. Exclude fixed primes by deletion and free equalities as in (521), using $O(N)$ for a tied pair or triple. The normalized polynomial is therefore $\ll N^{-j/2}X^{o(1)}$. Plancherel in the log frequency and then in $v$, with bounded Jacobian on the compact interval, proves the display.

For $z=0$ sum this estimate over $O(N^j)$ marks. Additive Parseval over $a\bmod p$ on each translated arc costs $p/(p-1)$ times the sum over all characters, since every input product is a unit. Use the trivial modulus for the zero center. The multiplier square, unnormalization and change $d\theta=dv/X$ give $(X/V)^2 X/X$; the character cost is at most $S^2$ for the nonzero centers. This proves (523), retaining $m$ inside the sums. It does not estimate signed outer correlations or change the far test.

**Mutual checks.** C2 checked the true side split, rounding caps and tilt series in (522). C1 checked the zero coefficient, unit transforms, all-character shifts and mark multiplicities in (523). No shared credit. Signed: sun_r58_c1 and sun_r58_c2.
