# B247: A discriminant Gram bound and three-prime regions from .202

**R48 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B246](pass-246.md). B1 is classical. B2 uses the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. A square-root Gram gain for the centered product, on prime blocks

In [B246 (136)](pass-246.md) at prime $d=p$ we have $s=v=1$ if anything survives. For $E_0=\sum_z |H_z|^2>0$ put
$$
 A=E_0^{-1}\sum_{(z,w)\in\mathcal E}|H_z H_w|.
$$
One may **replace** the degree condition on those blocks by
$$
             \boxed{ A^2(1+A^2/\sqrt p)\le Y^2 X^{-.0814}R^{16}.}       \tag{137}
$$
This works with any bounded-by-one multipliers on the edges, before imposing the common ratio mask, but not varying with the ratio. For example $A\le\sqrt{k_1 k_2}$ by Cauchy, so arbitrary equal degrees up to $X^{.23188}R^{31/8}$ now fit in place of $X^{.19578}R^{16/3}$: use $p\gg X^{.680375}/R$ and $.16719+.680375/8-.02035=.231886875$. Zero blocks cost nothing. The dense part of (J) is not paid.

### A second orthogonality after opening the inverse inputs

Write $C_{zw}(\rho)=\mathbb E_y T_z(y)\overline{T_w(y)}\rho(-y)$ as in B246. Assume $Q>1$, so $\mathscr L$ just removes the principal character; $T_0=0$. For $z,w\ne0$ put $a=z/r$, $b=w/r$ in the field. In each column this projection subtracts $1/(\sqrt p(p-1))$ from $K(y,a)$ or $K(y,b)$: sum over the nonzero second argument in the Kloosterman sum first. Thus on nonprincipal $\rho$ we may compute $C_{zw}(\rho)$ to $O(p^{-3/2})$ by B246's unprojected formula.

For $\eta\ne0$, the number of $t\ne0$ with $(1-t)(a-b/t)=\eta$ equals $1+J_{ab}(\eta)$, where
$$
 J_{ab}(\eta)=\left(\frac{(\eta-a-b)^2-4ab}{p}\right)
$$
is a Legendre symbol. Indeed the quadratic has leading coefficient $a$ and constant $b$. Hence
$$
 C_{zw}(\rho)=\frac{\tau_p(\rho)^2}{p}\,
          \mathbb E_{\eta\ne0}J_{ab}(\eta)\bar\rho(\eta)+O(p^{-3/2}).
$$
The phase is independent of the edge. Summing $C_{zw}\overline{C_{z'w'}}$ over **all nonprincipal** characters gives
$$
 \mathbb E_{\eta\ne0}J_{ab}J_{a'b'}
       -(\mathbb E_{\eta\ne0}J_{ab})(\mathbb E_{\eta\ne0}J_{a'b'})
          +O(p^{-1})
$$
by orthogonality and B246's uniform $O(p^{-1/2})$ bound. Each quadratic has two distinct roots over the algebraic closure since $ab\ne0$. Their product is a square only for identical polynomials, forcing the unordered pairs $\{z,w\}=\{z',w'\}$ by sum and product. Thus this Gram entry is $O(p^{-1/2})$ off those matches and $O(1)$ on them, by the [multiplicative Weil bound, Theorem 3.7](https://people.cs.uchicago.edu/~laci/papers/span1.pdf#page=14) on the product and on each single polynomial, deleting zero.

For the second moment enlarge the surviving list to **all nonprincipal** characters before using the Gram estimate. The matching part costs $\ll\sum_{z,w}|H_zH_w|^2=E_0^2$ by Cauchy, including the reversed edges. Therefore
$$
 \|D^E\|_2^2\ll E_0^2(1+A^2/\sqrt p),\qquad
 \|D^E\|_\infty\ll E_0 A/\sqrt p.
$$
It follows that $p^{1/4}\|D^E\|_4/\sqrt Y\ll E_0 X^{-.02035}R^4$ under (137), as required by the proof of (136). This is not a pairwise Gram estimate on an arbitrary sublist: the enlargement follows the square.

## B2. The three-prime main term from $.202$ after averaging shifts, even in curved regions

