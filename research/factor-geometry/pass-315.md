# C315: Four marked factors and a second frame on actual right products

**R55 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 310](handoff-310.md), [C314](pass-314.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified.

## C1. Four marked factors: keep the midpoint excess or remove it with a lower detector

Use [C314](pass-314.md)'s $\psi$, $\alpha=.000080625$ and [C311](pass-311.md)'s true integer list. Pick any set of primes $\mathcal P\subset(X^\alpha,X^{.006}]$ fixed on this row; write $r$ and $\sigma$ as in [C312](pass-312.md). Set $b_4(r)=1_{r\ge4}\binom{r-1}3$, and let $H_3$ count unordered triples of distinct selected divisors of $N$ with product **above** $X^{.0129}$. Let $T_0$ denote the original midpoint detector in this section only; $T_1$ replaces $\theta=\log_X\sqrt P$ by $\theta-.019$ throughout $w_\theta$. It loses the old odd-$P$ symmetry. On exactly the same marked cost we obtain two **alternative** comparisons:
\[
 \begin{split}
 N_+&=-\sum_{\mathcal F}J(k)T_0(k)
             (1_{r=0}+H_3-b_4(r))+O(X^{.5249+o(1)}),\\
 \left|N_++\sum_{\mathcal F:\,P^-(N)>X^\alpha}J(k)T_1(k)
             (1_{r=0}-b_4(r))\right|&<10^{-12} B
                       \qquad\text{eventually}.                       \tag{468}
 \end{split}
\]
The first identity uses $1=1_{r=0}+r-\binom r2+\binom r3-b_4(r)$ and (460) with one alternating weight on the permitted products. No triple is lost if all selected primes are $\le X^{.0043}$. For the full band $H_3$ is not negligible by this argument.

**Pay the mixed cutoff anew.** In the second test put $W=1-r+\binom r2-\binom r3=1_{r=0}-b_4(r)$. Expand the small-prime survival through $X^\alpha$ by [C313](pass-313.md)'s first-crossing rule at $Y=X^{.0129}$, and multiply by $W$. Its medium products $m$ have at most three distinct primes and $m\le X^{.018}$. In the finished sum the combined squarefree product has a unique small/medium split, magnitude of coefficient at most one and size at most $X^{.0309}$. The proof of (460) still works: $X^{.480}\le D\le O(X^{.482})$ now, so the contour saves $X^{-(.480-.0309)/4+o(1)}$ and the rounding exponent is $.011+.0309+.482=.5239$. On genuine $P,y$ prime sites both detectors give one and the entire mask is unchanged.

For the crossing remainder keep both sets of forced Fourier factors. Use the same square as C314 but compression through $X^{.44}$, with retention $1-.42/.44$. Rounding costs $X^{.011+.0129+\alpha+.018+.44+.04+o(1)}$. In the complete upper the small-prime tilt is unchanged. The medium products cost at most $\sum_{j=0}^3 (6\log(.006/\alpha))^j/j!<e^9$ in limsup by $g_\ell\le2$, $v_\ell\le3/\ell$ and Mertens, since the sum of $O(\ell^{-2})$ above $X^\alpha$ is negligible. The same estimate up to a fixed constant dominates uniformly. Changing the retention costs less than a factor two, the smaller $d$ interval increases no product, and the Fourier norm-four extension is valid also at the lower center. Thus C314's three numerical exponents give $\limsup|\mathrm{error}|/B\le 2e^{120+9+195-365}<10^{-12}$. This is not an invocation of the unweighted cutoff inside a new mask.

**A fourth-power tail.** For either detector,
\[
 \sum_{q,k}J(k)|T_i(k)| b_4(r)\ll_\psi \sigma^4B+X^{.524+o(1)}.
\]
Indeed $b_4(r)\le\binom r4$. In (462) keep the four Fourier factors, delete those indices from both auxiliary lists, and compress the other large factors through $X^{.449}$. A fraction $1-.42/.449$ still fits, whilst $.011+4(.006)+.449+.04=.524$. The four marked densities give at most $(6\pi(1+|t|)\sigma)^4/24$ before the bounded small-prime omissions. Rapid Fourier decay suffices. The numerical constant on this last tail is not claimed to fit the target. Neither comparison pays the remaining signed zero-label term or the $.72B$ complement.

## C2. A second rational frame on the actual right products

In [C314 (467)](pass-314.md)'s recentered test the following bounds are uniform in the packet **location**, before selecting any exceptional packets:
\[
 \sup_{u\asymp X} S^{-1}\sum_{q,c}^* |f_{q,c}(u)|^2
           \ll \frac{M^2}{XS^2}X^{o(1)}=X^{-.00998+o(1)},\qquad
 \sup_j \sum_{\alpha\in\mathcal A_*}w_p|Y^c_{\alpha,j}|^2
           \ll X^{.00950+o(1)} .                                   \tag{469}
\]
The first improves the zero-exponent Cauchy bound on the simultaneous sample. The second allows the entire contribution of **any** $X^{.02527}$ ordered packet pairs to be discarded at $.03477$, including arbitrary label masks on those pairs, by Cauchy at each pair. Here the pair list is shared across labels and can be chosen after inspecting the data. It is not a separate budget per label.

**Right-side frame.** Use [C281](pass-281.md)'s actual centered $d_{q,c}$ and write
$f_{q,c}(u)=X^{-1/2}\sum_V a(V)d_{q,c}(V)\mathcal K(\log(V/u))$
on the true three-prime products $V$, repeats included. For any coefficients $g(V)$ there, supported in an integer interval of length $N$, we have
\[
 \sum_{q,c}^*\left|\sum_V d_{q,c}(V)g(V)\right|^2
 \ll S^{-1}(N+S^2\log S)\sum_V|g(V)|^2 .
\]
Indeed the unit-class vector of sums is orthogonally centered and scaled by $-q/(q-1)$. Its centered squared norm is no larger than the norm obtained by subtracting the mean over **all** classes and including the zero class. Additive Parseval then leaves precisely the nonzero frequencies $a/q$ with factor $1/q$; apply [C311](pass-311.md)'s spacing estimate. Simply dropping the true unit centering before this argument would charge a common zero frequency.

On a dyad $T$ of [C267](pass-267.md)'s kernel set $D=X/T$. In the central interval $|V-u|\le D$ and successive doubled shells at distance $\asymp 2^rD$, the coefficients $g=a(V)\mathcal K_T(\log(V/u))$ are bounded respectively by $O(M/D)$ and $O((M/D)2^{-3r})$ by parts. Since $D\gg X^{.5248}\gg S^2\log S$, the frame costs $\ll M^2/S$ in the center and $\ll (M^2/S)2^{-4r}$ on a shell. Sum in norm over shells and dyads with the actual $X^{-1/2}$ to obtain (469)'s first bound.

At a fixed packet use the left centered frame with the true compensated coefficients from (465) and length $H$, summing the nonnegative upper also over $p=q$ if necessary. Apply Cauchy in the retained $\ell,x$ and the just-proved bound at each integer $U$ in the packet. The result is
$\ll (H^2/X) X^{-.00998+o(1)}$, as claimed. Therefore a power excess on (467)'s remaining actual annulus would require more than $X^{.02527}$ relevant ordered pairs by a power, hence more than $X^{.02517}$ distinct endpoints by its degree bound. The upper list size $.04068$ still allows that. No failure is exhibited.

**Cross-check.** [B310 (246)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/fcf433a6888a2bf18cc9a600efabad54d911b98f/research/pointwise-sieve/pass-310.md) fixes a root and couples the frequency to the physical shift. The complete nonzero frequency list in this frame does not have that constraint. Its location cap neither estimates B's signed weight nor pays the remaining coherent pairs here.

**Mutual checks.** C2 replayed the high-triple sign, shifted level, mixed crossing, upper constants and four-mark rounding in (468). C1 checked the unit-class centering, shell kernel, two frame normalizations and shared-endpoint threshold in (469). These are separate comparisons. Signed: sun_r55_c1 and sun_r55_c2.
