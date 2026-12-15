# C095: Genuine pairs near most squares and in every short translated progression window

**55/100 (+0).** In a fourth-root-scale neighborhood to the right of almost every square, a positive fraction of starts has many simultaneous prime pairs in the medium window. Separately, every translated interval of length $6X^{.525}$ has a positive fraction of successes in every polylogarithmic progression using offsets inside the short mask. Neither conclusion guarantees a witness at the square itself or at every start.

## C1. Genuine pairs within a fourth-root-scale distance to the right of most squares

This result uses [C094](pass-094.md)'s shifted quadratic method, not a sign assumption on the two-long sum. Let $H=\lfloor\sqrt X\rfloor$, fix $0<\epsilon<1/4$, and put $W=\lfloor X^{1/4+\epsilon}\rfloor$. For every fixed $A>0$, outside $O_{\epsilon,A}(H L^{-A})$ positive roots $X<s^2\le2X$,
$$
 \boxed{\displaystyle
 \gg W\text{ distinct starts }s^2<n\le s^2+W
 \text{ each have }\gg H/L^2\text{ genuine pairs at }1.45H<k\le1.52H.}      \tag{53}
$$
Thus a power-thin family of neighborhoods has a local positive proportion, not merely a global positive proportion on their union. The offsets lie on the medium plateau. This does **not** reach $n=s^2$ itself or classify the failures of the short mask. All implicit thresholds may be ineffective.

### A partition where both the output and the offset can be localized

Set $h=\lfloor W/4\rfloor$, partition the indicated offsets into disjoint consecutive blocks $K_j=(u_j,u_j+h]$ of integers, discarding a final remainder. Use primes $p=P$ in
$$
 I_{s,j}=(s^2+u_j+h,s^2+u_j+2h].
$$
The intervals are disjoint over **all** $s,j$, and for a fixed $s$ tile an interval of length $\sim .07H$. For every $k\in K_j$ the start $p-k$ lies in $(s^2,s^2+2h]$. We may discard the $O(1)$ boundary roots with $s^2+W>2X$.

Write $d_k=k(k-1)$. For any prescribed $J>0$ take $R=L^{10J+100}$ and $C_R(p)$ as in [C094 (52a)](pass-094.md). We show
$$
 \sum_{s,j}\left|
 \sum_{p\in I_{s,j},\ p\ {\rm prime}}
       \left(\sum_{k\in K_j}\Theta(p+d_k)-h C_R(p)\right)
 \right|\ll_{\epsilon,J} Xh L^{-J}.                                     \tag{53a}
$$
The error has to save against **$Xh$**, not $XH$. Give each cell its own sign, and let $A_j(\xi)=\sum a_p e(p\xi)$ with $|a_p|\le1$ supported in $\bigcup_s I_{s,j}$ (take the signed prime indicator). Put $B(\xi)=\sum_m v(m/X)\Theta(m)e(-m\xi)$ with a fixed smooth $v$ supported in $(1,5)$ and one on $[3,4.5]$. Use the integral $\sum_j\int A_j B\,K_j(\xi)$, now denoting the block sum $\sum_{k\in K_j}e(\xi d_k)$ by $K_j(\xi)$. We have $\|B\|_2\ll H L$ and $\sum_j\|A_j\|_2\ll (H/h)^{1/2}H$.

### Short support inside short arcs

Choose a reduced Dirichlet approximant $\xi=b/q+\beta$ with $q\le100h$, $|\beta|\le1/(100hq)$, assigning the disjoint arcs $q\le R,|\beta|\le R/(Hh)$ first (they fit this range). Call the assignment **centered** if $|\beta|\le1/(100Hq)$. All the retained arcs are centered. Each Fourier coefficient of the rational quadratic has modulus $\le\sqrt{2/q}$ by [C094](pass-094.md).

**Off center, sum the block energies first.** Here we claim pointwise in $\xi$ that
$$
                 \sum_j |K_j(\xi)|^2\ll H L^2.                              \tag{53b}
