# C289: A forced second large factor on failure and a centered same-prime test

**R52 Persistent. 55/100 (+0) for genuine same-offset primes at every start.** [Council 280](handoff-280.md), [C288](pass-288.md). Both sections use external #384. C1 bounds the entire remaining one-large-factor sector; C2 removes group averages at the original bad-root threshold. The actual prime-pair and six-slot bounds are still open. No unresolved A011-deficient start is certified.

## C1. Pay the full remaining sector with only one large factor

Under #384 take [C288](pass-288.md)'s exact $\theta$ and $a=.0075$. Fix either $b=.0100$ or $.0102$. On composites let $\theta_b$ equal $\theta$ only if the **second-largest** prime factor exceeds $X^b$, zero otherwise. On primes leave $\theta_b=1$. Write $S_b,T_b$ as in (416) with this weight. Then on every row, eventually,
\[
 \begin{array}{c|cc}
 b&\sum\theta_b/U(a)& S_b/B_n^{\rm sh}\\ \hline
 .0100&>.0138&>1.08\\
 .0102&>.0028&>.219
 \end{array}
 \qquad H_n=-U_n+S_b-T_b .                                               \tag{418}
\]
These are **alternative** cuts, not additive supplies. This concerns the actual $b(Q)=1$ part of C285 because the present roughness exceeds the original $D=X^{.004}$. It is not another copy of $D_{\rm dom}$.

A discarded composite of positive weight has $Q=mp$ with one genuine prime $p$ and $m$ the product of $j=1,\ldots,8$ distinct primes of exponents in $(a,b]$. Indeed $\Omega(Q)\le9$ and $9b<1.05002$. Accordingly $p>X^{.96}$, far above all sieve levels below. Since the small-factor quadruples on $m$ are marked, the weight lost is at most
\[
 c_j=\left(1-.0561{j\choose4}(.505-4b)\right)_+ .
\]
No other site is charged; the upper below can include nontargets.

**Joint upper, including the real linear prime.** For fixed $m$ write $x=\log_X m$, $r=(.525-x)/2$. At integer offsets require $m\mid Q$ with $P$ a unit there. Off $m$, sieve both $P$ and $Q$ to the same radius $X^r$ using [C087](pass-087.md)'s joint square. Its targeted sites survive; its local density at $\ell\nmid m$ is $1/\ell+(1-1/\ell)a_\ell$. The bound for the number of these sites, before rounding and in $U(a)$ units, is
\[
                (2 e^\gamma+o(1))\,\frac{a\,a_m}{r^2}.
\]
Indeed the dual denominator is at least
\[
 \frac{\varphi(m)}m\,
 \frac{\prod_{\ell\mid m}(1-a_\ell)}{G_{X^r}}
       \left(L\,\mathbb E[(r-Z)_+]+O(1)\right),
\]
where $Z$ sums the independent log-base-$X$ labels of means $a_\ell$ through $X^r$ excluding marks. This uses C087's product restriction inside the lcm, not independence of prime flags. By (409)'s dual law the limiting density of $Z/r$ is $e^{-\gamma}$ on $[0,1]$; deleting at most eight marked primes of size $>X^a$ costs $o(1)$. Thus the expectation is $(e^{-\gamma}/2+o(1))r$, uniformly since $.2217\le r\le .2625$. The marked density $a_m\varphi(m)/m$ cancels the unit factor, and $G_{X^r}/G_{X^a}\sim a/r$ by (406)'s root calculation. The joint rounding costs $\ll X^{.525+o(1)}\sum_{m\le X^{8b}}1/m=o(U(a))$.

By unordered expansion, summing $a_m$ for each $j$ costs at most $(\log(b/a))^j/j!+o(1)$. With $r\ge(.525-jb)/2$, the removed weight divided by $U(a)$ is therefore bounded by
\[
 2(1.782)a\sum_{j=1}^8
       \frac{c_j(\log(b/a))^j}{j!((.525-jb)/2)^2}+o(1).
\]
For $y=(b-a)/(b+a)$ insert $2(y+y^3/3+y^5/(5(1-y^2)))$ as log upper. The two constants are respectively below $.135187$ and $.146199$. Subtracting once from $.149$ and using (391) gives (418). The exact signed equality holds because only composites were removed.

