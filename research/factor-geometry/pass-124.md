# C124: A sparse product median and a bounded model in prime-weighted mean square

**55/100 (+0).** A near-square signed criterion survives two sparse samples, and the long-window linear prime can be replaced even against genuine quadratic prime weight. Neither is an individual-start lower bound.

## C1. An equivalent median test with fewer than $X^{.224}$ signed records

Use [C123 (109)](pass-123.md)'s exact $R,C_{mj},c_m$ and product coefficients. Collect the signed box terms with the same **ordered** factor pair $(a,b)$ into $z_{a,b}$, so $z_j=\sum_{ab=j}z_{a,b}$. Nonzero coefficients have $a,b\ll X^{2/3}$, $X<ab<5X$, and $|z_{a,b}|\le X^{o(1)}$. The following is a **new draw**, not the old $qr$ shift restriction.

* Draw one uniform prime $d\in(D,2D]$, $D=X^{.7584}$. Independently conditional on $d$, take uniform residues $i,j$ and a uniform **nonzero** slope $t\bmod d$.
* Keep the triples $m,a,b$ with $m\equiv i,\ a+tb\equiv j\bmod d$, $(m,ab)=1$, $|m-ab|\le X^{.7405}$, and $c_m z_{a,b}\ne0$. Sum $c_m z_{a,b} C_{m,ab}$ over them, with **no** further multiplier, and call this real sum $Y$.

Each factor is used at most once in its own coordinate, since both ranges fit inside the field, the slope is nonzero, and each product has at most one possible $m$ by the bandwidth. This does not require distinct composite partners for different products. We obtain the equivalence
$$
 \boxed{\displaystyle
 \text{C120 (103b) upper}\quad\Longleftrightarrow\quad
 \exists K>0:\quad
 \Pr\big(Y\ge-K X^{-.5233}\ \text{and there are at most }X^{.224}
                 \text{ retained triples}\big)\ge\tfrac12}             \tag{111}
$$
on all sufficiently large shells. There are only three random field parameters after choosing the prime. As in [C119 (101b)](pass-119.md) the negative exponent is for an **unscaled** sum and is not a gain on the underlying signed problem.

### Three different matrix budgets

Define the unsampled matrix and total by
$$
        A_{m,(a,b)}=c_m z_{a,b} C_{m,ab}1_{(m,ab)=1},\qquad
        S=\sum_{m,a,b} A_{m,(a,b)} .
$$
The bandwidth is automatic. The lower $S\ge -O(X^{.9935})$ is equivalent to (109): in C123 simply omit central-edge matching, leaving the same two full vectors and the same short-divisor Cauchy bound. For large shared divisors [C122](pass-122.md)'s bandwidth estimate still applies to unequal slots with no prime multiplicity; diagonals repeated in this Möbius argument cost at most $X^{.470+o(1)}$ by divisor multiplicity and the trace. In particular
$|S+\|A_0\|^2|\le\epsilon\|A_0\|^2+O_\epsilon(X^{.99255+o(1)})$.

We need
$$
 \sum_{m,a,b}|A_{m,(a,b)}|^2\ll X^{.470+o(1)},\qquad
 \sum_m\left|\sum_{a,b}A_{m,(a,b)}\right|^2
 +\sum_{a,b}\left|\sum_m A_{m,(a,b)}\right|^2\ll X^{1+o(1)}.              \tag{111a}
$$
The first holds because $C=R^*R$ has norm $X^{o(1)}$, trace $\ll X^{.470+o(1)}$ and $\sum|C_{m,n}|^2\le\|C\|\operatorname{tr}C$; grouping equal products costs $X^{o(1)}$. For the row marginals, Möbius inversion and Cauchy on the divisors of $m$ bound the cost by
$$
    X^{o(1)}\sum_e\left\| C\big((z_j1_{e\mid j})_j\big)\right\|_2^2
       \ll X^{o(1)}\sum_j\tau(j)|z_j|^2\ll X^{1+o(1)} .
$$
For the columns use the same argument interchanging $c,z$, grouping equal products **after** taking the squares and using their divisor multiplicity. No cancellation in an arbitrary sparse mask is assumed here.

### Center both samples before using the trace

Write $u_m=d1_{m\equiv i}-1$ and $v_{a,b}=d1_{a+tb\equiv j}-1$. For scalar sequences $x_m,y_{a,b}$ on the indicated ranges,
$$
 \mathbb E_{d,i}\left|\sum_m u_m x_m\right|^2
       \ll X^{o(1)}D\sum_m |x_m|^2,\qquad
 \mathbb E_{j,t}\left|\sum_{a,b} v_{a,b} y_{a,b}\right|^2
       \le 2d\sum_{a,b}|y_{a,b}|^2
$$
with the second bound conditional on **every** $d$. The first is [C117](pass-117.md)'s large sieve on one block since $D^2\gg X$, or orthogonality followed by the large sieve on the nonzero fractions $r/d$. For the second first allow all slopes. Distinct $b$ give independent residue tests. At a common $b$ different $a$ cannot both pass, so the variance is exactly $d\sum |y_{a,b}|^2-\sum_b|\sum_a y_{a,b}|^2$. Restricting to nonzero slopes costs at most a factor two in the second moment.

