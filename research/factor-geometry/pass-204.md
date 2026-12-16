# C204: Joint arithmetic cells and tighter integrated root energy

**R39 Persistent. 55/100 (+0) on every-start prime pairs.** Classically C1 controls compatible information on the offset and both factors at once. C2 fixes both displacements in the complete residue sum and bounds the resulting inverse curve. These are not individual-start prime-pair results.

## C1. Keep the offset and both prime factors in the same arithmetic cell

For the same prescribed moduli $d=d_T$ as [C203](pass-203.md), use
$$
 \mathcal X_{n,d}=\{x\bmod d:((n+x)(n+x^2),d)=1\},\qquad
 U_{n,d}=|\mathcal X_{n,d}|.
$$
All relevant primes eventually exceed $d$. On a semiprime offset, specifying $k\equiv x\bmod d$ and $p\equiv a\bmod d$ with $x\in\mathcal X_{n,d}$ and $a$ a unit specifies also $P\equiv n+x$ and $q\equiv h=(n+x^2)/a\bmod d$. These last two residues are **not** independent random draws.

For every such $(x,a)$, dyad and band, allow separate intervals on $q$ after seeing the row. Let $\mathcal D_{n,g,T,x,a}$ be all primes of the forced class $h$ in that union of $K_{n,g,T,x,a}$ intervals within the dyad, debited only for that pair $(x,a)$. Keep the earlier counts and budgets with adjusted constants, assuming
$$
 \boxed{\displaystyle
 \sum_T\frac1R\sum_g\frac1{U_{n,d}\varphi(d)}
   \sum_{x\in\mathcal X_{n,d}}\sum_{a\bmod d}^*
 \left(\varphi(d)\sum_{q\in\mathcal D_{n,g,T,x,a}}\frac1q+
        \frac{M K_{n,g,T,x,a}}{RTL}\right)\le\varepsilon.} \tag{271}
$$
For fixed $x$ the map $a\mapsto h$ permutes the units, so using only $h$ recovers (265) on all dyads.

### A simultaneous upper up to a small aggregate error

For a single cell $I$ of length $M/R$, band and pair, the desired upper on comparison-good rows, before charging any exclusions, is
$$
      \ll \frac{S(n) A}{R^2 L^3 U_{n,d}\varphi(d)}
$$
up to nonnegative errors whose sum over **all** cells, pairs, bands, dyads and even $d\le M^{.000001}$ is $o(S(n)M/L^2)$ on all but $o(|E|)$ such rows. Only this upper is simultaneous in the modulus; the designated progression cells poor in actual primes still depend on the prior choice of $d_T$.

For any cutoff $z$ used below, write $g_\ell=\Pr_{k\bmod\ell}(\ell\nmid(n+k)(n+k^2))$ and $G_z=\prod_{\ell<z}g_\ell$. Then $U_{n,d}=d\prod_{\ell\mid d}g_\ell>0$. At fixed $k\equiv x\bmod d$, the local offset events at primes of $d$ disappear. Including the probability $1/d$ of this class, its exact offset survival is
$$
   \frac{G_z}{d\prod_{\ell\mid d,\ \ell<z}g_\ell}\le\frac{G_z}{U_{n,d}}.
$$
The same estimate up to a constant holds for the block upper by [C197](pass-197.md)'s factorial tails, since deleting local events only improves the block bounds.

For $T\ge M^{1.020}$ use [C201](pass-201.md), restricting the actual primes to $p\equiv a$ and $k$ to $x$. The center now uses the preceding bound with $z=M^{.000001}$, $G_z\ll S(n)/L^2$ on comparison-good rows, and $\ll A/(RL\varphi(d))$ primes per band in the specified progression. The rounding error there is still negligible even after the extra factor $U_{n,d}$ in the denominator. The discrepancy uses a fixed $k$ subset, with no further row splitting needed. Even charging C201's extra $d$ for each of the $\le d^2$ pairs and summing all moduli, [C196](pass-196.md)'s pooled absolute bound is multiplied by at most
$$
             R^2\sum_{d\le M^{.000001}}d^3\ll M^{.000008}.
