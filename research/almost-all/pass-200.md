# A200: Competitive outer zeros and deletion of same-residue packet aliases

## A1. Only a competitive outer zero can still interfere

Keep the classical matching-zero setup of [A196](pass-196.md), $\Delta\le48$, **without** simplicity or central isolation. Call $d\le87$, $|\tau|\le144$ central and let $d_0$ be the smallest central deficit. There are one or two central zeros by [A199](pass-199.md). For sufficiently large fixed $J,R_*$ it suffices to have **no** zero of that character in
$$
 \boxed{\displaystyle 144<|\tau|\le R_*,\qquad
 d\le\min\{J,\ d_0+8+(25/8)\log(1+(\tau/150)^2)\}.}                \tag{1}
$$
Then the original [A195 (1)](pass-195.md) trace supremum is $\gg\log Y'$ on a set of $y=\log Y'/\log Y\in[1,1.05]$ of measure $\gg1$. The increment $35$ in A198's curve is now $8$ above the **better** central zero and only the outer region is tested. We do not prove or assume that the matching zero actually occurs. This diagnoses an auxiliary sufficient estimate and uses neither #003 nor #384.

### Spend only the unused part of the local mass

Use A196's formula with $J\ge87$ large, taking the same small tail as [A198](pass-198.md). Among the retained zeros with $|\tau|\le R_*$ apply A199 (1a) with $a=130,b=0$. The total of
$$
 K(d,\tau)=\frac{130+d}{(130+d)^2+\tau^2}
$$
is at most $.01199$ since their number is bounded in terms of $J$. Put $B_0=.01199-1/178$, subtracting the match. If there is a central companion of deficit $d_c$ and frequency of modulus $T$, put $B_1=B_0-K(d_c,T)$, else $B_1=B_0$.

All remaining zeros in this list exceed the curved ceiling in (1), including those with $|\tau|\le144$ and $d>87$. Their short- and long-slot errors after removing $e^{-d_0x}$ and $e^{-d_0(y-x)}$ have moduli at most
$$
 p_*=186e^{-2.56}B_1,\qquad q_*=186e^{-5.2}B_1
$$
up to $o_{J,R_*}(1)$. Indeed as in A198, $v=1+(\tau/150)^2$ and $t=d-d_0-8-(25/8)\log v>0$ give
$$
  K^{-1}\le186+(25/8)\log v+t+(22500/138)(v-1)\le186v+t.
$$
Multiply by $e^{-.32(d-d_0)}$ or $e^{-.65(d-d_0)}$. The product perturbation is therefore at most $E=2(p_*+q_*)+p_*q_*$. With just the match, $E<.20$ and the central product is one. With two central zeros we next show
$$
                    \max_y |C(y)|> E+.004,                         \tag{1a}
$$
where $C$ is precisely the two-wave average of [A197](pass-197.md).

### Keep the actual angular separation of the two prime slots

The midpoint error in A197 is at most $10^{-6}(T^2+6)$, with $T\le144$. For $\lambda=|d_c-\Delta|\ge1$, the midpoint product has modulus at least $(1-e^{-.32})(1-e^{-.65})$, giving $|C|>.110$ after error. Here $E<.098$ since $K(d_c,T)\ge\min_{u=130,217}u/(u^2+144^2)$.

For $\lambda<1$ we have $d_c\le49$. For $T\le H$ use $K(d_c,T)\ge\min_{u=130,179}u/(u^2+H^2)$. At $H=20,50,80,144$ this gives respectively $E<.027,.037,.053,.093$. Write $b$ for the slice midpoint as in A197. A factor with midpoint angle $\theta$ has modulus at least $\sin(\min(\pi/2,\operatorname{dist}(\theta,\pi+2\pi\mathbb Z)))$.

