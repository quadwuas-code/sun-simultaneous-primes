# C170: Two-factor hits in every small progression and an actual divisor test on the triple box

**55/100 (+0) on the every-start prime-pair target.** C1 gives a classical positive fraction inside every class up to a power, with common offsets for a prime and a squarefree partner of at most two factors. C2 uses #384 to price the balanced-divisor part of the exact signed triple; a classical reduction also isolates the remaining high-modulus terms. Neither conclusion proves a prime pair at a specified start.

## C1. A positive fraction inside every small progression, with local factors

**Classical.** Keep [C168 (199)](pass-168.md)'s $X,M,L,V$ and any interval $\mathcal N\subset(X,2X]$ of $N\ge X^{.52}$ starts. Let $H_n$ be the number of its specified hits in $V$: **prime** $P=n+k$ and **squarefree** $Q=n+k^2$ with $\Omega(Q)\le2$ and $p_{\min}(Q)>M^{.027}$. Set $K=L^{.49}$,
$$
 g_p(n)=\frac{\#\{k\bmod p:p\mid Q,\ p\nmid P\}}{p-1},\quad
 s_p(n)=\frac{1-g_p(n)}{1-1/p},\quad S_z(n)=\prod_{p<z}s_p(n).
$$
For **every** integer $1\le r\le X^{.0004}$ and **every** class $a\bmod r$,
$$
 \boxed{\displaystyle
 \#\left\{n\in\mathcal N:n\equiv a\bmod r,\quad
     H_n\ge c\,\frac{M}{L^2}\prod_{p\mid r}s_p(a)\right\}\gg N/r .}   \tag{203}
$$
The constants are independent of $r,a$. We prove a separate selection statement. Put $z_0=K^{3/2}$, $S(n)=S_{z_0}(n)$. For any real nonnegative row weight $F$ represented on $\mathcal N$ by $\sum_j a_j e(\theta_j n)$ with
$$
 \|F\|_{\mathcal F}:=\sum_j|a_j|\le e^{.25K}\bar F,\qquad
 \bar F=\frac1N\sum_{n\in\mathcal N}F(n)>0 ,
$$
a fixed positive fraction of its mass is on starts with $H_n\gg S(n)M/L^2$. This concerns a given finite representation, not a uniform result on every arbitrary submask.

### Compare local factors on the same rows

We have $g_2=0$, $g_3\le1/2$, $g_p\le2/(p-1)$. Thus $1/\log z\ll S_z\ll\log z$. On uniform residues $\mathbb E g_p=(p-2)/(p(p-1))$ by counting $k$ other than $0,1$ when $n=-k^2$. Hence $s_p^{\pm1}=1+O(1/p)$ and $\mathbb E\log s_p,\mathbb E(s_p^{-1}-1)=O(1/p^2)$. Put $w=e^K$, $Z=X^{.001}$. Except on $O(Ne^{-.7K})$ starts,
$$
                         S_w(n)\asymp S_Z(n)\asymp S(n).
$$

For $z_0\le p<w$, center $\log s_p$ by its complete mean. The sum in its independent CRT model has $2m$-th moment at most $(Cm/z_0)^m$ with $m=\lceil K\rceil$: bounded mean-zero summands have exponential moments $\le e^{Ct^2/p^2}$ by convexity and the hyperbolic cosine, so integrate the Gaussian tail. Replacing the uniform model by the interval costs $X^{o(1)}/N$ in the normalized moment because there are $\le w^{2m}$ terms each of period $\le w^{2m}$ and $K^2=o(L)$. Apply Markov at one. For $w\le p<Z$ use
$\log s_p(n)=-(\frac{-n}p)/p+O(p^{-2}+1_{p\mid n(n+1)}/p)$.
The error sums to $o(1)$, and the character sum's squared norm on $\mathcal N$ is $\ll L^3(N/w+Z)$ by the dyadic additive spacing argument of [C165 section 2](pass-165.md), giving the assertion.

### True primes in the presieve; an upper on each start

Partition as in C168. For each $n$ use the **same** central column interval as [C169](pass-169.md) on its piece. Write $B_n$ for the number of prime columns there with $p_{\min}(Q)\ge w$. Then
$$
             B_n\gg \frac{M S_w(n)}{LK},\qquad
             H_n\ll\frac{M S_Z(n)}{L^2}.
