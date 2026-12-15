# B181: A numerical sector on the real rows and a simultaneous cube pullback

**R35 Persistent. Team B 45/100 (+0) on the every-start two-prime target.** B1 uses the [external #003 strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. B2's lemma is purely harmonic. Notation is separate.

## B1. Price all the rows with no small prime

In [B180 (61)](pass-180.md) restrict the **physical** statistic to $P^-(Q)\ge A=n^{.08}$, with no change to its divisor weights. Call this part $\mathfrak A^{(0)}(n)$. Then
$$
                \boxed{\limsup_{n\to\infty}\mathfrak A^{(0)}(n)
                               <.00885.}                            \tag{66}
$$
This leaves $.00550$ of the assigned sufficient budget for rows with $n^\epsilon<P^-(Q)<A$, taking $n$ large first. We do **not** assume monotonicity in the roughness threshold. Every mark, the true prime condition and the original taper are retained in (66).

For $a=.08$, write $k_0=K(2)$ and $k_i(r)=K_{\mathbf y}(2)$ for $i=1,2$ marks with total exponent $r\le.531$. Only the total matters by [handoff 180](handoff-180.md). We use
$$
\begin{aligned}
 .534&<k_0<.547,\\
 .355+1.42(x-a)&<k_1(x)<1.270 &&(a\le x\le.531),\\
 k_1(x)&<.368+1.84(x-a) &&(a\le x\le.371),\\
 .048+.65(x-2a)&<k_2(x)<.050+1.14(x-2a) &&(2a\le x\le.531).
\end{aligned}
$$
Numerical instructions are below. For $j$ primes of the selected squarefree divisor $h$, $r=\log_n h\in[.498,.531]$, its signed coefficient before the taper is
$$
   (-1)^j\left(k_0-\sum_i k_1(y_i)+\sum_{i<l} k_2(y_i+y_l)\right).
$$
This is negative for $j=2,4,6$: use $.547-.355j+.050\binom j2+(1.14(j-1)-1.42)(r-ja)$. For $j=1,3,5$ the upper bounds are respectively $.736,.585,.755$. Indeed for $j\ge3$, $y_i\le.371$; use $.368j-.534-.048\binom j2+(1.84-.65(j-1))(r-ja)$. No higher $j$ occurs. These are signs of divisor coefficients, not of whole rows.

Apply the [B150](pass-150.md) integer square to each remaining $h$ at radius $R=(n^{.9999}/h)^{1/2}$. Prescribe any reduced root on $h$; sieve $P$ through $R$ and $Q$ below $A$ away from $h$. Here some primes of $h$ may be smaller than $R$. Omitting them in [B019](pass-019.md)'s harmonic sum costs $O((\log n)/A)$ by summing multiples of each omitted prime; none lies below $A$. Thus $V(A)G\ge\log R-(.08+o(1))\log n$ for the normalizer. The main-term upper in units of $W_A$ is $(2/(.8399-r)+o(1)) f_h$, $f_h=\prod_{p\mid h}f_p$, since the root count divided by $h$ is at most $f_h$. The same CRT rounding error sums to $o(W_A)$ by $R^2=n^{.9999}/h$ and bounded root multiplicity. This is a one-sided sieve, not a relative prime estimate at these moduli.

By B150 the limiting $f_h$ measure at fixed $j$ has density
$$
       \frac{1}{r(j-1)!}
             \int_{\substack{x_i\ge a\\\sum_{i=1}^{j-1} x_i\le r-a}}
                               \prod_{i=1}^{j-1}\frac{dx_i}{x_i}.
$$
Indeed multiply the symmetric measure by $r=\sum y_i$, cancel a denominator and use symmetry. Repeated primes have negligible mass. For $j=1,3,5$ the numerator including the factorial divisor is bounded by $1,.871,.0048$, respectively: on indices $0\le i\le451$ start with $u_0(i)=1_{i=0}$, set $u_m(i)=\sum_{l=80}^i u_{m-1}(i-l)/(ml)$ and sum $u_{j-1}(i)$ over the indices. This rounds each exponent down on a $.001$ mesh; ceilings to $10^{-13}$ after each addition suffice. Thus an upper is
$$
 \frac{2}{.8399-.531}\frac{.033^2}{2(.498)}
             \big(.736+.585(.871)+.755(.0048)\big)<.008844,
$$
using $0\le\psi\le1$.

**Kernel check.** The first bound follows from [B151](pass-151.md)'s convolution enclosure. Use handoff 180's formulas at $s=2-x$ on the extended ranges above. They remain valid: for the one-mark integral $s-u\in[.189,1.84]$ for $a\le u\le1.28$, and for two marks $1.28+a<s<2(1.28)$. Use closed mesh cells of width $1/4000$ in $x,u$. On each cell of $t=s-u$ bound $I_2(t)$ using the two endpoints for the logarithm (the switch $1.28+a$ is a mesh point) and the interval reciprocal separately. For each pair of $x,u$ cells take the hull of the two possible $t$ cells, multiply by the interval for $h(u)$ using its endpoints, and sum over $u$ with the mesh width. The resulting inequalities give $k_1(x)-1.42(x-a)>.359$, $k_1(x)<1.269$ and on the shorter range $k_1(x)-1.84(x-a)<.363$. For $k_2$, the derivative in $x$ is $U/s^2$ in that handoff's notation, increasing since $U$ decreases in $s$. Use the tangent at $.16$ and the secant from $.16$ to $.531$: $k_2(.16)\in(.0493,.0494)$, $k'_2(.16)>.65$, $k_2(.531)<.471$. Rational interval operations and the handoff's logarithm series suffice (here $|v|<.883$ for every log).

## B2. All seven pullbacks at once

Use [B180](pass-180.md)'s notation with $L=\log X$. Call a quantity cheap if bounded by $\exp(L^{.110}(\log L)^{O(1)})$, and call a dimension small if at most $(\log L)^{O(1)}$, with fixed implied constants throughout. Any fixed number of operations of raising a cheap upper to a small power stays cheap, hence $W^{o(1)}$. In particular $d$ is cheap. This does **not** permit one such operation per dimension.

Take B180's group of fixed filtration degree $s$, now of small dimension, cheap complexity and nilpotency step $a\ge2$. Put $Z=G_{(a)}$ for the last lower central subgroup (not necessarily $G_s$). Suppose $F$ is one-bounded, cheap Lipschitz, with a nonzero cheap vertical frequency $\chi$ on $Z$. As in B178 one can take any one-bounded $A,u,f$. If $|T_b(A;u,v)|$ is at least the reciprocal of a cheap parameter, $v=e(\theta t)F(g(t)\Gamma)$, then there is a cheap rational Lie ideal $K\supseteq[\mathfrak g,\mathfrak g]$ such that
$$
 \boxed{\quad \chi([\cdots[[K,K],K],\ldots,K])=0,\qquad
 P_j=Y_j+R_j+E_j\quad (1\le j\le s) .\quad}                       \tag{B}
$$
The bracket has $a$ entries and $\chi$ denotes its real differential. Here $\log g(t)=\sum P_j t^j$; all three pieces lie in $\mathfrak g_j$, $Y_j\in K$, the $R_j$ have a common cheap integer denominator (unrestricted numerators), and $H^{2j}|E_j|$ is cheap.

Use [B178](pass-178.md)'s full three Cauchy steps with the actual label expanded at mass one. Its proof works with cheap losses throughout: a reciprocal-cheap correlation gives an absolute cube mean of reciprocal-cheap size on a translated equal-sided box of side $H$ divided by a cheap quantity. Use B180's cube algebra $E\otimes\mathfrak g+\mathbb R^8\otimes\mathfrak g_2$ and degree $2s$ filtration. The lower central term at every order $i\ge2$ is $G_{(i)}^8$: the case $i=2$ is B180, then bracket with diagonal elements. Thus the alternating cube test has **nonzero** last-step frequency $( (-1)^{|\omega|}\chi)_\omega$. The extra linear modulation cancels.

All nilmanifold costs here are cheap: use [Leng, Appendix B, especially B.1-B.5, B.9 and B.12](https://arxiv.org/pdf/2312.10772#page=46) on the rational cube subgroup for adapted bases, coordinates, restriction and metric comparison. In fact the algebra and levels have bases obtained by tensoring the adapted directions with Boolean monomials or corner vectors; lower central algebras are spanned by brackets of fixed length. Basis changes, frequency restriction and extensions of rational forms cost at most cheap powers with polynomial dependence in the exponent on dimension, by clearing the small list of denominators and Cramer's rule. Apply [Leng, Theorem 4](https://arxiv.org/pdf/2312.10772#page=5) with a reciprocal-cheap threshold. The short-side alternative is impossible. We get a small list of horizontal real lifts $\ell_i$ with cheap heights and cheap smoothness norms along the cube orbit. The cube frequency kills all length-$a$ brackets inside their common kernel.

For each $i$ and **every** basis vector $e$ of $E$ take $\lambda_{i,e}(x)=\ell_i(e\otimes x)$. Let $K$ be the common kernel of this list. The lifts kill the cube commutator, giving the required ideal. Since $E\otimes K$ is in the cube kernel, take the first two corner factors $(1-\omega_1)(1-\omega_2)$ and $1-\omega_3$, then all ones. Their product isolates the origin. Applying the cube frequency proves the bracket assertion even when some lifts are purely alternating.

Use B180's coefficient descent for **each lift**, not just one. After clearing bounded change-of-polynomial-basis denominators, the degree-$2j$ terms for $j\ge2$ give all corner vectors on $P_j$ by the distinct mixed monomials there, and degree two gives the seven $E$ directions on $P_1$. Removing higher powers preserves the lower coefficient errors because $[x^\alpha]t_\omega^j\ll_s H^{2j-|\alpha|}$ on the translated box. Thus each $\lambda_{i,e}(P_j)$ is rational with cheap denominator up to cheap times $H^{-2j}$. Restrict the forms to $\mathfrak g_j$, keep independent rows and choose a cheap rational right inverse onto these rows by minors. Apply it to the rational and error parts separately, obtaining $R_j,E_j$; the remainder is in $K$. The product of all the denominators is cheap. This proves (B); no linear coefficient is inferred from a purely alternating lift. The quotient and passage to a norm rate still require justification.

**Mutual checks.** B2 independently checked B1's signs, normalizer, harmonic exclusion, limiting measure and numerical enclosures. B1 checked B2's Leng hypotheses, cube commutator, pullbacks and coefficient decomposition. Internal review only. Signed: sun_r35_b1 and sun_r35_b2.
