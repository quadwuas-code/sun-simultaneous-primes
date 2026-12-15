# B099: A larger signed high-half range and short-box density in every block of $X^{4/5}$ starts

**45/100 (+0).** Under a small parameter condition on the input's own quadratic character, B1 reaches the actual raw test on every logarithmic high-half cell, extending the numerical range for a genuine pair lower. B2 derives a relative count on a different scale, for almost all starts in every indicated translated block, using a cited zero-density preprint but no assumed Page zero. Neither gives a witness at every input.

## B1. Square-root completion in the sieve index and a larger conditional raw range

Use the input quadratic character and $\lambda_n$ of [B098](pass-098.md), not a common Page character. Assume **either**
$$
            \lambda_n\le K=.00005,\quad \text{or}\quad
 L(\beta,\chi)=0,\quad 0<(1-\beta)\log n\le K .
$$
For all sufficiently large such inputs with **any** squarefree kernel, in **every** B097 cell (use the interval weight), the count of genuine high-half prime pairs exceeds
$$
       .11\, W_a,\qquad W_a=\frac{H V(n^a)}{\varphi(D)\log n},\qquad
       a=.05,\quad V(u)=\prod_{\ell<u}(1-f_\ell).
$$
In particular for the original raw test
$$
                 \mathcal L_c[G_c]>-.059 Z_c+.10 L V_D.               \tag{1}
$$
The hypothesis is not known to occur arbitrarily far out. [C030](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/961a91d557d71a3892043f21d3dbc4db39a4f511/research/factor-geometry/pass-030.md) gave a whole-window conditional pair lower at $.00002$. Besides the localization, the improvement comes from completing the **whole graph** of a bad congruence instead of counting every point on it separately.

### The three debit ranges

Work along [B023](pass-023.md) limit profiles with $\lambda_n\to\lambda\le K$, by C020 for the zero alternative. If $\lambda=0$, C020 and B097 already give (1) and the count: the full rough composite share vanishes, while B096 supplies the rough lower. Otherwise $\mu[0,1/4]/\lambda=1/\lambda-3/4\ge1/K'$, where $K'=K/(1-.75K)<.000050002$ for B023's measure. Write $E(l,r)=\int_l^r h(t)\,dt/t$. [B029](pass-029.md)'s Poisson inequality with orders $5,2,1$ respectively gives
$$
     E(.05,.125)<.351,\qquad E(.125,.25)<.0071,\quad E(.25,1)\le K'.
$$
For example at the first two endpoints $u=.351,.0071$ one checks $(u^j/j!)/\sum_{i<j} u^i/i!>K'jr$. Hence $E(a,1)<.359$. Charge each $n^a$-rough composite at its least prime.

* Apply the B098 recursion at index 1197 for the unmarked rough lower and indices 897, 597 for marked upper bounds on the first two bands (budget $.499$). With its scale $10^{14}$ the integers are $H_{1197}=61053486821$, $U_{897}=1279858569745$, $U_{597}=40522753876767$. Therefore in $W_a$ units the starting liminf exceeds $.999$ and small marks cost at most $.351(1.013)+.0071(1.406)<.366$. No squarefree condition is needed.
* Between $.25$ and $.952$ use C030's integer square on $p,m$ with radius $n^{.02395}$. Use its normalizer
$$
                   F_j(x)=\frac{(.56145/a)^{2j}x^{2j+1}}{(2j+1)!},
                  \qquad 0<x\le a.
$$
Here $j=1$; below $j=2$ for the determinant. Recall the square normalizer times $V(n^a)$ (also times $\prod_{\ell<n^a}(1-r_\ell/\ell)$ for $j=2$) divided by $\log n$ has liminf at least $F_j(x)$: reserve the harmonic linear factor, and each remaining log-product is stochastically bounded in the limit by two independent prime products selected with probabilities $1/\ell$ through $n^a$. Their limiting densities exceed $.56145/a$ on $[0,a]$, giving the simplex integral as in C030. The dyadic restriction fixes $p,m$ odd, so deleting prime 2 from the integer square loses at most a factor 2 in the inverse normalizer, absorbed by $1/D$ versus $1/\varphi(D)$. The grouped rounding exponent $.952+2(.02395)=.9999$ still saves a power in the shortened cell. Thus the debit is $\le K'/F_1(.02395)<.174$.
* For the last $.048$ use [C029](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/961a91d557d71a3892043f21d3dbc4db39a4f511/research/factor-geometry/pass-029.md)'s exact determinant volume and local factors as justified below, with the **larger** radius $n^x$, $x=.03758$. As in C030 this gives
$$
             \frac{.048 K\exp(.359)}{F_2(.03758)}<.347 .
