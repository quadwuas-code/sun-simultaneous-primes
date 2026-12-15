# B111: Charge the common-start loss and control a growing signed wheel

**45/100 (+0).** B1 bounds the actual mixed charge on arbitrary sets, including the exceptional wave and every start in the deficient prefix. B2 reduces a quantitative improvement to a simultaneous progression comparison at a finite log-power level. The resulting absolute bounds do not settle one prescribed input. These are internal deductions.

## B1. Price the true clipped mass on arbitrary sparse sets, even with the exceptional wave

Keep all notation of the [110 handoff](handoff-110.md), in particular the **actual** high-half $D_n$ and the original [C096 (56)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9cc5dc087f965a509d3a07f79d4ec81f695b6135/research/factor-geometry/pass-096.md) signed loss $S_n$. For **any** subset $A$ of $t\ge1$ starts of the shell and each fixed $K>0$,
$$
 \boxed{\displaystyle
 \sum_{n\in A}D_n^2\,\frac{|S_n|}{M}
 \ll_K \frac{t}{L}\log(2+\log(2X/t))+X L^{-K}.}                          \tag{A}
$$
In particular [B110 (C)](pass-110.md) gives $o(X/L)$ for Council 110 (1), not just $o(X)$ rows. A bound $|E|\ll_B XL^{-B}$ for every fixed $B$ at the **same** threshold would give $\ll_K XL^{-K}$ for every fixed $K$. Neither pays the unnormalized $L^{-3}$ price. The absolute upper in (A) controls the positive clip, not a change of that clip in the target; in particular it is *not* a signed cancellation estimate.

### Concentrate the high amplification before paying the long loss

Write $s_c=M_c/P$ in [B096 (2)](pass-096.md). That bound gives $D_n\ll1+1/\max_c s_c$, where taking the best of the four classes matters. By [B092](pass-092.md)'s class-scale proof and [B069](pass-069.md), $s_c\asymp1$ unless the active real wave has quadratic sign $+1$ on **every** legal lift in the class. In the latter case $s_c\asymp\Delta=1-X^{2(\beta-1)}$. Keep the single shell-wide conductor $w$ of [B090](pass-090.md); these constants concern the fixed powers in the actual high test, not C096's projector.

If all four classes have this sign, then $w\mid120n$. Indeed each odd prime $\ell\ge7$ of $w$ not dividing $n$ would permit **both** signs locally. The complete sum of the Legendre symbol of $f(v)=n+(v-n)^2$ is $-1$: count the solutions of $y^2-(v-n)^2=n$ by factoring. Removing $v=0$ changes the sum by at most one, and the zeros of $f$ cost nothing. At least $\ell-3>2$ legal classes remain. Hold other legal coordinates fixed and use CRT. The odd conductor is squarefree and the dyadic part divides eight, proving the divisibility.

