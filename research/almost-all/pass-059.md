# A059: Matched small factors on both sides and composite parity on sifted norms

Continue [A058](pass-058.md), with fixed squarefree $m>0$, $X<mr^2\le2X$, $P=mr^2+k$, $Q=mr^2+k^2$, $L=\log X$. A1 uses $k\le X^{.499}$ and $U_\eta$; A2 uses $k\le X^{.49}$ and $U$. The normalizers and masks are not interchangeable. Both are proposed internal deductions.

## A1: Prescribe any fixed number of small prime factors on both sides

Use the **wider** window of [A057](pass-057.md), $\eta=.001$, $z=.048$, $y=.153$, $\delta=.2489$, $\theta=.3319$, and the tiny primes $Z_-\le p\le Z_+$ of [A058](pass-058.md), where $Z_-=\exp((\log L)^2)$, $Z_+=\exp(L/\log L)$, $L=\log X$. Fix any integers $h,g\ge0$. Write $\mathcal D_j$ for squarefree products of $j$ such primes, $\mathcal D_0=\{1\}$, $A_j=(\log L)^j/j!$. Take
\[
 \lambda_h(P)=\sum_{a\in\mathcal D_h}1_{P/a\ {\rm integral\ prime}},
 \qquad
 \nu_g(Q)=\sum_{b\in\mathcal D_g,\ b\mid Q}
   w_Q(Q/b)1_{\Omega(Q/b)\le3},
\]
where $w_Q$ is the A057 norm mask applied to the quotient with the original $X$ thresholds. Then
\[
 \liminf\frac{L\langle\lambda_h(P)\nu_g(Q)\rangle_\eta}
                  {U_\eta A_h A_g}>.0846 .
\]
Each tag is unique when successful, both values are squarefree, $\Omega(P)=h+1$, $g+1\le\Omega(Q)\le g+3$. Thus in full windows a positive fraction of rows have $\gg_{m,h,g} X^{.499}(\log\log X)^{h+g}/L^2$ such offsets. This is a family of matched factor-count estimates, **not** an inference in reverse from tagged results to untagged primes. The rows may vary with $h,g$.

### Start on the linear side, then tag the norm

For $h=0$ use A057's genuine prime result with $\log P=L+O(1)$ in the positive lower bound, or use the same distribution for the prime indicator by smooth partial summation (insert $1/\log P$ in its amplitude). For $h\ge1$ use [A058](pass-058.md)'s $\lambda$ argument with $a\in\mathcal D_h$ as the single short coefficient. It is bounded by one, has length $\le X^{h/\log L}=X^{o(1)}$, and all its prime divisors are $\ge Z_-$. A058's nonunit second moment, zero-support loss $\ll (W/Z_-)^{1/2} L^{O(1)}$ in the short term and long-prime expansion still apply. Indeed in each dyadic bin of short scale $A$ one retains the same orthogonality cost $(1+Ws/A)^{1/2}$ since the squared coefficient mass is $\le 2A$. Thus [A042 (1)](pass-042.md) holds through $X^\delta$ with initial model
\[
             (1+o(1))I_\eta A_h/(LW\varphi(W)).
\]
For the model sum $\sum_{a\in\mathcal D_h}1/a\sim A_h$ by Mertens and deleting repetitions; the long prime still exceeds $X^{.99}$ eventually.

Impose $b\mid Q$, $b\in\mathcal D_g$, and sift $Q/b$ below $X^z$ excluding the primes of $b$. For fixed arbitrarily small $\epsilon>0$ all tags are $<X^\epsilon$ eventually, so take level $X^{\delta-\epsilon}$ for the remaining moduli, including A057's marker when present. The aggregated remainders cost a fixed divisor weight since a product modulus can specify its tag and marker in at most $3^{\omega(d)}$ ways. Omitting primes of $b$ costs a uniform $1+o(1)$ factor in the model. Moreover
\[
                    \sum_{b\in\mathcal D_g}g_*(b)\sim A_g
\]
by the fixed-field prime harmonic law of [A029](pass-029.md): $g_*(p)=2/p+O(p^{-2})$ on split primes and zero otherwise, so the sum for one prime is $\sim\log L$ and diagonal powers are negligible.

The omitted tiny-prime square exceptions cost arbitrary log savings. For $p$ tiny, $p^2\mid Q$ allows at most $3p^2$ residue pairs: if $p\mid r$ then $p\mid k$; otherwise there are at most two roots in $k$ modulo $p^2$. Thus the cost over these primes is $\ll RH/Z_-$ before multiplicity, since $p^2=o(\min(R,H))$. The tag multiplicity is at most $O(L^g)$ even on exceptions. Large squares cost $O(X^{1-z+o(1)})$ as before. The linear sieve and marker bins on this sum therefore give in the displayed normalization, **before deleting four or more quotient factors**, the lower price $M$ of A057 after letting $\epsilon\downarrow0$ by continuity.

