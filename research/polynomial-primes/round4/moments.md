# Cancellation through the full divisor range on averaging rows

**Research deduction for review.** I obtain the predicted first moment of Sun's prime pairs and of the actual signed middle-factor weights, with the entire interval of offsets. The key input is the pair of estimates in [Grimmelt, Merikoski, Pandey and Pascadi, *Primes and the Möbius function over quadratic polynomials*, v1, October 2026, Propositions 2.2 and 2.4](https://arxiv.org/pdf/2610.41356v1#page=5), abbreviated GMPP. I use those propositions as stated. I have not independently verified their proofs. The result below is a deduction using those inputs, with no zero-free hypothesis Z. It is a **signed average**. The [proportion argument](proportion.md) turns the first moment into an upper bound below 0.085 on a fixed positive proportion of rows. Neither argument controls the worst row.

## 1. Result

Write $L=\log X$, let $1\le a<b\le2$, $aX\le n<bX$, and let $w$ be a fixed continuous function on $[a,b]$. Use $1\le k<n$, $p=n+k$, $q=n+k^2$, and require $p$ prime. Define
$$
 C=2\prod_{\ell>2,\ \ell\ {\rm prime}}\left(1+\frac1{(\ell-1)^2}\right).
$$
If $P(n)$ counts the offsets with $q$ prime, the claim is
$$
 \sum_n w(n/X)P(n)
 =\frac{C}{2L^2}\sum_n w(n/X)n + o(X^2/L^2).                       \tag{1}
$$
For example, the unweighted main term on $[X,2X)$ is $3CX^2/(4L^2)$. More generally a fixed Jordan-measurable region in $(n/X,k/X)$ inside $1\le n/X\le2$, $0\le k/X\le n/X$ has main term $CX^2/(2L^2)$ times its area.

Use the [cutoff profile](../round3/profile.md) notation, so $M(n)=nV_n(n^{1/8})/\log n$, $1\le U\le8$, $A_n(U)$ is the actual normalized sum, $B_n(U)$ the ordinary-integer reference. Then
$$
 \sup_{1\le U\le8}
 \left|\sum_n w(n/X)M(n)\big(A_n(U)-B_n(U)\big)\right|=o(X^2/L^2).  \tag{2}
$$
The absolute value is **outside** the sum. In particular the estimate also applies to the difference of any two cutoffs. With $w=1$ or $w(t)=1/t$, the corresponding weighted mean discrepancy tends to zero.

There is a uniform version. For any fixed $B>0$ we can restrict $n$ in (1) and (2) to any interval $J\subset[X,2X]$ of length at least $X/L^B$, with error $o(X|J|/L^2)$ and a fixed continuous $w$ on $[1,2]$. The proof is in §6.1.

Here is the stronger counting statement used for both assertions. Keep $P^-(q)\ge n^{1/8}$. For a squarefree $q$ with $j$ prime factors let $s_i=\log p_i/\log q$ be the logarithmic sizes of these factors. For any bounded symmetric continuous test $\Phi_j$ on the simplex use
$$
 \mathcal H(\Phi)=
 \sum_{j=1}^{16}\frac1{j!}
 \int_{\substack{s_i\ge1/16\\\sum s_i=1}}
 \Phi_j(s)\,\frac{ds_1\cdots ds_{j-1}}{s_1\cdots s_j}.
                                                                    \tag{3}
$$
The $j=1$ term is $\Phi_1(1)$. The $j=16$ simplex has zero volume. For the sum over rough $q$ with these tests, multiply the main term in (1) or its area version by $\mathcal H(\Phi)$. The same holds for tests continuous except on a null set for this measure. At the prime atom use the actual value. Repeated prime factors cost $o(X^2/L^2)$.

The reason the average is tractable is the change of variables
$$
 p=n+k,\qquad q=p+k(k-1),\qquad 4q=(2k-1)^2+h,\qquad h=4p-1.          \tag{4}
$$
We can impose primality of the **linear** value entirely through the shift weight. A prescribed row would force $p-k=n$ as well. That restriction is lost on passing to the average. GMPP's prime theorem alone does not apply to (4), since its prime would be $4q$. We use the underlying estimates and handle the factor 4 separately.

## 2. Localizing and setting up the comparison

Work first with $p/X$ in a fixed interval $I$, and a fixed smooth nonnegative $f$ compactly supported in $(1/2,1)$ evaluated at $(2k-1)^2/Y$, where $Y=cX^2$ for fixed $c>0$. Use only boxes with closure inside $1<(p-k)/X<2$, $0<k<p-k$ for all sufficiently large $X$. Write $I_f=\int_0^\infty f(t^2)\,dt$. The weighted number of possible offsets in the box is $\sqrt Y I_f/2+O(1)$ per $p$.