* For $0\le T<4$ the midpoint product is at least $\sin^2(2.88)$. For $4\le T\le7.5$ the first factor is at least $\sin(2.625)>.49$. Choose $y$ so the long angle has distance at least $.0167T$ from odd multiples of $\pi$, possible since the angle traverses an interval of length at least $.05\cdot.668T$. For $7.5\le T\le10$ the second factor is at least one since $4.875\le T(y-b)\le7.2$, and likewise choose short-angle distance at least $.00825T$. These give $|C|>.032$ after error at some scale.
* For $10\le T\le144$ A197's two bad-interval argument still works with $.005T$ in place of $.004T$: $(.05\cdot.670+.010)144<2\pi$ and $.010/.330+.010/.668<.05$. Take both distances at least $.005T$. Since $0<y-3b<.022$ by the actual endpoints, for $T\le80$ at least one distance is also at least $(\pi-.022T)/3$: subtract twice the short angle from the long angle, noting that odd minus twice odd is odd. On each of $[10,20],[20,50],[50,80]$ bound the midpoint product below by $\sin(.005 T_{\min})\sin((\pi-.022T_{\max})/3)$. After error this gives respectively $|C|>.038,.060,.103$. On $[80,144]$ use $\sin^2(.4)$ before error to get $|C|>.130$.

This proves (1a). By A197's derivative argument there is an interval of length $\gg1$ and a single rotation with real part of the central contribution above $(E+.003)e^{-d_0y}$, including its common phase; only bounded central frequencies enter this choice. Subtract the perturbation. The margin $.003e^{-50.4}$ exceeds the $e^{-57.2}$ transfer threshold. Integrate as in A198, taking $R_*$ sufficiently large after $J$ to pay the remaining distant pairs, and conclude as there. No cancellation is asserted for the competitive outer zeros in (1).

## A2. Remove all equal-residue interactions on almost all of the long moduli

