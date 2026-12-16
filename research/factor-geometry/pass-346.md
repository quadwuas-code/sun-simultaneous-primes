# C346: Two-stage signed completion and closely spaced primes in the outer band

**R58 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 340](handoff-340.md), [C345](pass-345.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. A shorter unforced divisor gives signed completion through five new primes

Use the polynomial part of [C345 (528)](pass-345.md), **without** its last subtracted remainder. Expand each $H_j$ into monomials on old tags. For each choice let $E$ be its $j$ new primes and zero, one or two old primes, each with its original side condition. Let $\sigma=\sum_{p\in E}x_p$, $x_p=\log_X p$. Separate the forced primes from the detector by writing
\[
 W_E(v)=\sum_{T\subseteq E}(-1)^{|T|} w_\theta(v+x_T),
 \qquad x_T=\sum_{p\in T}x_p .
\]
Here $w_\theta$ is [C309](pass-309.md)'s original midpoint with [C320](pass-320.md)'s exact seed. Put $f=W_E$ unless $j\ge4$ and $b=.52220-\log_X q-\sigma<.501$. In that case multiply $W_E$ by a smooth decreasing cutoff from one at $b-.0004$ to zero at $b$. Use the survival function of a translate of twenty uniform variables of width $2/101000$ convolved with a smooth probability bump fitting the leftover width. The translation centers their sum on the transition. Define
\[
 C'_E=-J\sum_{d\mid N,\ (d,\prod E)=1}\mu(d) f(\log_X d).
\]
With $f=W_E$ this is exactly $C$. Let $\widetilde S$ be the indicated polynomial sum with $C'_E$ on all [C342](pass-342.md) rough integer marks before the other cuts. Then
\[
                         |\widetilde S|<1.5\cdot10^{-7}B .             \tag{530}
\]
No claim yet on the cutoff boundary or six-mark return.

**Two-stage first excess.** Expand small-prime survival in descending order first on $(X^a,X^\alpha]$, $a=.0000015$, to product cutoff $X^y$ with $y=.00279$ for $j\le3$ and $.00259$ otherwise. On finished branches expand the remaining primes $\le X^a$ separately to $X^{.00018}$. In all finished terms the small and prescribed parts separate uniquely, with prescribed and first-stage primes assigned by their actual bands and sides. The exponent $\log_X q+\sigma+\sup\operatorname{supp} f$ is at most $.522$ or $.52220$ respectively, so rounding has exponent at most $.52220+.00259+.00018=.52497$ in both cases. Count the combined integer $q(\prod E)d$ with subpower divisor multiplicity, not independent maximal ranges; this applies also on the first crossing.

Every $f$ is smooth on the full line and supported in $[.484,.501]$ eventually: two differences kill the affine region and $\sigma\le.014$. For a finished small product $m$ the complete divisor series is [C311](pass-311.md)'s with the $E$ Euler factors omitted, not forced; all prescribed densities have already been paid. On $\Re s=-1/4$ the same #384 extraction costs $m^{1/4}X^{o(1)}$ since omissions are at large primes. Mellin inversion with kernel $L\int f(v)X^{sv}dv$ costs $X^{-.484/4+o(1)}$ there after integration, by parts, with rapid tails beyond $X^2$. There is no pole. Derivatives of fixed orders are bounded independently of $X$ and the labels, including first variation in the moving $\theta$. Thus finished terms are $o(B)$.

**First crossing.** Every prime through $X^a$ remains forbidden. Force the crossing product $m$ and use [C309](pass-309.md)'s square to that small threshold at radius $X^{.000012}$, with multiplier $<1.5$ by the dual mean $2a+o(1)$. Separate any subset of the primes of $m$ in $d$, costing $2^{\omega(m)}$; the remaining rough squarefree divisor costs at most $(.501/a)^2+o(1)$ in total density by the [C316](pass-316.md) prime estimate. A repeated $q$ costs $1/q$. We used $|f|<1$ by two differences of height $\le.004$ and at most five further differences. Rounding has exponent $\le.52220+.00259+\alpha+.000024<.52501$.

After rounding, the crossing density including the overlap multiplier has limsup at most
\[
 (\alpha/a)^4\exp\left(4\int_0^1(e^{\lambda u}-1)\,du/u-\lambda y/\alpha\right)
\]
by the same tilt as [C342](pass-342.md). At $\lambda=3.4,3.3$ respectively the exponent is below $-72.8,-64.44$ by the positive series through 20 with geometric tail. Including $(\alpha/a)^4$, the remaining multiplier in $B$ units is below
\[
 \frac{1.1(.1)^2}{7\cdot10^{-8}}\frac{1.5(3\cdot10^{-7})}{a^2}
           (.501/a)^2(\alpha/a)^4<e^{66.3}
\]
using C316's survival formula at $a$. By [C344](pass-344.md)'s masses the prescribed coefficient sums are $<.000017$ and $<6.4\cdot10^{-11}$: use $.004^j/j!$ times $1.44^2$ at $j=2$ and $(1+1.44)^2$ thereafter. The total relative cost is below $3\cdot10^{-8}$.

**Tiny crossing.** Apply [C324](pass-324.md)'s full Fourier-product bound to $f$, forcing the first-stage product and $E$ outside both auxiliary lists at harmonic cost at most $(\alpha/a)^4 2^7$ in limsup including their Fourier factors (omissions cost $1+o(1)$). Rounding fits $.011+.014+.00279+.00018+a+.452+.04<.521$. The tilt now has $U=.00018/a=120$ and $\lambda=4.6$, giving exponent $<-440$ by (522). The prefactor $e^{91}$ still suffices before the extra forced multiplier and the Fourier integral. Indeed $\|f\|_1<1$, $\|f^{(16)}\|_1<10^{96}$ by Leibniz, using the original twenty smoothing factors and cutoff derivative bounds $101000^k$ through order sixteen. Thus $\int (1+|t|)^{13}|\widehat f(t)|dt<e^{240}$ by splitting at $10^6$ and integrating by parts outside; the extra smooth bumps give the separate uniform rapid majorant as before. The tiny crossing costs $<e^{-80}B$, proving (530).

## C2. Pay genuinely different primes close inside a product

On the same outer band [C343 (525)](pass-343.md), let $Q_0=X^{.075}$ and replace $a_0$ by $a_*$ in **all four products**, where $a_*$ keeps the original ordered squarefree triples with pairwise prime distances $>Q_0$. Call the resulting signed sum $D_1^*$. Then
\[
 |D_1-D_1^*|\ll X^{.58493+\gamma+o(1)} .                             \tag{531}
\]
This is an alternative deletion from $D_1$, not an assumption that [C345 (529)](pass-345.md) applies inside a further mask.

**Close prime pairs.** In [C342](pass-342.md)'s angular estimate for $m=1$ restrict the polynomial to discarded triples. Its integrated square is now
\[
 \ll (NQ_0+VQ_0^4/N)X^{o(1)}\ll X^{.457+o(1)} .
\]
Indeed in the log transform at $|s|\asymp V$ fix two slots at distance $\le Q_0$, distinct. Their product polynomial has squared integral $\ll (N^2+V)NQ_0 X^{o(1)}$ by the dual sampling inequality of [C339](pass-339.md), since each product occurs at most twice. The remaining slot costs $N^{1/2}X^{o(1)}$ by #384 at these heights, before the total $N^{-3/2}$ normalization. Subtracting its equalities or intersecting two or more close-pair conditions involves at most $O(N Q_0^2)$ tuples by connectedness; count them trivially. Inclusion-exclusion and the two Plancherel steps prove the display.

For $a_*$ the full bound (523) and its angular input persist with **all** marks, also on $|v|\le C Y$, $V\le Y\le X$, with $Y$ replacing $V$ in the angular bound for nonprincipal characters. Indeed nonprincipal shifts need only $|s|\le C'Y$ by [C326](pass-326.md). For one fixed prime, the two free prime slots close to one another have normalized squared integral $\ll Q_0 X^{o(1)}$ by the same product estimate when $Y\le N^2$, and $\ll Y Q_0 N^{-2}X^{o(1)}$ otherwise. Both fit $Y/N$. If one free slot is close to the mark, its $O(Q_0)$ choices cost less than a free prime bound; subtract any further intersections by counting at most $O(Q_0^2)$ choices. With two or three marks, keep their own distance test and delete at most $O(Q_0)$ values from any remaining single slot. For no marks the preceding calculation uses $(N^2+Y)$ and likewise fits $Y$. Principal characters here use only the original annular input, not the enlarged interval.

**Return.** In [C344](pass-344.md)'s character identity (valid also with both marks empty, unlike (527)), Cauchy now prices the difference of full amplitudes at $S^4 V X^{.457+o(1)}$ in square. The two full squared norms integrated in $d\nu\,d\nu$ cost at most $MS^2 V X^{o(1)}$ by (523) and [C343](pass-343.md)'s full row bound. Their mixed error therefore costs at most exponent $(.577+.58501)/2+\gamma$. Returning each full square through (525) proves (531). This does not yet require distances between primes from **different** products.

**Mutual checks.** C2 checked both stopping products, forced Euler omissions, first and tiny crossing constants in (530). C1 checked the close pair mean, connected intersections, marked extensions and full-to-outer return in (531). No shared credit. Signed: sun_r58_c1 and sun_r58_c2.