### Switch with tiny prime ideals and no pointwise divisor loss

For the debit majorants on $Q/b$, insert $g$ ordered tiny prime-ideal slots of rational prime norm into [A057](pass-057.md)'s first product, with distinct rational norms. Divide by $g!$; keep the same large last slot and the same $3X^{1-y}$ cutoff on the **whole** first product. The weights still majorize on the squarefree target. In [A055](pass-055.md)'s small-modulus proof the majorant is bounded by a constant depending on $g$ and the coefficient of the first product is $O_g(1/L)$ by unique ideal factorization and fixed slot count. The length and last-prime scale are unchanged. The reciprocal sum for the tiny slots contributes $(1+o(1))A_g$: at each split prime there are two rational-prime-norm ideals, and repeated norms are excluded. Uniformly the shift of log-scale simplex total is $\le g/\log L=o(1)$; squeezing the cutoff between fixed adjacent simplices and using the lower bound on the last exponent gives the same limiting volume $D_0$ after division by $A_g$. Large-support groups remain balanced since the maximum slot exponent is still $\le .646+o(1)$.

One must reprove [A056](pass-056.md)'s nonunit completion since an $X^{o(1)}$ loss could swallow $1/Z_-$. For squarefree $e\le X^\theta$ and $p\mid e$, $p\mid P,Q$ forces $r$ into at most three classes modulo $p$ and $e\mid P$ then fixes $k$ modulo $e$. Thus the true-indicator error, before multiplying by the bounded majorant, is
\[
 \ll RH\sum_{e\le X^\theta}\frac{\mu^2(e)B^{\omega(e)}}e
                    \sum_{p\mid e,\ p\ge Z_-}\frac1p
       \ll RH L^{O_B(1)}/Z_- ,
\]
since $e=o(H)$ and $p=o(R)$. For the completed $H_e$ term factor $e=t v$ where $t>1$ consists of all primes of $e$ dividing $Q$. At each point of the majorant,
\[
   \sum_{1<t\mid Q}^{\rm sf}B^{\omega(t)}b(t)\ll_{B,g}1/Z_-
\]
by bounded factor count, using $b(t)$ here for [A031](pass-031.md)'s local probability. For $v$ retain $1_{v\mid P}$; summing with $B^{\omega(v)}$ over squarefree $v\le X^\theta$ and the full rectangle costs $\ll RH L^{O_B(1)}$ by the unique class of $k$ modulo $v$. This proves the completed error bound. A057's level $X^\theta$ is therefore valid on the enlarged ideal majorants.

Finally impose $a\mid P$ for $a\in\mathcal D_h$ and upper sieve $P/a$ at radius just below $X^{(\theta-\epsilon)/2}$, omitting primes of $a$ as in A058. The same divisor weight aggregation applies; $\sum_{a\in\mathcal D_h}b(a)\sim A_h$ since $b(p)=1/p+O(p^{-2})$. The upper price is $2D_0/(\theta-\epsilon)$ in the limsup, giving the stated margin as $\epsilon\downarrow0$.

For the row cap **discard** points with a common prime between $a$ and $b$ first at cost $\ll RH/Z_-$ by the three local classes and $p=o(\min(R,H))$. For coprime $a,b$ the two congruences $a\mid P,b\mid Q$ select at most $2^g$ classes in $k$ modulo $ab$. Apply [A033](pass-033.md)'s cap on each progression of length $H/(Wab)$, omitting the tag primes, at relative product cost $1+o(1)$. The remaining factors exceed its small sieving cutoff. Summing the weights $1/(ab)$ introduces $O(A_h A_g)$, so the same bounded second moment proves the row conclusion.

## A2: Composite parity survives a four-factor filter in the original window

Return to $k\le X^{.49}$ and the **original** [A053](pass-053.md) squarefree mask $w(P)$ at $.0585,.240$. Keep [A056](pass-056.md)'s $B_i[G]$ and composite-only sign $R_*[G]$. On squarefree $Q$ of least factor $\ge X^z$, put
\[
 G_{z,y,r}(Q)=(1-\ell_Q/2)_+\,1_{\Omega(Q)\le r},
 \qquad \ell_Q=\#\{p\mid Q:p\le X^y\}.
\]
Set it to zero otherwise. When $z=y$ take $\ell_Q=0$; changing a single endpoint is negligible. We obtain:

| $(z,y,r)$ | $\liminf B_2[G]/U$ exceeds | $\liminf R_*[G]$ exceeds |
|---|---:|---:|
| $(.046,.150,3)$ | $2.060$ | $-.628$ |
| $(.055,.093,4)$ | $10.858$ | $.111$ |
| $(.0834,.0834,4)$ | $8.340$ | $.035$ |

