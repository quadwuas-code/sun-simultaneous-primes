# A056: Full switched norm radius and a five-factor parity comparison

Use [A055](pass-055.md)'s smooth windows and prescribed legal cell, $m>0$ fixed squarefree, $X<mr^2\le2X$, $1\le k\le X^{.49}$, $P=mr^2+k$, $Q=mr^2+k^2$, $U\sim F_m I_X/(L N_{PQ}(W))$, $L=\log X$. Proposed internal deductions, using different samples in the two calculations.

## A1: Complete the local factor on nonunits, then switch at full radius

In [A055](pass-055.md) the upper sieve on $P$ was restricted by the smallest norm slot. Remove this restriction. For fixed $z\ge .045$ and $4\le j\le 1/z$ use A055's $D_j$ with $z$ replacing $.117$, assuming $(j-1)z>1/3$. Then A055 (1) holds through $e\le X^\theta$, every fixed $\theta<49/150$, **without the restriction on the prime divisors of $e$**. The small-modulus argument uses first-product length $3X^{1-z}\ll X^{.955}$; for the last-slot fixed-ray argument require in addition $z>.048$ so $5z/24>.01$ (all uses here satisfy this). More generally it suffices that the slot designated last have lower exponent $>.048$, with its corresponding first-product cutoff. We only claim the main term under this last-slot condition.

For $(e,2mW)=1$ squarefree, replace the divisibility indicator by
\[
 H_e(\alpha)=\prod_{p\mid e}
   \big(1_{p\nmid Q}1_{p\mid P}+1_{p\mid Q}b(p)\big).
\]
A factor on nonunits is **the constant** $b(p)$, not zero. All $Q$ on the majorant have least factor $\ge X^z/3$. At a fixed point, the total $B^{\omega(e)}H_e$ over $e$ meeting $Q$ is $\ll X^{-z+o(1)}$ by the divisor bound on $PQ$: each such nonzero product pays at least one $b(p)\ll1/p$. The true indicator at those $e$ costs $X^{o(1)}$ only if $P,Q$ share some $X^z/3\le p\le X^\theta$. Then $k(k-1)=0\bmod p$ and $mr^2=-k\bmod p$. This is at most three residue pairs, hence summing the rectangle counts $O(X^{.99}/p^2)$ costs $O(X^{.99-z})$ in all, or zero for an empty range. Thus replacement on the bounded majorant saves a power even with the weights. At primes dividing $2mW$ the original centered problem is zero as in A055.

Now $H_e$ is exactly the product of $b(p)+C_p$, where $C_p=1_{p\nmid Q}(1_{p\mid P}-b(p))$ is the centered unit kernel of [A048](pass-048.md). The term of empty support cancels; omitted factors cost only $\sum_{t\le X^\theta} B^{\omega(t)} b(t)\ll L^{O_B(1)}$. This works also after dualizing with arbitrary phases on $e$. Use A055's small-modulus convolution for $q\le L^D$ and keep the actual prime ideal slots above this. Since no slot exceeds $X^{1-(j-1)z+o(1)}$, split the dyadic products as in A055 with $X^{1/3}\ll Y\ll\sqrt X$ the shorter group and $YV\asymp X$. After the same log-cost separations the squared-sum bounds and pointwise divisor bounds are unchanged. Through $q\le X^{.3233}$ apply [A031](pass-031.md)'s balanced estimate as in A048. Above this apply A048 (1)–(2) directly: $\sqrt Y=o(J)$, $R^2/T\ll X^{2/3-.01}/J^2=o(J)$, $\rho=J^3T^2/X\le O(X^{3\theta+.02-1})$ for $J\asymp q$, $R=\sqrt V/J$, $T=X^{.01}$. These use only the two separated groups and bounded coefficients, not any prime ideal identity. This gives the claimed level.

Take $\theta=.3266$ and sieve radius $X^{.1633}$ (strict upper endpoints). The [A055](pass-055.md) debit multiplier drops from $1/.1169$ to $1/.1633$. The old least-factor exponent $.117$ now yields margin $>.1420U$ in the liminf since $.409919-.043741/.1633>.1420$. We can also **raise the least factor to $X^{.1181}$** for genuine prime $P$, squarefree $Q$, $\Omega(Q)\le4$. Indeed [A052](pass-052.md)'s outward replay with
~~~python
t,z = 4798,2362  # N=20000, S=10**12, recompute M,R
# use range(2,9), accumulate if r>=5
assert (M,R,bound(False),bound(True)) == (
    256935250504,8336807002918,40974137085,41079866619)
~~~
gives margin $>.256935-.041080/.1633>.00537$ in units $U$. The extraction of [A033](pass-033.md) and [A035](pass-035.md) applies as in A055. This does not yet remove the four-factor case.

## A2: A real conditioning step on the composite-sign sample