Thus $D_n\ll1$ unless this divisibility holds and $\Delta<1/2$. In that case $(1-\beta)L\ll1$, so [Siegel's theorem as stated by Wright, p. 3](https://arxiv.org/pdf/2111.14054v5#page=3) gives $w\gg_B L^B$ for every fixed $B$ and $\Delta^{-2}\ll w^{1/2}$, ineffectively. There are $\ll X/w$ such rows since $w\le X$. By [B104](pass-104.md)'s uniform candidate bound and $|x_k|\ll L$,
$$
 \frac{|S_n|}{M}\ll G_z(n)=V(z)S_z(n)\ll S_z(n)/L\ll1,\qquad z=X^{1/2200000},
$$
where $S_y(n)$ denotes **B110's positive local product**, not the signed $S_n$. Hence even the exceptional contribution on the whole shell is $\ll X/\sqrt w\ll_K XL^{-K}$. It is included in this error, **not** excluded from the singleton test.

### Moderate moments of the positive local product

For the other rows, [B104 (1)](pass-104.md) with sufficiently large fixed powers permits $S_z(n)\le2S_Z(n)$, $Z=L^{B_K}$, except at total cost $\ll_K XL^{-K}$ by the previous uniform bound. Here is a bound uniform through $1\le r\le(K+3)\log L$ for integer $r$:
$$
       \left(\frac1X\sum_{X<n\le2X} S_Z(n)^r\right)^{1/r}
                 \ll_K \log(2+r).                                     \tag{1}
$$
The primes $\ell\le10r$ cost $O(\log(2+r))$ before taking the power by Mertens. For larger primes let $f_\ell$ denote their local factors. We have $f_\ell=1+O(1/\ell)$ and complete mean $1+1/(\ell-1)^2$ by [B105](pass-105.md). Thus $e_\ell=f_\ell^r-1$ is $O(r/\ell)$ pointwise with complete mean $O(r^2/\ell^2)$ by the binomial expansion. In $\prod(1+e_\ell)$ truncate at order $\lceil(\log L)^4\rceil$. The uniform absolute tail is $o(1)$ by the exponential-series tail at argument $O(r\log\log Z)=O_K((\log L)^2)$. The retained terms have periods, count and sup norms all $X^{o(1)}$, so replacing their shell means by complete means costs $X^{-1+o(1)}$. By CRT their summed complete means are bounded in absolute value by $\exp(O(r^2\sum_{\ell>10r}\ell^{-2}))\le\exp(O(r))$, proving (1).

When $t\ge XL^{-K}$ take $r=\lceil\log(2X/t)\rceil$ in (1) and apply Hölder; $(X/t)^{1/r}\le e$. For smaller $t$ simply use the uniform bound on the nonsuppressed contribution per row. This proves (A) without presuming that membership in the deficient prefix, high deficit or positive-loss set is independent of any other test.

## B2. A finite-level, two-sided cost for the growing quadratic wheel

Keep [B110](pass-110.md)'s $H,L,\lambda,\lambda_0,w,z,b$ and write $a(m)=\mathbf1_{P^-(m)\ge z}$. Put $\mathcal W_\rho$ for the unrestricted normalized smooth sum of [B108](pass-108.md), $\mathcal W_{\rho;q,r}$ for its restriction to $m\equiv r\bmod q$. For fixed $B>0$, let $Z=L^B$, $D=28B+1$, $G_Z=\prod_{\ell\le Z}(1-g_n(\ell))$ as in the [110 handoff](handoff-110.md) and $I(m)$ the indicator that no such prime divides $n+(m-n)^2$.

Here is a **sufficient ordinary class comparison**, not an inference of uniformity from fixed moduli. At a start $X<n\le2X$ suppose simultaneously for $f=a,b$, $1\le q\le L^D$ and every unit $r\bmod q$ that
$$
 \left|\mathcal W_{\lambda;q,r}f(n)-
        \frac{\mathcal W_{\lambda_0} f(n)}{\varphi(q)}\right|
         \ll L^{-2D-5}.                                             \tag{B1}
$$
Then for all sufficiently large $X$,
$$
 \left|\mathcal W_\lambda(bI)(n)-G_Z\,\mathcal W_{\lambda_0}b(n)\right|
       \le .0014\,G_Z/L,\qquad
 \mathcal W_\lambda(bI)(n)\ge .068\,G_Z/L .                           \tag{B2}
$$
The precision in (B1) is **absolute**. An $o(1)$ asymptotic in each class cannot simply be summed.

### Signed truncation

Use the groups $y_i<\ell\le y_i^2$ where $y_i=Z^{2^{-i-1}}$, $i=0,1,\ldots$, as long as $y_i\ge y_*$ for a sufficiently large absolute constant. Impose the remaining core exactly: its prime product is bounded by the fixed primorial through $y_*^2$. For an indeterminate $m$, let $x_\ell=\mathbf1_{\ell\mid n+(m-n)^2}$, $I_i=\prod_{\ell\text{ in }i}(1-x_\ell)$, and $I_*$ the corresponding core product. With $e_j$ the elementary symmetric sum of the $x_\ell$ in the indicated group, put
$$
 t_i=12+2i,\quad U_i=\sum_{j=0}^{t_i}(-1)^j e_j,\quad E_i=e_{t_i},\quad
 U=I_*\prod_i U_i,\quad T=I_*\sum_i E_i\prod_{j\ne i}U_j .
$$
Adjacent Bonferroni gives $0\le I_i\le U_i$ and $U_i-I_i\le E_i$. Telescoping therefore gives $0\le U-I\le T$. Since $-6a\le b\le a$ on the relevant range by B110,
$$
                         bU-aT\ \le\ bI\ \le\ bU+6aT.                 \tag{B3}
$$
This pays both signs; applying a lower sieve directly to $b$ would not do so.

Each monomial in $U,T$ is indexed by a squarefree $q$ bounded by a fixed constant times
$Z^{\sum_{i\ge0}(12+2i)2^{-i}}=Z^{28}$, hence $q\le L^D$. Its coefficient has magnitude at most one for $U$ and at most the number of groups for $T$. All $m$ charged by $a$ or $b$ are units modulo $q$ eventually because $Z<z$. Applying (B1) over at most $q$ roots per modulus therefore replaces $\mathcal W_\lambda(fU)$ or $\mathcal W_\lambda(fT)$ by $\mathcal W_{\lambda_0} f$ times the CRT expectation of the polynomial with total error $O(L^{-4})$. Here the expectation uses independent Bernoulli variables of means $g_n(\ell)$: this is **exactly** the fraction of units satisfying the indicated congruences by CRT, not a statistical assumption about the short interval.

### Relative rather than absolute cost

In each noncore group $\sum g_n(\ell)\le 1.5$ and $G_i=\mathbb E I_i\ge e^{-2}$ by $g_n(\ell)\le2/(\ell-1)$, Mertens and $2\log 2<1.5$, taking $y_*$ large. Thus
$$
 0\le \mathbb E U_i/G_i-1\le \mathbb E E_i/G_i
       \le r_i=e^2\,1.5^{t_i}/t_i!,\qquad \sum_i r_i<2.1\cdot10^{-6}
$$
by the first term and ratio $\le 2.25/(13\cdot14)$. Multiplication over groups gives $0\le\mathbb E U-G_Z\le\mathbb E T\le G_Z e^{\sum r_i}\sum r_i<3\cdot10^{-6}G_Z$. The exact core causes no loss. In particular $G_Z\gg(\log Z)^{-2}$ by B110 and Mertens.

For the unrestricted long mean B110 gives $(.070-o(1))/L\le\mathcal W_{\lambda_0}b\le\mathcal W_{\lambda_0}a\le64/L$. For the last inequality use its (7) for $1\le j\le7$ prime factors, discarding the negligible repeated factors: after division by $j!$, bound the last reciprocal by $1/.14$ and integrate the first $j-1$ over $[.14,1]$. The total constant is at most $(1/.14)\exp(\log(1/.14))<52$. Now (B3) gives absolute error at most $7\cdot64\cdot3\cdot10^{-6}G_Z/L+O(L^{-4})$, proving (B2). Increasing the initial even order makes the fixed relative error as small as desired, with a correspondingly larger fixed $D$ in (B1). Establishing (B1) with a sufficient exceptional-set estimate remains separate.

**Mutual checks.** B2 checked B1's choice of the best class, legal signs, conductor divisibility, suppression cost, candidate count, CRT moments and the small-set split. B1 checked B2's signed inequalities, the distinct ordered triple correction, total divisor level, first tail and ratio, long rough mean and both margins. Signed: sun_r21_b1 and sun_r21_b2.
