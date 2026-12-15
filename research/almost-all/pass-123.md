# A123: Four positive square-start bits and a power-level reflected test

## A1. A positive four-bit test on other square starts

Let $C(a,b)$ now denote the bit that **both** $a^2+b$ and $a^2+b^2$ are composite. The argument $a$ is the root, not the start itself. At $(r,k)$ in [A120](pass-120.md)'s square box set $t=k+2r-1$, $s=r+2k-1$. Count the pattern
$$
 \boxed{\quad (C(r-1,t),C(k,r),C(t,r-1),C(k-1,s))=(0,0,1,1).\quad} \tag{1}
$$
It never queries the original bit. Every auxiliary start is a **square**, every offset is positive and smaller than its own start for large $Y$; the roots and offsets have size $\asymp\sqrt Y$. Some lie **outside** the original box. In contrast to [A119](pass-119.md), the change of start preserves the kernel, and no congruence-selected shifts are needed. Unlike [A122](pass-122.md), the readout is nonnegative site by site.

Let $H$ be the number of genuine prime pairs, $J$ the number of patterns, in **any subset** of the box. Then uniformly
$$
                    0\le H-J\ll Y/L^3 .                              \tag{2}
$$
Thus for the full box $j=L^2 J/\mathcal N=x+O(1/L)$ with $x$ in [A066](pass-066.md)'s log-weighted units, since $x$ is bounded. Every pattern is an actual hit, even without averaging. The council's original $63.23$ would force $\liminf j>.1136$ by [A121](pass-121.md); $\liminf j\ge.27930$ would suffice for $63.23$. We have **not** shown a positive lower for $j$. In particular (2) could miss all hits if they are too sparse.

### Why the test is one-sided

The four queried pairs are respectively
$$
 (P,U),\quad (V,Q),\quad (R,U),\quad (V,W),\qquad
 \begin{array}{ll}
 U=(r-1)^2+t^2,&V=k^2+r,\\
 R=t^2+r-1,&W=(k-1)^2+s^2 .
 \end{array}
$$
The last two ones certify $U,V$ composite; then the two zeros require $P,Q$ prime. Conversely an actual prime pair is missed **only if** at least one of $U,V,R,W$ is prime. These four values must not be treated as independent of the two zeros. For instance $U$ and $V$ are literally shared, so multiplying individual bit densities would be circular.

### A common triple sieve

For each $D\in\{U,V,R,W\}$ count triples $P,Q,D$ prime in a containing rectangle of sidelengths $O(\sqrt Y)$, restricting the rectangle to positive coordinates $\asymp\sqrt Y$. At primes $p>11$ the probability $g_p$ that $p\mid PQD$ under uniform residues satisfies
$$
 g_p=\frac{3+h\chi_{-4}(p)}p+O(p^{-2}),\qquad
 h=1\ (D=V,R),\quad h=2\ (D=U,W).
$$
Indeed $P$ is a parabola, $Q$ a split line pair or an inert point. $U,W$ are translated invertible linear changes of the same norm, with split lines not through the origin (in the new coordinates the image of the origin has norm 2). Intersections of each line with $P$ have bounded size. $R,V$ are invertible affine transforms of a parabola, meeting each norm line in boundedly many points. On $k=-r^2$ they restrict respectively to $(r-1)^4+r-1$ and $r^4+r$, neither identically zero. Each single condition thus gives its stated first-order term, with bounded overlaps.

Use [A120 A2](pass-120.md)'s positive square with these bad events through $z=Y^{.005}$, radius $Y^{.06}$. Its model mean is $\le 2\prod_{11<p\le z}(1-g_p)\ll L^{-3}$ by Mertens in the two odd classes: the mean log index is $\sum g_p\log p\le (5+o(1))\log z<.03 L$, so at least half the product denominator remains. All three primes in a true triple exceed $z$; its weight is one. Expansion has divisor-bounded coefficients, and for squarefree $d\le Y^{.12}$ simultaneous bad events occupy $\ll 5^{\omega(d)}d$ residue pairs by CRT. Counting in the rectangle costs $O(5^{\omega(d)}(\sqrt Y+d))$ in rounding. The sum is $O(Y^{.62+o(1)})$. This proves (2) by adding four upper bounds without any prime-distribution hypothesis.

### Finite test

