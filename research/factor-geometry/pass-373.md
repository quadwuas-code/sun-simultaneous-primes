# C373: Extra linear-divisor range and true two-lag dispersion

**R61 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 370](handoff-370.md), [C372](pass-372.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Cross the old rounding limit when a large divisor is linear

Here $a$ is the linear part of the reduced $d$ in [C371](pass-371.md), not the full divisor. Write $P=n+k,\ Q=n+k^2$. Work dyadically $a\asymp A,\ b\asymp D$ with
\[
 X^{.490}\ll A\ll X^{.501},\qquad X^{.52500}\ll AD\ll X^{.56910}.
\]
Impose $(a,b)=1,\ P=0\bmod a,\ P=r\bmod b$ for $X^{o(1)}$ weighted classes per $b$ each implying $b\mid PQ$. For weights $\alpha_a\beta_{b,r}(a,k)$ of subpower size, assume $\beta$ has subpower variation in $a$ for fixed $k,b,r$ (coprimality imposed separately), with total variation in $k$ at most $X^{o(1)}$ per tuple. On the actual interval $V$, summing over $a,b,r$, we have the replacement
\[
 \sum_{k\in V\cap\mathbb Z}^{\rm CRT}\alpha_a\beta_{b,r}(a,k)
 \quad\longrightarrow\quad
 \frac{\alpha_a}{ab}\int_V\beta_{b,r}(a,u)\,du
 \qquad\text{with aggregate error }o(B).                           \tag{584}
\]
For the Poisson truncation below take the $k$ dependence smooth with derivatives of order $j$ bounded by $X^{o(1)} M^{-j}$ for fixed $j$, as for the original shoulder and $J$; hard cuts in $a$ are allowed.

Smooth only the interval endpoints on scale $X^{.52491}$, costing $X^{.52491+o(1)}$ in both sums: at any affected integer there are only subpower choices by $a\mid P,b\mid PQ$. Poisson on the genuine progression has the displayed zero mode. By repeated integration by parts keep only $0<|h|\le H=\lceil AD/X^{.52481}\rceil$, with arbitrary-power tail. At fixed integration point $u$ the phase is
\[
 e\!\left(\frac{h r\bar a}{b}-\frac{h(n+u)}{ab}\right),\qquad
 e(t)=\exp(2\pi it),
\]
and the outside scale after integration is $M/(AD)$ (absorb $AD/(ab)$ into the weights).

Apply Cauchy in $a$, leaving all integers in its interval inside the square. Equal fractions $h/b=h'/b'$ give at most $DH X^{o(1)}$ ordered pairs by reducing fractions and summing squared multiplicities (at reduced sizes $H/g,D/g$ there are $O(HD/g^2)$ choices and $O(g)$ lifts each, dyadic $g$). For all other pairs put $T=|(h/b-h'/b')(n+u)|/A$. Then $X^{.351}\ll T\ll X^{.47519}$ since $AD^2\ll X^{.64820}$. The periodic part is fixed modulo $l=[b,b']\ll D^2$. On a progression of scale $Y=A/l$, the reciprocal phase has second derivative $\asymp T/Y^2$, giving $O(\sqrt T+Y/\sqrt T)$ on any subinterval. Indeed if $\sqrt T<Y$, remove slopes within $\sqrt T/Y$ of integers, at most $O(1+T/Y)$ strips each of length $O(Y/\sqrt T)$; on intervening pieces telescope using the monotone phase increments separated from integers by $\sqrt T/Y$ (discard boundary points). Otherwise use length. Partial summation and addition over classes now cost $A X^{o(1)}(D^2\sqrt T/A+1/\sqrt T)\ll A X^{-.094+o(1)}$.

Thus after Cauchy the relative cost against $M$ is $\ll X^{o(1)}(\sqrt{H/D}+H X^{-.047})$, power-saving since $H\ll X^{.04429}$ and $H/D\ll X^{-.02381}$. This proves (584) without estimating any quadratic root phase in isolation. The low-survival return on this subrange and the other divisor assignments are not paid by (584) alone.

## C2. Genuine joint dispersion on short differences of the two inner lags

Keep the **whole** $E_*$ of [C372](pass-372.md). Put $D=X/V$, $h=U-W$, $d=U-R$, $e'=W-T$, $\ell=d-e'$. For any list $\mathcal L$ of such $\ell$, the corresponding part of $R(E_*)$ satisfies
\[
     |R_{\mathcal L}|\ll |\mathcal L|\,M V X^{o(1)} .                 \tag{585}
\]
In particular $|\ell|\le X^{.00010}$ fits with exponent $.52511+\gamma$. This is a cut **after** C371–372's aggregate returns. We also verify the masks separately on this short piece.

**Fixed difference.** With $e(x)=\exp(2\pi ix)$ the inner convolution in $d$ is
\[
 c(d)\overline{c(d-\ell)}
 \sum_{p\ne q}\frac{(p-1)(q-1)}{pq}
 \sum_{\substack{0<a<p\\0<b<q}}
   e\big((aq-bp)d/(pq)+b\ell/q\big).
\]
All numerators are units and fix both residues per ordered pair. At $\ell=0$ the inner sum is the single Ramanujan sum modulo $pq$. For arbitrary $\ell$ the second phase stays. The multiplier of $c(d)\overline{c(d-\ell)}$ is supported within $O(1/D)$ of zero modulo one by [C342](pass-342.md)'s periodization and convolution; its sup is $O(D)$ by Cauchy. Translates at distinct reduced centers are disjoint by spacing $\ge S^{-4}$; each has at most two orientations. Thus the full convolution has $\ell^2$ operator norm $O(D)$.

At fixed $h,\ell$ pair $a_\dagger(U)a_\dagger(U-h)$ times $G_l(U,U-h)K_{E_*}(h)$ with the convolution applied to $a_\dagger(R)a_\dagger(R-h+\ell)$. Their norms before the convolution are at most $X^{1/2+o(1)}\min(1,M/|h|)$ and $X^{1/2+o(1)}$. Sum over $|h|\ll X$ and multiply by $D^{-2}$ to get (585). The gcd can stay on the first vector.

**Sharp-mask check.** For each fixed $\ell$, even costing the CRT sum by $O(S^4)$, the remaining exclusions are cheaper. At fixed $U,h$, a forbidden $U,R$ or $W,T$ pair, or a cross $U,T$ or $W,R$ edge, specifies one of $O(X^{.040+o(1)})$ primes $\asymp N$ dividing $R$ or $T$. Summing the absolute Schwartz envelope in $d$ costs $O(1+D/N)$ per prime. For $U,W$ or $R,T$ edges fix $U,d$ and sum instead over all $h$ in the specified classes with C371's harmonic weight, costing $O((1+M/N)X^{.040+o(1)})$. Thus the total error per $\ell$ is $\ll M V X^{.120+.040-1/3+o(1)}$, also covering gcd deletions and any bounded inclusion-exclusion counts affected by the frozen full-product test. No extrapolation to the dense list of differences.

**Mutual checks.** C2 checked the sharp endpoint cost, equal frequencies, progression derivatives and exponent margins. C1 checked the two-prime spectrum, fixed-lag contraction and masks. No shared credit. Signed: sun_r61_c1 and sun_r61_c2.
