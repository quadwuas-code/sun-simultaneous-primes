# C074: An enlarged frequency range without stronger pointwise AP hypotheses

**55/100 (+0).** The extra analytic budget concerns exceptional starts, not individual guarantees. Keep [C073](pass-073.md)'s quadratic model, its $U=X^\sigma$, and the original good-row exclusions. Change the scale of the **auxiliary Fourier multiplier**, not of the model. Write
$$
 D_+=X^{.00001},\qquad a_+=.00016,\qquad T=X^{.51}.
$$

## C1. Average the discarded wave integrals on the actual mask

Use a separate auxiliary linear list: all primitive conductors $\le D_+$, heights $\le T$, distances $a_\rho=1-\Re\rho<a_+$. The two estimates needed are
$$
 \sum_{\mathrm{aux}} X^{-a_\rho}\ll L^8,\qquad
 \sum_{|\gamma|\le T,\ a_\rho\ge a_+} X^{-2a_\rho}
       \ll X^{-.0000448}L^{O(1)}
       \quad\text{for each primitive character}.                     \tag{23}
$$

**Parameter check.** In [C066](pass-066.md)'s joint detector keep $M=X^{.23}, Z=X^{.47}$ and take shift $\delta=.0012$. In the range needed here the same Hurwitz bound ([Khale, (2.4) and Lemma 5.1](https://arxiv.org/pdf/2210.06457#page=8), as detailed in C066) applies on $1-\delta$. The zero detection and off-diagonal Gram exponents, respectively, are
$$
 \begin{aligned}
 -.47(\delta-a_+)+.23\delta+4.45\delta^{3/2}+.00001\delta&<-.000027,\\
 -.23(\delta-2a_+)+4.45\delta^{3/2}+.00002\delta&<-.000017 .
 \end{aligned}
$$
Thus the detector still has a negligible deviation and the negative power in the Gram row sum still absorbs after the $O(L^4)$ loss. The low heights use [C068](pass-068.md)'s log-free count with $99\cdot .00001<.94$ and $a_+<1/40$. The count $\ll L^8 X^{.94a}$ through $a\le a_+$ and the first estimate follow as there. For the second estimate rerun C068 (A)–(B) for the individual character. In the smaller-$A$ range the exponent $-.86(.45)+.2505(.51+.00001)+.255$ is still below $-.004$; above $.05$, $.035+.95A+.000005<1.90A$. Thus the same bounds $X^{1.72A},X^{1.90A}$ up to log factors apply. Binning from $a_+$ now saves $.28a_+=.0000448$, less than the other range's $.005$. None of the quadratic repulsion estimates is reapplied at $D_+$.

**Measured error, not a simultaneous AP grid.** Let $E$ be any subset of the shell and $N=|E|$. For $q\le D_+$ and each reduced $b\bmod q$ write $\alpha=b/q+\theta$, $|\theta|\le D_+/X$. Use the same $K B_\rho$ expansion as [C072](pass-072.md) with the auxiliary list. We claim that its error $\mathcal R$ satisfies
$$
 \sum_{q\le D_+}\sum_{b\bmod q}^{*}
 \int_{-D_+/X}^{D_+/X}|\mathcal R(b,q,\theta)|^2\,d\theta
 \ll XN X^{-.0000048}L^{O(1)}.                                    \tag{24}
$$
No rowwise power estimate at this new modulus level is needed.

Indeed start directly with the explicit formula in [C067](pass-067.md) at height $T$ on each offset class $r\bmod q$ and $n\in E$. Multiply by $e_q(-b(n+r^2))$ and integrate against $W(t)e(-\theta(n+t^2))$ via partial summation. Formula remainders including prime powers cost
$\ll N q D_+ X^{.49}L^2$ per frequency by variation. Squaring and integrating over total measure $O(D_+^3/X)$ costs $\ll N^2 X^{-.02}D_+^7 L^4$, smaller than (24).

For each character $\chi\bmod q$ put
$$
 Z_\chi(n,t)=\sum_{|\gamma|\le T,\ a_\rho\ge a_+} (n+t)^{\rho-1}
