# B185: A gap in the small factors and growing menus on genuine hits

**R35 Persistent. Team B 45/100 (+0) on the every-start two-prime target.** Both lanes use the [external #003 strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Allow arbitrarily many very small factors, not just a higher roughness floor

Write $a=.08$, $b=.00125$, $\delta=.03$ and use the continuation from [B182 (67)](pass-182.md)
$$
 Y(r)=\max(0,\min((r-.48)\,.03125/.01975,\ .531-r)).
$$
It has peak $.03125$ at $.49975$ and $V_0=.0625$, $V_1<5.17$ in [B184 (70)](pass-184.md). Call a row a gap row if $Q$ has **no** prime factor in $(n^b,n^a)$. Keep $P$ prime, $P^-(Q)>n^\epsilon$, the original window and all markings. We get
$$
 \boxed{\displaystyle
 \limsup_{\epsilon\downarrow0}\limsup_{n\to\infty}
              \mathfrak A_\epsilon[Y;\ \mathrm{gap}]<.01329.}        \tag{71}
$$
This is on the **continued test**, not permission to change the taper on just some rows. For the original assignment a sufficient remaining upper on $\mathfrak A_\epsilon[Y;\ \mathrm{not\ gap}]$ in the same order of limits is $.00110$. We have no such estimate. To check this transfer, the model constant $C_Y=a e^\gamma\int_{.48}^{.531}N'(r)Y(r)\,dr$ exceeds $.000510$ since $N'>4.5$ there. Indeed repeat [handoff 180](handoff-180.md)'s same derivative enclosure on the extended range with $1/2000$ cells: the lower is above $4.6$. Thus the **full** original statistic equals the full continued one plus $C_\psi-C_Y+O(\epsilon^\sigma)+o_\epsilon(1)$, with $C_\psi<.00046$. This gives the claimed sufficient budget.

### Stop and sieve

For fixed $\epsilon<b$ use levels $b_j=\max(\epsilon,b/2^j)$ through the first equality with $\epsilon$. Select all distinct primes $n^\epsilon<p\le n^{b_j}$ dividing $Q$, of product $m_j$. Stop at the **first** $j$ with $m_j\le n^\delta$. Write $m=m_j$, $v=b_j$, $s=\log_n m$, $\mathbf u=\mathbf y(m)$. Group the divisor sum by its part $h$ on primes above $n^v$, $r=\log_n h$. All marks are on $h$; the grouped weight is
$$
        D(\mathbf y(h))\sum_{e\mid m}\mu(e)Y(r+\log_n e).
$$
The translated difference has the same $L^1$ norm as in (70), up to translation and a global sign. It vanishes off $.45\le r\le.531$ since $s\le\delta$. In particular $h\ne1$. It is this whole expression whose positive part we may majorize.

At $j>0$ the selected band $(n^v,n^{b_{j-1}}]$ has product exceeding $n^{\delta-s}$. Multiply its primes until just past this, obtaining a squarefree witness $w$ with $\delta-s<\log_n w\le\delta-s+2v$. At $j=0$ take $w=1$. Let $w'=w/(w,h)$; the prescribed squarefree modulus $M=hmw'$ has exponent at most $.531+\delta+2b$. Use [B181](pass-181.md)'s integer square at radius $(n^{.9999}/M)^{1/2}$, prescribing all reduced roots of $M$, sieving $P$ off this modulus, and sieving $Q$ through $n^v$ and in the forbidden gap except at prescribed primes. No conditions on other band primes are required.

In units of $W_A$ the main-term upper, up to uniform $o_\epsilon(1)$ in the multiplier, is
$$
    \frac{2}{.9999-\log_n M-2a}\,\frac b v \ f_h f_m f_{w'} .       \tag{72}
$$
Indeed in [B019](pass-019.md)'s normalizer the expected auxiliary log exponent is at most $a+o(1)$ by B150 and the omitted-prime harmonic error is $O_\epsilon((\log n)n^{-\epsilon})$. The survival product through $n^v$ and in the gap, divided by $V(A)$, tends to $b/v$ even after omitting the prescribed primes. For fixed $\epsilon$ the number of representations of $M$, its root count and all coefficients are bounded in terms of $\epsilon$; CRT errors again sum to $o_\epsilon(W_A)$. We may hence pass in each positive main-term upper to exponent integrals with factorials by B150 before sending $\epsilon$ to zero. Threshold faces have measure zero for nonempty continuous variables.

### The first level, including signs

At $j=0$, $h$ uses only primes at least $A$. On $.45\le r\le.531$ the raw coefficient $D_*$ in [B183 (69)](pass-183.md) is negative even for one mark by B181. Consequently the absolute coefficient density at count $i\ge1$ is
$$
      T_i=B_1*G_{i-1}-k_0G_i-B_2*G_{i-2}
$$
with the last term omitted for $i=1$. For odd $i$ the signed coefficient is positive, for even $i$ negative. The same $N=8000$ mesh and upper convolution rules in B183 give
$$
 \sup\sum_{i\ {\rm odd}}T_i<1.98,\qquad
 \sup\sum_{i\ {\rm even}}T_i<1.35,\qquad
 \int_{.48}^{.531}\frac{2Y(r)}{.8399-r}\sum_{i\ {\rm odd}}T_i(r)\,dr<.00906 .
$$
For reproduction sum through six, use the full interval $[.45,.531]$ for the suprema, and in the last integral on a cell $[x,x']$ use $\max(0,\min((x'-.48)\,.03125/.01975,.531-x))$ and denominator $.8399-x'$. Before relaxation the uppers are below $1.9761,1.3471,.00905$. The last integral pays $m=1$.

