# A044: Three balanced ideal factors in a narrow strip and an unconditional signed-tail bound

Use [A043](pass-043.md): fixed squarefree $m>0$, $X<mr^2\le2X$, $1\le k\le X^{.49}$, $P=mr^2+k$, $Q=mr^2+k^2$, $\alpha=k+r\sqrt{-m}$, $L=\log X$ and the same smooth windows and legal cell modulo squarefree $W\le L^{A_0}$. Brackets denote the weighted sum over that cell. The direct prime-pair normalization is $\mathcal N=F_m I_X/N_{PQ}(W)$; the signed two-factor test uses $U\sim\mathcal N/L$ instead.

## A1: A remaining three-free-slot correlation in the narrow strip

Define
\[
 E=-\sum_{\substack{e\mid P\\ X^{.3232}<e\le X^{.3265}}}\mu(e)\log e,
 \qquad s=.3366,\qquad \Delta=X^{-.01}.
\]
The portion $e\le X^{.3265}$ of [A042](pass-042.md)'s $\mathcal B_\eta$ equals $\langle E\Theta(Q)\rangle+o(\mathcal N)$. Indeed the wedge and large-gcd removals in [A040](pass-040.md) restrict to this interval by the same estimates. The mixed term $\langle E L_Q\rangle$ at the new $d$ cutoff $X^{.2319}$ is negligible by A040 (3), since $.3265/2+.2319-.49$ and $1.5(.3265)+.4638-.99$ are negative and its bivariate main terms cancel on the $e$ interval. Higher powers are negligible as in A040. A043 already removes $d\le X^{.65}$ in this strip.

For squarefree $q$ coprime to $2mW$ put
\[
 C_q(\alpha)=1_{(q,Q)=1}\prod_{p\mid q}(1_{p\mid P}-b(p)),\qquad
 Z(\alpha)=-1_{Q\ \mathrm{odd}}
  \sum_{\substack{e=qt,\ X^{.3232}<e\le X^{.3265}\\
       (e,2mW)=1,\ q>X^{.3233}}}\mu(e)\log e\,b(t) C_q(\alpha),
\]
where zero Möbius terms are omitted. In the maximal order of [A031](pass-031.md) use the ideal Möbius function $\mu_K$, ideal norm $N$ and ideal convolution. Define a signed weight on ordered ideal factorizations by
\[
 T_3(\alpha)=\frac{\log Q}{3}
  \sum_{\substack{\mathfrak a\mathfrak y_1\mathfrak y_2\mathfrak y_3=(\alpha)\\
           N(\mathfrak a\mathfrak y_i)<X^s\ \text{for each }i}}
             \mu_K^{*3}(\mathfrak a).
\]
We claim
\[
       \langle E\Theta(Q)\rangle=\langle Z T_3\rangle+o(\mathcal N). \tag{1}
\]
In particular $Z$ is **not** asserted to equal $E$ on composite norms. The other variable in (1) need not be prime either.

### Expose the nonprincipal support first

Expand $1_{e\mid P}$ on true prime norms as in [A041](pass-041.md). Here $Q$ is odd and coprime to $e$, and $e$ can be restricted to $(e,2mW)=1$. The expansion is the sum of $b(t) C_q(\alpha)$ over $qt=e$, with $q$ the support of the nonprincipal components. For $q\le L^D$ the signed $t$ interval cancels as in A041. For $L^D<q\le X^{.3233}$ apply A031's large-support argument at $\theta=.3233$, $\epsilon=.000001$, summing the remaining $b(t)$ with the divisor logs absolutely. In that proof the long and mixed margins remain strict: $.49-1/6-.3233>.000033$ and $.3233-1/3+.01<-.000033$. Take $D$ large for the constant term. This leaves $Z$ multiplying $\Theta(Q)$. Replace the latter by $\Lambda_K((\alpha))$; the higher rational powers cost at most $X^{1/2+.3265+o(1)}$ since $|C_q|\le1$, $|Z|\le X^{.3265+o(1)}$ and each of the $O(X^{1/2}\log X)$ possible norms has $X^{o(1)}$ representations.