$$
This leaves a fixed power saving, giving the asserted rowwise aggregate by the same Markov argument.

For $T<M^{1.020}$ repeat [C202](pass-202.md)'s completion with the specified $p\equiv a$ and $k\equiv x$, using no more congruence classes than there. In its reassembled nonnegative mean, at fixed $k$ first take the cost $H(d,n)/\varphi(d)$ of fixing the column value $p\equiv a$ among the units, then drop the column unit condition by positivity. Now average with the specified $k$ class. The column survival remains $D_B$, independent of the offset variables, so the joint block upper costs $\ll D_B G(n) H(d,n)/(U_{n,d}\varphi(d))$ by the same conditional calculation. The contributing classes have the signs of $a$ at odd primes of $(d,n)$; apply [C203 (269)](pass-203.md) before summing. This gives the required upper with no row error: $A M^{-.000055}$ fits even after the extra modulus factor.

Finally use C201's **one** common set of marked primes at the prescribed $d_T$, not a union over all possible moduli. For each $(x,a)$ count at most $2K_{n,g,T,x,a}$ endpoint cells; each other unmarked cell used contributes at least $\kappa M/(RTL\varphi(d))$ prime mass in class $h$. Summing the joint upper pays (271) with room by choosing $\varepsilon$ small after $\kappa$. These arithmetic cells can detect compatible patterns in all four residues, not primality.

## C2. Fix both displacements instead of the first site

