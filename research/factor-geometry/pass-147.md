# C147: A zero-free barrier and a shorter quadratic divisor test

**55/100 (+0).** Near squares, even the weaker packet upper would imply a fixed zero-free strip for Dirichlet L-functions at high height. We prove only the implication. In the long window the exact fee can be tested with a quadratic form on divisors through exponent .350007 and one extra prime-existence bit. The arithmetic targets remain open.

## C1. The adaptive packet upper would force a fixed zero-free strip

This is a **necessary consequence, not a proof of a zero-free strip**. For the whole signed composite vector $Y$ of [C144 (151)](pass-144.md) and the per-mask, per-packet trim of [C145](pass-145.md), we obtain
$$
 \boxed{\displaystyle
  \mathcal E_{22K}(Y)\ll X^{1.5869}\ \text{on all large shells}
   \quad\Longrightarrow\quad
   L(\sigma+it,\chi)\ne0\quad
   \begin{cases}
    \sigma\ge 1-c_*,\quad T=|t|\ge T_0,\\
    \chi\bmod q,\quad q\le T^{10^{-13}},
   \end{cases}}                                                        \tag{157}
$$
for absolute constants $c_*>0,T_0$. This includes $\zeta$ at $q=1$. In particular the **smaller** $K$-trim sufficient test and even [C140 (143)](pass-140.md)'s signed variance upper each have this consequence. We do not infer the same from the original median, the desired near-square result, or Sun's conjecture. The obstruction in [C136](pass-136.md) was specific to a fixed model; this one survives both data-dependent band choices and a multiplicative enlargement of the budget.

Here are the details, since [C146 (155)](pass-146.md) controls the prime sum only in a moving range of heights. Simply invoking partial summation to continue the logarithmic derivative would not work.

### High derivatives are small in a short block of orders

Use $b=10^{-12}$, a sufficiently small **fixed** $\eta>0$ to be specified, $A=\eta\log T$ and $s_0=1+\eta+it$. Throughout $T$ is sufficiently large depending on these constants. C146 (155) holds also with $e(\alpha m)$ inserted for any $\alpha$: translate the test phase derivative by $\alpha$, with the input and its minimizing lists unchanged. Expand $\chi$ additively with coefficient absolute sum $\le q$. For any interval $J\subset[M,4M/3]$ with $T^{.99}\le M\le T^{1.04}$ we obtain
$$
                \left|\sum_{m\in J}\Lambda(m)\chi(m)m^{-it}\right|
                        \ll q M^{.962}.
$$
Indeed take shell $X=M/3$ (or cover by a bounded number of comparable shells), so $X^{.95}\le T\le X^{1.0195}$ with power margins.

For **every** integer $1.01 A\le k\le1.02 A$, the Euler expansion at $s_0$ gives
$$
 \begin{aligned}
 \left|k\eta^k[z^k]\log L(s_0+z,\chi)\right|
 &=\left|\sum_{m\ge2}\frac{\Lambda(m)}{\log m}\chi(m)m^{-1-it}
                      k\,e^{-x_m}\frac{x_m^k}{k!}\right|
        \le e^{-.0001 A},\qquad x_m=\eta\log m .                       \tag{157a}
 \end{aligned}
$$
Here $e^{-x}$ is the ordinary real exponential. In the middle range $T^{.99}\le m\le T^{1.04}$, divide into $O(\log T)$ intervals as above. The Poisson factor without $k$ is unimodal and at most one. By partial summation the cost is $O(qk(\log T)T^{-.038(.99)})$. For the tails bound $\Lambda(m)/\log m\le1$ and use
$$
 e^{-x}x^k/k!\le \exp[-k(x/k-1-\log(x/k))].
$$
At $x=.99 A$ or $1.04 A$ the exponent is at most $-.00018 A$ throughout the stated block (the closest ratios are $.99/1.01$ and $1.04/1.02$). Below the first endpoint sum $1/m$; above the second the exponent decreases at rate at least $1/52$ in $x$, so the remaining weighted harmonic sum is $O_\eta(1)$. This proves (157a).

### Few zeros in a fixed small disk, by elementary differencing

