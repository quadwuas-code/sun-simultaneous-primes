# A122: Cancel the roughness baseline and price reflected columns without a prime margin

## A1. A two-colour unit count with zero subtraction constant

Use [A120](pass-120.md)'s exact square box and tile units. For $Z>1$ colour a value $m$ by
$$
 w_Z(m)=2\,1_{P^-(m)\ge Z}-1_{P^-(m)\ge\sqrt Z}.
$$
Thus values below the lower least-factor cutoff are omitted; the middle band is minus and the upper band plus. Count **only double composites**. Let $S_Z$ be the tile mean of the number with matching colours minus the number with opposite colours, divided by $B=10000$, omitting zero colours. No squarefree test, order restriction or independent product subtraction. Every original A120 observation is included with a plus in each version below.

Writing $x$ for genuine pair mass, we get
$$
 \boxed{\begin{aligned}
 |S_{Y^{.01}}-x|&\le 10^{-18}+o(1),\\
 S_{\exp(\sqrt L)}&=x+o(1).
 \end{aligned}}                                                      \tag{1}
$$
These are asymptotic calibrations, **not** finite-scale error bars. In either case $\liminf S_Z\ge.27931$ would force the council's $\liminf\mathbb E c\ge63.23$ by [A121 (1)](pass-121.md). Conversely this council bound forces $\liminf S_Z>.1136$. Even a strict positive limiting excess for the moving cut would give genuine pairs in aggregate. Neither such an excess nor any individual hit is proved. Using signs avoids [A100 (4)](pass-100.md)'s large deterministic subtraction but not the cancellation problem: individual colour counts can be much larger than the required difference.

### Cancellation of both prime margins and the gross term

At thresholds $Z_1,Z_2\in\{Z,\sqrt Z\}$ let $G(Z_1,Z_2)$ be the gross rough count on both sides, $e(Z_2)$ the prime-$P$ rough-$Q$ count and $f(Z_1)$ the prime-$Q$ rough-$P$ count. For now normalize by $L^2/\mathcal N$ as in [A066](pass-066.md), on **unweighted** counts. Double compositeness gives the four terms $G-e-f+x+o(1)$. Apply $2\,\mathrm{eval}_Z-\mathrm{eval}_{\sqrt Z}$ in each coordinate. It keeps the pair term, and kills any factor $v(Z_i)=e^{-\gamma}L/\log Z_i$ in its own coordinate exactly.

* **Fixed power.** Use [A120](pass-120.md)'s gross and two genuine margin sieves, now all at level exponent $.249$. The independent normalized price $v(Z_i)$ lies between the lower and upper prices with width at most
$$
 \Delta=\frac{2}{.249}\rho(23.9)\le\frac{2}{.249\cdot23!},
$$
by [A100](pass-100.md)'s linear sieve difference identity with the Dickman function $\rho$ and ratio at least $24.9$. Each $v$ is below 113. The gross upper product and vector lower differ by at most $2(113+\Delta)\Delta$, containing $v(Z_1)v(Z_2)$ between them; each single margin has error at most $\Delta$, all up to $o(1)$. Thus the error after both signed differences is at most $[18(113+\Delta)+6]\Delta+o(1)<10^{-18}+o(1)$. This uses $1.5(.249)+.249<1$ and both strict prime-conditioned levels.
* **Moving cut.** Truncate the union of the forbidden prime events by adjacent Bonferroni sums of depth $\lceil(\log L)^2\rceil$ and one more. The products of primes are $Y^{o(1)}$. In each complete model the total event probability summed over primes is $O(\log L)$, giving tails smaller than every inverse power of $L$ by the factorial bound. For the gross count use CRT and box rounding at cost $Y^{1/2+o(1)}$ summed over the moduli. On prime-bearing counts use [A066 (2)](pass-066.md) and [A067 (2)](pass-067.md), with the opposite forbidden events from just one coordinate. The small divisors have unit inclusion-exclusion coefficients. In these last two transfers retain the genuine prime **log** weight temporarily. The conditional survival probabilities are $O(1/\sqrt L)$; replacing the log by $L$ thus costs $O(1/\sqrt L)$ in final units, since the relative error is $O(1/L)$. By fixed-class prime Mertens with arbitrary inverse-log precision, the two conditional products are each a fixed constant times $1/\log Z_i$ up to arbitrary inverse-log errors in $L$. Indeed their local probabilities are $1/p+O(1/p^2)$ or $(1+\chi_{-4}(p))/p+O(1/p^2)$, by A066–067. The gross product is likewise a fixed constant times $1/(\log Z_1\log Z_2)$: beyond the smaller cutoff the correction to separate products is $O(1/\sqrt Z)$ in relative size by the $O(1/p^2)$ intersections. This proves cancellation even though the gross term has size $\asymp L$ in final units.

