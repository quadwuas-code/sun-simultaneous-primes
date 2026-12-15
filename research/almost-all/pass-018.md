# A018: Local control down to starting blocks of exponent just above 73/95

**Joint result.** The conclusions of [A016](pass-016.md) and [A017](pass-017.md), including stretched-exponential saving in actual failures and the sharp two-sided witness scales, hold for every fixed $73/190<\eta<1/2$. Thus for $H=\lfloor X^\eta\rfloor$, in **each** sufficiently far-out interval $(X,X+Y]$ of length $Y=H^2$, all but $O_\eta(Y\exp(-(\log X)^b))$ integers have simultaneous prime witnesses $1\le k\le H$, for some fixed $b=b(\eta)>0$. This covers block exponents $2\eta>73/95\approx .76842$, not the full A015 positive-proportion range. The saving remains subpower, not a guarantee on any selected start. This is a proposed deduction, not a priority claim.

The new argument shortens the analytic detector in A017 using a localized second moment (A2) and controls its dyadic tails with a large-values estimate applied at the **cluster width** (A1).

## A2. Short critical-line second moment at the cluster scale

Keep $t=1-\eta,\lambda=2t-1$, $T=X^{t+\kappa}$, $U=X/Y\asymp X^\lambda$, $L=\log X$ and $D=\exp(L^{1/5})$ from [A017](pass-017.md), with $\kappa>0$ sufficiently small. It suffices to handle the new range $\eta\le17/43$, so $\lambda>t/3$ and $U\ge T^{1/3}$. For each primitive character of conductor $e\le D$ (including zeta) and every interval $I\subset[-2T,2T]$ of length $\ll U+L^2$ we have
\[
 \int_I |L(1/2+ir,\chi)|^2\,dr\ll_\kappa U X^{O(\kappa)+o(1)}. \tag{1}
\]
This replaces the larger $X^{t/2}$ cost in A017. We give details since the local saving matters here.

