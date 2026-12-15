# A107: Sharper collision and local matching bounds from both coordinates

## A1. A two-coordinate bound for the original ordered collisions

Keep [A106 A1](pass-106.md)'s $C$ with all the [A105](pass-105.md) conditions. We improve the numerical upper:
$$
                         \limsup C<3478 .                          \tag{1}
$$
The gain is in the level for **simultaneous** congruences on neighboring squares. A complete sum over a norm line can have size the whole prime, not its square root. We must keep its frequency restriction.

### Separate parabolas, norm lines and intersection points

Fix the nonzero shifts $a,b$, $|a|,|b|<H$. Write $N=\sqrt Y$. For the large primes $q>w=L^{4000}$, a linear-value hit is one of the two parabolas
$$
             k=-r^2,\qquad k=-(r+a)^2-b.
$$
A norm hit is one of the lines $k+b_i=\pm\sqrt{-1}(r+a_i)$ if $q$ splits, and one point for each center if inert. Here $(a_i,b_i)$ runs over $(0,0),(a,b)$. No two parabolas coincide and no two lines coincide: in particular $0<a^2+b^2<q$. Thus any union of these events has indicator expressible as a bounded signed sum of whole parabolas, whole lines and individual points, including the intersection corrections. A union of **only norm hits** uses no parabolas.

Let $d$ be squarefree on these primes. At each prime impose such a union, with combined density $g(d)$ by CRT. Also impose any periodic test of values in $[0,1]$ modulo $m=Y^{o(1)}$ coprime to $d$, of mean $\delta_m$. For a fixed smooth compactly supported weight $W(r/N,k/N)$ the count is
$$
 Y\left(\int_{\mathbb R^2}W\right)\delta_m g(d)
      +O_W\left(m^2 c^{\omega(d)}\sqrt{d_P}\right),               \tag{2}
$$
where $d_P$ multiplies just the primes at which a parabola can be used and $c$ is absolute.

Indeed expand the large events and apply Poisson summation modulo $md$. In one term split $d=ABC$ by the three types parabola, line, point respectively. At frequency $(h,j)$ the complete sum is bounded by
$$
             m^2\sqrt{A(A,h,j)}\,B,
$$
and vanishes unless at every $q\mid B$ the frequency is orthogonal modulo $q$ to its chosen line direction. The first bound follows by squaring a quadratic Gauss sum and summing over the difference variable: for $q\nmid j$ its magnitude is $\sqrt q$, for $q\mid j$ it vanishes unless $q\mid h$ too. CRT rescales both frequencies by the same unit. In particular the line condition forces $B\mid h^2+j^2$.

For each $e\mid A$ with $e\mid h,j$, divide both coordinates by $e$. Frequencies subject to the line conditions form a lattice of minimum nonzero length at least $\sqrt B$ after this division, since **differences** still satisfy those same line conditions. Hence the number of nonzero frequencies of length at most $U$ in this group is $\ll U^2/(e^2B)$, zero for $U<e\sqrt B$. Bound $\sqrt{(A,h,j)}$ by the sum of $\sqrt e$ over such divisors. Summing with the smooth Fourier decay at scale $U_0=md/N$, the factor $B$ cancels, $\sum_e e^{-3/2}$ converges, and $Y/(md)^2$ cancels $U_0^2$. This proves (2) since $A\mid d_P$; the zero frequency gives the exact main term.

### Apply to the tiled sieve

Take a nonnegative smooth majorant of the box, equal to at least one on a neighborhood of
$[\sqrt{1.1},\sqrt{1.8}]\times[.5,1]$ in scaled coordinates. This covers both box requirements on actual first positions for large $Y$. Write $c_0=(\sqrt{1.8}-\sqrt{1.1})/2$; we can send $\int W$ down to $c_0$ **after** the large-$Y$ limit. Retain the exact same-tile conditions in both coordinates. Let $\delta_{a,b}$ denote the periodic joint density of these conditions and avoidance of all small roots through $w$. Then
$$
        c_0Y\sum_{a,b}\delta_{a,b}
             =(1+o(1))V_w^4\mathcal N B_{\rm tile}L^2,\qquad
                  B_{\rm tile}=10000 .                            \tag{3}
