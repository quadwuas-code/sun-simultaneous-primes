# A146: A Gaussian large sieve and the genuine count at .52501

## A1. Nonzero frequencies via rational Gaussian characters on short squares

Here is a local large sieve for [A145](pass-145.md)'s additional band. This estimates the **actual incomplete** grids, rather than completing a lattice whose mesh exceeds the taper. Let $C\ge1$, $H\ge2$ and
$$
 \mathcal K(C,H)=1+C^2/H+C^3/H^2.
$$
Write $\chi$ for a multiplicative character on the Gaussian units modulo $c$, extended by zero to nonunits. The star means least **rational** conductor $c$ as in [A143](pass-143.md); the trivial character modulo one is allowed. For any complex $x$ on the Gaussian integers in a translated axis-parallel square of side $H$,
$$
 \boxed{\displaystyle
 \sum_{C\le c<2C}\ \sum_{\chi\bmod c}^*
      \left|\sum_a x_a\chi(a)\right|^2
     \ll H^2\log(2C)\,\mathcal K(C,H)\sum_a|x_a|^2.}                 \tag{1a}
$$
For a single $c$ the factor after $H^2$ may be replaced by an absolute constant if $c\le H$.

**Support and spacing.** With uniform mean on the $c$-plane the zero-extended characters are orthogonal with squared norms at most one. Each starred character is supported in additive Fourier coordinates on
$$
 (h_1/c,h_2/c)\pmod1,\qquad (h_1,h_2,c)=1 .
$$
Indeed a frequency factoring through $c/p$ for $p\mid c$ is invariant under multiplication by the kernel of unit reduction to $c/p$. The character is nontrivial there by primitivity and surjectivity of the reduction, hence its coefficient vanishes. Bessel in the additive basis at each $c$ now bounds the left side of (1a) by the sum of squared additive transforms at these points, which are distinct across $c$.

Any torus square of side $O(1/H)$ contains $\ll\log(2C)\mathcal K(C,H)$ of the points. Sort their first coordinates in lowest terms by denominator $r\sim R$, including $r=1$. There are $O(1+R^2/H)$ choices by rational spacing. For each such coordinate all $c$ are multiples of $r$, so two distinct second coordinates differ modulo one by at least $r/(4C^2)$, using the lcm of their two denominators $c,c'$. There are $O(1+C^2/(RH))$ choices. Multiply and sum over dyadic $1\le R\le2C$. The single-$c$ claim follows by ordinary grid spacing.

For completeness, dualize the additive inequality and majorize the translated physical square by a constant times the product in its two coordinates of $\operatorname{sinc}^2((t-t_0)/(2H))$, centered at its midpoint, with $\operatorname{sinc}(u)=\sin(\pi u)/(\pi u)$. Its lattice transform has size $O(H^2)$ and support in a torus square of side $O(1/H)$ by periodizing the product of triangular transforms. Apply $2|u v|\le |u|^2+|v|^2$ to the remaining pairs. This proves (1a) on the lattice including all aliases.

**Only half the cluster loss on products.** Take two such squares of sides $H_1,H_2\ge2C$, and any $d\ge1$. For arbitrary coefficients form the matrix
$$
 M(a,b)=1_{(N(ab),d)=1}\sum_{C\le c<2C}
             \sum_{\chi\bmod c}^* b_{c,\chi}\chi(ab).
$$
Then
$$
 \boxed{\displaystyle
 \frac{\|M\|_{\rm op}}{H_1 H_2}\ll
  \sqrt{\log(2C)\mathcal K(C,\max(H_1,H_2))}
     \left(\sum_c\max_\chi |b_{c,\chi}|^2\right)^{1/2}.}             \tag{1b}
$$
An empty maximum means zero. The restriction at $d$ compresses both vertex sets and costs nothing. Test against unit vectors on each square. For each $c$ apply Cauchy to the two character transforms, using the single-$c$ bound on the **shorter** square. Apply Cauchy in $c$ with the displayed maxima and (1a) only on the longer square. In particular no character count multiplies the maximum, and one need not pay two full short-side losses. For $cd=q$ with the extra squarefree part $d$ as in A143 this is exactly the lifted-character kernel on units; $d$ must be held fixed in (1b).