$$
At the midpoint $k_j$ of a block, choose the frequency $l/q$ of the rational quadratic closest modulo one to $-2\beta k_j$. The phase differences at step $k$ are $2\beta k+l/q$. Over a block the scaled slope $2q\beta k$ varies by at most $\Delta=2q|\beta|h\le.02$. The other frequencies at cyclic rank $i\ge1$ from the chosen one stay at distance $\gg i/q$ from integers. Thus their total by C094's first-difference bound is $O(\sqrt q L)$ per block, within (53b).

Let $N$ be the number of blocks, $N\asymp H/h$, and $\lambda_j=\|2q\beta k_j\|$ distance to the nearest integer. The midpoint sequence before reduction has step of magnitude $\Delta$, with $N\Delta\gg1$ by the off-center condition. For any $t\ge\Delta$, at most $O(Nt)$ indices have $\lambda_j\le t$: at each of $O(1+N\Delta)$ integer crossings or endpoints count $O(1+t/\Delta)$ indices. When $\lambda_j\le2\Delta$, the chosen mode **before** its rational coefficient is $O(|\beta|^{-1/2})$: split differences within $\sqrt{|\beta|}$ of an integer (at most $O(|\beta|^{-1/2})$ terms by the step) from the boundedly many monotone complementary intervals and use first differences. Hence the close modes cost $O(N\Delta/(q|\beta|))=O(H)$ in squared sum. For dyadic $\lambda_j\asymp t$ above $2\Delta$, first differences and the trivial bound give squared cost
$$
 \ll Nt\min(h^2/q,\ q/t^2)\le Nh.
$$
This proves (53b). Cauchy over the blocks then the circle, with $\sum_j\|A_j\|_2^2\ll X$, gives total off-center cost $\ll X\sqrt H L^2$.

**Centered pieces.** Now [C094](pass-094.md)'s completion gives
$$
 K_j(\xi)=G(b,q)K_j(\beta)+O(\sqrt q L),\qquad
 |G(b,q)K_j(\beta)|\ll
       q^{-1/2}\min(h,1/(H|\beta|)).
$$
As $q\le100h$, the integrated completion cost is $\ll X\sqrt H L^2$ as well. For $q\ge h/R$ the central term costs $\ll XL\sqrt{HR}$ by the unrestricted norms. These estimates save powers against $Xh$ because $h\gg_\epsilon H^{1/2+2\epsilon}$.

For $q\le h/R$ use the support within each block. For any $D\ge1$,
$$
 \sum_{q\le D}\sum_{b\bmod q}^{*}
 \int_{|\beta|\le1/(100H)}
 |A_j(b/q+\beta)|^2\,d\beta
 \ll \frac{h+D^2}{H}\sum_p|a_p|^2 .                                      \tag{53c}