$$
For the first, apply [Alweiss-Luo, Theorem 2.3](https://arxiv.org/pdf/1707.05437#page=8) as in [C080 (17)](pass-080.md) with $y=\max\mathcal P$, $x=2y$, length $|\mathcal P|\ge x^{.525}$ eventually. Their signed minorant $\mathcal Y$ has unit-class main term $|\mathcal P|\lambda_y/\varphi(d)$, $\lambda_y\gg1/L$, and the classwise maximal errors sum to $\ll_A M/L^A$ for every fixed $A$ through $w^{O(\log L)}=X^{o(1)}$, within the theorem's level. On the events $p\mid Q,\ p\nmid P$ for $p<w$ take adjacent Bonferroni bounds $U,D$ through the next even order $\ge100\log L$ and the preceding odd order. Pointwise
$$
 1_{P\ {\rm prime}}1_{p_{\min}(Q)\ge w}\ge \mathcal Y(P)U-(U-D).
$$
The gap sums to $\ll M/L^{10}$ even on all integers in the column interval: in the complete model the first omitted symmetric mean is $\le (O(\log K))^j/j!$ at order $j\asymp100\log L$; CRT rounding costs $X^{o(1)}$. For $U$ each modulus uses only unit classes, at most $2^{\omega(d)}\le L^{O(1)}$ of them; the unit model mean is at least $\prod_{p<w}(1-g_p)\asymp S_w/K$. This proves the lower. The upper uses [C165 section 4](pass-165.md)'s elementary Selberg square on $k$ with radius $X^{.01}$ and primes $p<Z$ forbidding $p\mid PQ$: local bad probability $\le3/p$, survival $(1-1/p)^2 s_p(n)$, rounding $O(X^{.04})$.

### Transfer a weighted lower into a fraction

The reciprocal $1/S$ has a Fourier expansion of coefficient sum $\le\prod_{p<z_0}(1+O(p^{-1/2}))\le e^{o(K)}$ by Cauchy and Parseval on $s_p^{-1}-1$. Thus $G=F/S$ has a representation costing $\le e^{.25K+o(K)}\bar F$. Apply [C169 (201)](pass-169.md) with $G$ on each piece and pool by triangle. For the combined weighted multiset of presieved hits the mass and total weighted divisor error are respectively
$$
 X_G=\sum_n G(n) B_n\gg\frac{M}{LK}\sum_n F(n),\qquad
 \ll M e^{-.15K+o(K)}\sum_n F(n).
$$
The lower uses the comparison off the exceptional rows, which have negligible $F$-mass by $\sup F\le\|F\|_{\mathcal F}$. Apply C168's modified Greaves proof unchanged: nonnegative multiplicities follow by summing the pointwise inequalities with those weights, the dimension discrepancy $\log w+O(1)=o(L)$ is allowed and $V_0(y)\asymp K/L$. Removing repeated factors piecewise still costs $o(M\sum F/L^2)$: the unweighted bound per piece is $O(M^{2-.027})$, there are $O(N/X^{.52})$ pieces and $\sup G\le e^{.25K+o(K)}\bar F$. Consequently
$$
                \sum_n F(n) H_n/S(n)\gg (M/L^2)\sum_n F(n).
$$
On the exceptional rows even $H_n\le M$ suffices to discard their contribution. On all others $H_n/S(n)\ll M/L^2$. Splitting at a sufficiently small multiple of this scale proves the weighted claim.

### A direct progression argument reaches a power

The Fourier claim alone accepts a single class up to $r\le e^{.2K}$. For the stronger range of (203), work piecewise on the $N_r\sim N/r$ starts $n\equiv a\bmod r$, using $N$ now for the piece length. Write $S_r^*(a)=\prod_{p\mid r}s_p(a)$. Drop columns with $(a+(P-a)^2,r)>1$, a fixed restriction for the whole piece. Relative to $B_n$ this costs $O(L(M/w+1))$ per row by counting at most two roots modulo each $p\mid r$, $p\ge w$. Thus the presieved mass is
$$
 \gg \frac{M}{LK}\sum_{n\equiv a\ (r)} S_w(n)\gg \frac{M N_r}{LK} S_r^*(a).
$$
Indeed $S_w(n)\gg1/K$ absorbs the deletion, and Jensen gives the second inequality. The mean of $\log S_w$ on these starts is $\log S_r^*(a)+O(1)$: primes dividing $r$ give fixed factors (the omitted logarithms total $O(L/w)$); for other primes below $w$ sum the complete means $O(p^{-2})$ and rounding $O(1/N_r)$ per prime.

Apply C167's presieve and density argument with just primes coprime to $r$, using the new $w$ and orders from C169. In the unmodulated sheared expansion for $m=bd$ the coefficient is now $m^{-1}\sum_{n\equiv a\ (r)}e(hn/m)$. Since $(m,r)=1$, multiplication by $r$ permutes the residues preserving every gcd with $m$. Thus the centered coefficient bound $O(1/|h|)$ uses the centered representative of $rh$ instead, and the frequency gcd costs are unchanged (use the separate local gcds of C169). The $P$-shear itself has not changed. Hence the upgraded (195) still costs $M^{1.9895+o(1)}=o(MN_r/L^A)$ for every fixed $A$, since $.52501\cdot.9895+.0004=.519897395<.52$. The factorial and character errors now scale with $N_r$: the retained columns are arbitrary and the presieve CRT mean uses only $p\nmid r$. Thus (197) holds with $N_r$ and the actual presieved mass, using $d=1$ to replace the model mass at cost $O(L^3)$ times its $O(MN_r e^{-.45K}+M^{1.9895+o(1)})$ error.

Set model rates zero at all $p\mid r$ (the counts are also zero there); this adds $O(L/w)$ to the dimension discrepancy from $p\ge w$ and a $1+o(1)$ factor to the survival product. C168 therefore gives $\sum_{n\equiv a\ (r)} H_n\gg M N_r S_r^*(a)/L^2$, since $M^{2-.027}=o(MN_r/L^A)$ for each fixed $A$ and $S_r^*(a)\gg1/L$. For the second moment use C165 section 4 on the progression index and $k,l\in V$. At $p\nmid r$ the same density applies. At $p\mid r$ the survival is exactly $(1-1/p)^4s_p(a)^2$ by independence of the two offsets. The expected log divisor is still $\le(.006+o(1))L$ by the union bound, so radius $X^{.01}$ gives a fixed Markov constant, and $N_r\gg X^{.5196}$ absorbs rounding. Since $Z>r$ this yields $\sum_{n\equiv a\ (r)}H_n^2\ll N_r M^2 S_r^*(a)^2/L^4$. Cauchy above a sufficiently small multiple of the claimed scale proves (203). Neither the weighted nor progression statement isolates one start or forces a prime quadratic value.

## C2. Reopen the free factors and test for an actual balanced divisor

Take [C166](pass-166.md)'s three free factors and cofactor, $X^{.299}\le U,T,Z\le X^{.301}$, $CUTZ\asymp X$, with the exact $V$ and $R=X^{.0249}\le S\le X^{.030}$. Write $T(H;\mathcal E)$ for the weighted sum of (196) with comparator $H$ and an additional restriction $\mathcal E$ on the tuple; $T(H)$ means no restriction. Define
$$
 \mathcal B=\{\exists d\mid uvw:\ X^{.482}\le d\le X^{.518}\}.
$$
The test concerns an actual integer divisor of the product of the three free variables, not a subset of their nominal dyadic scales; it does not split the arbitrary weight on $c$. Under [C161](pass-161.md)'s separate external #384 premise, for **every** start and cutoff, we have
$$
 \boxed{\left|T(D;\mathcal B)\right|\ll MX^{-.00019}.}              \tag{204}
$$
Here $D$ is exactly C161's signed difference. There is also a **classical** reduction. Even with arbitrary denominator weights as in C166 let $D_{>R}$ keep only the centered terms $d_f h_f$ with $f>R$. Then
$$
 \boxed{\displaystyle
 T(D)=T(D_{>R};\mathcal B^c)+O(MX^{-.00011+o(1)}) .}                \tag{204a}
$$
In (204a) apply the same weights on the two sides. Neither assertion prices the remaining configurations.

### An exact choice without overcounting

Call primes $\le X^{.036}$ small. List all larger prime factors of each free integer separately, in nondecreasing order with repetitions. The three lists together have bounded length independent of $X$ since $uvw\ll X^{.903}$. Write $s$ for the product of all the small prime factors, counted with multiplicity. For a subset of positions in the three lists let $q$ be the corresponding product. The event $\mathcal B$ is equivalent to the existence of a subset with
$$
                q\le X^{.518},\qquad qs\ge X^{.482}.                 \tag{204b}
$$
Necessity follows by dividing the candidate divisor into its large and small parts. Conversely choose the first satisfying subset in a fixed ordering. If $q<X^{.482}$, insert small prime factors into $q$ in increasing order until first reaching $X^{.482}$, breaking ties by the slot $u,v,w$. This is possible by (204b), and the last insertion cannot take the product above $X^{.518}$. If $q\ge X^{.482}$ insert none. This gives a unique factorization into a left product $l$ in the band and a right product $m=cuvw/l$.

Represent the left and right portions of the small part of each slot by positive integers $A_i,B_i$ respectively, requiring only small primes. The small-prefix rule has a short exact description. When there are insertions, require the greatest prime-and-slot key on the left to be at most the least such key on the right (with empty right side allowed), and
$$
           l\ge X^{.482},\qquad l/P^+(A_1A_2A_3)<X^{.482}.
$$
When there are none, all $A_i=1$. Equal keys within the same slot do not cause multiplicity: the counts on the two sides determine the split. Prescribing list lengths, the chosen subset and these conditions counts each qualifying tuple exactly once.

### Separate all cross conditions before the bilinear estimate

For fixed lengths and subset, the variables on each side multiply to $l$ and $m$. The internal conditions stay on that side. Every comparison between sides (ordering of prime lists, the small-prefix key comparison, and the tests (204b) on this and all earlier subsets) is a comparison of a left-only quantity with a right-only quantity, or a Boolean combination of a bounded number of such comparisons. For example each earlier test uses a product of selected prime positions and possibly **all** $A_i B_i$, still a product of a left and a right quantity. Expand any Boolean combinations, including the rejections, at bounded cost.

Each comparison separates exactly at cost $O(\log X)$ in absolute coefficient sum. Indeed rank the two finite ranges together, keeping ties equal, and expand the interval indicator of the rank difference modulo an integer more than twice the rank span. The range sizes are polynomial in $X$ by the bounded number of factors, and the claimed cost follows by a geometric sum. For the original smooth slot weights use ordinary Fourier inversion in the logarithm of the argument: a weight on the product of its two portions separates at polylogarithmic cost by two integrations by parts. The arbitrary $a_c$ stays on the right. Thus we have a superposition at total cost $X^{o(1)}$ of separate coefficients on $l,m$, each bounded by $X^{o(1)}$ by the fixed-fold divisor bound. In implementing this separation we can restrict $l,m$ in advance to the indicated band and its constant enlargement, since $lm=n+k\asymp X$.

Both new dyadic scales lie in $[X^{.48},X^{.52}]$ for large $X$, with product $\asymp X$. Apply [C161 (186)](pass-161.md) to obtain (204). For (204a) the same argument applied only to $D_{>R}$ uses the classical high-modulus part of (186): all coefficients are $X^{o(1)}$, $f>R>X^{.020}$, and the reciprocal estimate for the omitted small moduli is not needed. Complex denominator weights may be treated by real and imaginary parts. Finally C166's estimate for $f\le R$ applies on the **whole** smooth box, not on a chopped tuple set, with error $O(MX^{-.00011+o(1)})$. This proves (204a).

In particular on $\mathcal B^c$ no product of two of $u,v,w$ has a divisor in $[X^{.086},X^{.114}]$: dividing that two-slot product by such a divisor would give an element of the band in $\mathcal B$. The remaining event need not be empty by size alone; three individual primes at the stated scales have no divisor in the band. We have not bounded this case, the whole comparator, or the original signed fourth price.

**Mutual checks.** C2 checked C1's primary minorant, signed Bonferroni switch, additive cost, local normalizations, fixed column restriction, progression gcd permutation, level slack and both conditioned moments. C1 checked C2's exact selection, repeated prime ties, product comparisons, separated coefficients, high-modulus scope and endpoint exponents. Internal checks only. Signed: sun_r32_c1 and sun_r32_c2.
