# C156: A long-lag four-prime estimate and the displaced fourth-norm test

**55/100 (+0).** Both results are conditional on the separate external Dirichlet GRH input. C1 attains the desired precision at longer lags only. C2 meets the revised rational-annulus diagnostic on all starts in aggregate. Neither original upper bound is established.

## C1. Actual untrimmed excess at longer lags

Assume [C152](pass-152.md)'s separate external #384 premise, not just #003. In [C155 (173)](pass-155.md) replace only $h$ in $p_h$ and the lag cutoff by an integer $t$ with $X^{.654}\le t\le X^{.660}$. Keep all original masks, primes and the exact main constant. Then
$$
 \boxed{\displaystyle |\mathcal B_t|\ll X^{1.5865+o(1)}.}              \tag{175}
$$
This is at the required **absolute** precision but on a different lag range. It does not pay the original $h\asymp X^{.24}$.

For $F=v(\Theta-R)$ of C155 one has uniformly
$$
 \sup_{j,\alpha}\Big|\sum_m\omega_j(m) F(m)e(\alpha m)\Big|
          \ll X^{1/4+o(1)}\sqrt W .
$$
Indeed use [C152 (167a)](pass-152.md) at $V=2W$, zero twist, inserting the smooth weight by partial summation. Prime powers cost at most $X^{1/2+o(1)}$. At the resulting reduced $a/q$, $q\ll X^{.2405}$ and $|\lambda|=|\alpha-a/q|\ll X^{-.2405}/q$. Every different rational of $R$ is therefore at distance $\gg 1/(qX^{.16})$ from $\alpha$ on the circle. Repeated differences give arbitrary savings on those waves. The matching wave cancels the main integral by Poisson summation if $q\le X^{.16}$; otherwise the integral with its coefficient costs $\ll WX^{-.16+o(1)}$, which fits.

Parseval on each mask for $A_j(r)$ of C155, using this supremum twice and $\sum_j\|\omega_jF\|_2^2\ll X^{1+o(1)}$, gives
$$
 \sum_{j,r} p_t(r)|A_j(r)|^2\ll X^{3/2+o(1)}W/t
                                      \ll X^{1.5865+o(1)}.
$$
To recover $\mathcal B_t$ at the same price, repeat (173b) with two smoothness adjustments. First $m_j(r)=m_j+O(t^2/W)$ by the squared norm of the translate difference. The mixed-term bounds of (173a) are uniform in these lags since all mask derivatives retain the same bounds. Thus in the squared-error display there replace $h^2$ by $t^4/W^2$, giving exponent at most $1.4205+o(1)$ as before. Second, in the weighted pairing with $m_j S_D(r)$ the moving-average principal square changes by $O(t^2/W)$ too, by averaging this same identity. The mixed term still uses the bounded-variation weight $w_j(T_t^*T_t w_j)$. Moving a mask through $T_t$ now costs $O(X^{o(1)}t/W)$ pointwise, so the residual square, after summing the unit numerators and masks at $q$, is $\ll qX^{1+o(1)}(1/t+(t/W)^2)$ by (173a) from $1/t$ upwards. Thus the total replacement errors in that pairing are
$$
 \ll X^{o(1)}(Xt^2/W+X^{3/2}+XW/t+XW/D)\ll X^{1.5805+o(1)}.
$$
The singular-series square calculation still applies, and lags $|r|\le X^{.086}$ cost only $O(X^{1.7405+.086+o(1)}/t)$. This proves (175). The Parseval argument on the original shift range loses the factor $t/h$; positivity cannot reverse this cost.

## C2. The revised denominator test holds by tracking start frequencies of the error

Assume the **separate external primitive Dirichlet GRH premise #384** of [C152](pass-152.md), with the [Council 155](handoff-155.md) scope (not a local replay). In that handoff add the same annuli $\Psi_d$ on $X^{.267}<d\le X^{.274}$, keeping $R=X^{.0249}$. Write $J^{(156)}$ for the resulting exterior on the same $V$, and use the normalized norms of [C155 (174)](pass-155.md) over **all** starts. For $d\asymp D$, $|Y\beta|\asymp T$ in the added annuli, let
$$
 Z_n=\sum_{d,a}^*\int \Psi_d(\beta) F_{a,d}(\beta)
                         \overline{E_{n,d,a}(\beta)}\,d\beta.
$$
Then
$$
 \boxed{\begin{aligned}
  \|Z\|_4
    &\ll X^{o(1)}D^{5/4}T M^{-1/4}
                 (1+D^2/M)^{1/4}(1+D^2T/M)^{1/4}
       \ll X^{.2252425+o(1)},\\
  \sum_n(Bq)^4\mathbb E H^\circ\ll X^{1.0001}N^2
    &\quad\Longleftrightarrow\quad
    \sum_n\big((-J^{(156)}_{n,R}-A_{n,R})/\kappa\big)_+^4\ll X^{1.0001}N^2 .
 \end{aligned}}                                                        \tag{176}
$$
This meets the revised $.27490$ error diagnostic. It does not pay the centers or the full signed fourth price.

### Expand the displacement error before taking the mean over starts