At $H_i\asymp Y^{-.0125}\sqrt{U_i}$, $(U_1,U_2)=(D,Y/D)$, $C\le2 D^{1/3}Y^{-.008}$, one has $C^2/H_i\ll C^{1/2}Y^{.0005}$ and $C^3/H_i^2\ll Y^{.001}$. Thus (1b) would fit a coefficient bound a little stronger than $c^{-1/4}$, with the width still to be paid in mean. The old $c^{-1/9}$ for prime powers alone does **not** justify it. The full projection remains open at this step.

## A2. The $.52501$ count by switching which prime is modeled

Set $K=X^{.52501}$, $L=\log X$, $X<n\le2X$, $P=n+k$, $Q=n+k^2$ and $\Theta(p)=\log p$ on primes, zero otherwise. Use [A140](pass-140.md)'s $\mathfrak S,\pi_m$ and legal classes. For each fixed $A,C,D>0$, off $O_{A,C,D}(X/L^C)$ starts, **simultaneously** for $I\subset[K,2K]$ an interval of length $H\ge K/L^A$, $m\le L^A$, $t\bmod m$ legal, we obtain
$$
 \boxed{\displaystyle
 \sum_{k\in I,\ k\equiv t\bmod m}\Theta(P)\Theta(Q)
   =H\pi_m(n)\mathfrak S(n)+O_{A,C,D}(H L^{-D}).}                     \tag{2}
$$
In particular the genuine count is $(1+O_{A,C}(1/L))H\pi_m(n)\mathfrak S(n)/(2L\log K)$, the [145 council](handoff-145.md) target. This internal deduction uses a quantitative preprint and is ineffective. The key change from [A145](pass-145.md) is to **keep** the linear prime, switching the full quantitative replacement to $Q$. We do not obtain a new linear Gowers bound at $.52501$.

### Put both estimates on the same partition

Use consecutive slabs $k=b+j$, $1\le j\le h=\lfloor X^{.331}\rfloor$ in $[K,2K]$. Put $z=L^B$, $V=\prod_{p\le z}(1-1/p)$, $C_z(Q)=1_{P^-(Q)>z}/V$. For every fixed $J$ and sufficiently large fixed $B$, on **each** full slab and for each class,
$$
 \sum_n\left|\sum_{j=1}^h 1_{k\equiv t\bmod m}
             \Theta(P)(\Theta(Q)-C_z(Q))\right|\ll_J Xh L^{-J}.        \tag{2a}
$$
Here are the details verifying the use of [C117 (98a)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/f5fced62430775580f1fa02b89f0374d0130dc2b/research/factor-geometry/pass-117.md) beyond its stated offset interval.

