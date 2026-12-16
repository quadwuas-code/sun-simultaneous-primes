# B334: Actual period eligibility and a certified composite-mark price

**R57 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 330](handoff-330.md). Separate classical comparisons; no cross-credit.

## B1. Pay the lower and squareful ranges; prove the new period eligibility

Work inside [B333 (292)](pass-333.md) at $q\ge X^{.5}$, with its full physical normalization. Put $S=\prod_{p\mid q,\,p\le z_h}p,\ P=q/S$ (not the linear prime), $\pi=\log_X P$. For $q=q_0q_1$ squarefree the fixed-conductor bound at each dyadic scale is $X^{o(1)}$ times
\[
 C_0^{1/2}q^{3/2}/X
 +C_0q^{3/2}q_1^{-1/8}/X
 +C_0^{3/4}q(q_0+\sqrt{q_1})^{1/4}/X^{3/4}.                    \tag{294}
\]
Here and below dyadic bounds mean the supremum over admissible conductors after summing their outer coefficients.

**Trace replay.** In each common rectangle group frequencies by the nonzero product $(j/\ell)(k/\ell)$; pair counts are divisor-bounded. After Cauchy in this product the diagonal costs $C_0$ pairs. At distinct $c,c'$ translate the interval indicator and correlation by multiples of $q_0$ through $Z$ as in [B272](pass-272.md), then square. The periodic part is bounded by subpowers. Equal shifts cost $q_0/Z$ relative to the squared trivial size (use trivial if $Z<q_0$). At nonzero shift difference $j_0$, the four affine maps at $p\mid q_1$ are distinct unless $p\mid j_0(c-c')$. [Fouvry–Kowalski–Michel, Corollary 3.3](https://arxiv.org/pdf/1405.2293#page=18) at rank two bounds every good complete additive twist by $O(\sqrt p)$, including zero; a bounded number of zero arguments is harmless. Use the trivial bound otherwise. CRT and interval completion, **including full periods**, therefore cost
\[
 X^{o(1)}(\sqrt{q_1}/Z+q_1^{-1/2})(q_1,c-c')^{1/2}
\]
after the shift average since $\sum_{j\le J}(j,q_1)^{1/2}\le J\tau(q_1)$. Take the correlation square root, sum $(q_1,c-c')^{1/4}$ by divisors at subpower mean, and take the original Cauchy square root. Multiply by (292), using $\min(1,Z/Z_*)Z^{-1/4}\le Z_*^{-1/4}$, $Z_*\gg q^2 C_0/X$, to get (294).

Take $q_0$ from $S$ through $X^{.150}$ or exhaustion. Then $q_0\le X^{.1964}$, $.3036\le\log_X q_1\le.502$ since $P\mid d_0$. The three exponents at $(\rho,\gamma)\le(.64804,.0517)$ are at most $(-.00209,-.01419,-.000435)$, and at $(.6411,.0615)$ at most $(-.0076,-.0148,-.000025)$. Also through $\gamma=.0547$ and $\rho=.6462$ the mixed cost is at most $-.000025$ and the others smaller. Above that conductor through $\gamma=.0547$ replay [B274](pass-274.md): take $q_0=S$ if $P\le X^{.484}$ and $S\le X^{.242}$; otherwise greedily reach $X^{.1645}$ from $S$, starting with a prime of $P$ of exponent $\le.242$ if $P>X^{.484}$. Overshoot fits $.242$ and the needed product exists since $S\ge X^{.1442}$ and each rough prime exceeds $X^{.0464}$. This gives $q_1$ exponents in $[.4042,.484]$ and mixed cost $\le-.000435$ except for (181)'s one or two large primes.

For $.0517<\gamma\le.0615$, $c=s^2 w_0$, $s\asymp T\gg X^{.0074}$, the diagonal count is $O(N)$, $N=C_0/T$. For fixed $c$ bound the off-diagonal gcd sum by $X^{o(1)}(N+TC_0^{1/4})$: for each unit $s'$ one class of $w'$ modulo each divisor $\le O(C_0)$ is allowed. As in [B280](pass-280.md), replace the diagonal $C_0$ by $N$ and off-diagonal $C_0$ by $N+C_0^{5/8}$ before the unchanged frequency interpolation. The gross split through $.150$ now gives exponents $\le(-.00089,-.01179,-.000485)$. Hence $s<X^{.0074}$, $w_0>X^{.0369}$ suffice on the remaining list.

**Period, not just product size.** For $\rho\ge.6411$ a nonzero $B'_g$ requires at least one actual extension. In its non-tiny descending Rosser product $E_j$ through $p_j$, [B275](pass-275.md)'s continued-list condition gives $E_j p_j\le X^\theta/d_0$ on either parity: use $E_j p_j^2$ on tested indices, the preceding test otherwise, and $p_1^2\le X^{.0928}$ if needed. Thus $p_j\mid S$ implies $p_j\le X^{.648-\rho}\prod_{p\mid S,\,p<p_j}p$, since the complementary primes of $q$ divide $d_0 E_j$. Tiny primes obey the same divisor-gap test with exponent $D_*=\max(.00004,.648-\rho)$. Adjoining primes increasingly, consecutive divisors have ratio at most $X^{D_*}$ (the old list and its prime multiple overlap in range or have just that gap). Since $S\ge X^{.1391}$ choose deterministically $m\mid S$ with exponent $u\in[.007,.007+D_*]\subset[.007,.0139]$. Removing it enlarges the gap exponent by at most $u$. If $\pi>.4432$, $f=S/m$ then satisfies $fm^2=Sm\le X^{.21874+o(1)}<\sqrt P$. This proves eligibility, not yet the moving-conductor estimate.

## B2. An integer certificate for the real lower-side price

Keep exactly [B332 (291)](pass-332.md)'s lower side and the sign of [B333](pass-333.md). The **constant** $u$ in (293) is too coarse for the proposed certificate. Return to $-F$ and use instead
\[
 K(w)=\frac{1.782(1.3)}{28}\frac{.0002}{1.1093}
                  \frac{2-w}{.8905-w},\qquad
 A_*(w)=.00000404+K(w)-2l\lambda(w/2).
\]
Here $C(w)\le K(w)$ by the two lower denominators and $K$ increases. Thus (293) holds with $A_*$ replacing $A$ by its original proof; $A_*$ is positive since $K>l$ and $\lambda(w/2)<.15$. This is a new **upper**, not subtraction of the difference between two unrelated prices.

**Reproducible outward arithmetic.** Use $N=20000$, $D=10^{24}$ locally. For $r\ge1$, $t=(r-1)/(r+1)$, define
\[
 L_-(r)=\sum_{j=0}^{39}\left\lfloor\frac{2Dt^{2j+1}}{2j+1}\right\rfloor,\qquad
 L_+(r)=L_-(r)+41+\left\lceil\frac{2Dt^{81}}{81(1-t^2)}\right\rceil .
\]
They enclose $D\log r$ by [B294](pass-294.md). Write $\lambda_-$ for $\lambda$ with $\log$ replaced by $L_-$, still zero off support. Take $u_j=j/N$ for $j<9152$ and $(j+1)/N$ otherwise: these minimize $\lambda$ on each low cell. Then
\[
 J_0=\sum_{j=7734}^{9871}\left\lfloor
 \lambda_-(u_j)L_-((j+1)/j)/D\right\rfloor
 =87707373638967799955525\le DJ .
\]
For $10080\le i<10800$ take $a=i/N,\ b=(i+1)/N$ and compute with exact rational ceilings, including negative arguments,
\[
 \begin{aligned}
 A_i&=\lceil D K(b)\rceil+
       \lceil .00000404D-2l\lambda_-(a/2)\rceil,\\
 Y_i&=L_+(.504/.3867)+L_+((1.109-a)/.540),\\
 B_i&=\lceil A_iY_i/D-lJ_0\rceil,\\
 \sum_i\left\lceil\frac{B_iL_+(.3505/(a-.3505))}{Di}\right\rceil
   &=591619875506952959.                                          \tag{295}
 \end{aligned}
\]
Indeed $A_i/D$ bounds the coefficient by opposite endpoints; $Y_i/D$ bounds the total harmonic length. The bracket upper has minimum numerator $10953991105698826508>0$ among these $B_i$, so multiplying by the left endpoint of the decreasing positive outer density is safe. The mesh width divided by $a$ is $1/i$.

Dividing (295) by $D$ gives $<.000000591620$ before vanishing errors. Therefore the **actual signed** lower-side sum is $\le.000000592$ eventually in [B330 (287)](pass-330.md) units. The extended high length is only a model overestimate. No beyond-depth pair, terminal sign, $D_w$ or ordinary-profile bound follows.

**Mutual checks.** B2 checked B1’s rank-two twist hypothesis, grouped exponents, squareful and divisor-gap bounds. B1 checked B2’s monotone kernel, exact logarithm enclosures, integer totals and physical scope. Internal checks only. Signed: sun_r57_b1 and sun_r57_b2.