If $m>1$, the integral of the translated difference on the whole line is zero. Hence each of its two signs costs **half** the absolute integral, using the respective supremum for the density in $r$. Now (72) and (70) give for all such patterns together the upper
$$
              \frac{3.33}{.8399-.531-.03}
                  (.0625b+34(5.17)b^2)<.00422.
$$
Here we dropped the restriction on $s$ only after the sieve and the density estimate.

### Oversize products at the preceding level

At $j>0$ insert $\exp((s+\log_n w-\delta)/v)\ge1$ in (72). We can drop the size restrictions after bounding the first fraction by eight. The integrated absolute finite differences, including the empty list, cost at most
$$
       \|Y\|_1+e v V_0+20000 v^2 V_1<1
$$
by the tilted form of (70). For the other variables use $|D|\le16$ by B181 and the six-mark limit. After releasing the witness product constraints, a prime of $h$ in the preceding band can also belong to $w$ at added multiplier at most $e^2$; new witness primes cost an Euler product at most $\exp(e^2\log 2)$ in the limit. Charge no second density on the overlaps. For the $h$ density multiply by $r$ and distinguish one exponent as in B181. Its weight is at most $1+e^2$, and all remaining variables can be summed freely over $(v,b]$ and $[a,.531]$, with extra weight $e^2$ on the preceding band. Including new witness primes the density is therefore bounded by
$$
 \frac{1+e^2}{.45}
       \exp(\log(.531/a)+\log(b/v)+2e^2\log2)<4\cdot10^6\, b/v .
$$
The resulting total is at most
$$
 8\cdot16\cdot4\cdot10^6
             \sum_{j>0}(b/b_j)^2 e^{-\delta/b_j}<10^{-7}
$$
for $\epsilon<b/2$, since $b/b_1=2$, the ratios double until the possibly clipped last step, and $\delta/b=24$. Combining these three costs proves (71). The unsolved case now requires at least one prime in the indicated middle range; neither a small constant for those rows nor a bound on the rest of [B151](pass-151.md)'s exterior follows.

## B2. Growing menus and shorter intervals, with the true denominator

Use [B155](pass-155.md)'s $E(n;I,r,b)$, the absolute bias of the **full** reflected sign at actual prime-pair hits, with missing cost one. Fix $A_0\ge1$. There exists a sufficiently small constant $\sigma>0$ such that with $V=\exp(L^\sigma)$, for every fixed $\delta>0$, outside [B168](pass-168.md) tiles totalling $O_{\delta,A_0,\eta}(XW^{-c_\eta})$ starts, the following holds. In a tile choose any cell
$$
 C=U\cap(a+q\mathbb Z),\qquad U\subseteq\mathcal T\text{ an interval},\quad
 Z=|U|\ge H^2/R^{A_0},\quad 1\le q\le R^{A_0}.
