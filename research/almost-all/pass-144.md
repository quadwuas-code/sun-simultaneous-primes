# A144: Center the remaining small arcs and bound balanced products on shorter offsets

## A1. Pay the small denominators with the original centering, not a new physical test

Set $f=h1_I$ in [A143](pass-143.md). For the same arc width $Y^{-.988}$ let $\mathfrak A$ be **all** reduced centers $a/q$ with $1\le q\le Y^{.0004}$, including zero, together with their arcs. We obtain
$$
 \boxed{\displaystyle
 \sup_D \mathcal T_D(f_{\mathfrak A})\ll L^{-1}(\log L)^{O(1)},\qquad
 \sum_D\widetilde B_D
   =\sum_D \mathcal T_D(f_{\mathfrak A^c})^4+o(L).}                     \tag{1}
$$
This uses the short-interval prime preprint below. Neither the estimate on the remaining frequencies nor the desired $o(L)$ for the full sum is proved. It remains the same [A125](pass-125.md) grid and [A139](pass-139.md) centering. A143 already handles $q\ge L^{100}$.

### Identify the slowly varying density

For floor $u$ let $w_i(x;u)$ be the density of the $i$-fold additive convolution of $1_{v\ge u}\,dv/v$ divided by $i!$ at $x$. Thus $w_1(x;u)=1/x$ near one. For $y\in I$ put $x=\log y/L$ and
$$
 d(y)=\frac1L\left(\sum_{i=2}^5 w_i(x;.08325)
       -\frac{A}{V_\sigma}\sum_{i=1}^{23} w_i(x;.042)\right).
$$
At $x=1$ the parenthesis vanishes by the simplex definitions in A139. All terms have bounded first derivative near one: for $i>1$ translate by $u$ and scale the remaining simplex by $x-iu>0$. Hence $d$ extended by zero has supremum and total variation $O(L^{-2})$.

Use $H=Y^{.986}$. For each interval $J\subset I$ of length at most $H$, each $q<L^{100}$ and reduced $a/q$,
$$
 \sum_{n\in J}h(n)e(-an/q)
      =\frac{\mu(q)}{\varphi(q)}\int_J d(y)\,dy+O_B(HL^{-B})          \tag{1a}
$$
for every fixed $B$. To check this count labeled prime products above the floor, divided by the order factorial. Repeated factors cost $O(Y^{1-.042+o(1)})$ even on all of $I$, and $24(.042)>1$. Fix all but one prime with product $b$; the last slot is in $J/b$ truncated below at $Y^u$. Its scale $P_0=Y/b\gg Y^{.042}$ and the available padded length $H/b=P_0Y^{-.014}$ is $\gg P_0^{2/3}$ when the slot is nonempty.