We need the count to be **small relative to $A$**, not just $O(\log T)$. On $|s-s_0|\le8\eta$ we have, uniformly,
$$
                       \log|L(s,\chi)|\le 8 b A.                        \tag{157b}
$$
To verify this, truncate at $T^2$ by partial summation of $\sum_{m\le y}\chi(m)=\bar c y+O(q)$ with $\bar c$ its periodic mean. The continued main tail is $O((T^2)^{1-\Re s}/T)$ and the error $O(qT(T^2)^{-\Re s})$. Through $T^b$ use the trivial bound $O_\eta(T^{7b\eta})$.

In a dyad $M\ge T^b$ up to $T^2$, work separately on each class $m=qx+a$. Put $N=M/q=T^\nu$, so $\nu\ge b/2$. On every subinterval of this dyad,
$$
              \sum_x e\big(-(\Im s)\log(qx+a)/(2\pi)\big)
                    \ll_b N T^{-\delta_b}
$$
with some fixed $\delta_b>0$ independent of $\eta$ (take $\eta<.001$). Here and below the interval in $x$ is restricted by the dyad in $m$. To see it let $r=\lfloor1/\nu\rfloor$. If $r=0$, the second derivative has magnitude $\asymp\lambda=T/N^2$ with $N^2\lambda=T$ and $\lambda\le T^{-1}$. Otherwise difference $r$ times, using positive shifts between $\sqrt H$ and $H=\lfloor T^{b/(8r)}\rfloor$. The final second derivative has constant sign and size comparable to
$$
 \lambda=\frac{T h_1\cdots h_r}{N^{r+2}},\qquad
     N^2\lambda\gg_b T^{b/16},\qquad \lambda\ll_b T^{-3b/8}.
$$
Indeed integrate the $(r+2)$nd derivative over the shift box, using $r\nu\le1<(r+1)\nu$ and $rH=o(N)$. For this second derivative the sum is $O_b(N\sqrt\lambda+1/\sqrt\lambda)$: split the monotone increments at distance $\sqrt\lambda$ from each of the $O_b(1+N\lambda)$ nearby integers and use the counting and telescoping in C146. This saves a fixed power. To undo each difference, square the normalized sum, average its $H$ translated zero-padded copies and apply Cauchy on their common containing interval of length $O(N)$. The result is bounded by a constant times $H^{-1/2}$ plus the largest absolute normalized differenced sum on the indicated shifts, since smaller shifts cost $O(H^{-1/2})$. The number of steps $r\le2/b$ is fixed, giving the asserted saving. No estimate uniform in $b$ is needed.

Summing the classes and inserting $m^{-\Re s}$ by partial summation costs $O_b(T^{14\eta-\delta_b})$ per dyad. Fix $0<\eta<\min(.001,\delta_b/20)$. The elementary tail, short sum and these dyads prove (157b).

At $s_0$, $|L(s_0,\chi)|\gg_\eta1$ by the Euler product. Jensen's formula with (157b) now bounds the number of zeros in radius $4\eta$, with multiplicity, by $(8b A+O_\eta(1))/\log2\le 13 b A$. This argument is only at large height, so there is no pole in the disk.

### A short interpolation argument prevents cancellation by nearby zeros

Take $3\eta<R<4\eta$ with no zero at radius $R$, and list the displacements $z_j=\rho_j-s_0$ of the $d\le13 b A$ zeros inside. Remove from $L(s_0+z,\chi)$ the disk factors
$$
                  \frac{R(z-z_j)}{R^2-\overline{z_j}z}.
$$
The quotient is nonvanishing on the closed disk, has the same boundary modulus and has modulus at least $|L(s_0,\chi)|$ at zero. Its analytic logarithm therefore has $k$th coefficient $O_\eta((\log T)R^{-k})$ for $k\ge1$: integrate the nonnegative difference between the bound in (157b) and the real part of the logarithm against the $k$th circle character and use its mean. Expanding the disk factors restores the zero power sums. The reflected terms have size at most $d(\eta/R)^k$, so (157a) yields
$$
                 \left|\sum_{j=1}^d(\eta/z_j)^k\right|
                   \le e^{-.00009 A}\qquad(1.01 A\le k\le1.02 A).
$$