For fixed $\beta$ let $w$ be a smooth cutoff on $[X/2,4X]$, one on the whole linear-prime range, with the usual scaled derivative bounds. For $j\bmod d$, put $f=d/(d,j)$ and define sequences on the integers
$$
 v_{d,j}(m)=w(m)\left(1_{m\ \mathrm{prime}} e(jm/d)
                     -\frac{\mu(f)}{\varphi(f)\log m}\right),\qquad
 p_{d,j}(n)=\sum_{k\in V}e(\beta k^2)v_{d,j}(n+k),
$$
with $v$ zero outside its support. Replace the integral in $I_n$ by its sampled sum, so the corresponding error term is exactly
$$
 E^{\rm sam}_{n,d,a}(\beta)=e(\beta n)\sum_{j\bmod d}
    e((a-j)n/d) S_d(a,-j)p_{d,j}(n),\qquad
 S_d(a,-j)=d^{-1}\sum_{t\bmod d}e((at^2-jt)/d).
$$
This uses Fourier inversion of the uniform measure on units, and $|S_d(a,-j)|\le\sqrt{2/d}$ by differencing. The sampling change is $O(1+T)$ times $\gamma_{d,a}(n)$, by variation. Its pairing costs $\ll X^{o(1)}D^{3/2} T^2/M$ in supremum by C155 (174b) and $\sum_{d,a}^*\int |F_{a,d}|^2\ll X^{o(1)} D^2 T$; this fits the first line of (176).

Separate $j$ by $f\asymp H$. On a central frequency interval $\|\xi\|\le C T/M$ put $\Delta=C T/M$ and $K_\Delta=M/\sqrt T$. On the outer dyads $\|\xi\|\asymp\Delta$ up to $1/2$ put $K_\Delta=1/\Delta$. Uniformly for each $d$,
$$
 X^{-1}\sum_{j:\,f\asymp H}\int_{\text{piece }\Delta}|\widehat p_{d,j}(\xi)|^2\,d\xi
    \ll X^{o(1)} H\Delta K_\Delta^2 .
$$
Indeed the interval multiplier is $\ll K_\Delta$ as in C155 (174a). For each $f\mid d$, apply the proof of [C153 (169a)](pass-153.md) to the reduced numerators of $j/d$, with weight $w(m)/\log m$. It applies for the entire range here: $X\Delta$ grows as a power, the Mellin cutoff and modulus are polynomial, all primes on the support are units, and replacing the continuous principal term by its samples costs arbitrary power savings by Poisson on $\|\xi\|\le1/2$. There are only divisor-many $f$.

### Use spacing after shifting, not before

Set $c_{d,a}=\overline{\Psi_d F_{a,d}}$ on the dyad, zero on other numerators. Consider the sum $\sum_{d,a}c_{d,a}E^{\rm sam}_{n,d,a}$ restricted to this $H$ and frequency piece; remove the common unit phase $e(\beta n)$. For each $d$ and $\ell=a-j\bmod d$, the Fourier support is shifted by $\ell/d$. At most $O(1+D^2\Delta)$ distinct reduced shifts overlap at any point. A given shift occurs from $O((\ell,d))$ denominators in the dyad, since its reduced denominator is $d/(\ell,d)$. Thus two applications of Cauchy charge each $(d,\ell)$ by $O((1+D^2\Delta)(\ell,d))$ in the square. Before the shift its squared transform is bounded by
$$
 \frac{2}{d}\left(\sum_a|c_{d,a}|^2\right)
             \sum_{j:\,f\asymp H}|\widehat p_{d,j}(\xi)|^2
$$
by Cauchy in $j$. The shift multiplicities cost only a divisor factor after summing $\ell$, since $\sum_{\ell\bmod d}(\ell,d)\le d\tau(d)$. Plancherel on the full integer line, hence also an upper on the start interval, gives a normalized squared cost
$$
 \ll X^{o(1)}(1+D^2\Delta)H\Delta K_\Delta^2\sum_{d,a}|c_{d,a}|^2
 \ll X^{o(1)}(M+D^2T)H\sum_{d,a}|c_{d,a}|^2 .
$$
Sum the pieces by triangle. Integrating in $\beta$ by Cauchy on length $O(T/Y)$ gives for this $H$ the second norm
$$
          \ll X^{o(1)}DT\sqrt{H/M}\,(1+D^2T/M)^{1/2}.
$$
The [handoff's grouped supremum](handoff-155.md) is still
$\ll X^{o(1)}D^{3/2}T H^{-1/2}(1+H^2/M)^{1/2}$:
its large sieve uses only that $p_{d,j}$ depends on the reduced fraction and that the subtracted main sum is $O(M)$ before the coefficient. Interpolate these two bounds **for each $H$**, then sum $H\ll D$. This proves the first line of (176).

Finally the principal pairing with $I_n\gamma_{d,a}$ costs $X^{o(1)}D$ by C155 (174b), and the continuous part of $\widehat g$ is negligible off the centers. The supports remain disjoint by the handoff spacing check. The total change from the previous exterior is therefore $\ll X^{.274+o(1)}$, which divided by $\kappa$ is $o(\sqrt N)$. Compare the positive parts in both directions with the same $A_{n,R}$, signed lines, training, prices, absence weights and matched debit on the original certified family. This proves the equivalence, not either of its sides.

**Mutual checks.** C2 checked the separation of the model waves, the masked prime supremum, translation error, mixed-term treatment and lag exponents. C1 checked the unit expansion, sampling, shifted-frequency multiplicities, Fourier support estimates, interpolation and preservation of the comparator. These are internal checks. Signed: sun_r30_c1 and sun_r30_c2.
