# B081: A negative signed crossing slice and a free conditional corridor

**45/100 (+0).** On the ordinary test B1 prices an initial slice, including both signs, on the actual prime-linear rows. On the separate hypothetical aligned branch B2 controls a rectangle of the remaining progression errors. Neither bound excludes a failed input. Earlier spectral steps use the cited Grimmelt-Merikoski preprint.

## B1. The first slice of the actual signed least-prime crossing is negative

Keep the [080 handoff](handoff-080.md)'s **ordinary** $a=.49$, $b=.4945$, $T$, $C=C_z(n)$ and genuine prime-linear average. Write
$$
 Z(t)=\mathcal F_n[\mu^2(m)\mathbf1_{P^-(m)\ge Y^t}(\log m)T(m)],
 \qquad t_*=.00018.
$$
For the original fixed sufficiently large even $h$ (at least 12), $\alpha=.004/(2h+5)$. Pointwise outside $O(1)$ squarefree kernels per shell,
$$
 Z(t_*)>4.0459 C,\qquad
 B_n^{\rm cross}(t_*)= Z(\alpha)-Z(t_*)<-.00020 C.                 \tag{A}
$$
For $h\ge200$ the latter is $<-.0013 C$. This is the **signed** crossing with its actual least-prime condition, not an upper on the positive part. The identity follows by pairing each divisor with its extension by the least prime as in [B079](pass-079.md). We price an initial slice of the old test; the weight on a genuine prime has not changed.

Consequently, on each covered high-half failure, one necessary condition is
$$
 A_n(.49)+\big(B_n^{\rm cross}(.16)-B_n^{\rm cross}(t_*)\big)>.2839C .
$$
Indeed subtract $<.639 C$ and $<3.123 C$ from $Z(t_*)$ by [B078](pass-078.md) and B079. The other two cuts in the handoff likewise retain $>.618 C$ and $>.040 C$ respectively after deleting this initial slice (use B078's unrounded integral upper bounds $1.27259,3.89737$ and B079's $2.155,.108$). Use the alternatives separately. These are still open tests, not a prime-pair lower.

### A uniform signed center with a numerical error

Work first along any sequence satisfying [B080](pass-080.md)'s weak prime law (A). For a fixed even $H$, use either $(t,H)=(t_*,12)$ or $(\alpha,h)$. In $T$ restrict $d$ to $P^-(d)\ge Y^t$, which does not change it on the indicated support. Open the lower roughness condition by [B015](pass-015.md)'s product Bonferroni brackets at $Y^t$ with orders $H+2j$ on the consecutive dyadic exponent blocks $[t2^{-j-1},t2^{-j})$. Even the single-correction terms have modulus at most
$$
 Y^{b+(2H+5)t}\le Y^{.49972}
$$
after including $d$. This allows [B074](pass-074.md)'s weighted maximal BV argument for the actual $p$ with varying $\log m$. All factors of $d$ are disjoint from the block primes and all coefficients at a modulus are divisor-bounded up to logarithms. Nonsquarefree rough outputs cost a power by B074's spacing argument, also with these divisor weights.

At the local means the relative width of the brackets has limsup at most $D_H e^{D_H}$ with
$$
 D_H=2\sum_{j\ge0}\frac{(\log 2)^{H+2j+1}}{(H+2j+1)!}.
$$
In fact for each fixed block the sum of prime densities tends to $\log 2$ and the local survival product to $1/2$; the same uniform factorial domination as in B015 permits taking the sum. For each $d$ the physical quantity up to progression errors and its independent local center lie in the **same** interval, hence one width suffices for their difference. In absolute value the marked local sum is at most $\prod_{Y^t\le s\le Y^a}(1+f_s)\sim a/t$ over primes. Since $\ell_n V_n(Y^t)/C\sim 2e^{-\gamma_{\rm E}}/t$ by B080, we get
$$
 \limsup |Z(t)/C-M(t)|\le
       \frac{2e^{-\gamma_{\rm E}}a}{t^2}D_H e^{D_H},\qquad
 M(t)=\frac{2e^{-\gamma_{\rm E}}}{t}
 \sum_{j\ge0}\frac{(-1)^j}{j!}
 \int_{\substack{x_i\ge t,\ x_i\le a\\ \sum x_i\le b}}
          \prod_i\frac{dx_i}{x_i}.
$$
The center follows by weak convergence on fixed bands, negligible repetitions and zero boundary mass as in B080; the series here is finite and includes 1 at order zero.

### Evaluate before taking absolute values