If there is a zero at $\sigma+it$ with $\sigma\ge1-10^{-6}\eta$, then $d\ge1$ and a largest-modulus $u_*$ among the $\eta/z_j$ has $|u_*|\ge(1+10^{-6})^{-1}$. Normalize $v_j=(\eta/z_j)/u_*$ so that $|v_j|\le1$ and one equals one. Their power sums are bounded by $e^{-.00008 A}$ in the same block. Let $m=\lceil1.01 A\rceil$, $Q(z)=\prod_j(z-v_j)$, $\epsilon=10^{-6}$. Choose $\epsilon\le r\le2\epsilon$ so that
$$
       \min_{|w-1|=r}|Q(w)|
          \ge\prod_j|r-|1-v_j||\ge (\epsilon e^{-2})^d .
$$
Indeed the mean of $\log|r-y|$ on that interval is at least $\log\epsilon-2$ for every real $y$, by integrating the logarithm (minimum at the midpoint). On this circle form the polynomial
$$
 P(z)=\frac1{2\pi i}\int_{|w-1|=r}
                w^{-m}\frac{Q(w)-Q(z)}{(w-z)Q(w)}\,dw.
$$
It has degree at most $d-1$. At each $v_j$, $v_j^m P(v_j)$ equals one inside the circle and zero outside by Cauchy's formula, so their sum is at least one. But its coefficient absolute sum satisfies
$$
 \|P\|_1\le r(1-2\epsilon)^{-m}d\,3^d(e^2/\epsilon)^d
                 \le e^{.00001 A}
$$
for large $A$, by telescoping the product difference and using $d\le13 b A$. All powers from $m$ through $m+d-1$ lie in the tested block. Their bound times $\|P\|_1$ is less than one, a contradiction. This proves the implication with $c_*=10^{-6}\eta$.

The test thus demands more than defeating an artificial bilinear example. An alternative projection would have to handle rapidly turning logarithmic phases without simply assuming their prime correlations are small. This high-height obstruction is separate from [A145](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/c863cacc8320711d9935ac059d59aa2a01c658ab/research/almost-all/pass-145.md)'s inverse-log exceptions and from a close **real** zero in C142.

## C2. A quadratic small-divisor core and one medium-prime bit

The exact [C146 (156)](pass-146.md) test admits a more restricted two-list implementation. In the notation of that pass set
$$
 Y_0=(3M)^{2/3}=X^{.350006\ldots+o(1)} .
$$
Above $Y_0$ keep just **one bit** $E_i$ telling whether $Q_i$ has a prime divisor in $(Y_0,\sqrt{Q_i})$ whose split is separated. Below $Y_0$ take the indicators $x_{i,a}$ of separated divisors $1<a\le Y_0$ of $Q_i$, and $x_{i,1}=1$. Use C145's original separation at each observed divisor. No complementary factorization is queried.

For every squarefree $d\le 3M$ composed of primes $\le Y_0$ fix one factorization $d=a_db_d$ with $a_d,b_d\le Y_0$. Such a choice exists: start with the prime factors and merge any two groups of product at most $Y_0$ until impossible. Three remaining groups would have product strictly above $Y_0^{3/2}=3M$ by multiplying the three pair inequalities. Pad with ones as needed. Put
$$
 T_i=1-\sum_{\substack{p\le Y_0\\p\ {\rm prime}}}\frac{\log p}{\log Q_i}x_{i,p},
 \qquad
 J_i=(1-E_i)T_i
     \sum_{\substack{d<\sqrt{Q_i},\ d\ {\rm squarefree}\\
                        p\mid d\Rightarrow p\le Y_0\ (p\ {\rm prime})}}
                \mu(d)x_{i,a_d}x_{i,b_d}.
$$
Thus after the gate and known logarithmic factor the only operation is a quadratic form on the short list. With $s_i^{**}=(\log Q_i/B)1_{\{J_i>1/2\}}$ in both lines of C139 at $\gamma=.125$, on the same certified family as C146,
$$
 \boxed{\displaystyle
 \sum_{S}(Bq)^4\mathbb E H^\circ\ll T
       \quad\Longleftrightarrow\quad
 \sum_{S}(Bq)^4\mathbb E H^{**}\ll T.}                                 \tag{158}
