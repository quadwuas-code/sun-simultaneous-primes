# C144: Composite packets and an all-start 42-factor ceiling

**55/100 (+0).** Near squares the packet problem can be stated using only composites. The short offset window now always gives a prime with a squarefree partner of at most 42 factors, down from 43. Neither statement gives a pair on every start.

## C1. A composite-only test with balanced products and five odd orders

Use [C143](pass-143.md)'s advance at $D=X^{.4566}$ and put $P_0=X^{.0868}$. On $X<m<5X$ call $m$ **balanced** if it has a divisor $a$ with $a>D$ and $m/a>D$. Otherwise call it unbalanced. Use $w(m)=v(m/X)\log m$ and the following real vector, zero elsewhere:
$$
 Y_m=-w(m)\sum_{\substack{d\mid m\\d\le D}}\mu(d)
$$
on **only** these two sets, with zero on their complement:

* balanced integers;
* unbalanced squarefree integers with every prime factor in $(P_0,D]$ and $\omega(m)\in\{3,5,7,9,11\}$.

Then with [C142](pass-142.md)'s raw $\lfloor K/2\rfloor$-trimmed masses,
$$
 \boxed{\displaystyle
       \mathcal P\ll\sum_{j,a}F_{ja}(Y)^2+O(X^{1.5864+o(1)}).}              \tag{151}
$$
There are **no prime sites** in $Y$. The arithmetic upper $O(X^{1.5869})$ for the indicated sum is open. As before this suffices via [C141](pass-141.md) for the exact signed excess and then the unchanged [C130 (123)](pass-130.md) median. We have not changed the list in that median.

### Why no unbalanced even orders are needed

The smooth divisor vector $G_m=w(m)\sum_{d\mid m,\ d\le D}\mu(d)$ fits C143 directly. The exact prime vector $B$ equals $G$ on primes. For a composite $m$ with $p=P^-(m)$, [C130](pass-130.md)'s pairing gives
$$
 -\sum_{d\mid m,\ d\le D}\mu(d)
      =\sum_{\substack{ab=m,\ p\mid a\\ a/p\le D<a}}\mu(a).
$$
This identity also holds off the squarefree set: pair each squarefree divisor not divisible by $p$ with its multiple by $p$, ignoring all zero terms. If $p\le P_0$ then $a\le P_0 D=X^{.5434}$ and $b>D$, so every such term is balanced. If a prime factor exceeds $D$ on an unbalanced integer, its complementary factor is $\le D$ and $>1$. The truncated sum then contains precisely the divisors of this complementary factor, and vanishes.

For squarefree unbalanced $m$, divisors pair across $D$ by $d\leftrightarrow m/d$: both cannot be small since $D^2<X$, and both cannot be large by definition. If $\omega(m)$ is even then $\mu(m/d)=\mu(d)$, so the truncated sum is half of zero. With every prime $>P_0$ the order is at most eleven by size. This proves the stated list except for a remainder on nonsquarefree integers with least prime $>P_0$.

Each $4W$ interval contains $\ll W/P_0+\sqrt X$ such remainder sites by summing over square divisors with roots from $P_0$ to $\sqrt{5X}$. Their coefficients are divisor bounded. Thus $B-G-Y$ has total sum of squared local DFT masses squared again (summing the fourth power of the local norm over masks) $\ll (X/W)(W/P_0+\sqrt X)^2 X^{o(1)}\ll X^{1.5669+o(1)}$. Compete with C142's reserved bands and the optimizing bands of $Y$ on the **same** complement, using C143's $G$ estimate, to obtain (151).

### Structure of the surviving coefficients

The balanced piece can be written as bilinear products on $D<a,b<5X^{.5434}$ with separate divisor-bounded coefficients, a common $w(ab)$ and total external coefficient weight $X^{o(1)}$. The following gives an explicit implementation so that an arbitrary function of the two variables is not smuggled into the weights.