$$
By Plancherel, integrating the squared sum on moving intervals of length $H$ is equivalent to multiplying the frequency integrand by $|\int_0^H e(\beta t)\,dt|^2$, which is $\gg H^2$ here. Each such physical interval meets only boundedly many of the supporting intervals of **length $h$**, by square spacing. Separate those pieces by Cauchy and use the [large sieve](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf#page=1) on each, costing $O(h+D^2)$ since the reduced fractions are separated by at least $1/D^2$. Integrating the local squared coefficient masses counts each coefficient for length $H$. Division by $H^2$ gives (53c).

Consequently the sum over blocks of the restricted $L^2$ norms of $A_j$ on the centered pieces through $D$ is $\ll H\sqrt{1+D^2/h}$. For a dyadic group $D/2<q\le D$ in $R<q<h/R$, Cauchy with $B$ therefore costs
$$
                 \ll Xh L(D^{-1/2}+\sqrt{D/h}).
$$
The sum fits (53a). For $q\le R$ outside the retained arcs the central bound is $\ll h/R$, so (53c) gives a cost $\ll Xh L/R$.

### The output needs short-interval control, not just a global prime theorem

For the retained arcs,
$$
 \sum_{q\le R}\sum_{b\bmod q}^*\int_{|\beta|\le R/(Hh)}
 \left|B(b/q+\beta)-\frac{\mu(q)}{\varphi(q)}
               \int v(t/X)e(-\beta t)\,dt\right|^2 d\beta
 \ll_{J,N} XL^{-N}
$$
for every fixed $N$. Apply the same moving-interval Plancherel argument to the difference measure, with interval length $U=Hh/(10R)$. On each unit class the [Koukoulopoulos Theorem 1.2](https://arxiv.org/pdf/1405.6592#page=3) mean absolute error for the unweighted-by-$v$ prime log sum on these intervals is $\ll XU L^{-N'}$ in integral form, for any prescribed $N'$, over the fixed dyadic translates needed on this support. Here $U=X^{3/4+\epsilon+o(1)}$ and the moduli are polylogarithmic. Multiply by the trivial maximum $O(UL)$ for the squared integral, and sum the classes with their additive phases: their main coefficient is $\mu(q)/\varphi(q)$. Nonunits contain no support primes. Freezing $v(t/X)$ inside a moving interval costs $O(U^2L/X)$, negligible since $\epsilon<1/4$. The log costs for all classes and centers are absorbed by $N'$. Divide by $U^2$ to prove the estimate. With (53c), this replacement costs $\ll Xh L^{-J}$.

Extend each principal $\beta$ integral to the real line: the transform of the smooth density has tail $O_N((h/(RH))^N)$ in absolute integral, enough even for all centers since $\sum_j\|A_j\|_\infty\ll X$. Fourier inversion gives $v((p+d_k)/X)=1$; summing $G(b,q)e(bp/q)$ over reduced numerators gives exactly the Ramanujan mean in $C_R$. This proves (53a).

### Return to individual neighborhoods

Replace $C_R$ by the positive product $C(p)$ of C094 at total cost $O(Xh L^{-J})$ by its same CRT square estimate over $p\asymp X$ (the errors before Cauchy are $O(XR^{-1+o(1)}+X^{.2+o(1)})$). For every root the reciprocal sum on primes of the tiled interval is $\ll H/L$ by the C094 tilted sieve at that interval length. Outside $O_A(HL^{-A})$ roots the tiled interval contains $\gg H/L$ primes: apply the same Koukoulopoulos theorem at modulus one to moving subintervals of half its length. If the whole interval has fewer than a sufficiently small multiple of $H/L$ primes, its inner subintervals for a set of translates of length $\gg H$ have log-count deficit $\gg H$. Such translate sets are disjoint across roots, proving the claimed exclusion by the integrated error.

Thus $\sum_{p\ {\rm prime\ in\ tile}} C(p)\gg H/L$ by Cauchy on each remaining root. By (53a) with $J>A+3$, outside the same type of exclusion the actual double sum on that root is $\gg Hh/L$. Divide by the maximum prime log to get $\gg HW/L^2$ actual pairs in its neighborhood. Finally [C059](pass-059.md)'s four-shift sieve gives a second moment $\ll W H^2/L^4$ there: use the translated interval of length $W$, sieve radius $W^{.01}$, and note that the distinct shift difference products are $W^{O(1)}$ and $W^{.1}=o(H)$. Cauchy after discarding starts with fewer than a small multiple of $H/L^2$ pairs proves (53).

**Limit.** The saving uses multiple shifts of the start. At $h=1$ the completion and off-center errors do not fit the desired scale. The exact erasure of a square row in (51) and the large complementary charge in (49) are not resolved by neighboring successes.

## C2. Short-mask genuine pairs in each polylogarithmic progression inside every $6X^{.525}$ interval

Let $L=\log X$, fix $A>0$, and take either row:

| test | $M$ | start interval length $H$ |
|---|---:|---:|
| short | $\lfloor\sqrt X/3\rfloor$ | $6X^{.525}$ |
| longer | $\lceil X^{.52501}\rceil$ | $M L^{100(A+1)}$ |

In both cases use **all** $2M<k\le2.1M$. Let $J\subset(X,2X]$ be any interval of length $H$, $r\le L^A$, $a\bmod r$ arbitrary. Set $\mathcal B_r(a)=\{b\bmod r:((a+b)(a+b^2),r)=1\}$ and $C_r(a)=r|\mathcal B_r(a)|/\varphi(r)^2$ as in [C059](pass-059.md). This set is nonempty by CRT and the local root counts. For all sufficiently large $X$,
$$
 \boxed{\displaystyle
 \gg_A H/r\ \text{starts } n\in J,\ n\equiv a\pmod r,\ \text{each have }
 \gg_A C_r(a)M/L^2\ \text{genuine simultaneous prime pairs in this window}.} \tag{54}
$$
The short row is inside $0\le k\le\lfloor\sqrt X\rfloor$. This lowers the interval exponent from [C061](pass-061.md) on **polylogarithmic** progressions only; it neither retains the full previous modulus range nor its much shorter offsets of order $\sqrt H$. This is a positive proportion, not an almost-all or specified-start assertion. The two rows are separate conclusions.

### Fourier transfer in one offset class

We give a proof using genuine primes directly, so (54) need not depend on the fine zero estimates of C093. Keep the middle third $I$ of $J$ and $d_k=k(k-1)$ from [C094](pass-094.md). Take $R=L^{100(A+1)}$, so $H/M\ge R$ eventually in both rows. Replace the long-output function by $\Theta(m)v(m/M^2)$, with $v$ smooth, compactly supported in $(1,40)$ and one on $[3,30]$. This contains all $(p+d_k)/M^2$ with $p\in I$ in both rows. The corresponding principal density in (52a) is $v(m/M^2)$, by [Siegel-Walfisz](https://arxiv.org/pdf/2108.10878#page=3) with partial summation on the retained arcs. All frequencies and transform estimates of C094 still use $M^2$.

For fixed $b\bmod r$ take $K_b$ restricted to $k\equiv b\bmod r$. Use Dirichlet denominators $q\le100rM$, $|\beta|\le1/(100rMq)$. The completion at $\xi=h/q+\beta$ is
$$
 K_b(\xi)=G_b(h,q)K(\beta)+O(r\sqrt q\log(2qr)),\quad
 G_b(h,q)=\frac1{[q,r]}
       \sum_{\substack{u\bmod [q,r]\\u\equiv b\bmod r}}
                         e(hu(u-1)/q),\qquad |G_b|\le\sqrt{2/q}.
$$
Here $K(\beta)$ remains **unrestricted**. Expand the progression by $r$ additive characters, each with factor $1/r$. For each character the rational quadratic coefficients of (52a) are merely shifted by a multiple of $1/r$. Their frequencies are spaced $1/q$ and noncentral ones are at least $1/(qr)$ from the integers. The same first-difference bound therefore costs $O(\sqrt q(r+\log(2q)))$ per shifted expansion before averaging, proving the formula.

In C094's estimates the normalized integrated completion error is now $\ll L^2r^{3/2}\sqrt{M/H}$ and the total normalized central cost outside the retained arcs is $\ll L^3(R^{-1/2}+\sqrt{rM/H})$. The integral extension still costs $O(R^{-1/2})$. Consequently for any coefficients $|a_p|\le1$,
$$
 \sum_{p\in I}a_p\sum_{k\equiv b\ (r)}\Theta(p+d_k)
 =\frac{\#\{k:2M<k\le2.1M\}}r\sum_{p\in I}a_p C_{R,r,b}(p)
       +O_A(HM L^{-20(A+1)}),                                          \tag{54a}
$$
where $C_{R,r,b}$ has C094's Ramanujan sum formula but the mean over $u$ is over $u\bmod [q,r]$ **conditioned on $u\equiv b\bmod r$**. The $1/r$ is already outside.

### The arithmetic factor and the distinction between $p$ and $n$

On odd integers $p$ with $(p+d_b,r)=1$, the complete product is
$$
 C_{r,b}(p)=\frac r{\varphi(r)}\,2^{1_{2\nmid r}}
 \prod_{\substack{3\le\ell\le R,\ \ell\ {\rm prime}\\\ell\nmid r}}
       (1-x_\ell(p)),\qquad x_\ell(p)=\frac{(\frac{1-4p}{\ell})}{\ell-1}.
$$
Indeed for $\ell\mid r$ the conditional Ramanujan mean is $-1$. For odd $\ell\nmid r$ the mean is unchanged, and the parity factor is counted once. Replacing $C_{R,r,b}$ by this product in (54a) on the indicated support preserves its error. To verify this, pull out the indices on primes of $2r$; their absolute coefficient sum is $\ll r/\varphi(r)$. All omitted indices off $2r$ exceed $R/(2r)$. As in C094, truncate these latter indices at $H^{.1}$ with a uniform error smaller than every inverse log power. After writing the local factors on $2r$ as constants one can bound the square sum over the permitted $p$ by the one over **all integers** in $I$ of that extended difference. Orthogonality there gives
$$
 \ll (r/\varphi(r))^2\{H(R/(2r))^{-1+o(1)}+H^{.2+o(1)}\}.
$$
This suffices by Cauchy.

Since the coefficients are arbitrary, choosing the signs of the errors gives an extra interpretation. Apart from $O_A(H L^{-A})$ **integers $p$ in $I$**, every odd $p$ has
$$
 \gg_A M/(\varphi(r)L\log L)
$$
offsets giving $p+k(k-1)$ prime in each legal class $b$, simultaneously for $r\le L^A$. Indeed the product is $\gg (r/\varphi(r))/\log R$ by Mertens and $\prod_{\ell>2}(1-(\ell-1)^{-2})>0$; apply Markov at half this lower main term in (54a), then sum over $O(L^{2A})$ classes. This is **not** an almost-all result on $n$: as $k$ varies, the start $p-k$ moves.

### Get the full average size and a positive proportion of starts

Fix $b\in\mathcal B_r(a)$ and now take primes $p\equiv a+b\bmod r$ in $I$. There are $\gg_A H/(\varphi(r)L)$ of these by [Alweiss-Luo, Theorem 2.3(i)-(iii)](https://arxiv.org/pdf/1707.05437#page=8): use $x=2X$, the upper endpoint of $I$ as $y$, $z=h=H/3\ge x^{.525}$, and modulus bound $L^A\le z x^{-.525+\epsilon_{\rm AL}}$. Take the error exponent larger than $A+2$ and use the minorant only for prime **counts**.

On exactly this class
$$
 \sum_{p\in I,\ p\ {\rm prime},\ p\equiv a+b\ (r)}
 C_{r,b}(p)^{-1}\ll H/(r L).
$$
Repeat C094's tilted positive-product sieve on the progression. The inverse product contributes a factor $\ll\varphi(r)/r$ times the product of $1+x_\ell(p)$ off $2r$. Sieve only primes not dividing $r$, with the same tilted probabilities there. The denominator is now
$\gg\sum_{d\le H^{.1},\ (d,r)=1}\mu^2(d)/\varphi(d)\gg (\varphi(r)/r)L$
by extending the omitted-prime part of the unrestricted sum. The progression length factor is $H/r$, the displayed two changes cancel, and the same $H^{.6+o(1)}$ truncation and period error fits by CRT off $r$. This proves the claim.

By Cauchy the sum of $C_{r,b}$ over these primes is $\gg_A Hr/(\varphi(r)^2L)$. Thus (54a) and division by the maximum prime log give $\gg_A HM/(\varphi(r)^2 L^2)$ **actual pairs** in this cell. All have $n=p-k\in J$, $n\equiv a\bmod r$. The [C059](pass-059.md) four-shift bound for their row count $N_b(n)$ gives
$$
 \sum_{n\in J,\ n\equiv a\ (r)}N_b(n)^2\ll
 \frac Hr\left(\frac{Mr}{\varphi(r)^2 L^2}\right)^2.
$$
As in C094, the collision products are $H^{O(1)}$, and $r H^{.1}=o(M)$ in both rows. Sum the first moments over legal $b$ and use Cauchy over $b$ for the second moment, costing $|\mathcal B_r(a)|^2$ times this upper. A final Cauchy on the rows after removing those below a small multiple of $C_r(a)M/L^2$ proves (54). No passage from an arbitrary large family of starts to a single member is asserted.

**Mutual checks.** C2 checked the square-spacing support, off-center resonant block counts, centered groups, both short-interval inputs and translated four-shift moment. C1 checked both AP scales, progression completion and coprimality factors, reciprocal sieve, short linear prime supply and distinction between fixed linear value and fixed start. These are internal deductions, not an external validation. Council and handoff follow separately.
