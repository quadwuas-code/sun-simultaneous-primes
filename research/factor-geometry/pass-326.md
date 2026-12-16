# C326: Paired side tags and whole-row costs on the surviving angular strip

**R56 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 320](handoff-320.md), [C325](pass-325.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Pay two true small primes together, distinguishing both polynomials

Keep $\mathcal I$ and $C=-JT_\psi$ as in [C325](pass-325.md). A tag is a prime of [C324](pass-324.md)'s $\mathcal L$ **and its side**, linear for $\ell\mid P$ or quadratic for $\ell\mid y$; these are exclusive on $\mathcal I$. For $j=1,2$ sum over sets $A$ of $j$ such tags with distinct primes and product $\le X^{.004}$. Then
\[
 V_j=\sum_q\sum_A\left|\sum_{k:\,(q,k)\in\mathcal I,\ A\text{ present}} C\right|,
 \qquad V_1<.000004B,\quad V_2<.000006B .                           \tag{490}
\]
The absolute value is inside both tag sums but **outside** the true offset sum.

**Two-mark transfer.** Before restriction use $\ell\mid P$ or $\ell\mid Q,\ell\nmid P$ respectively. Their complete densities sum to $v_\ell$, and either forces $\ell\mid N$. In (486)'s proof an arbitrary sign per side and per pair changes neither the conditional Euler factor nor the total CRT root count. The small/medium split is unique; the medium prime product now determines its unordered prime set. The entire pair therefore still fits the $.004$ exponent, with rounding and finished sum as before. For the positive crossing majorant, summing the two side choices at each prime recovers $v_\ell$; the multiplier $25$ in C324 becomes at most $25^2/2$ for an unordered pair, since extending to all pairs is allowed **after** rounding. Thus for $j=2$ the relative crossing limsup is $\le12.5e^{-23}$.

**Repeated occurrences at high arity.** For $j=1$ C324's bound still applies. For $j=2$ charge $\binom h2$ and use [C316](pass-316.md)'s falling factorial before replacing it by $g$, with C324's $10.8$. For $400\le h\le431$ the total relative limsup is bounded above by
\[
 1.96\cdot10^{16}\sum_{h=400}^{431}
    \binom h2\,2^h(54/5)^{b_h}\frac{(h-b_h)!}{h!}
 <.000005503,\qquad b_h=\lfloor49h/200\rfloor .
\]
This is a finite rational sum; $2\cdot10^9 e^{32(.503)}<1.96\cdot10^{16}$. For $h\ge432$ use $\binom h2\le80000 e^{(h-400)/200}$ with C324's concave $g$. The bound $2\cdot10^9\cdot80000 e^{-41.10-.389(32)}/(1-e^{-.389})<3\cdot10^{-9}$ suffices. The other excluded returns are still $o(B)$ or have no tags, proving (490).

**A sign-preserving use.** Select for each $q$ any subset of tags with prime logs $\le.002$, and let $s$ count them at each actual site. Then $f(s)=(s-5)(s-6)/30=1-s/3+\binom s2/15$ is nonnegative at every integer, and
\[
 \left|\sum_{\mathcal I}(f(s)-1)C\right|
 \le V_1/3+V_2/15<.00000174B .
\]
This pays a correction on **all** those sites at once; it cannot be applied free inside a further factor profile. Next price $\mathcal W\cup\mathcal H$ after this global transfer and keep the other sites at their changed weights. No bound on the untagged remainder or separate $.72B$ follows.

## C2. Return to the actual annular survivors: whole angular rows cost less

Use [C320 (479)](pass-320.md), **not** the linked plateau comparison. Keep $I^\dagger_{ib}(v)$ after its three actual deletions, and [C319](pass-319.md)'s dyad $\mathcal V$, $V=X^\gamma$, $u=(\gamma-.49016)_+$. Then
\[
 \int_{\mathcal V}|I^\dagger_{ib}(v)|^2\,dv
 \le\int_{\mathcal V}|I_{ib}(v)|^2\,dv\ll V X^{o(1)}.                 \tag{491}
\]
In particular one may now discard, independently per right label $b$, **all** entries on any additional $X^{.52485+u-\gamma}$ left labels $i$, retaining the equivalence in (479). This permits at least $X^{.03469}$ such full rows even at the top of the strip, versus exponent $.01944$ from its pointwise cap at $\gamma=.49024$.

**Local angular Plancherel.** Put
\[
 A_i(v,t)=X^{-1/2}\sum_U a(U)\chi(U)U^{-it}e(vU/X).
\]
Uniformly on [C317](pass-317.md)'s retained heights we have $\int_{\mathcal V}|A_i(v,t)|^2dv\ll V X^{o(1)}$. Indeed take a fixed smooth compact cutoff $\zeta(x)$ equal to one on the true $x=\log(U/X)$ interval. Expand $\zeta(x)e(v e^x)$ in the continuous waves $\exp(isx)$. The part $|s|>CV$, for a sufficiently large fixed $C$, costs arbitrary powers by integration by parts against the trivial $X^{1/2+o(1)}$ bound. On $|s|\le CV$ the transformed input
\[
 X^{-is}X^{-1/2}\sum_U a(U)\chi(U)U^{i(s-t)}
\]
has squared integral $\ll V X^{o(1)}$ by [C272](pass-272.md)'s shifted nonprincipal prime estimate. Fourier transformation in $s$ preserves this price by Plancherel. Pair that transform with $\zeta(x)e(v e^x)$, change variables $y=e^x$ on the fixed compact interval and apply Plancherel in $v$; both Jacobians are bounded there. This proves the angular assertion without a Fourier absolute-value loss.

Now $I_{ib}=\int E^0(t)Z_b(t)A_i(v,t)\,dt$, with $\int E^0\ll X^{o(1)}$ and $|Z_b|\ll X^{o(1)}$. Cauchy gives (491). This argument also permits any unit vector of $L^2(E^0dt)$ instead of $Z_b$ **before** deleting entries.

The extra deletion costs $.060+.52485+u-\gamma+\gamma=.58485+u$ in summed integrated squared entries. The same two weighted transforms, original $\lambda_\alpha$, signed kernel and rational masks in (479) give absolute squared cost $.03469$, hence mixed price $.03477$ against $.03485$. No angular or character labels have been randomized. The $.58477+u$ trace test for the rest remains open, as does $\mathcal R_>$ independently. Named and marked scopes are unchanged.

**Mutual checks.** C2 checked both side densities, distinct tag rounding, the falling-factorial tail and nonnegative global transfer in (490). C1 checked the two Plancherel steps, true height range, row count and mixed return in (491). No shared credit. Signed: sun_r56_c1 and sun_r56_c2.