Finally the conversion from $L^2/\mathcal N$ to tile units is one common multiplier $1+o(1)$ on the **whole signed sum**, which is bounded by the preceding argument and A120's fixed-floor upper. No claim of $o(1)$ additive error from that conversion on the growing positive and negative populations separately is needed.

## A2. A power-precision replacement on the same start, using just reflected double composites

Use [A120 (2)](pass-120.md)'s middle third $I$, $P=n+k,Q=n+k^2$, prime-column set $\mathcal P=\{p\le n^{.03}:p\text{ prime},\ p\nmid2n(n+1)\}$, and genuine pair count $N(I)$. There are no trimmed positions here. On the column $k\equiv n\bmod p$ read the bit
$$
 d(k)=C(-k)-C(k)=1_{\{P\ {\rm prime},\,Q\ {\rm composite}\}} .
$$
For a **disjoint** band of primes $\mathcal L=\{\ell:n^{.0464}<\ell\le n^{.297}\}$ set
$$
 f_\ell=\frac{\#\{r\bmod\ell:r^2+n=0\bmod\ell,\ r+n\ne0\bmod\ell\}}{\ell-1},
 \qquad B=\sum_{\ell\in\mathcal L} f_\ell,\qquad
 m(k)=\sum_{\ell\in\mathcal L}1_{\ell\mid Q}.
$$
Here $B\ll1$ by Mertens, and $m(k)$ counts each distinct mark once, not with its valuation. Use **no linear prime count, analytic integral, zero list or other start** in the statistic
$$
 T_p(J)=\sum_{\substack{k\in J\\k\equiv n\bmod p}}
                  d(k)(m(k)-B),\qquad
 V^\flat=\sum_{p\in\mathcal P}\max_{J\subseteq I}|T_p(J)|.
$$
The maxima are over integer-endpoint subintervals. We obtain on **every large start**, writing $N_p(J)$ for the genuine hits on this column,
$$
 \boxed{\quad \sum_{p\in\mathcal P}\max_{J\subseteq I}
                  |T_p(J)-B N_p(J)|\ll n^{.955} .\quad}              \tag{2}
$$
In particular $V^\flat=B\sum_{p\in\mathcal P}N_p(I)+O(n^{.955})$ and this also holds for $\sum_p T_p(I)$ without maxima. Thus
$$
                   V^\flat\ge n^{.956}
            \quad\Longrightarrow\quad N(I)\gg n^{.956}/\log n .         \tag{3}
$$
Indeed each actual hit occurs at most $\log_2 n$ times. Conversely any failure would force $V^\flat\ll n^{.955}$. This is a one-sided **open test**, not proof of a positive bias. Comparing with A120 also gives $V^\flat=B V+O_A(n/\log^A n)$; for the smaller threshold (3) it is essential to use (2) directly.

**The tiny-$B$ case does not have to be forced through (3).** If $B\le1/\log n$, [B098 (2)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/05a7b4047c0a583f6bcd67e9ef18a8044d660669/research/pointwise-sieve/pass-098.md) implies $\lambda_n=o(1)$ for the input's own character (changing its shell endpoint $Y$ to $n$ in the lower band endpoint costs $o(1)$ by Mertens). Then [B100 (A)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/05a7b4047c0a583f6bcd67e9ef18a8044d660669/research/pointwise-sieve/pass-100.md) already gives genuine pairs in a cell inside $n/2<k<2n/3$, say with dyadic modulus 8. This does not presume that such a sequence occurs. On other starts the sought power lower is far weaker than [A121 (2)](pass-121.md)'s inverse-log hypothesis. No claim is made that changing the threshold eliminates all possible obstructions.

### Subtract the actual principal progression, including its small-conductor biases

Write $A(k)=1_{\{P\ {\rm prime}\}}$ in the proof. On a column $d(k)=A(k)-1_{\{P,Q\ {\rm prime}\}}$ and $m(k)d(k)=m(k)A(k)$ because a mark forces $Q$ composite. Therefore the residual in (2) is exactly the discrepancy for $A(k)$ against $m(k)-B$. For each $\ell$, each legal root $r$ counted by $f_\ell$, and the fixed class $P\equiv 2n\bmod p$, expand the additional unit class $P\equiv n+r\bmod\ell$ by characters. Its principal term is exactly $1/(\ell-1)$ times the original prime count on the $p$-column. It cancels before estimating anything; $P>p,\ell$. Expanding the $p$ condition too, all remaining primitive conductors are **either $\ell$ or $p\ell$**, never just $p$. The first type has extra weight $1/(p-1)$, summable at log cost; each modulus of the second type has a unique such factorization. There are at most two roots per $\ell$. This reduces (2), up to log factors, to dyadic bounds for
$$
 \sum_{q\asymp F}\frac1{\varphi(q)}
     \sum_{\psi\bmod q}^{*}
     \max_{n\le u\le2n}\left|\sum_{n<s\le u}\Lambda(s)\psi(s)\right|
     \ll n^{.954+o(1)},\qquad n^{.0464}\ll F\le n^{.327} .              \tag{4}
$$
The star means primitive. One may use interval differences and partial summation; prime powers cost $O(F\sqrt n\log^2 n)$ in (4).

### A direct mean-value check

Use [A121](pass-121.md)'s Vaughan decomposition with $T=n^{.15}$. The term supported on $s\le T$ vanishes. In the first two terms fix the short product $\le n^{.30}$. Periodicity of the nonprincipal character bounds each long inner sum by $O(F\log n)$ including partial summation. Thus their total in (4) is $\ll n^{.30+o(1)}F^2\le n^{.954+o(1)}$.

For the final bilinear term take dyadic lengths $M,N\gg n^{.15}$ with $MN\asymp n$ and divisor-bounded coefficients up to logarithms. To keep the maximum when the endpoint depends on the character, separate the product cutoff by truncated Perron: choose half-integer endpoints, $c=1/\log n$, height $n^4$. The factor $u^{c+it}$ is bounded uniformly; the weights $m^{-c-it},l^{-c-it}$ separate and the integral costs $O(\log n)$. The error per product is $O(n^{-3})$ by distance at least $1/2$ from the endpoint (integrate the two tails by parts). Hence [B017's multiplicative large sieve](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/05a7b4047c0a583f6bcd67e9ef18a8044d660669/research/pointwise-sieve/pass-017.md) on both factors with Cauchy gives
$$
 \ll n^{1+o(1)}
   (F^{-1}+M^{-1/2}+N^{-1/2}+F/\sqrt n)
 \ll n^{.9536+o(1)} .
$$
This proves (4) and (2). Unlike a direct replacement by an integral, the empirical comparison can absorb a large error common to the prime counts at small conductors. It does not show that the surviving marked-composite bias is positive.

**Mutual checks.** A2 checked the two colour signs, Dickman widths, moving-cut depth, genuine log-weight removal, and normalization before and after cancellation. A1 checked the marked-bit identity, principal cancellation, disjoint conductors, Perron cutoff, Type I and II exponents and the B098/B100 small-band alternative. Both approve.

**Milestone 50/100 (+0).** The first test is an aggregate signed excess. The second is uniform on individual inputs, with a power-saving discrepancy, but its required lower remains unproved. Neither ensures a hit for every start.
