# A152: All denominator types through the enlarged band and local pair counts above 17/27

## A1. Recover every prime-power pattern through the new ceiling

Keep the test, radius and $Z'_D=Y^{-.001}\min(S^2,\sqrt{ST})$ in [A151 (1)](pass-151.md). We obtain (1) there for **any subset of all denominators** $Z_D<q\le Z'_D$, without the primality restriction. The remaining gap to $Y^{.24}$ is largest on the shortest annuli.

### Preserve additive primitivity while cutting nonunits

For a frozen dyad $q\asymp Q$ use A151's $H_q$ with one change: restrict $b$ to units at every $p^2\mid q$, but not at $p\parallel q$. Equivalently insert this restriction in $g_q(P(z))$ at $z=ab$ since $a$ is a unit modulo $q$. Write $J_q(z)$ for that modified function. The additive Fourier support of $J_q$ still has first coordinate $k$ a unit modulo $q$: the inserted factors shift by multiples of $q/p$ with $p^2\mid q$. Each factor has Fourier $\ell^1$ norm $O(1)$ since the nonunits modulo $p$ are a point, a line or the union of two lines and every subspace indicator has Fourier $\ell^1$ norm one. Thus the proof of A151 (1b) works with $Q^{o(1)}$ loss: for each shift fix the new $k$, use the identical bound on the number of new $l$, then sum over $k$ by translation and apply the triangle inequality over shifts.

Also restrict to multiples of a fixed $t$. In A151's neighbor proof take $v=(q'h-qh')/t$, now in the lattice formed modulo $q/t$, of length $O(Q^2/(tT))$. It fixes $q'/t$ modulo $q/t$. The lattice determinant is $q/t$ and the coefficient bound for shortest length $\le R$ now uses $R^2/(Q/t)$: each permitted $l\bmod q/t$ has $t$ lifts. Consequently the squared normalized frozen operator price in place of A151 (1a), apart from $Y^{o(1)}$ and the squared input norm, is
$$
 B^2+\frac{Q^3}{tT^2}B^2+\frac{Q^{3/2}}{\sqrt t T}B ,                    \tag{1a}
$$
where $B$ bounds $\|H_q\|_2/\|g_q\|_2$ on the whole residue plane. This includes $q/t=1$.

### Improve the cubic-power local estimate

Let $t_i$ be the product of prime powers of exact exponent $i$ in $q$ for $i=4,5$, $t_6$ the product at exponents **at least** six. Use
$$
 t=t_4t_5t_6,\qquad E=t_4^{1/8}t_5^{1/5}t_6^{3/14}.
$$
On the complete $z$-plane with probability measure let $J_{q,\chi}$ be the orthogonal projection of $J_q$ to the character $\chi$ under multiplication by Gaussian units. Then
$$
 \|J_{q,\chi}\|_2\ll_\eta Q^{-1/2+\eta} E\|g_q\|_2 .                    \tag{1b}
$$
At $p\parallel q$ use [A143](pass-143.md) on units and contraction on the nonunit set with A151's quartic bound. At $p^j$, $j\ge2$, only units remain and every nonzero character component must have full rational conductor there. The bounds for $j=2,4,5$ in [A147](pass-147.md) are respectively $O(p^{-1}),O(p^{-3/2}),O(p^{-3/2})$; take $p^{-2j/7}$ up to divisor losses for $j\ge6$.

At $j=3$ use the following refinement for odd $p$ (absorb $2^3$ into the constant). On $1+p\mathcal O$ modulo $p^3$, $\mathcal O=\mathbb Z[i]$, a primitive character takes $1+pw$ to
$$
 e\big(\mathcal L(w-pw^2/2)/p^2\big),
 \qquad \mathcal L(x+iy)=Ax+By
