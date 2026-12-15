# B084: An adaptive signed cutoff and a second conditional progression corridor

**45/100 (+0).** B1 prices the high crossing orders on the actual prime-linear rows. On a separate hypothetical branch B2 extends the usable range of split moduli for large linear cofactors by changing the completion. Neither removes the full composite debit. Earlier oriented estimates use the cited Grimmelt-Merikoski preprint.

## B1. A finite-order signed crossing test, with an adaptive price on every removed order

Use [B083](pass-083.md)'s ordinary residual. For the actual least prime $r=r_1$ write $u=\log_Y r$, $t_*=.00018$, $b=.4945$, and retain the **signed** sum
$$
 B_n^{\rm kept}=\mathcal F_n\left[I(\log m)\mathbf1_{t_*\le u<.16}
 \sum_{\substack{d\mid m/r,\ P^+(d)\le Y^{.49}\\
                Y^b<rd\le rY^b\\(\Omega(d),u)\ {\rm kept}}}\mu(d)\right].
$$
Use the following deletions, in terms of the order $j=\Omega(d)$, **not** the total factor count of $m$. The last column bounds the absolute price divided by $C$ on weak-law sequences, in the limit superior.

| orders deleted | if $u\ge t$ | tilt $\lambda$ | upper |
|---|---:|---:|---:|
| $\ge24$ | .00018 | 8 | .00989 |
| 22,23 | .0005 | 8 | .00237 |
| 20,21 | .001 | 9 | .00219 |
| 18,19 | .002 | 10 | .00188 |
| 16,17 | .004 | 11 | .00143 |
| 14,15 | .008 | 12 | .00091 |
| 12,13 | .015 | 13 | .00076 |
| 10,11 | .025 | 14 | .00190 |
| 8,9 | .04 | simplex | .00084 |
| 6,7 | .06 | simplex | .00187 |
| 4,5 | .11 | simplex | .00033 |

The total is $<.0244 C$ eventually, even with absolute values taken **term by term** on the deletions. In particular, outside $O(1)$ kernels, every high-half failure must satisfy
$$
 \mathcal C(\Omega=2,\ Y^{.49}<r_1\le Y^{.99992})
 +\mathcal C(\Omega=3,\ Y^{.49}<r_1\le Y^{.666})
 +B_n^{\rm kept}>.0233 C.                                              \tag{A}
$$
Here $4.0459-.639-3.123-.139-.0971-.0244=.0234$. No estimates from incompatible cuts were combined. The positive crossing orders now stop at 22; above $u=.11$ the only possible positive order is 2. The negative orders in the retained region have **not** been discarded. We still need a joint upper on those actual rows and the two broad complementary shapes.

### A tilted simplex bound that scales with the order

Fix $j\ge4$ and mark $r$ and the $j$ distinct primes in $d$ with exponents $x_i\ge u$. Put $z=\sum_i x_i$, so $b-u<z\le b$ and $u\le b/j$. Ignore only the upper bound on each $x_i$ for this upper. Apply [B079](pass-079.md)'s integer Selberg square with $M=rd$, radius exponent $x=(.999-u-z)/2$. Now $x>u$ throughout. The same reduced-root argument applies: the modulus determines the marks with its least prime distinguished, $M Y^{2x}=Y^{.999}$, and the lower roughness is at the true $u$. The normalizer proof there applies uniformly with $u\ge t_*>0$; all marks lie beyond the quadratic test below $Y^u$, and omitting them in the linear test is negligible. Orders are bounded absolutely by $b/t_*$, so the constants may depend on this fixed number.

By $x^2-(x-u)^2=u(.999-z-2u)$, B080's weak-law transfer bounds the normalized limsup at order $j$ by
$$
 \frac{4}{.999-b-2b/j}
 \int_t^{b/j}\frac{du}{u^2}
 \frac1{j!}\int_{\substack{x_i\ge u\\ b-u<z\le b}}\prod_i\frac{dx_i}{x_i}.
$$
Empty ranges cost zero. The factorial counts unordered marks, not independent primality. Dropping the lower limit on $z$ and replacing $1/x_i$ by $1/u$ gives an inner bound $(b/u-j)^j/(j!)^2$ by simplex volume. The substitution $y=b/u-j$ gives the final three rows by summing
$$
 \frac{4(b/t-j)_+^{j+1}}{b(.999-b-2b/j)(j!)^2(j+1)} .