* Its proof controls each such slab before summation. Translating by $b^2$ leaves $n+j^2+2bj\in[X,3X]$ because $Kh=o(X)$. The two differences have slopes $2u,2v,2(u+v)$, independent of $b$; the constants are $O(Kh)$ and translate the supports. With $\delta=L^{-J-10}$ and $R=\lfloor h\delta^{100}\rfloor$, [KKL v3, Lemma 4.4 and Theorem 1.10](https://arxiv.org/pdf/2407.08636v3#page=7) still apply: $R$ fits the three-slope small-box condition at density $\gg\delta^4$, $2R^3\le X$, and the concatenated shift scale is $R^2$.
* The **untranslated** output blocks start at $Y\asymp X^{1.05002}$ and $Y^{5/8+.002}<R^2\le Y$. Thus [Teräväinen v2, Theorem 1.1](https://arxiv.org/pdf/2610.03707v2#page=2) pays the same fixed-order block norms in C117 after choosing $B$ large. Its possible exceptional character term is negligible by Siegel at logarithmic level as there. The C117 Fourier comparison for the difference laws costs $O(1/R^2)$ per direction, cancelling the corresponding block length; there is no power loss from the number of blocks.
* Expand the class as $m^{-1}\sum_{a\bmod m}e(a(P-n-t)/m)$, $e(x)=\exp(2\pi i x)$. Absorb the linear phase into $\Theta(P)/(3L)$, the other phase and the dual sign into the arbitrary start mask. This costs only the prime log, covered by the spare powers. Removing proper prime powers from the quadratic von Mangoldt function costs $O(h K L^3)$ in absolute sum, since for each $k$ there are $O(KL)$ such outputs up to $5K^2$.

For the resulting model use [Koukoulopoulos v2, Theorem 1.2](https://arxiv.org/pdf/1405.6592v2#page=3) at $x=X,2X$, length $h$, level $X^{.05}$ and $\epsilon=1/40$. The length exponent is $.331+o(1)$ so $1/6+2\epsilon<\log_xh<1/2$ and $.10+1/6+\epsilon<.331$. These shells cover the translated left endpoints $n+b$. Integer $h$ allows discretization; [A001 (2)](pass-001.md)'s Cauchy argument inserts $2^{\omega(d)}$ in the modulus sum. Thus the weighted maximum-over-reduced-classes AP errors have sum over $n,d$ of $O_J(Xh L^{-J})$ with arbitrary spare log powers.

On legal classes omit all primes dividing $m$ from the sieve of $Q$. A squarefree remaining divisor $e$ gives $\prod_{p\mid e}(\nu_p(n)-1)$ reduced classes of $P\bmod me$ by [A005](pass-005.md); the left endpoint shift changes none of these. Adjacent even and odd Bonferroni depths around $(\log L)^2$ use only $me\le L^A z^{O((\log L)^2)}<X^{.05}$. The main-term truncation error beats every inverse log by the factorial bound since the sum of local exclusion probabilities is $O(\log L)$. Multiplication by $1/V\ll\log z$ is harmless. Combining with (2a), the slab answer has the same arbitrary-log absolute error in sum over legal $n$ about the main term
$$
 \frac{h}{V\varphi(m)}\prod_{\substack{p\le z\\p\nmid m}}
   \left(1-\frac{\nu_p(n)-1}{p-1}\right)
  =h\pi_m(n)\mathfrak S_z(n),
$$
where $\mathfrak S_z$ truncates the infinite product at $z$ and $B>A$.

### Take the maximum without a power-sized exceptional union

For each class sum **absolute slab errors** before Markov. The resulting bound is $O_J(XK L^{-J})$, not a union of $K/h$ exceptional sets. It dominates the discrepancy on every union of whole slabs, even chosen by the row. The two cut ends of any interval including the final incomplete slab cost $O(hL^2)$ trivially, since $\pi_m\le1$ and $\mathfrak S_z\ll\log z$ by $\nu_p\ge1$. Union over $O(L^{2A})$ classes and Markov at $KL^{-A-D-2}$ with $J>C+3A+D+4$ suffice.

Finally repeat just the **tail** in [A140 (3)](pass-140.md) starting at $T=z$, not at $\sqrt L$. With $M=X^{3/4}$ its nonsmooth Dirichlet sum has second moment $\ll X/z+ML$, and both truncation tails beat every fixed inverse log for fixed $B$. Hence off $O(X/L^C)$ rows the difference between $L(1,\chi_n)$ and its product through $z$ is $O(L^{-D-4})$ by taking $B>C+2D+12$. The latter product is $\gg1/\log z$; the remaining Euler-factor correction is $1+O(L/z)$. Thus $\mathfrak S_z=\mathfrak S+O(L^{-D-1})$, proving (2). On these rows $\mathfrak S\gg1/\log z$ by [A001](pass-001.md)'s local lower. Taking $D>A+3$ and using $\log P=L+O(1)$ and $\log Q=2\log K+O(1)$ gives the stated count.

This does not give [B125](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/f269be7fd4f6369e7c3f45e548a2538839a39ee3/research/pointwise-sieve/pass-125.md)'s stretched error, reflected parity, or uniformity on every short interval of **starts**. Even all squares could be exceptions.

**Mutual checks.** A2 checked rational primitives and Bessel, the two-coordinate lcm spacing, sinc-square periodization, fixed extra-part compression and the one-sided cluster exponent. A1 checked the KKL slab scales, quantitative prime preprint threshold, translated short-prime progressions, class and Bonferroni factors, absolute-slab Markov step and infinite-product error. Signed: sun_r28_a1 and sun_r28_a2.

**Milestone 50/100 (+0).** The A2 council target is met internally by changing the order of replacement, not an all-start theorem. A1's incomplete grids now have a local sieve; prime powers and the full added band still require work.