On this interval prime counts in each unit class modulo $q$ have main measure $dt/(\varphi(q)\log t)$ with error $O_C((H/b)L^{-C})$ for every fixed $C$. Indeed pad to comparable length even if the cut is tiny. Apply [Teräväinen, Theorem 1.1, v2](https://arxiv.org/pdf/2610.03707v2#page=2) at order two and wheel level $L^{B'}$ with $B'$ fixed sufficiently large after $C$ and $100$. As in [A142](pass-142.md) this pays every modulation, with an ineffective negligible Siegel correction. Use normalized Fourier expansion for the class and an $O(L)$ coefficient envelope for interval cuts. Prime powers cost $O(P_0^{1/2} L^2)$, and the wheel on each unit class gives its length divided by $\varphi(q)$ up to the stated error before removing the log: all primes of $q$ are covered, and adjacent Bonferroni truncations near $(\log L)^2$ on the other primes cost $L^{-C-10}$ in density (increase the saving if needed) and $Y^{o(1)}$ in rounding. Partial summation removes the prime log.

Since $b$ is a unit, summing the last prime classes gives the displayed Ramanujan multiplier, independent of all other slots. Replace those slots successively by $dt/\log t$ without any class, by the same estimate fixing the other prime or continuous slots. The summed error uses only bounded reciprocal masses $\sum_{Y^u\le p\le 2Y}1/p$ and $\int_{Y^u}^{2Y}dt/(t\log t)$ per slot. In the resulting integral use the product $y$ as last variable and $\log_Y t$ for the others; this gives precisely the densities above.

### Control the Fourier error in square mean

Write $\mathcal R(\beta)=\widehat f(a/q+\beta)-(\mu(q)/\varphi(q))\int_I d(y)e(-\beta y)\,dy$. Then
$$
 \int_{|\beta|\le Y^{-.988}}|\mathcal R(\beta)|^2\,d\beta\ll_B YL^{-B}.
$$
Indeed partition $I$ into intervals of lengths in $[H/2,H]$. Subtract from the difference of the two measures its average density on each interval, which is $O_B(L^{-B})$ by (1a). These densities are paid by Plancherel. The residual has a primitive resetting to zero at each endpoint, supported on $I$ and bounded by $O(H)$ by the trivial total variation per block. Its derivative therefore contributes $\ll Y(HY^{-.988})^2$ in the displayed square integral. Assign boundary atoms consistently, for example with right-closed blocks. This avoids losing the power width by a supremum estimate.

The proof of A143, last subsection, now applies to the **error** on the low arcs. In its Plancherel bound the squared input is $O_B(L^{200-B})$ after summing all arcs. Its coefficient supremum and derivative estimates still suffice by the square bound and Cauchy. Thus this part is negligible to every log accuracy, using (1b) there even for $Q=1$ with the trivial group.

### The drift on the actual norm-rough vertices

The residual main projection at $P$ equals
$$
 \left[\int_{|\beta|\le Y^{-.988}}\int_I d(y)e(\beta(P-y))\,dy\,d\beta\right]
 \sum_{q<L^{100}}\frac{\mu(q)c_q(P)}{\varphi(q)}
$$
where $c_q$ denotes the Ramanujan sum. The bracket is $O(L^{-2})$ uniformly by the bounded primitive of the sine kernel and the variation of $d$. The square sum of the second factor over the two **actual** vertex sets is $\ll Y L^{-2}(\log L)^{O(1)}$, extending $P$ by its formula if outside the box. Indeed for each pair $q,q'$ contributing use $m=[q,q']$ and apply the [A139](pass-139.md) upper square to the two norm events away from primes of $m$, imposing units at $m$ on both vertices. Its main density costs $\ll C^{\omega(m)}L^{-2}$ apart from the conditional complete average. Period errors still save a power since $m\le L^{200}$, even with these polylogarithmic weights. The product of two uniform units is uniform. Modulo $p\mid m$, $P=0$ thus has probability $O(1/p)$, and $|c_p(P)|$ is $p-1$ on that event, one otherwise. The conditional expectation of the absolute product is at most $C^{\omega(m)}(q,q')$. Summing with the two totient denominators costs at most $\prod_{p<L^{100}}(1+O(1/p))=(\log L)^{O(1)}$.

The normalized Hilbert-Schmidt upper on the fourth root is consequently $\ll (L^2/\sqrt Y)L^{-2}(\sqrt Y/L)(\log L)^{O(1)}$. This proves the first estimate, then the second by the triangle inequality and A140's uniform bound. No estimate of this size for the complementary projection has been assumed.

## A2. A positive square pays the actual balanced term below the determinant range

Use [A143 (2)](pass-143.md)'s $K=X^\theta$, $1/2<\theta<1$ fixed, $L=\log X$, $\kappa,T,\phi,W$; write $I_\phi=\int W(s)\,ds$. Let $Y=K^2$, $Z=Y^{1/2-\eta}$ with $0<\eta<10^{-4}$ fixed. We use two tests supported on $[Y,5Y]$:
$$
 b_\eta(s)=1_{\{P^-(s)\ge Z\}},\qquad
 b_\eta^*(s)=1_{\{s=ab,\ Z\le a\le b,\ a,b\ \mathrm{prime}\}} .
$$
Let $m\le L^A$ and $t\bmod m$ be legal as in [A140](pass-140.md); put $P=n+k$, $Q=n+k^2$, and $\sum'$ for $k\equiv t\bmod m$. Besides [A141](pass-141.md)'s wheel $C_z$, $z=L^B$, we use a second, nonnegative linear weight inspired by A142's norm squares:
$$
 D=X^{\kappa/4},\quad H_p(v)=\frac{1-p\,1_{p\mid v}}{p-1},
 \quad G=\sum_{d\le D}\frac{\mu^2(d)}{\varphi(d)},\quad
 F_D(v)=G^{-1}\left(\sum_{d\le D}\mu^2(d)\prod_{p\mid d}H_p(v)\right)^2 .
$$
In complete averages the $H_p$ are centered, with second moments $1/(p-1)$ and absolute values at most one. Orthogonality gives $\mathbb E F_D=1$ and $F_D(P)=G$ for primes $P>X$. We have $G\asymp\log D$: the lower follows from squarefree harmonic mass, the upper from $d/\varphi(d)=\sum_{a\mid d}\mu^2(a)/\varphi(a)$ and $\sum_a1/(a\varphi(a))<\infty$.

For either $F=C_z,F_D$, either test $b$ and $0\le\phi\le1$, outside $O(X/L^C)$ starts,
$$
 \boxed{\displaystyle
 \sum'\phi(k/K)F(P)b(Q)=
       2\pi_m(n)S_*(n)(1+O(L^{-1/20}))\sum_s W(s)b(s)+O(KL^{-J}).}   \tag{2}
$$
Here $A,C,J$ are arbitrary fixed positives, $B$ is sufficiently large in terms of the fixed data, and the deletion can cover all indicated legal classes and a fixed log power of smooth tests simultaneously. We use [B140 (A1)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/b57b3074e0d91f02ae7d5929c71eb6ebf3f0c3c8/research/pointwise-sieve/pass-140.md)'s $\pi_m,S_*$ and complete local calculation, **not** its assumption of genuine linear removal. The latter is unnecessary for this upper. In particular
$$
 \sum'\phi(k/K)\Theta(P)b_\eta^*(Q)
   \ll_\theta (\eta+1/L)\,\pi_m(n)S_*(n)\, I_\phi/L+O(K L^{-J}),      \tag{3}
$$
with leading constant independent of fixed $\eta$. This covers the actual composite bill even well below [B139](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/4c30b5580c94317daa511cb742e730e28597bc50/research/pointwise-sieve/pass-139.md)'s determinant range, but with a logarithmic exceptional set.

### Pay the long sum after recombination

Both tests are odd-supported on this shell. We may take $m$ even since for odd $m$ only the lift making $P$ odd contributes, and $\pi_{2m}=\pi_m$. Expand $F(P)=\sum_{d\mid P}\lambda_d$ with squarefree $d\le X^{\kappa/2}$ and $|\lambda_d|\ll L^{O(1)}\tau(d)^{O(1)}$. For $F_D$, before squaring, the coefficient of $1_{a\mid P}$ is
$$
       \mu(a)\frac{a}{\varphi(a)}
             \sum_{\substack{b\le D/a\\(a,b)=1}}\frac{\mu^2(b)}{\varphi(b)}
$$
by expanding the centered factors. There are at most $3^{\omega(d)}$ pairs giving a given squarefree lcm. For $C_z$ truncate inclusion at order $\lfloor L^{.2}\rfloor$. The absolute error summed on the physical support is $\ll K L^{-M}$ per row for every fixed $M$ by the next Bonferroni order: with $j=\lfloor L^{.2}\rfloor+1$ its cost before normalization is at most $K(\sum_{p\le z}1/p)^j/j!+z^j$. This also works inside complete means (without the rounding term). All log losses in the ensuing large-denominator step can be bounded independently of the fixed $B$ for large $X$.

Expand $d\mid P$ and the class in normalized additive characters, and use [A143 (2)](pass-143.md), noting $dm\le X^\kappa$. The sum of absolute coefficients is $\le X^{\kappa/2+o(1)}$. Absorb the $n$ phases in an arbitrary one-bounded mask $\gamma_n$ supported on legal rows. Recombining leaves, up to arbitrary log precision on scale $XK$,
$$
 \sum_{q\le T}\sum_{a\bmod q}^*
   \left(\sum_s W(s)b(s)e_q(-as)\right)
   \left(\sum_n\gamma_n e_q(an)
       \mathbb E_k F(n+k)1_{k\equiv t\bmod m}e_q(ak^2)\right),          \tag{4}
$$
with the wheel still truncated in the complete averages. For $q\asymp U$ the first parentheses have squared sum $\ll K^2$ by the large sieve since $T^2\ll K^2$ and $\sum |W(s)|^2\ll1$.

For the second parentheses [B135 (A3)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/1ff4ebd7f03f03274587599a11cb7cefe9cf3603/research/pointwise-sieve/pass-135.md) applies also to $F_D$. Indeed discard $d$ sharing a prime with $m$ by legality, then group by $v=(q,d)$. The coefficient left after averaging primes outside $q$ is bounded by $\sum_{(q,d)=v} |\lambda_d|v/d\ll L^{O(1)}\tau(q)^{O(1)}$. Thus each term has exactly B140's complete factors. At a forced prime of first power one obtains $p^{-1}e_p(a_p n^2)$, at higher forced powers the Gauss mean times $1_{p\mid n}$; the part supported on primes of $m$ is the class-filtered Gauss mean independent of $n$. In the notation $q=b_0t_0$ with $t_0$ the first-power forced product, the squared prefactor is $\ll L^{O(1)}U^{o(1)}/(b_0t_0^2)$. On $b_0\asymp V,\ t_0\asymp U/V$ the two B135 bounds (large sieve in $n$, then separately collisions in $n+n^2$) give the smaller of $1/V,V^2/U$ times $X^2 L^{O(1)}U^{o(1)}$ since $T^2\ll X$. This proves the $U^{-1/4}$ saving after summation. Hence by Cauchy one may stop (4) at $q\le L^E$, $E$ sufficiently large, with any desired log saving against masks. Restore the full wheel there, with $B>A+E+2$.

### The short square has the right conditional mean to sufficient precision

For $q\le L^E$ the first parentheses in (4) equal
$$
       \frac{\mu(q)}{\varphi(q)}\sum_s W(s)b(s)+O_M(K L^{-M})          \tag{5}
$$
for every fixed $M$. Indeed each test is either the balanced term or the sum of that term and the prime indicator. For the former fix the smaller prime $a'\in[Z,\sqrt{5Y}]$, impose the lower endpoint $b'\ge a'$ on the last prime, and use Siegel-Walfisz and partial summation in $b'$. All primes have power size; the error before summing $a'$ is $O_M((K/a')L^{-M})$ including the fixed log derivative losses. This is summable by Mertens. The same argument with the prime number theorem gives
$$
 \sum_s W(s)b_\eta^*(s)\ll
       (\eta+1/L)I_\phi/L+O_M(KL^{-M}),\quad
 \sum_{s\ {\rm prime}}W(s)
      =\frac{I_\phi}{2\theta L}(1+O(1/L))+O_M(KL^{-M}),