Expand $\Lambda_K$ exactly on norms $\le3X$ by the ideal version of A042's convolution with $j=1,\ldots,4$, coefficients $(-1)^{j-1}\binom4j$ and $\mu_K$ truncated at $(4X)^{1/4}$. Thus each term has $j$ truncated slots and $j$ free slots, one carrying $\log N$. We treat two kinds of terms before identifying the remainder.

* **A long factor.** A factor with complementary product of norm $<X^s$ is unique and free. Its selection cuts only the complementary ideal; no sharp norm bound is imposed on the long sum beyond the original smooth weight. Use the additive Poisson estimate for the recombined $C_q$ from [A026](pass-026.md), with auxiliary restrictions modulo $2\operatorname{lcm}(2,W)$ costing only log powers. The long estimate there has normalized exponent $s-.98+1.5(.3265)<0$, up to arbitrarily small losses.
* **Two balanced groups.** If the factors split into two products of norms both at least $X^s$, use one such split in fixed priority order. All sharp tests on products of slots separate at a cost of log powers: use a smooth step in the log product with transition at the nearest separating half-integer in the underlying integer variable, so the values are exact there. A compact extension with support length $O(L)$ in log coordinates has transform bounded by $O(\min(L,1/|\tau|,X/|\tau|^2))$ by variation and a second integration by parts, hence integrable with log cost. Boolean combinations of the fixed number of subset tests and dyadic splits retain this property. Coefficients of the grouped polynomials are bounded by $X^{O(\epsilon)}$.

### Aggregating the angular packing instead of taking its maximum

For the second case let $U_1U_2\asymp X$ be the dyadic norm scales. Use A031's linked angular wedges and [A024](pass-024.md)'s ideal class lattices. Fix a side with norm scale $U\gg X^s$ (here $U$ denotes a local length only). Sum its character second moment over the wedges **before** applying a worst-case residue bound. Congruent lattice elements in a common wedge have $v'=v+qh$, with lattice vector $|h|\ll\sqrt U/q$. The diagonal costs $O(U)$ pairs. Otherwise $|\det(v,h)|\ll U\Delta/q$, a strip that can be majorized with width $\asymp U\Delta/(q|h|)\gg\sqrt U\Delta\gg1$. Lattice packing in this strip within the norm annulus costs $O(U^{3/2}\Delta/(q|h|))$ points. Summing with $\sum_{0<|h|\ll\sqrt U/q}1/|h|\ll\sqrt U/q$ yields $O(U^2\Delta/q^2)$ pairs. Each pair is counted only boundedly often. By character orthogonality the summed second moment is therefore
\[
        \ll X^{O(\epsilon)} U(q^2+U\Delta),
\]
including the fixed log powers of the auxiliary modulus. As in A031, local lattice generators give the congruence test even if the class representative meets the modulus.

Use Cauchy across linked wedges (bounded partner degree) and characters. With the $q^{-3/2+\epsilon}$ coefficient per character from A031 and $q\asymp J$, the normalized cost is at most
\[
 X^{O(\epsilon)} J^{-1/2}
   \prod_{i=1}^2(1+J/(U_i\Delta)^{1/2}).
\]
Here $X^{.3233}/2\le J\le X^{.3265}$. The nonconstant exponents are at most $.3265/2-s/2+.005=-.00005$ and $1.5(.3265)-.49=-.00025$. Take $\epsilon$ sufficiently small. Both treated cases therefore contribute $o(\mathcal N)$.

### What the unused terms sum to

