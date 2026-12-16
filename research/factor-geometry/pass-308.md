# C308: Price small adverse triples and test independent transverse phase shifts

**R54 Persistent. 55/100 (+0) for genuine same-offset primes at every start.** [Council 300](handoff-300.md), [C307](pass-307.md). These are internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved A011-deficient starts if present, including $2X$ only by that short test. Neither a previously unresolved start nor the strict high-by-long or native C134 target is settled.

## C1. A numerical price on the actual first adverse class, including mixed composites

Use [C307](pass-307.md)'s $D=\sqrt P$ and $T$ on the integer marks, with the exact false-case split from (450). Let $A_3(u)$ sum $-j(Q)\log Q\,T$ just on $h=3,T<0$ with least prime divisor of $Py$ at most $X^u$. Under #384, uniformly eventually,
\[
                A_3(.0004)<.0641 B,\qquad A_3(.001)<.1388 B .          \tag{454}
\]
These are nested options, **not additive**. They include actual composite $P$, not only the true-prime side. With the first choice keep every other signed false contribution as $\mathcal V_{\rm rem}=\mathcal V+A_3(.0004)$. The unproved $-\mathcal V_{\rm rem}\le.1868B$ would suffice in (450).

**Two joint cuts.** Omit $q^2\mid Q$ at $o(B)$ cost by its at most two simple lifts per $q$. Write $\kappa=1.05002$, $A=\log(.011/.01003)$, $\beta=.031$, $r=(.52497-.011-u)/2$. If the three primes have log-base-$X$ sizes $x<t<v$, then $x\le u$, $x+t+v>\log_X D\ge.5$ and $-T\le2x$ by (450). For $t>\beta$ mark just the first prime in addition to $q$, and sieve the remaining joint divisibility events through $X^\beta$ at radius $X^r$. For $t\le\beta$ mark both first primes; now $v>.5-u-\beta>r$, so one can sieve through the **full** radius $X^{r-t/2}$. Every selected site survives its respective properly omitted tests. This permits bounding a nonnegative cost without a prime-label substitution in (450).

For a marked prime $\ell\ne q$ write $b_\ell=v_\ell/(1-v_\ell)$ with $v_\ell=(1+\nu_\ell)/\ell$ as in C306. The exact integer density before sieving is $a_q(1-1/q)\prod v_\ell$. In [C087](pass-087.md)'s joint square the omitted factors convert each $v_\ell$ to $b_\ell$: the linear and quadratic omissions multiply the dual denominator by $(1-1/\ell)(1-a_\ell)=1-v_\ell$. The $q$ omission cancels its linear factor with $1+o(1)$ remaining. Deleting at most three primes changes the dual quadratic log-label expectation by $O(1/L)$ even at very small primes. Thus [C303](pass-303.md)'s triangle gives the first price below, and [C304](pass-304.md)'s full-radius law the second. Before rounding, in $B$ units and apart from $1+10^{-1000}+o(1)$, the bounds per mark are
\[
 \kappa a_q(2x)\prod b_\ell
 \begin{cases}
 1/(e^\gamma\beta(r-\beta)),&t>\beta,\\
 2/(r-t/2)^2,&t\le\beta .
 \end{cases}
\]
In the first case no second prime is marked or summed. The total rounding has exponent at most $.011+u+2r=.52497$ plus $o(1)$; in the second case the second marked prime contributes only a reciprocal sum after the radius change.

**Arithmetic check.** In fixed positive exponent bins $b_\ell$ has limiting mass $2\,dx/x$ by C282, uniformly. At zero, $b_\ell\ll1/\ell$ and the extra $x$ makes the first-prime tail below $\epsilon$ at most $O(\epsilon(1+|\log\epsilon|))+o(1)$ even with the second sum, by splitting into geometric bins in $x$ and using Mertens. Thus up to the same tolerance the combined upper is
\[
 4\kappa A u\left[
 \frac1{e^\gamma\beta(r-\beta)}
 +\frac4{r^2}\left(\log\frac\beta u+1+
         \log\frac r{r-\beta/2}+\frac{\beta}{2r-\beta}\right)\right].
\]
Indeed integrate $dt/(t(r-t/2)^2)$ from $x$ to $\beta$, dropping only nonnegative lower-end corrections, then integrate $0<x\le u$. Use $A<.09232$, $e^\gamma>1.781$; the two logarithms are below $(4.3503,.0623)$ and $(3.434,.0624)$ respectively (the first 24 positive exponential-series terms verify the four comparisons). The prices are below $.0640$ and $.1387$ before tolerance. This leaves larger least primes and $h\ge4$ on the actual same-row test, as well as the separate $.72B$ complement. Keep (442)'s $\Delta_{n,+}$ and flat (403) add-back once each.