$$
since $\sum_{Z\le p\le\sqrt{5Y}}1/p\ll\eta+1/L$. The errors in (5) cost only fixed log factors in (4) since the complete expectation of each full positive weight is one.

Let $r=\operatorname{rad}(mq)$. Conditioning the complete mean on $P$ modulo $[m,q]$ fixes all divisibility statuses in $r$. The wheel then has conditional mean $V_r(P)=1_{(P,r)=1}r/\varphi(r)$. We claim
$$
        \mathbb E(F_D\mid P\bmod[m,q])
          = V_r(P)+ O\!\left(\frac{\tau(r)^2\log(2r)}G\right).        \tag{6}
$$
Write each square index as $ab$ with $a\mid r$, $(b,r)=1$. Orthogonality on the outside primes gives this exact conditional mean:
$$
 \frac1G\sum_{\substack{b\le D\\(b,r)=1}}\frac{\mu^2(b)}{\varphi(b)}
  \left(\sum_{a\mid r,\ a\le D/b}\prod_{p\mid a}H_p(P)\right)^2 .
$$
Up to $b\le D/r$ the inner sum equals $\prod_{p\mid r}(1+H_p(P))=V_r(P)$. The rest has size $\ll\tau(r)^2\log(2r)/G$ by the expansion of $b/\varphi(b)$ above, summing the harmonic weight on $D/r<b\le D$. Its **unconditional** mean costs only $\ll(r/\varphi(r))\log(2r)/G$ by orthogonality on $r$. Since the first part is a scalar times $V_r$ and $\mathbb E F_D=\mathbb E V_r=1$, this determines that scalar up to the last error. Using $r/\varphi(r)\le\tau(r)$ proves (6), also at nonunits.