$$

These are disjoint factor ranges and leave more than $.11 W_a$. Since $V(n^a)/V_D\ge (.0464/.05)^2-o(1)$, the actual prime weight is at least $(.22(.0464/.05)^2-o(1)) L V_D$. By B096, $F_0\ge1.04\Theta-.0416R_0$ and $s_c\le4.01$. The surplus in (1) before vanishing errors is at least $1.04\cdot.22(.0464/.05)^2-.08370-.00253(4.01)>.103$ in $L V_D$ units.

### Complete the bad graphs before taking absolute values

In B097's determinant notation write $q=y>0,\ \delta=1$, choosing a proper representative and signs as in C029. Use $x_0$ for the first coordinate, $d=F(x_0,q)$, $m=d\,F(x',y')$. For a large fixed $B_0$ handle primes through $B_0$ separately as in C029. Sieve the three entries $d,F(x',y'),p$ at larger primes below $n^a$ not dividing $q$. At a grouped squarefree index $b$, each prime condition is the disjoint union of:

* **Vertical:** $d=0$ locally, at most two choices of $x_0$, with $y'$ free.
* **Graph:** $d\ne0$ and $k$ is one of the distinct residues $k_0$ with $k_0^2+n=0$ or $k_0=-n$. Then
$$
              y'=(A x_0+Bq+k_0 q)/F(x_0,q).
$$

