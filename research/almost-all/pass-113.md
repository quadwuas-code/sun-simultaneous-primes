# A113: Separate tile parity from the norm lattice and recover local votes from composites

## A1. The same norm lattice can hide a large change of mark collisions

Here is an obstruction to inferring [A110 (2)](pass-110.md) from its divisor moments. This is a pair of **artificial laws**, not a replacement admissible in the proof. Freeze every true $Q=r^2+k^2$, all the original box and tile boundaries, and the indicator of $P^-(P)>w=L^{4000}$ at each site. We will resample the linear **integer** at eligible sites, so the new integer need not be $r^2+k$. Retain the actual marked norm shapes, the neighboring isolation test on the resulting labels, and the original square weight $t$ with those labels substituted.

In this section the expectations include the artificial law as well as the uniform tile. Use subscripts I and S for independent and shared signs, and $\widehat R$ for the corresponding [A111](pass-111.md) statistic. We obtain
$$
 \begin{split}
 &\mathbb E_{\rm I} c,\ \mathbb E_{\rm S}c\longrightarrow v,\qquad
          \limsup\operatorname{Var}_{\rm S} t<1.223,\\
 &\mathbb E_{\rm S}(ct)-\mathbb E_{\rm I}(ct)=o(1),\qquad
 \boxed{\ \widehat R_{\rm S}-\widehat R_{\rm I}
          \le -v^2+v/B+o(1),\qquad \limsup\widehat R_{\rm S}<-46.5.\ }   \tag{1}
 \end{split}
$$
Thus even the mixed mark-to-**all**-weights moment can stay fixed while the needed mark-to-**unmarked** moment falls. These are statements about averages of the laws, not claims for individual realizations.

### Independent integer draws conditional on a tile sign

Only inside the box at sites with both values avoiding primes through $w$ resample $P$. Let $\nu$ be uniform on integers in $I=(1.1Y,1.8Y]$ avoiding those primes, with no squarefree requirement. Write $m=\int\mu\,d\nu$ for the mean of the Moebius function. Call $Q$ special when it is squarefree of order two to five with least factor at least $Y^{.066}$. Use plain $\nu$ at nonspecial sites. At special sites use
$$
                 d\nu_\sigma=\frac{1+\sigma\mu}{1+\sigma m}\,d\nu,
 \qquad \Pr(\sigma=\pm1)=(1\pm m)/2 .
$$
In I choose each sign separately, in S one per tile. All draws are independent given the signs. This gives exactly the same one-site law, and even the joint law on all prime-$Q$ sites is unchanged **between models**. A special site on a plus tile has zero chance of prime linear label.

For every divisor sum $T$ with coefficients as in [A087 (1)](pass-087.md) through $Y^{2/3}$,
$$
 \int T\,d\nu_\sigma
 =\int T\,d\nu+O_A(L^{-A})
 =\sum_{d\ \text{supported above }w} c_d/d+O_A(L^{-A}).
$$
For the first equality use A087's one-dimensional cancellation on the linear side, including $T=1$; the ordinary Moebius function already vanishes on repeats. Its proof applies to the two endpoints of $I$ separately. For the second, use adjacent Bonferroni depths near $(\log L)^2$; the total rounding cost before normalization is $Y^{2/3+o(1)}$ and the factorial tail saves arbitrary logs. The denominator is asymptotic to $|I|V_w$.

### Why the original weight moments still apply

Expand the at most four copies of A110 (3) in $t,t^2$ conditional on signs. The linear label at any one site is tested at level at most $4\rho/1.5<2/3$. At fixed norm its coefficient at an lcm $d$ costs at most $O(\tau(d)^4\tau(Q)^4)$, by listing divisors in each copy. Thus the previous transfer applies with an extra $\tau(Q)^4$ factor in the error, harmless after averaging: the norm representation bound and ordinary divisor moments pay every fixed power, including products at two positions by Cauchy. The $O(L^2)$ shifts and normalization cost at most fixed log powers. Consequently the linear model is exactly the independent $1/q$ calculation up to negligible error, allowing shared primes across labels.