For a supplementary residue result in §7, allow a fixed odd squarefree modulus $D$ and fixed classes $p\equiv b_1$, $q\equiv b_2\bmod D$ with
$$
 (b_1b_2,D)=1,\qquad 4b_2\equiv4b_1-1\bmod D.
$$
Use $D=1$ throughout for (1)–(3). The extra condition on an actual square in (4) is $2k-1\equiv0\bmod D$.

Fix $0<\delta<1/500$, put $\eta=\delta/10$, $R=Y^{\eta/100}$, and let $H=\lceil 17X\rceil$. Let $\gamma_h$ indicate exactly the shifts from primes $p/X\in I$ in the indicated class. Thus $h\le H$, $h\equiv3\bmod8$. For $e_r(t)=\exp(2\pi i t/r)$ put
$$
 G(u,r)=\sum_{v\bmod r}e_r(uv^2),\qquad
 K_r(t)=\frac1r\sum_{u\bmod r}^{*}G(u,r)e_r(-ut).
$$
The star denotes units. Orthogonality gives
$$
 \sum_{r\mid m}K_r(t)=\#\{v\bmod m:v^2\equiv t\bmod m\}.            \tag{5}
$$
Consequently $K_r(t)$ is multiplicative in $r$, and for odd squarefree $r$ it equals the Jacobi symbol $(t/r)$. For $t\equiv1\bmod8$ the values at $r=1,2,4,8$ are $1,0,1,2$, and at larger powers of 2 they vanish. Indeed an odd square is 1 modulo 8 and every such residue has four roots at each higher power, by pairing the roots modulo $2^j$ under addition of $2^{j-1}$ before lifting.

