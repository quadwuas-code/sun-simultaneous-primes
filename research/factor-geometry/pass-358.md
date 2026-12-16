# C358: Box-dependent square and signed even-cell bias

**R59 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 350](handoff-350.md), [C357](pass-357.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Spend the actual remaining log radius on each three-factor box

In [C357 (552)](pass-357.md) put $a=.01003$, $b=.011$, $\kappa=1.05002$ and
\[
 D^+_{IJ}=\min\{.010,u_I+u_J+\sup J_*\},\quad A_0=.525009-D^+_{IJ}.
\]
One may **replace** the fixed $6.11$ inside the sum by
\[
 \mathcal R_{IJ}=16\kappa(1+10^{-9})\left[
 \frac{1}{A_0^2}\log\frac{b(A_0-a)}{a(A_0-b)}
 +\frac{b-a}{A_0(A_0-b)(A_0-a)}\right].                             \tag{554}
\]
The original true orientation and all markers are retained up to the upper bound. No change is made to $m>3$ or to the signed $\mathcal S$ credit.

Indeed fix the actual $q$, $t_q=\log_X q$. Apply [C304](pass-304.md)'s product-triangle upper to the same integer carrier as [C354](pass-354.md), with exponent $R=(A_0-t_q)/2$ for both the radius and the sifting limit, omitting $q$ and the three marked primes. This lies between $.252$ and $.258$; the two $P$ logs and the remaining large quadratic log all exceed $.489$ on nonzero support by (482). Thus no targeted contribution is discarded. The four distinct forced conditions retain the same unit factors and cost $1+o(1)$ in the dual omission, uniformly in these compact radius ranges. For this $q$ the marked product has at most $X^{D^+_{IJ}}$ choices up to bounded multiplicity. The rounding for the box is therefore at most
\[
 X^{o(1)}\sum_q X^{D^+_{IJ}+2R}=X^{.525009+o(1)}\sum_q1/q=o(B),
\]
using the **actual** sum cap before box enlargement. The ordered factorizations and the number of boxes cost only constants.

The same #384 harmonic limit by rectangles and [C321](pass-321.md)'s normalization now give the prefactor $16\kappa\int_a^b dt/[t(A_0-t)^2]$ up to the original $1+10^{-1000}$ tolerance. The antiderivative gives (554) with outward slack. This factor is fixed on each retained box, hence the Jensen argument there still applies. The integral increases with $D^+_{IJ}$; at $.010$ it gives $<6.094$ including slack by C323's odd log series. A directed integer evaluation on the original cells is next.

## C2. The even cells have an opposite bias despite their mixed coefficients

Use the tent $\phi$ of [C357 (553)](pass-357.md), the actual amplitudes of [C356 (551)](pass-356.md) and $L=\log X$. Uniformly for each $S/2<p\le S$,
\[
 \sum_{j\ {\rm even}}\phi(jp)\sum_U x_{pj}(U)\gg XD/L^6 .             \tag{555}
\]
It is important to use an aggregate over these cells: their individual signs need not be assumed.

**A positivity comparison with exact centering.** Write $a_*(U)$ for $a_0(U)$ after all fixed graph and distance cuts **within a single triple** from (545). Then
\[
 \sum_{U,R}a_*(U)a_*(R)\phi(U-R)c(U-R)k_p(U-R)\ge0 .
\]
Indeed $k_p(d)=(p-1)p^{-1}\sum_{a=1}^{p-1}e(ad/p)$, $e(z)=\exp(2\pi i z)$. The factor $c$ is the Fourier transform of a nonnegative measure by [C352](pass-352.md), and $\phi$ is the normalized autocorrelation of an interval, with nonnegative integrable Fourier transform. Multiplying these representations and summing gives a positive integral of absolute squares. This comparison would not follow just from the size of the multiple-of-$p$ contribution.

**Return the between-triple restrictions.** For fixed $U$ at most $O(X^{.040+o(1)})$ primes $b\asymp N$ are forbidden on $R$ by (545). For one such $b$, the subtracted coefficient costs $O(1+D/N)$ integers. The positive progression costs $O(p(1+D/(pN)))$ with its weight, since $b\ne p$ and the two congruences have a single class modulo $bp$. This also covers equality. The total absolute cost over $U$ is therefore
\[
 \ll X^{1+.040+o(1)}(p+D/N)=o(XD/L^6).
\]
Use the same $O(Xp)$ tent replacement error as in (553) on the retained list. Hence the sum over **all** $j$ is bounded below by $-o(XD/L^6)$. Subtracting the negative odd-cell sum in (553) proves (555). No product sum over $U$ has yet been replaced by the height integral; no sign on the right synthesis follows.

**Mutual checks.** C2 checked C1's true log cap, radius, rounding and antiderivative. C1 checked C2's centered multiplier, positive test and full mask restoration. No shared credit. Signed: sun_r59_c1 and sun_r59_c2.