$$
To see this, count just these conditions in the unweighted rectangle with $r^2\in(1.1Y,1.8Y]$. Relative to the two actual boxes only $O(HN)$ points per shift change. Counting by rows gives [A106 (2)](pass-106.md), since on each row Bonferroni at depth near $(\log L)^2$ for primes not dividing $H$ has arbitrary log savings in density and $Y^{o(1)}$ rounding. Counting instead in both coordinates at once gives $c_0Y\delta_{a,b}$ up to $O(YL^{-100}+N Y^{o(1)})$ per shift: the same Bonferroni truncation has moduli $m=Y^{o(1)}$ including $H$, density tail controlled by $6/q$ per prime, and boundary rounding $O(mN+m^2)$ per modulus even counting every residue. This proves (3) while keeping the actual prime factors of $H$.

Use the Selberg square of radius $Y^\rho$, $.066<\rho<1/3$. At $q>w$ impose all hits below $Y^{.066}$ and only linear hits above in the forbidden set. Its plane density is $(4+2\chi_{-4}(q))/q+O(q^{-2})$ below, $2/q+O(q^{-2})$ above, uniformly by the intersection description. Thus [A106 (4)](pass-106.md) and the same one-prime subtraction give the identical normalized denominator lower with this **larger** $\rho$: the accumulated perturbations from $O(q^{-2})$ are $o(1)$ after scaling by $(LV_w)^4$, by charging each to the unrestricted product through $Y^\rho$ of size $O((LV_w)^4)$.

Expand and truncate the small sieve as in A106, using (2) with $d$ the lcm of the two large divisors. Each pair costs at most $Y^{\rho+o(1)}$, including the small periodic expansion. Total error per shift is $O(Y^{3\rho+o(1)}+Y L^{-100})$. Inserting (3), then taking the smooth limit and $\rho\uparrow1/3$, bounds $\limsup C$ by
$$
 \frac{24\cdot3^4}{1-2\left(\log(500/99)-\sum_{j=1}^4(.802)^j/j\right)}
       < \frac{1944}{1-2(.22051)}<3478 .
$$
The log bound follows from the odd log series through degree 51 with geometric remainder. This remains only an upper on the marked statistic; it does not give the requested excess bound.

## A2. Recover level by averaging the block index without pooling the matches

Keep [A106 A2](pass-106.md)'s exact quantities. We improve its bound to
$$
                M\le\frac{73111}{83598}(19.608-x)+o(1),
                \qquad\limsup M<17.149.                           \tag{A2.1}
$$
Here the improvement is from **averaging a squared discrepancy** over the block index. The unmatched count is still a sum of separate positive parts. A positive supply in another block does not repair a local shortage.

### Joint block RMS

For A106's block conclusion one may replace its level conditions by
$$
 \alpha/2+\beta<.45,\quad\alpha+\beta<.5995,\quad
           1.5\alpha+\beta<.7245,\quad 2\alpha+\beta<.95 .           \tag{A2.2}
$$
We need only the complete, equal-sized blocks; a single merged final block carries $O(X^{-.049})$ weight, negligible by [A105](pass-105.md). Write $h=\lfloor X^{.45}\rfloor$, $T\asymp X^{.049}$ for the number of equal-sized blocks, and $R=\sqrt X$. Use the same smooth weight translated by $u h$ for $0\le u<T$. The divisor coefficients are common to all these blocks and rows.