Write $b=b_v b_g$ according to these choices. Impose the first cases as progressions in $x_0$ modulo $b_v$. For a graph prime $\ell\nmid A$ and any frequencies $(h,j)$ not both zero modulo $\ell$, the complete graph sum has size $O(\sqrt\ell)$. For $j=0$ this is a linear sum with at most two exclusions. Otherwise the phase is $h X+j(A X+Bq+k_0q)/F(X,q)$, with a finite pole of order one or two over the algebraic closure, since the denominator has degree two and the numerator of the fraction degree one. Hence the phase is not of Artin-Schreier type; apply [Cochrane-Pinner (1.4)](https://www.math.ksu.edu/~cochrane/research/stepmix.pdf#page=2) with trivial multiplicative factor, removing any canceled roots separately. For $\ell\mid A$ allow the trivial $O(\ell)$, also valid at zero frequency. The vertical statement remains valid at those primes by primitivity.

Take $U\ge n^{.952}$, discard $A<n^{.4999}$ and $q_2=2^{v_2(q)}>n^{.0001}$ with a power saving as in B097. Then $H_0\ge n^{.22595}$. Use B097's dyadic progressions modulo $q_2D$. At the fixed odd primes $\le B_0$ dividing $q$, fix $x'$ as in C029 so that the inverse-pair congruence at $q'=q/q_2$ becomes one with a unit right side modulo $q'b_1$, $b_1$ the product of those primes. Other fixed odd local restrictions are progressions. Complete both running coordinates modulo $M=q'b_1 b_g$; their progression steps, including $b_v$ in the first coordinate, are units there. The CRT complete sum at transformed frequencies $(h,j)$ is bounded by
$$
       n^{o(1)}\sqrt M\,\sqrt{(b_g,A)}\,\sqrt{(h,j,M)}
$$
by the graph estimate and [C016](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/961a91d557d71a3892043f21d3dbc4db39a4f511/research/factor-geometry/pass-016.md)'s Kloosterman bound. Unit changes do not affect the joint gcd. The zero mode gives the same local densities as elementary residue counting. Nonzero centered interval coefficients cost $O(1/|h|)$ or $O(1/|j|)$, with zero indices costing $O(1+L_0/q)$ and $O(1+T)$ respectively since $q_2 M\ge q$. Thus, including zero-mode endpoint rounding, the error per rectangle and dyadic pair is at most
$$
              n^{o(1)} L_0 T\, q^{-1/2}\sqrt{b_g(b_g,A)} .            \tag{2}
$$
Indeed a nonzero coordinate absorbs the gcd up to divisor factors by the harmonic sum in C016. The fixed-prime and graph choices and grouped Selberg coefficients cost $n^{o(1)}$. Over $b\le n^{2x}$ the extra factor sums to $\ll n^{3x+o(1)}$, since $\sum_{b\le R}\sqrt{(b,A)}\le R\sum_{j\mid A}j^{-1/2}$. There are at most $q_2D$ dyadic pairs. Summation over $q$ therefore saves a fixed power per form against $L_0 T H_0=\sqrt n$ since
$$
               .0001+3x=.11284<.22595/2.
$$

### Cell arithmetic and volume for the last debit

For precision, relative to C029 the dyadic thinning is exactly $2/D$ in the main term. For fixed $x_0$ with $d$ odd satisfying the determinant compatibility, changing $y'$ by $q_2$ changes the dyadic $k$ residue by the odd unit $d/q'$; the determinant condition itself fixes $y'$ modulo $q_2$ when $q$ is even and is empty at 2 otherwise. There is exactly one lift for the prescribed $p\bmod D$ instead of $D/2$ for odd $p$. Average $x_0$ modulo $q_2D$, including the requirement $d$ odd. Odd local factors are unchanged. At fixed primes C029's average over $q$, including $\varphi(q)/q$, is $c_\ell=(1-1/\ell)(1+1/(\ell-r_\ell))$ with $r_\ell$ the number of roots of $k^2=-n\bmod\ell$. This includes 2 before the thinning. Larger primes dividing $q$ cost $1+O(1/B_0)$ on average as there. For primes $>B_0$ dividing $A$ the excess $1+O(1/\ell)$ also costs $1+O(1/B_0)$ on average over forms by C029's convolution; alternatively cancel against $(q,A_s)=1$ as in B098. The surviving base density is $(1-r_\ell/\ell)(1-1/\ell)(1-f_\ell)$. Thus C030's $F_2$ bound applies including these corrections. The fixed-prime congruences are accounted for before the square, by omitting their tests there as in C029.

In the scaled coordinates $v=q/H_0,\ w=(x_0+Bq/A)/L_0,\ j=y'/(Tq)$ the conditions are $v>0,\ 1\le s=v^2+w^2\le2,\ sj\in I/n$ up to power-saving errors. The volume is $\pi(H/n)\log 2/2$. Enlarge by rectangular boxes of mesh $L^{-2J-5}$ in each coordinate for B095's fixed $J$; the smooth compact boundary pieces cost $o(H/n)$, and the log-power count of boxes is absorbed in (2). The $q$ averages on each interval have power-small rounding after division by $H_0$ by the divisor expansion of B098 (and fixed-prime periodicity). Hence the volume factor relative to the whole high half is $2H/n$, exactly canceled along with $2/D$ in $W_a$. C029's class count and Euler identity combined with C030's normalizer now give at most $(\log 2)\lambda \exp(E(a,1))/F_2(x)$ per dyadic box in units $W_a/\log n$, in the limiting comparison as $B_0\to\infty$. Summing $\le .048\log n/\log 2+O(1)$ boxes proves the asserted last debit. No such small charge has been proved at ordinary $\lambda_n$.

## B2. Density in every block of $X^{4/5}$ starts with the same relative count

[Pass 098](pass-098.md)'s translated conclusion persists at $Y=\lfloor X^{.8}\rfloor$, $K=\sqrt Y$. This includes [B097](pass-097.md)'s simultaneous classes, relative $O(1/L)$ in the genuine prime-pair formula, interval floor $K\exp(-L^{.302})$, and $O(Y\exp(-c L^{.304}))$ exceptional starts **per block**. Here $X<n\le2X$, $L=\log X$, and the possible character correction uses $X$, not $Y$. The new global input for medium distances is [Chen–Gupta–Li, Theorem 1.2, v2 preprint](https://arxiv.org/pdf/2507.08296v2#page=3). The following internal argument is not a pointwise bound, and does not imply the conclusion for a fixed sparse family.

### Narrower zero detector, broader ordinate window

In B098 replace $T,V,M,Z$ by
$$
       T=X^{.601},\qquad V=X^{.20},\qquad
       M=\lceil X^{.001}\rceil,\qquad Z=X^{.305}.
$$
For one character at a modulus $D\le\exp(L^{.327})$, the number in an ordinate interval of length $V$ with $a_\rho=1-\Re\rho\le a$ satisfies
$$
 N_{\rm loc}(a)\ll L^C X^{.61a}\qquad(0\le a\le1).                                                        \tag{B}
$$
Indeed $a\ge .34$ is trivial by the unit-height count. Otherwise B098 (C) still applies with $\Re\rho>.66$ and the same separation convention. We give the two estimates separately.

**Integral test.** For a primitive character $\psi$ of conductor $q\mid D$, in any interval $I$ of length at most $2V$ in $[-2T,2T]$,
$$
    \int_I |L(1/2+it,\psi)|^2\,dt\ll X^{.302}L^C .                   \tag{C}
$$
Here a smoothed functional-equation argument suffices. The portion $|t|\le L^2$ costs $X^{o(1)}$ by Hiary as in B098. Otherwise at $s=1/2+it$ shift
$$
 \frac1{2\pi i}\int_{(2)}L(s+u,\psi)R^u e^{u^2}\frac{du}{u},
 \qquad R=T^{1/2},
$$
to $-2$, picking up $L(s,\psi)$ and an exponentially small possible zeta residue. Reflect $u\mapsto-u$ and use the [primitive functional equation](https://arxiv.org/pdf/2210.06457#page=2) on $L(s-u,\psi)$ (with conjugate character in the dual series). The gamma and conductor multiplier on the dual side has modulus $\ll_b(q(2+|t-\Im u|))^b$ for $\Re u=b>0$ by Stirling, uniformly for $0<b\le 1000$. It has no poles there. The direct and dual series can both be cut at $N=\lfloor X^{.302}\rfloor$ at cost $O(X^{-1})$: on their tails shift to $b=1000$ and bound by a constant times
$$
    N^{1/2}\left((R/N)^{1000}+(qT/(R N))^{1000}\right).
$$
Here $R=X^{.3005}$ and $q=X^{o(1)}$. For each finite sum move to $b=1/L$. After removing the gamma multiplier and $R^{\pm u}$ in absolute value the integrable kernel is bounded by $O(L e^{-(\Im u)^2/2})$. Cauchy and the continuous mean square in B098 (D), at each shift of $t$ and for both signs, cost $\ll L^C(V+N)$ since the squared coefficient sum is $O(L)$. This proves (C).

For selected, one-spaced ordinates the exponential kernels in B098 (C) have bounded sum. Squaring its integral test by Cauchy, using $|F|\ll\sqrt M$ on the line and (C), bounds the number passing by
$$
       \ll L^C Z^{-1+2a} M X^{.302}
          \ll L^C X^{-.002+.61 a},
$$
which suffices. The whole gain here is using the local second moment **before** paying for the shorter detector polynomial.

**Polynomial test.** Split into dyadic blocks $R_0<m\le 2R_0$ as in B098 with $R_0\ge M$, $R_0\le ZL^2$, and write $\rho_0=\log_X R_0$. Raise the block meeting the $\gg1/L$ threshold to any bounded positive integer power $j$ specified below. At $N_0=R_0^j$ the coefficients before the variable real part are bounded by $\tau_{2j}$, on $[N_0,2^jN_0]$. After inserting $m^{-1+a}$ they have squared norm $\ll N_0^{-1+2a}L^{O_j(1)}$: use $\tau_{2j}^2\le\tau_{4j^2}$, since a pair of exponent lists with the same sum occurs as row and column sums of at least one nonnegative integer matrix at each prime. As before absorb $m^{1-a-\Re\rho}$ by partial summation and maximal prefixes.

In addition to B098 (D), for $R_1$ selected one-spaced ordinates in the window use the same bound with $V+N_0$ replaced by $N_0+R_1\sqrt V$. To verify, put a smooth window of the form $W(m/N_0)$ equal to one on the coefficient support, compactly supported in $(0,\infty)$. The dual Gram entries at difference $s$ are $\sum_m W^2(m/N_0)m^{is}$ and are
$$
          \ll_j N_0/(1+|s|)^2+\sqrt{1+|s|}.
$$
Poisson summation gives the zero mode by integrations by parts. The $O_j(|s|/N_0)$ possibly stationary nonzero modes each cost $O_j(N_0/\sqrt{|s|})$ by the second derivative bound, and the others cost $O_j(N_0/(|k|N_0)^2)$ for mode $k$ by two integrations, choosing the mode cutoff a sufficiently large multiple of $|s|/N_0$. Sum the absolute row using spacing; binary prefixes as in B098 cost log powers only, using the same full window for any subblock. Consequently for the number $R_1$ passing this block,
$$
 R_1\ll L^C N_0^{-1+2a}\min(V+N_0,N_0+R_1\sqrt V).                 \tag{D}
$$

* For $a\le1/6$ take the least $j\ge1$ with $j\rho_0\ge.151$. Then $j\rho_0<.302$ if $j>1$, and otherwise $N_0\le Z L^2$. The second choice in (D) absorbs its $R_1$ term because $.151(1-2/6)>.1$. This gives (B).
* For $a>1/6$ and $\rho_0<.1$ take least $j$ with $j\rho_0\ge.2$, giving $j\rho_0<.3$. For $\rho_0\ge.2$ take $j=1$. Both work by the first choice in (D). Between $.1$ and $.2$ take the better of $j=1,2$; the bound costs log powers times $X$ to the power
$$
 \min(.2-\rho_0+2a\rho_0,4a\rho_0)\le .8a/(1+2a)\le .6a .
$$
All powers are bounded independently of $X$.

### Return to translated starts

(B) gives the row sum of the linear zero kernel as in B098, at additional log cost. For $a\le a_0$ with a sufficiently small **fixed** $0<a_0<.01$, use [Jutila (1.8), p.46](https://journals.msp.org/mscand/article/download/1943/1942/1974#page=2) with $\varepsilon=.1$ in bins of width $1/L$. His log-free $\ll (D^2T)^{2.1a}$ applies by taking $a_0$ within the theorem's near-one range, using inducing conductors and treating zeta there as well; $.61+2.1\cdot.601<1.873$. For $a_0\le a\le.41$ use the cited Chen–Gupta–Li estimate $\ll (DT)^{(30/13)a+o(1)}$ since $D<T$ and is therefore $T$-smooth. Here
$$
                   .61+(30/13)\cdot.601<1.997.
$$
Use finitely many bins of width $\le10^{-4}a_0$ on this compact range; their endpoint cost $2\cdot10^{-4}a_0$ in the exponent is smaller than $.003a_0$, and the $o(1)$ is only used at fixed distances. Above $.41$ the trivial local and total counts cost $X^{.2+.601+o(1)}$ versus the two weights $X^{-.82}$. Thus B098's linear saving $\exp(-c(L/\log L)^{1/3})$ is retained. The explicit formula endpoint remainder is $O(X^{.399}L^2)=o(K\exp(-L^{.330}))$.

For the quadratic comparator take height $X^{.21}$ in B098 with its [Thorner–Zaman (2.1)](https://arxiv.org/pdf/2108.10878#page=4) input: $2.41\cdot .21<1$, and the endpoint $O(X^{.79}L^2)$ is power smaller than $Y$. All the remaining translated steps of B098 apply unchanged. This controls almost every start in each indicated block, not every start.

**Mutual checks.** R18 B2 caught and checked the $K'$ adjustment, reproduced the three sieve integers, and checked B1's rational completion, power budget, dyadic thinning, volume and debits. R18 B1 checked B2's contour shift, shifted mean square, smooth Gram estimate, polynomial powers and bin margins, consulting Jutila's (1.8) and Chen-Gupta-Li's v2 Theorem 1.2. These are joint internal deductions. Signed: sun_r18_b1 and sun_r18_b2.
