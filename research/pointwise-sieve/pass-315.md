# B315: Rational neighborhoods at the actual slopes and a smooth terminal contrast

**R55 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 310](handoff-310.md). Separate classical tests; no cross-credit.

## B1. A genuine additive phase can avoid a whole collection of rational neighborhoods

On [B312 (250)](pass-312.md) write the local additive factors together as $e_P(\theta)$, so $\theta\equiv (a+b)(P/p)^2 W^2 h/(zz')\bmod p$ for $p\mid P$. For each $h,j$, one may delete the entire union
\[
 |\nu\theta|_P\le X^{.3372}
 \quad\text{for any of at most }X^{.0300}\text{ prescribed units }\nu
 \qquad\text{at cost }\ll X^{-.0014+o(1)}.                       \tag{256}
\]
Use the same $\nu$ list over $c',f,t$ at this $h,j$. In particular all $1\le\nu\le X^{.0300}$ work, so proximity of the actual additive phase to a small-denominator rational has been priced, not merely $\xi$ at fixed $c'$. One may instead use a single centered interval of radius $X^{.3672}$. These are alternative cuts on the untrimmed sum.

**True moving multiplier.** At fixed $v,v',c$, put $U=(v')^2$, $V=v^2c$. By [B276 (185)](pass-276.md) after stripping $f^{-2}$ in (238), the common CRT numerator is fixed. Thus with $r=x^2-(Whf)^2=4zz'$ as in [B314](pass-314.md),
$\theta=\kappa(U+V/c')/r\bmod P$
with a unit $\kappa$ independent of $c',f,t$; all factors including $4h$ are retained. Use $1\le c'\le O(C_0)$ in an **absolute upper**. For all characters modulo $P$,
\[
 \frac1{\varphi(P)}\sum_\chi\left|\sum_{c'}\chi(U+V/c')\right|^4
                    \ll X^{o(1)} C_0^2.
\]
Indeed congruence of two products is rational equality: both cross-products are at most $X^{2(.0763+.0615)+o(1)}<P$. For a product $A/B>U^2$ in lowest terms, its representations satisfy
$((A-BU^2)c'_1-BUV)((A-BU^2)c'_2-BUV)=ABV^2$,
so their number is subpower by divisors. This does not assume any equidistribution of eligible second labels.

**Count and restore.** Bound the masked triples by the full nonnegative quadratic box in (254), using only units $r$. For one multiplier and radius $D$, the count with $|\nu\theta|_P\le D$ is
\[
     \ll X^{o(1)}(NFC_0D/P+\sqrt{NFC_0D}).
\]
The first term is the principal character. For the others use multiplicative orthogonality, then Hölder with powers $2,4,4$: (254) bounds the second moment of $\sum_r M(r)\chi(r)$ by $X^{o(1)}NF$ since the constant vanishes on each nonprincipal character. Use the fourth moment above and [B297](pass-297.md)'s nonprincipal prefix fourth moment for the centered interval. Signs, inversion and multiplication by the unit $\nu\kappa$ do not alter the norms. No character sum bound is applied to the true weighted prime flags.

Divide by $FC_0\sqrt P$ and apply B313's unchanged coefficient summation. After the union at $D=X^{.3372}$ the exponents are at most $.0300+.3372+.2998-1.5(.4456)=-.0014$ and $.0300+(.3372+.2998-.1948-.0613-.4456)/2=-.00235$. The single larger interval only improves the latter. The surviving phase is still coupled to both Kloosterman arguments; being away from these rationals is not cancellation on the remaining list.

## B2. Restore the entire other terminal orientation as one smooth signed contrast

Use [B314](pass-314.md)'s $z$, $M$, $g$, $c_e$, $t=ab$ and the **same** physical terminal condition in [B313 (253)](pass-313.md). Now restrict to the [B306](pass-306.md) small kernels only. Put $\delta_X=\log_X z$, $\nu(u)=1_{\delta_X<u\le1.2}/u$ and
\[
 \rho=\sum_{j=1}^{6000}\nu^{*j}/j!,\qquad
 F_A(h)=\int_0^{\delta_X}\rho(A-v)(v-h)_+\,dv .
\]
The full $b>1$ contribution to (253), including every clipping and both mark signs, equals
\[
 L\sum_e c_e\,\mathcal L_I^0\!\left[1_{e\mid Q}
 \sum_{\substack{a\mid Q/e,\ a\ {\rm squarefree}\\(a,eM)=1}}
 \mu(a)\sum_{u\mid g}\mu(u)F_{\log_X(q_e/a)}(\log_X u)\right]+o(1).
                                                                    \tag{257}
\]
Here $a=1$ is allowed. The $b=1$ part remains separate. Only $b$ is averaged: its weight $f_b$ is arithmetic, not a hypothesis about whether the actual cofactor is prime.

Indeed $b>1$ is squarefree, coprime to $aeM$, with range $0<\log_X(q_e/a)-\log_X b\le\delta_X$. Each prime of $b$ exceeds $z$, and $q_e<X^{1.2}$, in fact $q_e\le X^{1.110}$ eventually; hence fewer than 6000 factors suffice. On $z<p\le X^{1.2}$ the measure $f_p$ in $\log_X p$ equals $\nu$ up to arbitrary inverse powers of $L$ in interval discrepancy by B306's prime estimate and its untwisted counterpart. Removing the prime factors of $ae$ and repeated entries costs $O(1/z)$ in these bounded harmonic sums. Sum over ordered tuples and divide by $j!$; replacing factors in turn against the remaining translated interval and piecewise linear weight costs arbitrary log savings by partial summation. The total variation in this step is bounded **after** extracting $L$ per divisor $u$. The number of possible $a$ and physical labels $e\mid Q$ is bounded by fixed constants since their primes exceed $z$, while $2^{\omega(g)}$ has polylogarithmic average by B306. This proves the claimed aggregate error with original normalization.

**A useful distinction.** On $h\ge0$ extend $F_A$ to the left by its defining formula times a fixed smooth cutoff equal to one near zero and vanishing below $-1$. Its second derivative on $h>0$ is $1_{h<\delta_X}\rho(A-h)$ almost everywhere. This has uniformly bounded variation by the fixed finite convolution; the function and first derivative match at zero and at $\delta_X$. Hence $|\widehat F_A(\tau)|\ll(1+|\tau|)^{-3}$ uniformly. The inner divisor sum is exactly the integral of this transform times $\prod_{p\mid g}(1-e^{2\pi i\tau\log_X p})$. This borrows [C309](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/4995ec8e740a87326baa0ba66f33606d98c4cf11/research/factor-geometry/pass-309.md)'s factorization idea only, not #384, its rapid decay or its physical estimates. The weighted Fourier-product bound and the full complementary signed comparison are not inferred.

**Mutual checks.** B2 checked the moving multiplier, rational fourth moment and union price. B1 checked the terminal convolution, physical support, coefficient discrepancy and Fourier regularity. Internal checks only. Signed: sun_r55_b1 and sun_r55_b2.
