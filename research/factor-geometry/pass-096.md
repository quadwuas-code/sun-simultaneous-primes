# C096: A rational-arc saving near squares and a singleton-safe fourth-moment reduction

**55/100 (+0).** In the square-neighborhood test the assigned Fourier error fits its target on an enlarged union of rational arcs. On the longer pointwise test we remove clustered offsets and small four-square relations from the signed fourth moment. Both complementary estimates are open.

## C1. Pay the entire signed omission on enlarged rational arcs through $X^{.317}$

Keep the exact notation and measurable assignment of [C095 (53a)–(53c)](pass-095.md) and its [handoff](handoff-095.md) with $W=\lfloor X^{.24}\rfloor$, $h=\lfloor W/4\rfloor$, $H=\lfloor\sqrt X\rfloor$, $L=\log X$, $R=L^{10J+100}$. Put
$$
 E_j(\xi)=K_j(\xi)-1_{\mathrm{centered},\,q<h/R}G(b,q)K_j(\beta),\qquad
 \mathfrak D=\bigcup_{q'\le X^{.317}}\bigcup_{b'\bmod q'}^*
 \{\xi:\|\xi-b'/q'\|\le 1/(Hq')\}.
$$
Here $q'$ is **not** the assigned denominator $q$. We obtain, for the actual log-prime output $B$ and all the signed tiled prime inputs $A_j$,
$$
 \int_{\mathfrak D}|B(\xi)|\,\left|\sum_j A_j(\xi)E_j(\xi)\right|\,d\xi
 \ll_J X^{1.238}.                                                        \tag{55}
$$
In particular the $X^{1.239}$ target on this region requires no cancellation between arcs. The remaining complement is **not** estimated at that strength. The proof pays for every term in the bracket together, not just the discarded centered main terms.

### Restrict the input using square spacing and curvature

For dyadic $1\le D\le X^{.317}$ and one block $j$, write $A_j(\xi)=\sum_p a_p e(p\xi)$, $|a_p|\le1$, with the actual support $p=s^2+u_j+v$, $h<v\le2h$. The following strengthens (53c) in the critical range:
$$
 \sum_{\alpha=b'/q'\ {\rm reduced},\,D\le q'<2D}
 \int_{|\gamma|\le 1/(HD)}|A_j(\alpha+\gamma)|^2\,d\gamma
 \ll L^3\,\frac{D^{3/2}+h\sqrt D}{H}\sum_p |a_p|^2.                      \tag{55a}
$$
Use (53c)'s moving-interval Plancherel step with length $U=HD/10$. Each such interval meets inputs with $s$ in an interval of $O(D)$ consecutive integers since the square spacing is $\gg H$. Complete to the rectangle of those roots and all $h<v\le2h$, filling missing coefficients by zero. The inputs are distinct. On the rectangle take the matrix with rows $e(\alpha p)$ over the indicated fractions. The Gram entry for a pair of rows has modulus
$$
 \le \min(h,1/\|\delta\|)\,|S(\delta)|,\qquad
 S(\delta)=\sum_{s\ {\rm in\ the\ root\ interval}} e(\delta s^2),\qquad
 \delta=\alpha-\alpha',
$$
with the first factor interpreted as $h$ at zero. We claim an absolute row bound $\ll L^3(D^{5/2}+hD^{3/2})$.

Indeed the differences in any one row are spaced by at least $1/(4D^2)$. For each $\delta$ choose $\delta=a/d+\eta$ modulo one with $(a,d)=1$, $d\le D$, $|\eta|\le 1/(dD)$, and put $V=d\max(1,D^2|\eta|)\le D$. Then
$$
 |S(\delta)|\ll L D/\sqrt V .
$$
For clarity, expand the rational quadratic in linear phases with coefficients $\le\sqrt{2/d}$ as in C095. After shifting the root interval to begin at zero, the remaining slope varies by $O(D|\eta|)=O(1/d)$. Thus only $O(1)$ of the phases of spacing $1/d$ come within $O(1/d)$ of resonance. Each costs $O(\min(D,|\eta|^{-1/2}))$ before its coefficient: split off differences within $\sqrt{|\eta|}$ of integers and telescope on the boundedly many monotone remaining pieces, using the trivial bound at $\eta=0$. The other phases cost $O(d\log(2d))$ in total before their coefficients, by the same first-difference bound. Since $d\le V\le D$ this gives the display.

For $0<t\le1$, $1\le Z\le D$, the number with $\|\delta\|\le t$, $V\le Z$ is
$$
 \ll \sum_{d\le Z}(dt+1)(1+Z/d)\ll Z^2t+Z\log(2Z).
$$
There are $O(dt+1)$ eligible numerators per denominator, and spacing allows $O(1+Z/d)$ differences within $Z/(dD^2)$ of each center. Dyadic summation over $V$ now bounds the sum of $|S|$ on $\|\delta\|\le t$ by $O(L^2(D^{5/2}t+D^{3/2}))$. Take $t=1/h$ and then dyadic shells to $1/2$, with the displayed minimum as multiplier. This proves the row bound, hence also the squared operator norm bound by Gram symmetry and Cauchy. Moving-interval Plancherel divides that bound by $U$: each squared coefficient is counted for length $U$ and the Fourier window has squared modulus $\gg U^2$ on $|\gamma|\le1/(HD)$. This proves (55a).

### All signs and all parts of the bracket

Uniformly, $\sum_j |E_j(\xi)|^2\ll HRL^2$. This is (53b) off center; on center the completion errors cost $O((H/h)q L^2)$ and any unsubtracted main terms cost $O((H/h)h^2/q)$ with $q\ge h/R$. Summing (55a) over $j$ and dyadic $D$, using $\sum_{j,p}|a_p|^2\ll X$, gives
$$
 \sum_j\int_{\mathfrak D}|A_j|^2\ll XL^4 X^{-.0245}
$$
since $1.5(.317)=.4755$ and $.24+.317/2<.4755$. Cauchy over the blocks and the circle and $\|B\|_2\ll HL$ give $X^{1.23775}L^{O_J(1)}$, proving (55). This eliminates in particular every centered assignment in the handoff. It does **not** prove the corresponding result on $\mathfrak D^c$, nor any new neighborhood or individual-square lower bound.

## C2. Remove diagonal clusters and all short four-square resonances at a singleton-safe price

Use [C095's exact longer test](handoff-095.md), $M=\lceil X^{.52501}\rceil$, $X<n\le2X$, $2M<k\le2.1M$, $P=n+k$, $Q=n+k^2$, $L=\log X$. On **every** start put
$$
 x_k=1_{k\in\mathcal C_z^*}\big((\Pi_D F)(Q)-.80(\Pi_D g)(Q)-F(Q)\big),\qquad
 S_n=\sum_k x_k=-T_n-.80 B_n,\qquad \mathcal H=\sum_n(S_n)_+^4.
$$
Here $P$ is genuinely prime on the support, $Q$ squarefree, $z$-rough and coprime to $n+1$; $z=X^{1/2200000}$ and $D=X^{10^{-15}}$. By [C093 (50)](pass-093.md) and its expansion $|x_k|\ll L$ including suppression. No change of phase, offset or filter is made.

Set $J=X^{.024}$ and $R=\lfloor X^{.0055}\rfloor$. In an **ordered** quadruple at this same $n$ require:

1. For every pair $i\ne j$, $|k_i-k_j|>J$, and no prime $p>X^{.502}$ divides both $P_iQ_i$ and $P_jQ_j$.
2. For every choice of integers $1\le |a_i|\le R$, $|b_i|\le R$,
$$
 \left|\sum_{i=1}^4 (a_i Q_i+b_i P_i)\right|>R.
$$
Thus each of the four quadratic coefficients must be nonzero in the forbidden relations. Let $\mathcal G_n$ denote the surviving tuples. We obtain the **unconditional comparison**
$$
 \mathcal A=\sum_n 1_{S_n>0}\sum_{\mathcal G_n} x_{k_1} x_{k_2} x_{k_3} x_{k_4},
 \qquad
 \boxed{|\mathcal H-\mathcal A|\le\tfrac12\mathcal H+
                   O(X^{1.0495+o(1)}M^2).}                                   \tag{56}
$$
In particular the **open one-sided bound** $\mathcal A\ll X^{1.0498}M^2$ would exclude even a single failure. Indeed on a failure $S_n>.0835 B_n\gg M\log L/L^3$ by C093 and C085, and $M^2/X\ge X^{.05002}$. The price in (56) is deliberately looser than the original fourth-moment budget. The sign selector is essential; large *favorable* rows must not be charged their fourth powers.

### Six pair constraints, retaining the signs on isolated vertices

At fixed $n$ join incompatible offsets from rule 1, including each offset itself. The maximum number of neighbors is $O(J)$: $P_iQ_i$ has boundedly many prime divisors above $X^{.502}$, each prescribing at most three classes of $k_j$, each with $O(1+M X^{-.502})$ entries. Inclusion-exclusion over the six pair constraints indexes graphs on the four labeled positions. For a graph with $r$ nonisolated vertices in $c$ nontrivial connected components, the isolated sums give exactly $S_n^{4-r}$ before absolute values. Choosing a root in each component and following spanning trees bounds the remaining product sum by
$$
 O(L^r M^c J^{r-c})\ll (L\sqrt{MJ})^r
$$
since $c\le r/2$, $J\le M$. For $r=2,3,4$, Young's inequality with small fixed constants now pays the sum over all nonempty graphs by $\frac12 S_n^4+O(L^4 M^2 J^2)$. Bounding the free vertices absolutely instead would cost too much.

### Four-square count uniform in small linear twists and in the start

For $A(k)=ak^2+bk$, $1\le|a|\le R$, $|b|\le R$, put $r(t)=\#\{u,v:A(u)-A(v)=t\}$ on the offset interval. Then $r(0)\le 2M$ and $r(t)\le2\tau(|t|)$ for $t\ne0$ by
$$
 t=(u-v)(a(u+v)+b).
$$
Consequently $\sum_t r(t)^2\ll M^{2+o(1)}$ uniformly. In detail, for $t\ne0$ sum the divisor bound once over $u,v$, bounding $\tau(|t|)$ by $\tau(|u-v|)\tau(|a(u+v)+b|)$. Drop the parity and interval coupling of the difference and sum variables. The first divisor sum is $O(M\log M)$; the second is
$$
 \ll\sum_{d\le C\sqrt{|a|M}}\left(M\frac{(a,d)}d+1\right)
 \ll M\tau(|a|)\log M+\sqrt{|a|M},
$$
by pairing divisors and solving a linear congruence; the second factor is never zero here for large $X$. This proves the stated estimate.

This energy is the fourth power of the circle $L^4$ norm of $\sum_k e(\xi A(k))$. Thus by orthogonality and Holder each equation with four such polynomials and **any** fixed right side, including a translate depending on $n$, has $\ll M^{2+o(1)}$ solutions. There are $O(R^9)$ coefficient and right-side choices in rule 2. Discard these tuples *after* enforcing rule 1 at absolute cost $\ll L^4 R^9 M^{2+o(1)}$ per start. Since $J^2=X^{.048}$ and $R^9\le X^{.0495}$, summation over $S_n>0$ proves (56).

For a natural-budget variant take $J,R$ fixed powers of $L$, and replace the common-prime threshold by $M/J$. The same proof with $\tau(|a|)\le R$ gives error $O(XM^2L^{O(1)})$ in place of the power error. Neither version estimates the remaining signed sum on the genuine positive-loss rows.

**Mutual checks.** C2 checked the moving-interval rectangle, rational counts, shifted slope, Gram row and bracket exponents. C1 checked the uniform log bound, graph degrees and signs, Holder energy count and strict singleton margin. Both distinguish these savings from proof of a prime pair on a missing row.