Expand $d^2Y-S$ by $u_m+v_{a,b}+u_m v_{a,b}$. The first two pieces use the two marginal estimates of (111a). On the last piece apply the conditional bound to $\sum_m u_m A_{m,(a,b)}$, then the prime-averaged bound per column. Hence
$$
       \mathbb E|d^2Y-S|^2
            \ll X^{o(1)}(DX+D^2X^{.470})\ll X^{1.9868+o(1)}.
$$
The error is $\le X^{.99345}$ with probability tending to one. There are $O(X^{1.7405+o(1)})$ possible triples by bandwidth and divisors and each survives with probability $d^{-2}$ conditionally on $d$, so the mean count is $\ll X^{.2237+o(1)}$. Markov gives the stated count cutoff with probability tending to one. Now $.9935-2(.7584)=-.5233$; intersect the high-probability events with the median event in the reverse direction to obtain (111). A proof of that lower is still missing, and no test on finitely many sampled shells would imply it.

## C2. A bounded replacement for the linear prime even in a quadratic prime norm

Use [C123](pass-123.md)'s $T,D_b,M,H,V$ and $MX^\epsilon\le H\le X$. Fix real $|f|\le1$ supported on $[H]$. Write $Y=M^2$, $R_1=H/M$ and
$$
 U(f,g)(y)=\frac1{R_1}\sum_{k\in V}
 f(y-n_0-k^2)g(y-d_k),\qquad
 \langle F\rangle=Y^{-1}\sum_{3Y\le y\le 6Y} F(y).
$$
Thus $\langle bU(f,g)\rangle=T(g,b)$. For each $\eta>0$ there is a fixed $w_0=w_0(\epsilon,\eta)$ and a bound $C_{\epsilon,\eta}$ such that, for each fixed $v\ge w_0$ and all sufficiently large $X$, some real $|g|\le C_{\epsilon,\eta}$ satisfies
$$
 \boxed{\displaystyle
 \left\langle (\Theta+\Lambda_v)\,|U(f,\Theta)-U(f,g)|^2\right\rangle
     \le\eta .}                                                       \tag{112}
$$
The cutoff and bound need not depend on the final $v$. This is not a prime asymptotic: it replaces one input while keeping the quadratic output weight.

### A bounded model in unweighted mean square

Let $K$ be a sufficiently large fixed parameter, $w=K^A$ with $A$ a sufficiently large **fixed** constant; let $\nu$ be C123's weight at $w$, with complexity enough for all the fixed Cauchy steps below. Here $X$ tends to infinity first. In estimates write $B_K$ for a changing fixed power of $1+\log K$ times a fixed constant (both may depend on $\epsilon,A$). By C123's proof **before** bounding the $\Lambda_w$ term, for real $|b|\le1$,
$$
 |\langle bU(f,\Theta)\rangle|
 \le B_K\left(\frac1H\sum_{p\in\mathcal P}\Lambda_w(n_0+p)|D_b(p)|^2\right)^{1/2}
       +B_K w^{-c}+o_w(1)
$$
with fixed $c>0$ independent of $A$. Take $A$ so large that the additive error is below $K^{-12}$. By finite dimensional separation there is $g_*=\Lambda_w h$ on $n_0+\mathcal P$ with
$$
 \frac1H\sum_{p\in\mathcal P}\Lambda_w(n_0+p)|h(n_0+p)|^2\le B_K,
 \qquad \langle|U(f,\Theta)-U(f,g_*)|\rangle\le K^{-12}.
$$
Indeed the preceding bound is the support function inequality for the sum of the image of this weighted Euclidean ball and the radius $K^{-12}$ ball for the displayed normalized $L^1$ norm; extend by homogeneity to every test.

Put $g=g_*1_{|h|\le K}$, $r=g_*-g$, extending by zero outside the input interval. Then $H^{-1}\sum |r|\le B_K/K$, $H^{-1}\sum |r|^2\le B_K$ by $\Lambda_w\ll1+\log w$. We claim
$$
                 \langle |U(f,r)|^2\rangle\ll B_K K^{-1/10}.             \tag{112a}
$$
On expanding, discard $f$ and take absolute values of the inputs. The two offsets are $k,k+t$ with $|t|\le R=\lceil 3R_1\rceil$, by the output relation and support. Enlarge to all $k\in V$, $|t|\le R$. With $P=y-d_k$ the other input is $P-(2k-1)t-t^2$. Embed the supported inputs, translated, in a cyclic group of order $N=\lceil 1000H\rceil$. Periodization only adds nonnegative terms, and $MR\asymp H$. By Fourier inversion the square is bounded up to constants by
$$
       \sum_{\xi\bmod N} |\widehat{|r|}(\xi)|^2 |S(\xi/N)|,\qquad
       S(\alpha)=\mathbb E_{k\in V,\ |t|\le R}e(\alpha((2k-1)t+t^2))