Keep **exactly** [A053](pass-053.md)'s squarefree $P$ mask $w$ with cutoffs $.0585,.240$ and [A054](pass-054.md)'s composite-only ratio $R_*$. For any norm filter $G$ use
\[
 B_i[G]=L\langle w(P)1_{\Omega(P)=i}G(Q)\rangle,\qquad
 R_*[G]=\frac{B_2[G]+B_4[G]-B_3[G]}{B_2[G]+B_4[G]+B_3[G]} .
\]
Set $t=.2399$, $z=.050$, $y=.2398$. Here $z,y$ concern **only the norm**. Take $G_5$ to select squarefree $Q$ with least factor $\ge X^z$ and at most five prime factors. On the squarefree rough sample set
\[
 h(Q)=\left(1-\frac{\sum_{p\mid Q}(y-\log_X p)_+}
                              {6y-1-\log_X3}\right)_+,
\]
and set $h=0$ elsewhere. For large $X$, $0\le h\le G_5$ since $Q\le3X$. Both filters equal one on prime norms. We obtain
\[
 \liminf B_2[G_5]/U>7.745,\qquad
 \liminf R_*[G_5]>-.155,\qquad
 \liminf R_*[h]>-.099 .
\]
Thus on A054's hypothetical sequence $(M_1+M_2)/U\to0$, passing from **at most five** to prime factors on the norm side would still require a sign drop exceeding $.080$ unweighted or $.136$ with $h$. This is not a comparison across independent samples: within each calculation $P$ keeps the same mask on the same offsets. The semiprime mass counts $P$ with **exactly two** factors, and is not conditioned on prime $Q$.

### Proof and replay

Apply A054's distribution at level $t$ for each $i=2,3,4$. The rough sample may be restricted to squarefree norms throughout at negligible cost: $O(X^{1-z+o(1)})$ by the norm representation bound. For the lower bound drop the outer positive part in $h$ on that sample. In the prime-marker debit use [A031](pass-031.md)'s fixed-bin argument now with $g_*$ on $Q$: the remaining level in a bin ending at $b$ is $t-b>0$ (allow arbitrarily small fixed slack), the sieve primes are strictly below $X^z$ and cannot equal the marker, and the multiplicity at a product modulus is bounded by its divisor count. The bin mass tends to $\int da/a$ in model units by [A029](pass-029.md)'s fixed-field local product. Refine bins after taking limits. With $l,u$ from [A050](pass-050.md), $d=6y-1$, the resulting inequality is
\[
 \liminf B_i[h]/U\ge \mathcal V_i A,\qquad
 A=\frac{2l(t/z)}{t}
     -\frac{2}{d}\int_z^y\frac{(y-a)u((t-a)/z)}{a(t-a)}\,da .
\]
For the upper bound $G_5$ costs at most the rough price $B=2u(t/z)/t$ per unit $\mathcal V_i$. For $h$, even just the least factor gives on the rough sample
\[
 h\le 1-\frac{y-z}{d}+\frac1d\int_z^y1_{P^-(Q)\ge X^a}\,da.
\]
Indeed $y-z<d$ and the actual denominator in $h$ is smaller. Hence the upper price is at most
\[
 C=\frac2{td}\left((d-y+z)u(t/z)+\int_z^y u(t/a)\,da\right).
\]
Use upper step functions for the last integral. With the monotone outward arrays of A053 through the delay loop, the following lower/upper/upper integers certify the bounds at scale $10^{12}$; in the debit take the larger numerator and the smaller endpoint of each denominator factor.

~~~python
t,z,y=4798,1000,4796
d=6*y-N
A=2*N*l[t*N//z]//t
A-=sum(up(2*N*H[up((t-j)*N,z)]*(y-j), j*(t-j-1)*d)
       for j in range(z,y))
B=up(2*N*H[up(t*N,z)],t)
C=up(2*N*((d-y+z)*H[up(t*N,z)]+sum(
      H[up(t*N,j)] for j in range(z,y))),t*d)
assert (A,B,C)==(3941160347094,11262872199234,10061243193515)
~~~

Multiply the lower by $\mathcal V_2>1.965229286072$ for the semiprime bound. For the ratios take the even lower $2.023212016684 A$ and the odd uppers $.966632940853 B$ or $.966632940853 C$ as in A054. The row extraction of [A033](pass-033.md) applies to the new semiprime population with roughness $.050$ and normalization $L$: its upper majorants only require a fixed positive roughness exponent. The extra conditioning all the way to prime norms remains open.

**Mutual checks.** A2 checked the nonunit replacement, shared divisors, large-support level, four replay integers and both forward margins. A1 checked the clipped norm weight, marker ranges, normalization and row extraction, independently reproducing the three sieve integers, semiprime lower bound and sign ratios. Both approve.

**Milestone 50/100 (+0).** Neither calculation supplies simultaneous primes. The positive-fraction statements concern the fixed-kernel rows, not [A011](pass-011.md)'s deficient set or the genuinely pair-free inputs. No intersection with other routes is assumed.