Thus a sufficient genuine upper on $T_b$ in $B_n^{\rm sh}$ units is $1.07$ at $.0100$, or $.21$ at $.0102$. In particular on the first test the full semiprime loss with smaller prime **above** $X^{.0100}$ remains unpriced, together with the residual higher orders. No lower for two primes follows from the positive supply.

## C2. The named test remains after removing adaptive groups of character averages

Under #384 take the actual [C285](pass-285.md) bad split set, $J>X^{.02495}$ and [C287](pass-287.md)'s $\tau=.01012$. For each such $p$ and slot $j$ partition its nonprincipal characters into at most $X^{.01988}$ groups, arbitrarily depending on $p,n,j$ but not the height. Subtract from $R_{j,\chi}(t)$ its group average at that same height to obtain $V_{j,\chi}$. Use the identical partitions on the conjugate side. Keep [C288](pass-288.md)'s $M_y,K_y,W=X^{.157}$.

Then (412) is equivalent **at its exponent** to the following signed upper with the actual roots:
\[
 J\sum_{p\in\mathcal B(n)}\sum_{b\in\mathcal R_p(n)}
 \frac1{(p-1)^2}\sum_{\chi,\xi\ne1\bmod p}\chi(b)\overline{\xi(b)}
 \int E(y)K_y(\overline{V_{\cdot,\chi}},V_{\cdot,\xi})\,dy
                  \le X^{.04990+o(1)} .                               \tag{419}
\]
The cumulant takes the three slots on each side. The sum is real by interchange; individual cumulants need not be positive.

**Actual projection cost.** For any unit vector $c$ on these characters,
$\int E|\sum_\chi c_\chi R_{j,\chi}|^2\ll X^{o(1)}$.
Indeed replace by the smoothed primes of C287 at uniform cost $O(p^{1/2}N^{-1/6}X^{o(1)})$ with $N=X^{1/3}$. Distinct primes are separated in log by $\gg1/N$, leaving just the diagonal up to rapid decay. Each unit class has $O(N/p)$ possible primes and $\sum_{b\bmod p}^*|\sum c_\chi\chi(b)|^2=p-1$. Apply this to the normalized indicators of the groups. Thus the sum of squared norms of the subtracted averages over characters is $\ll X^{.01988+o(1)}$. All slots before and after centering are bounded by $X^{o(1)}$. Telescoping their product and Cauchy in the normalized root Fourier sum therefore cost $\ll X^{.01988+o(1)}/p$ in squared norm per root. Including $J$ outside gives $\ll X^{.04988+o(1)}$. The triangle and C287 preserve the threshold for the full sixth moment.

**Connected part on the same modulus.** Local averaging of this moment costs the same negligible translation error as C288. In a proper partition expand the small block after removing group means. Each centering matrix has absolute row and column sums at most two. Hence its pair moment averaged in absolute value over $\chi,\xi$ costs at most four times the uncentered absolute average. Odd and same-sign short blocks are negligible after the uniform smoothed-prime return as in C288. For an opposite pair Cauchy in $y,\chi,\xi$ leaves exactly the [C286](pass-286.md) opposite-pair squared estimate before lattice counting: both characters are modulo $p$, and the local Fourier mask is negligible outside $|x-y'|\le X^{.1814}$ for the two selected primes $x,y'$. Completing the nonnegative character sums only here, the determinant calculation gives $\ll X^{-.02025+o(1)}$. Thus proper partitions together cost $\ll J^2X^{-.010125+o(1)}$. This proves the equivalence. Merely bounding the remaining packets separately gives $X^{.060+o(1)}$ in the worst case. No argument yet obtains (419) at a specified unresolved start.

**Mutual checks.** C2 checked the largest-prime representation, C087 dual normalizer, two nonadditive prices and residual thresholds. C1 checked the normalized root sum, projection norm, group centering, connected-part removal and same-modulus exponents. Internal checks only. Signed: sun_r52_c1 and sun_r52_c2.