$$
with average-normalized transforms. If $|S|\ge K^{-1/10}$, the geometric sum in $k$ implies $\gg R K^{-1/10}$ distinct $t$ with $\|2\alpha t\|\ll K^{1/10}/M$. Two are within $O(K^{1/10})$, so $2\alpha$ is within $O(K^{1/10}/M)$ of a reduced fraction of denominator $\ll K^{1/10}$. Since $R/M\ll X^{-.05002}$, for fixed $K$ and large $X$ all qualifying $t$ must be multiples of that denominator. One has $|t|\gg R K^{-1/10}$, improving the approximation to $O(K^{1/5}/(MR))$. There are $O(K^{2/5})$ such frequencies. Each Fourier coefficient is $\ll B_K/K$; elsewhere use Parseval and the bound on $S$. This proves (112a).

Write $F=U(f,\Theta)-U(f,g_*)$ and $G=U(f,\Theta)-U(f,g)$. We have $\langle |G|^4\rangle\ll B_K K^4$. Indeed $|g|\le B_K K$, and for the prime term use C123's majorant and expand the fourth power with offsets $k+t_i$, $t_1=0$, $|t_i|\le R$. Put $y=n_0+a+k^2$ with $a\in[H]$. The arguments are
$$
       n_0+a+k+(1-2k)t_i-t_i^2 .
$$
They are distinct polynomials even though some values may coincide. The box has size $O(HMR^3)$ against normalization $YR_1^4$, so C123 applies. Now on $|F|\le1$ use $|G|^2\le 2|F|+2|U(f,r)|^2$; on its complement use the fourth moment and the measure bound $K^{-12}$. Thus
$$
                     \langle G^2\rangle\ll B_K K^{-1/10}.                \tag{112b}
$$

### Put the quadratic weights back without paying their supremum

For $\tau=\nu-\Lambda_w$ or $\Lambda_v-\Lambda_w$ we have
$$
                  |\langle\tau G^2\rangle|
                       \ll B_K K^2 w^{-c'}+o_{w,v}(1)                    \tag{112c}
$$
for fixed $c'>0$ independent of $A$. C123's signed CRT calculation applies also to $\Lambda_v-\Lambda_w$ since after replacing truncations by exact survival the extra local product is $1+O(1/w)$. To see (112c), expand $G^2$ using $k,k+t$ and $y=n_0+a+k^2$ as above. Normalize by $YR_1^2=HM R_1$. The one signed weight has argument $n_0+a+k^2$. Other factors are bounded functions of affine forms in $a,k$ at fixed $t$ (truncate the linear prime input to $n_0+\mathcal P$ throughout), with coefficient one on $a$ and slopes
$$
                 0,\quad -2t,\quad 1,\quad 1-2t .
$$
The first two factors are bounded by one. At the other two slopes divide by $O(B_K K)$ so that each factor is bounded by $1+\nu$ on its support.

Eliminate each original slope group by Cauchy, as follows. All copies at slope $\alpha$ depend only on $x=a+\alpha k$ and previous parameters. Keep the product $J$ of their positive majorants, and use
$$
 |\mathbb E_{x,\mathrm{parameters}} F_\alpha\,\mathbb E_k B|^2
 \le(\mathbb E J)\,\mathbb E_{x,\mathrm{parameters}}
             J\,|\mathbb E_k B|^2\qquad (|F_\alpha|\le J).
$$
Use boxes of lengths $O(H)$ for $x$ and $O(M)$ for $k$, comparable to the originals because $|\alpha|\ll H/M$. Keep every support mask inside $B$. Opening the square gives a fresh shift $k\mapsto k+s,\ a\mapsto a-\alpha s$ with $|s|\ll M$. The retained $J$ occurs **once**; previously retained majorants are part of $B$, not eliminated again. All affine copies are distinct within their group because every earlier shift has a fresh nonzero polynomial coefficient (the difference of two distinct slopes). This bounds $\mathbb E J$ by C123, expanding products of $1+\nu$. The quadratic copies remain distinct by the fresh $2ks$ term and cannot equal any affine copy. These distinctions are polynomial identities, not pointwise exclusions. Thus after four steps only signed weights, positive majorants and a fixed polynomial mask remain, all arguments sharing $n_0+a$ with fixed differences. C123 gives a power of $1/w$ after roots. This proves (112c).

Finally $\Theta\ll (1+\log w)\nu$ and $\Lambda_w\ll 1+\log w$. Apply (112b,c) and choose $A$ with $Ac'>3$ as well. The cost is $O(B_K K^{-1/10})+o_{w,v}(1)$. Choose $K$ for $\eta$ and take $w_0=w$. No assumption about the sign or prime values of the bounded replacement is needed.

**Mutual checks.** C2 checked the real symmetric matrix, discarded diagonals, coprime marginals, conditional variance and median exponents. C1 checked separation, shift resonance count, fourth moment, weighted Cauchy steps, distinct polynomial copies and parameter ordering. These are internal deductions, not external certification.