Use [A070 (5)](pass-070.md)'s grouping $e\asymp E,d\asymp D$, $s=(e,d)$, $v\mid d/s$. With $Z=WED/s$, the nonzero Poisson frequencies are $j$ with $1\le |j|\ll X^\epsilon Z/h$ at moduli $m'=Wed/s\asymp Z$. The only dependence on $u$ in a frequency is its additive phase with frequency $\pm jh/m'$. In the squared sum, after dropping the row indicator as in A070, we have a product of its old quadratic row average and the geometric average over $u$. This separation uses the rectangular row set and fixed block endpoints.

Hold the first term fixed and also the second modulus $m''$. The sum over its frequencies $j'$ of the absolute geometric averages is
$$
 \ll X^{O(\epsilon)}(1+Z/(hT)).
$$
Indeed the arguments are spaced by $h/m''$ before reduction modulo one in an interval of length $O(X^\epsilon)$. Use $\min(1,1/(T\|\cdot\|))$ and sum by distance to each nearest integer, absorbing logarithms. This saves a factor $\ll X^{O(\epsilon)}(T^{-1}+h/Z)$ relative to the trivial frequency budget $Z/h$, including when $Z/h$ is small.

Only apply the saving to the two frequency-independent majorants $R^{-1/2}+\sqrt{ee'}/R$ of the quadratic average. For the reduced-denominator term $q^{-1/2}$ use A070's original gcd sum unchanged. Thus the RMS over **both** indices in this group is at most
$$
 X^{O(\epsilon)+o(1)}\frac{ED}{s^2v}
 \left[\sqrt{s/E}+
 (R^{-1/4}+\sqrt{E/R})\left(T^{-1/2}+\sqrt{sh/(ED)}\right)\right].
$$
Sum over $s,v$ and the dyadic ranges: the worst five exponents are
$$
 \alpha/2+\beta,\quad\alpha+\beta-.1495,\quad1.5\alpha+\beta-.2745,\quad
 (\alpha+\beta)/2+.100,\quad \alpha+\beta/2-.025 .
$$
They are all strictly below $.45$. Chebyshev permits simultaneous use of finitely many arrays off blocks of negligible total weight, with no regularity requirement on the later selection of shortages.

### New block bounds and replay

Use A106's vector lower and band upper at levels $.340,.2144$ and its disjoint tagged lower at $\alpha=k/1000,\ \beta=.7244-1.5\alpha$ with $280\le k\le350$. These meet (A2.2). In its notation, outside a negligible set of blocks,
$$
             a^\circ>86.235,\quad b^\circ<75.748,\quad a>2.637 .
$$
Here is the replay starting immediately after A106's definition of $\mathrm{low}$, with its four arrays and input ticks.

~~~python
p,z,b=sv(6800,1600),sv(6800,825),sv(6800,1478)
q=sv(4288,900)
Ag=low(p,q);B=F((z[1]-b[0])*q[1],S*S)
assert Ag>F('86.235') and B<F('75.748')
def lg(x):return 2*sum(F(1,(2*x-1)**j*j) for j in (1,3,5))
T=F(0)
for i in range(81,111):
 for j in range(46,80):
  a=max(low(sv(20*(k-i),20*i),sv(14488-30*k-20*j,20*j))
      for k in range(280,351))
  T+=max(a,0)*lg(i)*lg(j)
assert T>F('2.637') and F('19.608')*73111/83598<F('17.149')
~~~

Use A106's actual prime-union loss bound without changing the global sieves. The local ratio is at most $(75.748-2.637)/(86.235-2.637)$, proving (A2.1). It does not imply the $.70$ condition or any individual prime-pair assertion.

**Mutual checks.** A2 checked A1's parabola and line decomposition, frequency lattice packing, density normalization and limiting constant. A1 checked A2's block phase averaging, mixed term exponents, residual levels and four-array numerical bounds. Both approve.

**Milestone 50/100 (+0).** The marked upper and the local matching upper improved but remain above their respective tests. Neither estimates an individual prime-pair count.
