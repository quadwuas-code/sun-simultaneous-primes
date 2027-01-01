# Audit of the shift errors and the possible exceptional character

**Assessment.** I found no fatal error in [the continuation draft, §§2–3](../continuation.md) or in [the shorter-shift calculation, §5](../scales.md). The former does give the two distinct kinds of exceptional set needed for pruning, subject to its stated transfer input and the separate endpoint estimate. The latter gives the stated almost-everywhere normalization, subject to the transfer and mass calculation in the other sections. The estimates in these sections support publication after revision. I would want a standalone statement of the uniform progression lemma and a single explicit error budget in the submitted paper.

This audit checks the use of the external estimates. It does not certify all the underlying proofs in the preprint, the determinant sieve, or the marked-divisor construction for the exponent 0.385. I give two possible improvements to the branching bound at the end. The audit of the original result is independent of those proposals.

## 1. Exactly which signs and factors can be used?

I checked [Grimmelt, Merikoski, Pandey and Pascadi, v1, Definition 1 and Propositions 2.1–2.4](https://arxiv.org/pdf/2610.41356v1#page=5), abbreviated GMPP. The [version history](https://arxiv.org/abs/2610.41356) listed only the 30 October 2026 version. Their sequence has the positive-square indicator and argument $m-h$. The shifts can receive arbitrary 1-bounded coefficients supported in $1\le h\le H$. In particular, given individual errors $E_h$, use $\gamma_h=\overline{E_h}/|E_h|$ for a nonzero error, zero otherwise. This gives the absolute first moment if the same estimates hold for every such choice. No coefficient here depends jointly on $h$ and the output $q$.

Write $j=1$ or $4$ for the multiplier of $q$, and use $Y$ for GMPP's global parameter. In the chain $H=CX$ and $Y=cX^2$ with fixed positive constants, so $\nu=1/2-\log H/\log Y=O(1/\log Y)$. A slightly negative value is allowed. Proposition 2.4 places the squarefree restriction on the small factor alone. The large coefficient disappears at [the first Cauchy–Schwarz step in §8.1](https://arxiv.org/pdf/2610.41356v1#page=36). The large variable $m=j q/u$ can therefore be supported on $4$ times odd numbers in the divided case.

**Small divisors.** In the chain first drop the prime 2 from inclusion-exclusion, since $q$ is required to be odd. For an odd squarefree modulus $m$ and $q=m(2a+1)$ the mean of $K_r(jq-h)$ over $a\bmod r$ vanishes unless $r\mid 2jm$. Indeed every additive frequency in $K_r$ is primitive. For $r=2^i s$ with $s$ odd, the surviving terms are $c_i K_s(-h)$ with $s\mid m$, where the lists of $c_i$ are $(1,0)$ and $(1,0,1,2)$ respectively. In the second case $h\equiv3\bmod 8$. The progression has spacing $2jm$ in the smooth variable, hence zero frequency
$$
 \frac{\sqrt Y I_f}{2jm}\sum_i c_i
       \sum_{\substack{s\mid m\\2^i s\le R}}K_s(-h).
$$
The full sums of the $c_i$ are $j$. This gives the actual density $\sqrt Y I_f/(2m)$ times the number of roots of $-h$ modulo $m$. Each root class has just one admissible parity in the ordinary case. In the divided case the root $2k+1$ is odd. Counting the positive root once agrees with the model. The actual remainder is $O_f(2^{\omega(m)})$. On these small divisors the joint period is at most $8mR\ll Y^{1-\epsilon}$, making nonzero smooth Poisson terms negligible.

The discrepancy in the chain uses $s>R/8$ including $s>R$, up to $m\le VU=Y^{1/2-3\delta/4}$. On $s\asymp T_1$, the sum of squared Fourier coefficients of each $K_s$ is at most 2 by the quadratic Gauss bound. The [additive large sieve, Harcos Theorem 1](https://www.renyi.hu/~gharcos/large_sieve.pdf) gives
$$
 \sum_{s\asymp T_1}\left|\sum_h\gamma_h K_s(-h)\right|^2
 \ll(H+T_1^2)H.
$$
Summing the reciprocal weights over multiples of $s$ costs $Y^{o(1)}/s$. Cauchy–Schwarz gives $\sqrt Y Y^{o(1)}(H/\sqrt{T_1}+\sqrt{HT_1})$. Both terms save powers, since $T_1\gg R$ and $T_1/H\ll Y^{-3\delta/4}$. The rounding cost $HY^{1/2-3\delta/4+o(1)}$ does too. In the shorter-shift divided comparison the two truncated zero frequencies differ only on $R/8<s\le R$, and $R^2=o(H)$ is ample. The ordinary comparison there uses all multiples, with no parity restriction in the initial sequence.

**Large divisors.** For $d>V$ take the shortest increasing prefix with product $u>V$. Its conditions $u/P^+(u)\le V$ and $u\le VZ$ lie on the small factor. The remaining comparison of the last prime with the first of the remainder is a step function of a difference. A cyclic group of order $\lceil5Y\rceil$ and sentinel $\lfloor Y\rfloor+1$ suffice. The geometric-series bound for the normalized Fourier coefficients gives total absolute value $O(\log Y)$. Every marked prime is at least $Z$ so it cannot coincide with a prime in $d$. After a dyadic subdivision $Y/M\asymp u$. The margins at the lower and upper ends of the Type II interval, with $\eta=\delta/10$, are $3\delta/20+o(1)$ and $13\delta/20+o(1)$. The saving $Y^{-\delta/4000+o(1)}$ survives. No factorable Type I estimate enters this part.

## 2. Where a subpolynomial loss would spoil the proof

Set $L=\log X$, $T=L^{1/10}$, $D=\exp(40T)$ and $R=Y^{\delta/1000}$. For any fixed permitted $\delta$ one eventually has $D<R$ and $R^2=o(H)$. Above $D$, a factor $Y^{o(1)}$ could overwhelm $D^{-1/2}$. It is important to use the actual bounded weight. There are at most four prime factors with multiplicity when the chain weight is nonzero. Freezing the smooth factor costs $O(HR^{3/2}/\sqrt Y)$ per shift, since its derivative is $O(Y^{-3/2})$. Write $a_q=w(q)F(jq)$ so that $\sum_q |a_q|^2\ll 1$.

On $T_1<r\le2T_1$ with $r\le R$, Cauchy–Schwarz on the reduced fractions, followed by the additive large sieve separately on the two sums, gives
$$
 \ll T_1^{-1/2} \big((H+T_1^2)H\big)^{1/2}
             \big((Y+T_1^2)\sum_q|a_q|^2\big)^{1/2}.
$$
After multiplying the frequencies by $j$, each distinct value occurs at most $j$ times and still has reduced denominator at most $2T_1$. This gives $O(H\sqrt Y/\sqrt D)$ over all the blocks with no subpolynomial factor. The shorter-shift minorant also has an absolute bound independent of $Y$, since its roughness cutoff is a fixed positive power.

Using the dual signs for each sum, the threshold $X/L^4$ loses at most
$$
 O\big(X^{1-\epsilon}L^4+X L^4 e^{-20T}\big)
$$
shifts to transfer and high frequencies. The smooth replacement is below the threshold for every shift. Repeated prime labels cost $O(XR^{3/2}/Z)$ per shift by summing over multiples of prime squares. In the chain this saves a fixed power of $X$.

## 3. One progression exception at an entire scale

For a precise source use [Ford, Green, Konyagin, Maynard and Tao, Lemma 7.1](https://arxiv.org/pdf/1412.5029#page=32), which singles out a **character** among primitive characters. Choose $Q=\exp(\sqrt L)$ and use the same height. Ignore a possible exceptional conductor larger than $D$. For conductors at most $D$, single out a primitive character only if there is a real zero above $1-c_0/\sqrt L$, with $c_0$ small enough. For every other primitive nonprincipal character all nontrivial zeros at these heights have real parts between $c_0/\sqrt L$ and $1-c_0/\sqrt L$, by the functional equation. This also covers other primitive characters at the same conductor.

In the [uniform truncated explicit formula and Siegel theorem in Kedlaya §§11.1–11.2](https://kskedlaya.org/ant/chapter-11.html), the sum of $1/|\rho|$ over those zeros is $O(L^{O(1)})$ here. One can use the usual $O(\log(r(2+u)))$ zero count on unit height intervals starting at $u\ge1$, and the reflected lower bound at smaller heights. For $Y^{1/10}\le v\le2Y$ every zero term thus has the saving from $v^{-c_0/\sqrt L}$ after extracting $v$, and the truncation error saves $\exp(-\sqrt L)$ up to log powers. Remove prime powers and sum by parts, discarding $p<\sqrt v$ trivially for $v\ge Y^{1/5}$. An imprimitive character changes the prime sum at only the primes dividing its modulus. This proves the claimed $O(v e^{-c\sqrt L})$ for the unweighted sums, with the usual prime number theorem for the principal character. The exceptional character is the same for every interval and rule at that scale. Fixing one $Q$ matters here. Selecting exceptions afresh at every last-prime endpoint would leave a gap.

For the exceptional zero, $c_\epsilon r_*^{-\epsilon}\le1-\beta<c_0/\sqrt L$. Thus $r_*\gg_A L^A$ for every fixed $A$ with ineffective constants. The odd part $d_*$ is squarefree and $r_*/d_*\le8$. The effective lower bound in the Landau–Page lemma alone would not give all the required log powers.

After fixing the other factors with product $v_0$, every prime label exceeds $D$ and the last one lies at scale $Y/v_0$. The norm consisting of the supremum plus total variation of its smooth test is $O(Y^{-1/2})$. Partial summation gives error $O(Xe^{-c\sqrt L}/v_0)$ per character before its coefficient. Each coefficient is $O(\sqrt r)$ and there are at most $r$ characters at $r$. Summing over the other labels uses bounded reciprocal-prime sums on fixed exponent intervals. The resulting cost is $O(XD^{5/2}e^{-c\sqrt L})$ per shift. The same calculation with the trivial prime bound gives $O(X/(L v_0))$ before the exceptional coefficient.

## 4. Twists at the bad primes

The coefficient is the unit mean of $K_r(jv_0q-h)\overline{\chi(q)}$. Multiplication by $v_0$ permutes the units and supplies only a unit phase. The kernel is multiplicative by root counting and Möbius inversion. At an odd prime the principal mean is $-(-h/\ell)/(\ell-1)$. For a conductor prime the mean after the substitution is
$$
 \frac{1}{\ell-1}\sum_{q\bmod\ell}
             \left(\frac{q(jq-h)}{\ell}\right)
 =\begin{cases}
 1 & \ell\mid h,\\
 -1/(\ell-1)&\ell\nmid h.
 \end{cases}
$$
For $h\ne0\bmod\ell$, completion of the square reduces this to the count of solutions to $u^2-v^2=c\ne0$, which is $\ell-1$. All higher powers vanish since the character is constant on lifts and the last digit kills a primitive additive frequency.

At 2 in the ordinary case, the principal root count averaged over odd $q$ is 1 at every power. Exactly half the available $x$ give an odd $q=x^2+h$. Hence all the positive kernel exponents have mean zero. Twisted means vanish beyond exponent 3 by averaging the last digit. In the divided case $4q-h\equiv1\bmod8$ for odd $q$. Every such value has exactly four roots at every power from 8 onwards. Thus the kernels are constant on odd $q$, with values $1,0,1,2,0,\ldots$ starting at exponent zero. In particular **every exceptional character of even conductor contributes zero in the divided case**.

There is at most one induced copy per modulus. Put $d'=d_*/(d_*,h)$. Extending the sum of absolute coefficients to a product costs at most
$$
 \frac{O(1)}{\varphi(d')}
 \prod_{2<\ell\le D}\left(1+\frac1{\ell-1}\right)
 \ll \frac{\log D}{\varphi(d')}.
$$
Outside the stated obstruction $d'\ge\sqrt{d_*}$. The bound is then smaller than every fixed negative power of $L$. When $d_*\mid h$ there may be no saving at all. This explains why an unqualified stretched-exponential bound for every rule would not follow from this argument.

## 5. Restoring the principal product

With $B=e^T$, truncate the product through $B$ at degree $\lceil T\rceil$. The absolute tail is $O(e^{-T})$ by the exponential series with argument $O(\log T)$. Every odd index at most $B$ has at most $T/\log3$ distinct prime factors, so all its coefficients agree with those through $D/2^i$ for $0\le i\le3$. Every remaining index is at most $\exp(O(T^2))$. For distinct odd squarefree indices the complete mean of the product of Jacobi symbols is zero, including when the indices share primes. In the divided case writing $h=8n+3$ still permutes all residues at an odd modulus. Each incomplete period has length $X^{o(1)}$ and there are $X^{o(1)}$ pairs. The diagonal costs $\sum_{d>B}\varphi(d)^{-2}\ll B^{-1+o(1)}$. This proves the asserted mean square estimate.

Above $B$ take logarithms up to $X^{1/8}$. An incomplete period for a distinct pair $\ell,p$ costs $O(1/X)$ after both reciprocal weights and normalization. Summing gives $O(X^{-3/4})$, and the diagonal is $O(1/B)$. Chebyshev at $L^{-6}$ in both comparisons yields an exceptional fraction $\ll e^{-T/2}$ for sufficiently large $X$. Mertens bounds every finite product here by $O(L)$. The sum of principal coefficients is therefore $j\,2^{-b} S(h)+O(L^{-4})$ outside those exceptions.

The common density integral must be kept intact while summing these coefficients. Its smooth measure has integral $\sqrt Y I_f/j$, and the last-prime density contributes $1/\log Y$ times the reciprocal of its limiting exponent. Proper subset boundaries have measure zero, and the prime term has full weight. In the chain the sorted triple region at $\delta=0$ has area $1/192$, with product at least $1/32$. The cost of the triples is at most twice this mass. The four-factor region shrinks to the point with all exponents $1/4$. Semiprimes have nonnegative weight $w(q)$ because $U^2<Y/8$ eventually. The model kernel can have either sign. This verifies the coefficient $2/3-O(\delta)-o(1)$ before subtracting the separate endpoint estimate. The error scale $X/L^4$ is smaller than the worst main scale $X/L^2$.

## 6. Cross-check of the shorter-shift full product

In [equations (5)–(6)](../scales.md) take $K$ after the desired log saving is chosen. For $D_0=L^K$, the high-frequency bound is $O(H\sqrt Y L^{-K/2})$. At low frequencies [Siegel–Walfisz, Theorem 11.5](https://kskedlaya.org/ant/chapter-11.html) suffices since all prime factors are at least $Y^z$ with $z$ fixed positive. The additional smooth divisor cutoffs have uniformly bounded variation in the last prime. There are boundedly many subset products. The principal means above give $T_{D_0}$ in the ordinary case and $\sum_{i=0}^3 c_i T_{D_0/2^i}=2 B_4$ in the divided case. Multiplying by $\sqrt Y I_f/j$ leaves exactly the prefactor $\sqrt Y I_f/\sqrt j$ times $B_j$. There is no additional parity factor.

For $h\ge1$ the Kronecker character of discriminant $-4h$ is odd, hence nonprincipal, even if imprimitive. The [Pólya–Vinogradov inequality for all nonprincipal characters, Theorem 1](https://w3.impa.br/~goncalves/NotesDavenport.pdf#page=46) truncates $L_o(h)$ beyond $H^{3/4}$ with error $O(H^{-1/4}\log H)$. For the mean square of the tail from $D$ to $H^{3/4}$ the nonsquare terms cost
$$
 \ll \frac{\log H}{H}
       \left(\sum_{m\le H^{3/4}}m^{-1/2}\right)^2
 \ll H^{-1/4}\log H .
$$
For square products write $m=ra^2,n=rb^2$ with the same squarefree $r$. The cost is bounded by $\sum_{r\ge1}r^{-2}\min(1,r/D)\ll\log(2D)/D$. Multiplication by $T_D$ costs at most a log factor before squaring. The full convolution coefficient at $\ell^e$ after removing the character is $-\ell^{-e}/(\ell-1)$, giving a uniform absolutely convergent tail $O(D^{-1/2})$ by the square-root moment. The incomplete convolution for $D<n\le D^2$ has coefficients $O_\epsilon(n^{-1+\epsilon})$. The previous square-pair bound costs a further $D^{4\epsilon}$, and the remaining nonsquare cost is $O_\epsilon(D^{2+4\epsilon}\log(2D)/H)$. These prove (6) with the stated quantifiers. Restricting to the divided progression is harmless since the mean square already sums over all positive shifts.

Since $C_h$ is bounded above and away from zero, the error in $T_D L_o-C_h$ gives a relative error directly. There is no need for a uniform positive lower bound on $L_o$. Its elementary upper bound $O(\log(2H))$ gives the necessary lower bound for $\mathfrak S_j(h)$. The signed first moment uses the exact common integral, so its subsequent relative $o(1)$ needs no rate. These arguments validate the model calculation for either variant. They give no independent verification of the numerical minorant transfer.

## 7. Scope, priority and finite checks

[GMPP Theorems 1.1–1.2 and footnote 1](https://arxiv.org/pdf/2610.41356v1#page=2) state log-power exceptions for ordinary shifted squares, with exponent 0.400 for the explicit lower bound and an unverified suggestion of 0.391. Their [§9 model calculation](https://arxiv.org/pdf/2610.41356v1#page=47) already uses signed shifts and local series. A fixed log-power error does not itself justify indefinitely many backward pruning steps. The argument worth emphasizing here is the combination of a much smaller unstructured error with an explicitly arithmetic exceptional set that every parent can afford to discard. Isolating exceptional zeros has substantial precedent, including [Ford and coauthors, §7](https://arxiv.org/pdf/1412.5029#page=32). I found no direct statement of the two audited conclusions in the comparisons I checked. This is limited evidence of novelty. A search cannot establish priority, and the signed-model argument alone does not produce the exponent 0.385.

[The companion program](uniformity_check.py) counts roots directly, inverts the divisor sum to compute exact kernels and compares their averages to the predicted local laws. Run it with Python 3.10 or later and assertions enabled. The run passed 157,681 unit means including real twists, 48,960 progression means, 306 complete-period cross terms and 200 Euler coefficients. These are finite consistency tests. They cannot certify any asymptotic estimate.

## 8. Optional refinements for separate review

These proposals go beyond the drafts. Each assumes the original analytic inputs and the uniform endpoint bound. Neither is needed to retain the original branching rate.

### Keep the original exceptional rate

For $B=e^T$ as before, choose $m=\lceil T\rceil$, $W=L$. Define
$$
 Z(h)=\sum_{W<\ell\le B}\frac{(-h/\ell)}{\ell-1}.
$$
Average over the same shifts as in §5. Expand the $2m$-th moment. A product of primes that is not square has mean zero over a full period, and every period is at most $B^{2m}=\exp(O(T^2))$. The total absolute weight of all the tuples is at most $(\sum_{\ell\le B,\ \ell>2}1/(\ell-1))^{2m}=X^{o(1)}$. Thus incomplete periods cost $X^{-1+o(1)}$. A square product admits a pairing of positions with equal primes. Summing over every pairing only increases the upper bound on these nonnegative contributions. Hence
$$
 \mathbb E_h |Z(h)|^{2m}
 \le (2m-1)!!\left(\sum_{\ell>W}\frac1{(\ell-1)^2}\right)^m+X^{-1+o(1)}
 \le \left(\frac{C m}{W}\right)^m + X^{-1+o(1)}.
$$
As $m/W\to0$, the fraction with $|Z(h)|>1$ is $O(e^{-T})$. The log of the corresponding product is $-Z(h)+O(1/W)$, and the log tail beyond $B$ is already controlled in §5. Mertens through $W$ now gives $S(h)\gg1/\log W$ outside the enlarged unstructured exception. The analogous upper bound is $O(\log W)$.

One can therefore try retaining $\lfloor c'X/(L\log L)\rfloor$ children per rule at each level, for sufficiently small fixed $c'>0$. The obstruction cost is still negligible, and the pruning loss $O(L\log L)$ fits under the proved $O(L^2)$ budget. This strengthens the original rate while keeping the special stretched-exponential exception for the square-gap rule alone.

### Keep every fixed log-power saving on exceptions

For the generic chain theorem take instead
$$
 T(L)=64(\log L)^2,\qquad B=e^{T(L)},\qquad D=e^{40T(L)},\qquad
 W=(\log L)^3,\qquad m=\lceil T(L)\rceil.
$$
Here $T/\log L\to\infty$, $T^2=o(L)$ and $m/W\to0$. These are enough for the uniform estimates above. In particular the transfer errors and $D^{5/2}e^{-c\sqrt L}$ are negligible, the principal series comparison costs at most $O(e^{-T/2})$ in exceptional fraction after Chebyshev, and the extra moment costs $O(e^{-T})$. The exceptional conductor is still treated separately with all fixed log savings.

Take the inductive target $\exp(-T(L)/4)$ for the discarded nonobstructed fraction. The next logarithmic scale is at least $1.9L$, even for the linked rows. The ratio for the propagated term in the original recurrence is at most
$$
 C L^2 \exp\big(-(T(1.9L)-T(L))/4\big)
 \ll L^{2-32\log(1.9)}=o(1).
$$
The local term $O(e^{-T/2})$ is smaller than the target as well. Since $\log W=3\log\log L$, this choice suggests branching of order
$$
 \frac{X}{\log X\,\log\log\log X}.
$$
The target is smaller than every fixed negative power of $\log X$. This second choice weakens the exceptional rate for the special square-gap corollary. For that stronger rate retain the preceding choice of parameters.