For the remaining actual norm divisibilities apply [A107 (2)](pass-107.md) with $d_P=1$, retaining the two original small-prime conditions and tile periods, and using smooth outer and inner brackets on the nonnegative averaged squares or products. For each list of norm divisors the remaining linear sum in absolute value costs at most $L^{O(1)}$ by the lcm probabilities. The norm lists cost at most $Y^{4\rho}$ before divisor multiplicities, so the same moving slack as in A110 pays the discrepancy. The norm density error above $w$ is the same $O(q^{-2})$ per prime as before, while the small-prime densities are unchanged. This gives A110 (4), **including the diagonal**, under either law, hence its mean and variance bounds. This step does not presume any pair asymptotic for the special norms.

### Price isolation and compare signs

Write $c'$ before imposing isolation. By the prime number theorem the plain prime probability is $\pi_0\sim1/(LV_w)$. At a special eligible site the conditional probability is zero or $2\pi_0/(1-m)$. Therefore $\mathbb E c'\to v$ by the wheel transfer of [A099 (3)](pass-099.md) as used in [A103](pass-103.md), here at $w=L^{4000}$: the same squared-log depth uses $Y^{o(1)}$ moduli. The log-weighted $Q$ count uses $\log Q=L+O(1)$. Also $c'\le t$ because each such prime-and-shape position has unit square weight.