$$
with one coefficient a unit modulo $p$. Indeed the argument before $\mathcal L$ is an additive-group isomorphism by direct multiplication and inversion. Set $z(r)=u-r^2+ir$; on each unit class $r\bmod p$ the ratio at $r+pv$ to that at $r$ is
$$
 e\big((vD(r)+pv^2D'(r)/2)/p^2\big),\qquad
 D(r)=\mathcal L(z'(r)/z(r)).
$$
The numerator of $D$ over $N(z)$ is A147's cubic. The sum over $v\bmod p^2$ vanishes unless $p\mid D(r)$, and then its **mean** is $O(p^{-1/2})$ at a simple root by the quadratic Gauss bound. At most three $u\bmod p$ can give repeated roots: for $A\ne0\bmod p$ the discriminant as a polynomial in $u$ has leading term $64 A^4u^3$, and otherwise use $B(r^2+u)$. Thus the fiber mean in A147 is $O(p^{-3/2})$ off these exceptional classes, $O(p^{-1})$ on them; its square mean is $O(p^{-3})$. Cauchy gives the claimed local price $O(p^{-3/2})$. Finally the maps from primitive input to projected plane tensor by CRT, so their operator norms multiply for arbitrary inputs. This proves (1b).

### Two different moments of the short vertex

Write $X_\chi=S^{-1}\sum_{a:\,(N(a),q)=1}x_a\chi(a)$, matching the character of the action $J_q(b)\mapsto J_q(ab)$. By orthogonality $\|H_q\|_2^2=\sum_\chi |X_\chi|^2\|J_{q,\chi}\|_2^2$. We have
$$
 \sum_\chi|X_\chi|^2\ll(1+Q/S)^2,\qquad
 \sum_\chi|X_\chi|^4\ll Y^{o(1)}(Y^{.0125}+Q/S^2)^2.
$$
For the fourth moment convolve the coefficients on the Gaussian integers. Nonzero products of two short-tile points lie in a square of side $O(S^2Y^{.0125})$ since each point has modulus $O(SY^{.0125})$. Each product has $Y^{o(1)}$ representations by the divisor bound. Cauchy gives convolved squared mass $\le Y^{o(1)}$ before dividing by $S^4$, and each residue contains $O((1+S^2Y^{.0125}/q)^2)$ products counted without multiplicity. Orthogonality gives the estimate. By (1b) and $\sum_\chi\|J_{q,\chi}\|_2^2\le\|g_q\|_2^2$ either price works up to $Y^{o(1)}$:
$$
 B_2=Q^{-1/2}E(1+Q/S),\qquad
 B_4=Q^{-1/4}E^{1/2}(Y^{.00625}+\sqrt Q/S).
$$

Group $t_i\asymp U_i$, $U=U_4U_5U_6\ll Q$. The number of choices of $t$ is
$$
 \ll M=U_4^{1/4}U_5^{1/5}U_6^{1/6}.
$$
Indeed every exponent at least six is a sum of integers from six through eleven; count the sixth-power variable last, as in [A150](pass-150.md). Sum (1a) with $B=\min(B_2,B_4)$ by Cauchy over $t$; this costs $M$ on the squared price as the input sets are disjoint. We have
$$
 \sqrt M E\ll Q^{.3},\quad \sqrt M E^{1/2}\ll Q^{.2},
 \quad ME/\sqrt U\ll1,\quad ME^2/U\ll1.
$$
For $Q\le Y^{.1336}$ the first term uses $\sqrt M B_2\ll Q^{-.2}+Q^{.8}/S\ll Y^{-.00062}$, since $Q\gg Y^{.12}$ and $S\gg Y^{.1075}$. Above that split use $\sqrt M B_4\ll Q^{-.05}Y^{.00625}\ll Y^{-.00043}$ by $Q\le Z'_D$. In both remaining terms take $B_2$ and use $Q/T+Q^2/(ST)\ll Y^{-.001}$ as before. The normalized frozen norm thus costs $Y^{-.00043+o(1)}$.

For the physical estimate expand the two unit restrictions by divisors $d\mid N(a),e\mid N(b)$ with $d\mid q,e^2\mid q$. On true vertices there are boundedly many such squarefree pairs per site. For the discrepancy exclude $(1,1)$; after Cauchy use $[d,e]\mid N(ab)$ in [A148 (1a)](pass-148.md) with the subset $d\mid q,e^2\mid q$. The same $Y^{-.0005+o(1)}$ squared cost follows since each $q$ has boundedly many such pairs with the actual floor and $[d,e]\ge Y^{.0005}$. There are at most $Y^{.48}$ negligible errors. A149's sharp boundary, tile minima and interpolation now give the claimed $Y^{-.0002}$ fourth-norm bound after dyad sums.

## A2. Actual same-offset counts on every start interval above exponent 17/27

**The A2 Council 150 test is met internally.** For fixed $0<\epsilon<.01$ take any interval $\mathcal N\subset(X,2X]$ of $N$ integers. Write $L=\log X$ and take
$$
 N\ge X^{17/27+\epsilon},\qquad X^{68/135}\le K,\qquad
                       K^{5/4}X^\epsilon\le N .                         \tag{2}
$$
Thus $K=X^{.504}$ works on every $N\ge X^{.630+\epsilon}$. The lower corner is $68/135=.503703\ldots$, $17/27=.629629\ldots$.

Use [A140](pass-140.md)'s $\pi_m(n),\mathfrak S(n)$ and [A149 (3)](pass-149.md)'s **complete** integral
$$
 M_{m,t}(n;I)=\pi_m(n)\mathfrak S(n)
       \int_I\frac{A_{m,t}(n,x)}{\log(n+x)\log(n+x^2)}\,dx .
$$
Here $A_{m,t}$ retains both possible real corrections averaged jointly on the same legal lifts; it is one if none is retained. For some $b=b(\epsilon)>0$, after one deletion of $O_\epsilon(N\exp(-L^{2b}))$ starts in $\mathcal N$, **simultaneously** for every $K$ in (2), interval $I\subset[K,2K]$ of length $H\ge K\exp(-L^b)$, modulus $m\le\exp(L^b)$ and class $t\bmod m$ with $(m,(n+t)(n+t^2))=1$,
$$
 \boxed{\begin{aligned}
 \#\{k\in I\cap\mathbb Z:\ k\equiv t\bmod m,\ n+k,n+k^2\ {\rm prime}\}
    &=\big(1+O_\epsilon(\exp(-L^{4b}))\big) M_{m,t}(n;I),\\
 M_{m,t}(n;I)&\ge H\exp(-3L^{3b}).
 \end{aligned}}                                                        \tag{3}
$$
All counted offsets satisfy $k<n$ for large $X$. As with A147-150 this is a deduction using quantitative preprints, not independent certification.

### Place both zero counts on the new interval

For [A148 (3)](pass-148.md)'s linear-prime estimate at $D=\exp(L^{.2})$ take
$$
 h\ge X^{68/135-\epsilon/8},\qquad
 T=X^\alpha,\ \alpha=67/135+\epsilon/4,\qquad
 U=X^\lambda,\ \lambda=10/27-\epsilon .
$$
As there $h\le X$ and the left shift is an integer in $[0,2X]$. The common-height explicit-formula cost divided by $h$ is $O(X^{-\epsilon/8}L^2)$. Also $X/N\le U$ and $\alpha>\lambda>2\alpha/3$. For a fixed bin $a\le1-\Re\rho\le a+\Delta\le .49$, $a\ge.00004$, apply [A151 (2)](pass-151.md) twice at $\sigma=1-a-\Delta$: first on two intervals of length $T$, then on each short ordinate window padded to $U$. The [A017 (4)](pass-017.md) localized square is at most
$$
 \ll_{\epsilon,\delta,\Delta}
 L X^{-2a+(30/13)(\alpha+\lambda)(a+\Delta)+2\delta}.
$$
Since
$$
 \alpha+\lambda=\frac{13}{15}-\frac34\epsilon,
$$
choose fixed $\delta,\Delta>0$ small enough after $\epsilon$ for a power saving, shortening the last bin as needed. For distances at least $.49$ the trivial exponent $\alpha+\lambda-.98$ is negative. For distances below $.00004$ use [A016 (A)](pass-016.md)'s separate pointwise estimate after Page removal, **not** an $X^\delta$ loss there. A148's proper-power spacing, reflected zero, unit cells and modulus sum are unchanged. This proves A148 (3) in the new range, including its $\exp(-c_\epsilon L^{1/4})$ saving. The cutoff $X^{.57}$ in A148 (4) is below $N$ by a power, so the same infinite-product deletion also holds.

### Quadratic transfer and simultaneous tests

Use the dyadic mesh of A149 starting at $X^{68/135}$ with whole-cell lengths $h_j=\lfloor K_j\exp(-L^{6b})\rfloor$. Write $Y_j=X+K_j^2\asymp K_j^2$. For each dyad needed,
$$
 h_j\min(h_j,N/K_j)
    \ge \min(K_j^2,N)\exp(-3L^{6b})
    \ge Y_j^{5/8+\epsilon/10}
$$
eventually: $N\ge 2^{-5/4}K_j^{5/4}X^\epsilon$ at each left edge since $K_j\le2K$ for some admissible $K$, and $K_j\le2X^{4/5}$. The cells also meet the new linear lower bound. Thus [A147 (3)](pass-147.md) based on [Teravainen v2, Theorem 1.1](https://arxiv.org/pdf/2610.03707v2#page=2) applies with $z=\exp(L^{.08})$. Choose $10b<\min(.04,c)$ using A147's stretched exponent at this margin.

These are the only scale changes in A149: first transfer the quadratic prime on the unsplit class, then use the linear progression estimate in the model. Its moduli $me'$ or $[m,q]e'$ for the Bonferroni divisor $e'$ stay below $D$. The possible linear integral is common on each legal lift and stays inside the main term until the wheel is resummed. Markov at $h_j\exp(-L^{8b})$ and the $O(L\exp(L^{6b}+2L^b))$ cell-class union still give A149's $O(H\exp(-L^{5b}))$ additive law after $O(N\exp(-L^{5b}))$ deletions. Apply [A150 (2)](pass-150.md)'s class-number floor or the single conductor-divisor deletion to obtain (3).

**With the additional external [OpenAI #003 Dirichlet input](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L24)**, the Page and model strips lie strictly inside $\Re s>7/8$ for large $X$, so the unsigned integral works at the same relative precision. We checked the theorem statement, not an independent Lean replay. In this case [C150 (163a)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/602786bcf7e50c6c30db98e6cfef439344182872/research/factor-geometry/pass-150.md) at zero twist also pays the product tail on every row. That does not remove the deletions in the actual-prime comparisons: the exceptional set can still contain every square. The short reflected sign of [B150 (B)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/f5e8a22700dc43838d8f630c8123d24dbe78c52d/research/pointwise-sieve/pass-150.md) is a different observable, not obtained by dividing two such counts.

**Mutual checks.** A2 checked shifted primitive support, the thinned lattice, the cubic discriminant and simple-root mean, the CRT projections, fourth moment, exponent split and joint nonunit cost. A1 checked the local fourth-moment range, both zero counts, strict exponent margins, enlarged dyad ends, transfer, simultaneous deletion and joint signs. Signed: sun_r29_a1 and sun_r29_a2.

**Milestone 50/100 (+0).** A1 now covers every denominator through the stated cutoff, not through $Y^{.24}$. A2 meets the Council 150 local-count goal internally, not a pointwise prime-pair result.