## C2. Independent transverse displacements on genuine prime products

Keep [C307 (453)](pass-307.md)'s $W_\alpha$, $w_p$, $H,\eta$ and $B=X^{-.5321}$. For independent $x,y\in[1,2]$, put
\[
 L=\log X,\qquad r=Bx,\qquad s=Bx+X^{-1}\sqrt L\,y,\qquad
 \mathcal P_\alpha(s,r)=\int\eta(v)|W_\alpha(s+v/H,r)|^2\,dv .
\]
Unlike the common rotation, this changes the left prime product's phase by an additional **unbounded** number of turns. Delete $\alpha$ if the set in this square with
$|W_\alpha(s,r)|^2\le X^{.00001}\mathcal P_\alpha(s,r)$
has area at least $1/\log L$. Then
\[
 \sum_{\alpha\ {\rm deleted}} w_p |W_\alpha(0,0)|^2
                         \ll X^{.03476+o(1)}.                          \tag{455}
\]
Thus an unpaid central group must retain its spike for nearly the entire two-parameter test. This is not inferred from persistence on a line.

**Transport and interpolation.** The shifted neighborhood price in C307 is still $.03475$ uniformly: only a phase in the sampled $U$ coefficients changes. Taylor-expand in $x$ through order three at zero with $y$ fixed. The four-derivative proof of (451) still inserts $(P'-P)^4$; the additional left modulation satisfies $X|s-r|\le 2\sqrt L$, within the same convolution cutoff. The extension to the high principal and both character transforms in C307 therefore give uniform weighted squared error $X^{.03442+o(1)}$.

Next Taylor-expand the four coefficients in $y$ through $N=\lceil16L/\log L\rceil$. This uses the actual exponential $e(-\sqrt L\,yU/X)$ on the left. Its remainder is at most $(C\sqrt L/N)^N=X^{-8+o(1)}$. Before that saving, absolute counting costs at most $X^{1+o(1)}(1+BX)^3$ per coefficient, even including the three $x$ derivatives. The resulting polynomial of bidegree $(3,N)$ thus retains the same squared error price.

For a polynomial $Q$ of degree $m\ge1$ on $[1,2]$ and a set $A$ of length $\lambda>0$, one has
$|Q(0)|^d\le (C/\lambda)^{dm+1}\int_A|Q|^d$ for $d=1,2$.
Select $m+1$ points at spacing $\lambda/(8m)$ where the integrand is at most twice its mean, as in C307. In increasing order, the $j$th Lagrange denominator is at least $(\lambda/(8m))^m j!(m-j)!$, $0\le j\le m$. Summing gives the asserted exponential, not a loss of $m^m$. For area $\ge1/\log L$, a set of $x$ of length at least $1/(2\log L)$ has fibers at least that long. Interpolate first in $y$, then $x$: the total loss is $(C\log L)^{O(N)}=X^{o(1)}$. Apply this to the polynomial with $d=2$, use the deletion inequality and both error prices, and sum. This proves (455).

**Separate true roots.** With [C285 (412)](pass-285.md)'s unmodified list and $J>X^{.02495}$, let $A^u(t)=X^{-1/2}\sum_{P\equiv b\bmod p}a(P)P^{it}e(uP)$ on each actual root, $C(s,r)=\int E\overline{A^s}A^r$. Test
\[
 |C(s,r)|\le X^{.000005}\int\eta(v)
           |C(s+v/H'_n,r+v/H'_n)|\,dv .
\]
The right integral summed with $J$ costs $.04989$ before the multiplier by Cauchy and the two separately smoothed root energies; their short counts are unchanged by the central twists. On the same area criterion, apply $d=1$ interpolation to $C$ itself. The Taylor error summed with $J$ is at most $.04721$ as in C307, so all deleted roots cost $\ll X^{.049895+o(1)}$ in original energy including $J$. The surviving common $.03477$ and named $.04990$ prices remain open. No assertion of independent prime labels, or of uniform perturbation out to $1/H$, is made.

**Mutual checks.** C2 checked the two different sieving radii, omitted local factors, first-prime integrals and nested numerical prices. C1 checked the transverse Taylor remainder, tensor interpolation, genuine translation phases and separate root charge. These are separate tests, not additive credits. Signed: sun_r54_c1 and sun_r54_c2.
