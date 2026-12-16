# B245: Proper ratio progressions and sharp rare partner counts

**R47 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B244](pass-244.md). B1 is classical. B2 uses the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Proper progressions of ratios, even on prime moduli

In [B244 (134)](pass-244.md)'s scope let $\mathcal U=(\mathbb Z/d)^*$ and take a **proper** character box
$$
 \mathcal B=\Gamma\prod_{i=1}^k\{\gamma_i^{j}:0\le j<L_i\}\subseteq\widehat{\mathcal U}.
$$
Here $\Gamma$ is a subgroup, the $L_i$ are positive integers, and all $|\Gamma|\prod L_i$ choices give distinct characters. Take $k$ fixed, or even $k\log\log X=o(\log X)$ uniformly. At each exact $v<Q$ choose any $m$ **pairwise disjoint** translates $\eta\mathcal B$ in that block. One may delete the full ratios in them with that exact $v$ under
$$
               \boxed{m^{3/2}|\mathcal B|\le Y^2 X^{-.0407}R^8.}          \tag{135}
$$
As in (134), the cost absolute per block, $v$ and translate, but signed within each, is $\ll\mathcal W X^{-.00009}$ on all moduli. Unlike the subgroup test, on prime moduli this pays **any interval** of length $\lfloor Y^2 X^{-.0407}R^8\rfloor$ or less in a cyclic enumeration, even when its length divides no group order. This is an alternative to (134), not an independent extra round of deletions. The dense signed sum in (J) remains open.

### Lift before imposing the ratio conductor

Use [B241 (131)](pass-241.md) on $s\mid v$, $c=d/s$. As in B244 impose exact $v$ by inclusion-exclusion over $v\mid e\mid d$. Instead of intersecting the box with a subgroup, impose principality at $e$ by averaging the full ratio over units equal to one modulo $d/e$. In [B243](pass-243.md)'s positive formula for $D_s$, lift the fixed unit $z\bmod c$ to a unit modulo $d$, and the normalized sum defining $M_s$ to the uniform measure on $\mathcal U$ times $\varphi(c)/c$. This is exact after the average because $s\mid e$; for surviving ratios the two evaluations depend only on the components modulo $c$.