$$
using the primitive zeros of its inducing character. In this auxiliary calculation $a_\rho\ge a_+$ includes all the way to the left edge of the open strip. For every $t\in V$,
$$
 \sum_{X<n\le2X}|Z_\chi(n,t)|^2
 \ll X\, X^{-.0000448}L^{O(1)}.                                \tag{25}
$$
Expand the square. Partial sums over the full shell of $(n+t)^{i(\gamma-\gamma')}$ cost $\ll X/(1+|\gamma-\gamma'|)$. For $|\gamma-\gamma'|>1$ this follows by telescoping consecutive exponentials divided by $e^{i\Delta_n}-1$, where $\Delta_n=(\gamma-\gamma')\log(1+1/(n+t))$ is monotone of magnitude $\asymp|\gamma-\gamma'|/X=o(1)$; the inverse divisor has total variation $O(X/|\gamma-\gamma'|)$. Partial summation pays $X^{-a_\rho-a_{\rho'}}$. Use $2uv\le u^2+v^2$, the unit-window count of C066 and (23) to deduce (25).

At each fixed $n,t$ the discarded integrand before $W$ and the real shift has the form
$$
 \frac1{\varphi(q)}
 \sum_{r\bmod q:\ (n+r,q)=1}e_q(-b(n+r^2))
      \sum_{\chi\bmod q}\bar\chi(n+r)Z_\chi(n,t).
$$
Its squared modulus is at most $\sum_{\chi\bmod q}|Z_\chi(n,t)|^2$ by Cauchy over the unit classes and **character orthogonality**, losing only one character count. Cauchy on $E\times V$ and then summation of the resulting nonnegative squares on the whole shell, using (25), costs
$\ll N H^2 X q X^{-.0000448}L^{O(1)}$
in squared modulus per frequency. Summing over $q,b$ and integrating the shifts costs in total
$\ll XN D_+^4 X^{-.0000448}L^{O(1)}$,
as claimed. No derivative of a high-height zero or of the mask is taken.

**Consequences for the multiplier.** With (24) in place of the pointwise AP remainder, (18) and (21) remain valid with **outer** denominator and width $D_+$ and unchanged inner $U$. The new error is smaller than both claimed energies. For the retained list use (23); the additive large sieve needs $D_+^2\ll X$, and (22)'s off-diagonal test needs $(1+G)D_+^4=o(XG^{-1/2})$ for $G\ll X^{.01}$, both immediate. The original (17) is unchanged.

In (19) replace the multiplier scale by $D_+$ and the projected-prime height by $T'=D_+^6$. For this step discard at $a_+$; the class errors are
$$
 \ll D_+(XL^2/T'+\sqrt X L^2)+ X^{1-a_+}T'L
 \ll X D_+^{-5}L^2 .
$$
The factor $D_+$ from the classes and $O(D_+^3/X)$ from the arc measure cost $O(D_+^{-1}L^2)$ after inversion, adequate for the physical sup bound. The coefficient sum uses (23) since $T'\le T$. The old model is still supported in spectral centers with denominators $\le RU$ before smooth modulation, and the Schwartz clipping has all the earlier savings. It follows that (19)–(20) hold with $D_+$, in particular with signed-pairing cost
$$
 \ll XH X^{-.000009/(K+1)+o(1)}.                               \tag{26}
$$
Repeating C073's relative comparison gives its conclusion for every fixed
$$
 0<\alpha\le \min\!\left(\frac{\sigma}{10},
                             \frac{.0000059}{K+1}\right).
$$
Indeed the real exponent in (26) after dividing by the floor is at most $(-.000009+1.5\cdot .0000059)/(K+1)<0$. No numerical assumption on $K$ has been made.


## C2. Full centered energy via the linear slot and a separate minor-arc argument

We now bound the actual output **energy**, not just its pairing with this particular quadratic prime error. Let $K_L\ge1$ dominate the absolute exponents of [Peluse-Prendiville, Theorem 1.5 and Definition 1.3](https://arxiv.org/pdf/2003.04122v2#page=3), including the small-size alternative. This need not be the same $K$ as in (26). Let $\Pi_{\mathfrak A}$ be the orthogonal Fourier projection for [C072](pass-072.md)'s denominators $\le U$ and widths $U/(100X)$. We obtain
$$
 \boxed{\displaystyle
 \|(1-\Pi_{\mathfrak A})R_E\|_2^2
 \ll XN U^{-1/3+o(1)}+
 X^2 X^{-.000000125/(K_L+1)+o(1)} .}                          \tag{27}
$$
Here $E$ may be any subset of the original shell with $N\ge X U^{-.1}$; in particular it may be the marked failures before or after lesser exclusions. The range inside the $D_+$ arcs follows from C1's versions of (18), (21). We treat the **whole exterior** independently.

**Second-slot model.** Put $B=D_+^{1/40}=X^{.00000025}$, $J=(X,2X+H]$. Define on $J$
$$
 g(y)=V_{B^2}(y)\left(1-
 \sum_{\substack{\mathrm{aux}\\d_\chi\le B,\ |\gamma|\le HB^2}}
       \bar\chi(y)y^{\rho-1}\right),\qquad
 g_0(y)=\Theta(y)-g(y),\qquad
 V_{B^2}(y)=\sum_{m\le B^2}\frac{\mu(m)c_m(y)}{\varphi(m)} .
$$
Extend both $g,g_0$ by zero. Both are $X^{o(1)}$-bounded by (23) and C067's Ramanujan divisor bound. We claim that every $1$-bounded local function $\phi$ of modulus $q\le B^{1/2}$ and resolution $M\ge H/B^{1/2}$ satisfies
$$
 \left|\sum_y g_0(y)\phi(y)\right|\ll X B^{-1}.                \tag{28}
$$
Such a function is constant on classes modulo $q$ in each interval of a partition of length $M$. Intersect this partition with $J$ and subdivide further at length $H$ if needed; there are $O(H B^{1/2})$ intervals, even when $M>|J|$.

* Apply the differenced formula at height $T$ per interval and unit residue. The total explicit remainder including prime powers is $O(H B X^{.49} L^2)$. For discarded waves $a_\rho\ge a_+$, the function $Z_\chi(y)=\sum_{\rm discarded} y^{\rho-1}$ for a single character satisfies $\int_J|Z_\chi(y)|^2\,dy\ll X X^{-.0000448}L^{O(1)}$ by (25)'s proof, now integrating powers directly. After taking absolute values and summing the disjoint intervals, the total discarded cost is at most
$$
 \sum_{\chi\bmod q}\int_J |Z_\chi(y)|\,dy
 \ll qX X^{-.0000224}L^{O(1)} .
$$
  The $\varphi(q)$ target classes cancel the formula's denominator. For retained waves with $|\gamma|>HB^2$, each interval integral of $y^{\rho-1}$ is $\ll X^{1-a_\rho}/|\gamma|\ll H B^{-2}X^{-a_\rho}$. Each primitive character induces at most one character at this modulus. Using (23) and the number of intervals, their total is $\ll XB^{-3/2}L^8$.
* On the model side a surviving wave of conductor $d\le B$ and one target class modulo $q$ has the same complete mean as in [C067](pass-067.md), since $[d,q]\le B^2$. It is zero unless $d\mid q$ and the target $u$ is a unit, and is then $\bar\chi(u)/\varphi(q)$. Indeed the Ramanujan indices not dividing $[d,q]$ have mean zero and the others complete the unit factor there. This includes the constant term. Incomplete periods over all indices cost $\ll \sum_{m\le B^2}m[d,q]\ll B^6$ for each wave, interval and class before real weighting. The weight has supremum plus variation $\ll B^2 X^{-a_\rho}$ on length at most $H$. The total cost is $\ll H B^9 L^8$ by (23). Nonunit residue classes have no actual primes in $J$.

These errors prove (28), without requiring pointwise AP goodness at a new scale.

**Energy of the error.** Write $R_E[f]$ for the C071 output with $\Theta(P)$ replaced by $f(P)$. Use a $1$-bounded last-slot phase supported in $[1,\lceil4X\rceil]$ realizing $\|R_E[g_0]\|_1$. Modulate the first and last slots by the Fourier integral for $W$ in C067, leaving $g_0$ **unchanged**. Apply the cited Theorem 1.5 to the three normalized slots with $\delta=B^{-1/(2(K_L+1))}$. A normalized correlation above the theorem's threshold would imply correlation of $g_0$ with a local function of the type in (28) of size $\gg X\delta^{K_L}$, impossible. Indeed $\delta^{-K_L}=o(B^{1/2})$ absorbs the fixed constants and the normalizer of $g_0$ is at least one; the small-size alternative is also impossible. Integrate against $|\widehat w|$ over the whole line. The sup norm of the output is trivially $\ll H X^{o(1)}$, so
$$
 \|R_E[g_0]\|_1\ll XH\delta X^{o(1)},\qquad
 \|R_E[g_0]\|_2^2\ll X^2\delta X^{o(1)}.                        \tag{29}
$$

**Energy of the model in the exterior.** For $\alpha$ outside the $D_+$ arcs and every real $\xi$,
$$
 \left|\sum_{k\in V} e(-\alpha k^2+\xi k)\right|
 \ll H D_+^{-1/2}X^{o(1)} .
$$
Indeed Dirichlet approximation with limit $\lceil X/D_+\rceil$ gives a reduced denominator $D_+<r\le\lceil X/D_+\rceil$ and error $\le r^{-2}$. Squaring and differencing bounds the square by $O(H+\sum_{h\le H}\min(H,\|2h\alpha\|^{-1}))$. In blocks of length $\lfloor r/8\rfloor$ the frequencies $2h\alpha$ are separated by $\gg1/r$ by the approximation, so this is $\ll H+(1+H/r)(H+r\log r)$.

For a single wave, include the constant as usual. For each $m\le B^2$ the periodic coefficient $\mu(m)c_m(y)\bar\chi(y)/\varphi(m)$ expands in at most $B^3$ frequencies with coefficients of modulus at most one. In the real variable $z=k/H$ expand $W(Hz)(n+Hz)^{\rho-1}$ by Fourier inversion. Its transform $C_s(n)$ at frequency $s$ satisfies
$$
 |C_s(n)|\ll X^{-a_\rho}\min(1,B^4/|s|^2),
$$
by the smooth compact support and two derivatives, since $|\gamma|\le HB^2$. For each periodic frequency $\nu$ and $s$, the output transform factors into the preceding quadratic sum at $\xi=\nu+s/H$ and
$\sum_{n\in E} C_s(n)e((\nu-\alpha)n)$.
The latter has full circle norm at most $\sqrt N\sup_n|C_s(n)|$ by Plancherel. The integral of this supremum bound costs $O(B^2 X^{-a_\rho})$. Thus the triangle inequality in norm over $m,\nu,s$ and (23) give
$$
 \left(\int_{\rm exterior}|\widehat{R_E[g]}|^2\right)^{1/2}
 \ll H\sqrt N D_+^{-1/2} B^7 X^{o(1)}
 = H\sqrt N B^{-13+o(1)}.
$$
Together with (29), $R_E=R_E[g]+R_E[g_0]$ and the middle ranges this proves (27).

**What this buys.** For $0<\alpha\le\min(\sigma/10,.00000004/(K_L+1))$ and $N\ge X^{1-\alpha}$, (27) is $\ll N^2 X^{-\alpha-\epsilon}$ for some fixed $\epsilon>0$: the required strict inequalities are $2\alpha<\sigma/3$ and $3\alpha<.000000125/(K_L+1)$. Thus the signed off-diagonal target of [C071](pass-071.md) is met at the **wider paid projection** $\mathfrak A$ on the actual marked rows in this exponent range. Combine (17) and the floor with cutoff $X^\alpha$ to obtain the same short-window conclusion by an energy argument, independently of the bounded subtraction in (19)-(20). This does not prove that the narrow projection of (16) suffices; nor does it resolve the unknown inverse-theorem powers or a prescribed exceptional input.

**Mutual checks.** C2 verified the auxiliary detector, per-character moments, orthogonality and multiplier costs. C1 verified the local-function theorem and normalization, linear discrepancy, model variation, Weyl exterior and relative energy exponents. Both approve, as internal deductions only. No numerical onset and no all-input result.