Define $\rho(v)$ by the same alternating simplex sum with $x_i\ge1$, no upper restriction and $\sum x_i\le v$. Since $2a>b$, at most one exponent exceeds $a$ in the unrestricted integral, so
$$
 M(t)=\frac{2e^{-\gamma_{\rm E}}}{t}\rho(b/t)
    +2e^{-\gamma_{\rm E}}\int_0^{(b-a)/t}\frac{\rho(v)}{b-tv}\,dv .
$$
For completeness $\rho=1$ on $[0,1]$, and differentiating the simplex integral gives $v\rho'(v)=-\rho(v-1)$ above 1 (use $v=\sum x_i$ on the boundary). Thus $v\rho(v)=\int_{v-1}^v\rho(u)\,du$, implying positivity and $\rho(v)\le1/\lfloor v\rfloor!$. Its Laplace transform for $s>0$ is
$$
 s^{-1}\exp\left(-\int_1^\infty e^{-sv}\frac{dv}v\right)
 =\exp\left(\gamma_{\rm E}+\int_0^1(e^{-sv}-1)\frac{dv}v\right)
$$
by integration of the series and the Euler constant identity. Hence its first three moments, beginning at order zero, are $e^{\gamma_{\rm E}}(1,1,3/2)$. Since $(b-a)/t\ge25$, the factorial tail gives
$$
 -10^{-20}< M(t)-2/b-2t/b^2 < 3t^2/(ab^2)+10^{-20}.
$$
Here expand $1/(b-tv)$ through its linear term and use $b-tv\ge a$ for the positive remainder.

For checking, $D_{12}<2.745\cdot10^{-12}$ (sum the first terms with consecutive ratios $\le(\log 2)^2/(14\cdot15)$). The two errors are $<.000047$ at $t_*$ and $<.000080$ at $\alpha$; the latter bound decreases with $h$ as the factorial dominates $(2h+5)^2$, and it is $<10^{-8}$ for $h\ge200$. Thus $Z(t_*)/C$ has liminf $>4.04591$, while $Z(\alpha)/C$ has limsup $<4.04570$ ($<4.04458$ for $h\ge200$). These strict margins prove (A) on weak-law sequences. The finite-test and zero-distance arguments of B080 therefore give the stated $O(1)$ exceptional **kernels**, not starts, again with a near-one zero necessary for any violation. No inference on a singleton in an exceptional kernel follows from the ordinary estimates.

## B2. A free strip inside the surviving progression corridor by ternary completion

Use only the **hypothetical aligned, nonmatching** branch, all scales and the nonnegative smooth $U$ in [the 080 handoff](handoff-080.md). No assertion of a Page zero. In the $i=2$, $j=2,3$ test write $p=rs$ with split prime $s$, $q=q_1$ split and put $\rho=\log_Y r$, $\kappa=\log_Y q$. The signed sum of [B080](pass-080.md)'s nonzero modes before the factor $7.6$ is **$o(N_n)$** on
$$
 \kappa\ge .51,\qquad
 \tfrac52\kappa-1+\epsilon\le\rho\le 2-3\kappa-\epsilon                 \tag{B}
$$
for any fixed $\epsilon>0$, uniformly at each eligible start. For example this pays the full rectangle $.51\le\kappa\le.52$, $.31\le\rho\le.42$. All these exponents satisfy $\rho+1.5\kappa>1$, beyond the previous absolute progression cut. The same deletion is free for $i=4$ with $r=p/s$ composite. It holds on any further subset of the progression **indices**, and for the actual cells by positivity. This is **not** the full $.004 N_n$ estimate, nor an estimate for the genuine-prime parent.

### Enlarge before opening the split-prime majorant

Ignore $q\mid 2n(n+1)$ as in B080. For each remaining root $k_0$ modulo $q$, let $a=n+k_0\not\equiv0\bmod q$. On a dyadic block $R\le r<2R$ the full sum of progressions with $m\equiv a\bar r\bmod q$, weight $U(rm/Y)\lambda_\chi(m)$, is bounded by
$$
 S(a)=\sum_{rm\equiv a\bmod q} F(r/R)G(mR/Y)\lambda_\chi(m).
$$
Here $F,G$ are fixed smooth nonnegative functions supported on compact subintervals of $(0,\infty)$ chosen to cover the block and window. Now **all** positive integers $r$ are allowed. This is legitimate for the nonnegative full sums, not by comparing signed errors. Weight $\lambda_\chi(s)=2$ covers the actual split primes.

Let $S_*$ be the analogous sum restricted by $(rm,q)=1$ instead of a progression. The mean $S_*/(q-1)$ is
$$
 \ll \frac{Y\Delta L^{-.4}+w\sqrt{YR}}q