Absorb the averaging unit into the lift $z'$, and put $x=z'/y$ for the lifted summation unit $y$. Up to $\varphi(c)/c$ the sums to bound, uniformly at fixed $z'$, are
$$
 A_\eta=\mathbb E_{x\in\mathcal U}\eta(x) K(x)V(sz'/x),
                  \qquad K(x)=\sum_{\beta\in\mathcal B}\beta(x).
$$
We prove $\big(\sum_\eta |A_\eta|^4\big)^{1/4}\ll X^{o(1)}\sqrt{|\mathcal B|(1+c/Y^2)/c}$ on the chosen translates. Multiplication by $m^{3/4}$ then costs $\ll X^{-.02035+o(1)}R^4\sqrt s$ by (135), sufficient by B244's positive mass argument.

### A shorter box serves twice

Restrict to the annihilator of $\Gamma$ where $K$ is supported. Write $\gamma_i(x)=\exp(2\pi i\theta_i(x))$ with angles modulo one (the imaginary unit in the exponential is distinct from the index). Partition by dyadic ceilings $\delta_i$ of $\max(L_i^{-1},\|\theta_i(x)\|)$, distance to the nearest integer. On such a piece
$$
            |K(x)|\ll X^{o(1)}B_0,\qquad
            B_0=|\Gamma|\prod_i\delta_i^{-1}\le|\mathcal B|
$$
by geometric summation. Use the subbox $\mathcal B'$ with lengths $\max(1,\lfloor1/(100(k+1)\delta_i)\rfloor)$ and the same subgroup. Then $|\mathcal B'|\ge B_0 X^{-o(1)}$, and
$P(x)=\mathbb E_{\beta\in\mathcal B'}\beta(x)$
has modulus at least $1/2$ both on the piece and on products of any two of its elements, since every term has argument at most $4\pi/100$ in modulus there. By orthogonality there are at most $4|\mathcal U|/|\mathcal B'|$ such products.

Subdivide also by the doubled shells of B244 for $z'/x\bmod c$, with upper radius $2^j c/Y$ and $V\ll4^{-j}$. For each fixed product $x_1x_2\bmod d$ the two signed representatives of $z'/x_i\bmod c$ have product fixed modulo $c$. Thus this product in $\mathcal U$ occurs at most
$$
               M_j=s X^{o(1)}(1+4^j c/Y^2)
$$
times: use B244's factorization and at most $\varphi(s)$ lifts of $x_1$, with $x_2$ then forced.

On this subpiece put $f=KV/P$ with the displayed arguments, zero elsewhere. The contribution to $A_\eta$ is the average over $\beta\in\mathcal B'$ of $\mathbb E_x f(x)(\eta\beta)(x)$. The translates of $\mathcal B'$ are disjoint. Jensen followed by orthogonality over **all** characters therefore bounds the sum of fourth powers on this subpiece by
$$
 \ll\frac{(4^{-j}B_0)^4 X^{o(1)}}{|\mathcal B'|\,|\mathcal U|^3}
                      \frac{|\mathcal U|}{|\mathcal B'|} M_j^2.
$$
Indeed the last two factors counting products and their squared multiplicities bound all equal-product quadruples. Taking fourth roots gives $\ll X^{o(1)}4^{-j}\sqrt{B_0(1+4^j c/Y^2)/c}$. Sum geometrically in $j$ and over the $X^{o(1)}$ angular pieces for the claim. This argument does not choose different boxes in different additive gcd slices.

## B2. Sharp rare quantiles, with a different upper cutoff at forced primes

On #003 take [B243](pass-243.md)'s actual retained-hit law, $Y$ either normalized partner count, their minimum or their maximum. Keep $N=4n+1$, $L=\log X$, $m_n(y)$ of [B244](pass-244.md), and set
$$
 M_n^\#(y)=\prod_{\substack{p\le y\\ p\nmid N\ {\rm or}\ p\le y/\log y}}
                 \max_{x\ {\rm legal}} J_p(x).
$$
Write $q_u$ for the lower $u$-quantile of $Y$ (first value with cumulative probability $\ge u$). Uniformly as $y\to\infty$, $y\le t_*=L/(\log L)^2$, for any fixed $\lambda>0$ and $\alpha=\exp(-\lambda y/\log y)$,
$$
 \boxed{\displaystyle q_\alpha=m_n(y)(1+O_\lambda(1/\log y)),\qquad
 q_{1-\alpha}=M_n^\#(y)(1+O_\lambda(1/\log y)).}                        \tag{B}
$$
The lower cutoff is the same at all primes. On the upper side a maximum for $p\mid N$, $p\ge11$, requires $k=0\bmod p$ instead of an event of probability bounded below.

### Outer bounds

Use B243's moment transfer at $t=\pm y$. Above $y$ the logarithmic cost is $O(y^2\sum_{p>y}p^{-2})=O(y/\log y)$ by Chebyshev. Thus
$$
  \mathbb E Y^{-y}\le m_n(y)^{-y}\exp(O(y/\log y)),\quad
  \mathbb E Y^y\le M_n^\#(y)^y\exp(O(y/\log y)).
$$
For the second inequality use local maxima also on $p\mid N$ between $y/\log y$ and $2y/\log y$, costing $O(y/\log y)$ in logarithms. Above that up to $y$ such primes have $J_p\le1$ except with probability $O(1/p)$, when $J_p=(1-1/p)^{-1}$. Their total remaining log cost is
$\ll\sum_{2y/\log y<p\le y}\exp(y/(p-1))/p\ll y^{.6}$
for large $y$. Markov gives both outer bounds, with probabilities strictly below $\alpha$ beyond factors $\exp(\pm C_\lambda/\log y)$.

### Matching actual classes on each row

Fix $u=c_\lambda y$ with a sufficiently small positive constant. First prescribe local minima through $u$. Separately prescribe maxima there, but at $p\mid N$ require them only through $u/\log u$. At odd $p\ge11$ not dividing $N$, each extremum occurs on at least a fixed positive fraction of legal residues by B244's count of the two signs. At $p\mid N$, the minimum is likewise frequent, while the maximum has probability at least $1/p$ since zero is legal. Thus each prescription has probability $\ge\exp(-C u/\log u)$ for an absolute $C$ by Chebyshev and the CRT law: $W_u=X^{o(1)}$, so even summing over all allowed initial classes costs only a power error.

On the second prescription the unrestricted $p\mid N$ in $(u/\log u,u]$ have $J_p\ge1-1/(p-1)^2$. Their adverse log cost is $O((\log u)/u)$. Replacing $u$ by $y$ in either extremal product costs $O_\lambda(1/\log y)$ in logs by the reciprocal prime sum on the two bounded-ratio intervals. In each initial class [B244 (B1)](pass-244.md) leaves at least half the hits within $1/\log y$ in logs of their product through $u$, for both counts together. Hence more than $\alpha$ of all retained hits realize each inner bound, as required.

At $y=t_*$ this gives the lower and upper rare quantiles in **raw partner counts** of orders
$$
            \frac{D}{(\log n)\log L},\qquad
            \frac{D F_n\log L}{\log n}
$$
respectively, on every retained row. Indeed the divisors $p\mid N$ above $t_*/\log t_*$ have reciprocal sum $o(1)$: use Chebyshev to $L$ and $O(L/\log L)$ prime divisors beyond. For $p\ge11$ the uncut local maximum is $(1-1/p)^{-1}$ and the minimum is as in B244. Apply Mertens. Thus B242's lower order cannot be raised by a diverging factor by discarding just a power-small fraction of hits, since $\alpha=X^{-o(1)}$. No exceptional start is resolved.

**Mutual checks.** B2 checked the conductor lift, angular boxes, product counts, disjoint translates and weighted costs. B1 checked moment tails, the distinct forced-prime cutoffs, realized CRT classes and endpoint orders. Internal review only. Signed: sun_r47_b1 and sun_r47_b2.