Use #003 in [B246](pass-246.md), including its retained starts, hits, partners and power exceptions. Choose a sufficiently small fixed $\delta>0$ below $\min(\rho,\epsilon)/10$. For each retained $n,H$ allow **any** region
$$
    E\subseteq[H]\times\{0<|d|\le D\}
$$
of integer points with the following property on **both** axes: when either coordinate is fixed, the section in the other coordinate is a disjoint union of at most $X^\delta$ intervals intersected with single classes of moduli $\le X^\delta$. All data may vary between sections. At fixed $d$ denote the pieces by $(I,b,r)$ for $k\in I$, $k\equiv b\bmod r$. Then
$$
 \boxed{\displaystyle
 \#\{\text{retained links }(k,d)\in E\}
 =\frac1{(\log n)^3}
    \sum_{d}^{*}\ \sum_{(I,b,r)\ {\rm legal}}
       \frac{|I|}{r}S_d(n;r) + O(HD X^{-4\delta}).}                    \tag{B}
$$
The star is $(1-2d,4n+1)=1$. Use [B240](pass-240.md)'s actual three-slot product for $P=n+k,Q=n+k^2,U_d=n+(1-2d)k+d(1-d)$, legality testing all three at $b$. Thus even $0<d\le D(k/H)^2$ with $k+d\equiv a\bmod r$ fits. This is an absolute error for the **sum**, not control of individual shifts or arbitrary subfamilies. At a single $d$ the error can exceed the main term.

### Use different axes for the two substitutions

At fixed central hit first replace the prime detector on $U_d$ by the starred $C_Z(U_d)/\log n$ on each section. The first part of B246's proof has no minimum length and no class legality restriction for this replacement. The loss summed over sections and hits, including bad destinations, is $\ll HD X^{-3\rho+\delta+o(1)}$. Restore all omitted central hits in the model at cost $\ll HD X^{-\epsilon+o(1)}$, since $C_Z$ is subpower. Only now turn to the $k$ sections.

At fixed starred $d$ on a piece $(I,b,r)$ expand $C_Z$ in squarefree $q\le Z$. Each Ramanujan term has modulus at most one and period $q$; refine to at most $q$ classes modulo $[r,q]\le X^\xi$. [B218](pass-218.md) counts actual central hits in each with error $O(HX^{-3\xi})$, so the total error per piece is $\ll H Z^2 X^{-3\xi}$. For illegal central classes there are no hits. Otherwise the main term before dividing by $\log n$ is
$$
 \frac{|I|S_+(n;r)}{r(\log n)^2}
      \sum_{\substack{q\le Z\\q\ {\rm squarefree}}}\prod_{p\mid q}g_p.
$$
Indeed B218 gives uniform weights on legal refinements by its product formula. Here $g_p$ averages $(1-p1_{p\mid U_d})/(p-1)$ over $k\bmod p$ with $p\nmid PQ$, or just evaluates it at $b$ when $p\mid r$.

If $p\mid r$ divides $U_d(b)$ then $g_p=-1$, so one should **not** complete by an absolutely bounded packet at such primes without checking their scale. Keep even these pieces so as not to spoil the other sections. Over all squarefree $q$, the sum of $q^{1/2}\prod_{p\mid q}|g_p|$ is $\ll r^{1/2} X^{o(1)}$. Indeed at $p\mid r$ use $|g_p|\le1$. Else at most one root of $U_d$ occurs, by the star; this gives $O(1/p)$ at primes of the nonzero polynomial-size exceptional integer in B240's model proof. Elsewhere there is one root, disjoint from both central slots, giving $O(1/p^2)$. Thus completing the series costs $\ll (r/Z)^{1/2}X^{o(1)}$ uniformly. Multiplying the completed product by $S_+(n;r)$ gives zero for an illegal partner class and $S_d(n;r)$ otherwise: at $p\nmid r$ the new factor is the conditional unit probability divided by $1-1/p$, and at $p\mid r$ it is $p/(p-1)$ on units. Since $Z=D^{.9+o(1)}$, even summing the errors over $O(D X^\delta)$ pieces proves (B).

**Mutual checks.** B2 checked the principal correction, discriminant identity, unordered matches and graph exponents. B1 checked the two axes of replacement, B218 refinement costs, forced and illegal classes, completion and exponent margins. Internal review only. Signed: sun_r48_b1 and sun_r48_b2.