In fact $\mathbb E(c'-c)^2=o(1)$ for both laws. Here are details to retain the original radius and outside-box tests.

* By A103's argument, requiring the **original** isolation loses $o(1)$ from $\mathbb E c'$: the wheel multiplier costs $O(\log L)$ and there are $O(L^{.8})$ shifts. A resampled neighbor has chance $\ll\log L/L$ of missing all primes through $Y^{.0001}$, uniformly even conditional on the signs and the center draw. Indeed there are $O(Y/L)$ such integers, by the fixed-floor count (or the upper sieve). This extra loss is $o(1)$ too. This handles the diagonal in the second moment.
* For ordered distinct proposed centers in one tile the conditional prime probability costs $L^{-2+o(1)}$. Both original norms are rough. For a fixed nonzero relative shift such sites number $O(Y L^{-2+o(1)})$ by A103 (2). Shifts within the isolation square therefore cost $O(L^{-.2+o(1)})$ or less after the $O(L^2/Y)$ tile normalization. For other shifts, a resampled neighbor debits an additional $O(L^{-.2+o(1)})$ by the union bound just used. For an original obstruction, one of the shifted values at a **third** position must be rough at $.0001$. For fixed two shifts the number is $O(Y L^{-3+o(1)})$ by the same A103 proof with the two center norms and this third polynomial: they are distinct irreducibles in $k$, resultants nonzero and polynomially bounded, with at most six roots per good prime and the same available radius. Sum over $O(L^2)$ first shifts and $O(L^{.8})$ second shifts. The total after prime probabilities and normalization is $O(L^{-.2+o(1)})$. This bounds even $\mathbb E[(c'-c)c']$.

Thus one may use $c'$ throughout (1) up to $o(1)$ by Cauchy. In $c't$ the identical-site term equals $c'/B$; on distinct sites the second position's conditional weight mean is independent of the sign up to arbitrary log savings with the same divisor factors as above. Hence this moment agrees. In contrast, for $c'^2$ every distinct proposed pair has its joint prime probability multiplied by $2/(1-m)$ under S relative to I. Therefore
$$
 \mathbb E_{\rm S}c^2-\mathbb E_{\rm I}c^2
 =\mathbb E_{\rm I}c^2-v/B+o(1)\ge v^2-v/B-o(1).
$$
Finally, by the half of the tiles with no possible marks, Cauchy gives $\mathbb E_{\rm S}c^2\ge2v^2-o(1)$. Along a subsequence with $\operatorname{Var}_{\rm S}c\to z\ge v^2$, the upper on $\widehat R_{\rm S}$ is $-z+\sqrt{1.223z}<-46.5$ since $v>7.40036$. This proves (1).

What is missing from the example is decisive: the linear integer at a neighboring position is no longer an exact translate determined by the original row and offset. A proof can exploit that identity. Neither law gives a bound against the genuine marks.

## A2. Approximate the local vote test by one signed sum on two composites only

Keep the **actual** [A110](pass-110.md) fixed-$m$ cell, joint row factor, block units $U$, ordinary weights and $W_*$. We construct an observable $V$ using only offsets with **both values composite** and a computable sieve-center constant. It obeys
$$
 \boxed{|W_*-V|\le.162297+o(1),\qquad
       \limsup V\le .08770\ \Longrightarrow\ \limsup W_*<.25.}       \tag{A2.1}
$$
Unlike [A112](pass-112.md)'s pooled comparison, this uses the signed sum inside **each** block before the positive part. The sufficient upper on $V$ is open. This is not an improvement in the unconditional upper for $W_*$.

### Make two cheap weights take the values one and zero in the model

Use [A099](pass-099.md)'s two independent large-prime hit laws, $w=L^{4000}$ and $\mathcal L=LV_w$. For a one-side divisor polynomial $D$ write $[D]=\mathcal L\mathbf E D$ for its price above $w$ (no small-prime indicator inside $\mathbf E$). Throughout, a physical two-variable expression is set to zero unless **both** values avoid primes through $w$.

Let $J_i(s)$ be the one-side positive square of [A071 A2](pass-071.md), using all available labels on side $i$ between $w$ and $X^s$, at radius $X^s$. Thus $J_i(s)=1$ on prime values, its divisor level is $2s$ in exponent notation, and $[J_i(s)]\to1/s$ by the one-side orthogonality and initial volume in A071. With $(s_P,s_Q)=(.12,.10)$ and $(t_P,t_Q)=(1,0)$ form
$$
 T_i=J_i(s_i)-
  \frac{[J_i(s_i)]-t_i}{[J_i(s_i/2)]-[J_i(s_i)]}
                     \big(J_i(s_i/2)-J_i(s_i)\big).
$$
These are bounded linear combinations for large $X$, with $[T_P]=1,[T_Q]=0$ **exactly** but $T_i=1$ on either corresponding prime. Signs are essential here.

### Put a midpoint on each prime margin

For the linear side use rough floors $p=.080,z=.04125,b=.0739$ at level $.3318$; for the norm use floor $q=.045$ at level $.2488$. In the norm weights omit inert primes above $w$. On physical prime-bearing sites they cannot hit below the floor: an inert prime dividing $Q$ divides $r,k$ and hence both $P,Q$, which exceed it. At each floor take upper and lower divisor sieves $U_j,L_j$ on active primes above $w$, both equal to one at a prime argument. Use A099's upper and [A100 (5)](pass-100.md)'s finite-dual lower, normalized as in [A092](pass-092.md): divide the lower by its value on zero hits. That value is at most one, and bounded away from zero since the positive lower price divided by the model rough price is a lower bound. Division preserves the lower inequality (nonpositive on hits), improves its expected price and keeps the coefficients log-bounded. Any such fixed choices independent of the rows and blocks suffice.

Put $S_j=(U_j+L_j)/2$ and set
$$
 A=S_p-S_z+S_b,\qquad D=S_q,\qquad
              \zeta=T_PD+AT_Q-T_PT_Q .
$$
Use the common small-prime rule above. Define
$$
 C_0=\frac1U\sum_{\substack{k\text{ in block}\\ P,Q\ {\rm composite}}}\zeta,
 \qquad V=\mathbb E([D]-12.50-C_0)_+ .                              \tag{A2.2}
$$
Use the original offset class throughout. No squarefree deletion is made in this new sum. Repeated factors in the *original votes* are treated separately below.

The **gross** sum of $\zeta/U$ on each block equals $[D]$ with $o(1)$ error in weighted $L^1$. Indeed use [A107 (A2.2)](pass-107.md)'s joint transfer on the three level pairs
$$
    (.24,.2488),\qquad (.3318,.20),\qquad (.24,.20).
$$
Each meets all four strict inequalities; the expensive pair $(.3318,.2488)$ is never needed locally. The model gives $[T_P][D]+[A][T_Q]-[T_P][T_Q]=[D]$. To detail the interval step for signed weights, dominate by a fixed sum of nonnegative products: replace $T_i$ by the absolute-coefficient linear combination of the two squares, and $|S_j|$ by $U_j+(U_j-L_j)/2$. These have bounded prices and the same levels. Smooth the interval within a fixed transition width on the scaled block, charge that strip by the dominating products and let the width tend to zero after the limit. A107's RMS saves a power for each fixed smoothing; small-prime approximation and coupling cost $o(1)$ by the same absolute expansions as A071 and A100. The power-small exceptional and final merged blocks cost $o(1)$ even using the physical divisor bounds $X^{o(1)}$ and $h/U\ll L^2$.

### Price the error on actual prime-bearing offsets without selecting blocks

When $P$ is prime, $\zeta=D$ on presieved points; when $Q$ is prime, $\zeta=A$. At a prime pair both readings give **one**, not two. If either value fails the common small sieve all votes vanish. On the first prime column the difference from the true rough indicator is bounded by $(U_q-L_q)/2$; on the second, by $\sum_{j=p,z,b}(U_j-L_j)/2$ for the signed linear bands. These comparisons initially ignore squarefreeness of the rough partner. Enforcing it changes the true votes by $o(1)$ by [A105](pass-105.md)'s repeated-factor bound; no weighted square deletion is needed.

The four widths are nonnegative, so **sum them globally** on the corresponding genuine prime columns. The resulting normalized upper is
$$
                    \tfrac12\sum_{j=p,z,b,q}([U_j]-[L_j])+o(1).
$$
Indeed [A099](pass-099.md)'s direct and genuine-norm prime transfers with its same level slack give the respective prices. Its ordinary extraction for a nonnegative width also works here: dominate each prime indicator by an opposite-side upper at that side's full level, multiplying by the width. This product has bounded price and A070's full-row mean-square control, including the pre-sieve as in A099. The lower coefficients only add log powers. The frozen versus original bump costs a power times $X^{o(1)}$ for these arrays. No true norm-prime distribution on arbitrarily selected blocks has been assumed.

Thus the weighted absolute error between $Z$ and $[D]-C_0$ is at most this same amount up to $o(1)$. Apply the unit Lipschitz bound for the positive part to get (A2.1). In particular this approximation does not negate the A112 obstruction: $C_0$ selects **actual composites on both sides**, not just short divisibilities.

### Replay

Use [A095](pass-095.md)'s integer arrays at $N=200000$, through $9N$ to cover the smallest floor, in upper/lower units of $10^{-12}$.

~~~python
s=[sieve(66360,j) for j in (16000,8250,14780)]+[sieve(49760,9000)]
assert s==[(6911914657414,7126008305582),(13611103990198,13611177701953),
           (7547904648179,7648066379844),(12471738905353,12482001944478)]
assert sum(u-l for l,u in s)==324592130713<2*162297000000
assert 162297+87700<250000
~~~

**Mutual checks.** A2 checked the conditional sign laws, linear divisor level, norm-only discrepancy, isolation RMS, mixed moment and model gap. A1 checked the three level pairs, price calibration, lower normalization, inert exclusion, prime-column extraction and four replay widths. Both approve.

**Milestone 50/100 (+0).** The model obstruction leaves physical square-start correlations open. The actual local prime-bearing statistic admits a composite-only approximation, but the needed bound on that approximation is unproved.
