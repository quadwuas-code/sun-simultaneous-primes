# C284: The full one-small-prime debit and simultaneous local deletions

**R52 Persistent. 55/100 (+0) for genuine same-offset primes at every start.** [Council 280](handoff-280.md), [C283](pass-283.md). Both estimates use external #384. A genuine long subblock is bounded without assuming its large cofactor prime. In the separate three-slot box, all nine near matches and six adaptive residue tests can be excluded together. Neither the remaining signed long sum nor the dense centered covariance is paid. No unresolved A011-deficient start has been certified.

## C1. The entire one-small-prime debit, without a primality assumption on its large cofactor

Use [C283](pass-283.md)'s notation. On the real list put $b(Q)=\prod_{r\mid Q,\ r\le D}^{r\ {\rm prime}}r$. For $1<b(Q)\le D$ the short divisors are **all** divisors of $b(Q)$. Thus $H$ there is $-\Lambda(b(Q))$, zero for two or more distinct small factors. Let $D_1$ be the sum of $\log q$ on $b(Q)=q$ prime, allowing **every** cofactor. Under #384,
\[
                  D_{\rm dom}\le D_1\le .579\,B_n^{\rm sh}.             \tag{409}
\]
This **includes** (407); the two prices must not be added.

**Truncated small-prime product.** Use exactly the C283 dual proof for $q$, but support $d$ only on primes $\le D$ other than $q$. Its divisor set remains downward closed, so the same error and upper formula hold with this smaller $J_q$. For $G_D=\prod_{p\le D}(1-a_p)$,
\[
 J_q(R_q)=(1-a_q)G_D^{-1}\Pr\left(\sum_{p\le D,\ p\ne q} B_p\log_D p\le\log_D R_q\right),
\]
where independent zero-one $B_p$ have means $a_p$. The probability represents exact dual weights only, **not** random primes.

For any fixed $\beta>0$ in place of $.004$, with $Y=X^\beta$, the corresponding full sum of $B_p\log_Y p$ has limiting continuous density $e^{-\gamma}F(v)$ on $v\ge0$ using [C282](pass-282.md)'s $F$. This is uniform in the row and for $\beta$ on positive compact intervals, including deletion of one $q>z$. Indeed for fixed $s>0$ its Laplace transform tends to
\[
 \exp\!\left(\int_0^1(e^{-st}-1)\,\frac{dt}{t}\right)
 =e^{-\gamma}s^{-1}\exp\!\left(-\int_s^\infty e^{-t}\frac{dt}{t}\right).
\]
Expand the log product: the squared errors cost $O_s(\sum_p a_p^2(\log p)^2/(\log Y)^2)=o(1)$. Primes below $Y^\eta$ cost $O_s(\eta)+o(1)$ by Mertens; above it use C282's moving root proof. The identity follows by differentiation and the limit at zero. To see distribution convergence directly, integer $s$ gives all moments of the exponential of the negative sum on $[0,1]$, hence all continuous tests by polynomial approximation; sandwich interval tests by continuity. Monotonicity gives uniformity on compact cutoff intervals.

Here $\log_D R_q\ge2.625=:v_0$. The alternating convolution for $F$ through $v_0<3$ gives
\[
 \int_0^{v_0} F(t)\,dt
 \ge 2v_0-1-v_0\log v_0+\frac{(v_0-2)^3}{3v_0^2}>1.7284 .
\]
Indeed for the positive double term use $1/(xy)\ge4/v_0^2$ on $x,y>1$, $x+y\le v_0$, integrating $v_0-x-y$. Since $G_D/G_z\sim\delta/.004$ and $\sum_{z<q\le D}a_q\log q/L=.004-\delta+o(1)$ by C282, (409) follows from $(1+10^{-1000})(1-\delta/.004)/1.7284<.579$.

Thus in the exact sufficient test, after **only** this long removal, $H_n+D_1$ must reach $-U_n^*+D_1+2\epsilon LC_n$; $-.420\,B_n^{\rm sh}$ would suffice. The two remaining populations are $b=1$ (large composite loss, prime long charge zero) and $b>D$ (signed partial divisor sums). Neither is erased, and the original first-dyad (403) remains intact.