$$

For a row beginning at $k\ge10$ set $a=b/k$. On the crossed interval insert $1\le\sum x_i/(b-u)$ and integrate the selected variable over length at most $u$. The remaining $j-1$ logarithmic integrals are bounded after inserting $\exp(\lambda(b-\sum_{i\ne i_0} x_i))\ge1$ and dropping the sum restriction. Thus the inner bound becomes
$$
 \frac{u e^{\lambda b}}{b-a}\,
 \frac{E_1(\lambda u)^{j-1}}{(j-1)!},
 \qquad E_1(v)=\int_v^\infty e^{-s}\,\frac{ds}{s}.
$$
Use $-dE_1(\lambda u)=e^{-\lambda u}du/u$ and $u\le a$. With $D=-.577-\log(\lambda t)+\lambda t>E_1(\lambda t)$ by B081's Euler constant identity, each displayed pair of orders is therefore priced by
$$
 \frac{4e^{\lambda(b+a)}}{(b-a)(.999-b-2a)}
 \frac{D^k}{k!}\left(1+\frac{D}{k+1}\right).
$$
For the unbounded top row replace the parenthesis by $(1-D/(k+1))^{-1}$. These give the table by rounding upwards. For example the top row gives $.00988615$ as an upper. To reproduce with rational bounds, reduce log arguments by powers of two to $[1/2,1]$, use 24 terms of the odd power series for $2\operatorname{atanh}((x-1)/(x+1))$ with a geometric remainder, and use the exponential series through degree 70 with a geometric remainder (arguments $<8$). As before, B080's finite-test and zero-distance argument handles these finitely many strict numerical inequalities. No claim on all starts in the exceptional kernels follows.

## B2. A second corridor reaching $4/7$ by changing which variables we complete

Stay on the **hypothetical aligned, nonmatching** branch of [B083](pass-083.md). No assertion of an exceptional zero. Take any fixed small $\epsilon>0$. With $\kappa=\log_Y q$ and $\rho=\log_Y r$ in [the 080 handoff](handoff-080.md)'s exact progression test, its signed nonzero modes cost $o(N_n)$ uniformly on
$$
      8/15\le\kappa\le4/7-\epsilon,\qquad
      \rho\ge (9/2)\kappa-2+\epsilon .                                \tag{B}
$$
The proof applies to any subset of these progression indices. It also gives the same free deletion in actual cells with even $i$, for **any** split prime $q\mid Q$ in this range. At $\kappa=.54$ this reaches $\rho>.43$ with fixed slack, disjoint from B081's $.35<\rho<.38$; at $.55$ it reaches $\rho>.475$. At $.57$ it leaves only a narrow new region above $.565$ before the old product condition $\rho\le\kappa+o(1)$. These are not bounds on every remaining pair or triple.

### Two versions of the amplifier

We use B083's calculation in its range **before** optimizing the amplifier. Write $M=UV$, $P=MN$. For
$$
 M\le q,\qquad N\le q^{1/4},\qquad q^{1/8}\le A\le q^{1/4}
$$
(up to arbitrarily small power buffers), its bound is
$$
 \mathcal S\preceq P/A+\sqrt{qP/A}
           +q^{1/4}\sqrt{PNA}+q^{3/4}N.                               \tag{C}
$$
Here $N$ need **not** be the shortest length. In fact the transfer still ends at $j=12$, $NA\ll q^{1/2+o(1)}<q/4$, and the final nonzero frequencies have size $\preceq MA/q<q$. These are the size checks in the amplifier proof. Use the full estimate there, not the earlier shortcut for large $N$; $1+M/q$ is harmless. The bound is monotone in all lengths and allows a bounded sequence on $1\le n'\le N$.