Suppose neither case applies. Let $x<X^s$ be the largest norm of a slot subproduct below $X^s$. For every outside slot of norm $y$, $xy\ge X^s$ and its complement must have norm $<X^s$. Hence $xy>X^{1-s}$ and $y>X^{1-2s}$. There are at least two outside slots, else the long case applies, and at most two: three would imply total norm $>x(X^{1-s}/x)^3>X^{3-5s}>3X$. Call them $y,z'$. Both are below $X^s$ since neither has small complement. Adjoin the factors of $x$ one by one to $y$ until the product first reaches $X^s$; it does so since $z'<X^s$. The crossing product exceeds $X^{1-s}$ by absence of a balanced split. Thus a third individual slot exceeds $X^{1-2s}$.

All three are free since $1-2s>.25$. Write their ideals as $\mathfrak y_i$ and the leftover product as $\mathfrak a$. For each $i$, $N(\mathfrak a\mathfrak y_i)<X^s$, since the complementary two large norms have product $>X^{2-4s}>X^s$. Conversely these three inequalities forbid any long factor or balanced split: one side of each split contains at most one large slot, and complements of single factors contain at least two. Indeed the inequalities imply each large slot has norm $>X^{1-2s}$ by taking the complementary pair with the leftover product, and multiplying the three inequalities gives $N\mathfrak a<X^{(3s-1)/2}=X^{.0049}$. Hence the selection depends only on the three large ideals and the leftover product, and all truncations inside that product are inactive.

With $Y=\prod_i N\mathfrak y_i$, the $j=3$ term on ordered triples is $(4/3)\mu_K^{*3}(\mathfrak a)\log Y$ by symmetry. For $j=4$ with log on a large slot, the three choices of small free position give $-\mu_K^{*3}(\mathfrak a)\log Y$ using $\mu_K^{*4}*\mathbf1=\mu_K^{*3}$. With log on the small free slot the result is
\[
 -(\mu_K^{*4}*\log N)(\mathfrak a)
 =-(\mu_K^{*3}*\Lambda_K)(\mathfrak a)
 =(\log N\mathfrak a)\mu_K^{*3}(\mathfrak a)/3 ,
\]
by the convolution product rule for multiplication by $\log N$ and $\mu_K*\mathbf1=\mathbf e$. This gives exactly the stated $T_3$ and proves (1). It has identified a remaining signed correlation, not estimated it.

## A2: A one-sided estimate on the actual full tail

With the **unchanged** signed mask $H$ and $\mathcal R$ of A043 we obtain
\[
 \boxed{\displaystyle\liminf\frac{\mathcal R}{U}\ge-5.14.}
\]
This is an unconditional estimate within the preceding sieve deductions, **not** A043's sufficient $-.735$. It bounds the actual signed aggregate on all $d>X^{.2319}$ without charging its two individually large divisor signs separately. We give explicit numbers to show how far this particular estimate falls short.

Let $z=.0808$, $y=.210$ and $\theta=.3232$. Write $S_z=\langle\Theta(Q)1_{P^-(P)\ge X^z}\rangle$ and let $T_y$ denote $\Theta(Q)$ mass of those negative triples in $H$ whose least factor exceeds $X^y$. Each other negative triple has weight exactly $1/2$, and all semiprime and four-factor contributions to $H$ are nonnegative. Thus **on the original offsets**
\[
 K=\langle\Theta(Q)H(P)\rangle\ge-\tfrac12(S_z+T_y).
\]
For $S_z$ apply the genuine norm-prime distribution [A031 (1)](pass-031.md) and its upper linear sieve. With $s=\theta/z=4$, the upper function satisfies
\[
 \limsup\frac{S_z}{2U}\le
 \frac{F(4)}{2ze^\gamma}
 =\frac{1+\int_3^4\frac{\log(t-2)}{t-1}\,dt}{\theta}
 <\frac{1.1473}{.3232}.
\]
The equality follows by integrating the delay equation $(sF(s))'=f(s-1)$ starting at $s=3$, with $f(v)=2e^\gamma\log(v-1)/v$ there. The small wheel does not change the Mertens ratio, as in A031.