For [C203](pass-203.md)'s same complete-root envelope and actual threshold, improve the integrated bound and the **global** count to
$$
 \boxed{\displaystyle
   \int\mathcal U(\lambda)\,d\lambda\ll X^{-.135533+o(1)},\qquad
   \#\{n\in(X,2X]:\mathcal A(n)>X^{.00001}\}\ll X^{.228867+o(1)} .} \tag{272}
$$
The local bound from C203 still applies. This recovers [C198](pass-198.md)'s curved spacing gain **with** the complete root transform. We still have exceptions for this smooth operator test.

### An inverse curve with two fixed displacements

Use one label and fix $f,f'$. Put $J_1=J/D$, $D_2=\lfloor(J/\eta)^{1/3}\rfloor$. As in C203 count pairs of sites $(j,j'),(k,k')$ in the positive strip with $u=k-j\in f\mathbb Z$, $v=k'-j'\in f'\mathbb Z$, and frequency distance at most $Z$, $1\le Z\ll\Lambda$. Write
$$
    \epsilon=Z/\Lambda,\quad x=j/J,\quad y=j'/J,\quad H=u/J,
    \quad A=(f'/f)^3 c'/c .
$$
By interchanging sites take $H\ge0$. Then $|y-Ax|\asymp\eta$. The three-halves power in C197 is bi-Lipschitz on the compact positive strip, so
$$
 \left|(y+v/J)^{1/3}-y^{1/3}
           -A^{1/3}((x+H)^{1/3}-x^{1/3})\right|\ll\eta\epsilon .
$$
For $H\le C_0\epsilon$ with fixed large $C_0$, each first site has $O(1+J_1\epsilon)$ first displacements and then $O(1+J_1\eta\epsilon)$ second displacements by monotonicity. Multiplying by $ff'$ and dividing by $N_*^2$ as in C203 gives total relative cost $O(\epsilon+1/(J_1^2\eta))$, since $J_1\eta\gg1$.

Otherwise take $H\asymp s$, $s\ll1$. Then $\beta=v/u\asymp1$ is positive and **$|\beta-A|\asymp\eta$**. Indeed, at $\beta=A$ the discrepancy inside the absolute value has size $\asymp H|y-Ax|$ by differentiation in $y$, while changing $\beta$ has derivative of size $\asymp H$. The error is smaller by choice of $C_0$. At fixed $u,v,c,c'$ we therefore need
$$
       |j'-J G(j/J)|\ll J\eta\epsilon/s,
$$
where $G(x)$ solves the preceding relation with $y=G(x)$ and **zero** discrepancy. It exists on an enclosing compact positive interval by monotonicity and $|\beta-A|\ll\eta$; it is $Ax+O(\eta)$ there.

We claim $G'=\beta+O(\eta)$ and $|G''|\asymp\eta s^2$. Write
$$
  t=x/H,\qquad w=G(x)/(\beta H),\qquad
  \phi(t)=(t+1)^{1/3}-t^{1/3},\qquad
  P(t)=-\phi(t)/\phi'(t).
$$
Then $\phi(w)=(A/\beta)^{1/3}\phi(t)$, so $w\asymp t\gg1$ and $|w-t|\asymp\eta t$ since $P(t)\asymp t$. Explicitly
$$
 P(t)=3t\,g(1+1/t),\qquad g(z)=z^{2/3}/(1+z^{1/3}).
$$
Here $P'$ is bounded and $P''(t)=3t^{-3}g''(1+1/t)\asymp -t^{-3}$ in signed size: with $a=z^{1/3}$ we have $g''(z)=-2(1+3a+a^2)/(9a^4(1+a)^3)$. Implicit differentiation gives
$$
 G'=\beta P(w)/P(t),\qquad
 G''=\frac{\beta P(w)}{H P(t)^2}\big(P'(w)-P'(t)\big),
$$
proving the claim.

### Average the few resonant displacement ratios

There are $O(sJ_1)$ choices of $u$ on this scale. For each, $\beta$ runs on a grid of mesh $\asymp1/(sJ_1)$ in a compact interval. For each such $\beta$ at fixed $c$, only $O(\eta)$ of the $c'$ grid is eligible, since $C\eta\gg1$. We bound the number of first sites averaged over $c'$ and summed over $u,v$.

Apply C198's Fejér majorant in $j$ with degree $D_2$, or use length if the width is bounded below. Suppress a factor $O((sJ_1)^2\eta)$ accounting for both displacement grids and the cofactor restriction. The mean term costs
$$
             \ll J(J\eta\epsilon/s+1/D_2).
$$
For $1\le l\le D_2$, if $\|l\beta\|>C_1l\eta$ for sufficiently large $C_1$, the monotone first derivative estimate costs $O(1/\|l\beta\|)$. On average over the displacement ratio grid this is $\ll X^{o(1)}(1+1/(sJ_1\eta))$ by dyadic summation: the proportion with $\|l\beta\|\le b$ is $O(b+l/(sJ_1))$. The proportion requiring the second derivative is $O(l(\eta+1/(sJ_1)))$. There the second derivative estimate for $lJG(j/J)$ costs
$$
             \ll s\sqrt{lJ\eta}+s^{-1}\sqrt{J/(l\eta)} .
$$
Thus after multiplying by $s^2$ from the suppressed factor and summing with coefficients $O(1/l)$, all nonconstant modes cost
$$
 \ll X^{o(1)}\left[1+(\eta+1/J_1)
        \left(\sqrt{J\eta}\,D_2^{3/2}+\sqrt{JD_2/\eta}\right)\right]
 \ll X^{o(1)}J/D_2 .
$$
Here $J\eta^2=o(1)$ as in C198, and $J_1\eta\gg1$. Restoring $J_1^2\eta$ and summing the $s$ dyads, then multiplying by $ff'/N_*^2$, gives relative cost
$$
              \ll X^{o(1)}(\epsilon+1/(J\eta D_2)).
$$
This covers small $H$ too since $J_1^2\gg JD_2$ at the [C196](pass-196.md) vertices. Apply the same kernel summation and center integration as C203: $\log_X(J\eta D_2)-2R\ge .135533+o(1)$, $\log_X\Lambda\le.36442+o(1)$. This proves (272), without assuming cancellation between determinant labels.

**Mutual checks.** C2 checked C1's simultaneous admissible residues, conditional sieve, sign charge, pooled discrepancies and common marked cells. C1 checked C2's inverse curve and curvature formulas, small displacements, ratio and cofactor grids, Fejér scaling and endpoint exponents. Internal only. Signed: sun_r39_c1 and sun_r39_c2.