$$
Choose any menu of at most $V^3$ triples $(I_0,r,b)$, $I_0\subseteq[H]$ an interval of length $\ge H/R$, $1\le r\le R$, $b\bmod r$. Then
$$
 \boxed{\displaystyle
  \#\{n\in C:\ \max E(n;I,r,b)\ge\delta\}\le |C|/V.}                  \tag{B}
$$
The maximum runs over menu entries legal at that row, $((n+b)(n+b^2),r)=1$, and **all** subintervals $I\subseteq I_0$ of length $\ge\max(H/R,|I_0|/V)$. Take the empty maximum as zero. Cells and menus may be chosen after inspecting the data; the exceptional rows within a cell can depend on its menu.

In particular take $I_0=[H]$ and put every $r\le V$ and all its residues in one menu. All these tests and intervals of length at least $H/V$ hold together outside $O_\delta(X/V)$ starts in total, counting any dropped end fragments. At the full dyadic $d$ one gets a growing list, **not** its unrestricted maximum. These cells are longer than those of [B156](pass-156.md); the gain is the growing list and quantitative exceptional fraction, not an improvement in every parameter.

### Stretched rates on the normalized numerator

For any one interval $I$ of length $\ge H/R$, fixed $z$, actual $f=f_{d,z}$ and arbitrary one-bounded $A,u,v$, we first prove
$$
  \left|\mathbb E_{n\in C,\ k\in I\cap(b+r\mathbb Z)}
            A(n)u(n+k)f(n-k)v(n+k^2)\right|\le \exp(-L^{2\sigma}) .     \tag{B1}
$$
The tile deletion here is $O(XW^{-1})$. Split into lifts $b'\bmod l$, $l=\operatorname{lcm}(q,r)$. Partition $I$ into comparable consecutive intervals of length $Y\asymp\min(|I|,Z/H)$, so $HY\ll Z$ and $Y\gg H/R^{A_0}$. Take one part and write its selected offsets $k=k_0+lj$, $j\in[J]$, $J\asymp Y/l$. Let $B$ be the hull of the possible $Q$ intersected with the class $a+(b')^2\bmod q$, so $|B|\asymp Z/q$. Define the dual $D$ as in [B180](pass-180.md) on $B$, now with prefactor $|B|/(|C|J)$ and summing over just those rows and offsets. It is $O_z(1)$ and its pairing with $v$ on $B$ equals the part average.

The [B182](pass-182.md) nilsequence argument applies to $D$ on any progression $\mathcal P\subseteq B$ with $|J_Q|/|\mathcal P|\le R^{O_{A_0}(1)}$. Indeed use the restricted row mask, expand the offset interval and residue with mass $O(\log H)$ and insert the old $d$ labels. The factors $|B|/|\mathcal P|, |\mathcal T|H/(|C|J),d$ cost $R^{O_{A_0}(1)}$ altogether. For B184's fixed $s_*$ we may now require
$$
                    \|D\|_{U^{s_*}(\mathcal P)}\le\exp(-L^{3\sigma}).
$$
To check the rates, at this threshold the cited inverse theorem has dimension at most $L^{O_{s_*}(\sigma)}$, with log complexity, log Lipschitz norm and negative log correlation bounded on the same scale. Throughout B181-B182, each cost raises bounds to powers polynomial in dimension, up to comparable factors from rational linear algebra, Fourier truncation and the explicit normalizations. For example a Fejer expansion with cutoff $T$ in dimension $m'$ adds $O(m'\log(2T))$ to the logarithmic cost. There are only a fixed number of these operations depending on $s_*$, since descent is by step. Thus all log losses together are $O_{A_0,z,s_*}(L^{.110+O_{s_*}(\sigma)})=o(L^{.120})$ for sufficiently small fixed $\sigma$, so [B172](pass-172.md)'s saving still contradicts the final lower. This widens B181's cost convention, not its number of operations.