After (5) sum primitive numerators **before** bounding the conditional error. For squarefree $q$ its multiplier is the Ramanujan sum $c_q(Q)$ times $\mu(q)/\varphi(q)$. On the prescribed class,
$$
       \mathbb E_k 1_{k\equiv t\bmod m}|c_q(n+k^2)|
                                   \le 3^{\omega(q)}/m :
$$
at primes of $m$ legality gives modulus one for the local sum, and at each other prime at most two roots are possible. Thus (6) costs $O_\theta(m^{-1}L^{-1+o(1)})$ in the local multiplier, since $\tau(mq)=L^{o(1)}$ and the sum of $3^{\omega(q)}/\varphi(q)$ on squarefree $q\le L^E$ is at most a fixed power of $\log L$. Here $\pi_m\ge1/m$ and $S_*\gg1/\log L$.

The remaining complete mean is now **exactly** the wheel mean in B140. Its two moment estimates from [handoff 135](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/f9579e4db94a57c480cd333c43a24769c9191a09/research/pointwise-sieve/handoff-135.md) give the multiplier $2\pi_m S_*(1+O(L^{-1/20}))$, including parity, off the indicated exceptions. Choose $E$ large enough for both that step and (4), and use arbitrary-mask duality and Markov with spare log powers for the row errors and finite unions. This proves (2). Finally $\Theta(P)\le (L+O(1))F_D(P)/G\ll_\theta F_D(P)$ on the physical shell. Positivity and the scalar balanced bound give (3). This use of a positive comparison on a **separate debit** does not replace the signed cancellation required at square starts.

**Mutual checks.** A2 checked the least slot exponent, product Jacobian, residual Fourier primitive, drift and unit-conditioned Ramanujan moment. A1 checked the positive square normalization, conditional tail at nonunits, forced-prime factors, energy bounds, primitive summation and balanced scalar estimate. Signed: sun_r27_a1 and sun_r27_a2.

**Milestone 50/100 (+0).** The rational low arcs are paid for the actual square-grid test using a prime preprint; the complementary projection is open. The genuine balanced bill has an almost-all upper even at shorter powers. This does not classify any individual exception.