## C2. Simultaneous six-slot residue deletions even after all nine separations

On [C283](pass-283.md)'s raw all-shift blocks choose, separately for each $p\ne q$ and each of the six prime slots, a set of at most $X^\beta$ unit classes, $\beta=.00475$, modulo either $p$ or $q$. The sets may depend on a specified start but not on the slot values or characters. Let $B_i$ indicate membership for slot $i$. For the nine left-right pairs take
\[
 U_{ij}=\Psi\!\left(\frac{\log(x_i/x'_j)-c_{ij}}{R}\right),
 \quad R=X^{.1764}/N,\qquad
 A=\prod_{i,j=1}^3(1-U_{ij}).
\]
The bounded real centers $c_{ij}$ are common across moduli and $\Psi$ is smooth between zero and one, one on $[-1,1]$ and supported in $[-2,2]$. Then
\[
 \sum_{p\ne q}\left\|G_{pq}\!\left[1-A\prod_{i=1}^6(1-B_i)\right]\right\|_{\rm HS}^2
                        \ll X^{.03475+o(1)}.                             \tag{410}
\]
Here brackets indicate insertion on the actual six slots. In particular centers zero remove all shared prime slots, and forbidden classes may include the actual roots at either modulus. This does **not** remove a root condition on the three-slot product.

**Separate the smooth factors first.** On a fixed log period containing all observed values and bump supports, Fourier coefficients of each bump are $O_a(R(1+R|m|)^{-a})$. Truncate at $X^{.20}$ with arbitrarily small power error by taking $a$ large. The total absolute cost is bounded and all added shifts are $O(X^{.20})$. Split $1-A$ by telescoping, keeping one $U_{ij}$ unexpanded and separating earlier factors by this Fourier series. Each selected pair has common support $O(NX^{.1764})$, so (408) and the joint Frobenius triangle pay this part at exponent below $.034744$ in squared norm.

**Then the residue intersections.** Expand $A$ as above and use inclusion-exclusion on the $B_i$. In the [C281](pass-281.md) character formula normalize each prime sum by $N^{1/2}$. Unmarked slots cost $X^{o(1)}$. Each marked sum costs at most $X^{\beta/2+o(1)}$ by expanding its class set in multiplicative characters: normalized Parseval and Cauchy bound their absolute coefficient sum by the square root of the set size. Even if a twist becomes principal, its actual shifted height has size $\gg X^{.4698}$, so [C272](pass-272.md)'s prime estimate still applies.

Each marked slot separately has squared $L^2(E)$ norm $\ll X^{\beta-.030+o(1)}$. Indeed distinct primes have log gap $\gg 1/N$ and hence negligible kernel by [C267](pass-267.md); at most $O(X^\beta N/S)$ integers survive on its dyad. With one mark use Cauchy against the other five bounded slots. With $r\ge2$ marks use Cauchy on two marked slots, bounding all others pointwise. The character weights sum to $O(1)$ per block in squared Parseval. Summing the $O(S^2)$ blocks, the resulting squared exponents are respectively
\[
 .060+\beta-.030=.03475,\qquad
 .060+2(\beta-.030)+(r-2)\beta=r\beta\le .0285 .
\]
This proves (410) including all intersections. No hard endpoint in the original product windows has changed: the new smooth partition adds exactly to one. By [C282](pass-282.md), the original common target is left on the raw complementary blocks with $A\prod(1-B_i)$ at the same $.03477$ threshold. A bound after choosing sets for one start must still concern that same start; the original paired means and physical cuts are restored only as already proved.

**Mutual checks.** C2 checked the truncated dual, deletion of the marked prime, Laplace identity, integral lower bound and sign budget. C1 checked the nine-pair support, common frequencies, local multiplicative costs and simultaneous squared exponents. Internal checks only. Signed: sun_r52_c1 and sun_r52_c2.
