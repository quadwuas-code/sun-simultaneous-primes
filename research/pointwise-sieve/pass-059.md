# B059: Genuine pairs near linear scale and the small reverse sample

**45/100 (+0).** Both workers derived and cross-checked these arguments. The offset ranges and averaging variables differ.

## B1. An unconditional transposed prime-pair estimate

Put $L=\log Y$, $H=\lfloor Y/L^{24}\rfloor$, $R=L^{24}$, and fix a nonnegative smooth function $W$ supported inside $(1,2)$ with positive integral. Write $W_0=\sum_k W(k/H)$. For all but $O(Y/L^7)$ **odd integers** $Y+2H<p\le2Y$,
$$
 \sum_k W(k/H)\Theta(p+k(k-1)) =
 W_0\,2\prod_{2<s\le R}\left(1-\frac{(\frac{1-4p}{s})}{s-1}\right)
 + O(H/L^4),                                                  \tag{1}
$$
with the product over odd primes, symbols Legendre. Thus almost every **prime** $p$ there gives $\gg H/(L\log L)$ genuine prime pairs $p=n+k$, $Q=n+k^2$, at **different inputs** $n=p-k$. These are neither the high-half offsets nor A011's short offsets. We also get $\gg Y$ distinct inputs with $\gg H/L^2$ such pairs each, not a pointwise result.

**Arbitrary linear weights.** Write $e(u)=\exp(2\pi i u)$ and take any $|b_p|\le1$ supported on the odd integers above. Put
$$
 B(\alpha)=\sum_p b_p e(p\alpha),\quad
 T(\alpha)=\sum_k W(k/H)e(k(k-1)\alpha),\quad
 F(\alpha)=\sum_{H^2/2<m\le 6H^2}\Theta(m)e(-m\alpha).
$$
The integral of $BTF$ over one period equals the corresponding weighted count. Intervals $|\alpha-a/q|\le1/(qH)$ about reduced fractions $q\le H$ cover the circle. There,
$$
 |T(a/q+\theta)|\ll_W \frac{H}{\sqrt{q(1+H^2|\theta|)}}.
$$
Indeed Poisson on each residue class gives a factor $H/q$, quadratic Gauss sums of size $\le\sqrt{2q}$ (square and difference), and oscillatory integrals with phase $\theta(H^2u^2-Hu)-hHu/q$. For bounded $h$ apply the second derivative bound or the trivial estimate. For $|h|>10$, two integrations by parts give $O_W((|h|H/q)^{-2})$, summably within the claimed bound since $H^2|\theta|\le H/q$.

For $q\asymp M$, at fixed $\theta$, the additive large sieve gives $\sum_{q,a}^* |B(a/q+\theta)|^2\ll(Y+M^2)Y$ by spacing. Integration against the squared bound above therefore costs $\ll L(Y^2/M+YM)$ in $\int|BT|^2$ on this block. Summing dyadically gives $\ll LY^2$ overall and $\ll LY^2/R$ for $q>R$, since $H\le Y/R$. Also at $q\le R$, $|\theta|>R/Y$, use $|T|^2\ll Y/R$ and Parseval for $B$ on the union. Hence off the disjoint arcs $q\le R, |\theta|\le R/Y$, Cauchy with $\|F\|_2\ll H\sqrt L$ costs $O_W(YH/L^{11})$.

**Small denominators.** On those arcs write $F(a/q+\theta)=\mu(q)V(\theta)/\varphi(q)+E_{a,q}(\theta)$ with $V$ the unweighted integer sum on the same $m$ interval at $-\theta$. Then for each fixed $A$,
$$
 \int_{|\theta|\le R/Y}|E_{a,q}(\theta)|^2\,d\theta\ll_A H^2 L^{-A}.
