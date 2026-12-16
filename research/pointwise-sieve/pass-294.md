# B294: Restrict the actual dual band and price every proper projection of the signed strip

**R53 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 290](handoff-290.md). Separate physical populations; no midpoint council.

## B1. A sharp interval estimate in the dual variable, at the fixed character

Use only [B291](pass-291.md)–[B293](pass-293.md)'s replacement band and the original signed array. We can restrict [B285](pass-285.md)'s $\mathcal F$ to
\[
    H_0 X^{-.0020}<|h|< H_0 X^{.0020},
    \qquad H_0=R/Z_d,\quad R=fP\,{\rm lcm}(v,v'),                    \tag{215}
\]
where $H_0$ varies with the actual pair. The two omitted ranges together cost $\ll X^{-.03855+o(1)}$ in $\mathcal F$ units. The earlier low and high cutoffs were $-.0386$ and $+.0304$. We use the actual phases, not an average over $\Psi$.

For a retained pair let $F(x)$ be its product of periodic traces in [B281 (196)](pass-281.md) **without** the $1/d$ scalar; $\widehat F(h)=\sum_{x\bmod R}F(x)e_R(-hx)$. For a contiguous interval $J$ of $1\le H\le R$ frequencies and any integer $a$, set $Y=R/H$. Uniformly,
\[
 \left|\frac1R\sum_{h\in J}\widehat F(h)e_R(ha)\right|
 \ll X^{o(1)}\left(\sqrt{\frac{f\,{\rm lcm}(v,v')+\sqrt P}{Y}}+P^{-1/4}\right).
                                                                    \tag{216}
\]
Indeed the translated interval argument of [B272](pass-272.md), [B277](pass-277.md) on any interval of length $\le T$ costs
$X^{o(1)}(\sqrt{T(f\,{\rm lcm}(v,v')+\sqrt P)}+TP^{-1/4})$
even with an arbitrary linear phase: it becomes constant at each shift difference. Use the trivial estimate for $T$ below the period of the small factors. Expand the left side in $x$ and center $u=a-x\bmod R$ in $(-R/2,R/2]$. On $|u|\le Y$ the Dirichlet kernel $R^{-1}\sum_{h\in J} e_R(hu)$ after removing the first linear phase has supremum and total variation $O(1/Y)$ by differentiation. On either dyadic half $T<|u|\le2T$, $T\ge Y$, use the two linear phases of the geometric numerator; the reciprocal denominator including $1/R$ has supremum and variation $O(1/T)$. Partial summation proves (216).

**Insert the real weights.** For $|h|\le H_0 X^{-.0020}$ sum (216) against the actual $O(Z_d)$ spatial weights of B284, so $Y\gg Z_d X^{.0020}$. For a high dyad $H\le |h|<2H$, $H\ge H_0 X^{.0020}$, decompose the spatial weight into intervals with bounded total coefficient by its bounded variation. Each interval transform has two linear phases and reciprocal denominator of size and variation $O(R/H)$, so apply (216) to each partial frequency interval with $Y\ge R/H$. After dividing by $d^2 Z_d$ as in (196) in Gram units, the high-dyad bound is
\[
 \ll \frac{X^{o(1)}}{d^2}\left(
   \sqrt{\frac{f\,{\rm lcm}(v,v')+\sqrt P}{Z_d}}\sqrt{H_0/H}
       +P^{-1/4}H_0/H\right).
\]
Both tails thus cost $\ll X^{-.06835+o(1)}/d$ per pair before the coefficients and $N_d^{-2}$, since $fV^2\ll X^{.2102+o(1)}$, $\sqrt P\le X^{.223}$ and $Z\ge X^{.3577}$. The same bounds cover the sharp two original intervals. First use complete local transforms; the B281 zero mode and B283 absolute omissions on these intervals save at least $.0684$ separately. Thus removing those modes or subtractions does not spoil the price. Multiply back by $X^{.0298}$ for (215).

**Order matters.** Replace the linear test first: $\mathcal F$ and its restriction are equivalent at the $.0385$ absolute target by triangle inequality, hence also at the $.077$ squared target. We did not bound the cross term in their squared difference by that target. The restricted per-pair bound (214) persists. One can therefore make B293's square-part deletion on this new square, then B286's local deletions, not the reverse. The central signed block and the actual high-spectrum test remain open.

## B2. The signed strip: pay all proper root projections on the genuine linear prime

Return to the **original** [B291](pass-291.md) $C_S$, not the [B293](pass-293.md) extended union. Use $\mathcal L_I^0$ for the same weighted linear-prime sum before roughness, as in [B264](pass-264.md), and $f_\ell$ for the actual fraction of unit $P\bmod\ell$ with $\ell\mid Q$ ($f_2=0$), multiplicatively extended on squarefree labels. Use the original [B094](pass-094.md)–[B095](pass-095.md) survival product $V_D$ through $D_0=X^{\delta+o(1)}$, $\delta=1.3/28$, not a cutoff computed from the short progression. For a B291 label $e$ let
\[
 J_e=\prod_{\ell\le D_0,\ \ell\nmid e}\frac{1-f_\ell}{1-1/\ell},
 \qquad U_e(k)=\prod_{\ell\mid e}(1_{\ell\mid Q}-f_\ell).
\]
The products run over primes. This centering respects [B292](pass-292.md)'s local calculation: at $\ell\mid e$, a fixed eligible lift has one forbidden $j$ for $q$, so the quotient correction is one. It is **not** an assumption about primality in the short $j$-interval.

Extend $q=Q/e$ and $A_e(q)$ by their real log formulas; set $\Theta(q)=0$ off integer primes. Keep the full original signed marks inside
\[
 E_S=\frac1{LV_D}\sum_e\mathcal L_I^0\!\left[
 \frac{A_e(q)}{\log q}
 \{1_{e\mid Q}(\Theta(q)-J_e)+J_e U_e(k)\}\right].
\]
Then on the same fixed-kernel or ordinary-profile bins eventually
\[
 .00000399<C_S-E_S<.00000404.                                    \tag{217}
\]
Indeed $1_{e\mid Q}-U_e=\sum_{d\mid e,d<e} -\mu(e/d)f_{e/d}1_{d\mid Q}$. Every proper $d<X^{.8443}$, so the $.8905$-good prefix input in B264 pays the **whole** difference, with no pre-sieve on $Q$. For fixed $d$, the absolute coefficients grouped over $e$ are bounded after division by $LV_D$: $J_e/(LV_D)=(1+o(1))e^{\gamma_{\rm E}}\delta$ by Mertens and the at most three omitted large primes, the smooth log ratios have bounded variation, and $\sum f_{e/d}=O(1)$ by the fixed positive bands. Integrate against the original normalized taper. The proper main terms sum to $f_e$ since $e>1$; the log ratios now use $\log_X Q=2+o(1)$ uniformly. This argument does not pay $U_e$ itself.

With $h=\log_X e$, $x=\log_X v$ the signed limiting answer by [B261](pass-261.md)'s unordered mark law is
\[
 e^{\gamma_{\rm E}}\delta\int_{.504}^{.540}\int_{.8905}^{.8907}
 \frac{(2-x)\log(x/.0464-1)-2}{x(h-x)(2-h)}\,dh\,dx .
\]
The extra prime contributes $dh/(h-x)$; diagonal prime coincidences have negligible reciprocal mass, but different allowed choices at the same label are still counted. Use fixed band tests with sufficiently small error on ordinary profiles. For 36 cells $[l,u]$ of width $.001$ take the upper numerator at $2-l$ and $\log(u/.0464-1)$, denominator $l(.8905-u)(1.1093)$, Euler factor $1.782$; reverse endpoints and use $1.781$ for the lower. For $\log b$ sum 40 positive terms of $2\operatorname{atanh} t$, $t=(b-1)/(b+1)$, flooring terms at $10^{24}$, adding 41 last units and $2t^{81}/(81(1-t^2))$ for the upper. Rounding each contribution outward at $10^{16}$ gives totals $39983464089$ and $40372954366$.

Thus $E_S\le .00000596$ suffices; $E_S\ge .00000601$ would violate the target. Neither is proved. The still-joint full root and prime quotient cannot be replaced by separate densities or by [C292](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/2dc3ab76c893625f4392707968ce1b28faeec3e8/research/factor-geometry/pass-292.md)'s conditional projection on much smaller marked labels. The strict and standalone prices in B292 are unchanged.

**Mutual checks.** B2 checked the two frequency tails, interval-length restriction, linear twists, normalization and the order of the squared test. B1 checked the exact primitive projection, lifted prime corrections, original mark multiplicities, integration and signed numerical allowance. Internal checks only. Signed: sun_r53_b1 and sun_r53_b2.