### Localize the output after the three squares

Use [B183](pass-183.md)'s first three Cauchy steps with $r$ there replaced by $l$ and $m=2l^2$. Take the starting cyclic period a multiple of $m$ comparable to a sufficiently large constant times $Z$. There is no alias on the starting hulls: their lengths are $O(Z)$ since $HY\ll Z$. Average $n$ on its **one** coset modulo $q$, losing a bounded factor only, since all three translations preserve this coset. After $x=n+k^2$, the new variable runs over the fixed output coset modulo $q$, as $q\mid l$. Its origin factor vanishes outside $B$.

Split $x$ into classes modulo $m$ and partition each class in $B$ into consecutive index intervals of lengths $\asymp J^2$ and at most $2J^2$. This is possible since $Z/m\gg J^2$. These progressions satisfy the preceding inverse length condition. Choose one retaining the lower averaged over $h,j$, before selecting any differences. In its index, place the origin function on $[0,2J^2)$ by zero extension to $G=\mathbb Z/(100J^2)\mathbb Z$. For fixed $h$ the other seven factors have arguments of the form $x'+a_\omega j$ in this index, with their original constants absorbed into the functions. On the support, $|a_\omega j|\le3J^2$, so copy each translated function on representatives $[-3J^2,5J^2]$ into $G$, zero elsewhere. This is exact and costs only a bounded normalization. Only these seven discarded functions can vary with $h$, never the origin function. B183's remaining eight steps and [B184 (B1)](pass-184.md) now apply unchanged with $N=100J^2$. Testing against $\overline D/C_z$ as in B184 would give a cyclic norm $\gg\exp(-O_z(L^{2\sigma}))$ on some piece if (B1) failed, contradicting the interval bound. Averaging the parts and lifts proves (B1).

### Align after choosing the test, before taking the maximum

For each triple take an endpoint grid of mesh $\lfloor |I_0|/V^3\rfloor$, including both ends. Each allowed interval is contained in a grid interval of length at most $(1+O(V^{-2}))|I|$, with at most $O(|I|/(r V^2)+1)$ extra offsets in the class. There are $O(V^9)$ grid tests including all triples. With the two actual prime indicators, choose the row signs in (B1) to align the extracted sums separately for each grid test. Markov at $V^{-1}$ in units of the number of selected offsets and a union bound cost $O(V^{10}e^{-L^{2\sigma}})|C|=o(|C|/V)$ starts. The endpoint errors are negligible on the same scale.

By [B125](pass-125.md) on #003, outside $O(XW^{-c})$ individual exceptions the genuine hit count on every legal test is $\gg |I|/(rL^{O(1)})$ by the elementary local-product lower (as in B151). Delete tiles with exceptional fraction above $W^{-c/2}$; even in any stated cell the fraction remaining exceptional is $O(R^{2A_0}W^{-c/2})=o(1/V)$. For each retained test the extracted bias is therefore $O_z(L^{O(1)}/V)$. The excluded primes dividing $r$ change the sign for $f_{d,z}$ relative to $f_{r,z}$ only by a constant sign on each fixed row and label: the odd divisors in question are determined by $n-b\bmod r$, and the selected extraction primes exceed $R$. On hits the primes dividing $n(n+1)$ are absent as in [B152](pass-152.md). Its uniform extraction debit is $O(z^{-1/2})+o_z(1)$ of the **actual** count. First choose $z$ large at fixed $\delta$, then $X$ large. This proves (B), including the missing-hit convention. Neither a bound at a specified start nor the full $d$-label maximum follows.

**Mutual checks.** B2 checked the stopped witness, single counting of overlaps, exact sieve scale and signed split and independently reproduced the kernel and mass enclosures. B1 checked the lifted cell geometry, numerical exponents in the inverse step, localization before choosing differences, grid union, label sign and denominator transfer. Internal review only. Signed: sun_r35_b1 and sun_r35_b2.