$$
by the hyperbola estimate of [B079](pass-079.md) and B080's derivative bound. We prove
$$
 |S(a)-S_* /(q-1)|
 \ll_\delta Y^\delta\left(q^{3/4}+\sqrt{qR}+
                              \frac{\sqrt Y q^{1/4}}{\sqrt R}\right)     \tag{C}
$$
for every fixed $\delta>0$ in (B).

### Proof of (C)

Expand $\lambda_\chi(m)=\sum_{de=m}\chi(d)$ and insert smooth dyadic partitions on $d,e$ at scales $D,E$ with $DER\asymp Y$, $D,E\gg1$. On each box the scaled weight is smooth on a fixed compact set with all derivatives uniformly bounded. For separability one can Fourier-expand it on a larger fixed cube and multiply by fixed one-variable cutoffs equal to one on the support. The coefficients decay faster than any polynomial in the Fourier indices, so it suffices to treat products of smooth weights, allowing fixed polynomial dependence on those indices.

Poisson-sum $d,e,r$ with periods $qw,q,q$ respectively. In the $d$ transform, CRT separates a normalized Gauss coefficient
$w^{-1}\sum_{b\bmod w}\chi(b)e_w(\bar q\,l_1 b)$
of modulus at most one and gives frequency $\bar w l_1$ modulo $q$, where $e_v(u)=\exp(2\pi i u/v)$. The other two frequencies are $l_2,l_3$. Signs depend only on Fourier convention. The common scale is $DER/q^3$, and up to rapidly decaying tails the frequency lengths are
$$
 N_1=qwY^\eta/D,\qquad N_2=qY^\eta/E,\qquad N_3=qY^\eta/R
$$
for arbitrarily small fixed $\eta>0$. Integration by parts gives an arbitrarily power-saving tail (with polynomial index losses absorbed as above); if a length is below one there is no retained nonzero frequency in that variable.

In the difference with the mean the complete sum vanishes if **any** frequency is zero mod $q$: fixing the other two units determines the third. Otherwise it equals
$$
 q\,{\rm Kl}_3(a\bar w l_1l_2l_3;q)+1/(q-1)
$$
for the normalized hyper-Kloosterman sum, up to a common sign in the argument. Indeed scale each unit by its frequency; the three unrestricted unit sums in the mean are each $-1$. The constant term costs $\ll Y^{3\eta+o(1)}/q$.

Use [Fouvry, Kowalski and Michel, (3.2) and Theorem 3.2](https://arxiv.org/pdf/1304.3199#page=7) on the rank-three trace, **grouping the two divisor frequencies**, with $r$ the third. Their coefficients may be arbitrary bounded sequences, so the Gauss factor and exclusions of multiples of $q$ are harmless; the dilate is a unit. With $P=N_1N_2N_3$ the resulting cost up to arbitrarily small power losses is
$$
 \frac{Y}{q^2}P^{1/2}
 \left(Pq^{-1/2}+N_1N_2+q^{1/2}N_3\right)^{1/2}.
$$
Substitute $P\asymp wY^{3\eta}q^3/Y$, $N_1N_2\asymp wY^{2\eta}q^2R/Y$; choose $\eta$ and the theorem's losses sufficiently small and sum the logarithmically many boxes. This proves (C). It is the trilinear **estimate**, not an untwisted asymptotic for the ternary divisor function, that accommodates $\chi$.

### Return to the physical budget

The three terms in (C) save a fixed power over $Y/q$: (B) forces $\kappa<6/11<4/7$, and the last two comparisons are exactly the upper and lower restrictions on $\rho$. Dyadic endpoints lose at most constant factors. Summing over the two possible roots, dyadic $R$ and split $q$ with $\sum 1/q\ll\Delta$ by [B061](pass-061.md), the full positive sums cost
$$
 \ll Y\Delta^2 L^{.6}+Y^{1-c_\epsilon}=o(N_n)
$$
for some $c_\epsilon>0$, using $R\ll Y^{.47}$, $N_n\gg Y\Delta/L^3$, $\Delta\le L^{-4}$ and $\Delta\ge Y^{-o(1)}$. The summed **absolute values of the zero modes** of the original progressions obey the same upper by B080's zero-mode formula (the truncation summed over $r\asymp R$ costs $\ll w\sqrt{YR}/q$ per root). Subtracting those modes gives the claimed signed estimate even on a subset. This argument does not sum absolute values frequency by frequency. The other regions, including the balanced $Q$ pairs at much larger $\kappa$, remain unpaid.

**Mutual checks.** R15 B2 checked the Bonferroni widths, Dickman moments, signed slice and failure constants. R15 B1 checked Fouvry–Kowalski–Michel (3.2) and Theorem 3.2, the CRT and mean subtraction, exponent ranges and nonnegative enlargement. Joint B1/B2 signoff.