Split into $O(1)$ intervals of length at most $U$; write $r_0$ for a center. When $|r_0|\le20U$ the proof of A017 (2) with height $21U$ and polynomial length $(21U)^{1/2}X^\kappa$ gives (1) directly by the ordinary mean-value bound $O(L^{O(1)}(U+(21U)^{1/2}X^\kappa))$. Otherwise put $R=|r_0|$, use $B=R^{1/2}$ and $N=BX^\kappa$ in that same smoothed functional equation. Truncate both sums at $N$, moving the respective lines for the truncated terms to $1/L$ and $-1/L$. The integrands after factoring out the sums are bounded by $O(L e^{-v^2/2})$ at height $v$, including the gamma quotient from the dual sum. Terms with $|v|>L^2$ are negligible by Gaussian decay, as is the possible zeta residue. By Cauchy and dyadic subdivision, it suffices to show (1) for sums
\[
 F(r)=\sum_{P<n\le P'} \xi(n)n^{-1/2-1/L+i(r+v)},\qquad
 P'\le2P,\quad P'\le N,\quad |v|\le L^2 ,
\]
where $\xi$ is $\chi$ or $\overline\chi$; conjugation covers the opposite sign. For $P\le U$ the ordinary mean value suffices.

For $P>U$, majorize the interval by $\psi((r-r_0)/U)$ with a fixed nonnegative smooth compactly supported function at least 1 on $[-1,1]$. In the expanded integral the diagonal is $O(U)$. For an off-diagonal difference $h>0$ the smooth integral gives a factor
\[
 U\exp\!\left(i(r_0+v)\log(1+h/n)\right)
 \widehat\psi\!\left(-\frac{U}{2\pi}\log(1+h/n)\right).
\]
By rapid decay we can restrict to $1\le h\le P X^\kappa/U$ with negligible error (choose the decay order depending on $\kappa$). For each such $h$ the amplitude, including the two arithmetic powers but not the characters, has supremum plus total variation $O(U/P)$ by monotonicity of the log argument and integrability of $\widehat\psi'$.

Split $n\bmod e$ to freeze the character product. The phase in turns as a function of $n$ has second derivative of size $\asymp Rh/P^3$ throughout the overlap. On each residue progression the second derivative is multiplied by $e^2$. Thus for any subinterval of the overlap the unweighted exponential sum with characters is
\[
 \ll e\sqrt{Rh/P}+P^{3/2}/\sqrt{Rh}.
\]
Indeed the second derivative test on a length-$M$ progression with derivative scale $\Lambda$ for the second derivative costs $O(M\sqrt\Lambda+1/\sqrt\Lambda)$. To see it for $\Lambda<1/16$, the monotone first derivative meets $O(M\Lambda+1)$ integer neighborhoods of radius $\sqrt\Lambda$, each on length $O(1/\sqrt\Lambda)$. On each remaining piece the phase increments are monotone and stay that far from integers after trimming endpoints; telescoping by the inverse increment factor $(e^{2\pi i\Delta}-1)^{-1}$ costs $O(1/\sqrt\Lambda)$ by its total variation on $[\sqrt\Lambda,1-\sqrt\Lambda]$ modulo one. Larger $\Lambda$ uses the trivial bound. Here $P>U\gg e$, so summing with $M\ll P/e$ gives the displayed estimate.

Partial summation and summing over $h$ now cost at most
\[
 \frac UP\sum_{h\le P X^\kappa/U}
 \left(e\sqrt{Rh/P}+\frac{P^{3/2}}{\sqrt{Rh}}\right)
 \ll X^{O(\kappa)+o(1)}
       \left(\sqrt{R/U}+\sqrt U\right)
 \ll U X^{O(\kappa)+o(1)}
\]
since $P\le R^{1/2}X^\kappa$, $R\le2T$ and $U\ge T^{1/3}$. This proves (1).

In the A017 detector set the smoothing scale $Z=U$ and keep the mollifier length $M=X^\kappa$. For zeros with $1-\Re\rho\le a\le .49$, the shifted-integral alternative costs at most
\[
 M Z^{-1+2a}\,U X^{O(\kappa)+o(1)}
 \ll X^{2a\lambda+O(\kappa)+o(1)}. \tag{2}
\]
The remaining dyadic original tails now have polynomial lengths at most $UL^2$.

## A1. A short-frequency polynomial bound for the original tails

In the notation of A017, take $M=X^\kappa$ and now $Z=U$ (rounding is immaterial). We prove for the original-tail detections
\[
 R_{\rm I}(a)\ll_\kappa X^{(5/2)a\lambda+O(\kappa)+o(1)} \qquad (a_0\le a\le.49). \tag{I}
\]
The essential detail is that the large-value theorem is applied with ordinate length $U$, **not** height $T$. Also, the detector uses lengths up to $U$, not $U^{1/2}$; one cannot simply import the global zero-density exponent.

Use the spaced zeros of A017 and dyadic blocks $m\asymp P$ between $M$ and $UL^2$ as there. We first make the coefficients common without a loss for variable prefixes. For a detection at $\rho=\beta+i\gamma$ one block has
\[
 \left|\sum_{m\asymp P} b(m)\chi(m)e^{-m/Z}m^{-\rho}\right|\gg1/L .
\]
Remove the factor $(m/P)^{-\beta}$ by Fourier inversion in $\log(m/P)$: extend $u\mapsto e^{-\beta u}$ off $[0,\log2]$ with a fixed smooth compact cutoff. The Fourier transforms have uniformly bounded integral norms and rapid decay of any fixed order. Thus for some $|v_\rho|\le X^\kappa$ the polynomial with coefficients $b(m)\chi(m)e^{-m/Z}$ (restricted to this block) at ordinate $\gamma+v_\rho$ has modulus $\gg P^{1-a}/L$. Indeed the discarded Fourier tail is negligible even against the trivial $P X^{o(1)}$ bound, by taking the decay order large in terms of $\kappa$. The perturbed points can be thinned to unit spacing losing at most $O(X^\kappa)$, by the original spacing. Translate the new interval of length $\ll U$ to start at zero by absorbing a unit twist into the coefficients. Here choose $\kappa<\lambda/2$.

Choose an integer $h=O_\kappa(1)$ so that
$w=h\log P/\log U$ lies in $[5/8,5/4]$: take the least $h$ reaching the lower endpoint, using $P\le UL^2$. Raise the polynomial to this power. Split its support into $O_\kappa(1)$ dyadic blocks of sizes $N\asymp P^h$ and divide by an $X^{o(1)}$ bound for the coefficients (by fixed-order divisor estimates). For some block the modulus reaches $V=N^{1-a}X^{-o(1)}$. We may sum bounds over the blocks.

By [Guth--Maynard v2, Theorem 1.1 and (1.1)](https://arxiv.org/pdf/2405.20552v2#page=1), per block the number is bounded, apart from $X^{o(1)}$, by the sum of $U^{2aw}$ and the best of
\[
 U^{1-(1-2a)w},\quad
 U^{1-(2-6a)w},\quad
 U^{(4a-2/5)w}+U^{1-(8/5-4a)w}.
\]
These are ordinary polynomial estimates with arbitrary bounded coefficients; the character has already been included in them. For $w\ge1$ use the first expression. For $5/8\le w\le1$:
* If $a\le1/5$, the second exponent is at most $-1/4+15a/4\le5a/2$.
* If $a\ge3/10$, the first is at most $3/8+5a/4\le5a/2$.
* In between, use the first for $w\ge5/6$, since $1/6+5a/3\le5a/2$. For $w\le5/6$ use the last pair: $(4a-2/5)(5/6)\le5a/2$ and $1-(8/5-4a)(5/8)=5a/2$.

Since $2aw\le5a/2$ too, this proves (I) including all thinning and partition costs.

## Joint assembly

For each primitive character, count zeros with $|\Im\rho|\le T$ and $\Re\rho\ge 1-a$, first in a single ordinate interval of length $U$, then in all of $[-T,T]$. The detector argument of A017, with (2) and (I), bounds the first count by
\[
 X^{(5/2)a\lambda+O(\kappa)+o(1)}.
\]
Here restoring multiplicities and the small ordinates costs only powers of $L$. For the second count use the smooth-modulus bound of [Chen--Gupta--Li v2, Theorem 1.2](https://arxiv.org/pdf/2507.08296v2#page=3) as in A017: $X^{(30/13)ta+O(\kappa)+o(1)}$ for fixed $a_0\le a\le.49$. Indeed every conductor used is at most $D<T$.

The localized square in [A017 (4)](pass-017.md) takes the product of these counts with $L X^{-2a}$ on a narrow bin of abscissae. It saves a fixed power because
\[
 \frac{30}{13}t+\frac52\lambda
   =\frac{95}{13}t-\frac52<2
 \quad\Longleftrightarrow\quad
 t<\frac{117}{190}.
\]
More precisely take bins $a\le1-\Re\rho\le a+\Delta$ up to $.49$, using $a+\Delta$ for both counts and $a$ for the weight. Since $a\ge a_0$, the strict margin pays for sufficiently small fixed $\kappa$ and bin widths. At $1-\Re\rho\ge .49$ use the trivial counts with total exponent $t+\lambda-.98+O(\kappa)+o(1)<0$. For $1-\Re\rho<a_0$ use A016's separate pointwise bound after removing the Page term. The same explicit-formula and discretization steps as A017 prove the linear input A016 (A). The A016 sieve, quadratic transfer and A017 row analysis therefore give the conclusions without changing their normalization, signs, or cutoff.

**Mutual checks.** A1 checked the recentered moment and its off-diagonal cost. A2 verified the dyadic-power substitution in the three large-value bounds and the localized margin. A long-ordinate zero-density theorem alone is not the claimed short-ordinate estimate.

**Milestone: 50/100 (+0).** Further scale improvement within the almost-all result; no finite reduction or pointwise claim.
