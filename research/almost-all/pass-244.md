# A244: Two near supplements and both oscillatory squares

## A1. Price just two near supplements, one on each side

In [A243 (1)](pass-243.md) replace the cap by
$$
                       \boxed{F_*=26.1.}                              \tag{1}
$$
All other hypotheses, in particular the classical hypothetical exact match, $\Delta\le48$ and at most three outer competitors with multiplicity, remain unchanged.

Write $t=|\tau|$, $f(t)=8+(25/8)\log(1+(t/150)^2)$ before capping. Apply A243's single-disk budget at $a=500$ centered at the match and subtract it. For the other entries
$$
 K=\frac{500+d}{(500+d)^2+t^2},\qquad \sum K\le B=.0050001-1/548.
$$
For $u=.325,.65$ put
$$
 W(t)=e^{-u f(t)},\quad R(t)=W(t)\max_{\delta=0,48}(v+t^2/v),\quad
 v=500+\delta+f(t),\quad \lambda=R(820),\quad H(t)=W(t)(1-\lambda/R(t))_+.
$$
As in [A239](pass-239.md), $R$ decreases by differentiation and majorizes $e^{-u(d-D)}/K$ on near omissions, where $d>\Delta+f(t)$. Hence the short or long charge over $\lambda K$ is at most $H(t)$, decreasing and zero from $820$. For $d>75$ and $t\le820$ the ratio is already below $.270,.000042$ respectively by using $d=75,\Delta=48$, so these entries require no supplement.

We can replace $t$ in $H$ by $\max(t,295)$. Indeed the pair with deficits $48,61$ and span $295$ is excluded by [A221](pass-221.md)'s midpoint law at $h=.014$: mass above $.007967$ versus budget below $.007961$ by its degree-32 calculation. Thus when $t\le295$ we have $d>61>\Delta+f(295)$. Increasing $t$ to $295$ only decreases $K$, so the claim follows.

At most **one** supplementary entry lies on each side by A221's triple span $820$ applied with the match. If both occur their absolute distances sum to more than $860$ by the stronger triple row. Thus for either $u$ the entire near price is at most
$$
 B\lambda+\max_{j=0,\ldots,26}\{H(295+5j)+H(560-5j)\}<.02334,\ .000253
$$
respectively. Indeed partition the smaller adjusted distance through $430$ into steps of five, using the last pair of bounds also when both exceed $430$. For reproduction $\lambda$ is approximately $4.13705438,.00942993$; the two maxima occur at $j=0$ and are below $.010193,.00022274$.

Now take $p_0=.02334$, $q_0=.000253$, $z=e^{-.325F_*}$, $a=42z$, $b=42z^2$. A243's far estimates give
$$
 c=.002184>p_0q_0+a q_0+b p_0+2.45\cdot10^8 z^3+3.3\cdot10^{-7},
$$
using $.4\exp(116.8-.875F_*-108)<3.3\cdot10^{-7}$ for the last tail. The triangle prices satisfy $.032037+.000255+.002184<.03392+.00056724+.000095$ and endpoint RMS uses $p_0+36z<.03080$, $q_0+36z^2<.000255$, with margin $>.009-.002184$. The same positive-measure auxiliary trace conclusion follows on the moving strip with both $.0005$ floors. Neither zero hypothesis is asserted.

## A2. The oscillatory square at both scales

Use [A239 (2)](pass-239.md)'s classical distinct-prime sum $S$ at one color and band index, uniformly in ratio Fourier index and detector dyad. Write $b=X^{-y}$, $q\le b\le Q=X^{-.01054}$. In **both** setups
$$
 \begin{array}{c|ccc}
      &T&q&\text{prime block length}\\ \hline
  \mathrm{I}&X^{.139}&X^{-.0209}&UX^{-.0215}\\
  \mathrm{II}&X^{.1421}&X^{-.02375}&UbX^{-.0001}
 \end{array}
 \qquad
 \boxed{\displaystyle\int |S|^2\,d\mu\ll X^{-.00948+o(1)}.}         \tag{2}
$$
Only II varies the incidence calculation by shell. In I we keep the assigned $R,Q$ and the full $1+bJ$ cap.

Keep [A231](pass-231.md)'s cells with $\lambda=\min(W/F,1/T)$. The same high-cell square bound $X^{-.02005}$ applies before binning: $F\lambda\le W$, $\lambda T\le1$, $T/H=o(1)$ preserve thickening and overlap. For $X^{.32}\le F\le X^{.375+o(1)}$ we have
$$
 qW\lambda\gg X^{.00447+o(1)},\qquad
 (\lambda\sqrt F)^{-1}\le X^{o(1)}u,\qquad u=X^{-.01411}.
$$
Write $E_0=X^{-.02499}$. The integrated excess over $Cb^2d_0$ is $\ll X^{o(1)}(E_0+bX^{-e(y)})$, with
$$
 e_{\rm I}(y)=.00439+.00170\,1_{y\le.013},\qquad
 e_{\rm II}(y)=.00129+\max(0,.00960-y/2).
$$
For I use [A241](pass-241.md) and [A242](pass-242.md): below $P=X^{.1999}$ the direct $P/U$ factor already saves $.00176$ over its largest value. For II use [A243 (2)](pass-243.md).

Apply [A234](pass-234.md)'s single Cauchy loss $O(1/Q)$ over coarse curvature bins after removing high cells. Inside the core of width $q$ take $b=q$; on dyadic shells use the actual $b$. As there, the derivative cutoff and smooth weights after rescaling cost subpowers, $K/H=o(qF)$, and $bF\lambda^j\le bW\lambda$ for $j\ge2$. Thus if first derivatives are separated by more than $bW$ everywhere on the enlarged cell, repeated parts save arbitrary powers. Otherwise separation is $O(bW)$ throughout. Count first labels once across bins and use the moving joint count on partners. For each fixed shell pair the absolute second derivative difference is $\asymp bF$ throughout, so the integral over its **whole** cell gains $X^{o(1)}u/\sqrt b$. Do not restrict the oscillatory integral to varying pointwise subsets.

With $y_q=-\log_X q$, the costs besides high cells, up to subpowers and dyadic sums, are bounded by
$$
 \frac{d_0}Q\left[
 q^2d_0+E_0+q X^{-e(y_q)}
 +u b^{3/2}d_0+u b^{-1/2}E_0+u b^{1/2}X^{-e(y)}
 \right].
$$
The six exponents including $d_0/Q$ have respective upper bounds
$$
 \begin{array}{c|rrrrrr}
 \mathrm{I}&-.02136&-.00950&-.00980&-.00948&-.01316&-.00951\\
 \mathrm{II}&-.02706&-.00950&-.00955&-.00948&-.011735&-.00951 .
 \end{array}
$$
In I the final exponent is at most $-.00998$ on the refined shells, but $-.00951$ just below that range in $b$. In II use $y/2+e(y)\ge.01089$ throughout. This proves (2); the actual shifted energy return is separate.

**Mutual checks.** A2 checked the midpoint law, decreasing ratios, triple spans, both lists of 27 prices, paired and endpoint budgets. A1 checked the high cells, curvature and derivative gains, both incidence ranges, the single bin loss and both rows of exponents. Internal only. Signed: sun_r47_a1 and sun_r47_a2.

**Milestone 50/100 (+0).** A1 lowers the conditional cap to 26.1. A2 proves the classical distinct-prime square at the assigned and extended scales. Neither proves simultaneous prime pairs at every start.