$$
Here $S$ and the price $T$ are from C146. Indeed before separation $J_i$ equals the prime bit **without thresholding**. A medium prime kills the bit correctly. In its absence the quadratic form is precisely C146's sharp Möbius factor, since every divisor below $\sqrt{Q_i}<3M$ uses only small primes and the chosen factors are coprime. Also $T_i$ is the sharp logarithmic factor. After separation only the original affected positions can differ. C146's signed comparison, including the positive deficit, magnified center, absence weights, independent slots and unconditioned compatibility, now proves (158). This does not change C120's projection, training, price or matched debit, and is not an upper on the remaining fee.

### A matching exponent for the exact polynomial representation on rough integers

Fix $.52501/3<\alpha<2(.52501)/3$ and lower $Y_0$ to $Y'=X^\alpha$ in both lists. Consider **unseparated**, squarefree $Q$ in $(4.05,4.25)M^2$ with all factors $>z$. An unthresholded expression $(1-E)T_Q H_Q(x)$ using the corresponding logarithmic factor and any quadratic polynomial on the short indicators, with coefficients smooth in $Q/M^2$ of first derivatives $\ll X^{o(1)}$ uniformly, has
$$
 \sum_Q \big|1_{\{Q\ {\rm prime}\}}-(1-E)T_Q H_Q(x)\big|^2
                      \gg M^2/L^4 .
$$
Take the polynomial in collected multilinear form on binary inputs. This is a restriction on **exact low-degree representation**, not on threshold algorithms (a threshold on prime counts alone suffices), nor a lower bound on Sun's arithmetic rows.

Choose three distinct increasing primes $p_i$ in $[1,1.04]M^{1/3}$, with $\gg M/L^3$ triples. For each subset $J$ let $d_J$ be their subset product and take
$$
          Q_J=d_J P_J\in[4.12M^2,4.12M^2+M^{1.7}]
$$
with $P_J$ prime. There are $\gg M^{1.7}/(d_J L)$ choices for each by the modulus-one prime interval input of [handoff 145](handoff-145.md): $d_J\le1.13M$, so the length divided by $(M^2/d_J)^{.525}$ tends to infinity by a power. The large prime exceeds $\sqrt{Q_J}$, the medium bit is zero, $1/2<T_{Q_J}\le1$, and the short divisors $>1$ are precisely the selected singleton primes, since $p_i\le Y'<p_ip_j$ for distinct indices. Replacing all polynomial coefficients by their values at $4.12$ changes the evaluated values by $O(M^{-.3+o(1)})$ as only a bounded number of monomials survive. The alternating sum over the eight subsets annihilates this fixed quadratic, but the prime target divided by $T_{Q_J}$ is the empty-subset indicator. Thus the sum of squared errors over these eight integers is bounded below by a positive constant.

To get the stated full-scale bound use $\gg M^{.3}$ disjoint translates of the short interval inside $[4.10,4.20]M^2$, freezing at the corresponding left endpoints. Choose $P_J$ uniformly from its allowed primes. In each translate an integer $Q_J$ determines $d_J$ uniquely by its large prime, and if $|J|=j$ it can occur from at most $O(M^{1-j/3})$ triples, each with probability $O(M^{j/3}L/M^{1.7})$. Hence the total multiplicity over all choices, after averaging, is $O(M^{-.7}L)$ per integer. Summation proves the lower. At the larger cutoff in (158), possible sharp changes in the $d<\sqrt Q$ condition do not benefit this example: all products of the selected singleton primes still lie below $1.13M$.

The need for pair information here is different from [B145](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/2dcefbcad150fba4c98fa232bfc06160e7ab802f/research/pointwise-sieve/pass-145.md)'s conditional-list model. In particular, knowing **that** a smooth quadratic representation fails below this scale does not evaluate a signed arithmetic sum above it.

**Mutual checks.** C2 checked C1's moving-height range, Poisson tails, differencing, Jensen bound, disk factors and interpolation. C1 checked C2's merge cutoff, small-side indicators, separation errors, singleton products and averaged multiplicity lower bound. These are internal checks, not external certification. Signed: sun_r28_c1 and sun_r28_c2.