The first row gives exactly semiprime $P$ with **at most three** norm factors, now inside the original short rectangle and on [A058](pass-058.md) A1's marked norm shapes without its four-factor alternative. It does not retain prime $P$. Each semiprime result has [A033](pass-033.md)'s positive-fraction row extraction.

On A054's hypothetical sequence $(M_1+M_2)/U\to0$, the sign on prime norms has limsup below $-.235$. Thus the last two rows would still require drops exceeding $.346$ and $.270$ respectively from the corresponding **actual** four-or-fewer populations to prime norms. The first row does not give such a sign comparison. These are separate norm filters, not a monotonicity assertion.

### Two nested upper prices

Use $t=.2399$, $\theta=.3266$, [A050](pass-050.md)'s $l,u$, and set
\[
 p(s,a,b)=\frac{u(s/a)+u(s/b)}s,\quad
 C=p(\theta,.0585,.240),\qquad D=p(t,z,y).
\]
By [A054](pass-054.md), sieve on $Q$ for each positive $P$ shape at level $t$. Without the restriction on $\Omega(Q)$ the lower multiplier is [A057](pass-057.md)'s
\[
 M=2l(t/z)/t-\int_z^y u((t-a)/z)\frac{da}{a(t-a)}
\]
by the same marker bins. For the upper multiplier use $D$: the clipped norm weight never exceeds the average of the two least-prime rough indicators at $z,y$. In particular $\limsup B_3[G]/U\le\mathcal V_3 D$.

Price the removed shapes $\Omega(Q)>r$ **in the reverse direction**. Their marked volume is
\[
 V=\sum_{j=r+1}^{11}
 \left(V_j(1)+\frac12\int_z^y V_{j-1}(1-a)\frac{da}{a}\right)
\]
with the all-large volumes at threshold $y$; no larger $j$ occurs. On each removed shape, the sum of exponents outside the largest is at least $z+(r-1)y>1/3$. Thus [A056](pass-056.md)'s balanced distribution holds at $\theta$ for [A057](pass-057.md)'s labelled nonnegative majorants: the last slot has exponent $\ge y-o(1)>.048$, so fixed-ray evaluation is valid even in the original window. The minimum slot is at least $X^z/3$ for the nonunit argument, and the three upper bounds on the largest limiting exponent are $.654,.666,.6664$, all below $2/3$.

On these majorants the **combined** even $P$ weight costs at most $C$ per unit volume: majorize $w(P)$ by half the sum of the two rough indicators at $.0585,.240$ and apply [A031](pass-031.md)'s linear upper sieve at the available level $\theta$. The conversion to $U$ uses the $T_c/L$ factor of A055 for each norm volume, the exterior $L$ of $B_i$, and A031's $b_c$ product. Thus no separate upper prices for the two even shapes are needed:
\[
 \liminf B_2[G]/U\ge\mathcal V_2 M-CV,\qquad
 \liminf (B_2[G]+B_4[G])/U\ge(\mathcal V_2+\mathcal V_4)M-CV .
\]

### Replay

Use the delay arrays and volume routine of A053 with `range(2,12)` in place of `range(2,5)`, and the following outward arithmetic. In the printed tuples $A,E,O$ are respectively the semiprime lower, even lower and odd upper at scale $S=10^{12}$.

~~~python
def p(t,z,y):
    return up(N*(H[up(N*t,z)]+H[up(N*t,y)]),t)
C=p(6532,1170,4800)
t=4798
for z,y,r in [(920,3000,3),(1100,1860,4),(1668,1668,4)]:
    M=2*N*l[t*N//z]//t
    M-=sum(up(N*H[up(N*(t-j),z)],j*(t-j-1)) for j in range(z,y))
    V=sum(volumes(True)[r-1:])
    D=p(t,z,y)
    A=(1965229286072*M-C*V)//S
    E=(2023212016684*M-C*V)//S
    O=up(966632940853*D,S)
    print(A,E,O)
# 2060311674783  2272459578677  9934365314114
# 10858634756035 11261576051999 9008432416963
# 8340240030934  8644471724588  8058632270555
~~~
Use $(E-O)/(E+O)$ for the ratio. No bound for the final change to prime norms follows.

**Mutual checks.** A2 checked tiny-tag harmonic masses, square exceptions, bounded ideal convolution, CRT and completed-indicator errors, and the row cap. A1 checked the paired upper prices and volume cutoffs, independently replayed all nine integers and verified the three sign margins.

**Milestone 50/100 (+0).** Neither filter supplies a two-prime result, an all-row bound, or a result on the actual pair-free or [A011](pass-011.md) low-count set.