Use the [GMPP major arc model, Definition 1](https://arxiv.org/pdf/2610.41356v1#page=5)
$$
 \sigma_1(t)= f(t/Y)\mathbf1_{t=\square},\qquad
 \sigma_0(t)=\frac{f(t/Y)}{2\sqrt t}\sum_{r\le R}K_r(t)
$$
on the positive support, zero elsewhere. Write $a_m=\sum_h\gamma_h\sigma_1(m-h)$ and $b_m=\sum_h\gamma_h\sigma_0(m-h)$. The GMPP difference is $a_m-b_m$. Our sequences are
$$
 A_q=\mathbf1_{q\ {\rm odd},\ q\equiv b_2\bmod D}\,a_{4q},\qquad
 B_q=\mathbf1_{q\ {\rm odd},\ q\equiv b_2\bmod D}\,b_{4q}.
$$
The square in $A$ gives a unique positive odd $2k-1$ for each $p,q$ and $q$ is automatically odd. Both sequences have $Y/8\le q\le(Y+H)/4$. In particular $A_q\ll_c1$ since the interval of possible $p$ has length $O(X)$ and the consecutive odd squares here are spaced $\gg_c X$. Repeated prime factors $\ell\ge Y^{1/20}$ therefore cost $O_c(Y\sum_{\ell\ge Y^{1/20}}\ell^{-2})$ in $A$. For $B$ one has $|B_q|\ll_c R^{3/2}$ by $|G(u,r)|\le\sqrt{2r}$ for $(u,r)=1$ (square the sum and shift one variable). This also makes the repeated-factor cost negligible.

## 3. The three comparisons actually used

Call an error negligible here if it is $O(Y^{1-\epsilon})$ for some $\epsilon>0$ depending on $\delta$. All divisor weights below are bounded by fixed divisor powers, hence $Y^{o(1)}$. GMPP's scale is $Y$ and $H=Y^{1/2-\nu}$ with $\nu=O(1/\log Y)$, possibly negative. Their [Propositions 2.2 and 2.4, pp. 5–6](https://arxiv.org/pdf/2610.41356v1#page=5) explicitly allow $H\le Y^{1/2+o(1)}$, with $\nu\le1/6-2\eta$ in Proposition 2.4. We use neither their Theorem 1.1 for positive $\nu$ nor their Type I$_2$ input. In the following ranges all exponent inequalities have fixed slack.

### 3.1. Small divisors

For odd squarefree $d\le Y^{1/2-\delta/2}$ with $(d,D)=1$ we have
$$
 \sum_{d}\left|\sum_{d\mid q}(A_q-B_q)\right|\ll Y^{1-\epsilon}.    \tag{6}
$$
Here and below $\sum_{d\mid q}$ with $d$ fixed sums over $q$, and $s\sim T$ denotes a dyadic interval of scale $T$. We give a direct variant of [GMPP §4](https://arxiv.org/pdf/2610.41356v1#page=12). For each $h$ in the support of $\gamma$, the actual count by summing positive odd roots in classes modulo $2Dd$ is
$$
 \frac{\sqrt Y I_f}{2Dd}\sum_{s\mid d}K_s(-h)+O_f(2^{\omega(d)}).
$$
Indeed the root is zero modulo $D$ and its square is $-h\bmod d$. For the model $t=4q-h$ is in a single class modulo $8Dd$, equal to 1 modulo 8, zero modulo $D$, and $-h$ modulo $d$. Completing the progression gives
$$
 \frac{\sqrt Y I_f}{8Dd}
 \sum_{j=0}^3 c_j\sum_{\substack{s\mid d\\2^js\le R}}K_s(-h)
 +O(Y^{-100}),\qquad (c_0,c_1,c_2,c_3)=(1,0,1,2).               \tag{7}
$$
Only $r\mid 8Dd$ gives a zero frequency. Any odd prime of $D$ dividing $r$ kills that term by $K_\ell(0)=0$. More explicitly, split the progression into classes modulo $[8Dd,r]$ and apply smooth Poisson summation to $f(t/Y)/(2\sqrt t)$. The integral is $\sqrt Y I_f$. The sum over nonzero frequencies is smaller than any power of $Y^{-1}$ after summing all classes and $r$, since $[8Dd,r]\ll_D dR<Y^{0.8}$ here and also in §3.2.

The remaining tail has $s>R/8$. For $s$ odd and squarefree, Cauchy–Schwarz on the reduced Fourier coefficients of $K_s$ and the [additive large sieve, Theorem 1](https://www.renyi.hu/~gharcos/large_sieve.pdf#page=1) give
$$
 \sum_{s\sim T}^{\rm sf,odd}\left|\sum_h\gamma_hK_s(-h)\right|^2
 \ll(H+T^2)H.
$$
The squared norm of the coefficients at each $s$ is at most 2 by the Gauss bound. After summing over multiples $d$ and allowing divisor weights, the cost per dyadic block is at most
$$
 Y^{o(1)}\sqrt Y\sum_{s\sim T}^{\rm sf,odd}
   \frac1s\left|\sum_h\gamma_hK_s(-h)\right|
 \ll Y^{o(1)}\sqrt Y\left(H/\sqrt T+\sqrt{HT}\right).
$$
This saves a power for $R/16<T\le Y^{1/2-\delta/2}$. The rounding errors in the actual count also save a power. This proves (6).

### 3.2. Products of two prescribed divisors, $D=1$

For odd squarefree, coprime $d_1\sim D_1$, $d_2\sim D_2$ and independent divisor weights $\alpha,\beta$ we claim a negligible bound for
$$
 \sum_{d_1,d_2}\alpha_{d_1}\beta_{d_2}
              \sum_{d_1d_2\mid q}(A_q-B_q),
 \qquad D_1\le Y^{0.39},\quad D_2\le Y^{0.34}.                     \tag{8}
$$
Constants in dyadic ranges can be absorbed. Put $d=d_1d_2$. For the actual count,
$$
 \sum_{d\mid q} A_q=\sum_{2d\mid m}a_m.
$$
Indeed $m=r^2+h$ even forces $r$ odd, hence $m\equiv4\bmod8$. The right side thus only counts $m=4q$ with $q$ odd. Now $2d_1,d_2$ are squarefree and coprime. GMPP Proposition 2.2 applied to these variables replaces $a_m$ by $b_m$ with total error $\ll Y^{1+o(1)}R^{-1/2}$. The conditions are $2D_1\le Y^{1/2-\nu-\eta}$, $D_2\le Y^{3/8-3\nu/4-\eta}$, and $(2D_1)^{5/2}D_2^3\le Y^{2-\eta}$, since $2.5(0.39)+3(0.34)=1.995$.

The model requires a correction. At $2d\mid m$ its completed main term for each $h$ is $\sqrt Y I_f/(2d)$ times $\sum_{s\mid d,\ s\le R} K_s(-h)$, by $K_2=0$. For the required $B$ it is (7) with $D=1$. These agree termwise for $s\le R/8$. The difference is covered by the tail argument of §3.1 for $R/8<s\le R$, since each $d$ has only $Y^{o(1)}$ decompositions and $d\ll Y^{0.73}$. This proves (8) without putting a factor 4 in a squarefree modulus.

### 3.3. A bilinear sum with both factors weighted

Set
$$
 V=Y^{\delta/4},\quad Z=Y^{1/4-\delta},\quad U_0=Y^{1/2-\delta}.
$$
For arbitrary independent divisor weights on $u,v$, the former supported on squarefree $V\le u\le VZ$, we have
$$
 \sum_{u,v}\beta_u\alpha_v(A_{uv}-B_{uv})\ll Y^{1-\epsilon}.        \tag{9}
$$
Separate oddness and the fixed classes modulo $D$ by splitting $u,v$ into their residue classes modulo $2D$. Set $m=4v$ and absorb $4\mid m$ in the large-variable coefficient. Partition $m$ dyadically, $m\sim M_0$, and set $N=Y/M_0$. The support gives $N\asymp u$. In particular $Y^{\nu+\eta}<N<Y^{1/4-\nu/2-\eta}$. GMPP Proposition 2.4 gives $\ll Y^{1+o(1)}R^{-1/4}$ per block. Only the small variable needs to be squarefree. This is where the larger factor can still carry its sign or its exact prime-factor pattern.

## 4. Main terms of the model

We evaluate $B$ directly. There is no use of a pointwise sign for $\sigma_0$. Let $\lambda_q$ count ordered factorizations $q=p_1\cdots p_j$ for a fixed $j$ with primes $p_i$ and logarithms $\log p_i/\log Y$ in specified intervals above $1/20$. One may also give each tuple a fixed bounded multiplier constant on boxes. Write $\mathcal J$ for the corresponding integral with density $ds_1\cdots ds_{j-1}/(s_1\cdots s_j)$ on $\sum s_i=1$. For labelled tuples there is no $1/j!$. In the case $j=1$ use the full prime count or an interval containing 1 in its interior. Put
$$
 C_D=\frac{C}{\varphi(D)^2\prod_{\ell\mid D}(1+(\ell-1)^{-2})},
 \qquad Q_D=\frac{C_D |I| X}{L}\frac{\sqrt Y I_f}{2\log Y}.
$$
Then
$$
 \sum_q\lambda_q B_q= Q_D\,\mathcal J+o(Y/L^2).                     \tag{10}
$$

First replace $f((4q-h)/Y)/(2\sqrt{4q-h})$ by $F(q)=f(4q/Y)/(4\sqrt q)$. This costs $O(XH R^{3/2}/\sqrt Y)$ since the derivative in the argument of the original weight is $O_f(Y^{-3/2})$. On each dyadic range $T<r\le 2T$ above $L^{20}$, separate $\gamma_h$ and the $q$ sequence in the expansion of $K_r$. Cauchy–Schwarz and the additive large sieve give
$$
 \ll T^{-1/2} \big((H+T^2)H\big)^{1/2}
              \big((Y+T^2)\sum_q |\lambda_q F(q)|^2\big)^{1/2}
 \ll T^{-1/2}X\sqrt Y .
$$
The fixed residue indicators are included in the sequences. Frequencies $4u/r$ have multiplicity at most 4 and their distinct reductions have spacing $\gg T^{-2}$. The tuple counts are bounded by a fixed constant and $R^2=o(X)$. This proves that all these ranges cost $o(Y/L^2)$.

For $r\le L^{20}$ use Siegel–Walfisz in reduced classes modulo $[r,D]$ for $p$ and one prime factor of $q$, as in [GMPP §9.1](https://arxiv.org/pdf/2610.41356v1#page=47). For clarity, after fixing the other factors with product $t$, the last prime has size $\asymp Y/t$ and lower bound $Y^{1/20}$ on a contributing interval. Each error after partial summation against $F$ is $\ll_A \sqrt Y/(t L^A)$ for any $A$. The sums of $1/t$ are bounded by Mertens on fixed exponent ranges. There are only polynomially many in $L$ residue and frequency choices. All factors are units for these moduli. Thus $p,q$ are averaged as independent units, subject to their fixed classes at $D$, with a density $1/\varphi(D)$ for each. The $p$ integral contributes $(1+o(1))|I|X/L$. The common unconditioned integral for the $q$ sum contributes
$$
 \frac{\sqrt Y I_f}{4\log Y}\big(\mathcal J+o(1)\big).
$$
Indeed $\int F(v)dv=\sqrt Y I_f/4$ and in the last-prime integral $\log(v/t)/\log Y=1-\log t/\log Y+O(1/L)$. The other primes have reciprocal measures converging to $ds_i/s_i$. Interval boundaries of positive codimension have zero limiting measure. The common integrals can be retained until after summation of the local coefficients, so no rate in this last convergence is required.

For an odd prime $\ell\nmid D$, the mean number of roots of $r_0^2=1+4(q-p)\bmod\ell$ over units $p,q$ equals $1+1/(\ell-1)^2$. The two residues $r_0=\pm1$ each allow $\ell-1$ pairs and every other $r_0$ allows $\ell-2$. For $\ell\mid D$ the fixed classes force the right side to zero modulo $\ell$, giving mean 1. In either case the mean is unchanged at all higher powers. Indeed fix a solution triple modulo $\ell^j$. Each of the $\ell$ lifts of $p$ and $\ell$ lifts of $r_0$ determines exactly one lift of $q$ modulo $\ell^{j+1}$ since 4 is invertible. The count of unit pairs in the denominator also multiplies by $\ell^2$, as $D$ is squarefree. At 2 the right side is 1 modulo 8. By (5) the sum of the means of $K_r$ over the powers of 2 is 4, and all odd-prime contributions above the first power vanish. These means are multiplicative by the Chinese remainder theorem, with absolutely summable series. Thus summing them gives
$$
 4\prod_{\ell>2,\ \ell\nmid D}(1+(\ell-1)^{-2})=2\varphi(D)^2 C_D .
$$
This proves (10), including the factor from division by 4. It also applies to rough numbers and rough numbers with one or two prescribed prime factors by expanding the remaining rough part into a bounded number of primes and dividing by the factorial of the number of unmarked factors. The support excludes an empty remaining product in the applications below. Repetitions are negligible as in §2.

## 5. Recovering the intermediate factors and their signs

We first give the sieve transfer used for large factors. Let $\rho(v,Z)$ indicate no prime below $Z$ divides $v$. We can replace $A$ by $B$ at negligible total error in both sums
$$
 \sum_v A_v\rho(v,Z),\qquad
 \sum_{Z\le l\le U_0,\ l\ {\rm prime}}\alpha_l\sum_v A_{lv}\rho(v,Z),   \tag{11}
$$
and, for $D=1$,
$$
 \sum_{\substack{l_1,l_2\ {\rm distinct\ primes}\\ Z\le l_1\le Y^{0.38},\ Z\le l_2\le Y^{0.34}}}
 \alpha_{l_1}\beta_{l_2}\sum_v A_{l_1l_2v}\rho(v,Z).               \tag{12}
$$
All prescribed coefficients are bounded and independent on their respective variables.

To see this, expand $\rho$ by inclusion-exclusion over squarefree $d\mid v$ made from primes below $Z$, omitting primes dividing $2D$ by the support. For $d\le V$ use (6) at level at most $U_0V=Y^{1/2-3\delta/4}$ for (11). For (12) use (8) with $d_1=l_1d$, $d_2=l_2$. The small primes recover $d$ uniquely, giving independent weights. The dyadic ranges fit with slack. If $d>V$, take the shortest prefix $u$ of its prime factors in increasing order with product $>V$. Thus $V<u\le VZ$ and $u/P^+(u)\le V$ with $P^+$ the largest prime factor. The rest $d'$ satisfies $P^-(d')>P^+(u)$, using $P^-(1)=+\infty$. This is the only cross-condition on $u$ and the remaining variables. It separates at logarithmic cost by the finite Fourier series of the indicator of a positive integer difference on a cyclic group of order greater than $4Y$ and $O(Y)$, using a sentinel $\lfloor Y\rfloor+1$ at infinity. The sum of absolute normalized coefficients is $O(\log Y)$ by the geometric series. Put all remaining variables, including the unmarked quotient, in the large coefficient of (9). The multiplicities are divisor bounded. This proves (11)–(12) by the mechanism of [GMPP Lemmas 9.3–9.4](https://arxiv.org/pdf/2610.41356v1#page=49).

We now establish the full factor distribution for $D=1$. Use logarithms relative to $\log Y$ for the moment. The following bounds for narrow bands concern **only the actual sequence**.

* For $P^-(q)\ge Z$, a prime divisor with logarithmic size in $[1/4-\delta,1/4+3\delta]$ or $[1/2-\delta,1/2]$ costs $O((\delta+1/L)Y/L^2)$ in our box. Indeed $q=n+k^2$, $p=n+k$ and $Z>n^{1/8}$. In the first band such a divisor is below $n$. In the second band count the smaller of the divisor and its complement, between $Y^{1/2-\delta}/8$ and $\sqrt q<n$. Apply the [uniform dyadic divisor bound, equation (1)](../round2/parity.md) to divisors at most $n$. The base change to $\log n$ doubles the exponents up to $O_c(1/L)$. Summing $M(n)$ costs $O(X^2/L^2)$ by [the independent local product mean](proportion.md). All constants here are independent of small fixed $\delta$.
* On this support a product with four prime factors has all four in the first band since $q<Y$. A fifth is impossible. The same bands have ordinary limiting mass $O(\delta)$ for the affected tuples, by bounded simplex density there.

We apply the sieve comparisons and these bounds to each possible number of factors.

**At least one smaller prime.** For prescribed logarithmic boxes of prime factors all at least $Y^{1/20}$, with at least one labelled factor below $Z$, place such a factor in the small variable of (9) and the product of all other factors in the large variable. This compares the ordered tuple count to (10). Split boxes at $Z$ first and choose the first eligible label, with no overcount in the partition. Thus all these patterns have the ordinary measure. The argument keeps both signs of any bounded combination of boxes.

**Three primes all at least $Z$.** Write their sizes $s\le t\le 1-s-t+O(1/L)$. Use (12) on rectangular cells of the region
$$
 1/4-\delta\le s\le t,\qquad s+2t\le1 .
$$
The marked primes correspond to $l_2$ of size $s$ and $l_1$ of size $t$. Here $s\le1/3$, $t\le3/8+\delta/2$, so small cells meeting the region fit the limits in (12). The remaining rough factor exceeds 1. If composite the entire product has four factors, costing $O(\delta)+o(1)$ in units $Y/L^2$ by the first band bound. For the model its integral also costs $O(\delta)$ by (10). On cells strictly inside the inequalities, a prime remainder is the largest prime, so the marked pair is unique. Boundary cells can be bounded by their full positive **actual** counts from (12) and (10). The extra ordinary triple mass tends to zero with the mesh, since the lines $s=t$ and $s+2t=1$ have zero area. All quadruple contributions across a disjoint grid have bounded total multiplicity, at most 12. This proves the triple law up to $O(\delta)$ in the limit, also with any bounded continuous symmetric test, by integrating its values at $(s,t,1-s-t)$.

**Two primes all at least $Z$.** For any interval of sizes below $1/2-\delta$ use the second sum in (11) and subtract the triple contribution just obtained, counting all marked factors in that interval. The multiplicity is a bounded sum of interval tests on the three coordinates, handled by the same grid. Four factors again cost $O(\delta)$. A semiprime has at most one marked prime here since $U_0^2<Y/8$. The possible missing smaller prime above $U_0$ costs $O(\delta)$ in the limit by the second band bound. For a continuous symmetric test one can weight the marked prime of size $s$ by $\Phi_2(s,1-s)$ using step functions. The triple subtraction then uses the same bounded weights, so the errors from the discarded bands remain $O_\Phi(\delta)$ after summing cells.

**Primes.** Subtract the preceding two counts and the negligible four-factor band from the first sum in (11). This leaves (10) for primes, up to $O(\delta)$ in units $Y/L^2$ in the limit. The prime mass in that formula is 1.

These comparisons determine the measure for all prime factors above any fixed exponent strictly between $1/20$ and $1/4-\delta$. The mesh tends to zero after $X\to\infty$, then $\delta\downarrow0$. The errors from the two narrow bands have constants independent of the mesh because every marked multiplicity is bounded. All uses of upper and lower approximations have been on $A$, after evaluating the corresponding finite list of model sums. Thus no positivity of $B$ is needed. Since $q\asymp_c Y$ and $n\asymp X$, changing to sizes relative to $\log q$ and the moving cutoff $n^{1/8}$ now costs $o(Y/L^2)$ by bracketing near $1/16$ in the limiting measure. Dividing ordered counts by $j!$ gives (3).

## 6. The row average and the cutoff discrepancy

In the localized result the archimedean factor is $|I|X\sqrt Y I_f/2$, which is the area in the $(p,k)$ variables to leading order. The map $(n,k)\mapsto(p,k)$ has Jacobian 1. Finite step approximation in $p/X$ and smooth approximation in $(2k-1)^2/Y$ exhaust interior rectangles with $k/X$ bounded away from zero. The latter approximation follows by partitioning the offset interval into pieces with ratio of endpoints less than $\sqrt2$, choosing $c$ on each piece, and using smooth majorants and minorants. Positivity for these approximations follows from the actual count without a sign.

For completeness, the edges cost arbitrarily little. For fixed $\epsilon>0$ a subinterval of offsets of length $\le\epsilon X$ contributes $O(\epsilon M(n))+o(M(n))$ per row to the rough count. Use [the elementary upper sieve, (2) in the divisor argument](../round2/parity.md) on $k$ with forbidden residues from $(n+k)(n+k^2)$, at the small fixed power cutoff there. Its main term is $\ll\epsilon X V_n(n^{1/8})/L$ and the total rounding error is $O(X^{1/10})$ by the stated level and the bound of three forbidden classes. This handles $k/X$ near zero and the sloping boundary. The full row costs $O(M(n))$. The [local mean on macroscopic intervals](proportion.md) then handles rows near either endpoint of $n/X$. Interior bounded tests and regions with boundary of area zero follow by rectangle approximation, first for positive counts and then by linearity. This proves (1) and (3).

For the signed test on a squarefree rough output define $s_J=\sum_{i\in J}s_i$. Each subset $J$ with $0<s_J\le U/16$ contributes
$$
 -\big((-1)^{|J|}(1-s_J)+(-1)^{j-|J|}s_J\big).
$$
This is exactly the limiting term in $T_U$ of [the cutoff profile](../round3/profile.md). The varying factor $\log q/(2\log n)$ tends to 1 on the localized boxes, where also $q>n^2/(\log n)^{10}$. In the edge estimates the bounded number of terms on a rough output is harmless. The atom $j=1$ contributes zero. All proper nonempty subset sums for $j\ge2$ have atomless distributions, so the convergence for the signed sum is uniform in $1\le U\le8$. To see this, enclose each moving threshold between fixed grid points and bound the variation by the **positive** count of subsets in that grid band, then refine the grid.

For ordinary integers through $n^2$ the same simplex measure arises with factor $n^2/(2\log n)$, by the last-prime integration of §4 without the model and with the upper end at $n^2$. Equivalently one may first restrict to $[c' n^2,n^2]$ and let $c'\downarrow0$, since rough integers below $c'n^2$ cost $O(c'n^2/\log n)$ for fixed $c'>0$. By Mertens the resulting normalized mass is $e^\gamma\mathcal H(\Phi)/16$. On the actual rows the same conversion follows from
$$
 \sum_n w(n/X) M(n)
 = \frac{8 e^{-\gamma} C}{L^2}\sum_n w(n/X)n+o(X^2/L^2)
$$
by the [local product calculation](proportion.md). Hence the two normalized signed masses agree in the first moment, which proves (2). This includes all middle factorizations without taking absolute values of their individual errors.

### 6.1. Uniformity in intervals of length at least $X/L^B$

The same local product mean holds uniformly in any $J\subset[X,2X]$ with $|J|\ge X/L^B$. In [the complete-period argument](proportion.md) the initial incomplete periods now cost $X^{o(1)}/|J|$, and the tail mean-square error from incomplete pairs is $O(X^{1/4}/|J|)$. These still save powers. The moment bounds also hold on intervals of any fixed positive fraction of $J$ by increasing $B$. Write $T_J=X|J|/L^2$.

Fix a small $\epsilon>0$. The offset estimate in §6 removes $k<\epsilon X$ and $k>n-\epsilon X$ at total cost $O(\epsilon T_J)+o(T_J)$. In the remaining region of $(p,k)$ use grid squares of side $h_0=X/L^{B+2}$ completely inside the strip $p-k\in J$ and the offset constraints. Trim by $2h_0$ at all boundaries to keep enlarged supports inside the domain. The uncovered set lies within $O(h_0)$ of its straight edges. For the two row boundaries use the local product mean at length $\asymp h_0$. For the other edges use the offset interval sieve. Both errors are $o(T_J)$. Take the $p$ interval in each square unchanged. Enclose the $k$ indicator between smooth functions taking values in $[0,1]$ with transitions of width $h_0/L$. Use a common scale $Y=cX^2$ within each of finitely many fixed overlapping offset bands covering $\epsilon X\le k\le2X$ so that the enlarged square fits $1/2<(2k-1)^2/Y<1$. The smooth functions in this last variable have derivatives of order $j$ bounded by $O_{\epsilon,j}(L^{(B+3)j})$. This is allowed by [GMPP §2.1](https://arxiv.org/pdf/2610.41356v1#page=4). The enlarged squares have bounded overlap.

Here are the required error estimates before summing the squares.

* In §§2–3 and the sieve transfer (11)–(12), extra powers of $L$ are absorbed by the power savings for fixed $\delta$. In §4 take the medium-frequency cutoff $L^{K}$ with $K$ as large as necessary. For any fixed $A>0$ all large-sieve and Siegel–Walfisz errors can thus be made $O_A(Y/L^A)$ per square. The initial replacement of the smooth weight also retains a power saving.
* The main term of (10) is now $Q_D(\mathcal J+o(1))$, in addition to the preceding additive errors. The $o(1)$ is uniform for any fixed list of exponent boxes. Indeed the $p$ integral still has relative error $O(1/L)$ when using $1/L$ for its density. In the $q$ integral the factor $\int F$ is retained. Away from the fixed last-prime boundaries, the logarithm approximation is uniform. A boundary band of fixed width is bounded by its reciprocal-prime mass times $O(\int F/\log Y)$, by integrating the nonnegative smooth function over its whole support. Let the band width decrease after taking the limit. The finitely many possible $c$ cause no loss.
* Sum the narrow-band errors of §5 **before** bounding them on actual rows. Each pair occurs in boundedly many enlarged squares, the possible $c$ form a fixed finite set, and every relevant divisor on that row lies in one of two exponent bands of width $O_\epsilon(\delta+1/L)$ in base $n$. The dyadic divisor estimate and the local product mean give a total $O_{\epsilon}((\delta+1/L)T_J)$. For the model the band errors multiply $Q_D$, whose sum over all squares is $O(T_J)$.

There are only $O(L^{2B+4})$ squares. Take $A>3B+8$. The relative smoothing cost in total area is $O(1/L)$. Sum the preceding estimates for a fixed exponent grid, then refine that grid, let $\delta\downarrow0$ and finally $\epsilon\downarrow0$. Uniform continuity lets us freeze $w((p-k)/X)$ on each square. All signed tests can first be treated by their positive and negative parts on actual tuples. The subset-sum grid in §6 works unchanged. This establishes the stated uniform version.

## 7. A lower bound in some fixed congruence classes

Let $D$ be fixed, odd and squarefree. Fix $a_0\bmod D$ with $((2a_0+1)(4a_0+1),D)=1$. Require
$$
 n\equiv a_0\bmod D,\qquad 2k\equiv1\bmod D.
$$
In (4) this is exactly the pair of unit classes $b_1=a_0+1/2$, $b_2=a_0+1/4$ modulo $D$, since $D$ is squarefree. The aggregate number of simultaneous prime pairs in any fixed positive-area region as in (1) with these conditions is at least
$$
 (2/3-o(1))\, C_D\,\mathrm{area}\,\frac{X^2}{2L^2}.                \tag{13}
$$
This consequence only needs the GMPP Type II estimate and the direct small-divisor calculation.

Indeed take the first quantity in (11) minus the second with unit coefficients. On the actual sequence every rough composite with some prime factor at most $U_0$ has a nonpositive contribution. A rough composite with no such factor must be a semiprime with smaller factor above $U_0$, handled by the same endpoint bound after dropping all residue restrictions. The resulting error is $O(\delta)+o(1)$ in units $Y/L^2$. Evaluate both sums by (10)–(11). In the model, as $\delta\downarrow0$ the semiprimes cancel, the four-prime region vanishes, and the three-prime region loses at most twice its mass since each triple has at most three marked factors. In increasing order of the first two sizes its limiting mass is
$$
 \int_{1/4}^{1/3}\int_s^{(1-s)/2}\frac{dt\,ds}{s\,t(1-s-t)}
 \le 32\cdot\frac1{192}=\frac16 .
$$
The area is that of a triangle and the product of the three coordinates is at least $1/32$ on it, by concavity of the logarithm and inspection of its vertices. This gives the claimed factor $1-2/6$ after exhausting the region from inside. General single residue classes in $k$ need more information, since a test on $(2k-1)^2$ cannot in general distinguish opposite nonzero roots.

## 8. What the average leaves open

The square shift is locked to $p$ and this permits all the primes $p$ in a macroscopic box to enter a common coefficient $\gamma_h$. A row sign depending arbitrarily on $n=p-(1+\sqrt{4q-h})/2$ depends on both the shift and the output. The bilinear estimate (9) gives no such dependence. In particular taking absolute values **inside** (2), or restricting to a proposed exceptional set of rows, requires an additional argument. A first moment can be accurate even with isolated failing rows.

[The finite checks](moments_check.py) test the factor 4, the local constants including powers of 2, the prefix split in the sieve, marked-factor counts and the signed subset identity. They do not certify the analytic estimates.