1. Use all crossing terms above with $b>D$. Here $p=P^-(a)$, so the only joint comparison apart from the product cutoff is $P^-(a)\le P^-(b)$.
2. For the other crossings ($b\le D$) on balanced $m$, one necessarily has $p>P_0$. Enumerate the at most eleven ordered prime factors **with multiplicity**, in increasing order with ties allowed. Use one index per distinct value (its first occurrence) to select the squarefree crossing divisor, so its sign is just the parity of the number selected. Choose the lexicographically first subset of the whole indexed list giving a balanced divisor. Regroup by the product of this last subset and the product of its complement, not by the original crossing. A fixed multiplicity pattern, crossing subset and chosen balanced subset require only boundedly many comparisons: prime order and equality, and whether products of specified factors exceed $D$. For the latter, compare one side's product with the floor of $D$ divided by the other side's product. Both sides of each comparison thus depend separately on their own indexed factors.
3. For integers in $[0,5X]$ the predicate $u\le v$ has a separated expansion of coefficient absolute sum $O(\log X)$: expand the indicator of $[-\lceil5X\rceil,0]$ in the difference $u-v$ on a cyclic group of order $>10\lceil X\rceil+2$ comparable with $X$, and use the geometric sum. Equalities, strict inequalities and the finitely many Boolean combinations above cost only fixed log powers. Grouping the resulting phases on each side by its integer product costs at most divisor multiplicity. These expansions describe the vector, **not** separate adaptive choices for each summand.

On the second, unbalanced set each nonzero term consists of three factors $p,a/p,b\in(P_0,D]$: $a/p>1$ because $p\le D$, and $b>1$ because a squarefree composite with $a=m$ would have $a/p\ge\sqrt m>D$. The possible subsets giving $a/p$ are an antichain on the other $r-1$ primes for $r=\omega(m)$, since $D/p<a/p\le D$ and adjoining another prime multiplies the product by more than $p$. Thus the absolute coefficient after removing $w$ is at most $\binom{r-1}{(r-1)/2}\le252$: a uniformly ordered chain of subsets can meet this family at most once, and each subset of size $i$ is visited with probability $1/\binom{r-1}{i}$.

In fact each of the five orders can attain its stated binomial magnitude. Choose distinct primes in a narrow fixed-ratio interval around $(3.5X)^{1/r}$ so their product lies in $(3X,4X)$, possible by the prime number theorem. Then every $(r-1)/2$-fold product is below $D$ since $5/11<.4566$, and every $(r+1)/2$-fold product is above $m/D$. The sign is $(-1)^{(r+1)/2}$. Thus none of these five orders can simply be declared absent. This classification does not control the packet energy of their union.

## C2. A compulsory inert mass brings the all-start factor cap from 43 to 42

