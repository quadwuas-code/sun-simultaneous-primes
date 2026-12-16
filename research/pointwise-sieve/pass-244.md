# B244: Arbitrary ratio cosets and the exact two-sided threshold

**R47 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B243](pass-243.md). B1 is classical. B2 uses the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Cosets anywhere in the full ratio group

After [B240](pass-240.md)'s large missing conductors, at each $v<Q$ in each block let $\Gamma$ be **any subgroup** of the characters modulo $d$, and choose any $m$ cosets. One may delete all ratios in those cosets with exact missing conductor $v$ if
$$
             \boxed{ m^{3/2}|\Gamma|\le Y^2 X^{-.0407}R^8 .}             \tag{134}
$$
The total cost, absolute per block, $v$ and coset after summing its terms, is $\ll\mathcal W X^{-.00009}$. In particular even on prime moduli this pays any single coset of size up to $Y^2 X^{-.0407}R^8\asymp X^{.62806}R^8$ when such a subgroup exists. No CRT factorization of $\Gamma$ is required. This may **replace** the local cylinder deletion in [B243](pass-243.md); one may then apply [B242 (132)](pass-242.md) on surviving whole ratios. The complement is not bounded.

### A fourth moment over cosets

In [B241 (131)](pass-241.md) use only $s\mid v$. Impose exact $v$ by inclusion-exclusion over $v\mid e\mid d$ requiring the component modulo $e$ principal. Each coset intersects this condition in either nothing or one coset of the common intersection subgroup. The latter embeds into the characters modulo $c=d/s$, since its $s$ component is principal. Call its image $G$, let $H$ be the annihilator of $G$ among units modulo $c$, and put $N=|H|=\varphi(c)/|G|$ by orthogonality.

Use B243's positive representation of $D_s$. For fixed unit $z\bmod c$, summing $\rho(-z) M_s(\rho)$ on one coset $\rho_0 G$ gives
$$
         \frac{|G|}c\sum_{h\in H} V(szh)\bar\rho_0(h).
$$
As $\rho_0$ runs over coset representatives, these restrictions run exactly over the characters of $H$. We claim that the fourth norm of these sums is $\ll X^{o(1)}((1+c/Y^2)/N)^{1/2}$ uniformly at each fixed $z$.

By the geometric sum split $H$ by least absolute representatives of $zh$ into the inner interval $|zh|_c\le c/Y$ and successive doubled shells with upper bounds $2^i c/Y$ for $1\le i\le\lceil\log_2 Y\rceil$. The weights on each piece are $O(4^{-i})$, including $i=0$. In that piece each product $h_1 h_2\in H$ has at most
$$
                    X^{o(1)}(1+4^i c/Y^2)
$$
representations. Indeed the product of the two nonzero signed representatives is fixed modulo $c$ and bounded by $4^i c^2/Y^2$ in modulus, and each integer has subpower multiplicity by factoring. Thus the number of quadruples with equal products is at most $N X^{o(1)}(1+4^i c/Y^2)^2$. By character orthogonality, using $|G|/c\le1/N$, this piece has fourth norm
$$
             \ll 4^{-i} X^{o(1)} ((1+4^i c/Y^2)/N)^{1/2}.
$$
Sum geometrically for the claim.

Multiplying by $m^{3/4}$, (134) gives cost $\ll X^{-.02035+o(1)}R^4(1+Y^2/c)^{1/2}\ll X^{-.02035+o(1)}R^4\sqrt s$ at each $z$, since $|G|\le|\Gamma|$ and $d\gg Y^2$. Sum the positive mass as in B243: this time [B237](pass-237.md)'s $\sqrt{q_\chi}$ budget suffices, since $.7054-.02035=.68505$.

## B2. The exact threshold for the stronger two-sided question

On #003 use the [B243](pass-243.md) range, retained starts and hits, and local variables $J_p$. Put
$$
 j_p(n)=\min_{x\ {\rm legal}} J_p(x),\qquad m_n(y)=\prod_{p\le y}j_p(n).
$$
Along **any** sequence of retained rows and eligible lengths with $X\to\infty$, define
$$
                  \theta=\lim_{y\to\infty}\liminf_{X\to\infty}m_n(y).