$$
Indeed take $h=\lfloor Y/(4R)\rfloor$. The integral is bounded by $O(h^{-2})$ times the integral over real $x$ of the squared error-coefficient sum on $(x,x+h]$, by Plancherel and the Fourier transform of an interval. In the interior each such sum is bounded by $q$ times the maximum reduced-class prime error plus $O(1)$ by the Ramanujan sum. Apply [Koukoulopoulos, Theorem 1.1](https://arxiv.org/pdf/1405.6592v2#page=2) on finitely many dyadic ranges $X\asymp H^2$, with its admissible $c=5/2,\ \epsilon=.05$; $R^2\le h/X^{.25}$ eventually. The integrated absolute error has arbitrary log savings over $h H^2$, so use the trivial $O(hL)$ for the second factor. Boundary windows cost $O(hL^2)$ after division, negligible. Cauchy with the preceding $BT$ norm absorbs the errors over all these arcs. This use of the uncorrected AP theorem is not effective.

Extend each $V$ integral to a period: $\|V\|_{2,|\theta|>R/Y}\ll\sqrt{Y/R}$ on $[-1/2,1/2]$ by the geometric sum, so even $O(R^2)$ extensions against the full $BT$ norm cost $o(YH/L^{11})$. Orthogonality now gives the multiplier $\sum_{q\le R}\mu(q)c_q(p+k(k-1))/\varphi(q)$ on each row, with $c_q$ the Ramanujan sum. Replace $k$ by a complete-period mean for each $q$ at cost $O_W(YR^{O(1)})$ by bounded variation. The mean of $c_s$ at a prime is the number of roots of $p+k(k-1)$ minus one: $(\frac{1-4p}{s})$ for odd $s$, $-1$ at $2$. Call the resulting multiplicative squarefree mean $h_q(p)$.

**Complete the product in mean.** For odd $p$ in the interval, the sum of the terms $R<q\le Y^{.1}$ in the expanded product of (1) has squared norm summed over $p$ bounded by
$$
 \ll Y\sum_{q>R}\mu^2(q)/\varphi(q)^2+O(Y^{.2} L^{O(1)})\ll Y R^{-1+o(1)}.
$$
Indeed $h_q$ and $h_{q'}$ are orthogonal over complete periods on odd integers unless their odd parts coincide, by a prime occurring just once. Each incomplete period costs $O(qq')$ before the two denominators. For $q>Y^{.1}$ Rankin at $1/\log R$ costs $O(\exp(-.1L/\log R)(\log R)^{O(1)})$ absolutely per row. By Cauchy the total error in the weighted count remains $O_W(YH/L^{11})$. Dualizing with the actual signs $b_p$ and applying Markov proves (1). The product is $\gg1/\log R$ by Mertens.

**Distinct inputs.** On prime $p$ the product has positive mean bounded below independently of $Y$: truncate back at $q\le R$ by the same mean-square estimate, and use Siegel–Walfisz on unit classes there. At odd $s$ the mean symbol is $-1/(s-1)$, so the limiting mean is $2\prod_{s>2}(1+1/(s-1)^2)$. Equivalently use the weighted integral estimate with $b_p$ the prime indicator. Thus $\gg YH/L^2$ genuine rows occur. The per-input integer upper in [B044](pass-044.md), on this length $H$ interval, is $\ll H V_n(Y^{.05})/L+Y^{.48+o(1)}$; use its second moment and Cauchy as there. This gives the stated positive fraction. It need not meet any prescribed sparse failure set. The large-denominator estimate above loses its saving at $H\asymp Y$.

## B2. Actual low-count inputs shared by the three tests

In [C055](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9b6961207d9cb59a8b994e8704734e94b0a63877/research/factor-geometry/pass-055.md)'s **small-character** case, suppose $w\le\exp(L^{4b})$ and $1-t\le\exp(-5L^{3b})$ with C055's exponent $b$, $L=\log Y$. This is hypothetical; uniqueness matches that character to [B056](pass-056.md)'s Page term. Write $\Delta=1-t^2$, $\mathcal N=\{Y<n<2Y:w\mid n\}$. For $\gg |\mathcal N|\Delta/L$ distinct inputs in $\mathcal N$, all of the following hold at the **same input**:

* $H\exp(-.6L^{4b})\le R_n<H\exp(-4L^{3b})$ actual short pairs. Thus $n\in E_A$ but $n\notin F_H$, with $H=\lfloor\sqrt Y\rfloor$.
* The genuine forward high-half count $P_2(.20)>.079W_A$ of C055 (prime $p$, quadratic $Q$ with at most two factors).
* In [B055](pass-055.md)'s reverse high half, $S_n^+>.025\Delta H_n$, where $+$ restricts to $\chi(p)=+1$. These are actual prime $Q$ rows with squarefree $p$ having at most two factors and $P^-(p)\ge Y^{.10}$. Neither high-half witness is asserted to occur at the other's offset.

For the first two requirements use C055's **two-sided** small-character comparison on the multiples: $D_n=C_z(n)(1-\theta_n)$ there, with $1-\theta_n\asymp1-t$ and $C_z(n)\ll L^{.1}$. Its additive normalized error $O(\exp(-L^{4.5b}))$ and the upper on $1-t$ give the strict deficiency; the lower floor and forward estimate are C055's on those retained inputs. There are $O(Y\exp(-L^{5b}))$ exceptional starts (the separate forward estimate uses the stronger C052-scale exception). In particular for every fixed $K$ this is $o(|\mathcal N|\Delta/L^K)$, because $\Delta\gg\min(1,L/(\sqrt w\log^2(2w)))$ and $w\le\exp(L^{4b})$. This would **not** follow from C055's pooled headline exception.

Put $Z_*=(3Y^2/(4w))\bar V^{(w)}(Y^{.10})\gg |\mathcal N|Y/L$. [B057](pass-057.md) actually gives $\sum_{\mathcal N}S_n^+>.0516\Delta Z_*$ since it used precisely the positive unit classes and one endpoint costs $O(YL)$. Further $\sum_{\mathcal N} H_n\sim Z_*$ by [B050](pass-050.md)'s CRT product calculation as in [B058](pass-058.md) (all $f_s(n)=0$ for $s\mid w$; first average on fixed subintervals to include the factor $n$). Off the $O(\sqrt Y\log Y)$ exceptional inputs of B050 its cap at $W=1$ gives $S_n^+\le S_n<5.01 H_n\le5.01Y$. Remove both exceptional sets at trivial cost $o(\Delta Z_*)$. Removing every remaining input with $S_n^+\le.025\Delta H_n$ still leaves aggregate mass $>.026\Delta Z_*$, proving the distinct-input assertion by the cap. The bound does not locate any pair-free input or by itself force membership in $E_B$: the earlier exceptional fraction for that claim can exceed $\Delta/L$.

Joint B1/B2 signoff.