For $Y=64^2$, $r=67,k=60$ gives $P=4549,Q=8089$, $t=193,s=186$ and the required pattern. The following deliberately small replay illustrates why the loss cannot simply be dropped; it finds only 4 patterns among 25 true hits. The asymptotic statement is not a lower fraction for this box.

~~~python
from math import isqrt
Y=64**2
def prime(n):
    return n>1 and all(n%d for d in range(2,isqrt(n)+1))
def C(a,b):
    return (not prime(a*a+b)) and (not prime(a*a+b*b))
J=H=0
for r in range(64,isqrt(2*Y-1)+1):
    for k in range(33,65):
        P=r*r+k; Q=r*r+k*k
        if not 11*Y<10*P<=18*Y:continue
        t=k+2*r-1;s=r+2*k-1
        hit=prime(P) and prime(Q)
        pattern=(C(r-1,t),C(k,r),C(t,r-1),C(k-1,s))==(0,0,1,1)
        assert not pattern or hit
        assert (r,k)!=(67,60) or pattern
        J+=pattern; H+=hit
assert (J,H)==(4,25)
~~~

## A2. Center *inside* the product: a quarter-power conductor and a lower price

Keep [A122](pass-122.md)'s $I,P,Q,d(k),f_\ell$, but take the column primes $p\le n^{\alpha/10}$, $p\nmid2n(n+1)$, with $\alpha=10^{-15}$ fixed. The tiny exponent is for a clean proof, **not** a practical finite cutoff. Let $\mathcal D$ consist of all squarefree $a$ with
$$
 n^{.24998}<a\le n^{.25004},\quad
 \ell\mid a\Longrightarrow
 \ell>n^\alpha,\quad\ell\nmid 2n(n+1),\quad f_\ell=2/(\ell-1)
$$
(where all three restrictions on the right apply to each prime divisor). Use
$$
 Z(k)=\sum_{a\in\mathcal D}\prod_{\ell\mid a}(f_\ell-1_{\ell\mid Q}),
 \qquad B_*=\sum_{a\in\mathcal D}\prod_{\ell\mid a} f_\ell .
$$
Choose any fixed smooth $0\le\Phi\le1$ supported inside $(1/3,2/3)$ and equal to one on $[.4,.6]$. Put $w(k)=\Phi(k/n)\log P/\log n$. On $k\equiv n\bmod p$ in $I$, let $N_p(w)$ count genuine hits with weight $w$, and let $T_p(w)$ sum **$-w(k)d(k)Z(k)$**. Uniformly on large starts,
$$
 \boxed{\quad\sum_p |T_p(w)-B_*N_p(w)|\ll_\Phi n^{.792},
 \qquad B_*\ll 1,\quad B_*\ge10^{-9}\text{ if }\lambda_n>.00016.\quad} \tag{3}
$$
Also $\sum_p\max_{J\subset I}|T_p(1_J)-B_*N_p(1_J)|\ll n^{.834}$. Hence $\sum_p T_p(w)\ge n^{.793}$ would suffice for $\gg n^{.793}/\log n$ true hits, since each contributes at most $2\log_2 n$ before the bounded multiplier. The sign, product and thresholds differ from A122. This supplies **no** such lower. For $\lambda_n\le.00016$ use [B100 (A)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/05a7b4047c0a583f6bcd67e9ef18a8044d660669/research/pointwise-sieve/pass-100.md) as in A122, not (3).

### Pay the coefficient without locating a single split-prime band

The upper follows from $\prod_{n^\alpha<\ell\le n}(1+2/(\ell-1))\ll_\alpha1$. For the lower take [B023](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/05a7b4047c0a583f6bcd67e9ef18a8044d660669/research/pointwise-sieve/pass-023.md)'s quadratic character $\chi$, $A=1*\chi\ge0$, $M(x)=\sum_{j\le x}A(j)/j$, $\lambda_n=L(1,\chi)\log n/M(n)$. Its Burgess interval estimate puts at least $(3.2\cdot10^{-9}-o(1))M(n)$ of this mass on $n^{.25002}<j\le n^{.25004}$ when $\lambda_n>.00016$. Remove the part $b$ of $j$ supported on primes $\le n^\alpha$. Over all $j\le n$, the mass weighted by $\log b$ is at most
$$
 M(n)\sum_{\ell\le n^\alpha}\sum_{i\ge1}
       \frac{(1+\chi(\ell)^i)\log\ell}{\ell^i}
 \le (2\alpha+o(1))M(n)\log n .