Retain the actual packet, $x$, $f_p,\phi,J_p,P_p,N,\sigma$ of [A199](pass-199.md), on the external [#384 premise](handoff-195.md), no LPZ or local replay. Put
$$
       C=X^{-.00044}U/M,\qquad A=U/C,\qquad R=N/C,\qquad I_0=1/(MU).
$$
Here $R\asymp X^{.00044} M/D$ tends to infinity. For every fixed prime threshold $t$ one has
$$
 \boxed{\displaystyle
 \frac1C\sum_{C<q\le2C}\ \sup_\pi\
 \sum_{a\bmod q}\int|\phi(r)|^2
      \left|\sum_{p\equiv a\bmod q} f_p(r)P_p(r)\right|^2dr
    \ll X^{o(1)} I_0/R.}                                             \tag{2}
$$
The supremum is over all permutations from A199; the moduli are all integers. Consequently if the centered target fails, [A199 (2)](pass-199.md) holds **with the extra restriction $p\not\equiv p'\bmod q$**, hence also $i\not\equiv j\bmod q$, for all but $O(C X^{-.00008})$ of these moduli and all permutations on them. Indeed $I_0/R\asymp X^{-.00044}/(\sigma M^2)$. Remove the equal-residue square from A199's full expansion at cost at most $X^{-.00034}/(\sigma M^2)$ off that exception by Markov. The $i=j$ diagonal is then absent, and A199's close-pair bound applies to any subset of the close pairs. This does not bound the remaining cross-residue terms.

### A joint denominator calculation

Let $\mathcal F(r,\alpha)=\sum_p f_p(r)e(\alpha p)$ on $\mathbb T=\mathbb R/\mathbb Z$, and denote integration against $|\phi(r)\mathcal F(r,\alpha)|^2\,dr\,d\alpha$ by $\mathcal I$. For any nonnegative periodic $H$,
$$
           \mathcal I[H(Vr)]\ll X^{o(1)} I_0\int_{\mathbb T} H .
                                                                         \tag{2a}
$$
In fact orthogonality leaves $\sum_p|f_p|^2$. Use A199's pointwise bound by $G(x/(pVr))$ in each term, and freeze that detector on intervals of length $1/V$ at error $O(KM/V)=o(1/M)$. Its integral on the fixed range is $O(1/M)$.

On each residue $P_p$ is common, with square bounded by a constant times
$$
   W(qVr),\quad W(s)=\left|\frac1l\sum_{j=1}^l e(js)\right|^2+
              \left|\frac1l\sum_{j=1}^l e(j(s+1/(2l)))\right|^2,
               \quad l=\lfloor R\rfloor.
$$
Indeed $|J_p|\asymp R$ and the two numerators in the geometric formula give sine and cosine, so $W(s)\gg(1+R^2\|s\|^2)^{-1}$, with $\|s\|$ distance to the nearest integer. Its Fourier coefficients are $O(1/R)$ supported in $|b|\le R$. Impose $p\equiv p'\bmod q$ by multiplying $|\mathcal F|^2$ by $\sum_{|a|\le 2A}e(aq\alpha)$ and integrating in $\alpha$; this is exact since $|p-p'|\le2U$. Sum the resulting geometric series in $q$. The left side of (2) is thus
$$
       \ll \frac1{CR}\sum_{|a|\le2A,\ |b|\le R}
            \mathcal I\big[\min(C,\|a\alpha+bVr\|^{-1})\big].        \tag{2b}
$$

Put $\Theta=N^{-1/2}$. The terms $a=0$ inside the sums cost $\ll X^{o(1)}(C+R)I_0$ by (2a), separating $b=0$. For $a\ne0$ the parts with distance at least $\Theta$ together cost
$$
             \ll X^{o(1)}A(\Theta^{-1}+R)I_0.
$$
For each $a$ keep just the closest $b$ at cost $\Theta^{-1}$ in the truncated majorant, and bound the others by $\min(\Theta^{-1},2/\|mVr\|)$ with $m$ their nonzero difference from that closest index. Sum over $0<|m|\le2R$ using (2a).

### Near a rational slope, the large additive twist is common in the product

It suffices by reflection to take $a>0$. Change variables $\alpha=(j+\theta-bVr)/a\bmod1$ on the remaining part, averaging over $j\bmod a$ with $|\theta|<\Theta$. We claim
$$
 \frac1a\sum_{j\bmod a}\int|\phi(r)|^2
          |\mathcal F(r,(j+\theta-bVr)/a)|^2\,dr
 \ll X^{o(1)}
     \left[(1+\Theta U/a)I_0+\frac{X^{-.0494}}{aM^2}\right].         \tag{2c}
$$

Let $\widetilde L$ be the full untruncated sum of [A197](pass-197.md)'s $L_j$, and $\eta$ a fixed smooth compact cutoff on the positive axis equal to one for $u=pr/U$ on the support. Write
$$
  H_{a,b}(u)=\eta(u)2\log(Bu)\widetilde L(Bu)e(-bBu/a),
  \qquad \widehat H(s)=\int H_{a,b}(u)u^{-is}\,du/u .
$$
The additive factor involving $b$ belongs **inside this one common function**. The sum in (2c) before squaring is
$$
           U^{-1}\sum_p H_{a,b}(pr/U)e((j+\theta)p/a).
$$
By orthogonality in $j$, then character Parseval (all $p>a$), bounding $|\phi(r)|^2 dr$ by a constant times $dr/r$, and Plancherel in $\log r$, (2c)'s left side is bounded by a constant times
$$
 \frac1{\varphi(a)}\sum_{\chi\bmod a}
    \int|\widehat H(s)|^2
        \left|\frac1U\sum_p\chi(p)(p/U)^{is}e(\theta p/a)\right|^2 ds .
$$
Here $\int|\widehat H|^2\ll X^{o(1)}Q\ll X^{o(1)}/M$ by A197's packet transform and the compact cutoff. The tail $|s|>X^2$ is negligible by differentiation, since even $B|b|/a\ll X^{.72}$ and the other frequencies are $O(T_0)$.

The prime mean in this integral equals
$$
   1_{\chi=\chi_0}\int_{1/2}^{t/U} z^{is}e(\theta Uz/a)\,\frac{dz}{\log(Uz)}
            + O\big(X^{o(1)}(1+\Theta U/a)^{1/2}U^{-1/2}\big).
$$
To see this apply [A170 (2b)](pass-170.md) first without the additive modulation, retaining the pole also at low heights as in [A195](pass-195.md). For each sharp endpoint the unsmoothed version on this dyad follows by the half-integer step argument of A186; the pole inverts to the indicated prime-density integral and higher powers cost $X^{o(1)}U^{-1/2}$. Multiply by the additive modulation using a fixed enlarged smooth cutoff in $\log z$. Its Fourier mass is $\ll(1+\Theta U/a)^{1/2}$ by Cauchy and Plancherel on the function and scaled derivative, with negligible tails above $X^2$. The displayed pole has squared integral norm $O(1)$ and is $O(1/|s|)$ for $|s|>X^{.3}$ by parts since $\Theta U/a\le U$. Thus (2c) follows once we prove
$$
            \sup_{|s|\le X^{.3}}|\widehat H(s)|
                         \ll X^{-.0247}/M.                            \tag{2d}
$$

### The low frequencies of the modulated column

For $b=0$ use A197's support $\omega\gg Y$; for $|b/a|> X^{-.0248}$ use $B|b/a|\gg T_0 X^{.0001}$. In either case nonstationary integration in $u$ against the A197 integral gives arbitrary saving. Otherwise $0<|b/a|\le X^{-.0248}$. Poisson in $m=Bu$ replaces the integral by
$$
  B^{-1}\sum_m L_F(m)\,2\log m\,\frac Bm\eta(m/B)
                   (m/B)^{-is}e(-bm/a)
$$
at negligible cost. Indeed nonzero modes have derivative of order at least $B$ in $u$, dominating the displayed and packet frequencies. Off physical truncation the untruncated column is negligible as in A197.

Apply [A192](pass-192.md)'s frozen mixed-leg proof to this sum. The smooth factor multiplying $e(-bm/a)$ can be frozen from $m=n+h$ to $n$ at cost $\ll X^{.3+o(1)}D/B$, and changes A192's $X^{o(1)}\sqrt K$ Fourier-mass bound by at most an $X^{o(1)}$ factor: its derivative in the log variable costs $O(X^{.3+o(1)})\ll KM$. For the nonprincipal character part the normalized price is
$$
     \ll X^{.00001+o(1)}(U^{-1}+\sqrt{aK/B}),
$$
well within (2d) since $a\ll X^{.05544}$. The mean of $e(-b(n+h)/a)$ over units $n$ has modulus at most $1/\varphi(a/(a,b))$ by the Ramanujan sum. This denominator in reduced form is $\ge X^{.0248}$. The remaining absolute weight costs $X^{o(1)}/M$ by A169's detector sum and rapid decay in $h/D$; no $X^{.00001}$ loss is needed on the mean. This proves (2d) and (2c).

### Sum the resonances

The $\theta$ integral of the truncated reciprocal is logarithmic. Hence (2b) is at most
$$
 \frac{X^{o(1)} I_0}{CR}
   \left[C+R+A(\Theta^{-1}+R)+R\Theta U+
                       R X^{-.0494}U/M\right].
$$
Every term besides $C$ is $o(C)$: $C\ge X^{.1712}$ for large $X$, $A\le X^{.05544}$, $R\le X^{.03044+o(1)}$, and $A\Theta^{-1}=R\Theta U=A\sqrt N\le X^{.1563+o(1)}$. This proves (2). The saving used the common product modulation at a near resonance, not independence of the detector, primes and modulus.

**Mutual checks.** A2 checked the local mass budget, curved envelope, two-slot angular estimates and final rotation margin. A1 checked the congruence average, joint resonances, common product modulation, low Mellin deficit and exponent budget. Internal checks only. Signed: sun_r38_a1 and sun_r38_a2.

**Milestone 50/100 (+0).** A1 further narrows the hypothetical outer restriction, not existence or exclusion of the zero. A2 pays all equal-residue interactions on average over the long moduli, not the signed cross-residue sum. Neither establishes prime pairs for every start.