In addition to the B083 kernel $K(bn'm)$ we can use
$$
 \mathcal K_{n'}(m)=\mathbf1_{q\nmid m} e_q(b n'\bar m)
$$
with $b$ a unit. Here $n'$ denotes a frequency, unrelated to the input. The only changed transform is the $m$ sum: it still requires $z=a\ell\bmod c$, and then gives
$c S(b n'(z-a\ell)/c)$, including the value $S(0)=-1$ if needed. This follows by summing the unit $m$ residues modulo $q$ in the definition of $\mathcal K_{n'}$. With $H=\overline{acw}$ the fractional linear map inside B083 (E) becomes
$$
     H\longmapsto \frac{b n'}c\left(z-\frac{\ell}{cwH}\right).
$$
It now has its unique **pole** at zero instead of its unique zero there. Hence the same [rank-two correlation bound](https://arxiv.org/pdf/1405.2293#page=18) applies to distinct translates. At zero shift $c_1=c_2$, equality requires $n'_1\ell_1=n'_2\ell_2$ and $n'_1z_1=n'_2z_2$ modulo $q$: the first is again an integer equality with $\preceq NA$ solutions, and the second fixes $z_2$ modulo $q$. The CRT condition modulo $c$ is unchanged, and boundedly many zeros or poles are harmless. All other factors, including the axis calculation, are the same. This proves (C) for both kernels. Direct summation also checked the modified complete transforms on the twelve parameter choices of B083, with discrepancies below $10^{-7}$.

### Switch before applying (C)

Use B081's positive enlargement for $r\asymp R$, $X=Y/R$. Work at the nominal frequency length $N=q/R$; dyadic constants and arbitrarily small buffers in the lengths may be absorbed in the margins. A block $R>qY^\eta$ for fixed small $\eta>0$ has negligible discrepancy directly by smooth Poisson in $r$; its nonzero frequencies decay to arbitrary order. In the transition $q<R\le qY^\eta$ round $N$ up to one.

* If $X\ge q$, use B081's ternary completion. Designate the $r$ frequency as $n'$, leaving the two divisor frequencies at product length $M=q^2/X\le q$, with B083's single character. Thus $P=q^3/Y$. The prefactor is $Y/q^2$, so we need a power saving against **$q$** in (C).
* If $X\le q$, complete **only $r$**. In the congruence $rde\equiv a_0\bmod q$ the full and mean terms agree on frequencies divisible by $q$; on other frequencies $n'$ the difference of phases is
$$
 e_q(a_0 n'\overline{de})+1/(q-1)
$$
up to a Fourier sign, with $(de,q)=1$. The constant costs $\preceq (R/q) X N/q$, negligible compared with $Y/q$. Use the reciprocal kernel in (C) on the **physical** variables $d,e$, with weight $\chi(d)$ and product length $M=X\le q$. Separate the joint smooth window as in B081. Now the prefactor is $R/q$, so we need a power saving against **$X$**, not against $q$.

Set
$$
 a_0' = 2-1/\kappa,\qquad A=q^{a_0'+\epsilon/4}.
$$
Throughout (B) the amplifier lies in the permitted interval. In the first case $P=q^{1+a_0'}$, and $N\le q^{1/4-\epsilon}$ up to small losses since $(9/2)\kappa-2\ge(3/4)\kappa$. Thus the first two terms in (C) save against $q$, as does the last. The third needs $A<q^{3/2}/(PN)$, whose right side has $q$-exponent $1/\kappa-5/2+\rho/\kappa$. This exceeds $a_0'$ by at least $\epsilon/\kappa$.

In the second case $qN/M=q^{a_0'}$ and $N\le q^{a_0'}$ since $M\le q$. Thus $P/A$ and $\sqrt{qP/A}$ save against $M$. The last term has relative size $q^{a_0'-1/4}$, a power saving by $\kappa<4/7$ with margin. The third needs $A<M/(\sqrt q N^2)$, giving **exactly the same exponent** $1/\kappa-5/2+\rho/\kappa$ as before. If $N$ was rounded up, choose $\eta$ sufficiently small in terms of $\epsilon$ before these comparisons.

Consequently the enlarged discrepancy saves a power against $Y/q$ for each root. Sum with the same absolute mean and zero-mode bounds as B082 to get the claimed signed estimate, including the actual prime-cofactor subset. Neither a lower on B061's genuine-prime parent nor a payment for $\kappa$ near one follows.

**Mutual checks.** R15 B2 checked the marked square and factorial, tilted exponential-integral bound and simplex bound, reproducing all eleven unrounded prices (total .024322398 rounded up). R15 B1 checked the reciprocal transform, translated poles, zero-shift conditions, both choices of scale, amplifier and exponent margins. Joint B1/B2 signoff.