$$
For fixed $c>0$ the following is an equivalence:
$$
 \boxed{\begin{gathered}
 \text{both sides have at least } c D F_n/\log n\text{ partners}\\
 \text{at all but }o(T_n)\text{ genuine hits along the sequence}
 \end{gathered}
 \quad\Longleftrightarrow\quad c\le\theta.}                         \tag{B}
$$
If $c>\theta$ there is a subsequence with a positive fraction of hits deficient on **both** sides. For every fixed $c>0$ that simultaneous deficiency occurs on a positive fraction of starts in every large dyad, with fractions depending on $c$. Thus a universal fixed multiplier outside power exceptions, with only $o(T_n)$ deficient hits, is **false** on the same premises. B241's positive-proportion result and B243's decreasing multiplier survive. This is not a counterexample to Sun's conjecture.

### Local minima and conditioned tails

At every $p\ge11$ there are legal choices both with $\chi_{N+4x^2}(p)=1$ and with a different value. If $p\nmid N$, use B243's sum $-1$, at most two zeros and at most three excluded residues. If $p\mid N$, take a legal nonzero $x$ and also zero, legal since $p\nmid n$. Hence
$$
         j_p(n)=\frac{1-1/(p-1)}{1-1_{p\mid N}/p}<1,
$$
giving the monotone limit. The probability of a nonminimum on the local law is at least $1/p$.

For $11\le y\le \gamma\log X$ with sufficiently small fixed $\gamma>0$, condition on **any** legal class modulo $W_y=\prod_{p\le y}p$. For either normalized retained count $Y$ of B243,
$$
 \mathbb E\left[\left(\log Y-\sum_{p\le y}\log J_p(k)\right)^2
                          \ \middle|\ k\bmod W_y\right]\ll 1/y.       \tag{B1}
$$
In fact take $W_y\le X^{\min(\epsilon,\xi)/4}$ by Chebyshev, with $\epsilon$ the hit-exception exponent and $\xi$ the class exponent. Each legal class on actual hits has probability at least $1/(2W_y)$ by B243, so conditioning costs at most $2W_y$. Up to $z=(\log X)^{100}$ the one- and two-prime laws for primes above $y$ are the independent legal residue laws up to a power error, by [B218](pass-218.md) on moduli $W_y p$ and $W_y p p'$ for distinct primes and by deleting the power-small omitted hits. Only polylogarithmically many residues are needed per fixed initial class. Since each log has mean and second moment $O(p^{-2})$, the square for these primes costs $O(1/y)$. The remaining logs cost $O((\log X)^{-8})$ pointwise, including the profile error. This proves (B1).

### Why the threshold includes equality

For $0<c<\theta$, every fixed sufficiently large $y$ gives $m_n(y)>(c+\theta)/2$ eventually. Apply (B1) and send $y$ to infinity. For $c=\theta>0$, first fix $w\ge11$. The fraction taking minima throughout $11\le p\le w$ is $\le\prod_{11\le p\le w}(1-1/p)+o(1)$ by the legal residue law. On the complement the product through **every** $y\ge w$ is at least $(1+\delta_w)m_n(y)$ for some $\delta_w>0$, by the finite possible local values. At fixed $w,y$ this eventually exceeds $\theta(1+\delta_w/2)$. Apply (B1) to both counts, send $y\to\infty$ first, then $w\to\infty$. Mertens finishes the equality case.

For $c>\theta$ take a sufficiently large fixed $y$ with $m_n(y)<(c+\theta)/2$ along a subsequence. Prescribe a minimizing legal class modulo $W_y$. By (B1) at least half that class has both counts below $c$ if $y$ is large enough in terms of the gap. This gives a fixed positive fraction. The same conclusion holds uniformly whenever $m_n(y)<c/2$ for large enough fixed $y=y(c)$. In particular $n\equiv0\bmod W_y$ gives $m_n(y)\ll1/\log y$ by Mertens, proving the positive-density assertion after the power exceptions. Conversely one may take retained starts with $N=4n+1$ divisible by all odd primes through $\sqrt{\log X}$ by CRT and the exception bound; then $\theta>0$ since at those primes $p\ge11$ one has $j_p=1-1/(p-1)^2$. No individual exceptional start is decided.

**Mutual checks.** B2 checked coset intersections, annihilator orthogonality, signed product shells and the weighted budget. B1 checked the legal minima, class-conditioned tail, equality case, subsequence and positive-density obstruction. Internal review only. Signed: sun_r47_b1 and sun_r47_b2.