For $T_y$ write the ordered exponents as $a\le b\le c$, with $a+b+c=1$, $.21\le a\le.322$. The full volume is
\[
 V_{3,h}=\int_{.21}^{.322}\log((1-2a)/a)\frac{da}{a(1-a)}<.3387 .
\]
For $a\ge.25$ use $a$ as the smaller product group, otherwise use $b$ if $.25\le b\le.38$. This allows [A038](pass-038.md)'s $.2399$ as in A043. The two remaining regions can use [A042](pass-042.md)'s $.2319$; (1) there applies box by box to these positive shapes. For $b<.25$, $c\ge.5$; for $b>.38$, $a\le.24$ and $b\le(1-a)/2$. Bounding denominators on these two triangles gives exceptional volume at most
\[
 \frac{.04^2}{2\cdot.21^2\cdot.50}
 +\frac{.03^2}{4\cdot.21\cdot.38^2}<.04371.
\]
Consequently $\limsup T_y/(2U)\le .3387/.2399+.04371(1/.2319-1/.2399)$ by the positive Selberg prices of [A032](pass-032.md). All shape cuts here use the fixed-mesh approximation and limiting volumes, not counts of exponents on boundary planes.

Finally the signed volume $\mathcal V_H$ equals [A038](pass-038.md)'s semiprime-minus-triple integral plus the extra four-factor integral of A043. The first is at most $.16838$, the second at most $.002945$, so $\mathcal V_H<.17135$. For completeness this is an outward-rounded replay for the three integrals just used. In the rough integral use the right endpoint for the logarithm, left for its denominator. In the prime integrals the positive and subtracted densities decrease separately on each piece, so to bound their difference above take left and right endpoints respectively. The high-triple integral alone uses left endpoints. The odd series in $(x-y)/(x+y)$ has a geometric upper tail for $x\ge y>0$.

~~~python
N, S = 4096, 10**15
D = 10000*N
def up(a,b): return (a+b-1)//b
def lg(x,y,low=False):
    u,r = x-y,x+y
    q = (lambda a,b:a//b) if low else up
    h = sum(q(2*S*u**k,k*r**k) for k in range(1,40,2))
    return h if low else h+up(2*S*u**41,41*r**39*(r*r-u*u))
rough = diff = high = 0
for j in range(N):
    rough += up(lg(N+j+1,N),2*N+j)
    for a,b,e in [(808,2100,2),(2100,3220,1)]:
        x = a*N+(b-a)*j
        y = x+b-a
        t,v = max(2100*N,x), max(2100*N,y)
        diff += up((b-a)*D*S,e*x*(D-x))
        diff -= (b-a)*D*lg(D-y-v,v,True)//(e*y*(D-y))
        if e == 1:
            high += up((b-a)*D*lg(D-x-t,t),x*(D-x))
assert (rough,diff,high)==(147262709179611,168379409472134,338673490599543)
~~~

Using $K/U=\mathcal V_H+\mathcal R/U+o(1)$ yields
\[
 \liminf \mathcal R/U\ge
 -\left(\frac{1.1473}{.3232}+\frac{.3387}{.2399}
 +.04371\left(\frac1{.2319}-\frac1{.2399}\right)+.17135\right)>-5.14.
\]
This comparison deliberately sacrifices positive contributions and uses a rough upper sieve, not joint cancellation on the unknown population. It is not an estimate of the actual gap to a proof.

**Mutual checks.** A2 checked the prime-first projection, additive long estimate, summed wedge packing, three-slot characterization and convolution signs. A1 checked the rough upper function, positive triple prices, endpoint regions and numerical margins. Both sign these internal deductions.

**Milestone 50/100 (+0).** The direct simultaneous-prime test lacks its strict margin; the actual two-factor estimate remains well below the required threshold. No new row-coverage or prime-pair conclusion.