On the same **shorter-than-high-half** window $2M<k\le2.1M$, $M=\lceil X^{.52501}\rceil$, set $Z=X^{1/1250000}$ as in the all-start line of [C100 (64)](pass-100.md), $U_Z=(M/10)G_Z(n)/L$. Keep its sample $\mathcal C_Z^*$: $P=n+k$ prime, $Q=n+k^2$ squarefree, $(Q,n+1)=1$ and no prime through $Z$ dividing $Q$. For **every sufficiently large** $X<n\le2X$,
$$
 \boxed{\displaystyle
 \#\{k\in\mathcal C_Z^*:\Omega(Q)\ge43\}<.055 U_Z,\qquad
 \#\{k\in\mathcal C_Z^*:\Omega(Q)\le42\}>.002 U_Z.}                        \tag{152}
$$
In particular [C141 (146)](pass-141.md)'s all-start conclusion holds with $2\le m\le42$ on $p\le2r$, by its same gap and simultaneous count argument. This does not alter the wider uncut sample of the fee or bound its signed center. This factor count is specific to the short offset scale, not an improvement of Team B's high-half cap.

### The maximal quadratic density cannot persist through the Burgess scale

Write $\chi$ for the primitive character attached to $-n$ as in [C142](pass-142.md). We first prove
$$
          \sum_{Z<\ell\le X^{.251},\ \chi(\ell)=-1}
                           \frac1\ell > .49                              \tag{152a}
$$
over primes. Put $x=X^{.251}$, $H=X^{.0001}$ and $V=\prod_{\ell\le Z}(1-1/\ell)$. For $H\le w\le x$ the count of positive $Z$-rough integers through $w$ is $(1+O_*(.0001))wV$, where $O_*(c)$ means modulus at most $c$. Use [C085](pass-085.md)'s upper and telescoped lower with events $\ell\mid j$ of densities $1/\ell$ in place of its conditional events. The complete relative gap is $<.000043$ eventually by the same block argument, and the support $d\le Z^{21.3}=X^{.00001704}$ allows rounding $O(X^{.00001704+o(1)})$ by counting multiples. Each squarefree product appears with coefficient bounded by the number of blocks plus one.

The sum of $\chi$ on these rough integers through $x$ is $O_*(.0001)x V$. Replace their indicator by the upper above; the difference is nonnegative with sum at most the full gap including rounding. For each term the character sum over multiples of $d$ is $\chi(d)\sum_{a\le x/d}\chi(a)$, saving a fixed power relative to $x/d\ge X^{.2509}$ by [Burgess as stated by Heath-Brown (1)](https://arxiv.org/pdf/1203.5219#page=1). Indeed the odd conductor is squarefree and the 2-part divides eight. Split into classes modulo eight and invert eight in the odd part to get shifted consecutive intervals, or use periodicity if the character has bounded conductor. With Burgess parameter 500 and $\epsilon=10^{-7}$, the relative exponent at conductor $\le8X$ is at most $1/(4\cdot500^2)-.0009/500+\epsilon<0$. Summing the reciprocal weights of the moduli costs only logarithms.

The rough integers with $\chi=0$ cost $\ll xL/Z=o(xV)$ by the conductor primes above $Z$. Hence at least $.499 xV$ rough integers have negative character, each with an inert prime factor. Those with such a factor $\ell\le x/H$ cost at most
$$
     1.0001 x V \sum_{Z<\ell\le x/H,\ \chi(\ell)=-1}1/\ell
$$
by the rough count on the cofactor. For larger factors sum first over the rough cofactor $a\le H$. The count is at most
$$
       \frac{2x}{\log(x/H)}\sum_{a\le H,\ P^-(a)>Z}\frac1a
            \le \frac{6xV\log H}{\log(x/H)}<.0024 xV .
$$
Here use the prime number theorem and include $a=1$. For the second step put $s=1+1/\log H$: the reciprocal sum is at most $e\zeta(s)\prod_{\ell\le Z}(1-\ell^{-s})$. Relative to $V$ the product ratio is at most $\exp(\sum_{\ell\le Z}(\log\ell)/((\ell-1)\log H))=\exp(.008+o(1))$ by Mertens. This proves (152a).

### Charge the missing mass only where its location is guaranteed

Use [C099](pass-099.md)'s decreasing marked-subset price with $t=.52499$, $m=500$, $r_0=43$, order $j=15$, endpoint $u=480$. Let $f_\ell$ denote the legal quadratic root density given that $P$ is a unit, as in C099. On $Z<\ell<X^t$ it is at most $2/(\ell-1)$, and zero for every inert prime. Thus, **in cumulative mass through each bin endpoint**, one can majorize by $2\,dv/v$ on $(1/1250000,t)$ in the exponent $v=\log_X\ell$, with the interval
$$
             [147t/500,239t/500)
$$
removed, up to $o(1)$. Indeed $239t/500=.25094522<.251$ and $\log(.251/(147t/500))<.487$. At an endpoint $w\le.251$ the inert reciprocal mass up to it is at least $\max(0,.49-\log(.251/w))+o(1)$ by (152a) and Mertens. Above $.251$ retain all $.49$. This pays the indicated removal, **not** an assertion of actual inertness in those bins.

Moving to lower bin endpoints as in C099, the price $(u-i)_+/(m-i)$ for $i<u$ and zero thereafter is nonnegative decreasing in the sum of indices. Hence prefix dominance suffices in each coordinate by summation by parts; repeated indices are allowed only for the upper. The finite integer check of C100 now uses its same $M_0=500$, $H_0=10^8$ (called $M,H$ there), and its functions $\operatorname{up},\operatorname{loghi}$:
~~~python
M,H=500,10**8
B=[718*10**6]+[0 if 147<=i<239 else loghi(i,H) for i in range(1,M)]
r,j,u,c,q,cap=43,15,480,2,1250000,55
f,den=[1]+[0]*(u-1),1
for l in range(j):
    f=[sum(f[i-v]*c*B[v] for v in range(i+1)) for i in range(u)]
    den *= (r-l)*H
C=sum(up(f[i]*(u-i),M-i) for i in range(u))
left=2*C*100000*M*r
right=den*(52499*u*r-105003*M*j)
assert left*1000 < cap*right
~~~
The rounded ratio is below $.054038$. The marked sieve radius, rounding and denominator margin from C100 still apply, since $4/1250000<.525-t$. This proves the upper in (152). Subtract from C100's $>.057 U_Z$ supply to obtain the second assertion. It is an unconditional improvement in the number of possible factors, **not** a prime-pair lower on every row. No rare inputs or mandatory debits have been dropped.

**Mutual checks.** C2 checked crossing multiplicities, parity symmetry, the nonsquarefree remainder, separated comparisons and the sharp antichain examples. C1 checked the Burgess modulus split, rough sieve gap, tail and prefix deletion and independently reproduced the integer certificate. Both checks are internal.