$$
This is the prime-by-prime log convolution of [B098 (2)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/05a7b4047c0a583f6bcd67e9ef18a8044d660669/research/pointwise-sieve/pass-098.md). Thus discarding $b>n^{.00004}$ loses at most $(5\cdot10^{-11}+o(1))M(n)$. Also discard large prime squares and large factors dividing $2n(n+1)$, with "large" meaning $>n^\alpha$. The relative loss is $o(1)$ by $A(\ell^i)\le i+1$, summing $\ell^{-2}$ in the first case and $1/\ell$ over the $O(\log n)$ anomalous primes in the second. The remaining positive mass has $j=ab$ with $a\in\mathcal D$: a nonsplit prime to exponent one has zero weight. For any fixed $a$ this costs at most $M(n)A(a)/a\le M(n)\prod_{\ell\mid a}f_\ell$. This proves the lower. It uses abundance of *products*, not prime distribution near the quarter power.

### Forcing every surviving character off the small conductors

On a hit $Z(k)=B_*$. As in A122 the residual is minus the sum of $wZ$ over genuine **linear** primes on the column. Expand each centered factor on the units of $P\bmod\ell$: there is no principal character, and numerators have absolute value at most two. Thus the $a$ product costs $\le 2^{\omega(a)}/\varphi(a)$ per character, all primitive modulo $a$. Incorporating $p$ leaves only conductors $a$ (additional weight $1/(p-1)$) and $pa$ (unique decomposition). All reductions and prime-power errors in A122 apply, the latter $\ll n^{.751}$. We need its primitive mean (4), now with $F=n^f$, $.24997\le f\le.25005$, and either smooth or sharp cutoff.

Here is a direct grouping proof. On $s\le2n$, write $\Lambda=\Lambda*(\delta_1-(\delta_1-\mu_{\le U}*1)^{*7})$, $U=(2n)^{1/7}$. Indeed the factor powered seven times vanishes through $U$. Expanding and using $\Lambda*1=\log$ gives $j$ short Moebius slots and $j$ free slots (one log, the others ones), $1\le j\le7$. Partition each into dyadic pieces meeting the product range $s\asymp n$. Their length exponents sum to $1+O(1/\log n)$; grouped coefficients are $n^{o(1)}$ by divisor bounds. Use Mellin inversion in $s/n$ for $\Phi(s/n-1)$: the transform decays faster than any power, and $s^{it}$ separates. All bounds below absorb $n^{o(1)}$ and fixed powers of $1+|t|$.

* If every slot has exponent $\le1/6$, successively put each into the lighter of two bins. The final difference is at most $1/6$, so each bin has exponent at least $5/12$ up to $o(1)$. A122's Cauchy and two large sieves give exponent $\max(1-f,1-5/24,1/2+f)<.792$.
* Otherwise the largest slot, exponent $u>1/6$, is free. Its character sum costs $F^{1/2}n^{o(1)}(1+|t|)$ by completing a primitive character (nonzero Fourier coefficients bounded by $\sqrt q$, zero frequency zero, interval harmonic sum $O(\log q)$) and partial summation. Assign remaining slots to two bins as above: the difference is at most $u$, so both lengths are $\ll n^{1/2}$. For a bin of length $R$ the unweighted large-sieve norm is $\ll (F+\sqrt R)\sqrt R\,n^{o(1)}$. Cauchy on these bins, the free bound and $1/\varphi(q)$ now give exponent at most
$$
  -f+f/2+2\max(f,1/4)+(1-u)/2<.792.
$$

For sharp maxima instead group into bins of sizes $\gg n^{1/3}$: use a single slot between exponents $1/3$ and $2/3$ or accumulate slots below $1/3$ to the first crossing. Apply A122's truncated Perron and large sieves to obtain exponent at most $5/6+o(1)$. If a slot exceeds $2/3$, fix the remaining product and complete that free sum directly on its actual interval; the exponent is at most $1/3+3f/2+o(1)$. Use partial summation for unweighted primes. This avoids applying the smooth free-slot saving at unbounded sharp-cut frequencies.

**Mutual checks.** A2 checked the four square-start pairs, shifted lines, parabola intersections, triple upper and finite example. A1 checked the split product volume, conductor uniqueness, sevenfold identity, grouped length exponents and sharp Perron split. Both approve.

**Milestone 50/100 (+0).** The square pattern is a positive detector with a controlled aggregate loss, not a lower on its occurrence. The sharper comparison at every start is not a lower on its signal.
