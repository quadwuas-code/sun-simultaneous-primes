# B224: Exact conic coincidences and a centered prime-divisor test

**R43 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B223](pass-223.md). B1 is classical. B2 uses the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. The entire exact-coincidence term is affordable

In [B216 (104)](pass-216.md), for every $1\le B\le H$ restrict the multipliers to $0<|h|\le B$. Even allowing arbitrary subpower coefficients on those labels, the **absolute** cost of all exact complex coincidences is
$$
     \boxed{\ll TD X^{o(1)}\big((sB)^2+sB^4\big).}                 \tag{113}
$$
Thus at $B=H$ the loss relative to $TD N^2$ is at most $X^{.0376+o(1)}$, inside the $.105$ allowance, **without** any squarefree-kernel hypothesis. This pays [B217](pass-217.md)'s dispersed integer energies, not the modular excess. Completing over all additive residues also gives the fourth-moment upper
$$
 T X^{o(1)}\left[D\big((sB)^2+sB^4\big)+(sB)^4\right]             \tag{114}
$$
by B216's nonzero eliminant, since $d\mid Z$ costs only subpower choices of $d$ per $r$ and quadruple there.

### Fix the four multipliers first

The two-kernel case costs $\ll(sB)^2 X^{o(1)}$ tuples as in B216. For a single kernel $q$, use B217's reflection and Hölder argument on the count only, reducing to
$$
    \sum_i a_i x_i=\sum_i a_i x_i^2=0,\qquad
    a=(h_1,h_2,-h_3,-h_4),\quad 1\le h_i\le B,\quad x_i>0,\quad q x_i^2\in S.
$$
If $\sum_i a_i=0$, equal pair totals give
$h_1h_2(x_1-x_2)^2=h_3h_4(x_3-x_4)^2$.
A vanishing difference forces all four coordinates equal, costing $O(s_q B^3)$. Otherwise $h_1h_2h_3h_4$ is a square, giving $\ll B^2 X^{o(1)}$ tuples of multipliers by factoring. Each allows at most $2s_q^2$ choices by fixing $x_1,x_2$ and using the linear relation.

If $\sum_i a_i\ne0$, choose a coordinate $j$ with $A=\sum_{i\ne j}a_i\ne0$ and fix $x_j$. For $i\ne j$ put $y_i=A x_i+a_j x_j$. Then
$$
 \sum_{i\ne j}a_i y_i=0,\qquad
 \sum_{i\ne j}a_i y_i^2=-A a_j x_j^2\sum_i a_i\ne0.
$$
On that plane the diagonal form is nonsingular: the orthogonal complement is the all-ones line, not in the plane since $A\ne0$. Eliminating one coordinate leaves a nonsingular binary form with nonzero target. It has $X^{o(1)}$ solutions in this range by the argument below, so this case costs $\ll s_q B^4 X^{o(1)}$. Sum over $q$, allow subpower root lifts per modulus, and bound each exact kernel by $d$ to get (113).

### Uniform binary-form count

All sizes are polynomial in $X$. Clear denominators and complete the square (first use a coordinate axis or their sum to obtain a nonzero leading coefficient). This injects the pairs into $u^2-D'v^2=m\ne0$ with $D'\ne0$ squarefree after absorbing a square into $v$. For $D'=1$ factor directly. Otherwise divide out $\gcd(u,v)$, with subpower choices, relabeling the norm as $m$. Now $v$ is a unit modulo $|m|$ and $u/v$ is a square root of $D'$ there. There are subpower choices by CRT: at odd prime powers at most two, at powers of two at most four, and primes dividing $D'$ admit no lifts past the first power. Within one residue class the quotient of any two $u+v\sqrt{D'}$ lies in $\mathbb Z[\sqrt{D'}]$ by rationalizing, and has norm one. For $D'<0$ there are at most four such units. For $D'>1$ the absolute values of the original numbers are polynomially bounded above and below by the conjugate and nonzero norm. Distinct absolute values have ratio at least two in the increasing direction, since a norm-one unit of absolute value $t>1$ has $t+1/t$ an even integer $>2$. Thus only logarithmically many are possible.

## B2. A single prime divisor just beyond the offset length

Assume #003 and keep [B221](pass-221.md)'s triple tests, both orientations, $z=X^{.2798}$ and $D_0=X^{.00002}$. Put
$$
 \mathcal P=\{p\text{ prime}:X^{.281}<p\le X^{.290}\},\qquad
 D(m)=\sum_{e\mid m,\ e<D_0}\mu(e),\qquad
 C(m)=\sum_{p\in\mathcal P}\frac{c_p(m)}p ,
$$
where $c_p(m)=p1_{p\mid m}-1$. On the same kind of retained set, shrinking $\xi$ if needed, failure $N_3<.04 L_0$ on a long legal test forces, for **each** ordering $(J,K)$,
$$
 \boxed{\displaystyle
 \frac1{(\log n)^3}\sum_{k\in I,\ k\equiv b\ (r)}
       F(J)(\log K)D(K)C(K)\Lambda(Q)>.010 L_0 .}                 \tag{B}
$$
Thus at $H=\lfloor X^{.280}\rfloor$ we need only a one-sided estimate for a centered sum on **prime moduli between about $H^{1.0035}$ and $H^{1.0358}$** with a tiny signed divisor weight. The primality of the complementary factor of $K$ need not be tested.

### Count marked incidences rather than triple products

Let $W(K)=(\log K)1_{P^-(K)>z}$ and $m(K)=\#\{p\in\mathcal P:p\mid K\}$. The density of this marked rough slot is, for $a=\log z/\log n$,
$$
 b_*(n)=\int_{.281\log X/\log n}^{.290\log X/\log n}
       \left(1+\log\frac{1-t-a}{a}\right)\frac{dt}{t(1-t)} .
$$
Indeed the two-factor case contributes the $1$ and the three-factor case integrates the two remaining exponents from $a$ to $1-t-a$, with symmetry factor $1/2$. Count every marking. As in [B222](pass-222.md), the ordered-tuple replacement in B221 permits restricting the marked prime to this fixed range, multiplying the integrals by the number of ways to mark one coordinate. It yields
$$
 \sum_T m(K)=A(n)b_*(n)L_0+O(HX^{-3\xi}),\quad
 \frac{\sum C_R(J) W(K)m(K)\Lambda(Q)}{(\log n)^3}
           = b_*(n)L_0+O(HX^{-3\xi}),
$$
where the first sum is over the actual both-rough, $Q$-prime population, and the second over the test. For the latter use the short $C_R$ companion directly. Repeated large primes and proper powers have the same power costs as before.

Under failure the both-composite portion of $T$ has size
$T-U_+-U_-+N_3\le(\beta^2-.96+o(1))L_0<.04933L_0$.
Any double marking there requires three factors: the product of two marked primes is $o(X)$, and even three marked primes cannot reach $K$. By B222 the total double markings in $T$ cost at most
$$
       (A\cdot 3\cdot4.84\cdot .009^2+o(1))L_0<.00236 L_0,
$$
using three choices of the pair of marked coordinates and its simplex area; the boxes touching the two endpoints add $o(1)$ to that area. Also $\beta>1$ eventually by $\beta_2>.945$ and $\beta_3\ge27(1-3a)^2/12$. We have $b_*>.0624$ eventually since the limiting integral is at least $.009(1+\log(.4302/.2798))/(.290\cdot.710)>.0625$. For instance the first three terms of $2\sum_{j\ge0} x^{2j+1}/(2j+1)$ at $x=(.4302-.2798)/.710$ suffice for this last comparison. Subtracting the modeled marked count, the actual discrepancy against $F(J)$ with weight $W(K)m(K)$ therefore exceeds
$(.0624-.04933-.00236-o(1))L_0$.

### Stop on the unmarked cofactor

In the sum over $p\mid K$ in $\mathcal P$, expand roughness of $K/p$ only. By [B223](pass-223.md)'s stopping argument, every crossing prefix $d\in[D_0,D_0z]$ gives a paid Type II companion; the marked prime stays in the suffix with its free cofactor, with subpower multiplicity. Below the threshold we obtain $\sum_{e\mid K/p,\ e<D_0}\mu(e)=D(K)$ since $p>D_0$. Finally subtract $(\sum_{p\in\mathcal P}1/p)D(K)\log K$ as a Type I companion. This proves (B), not cancellation of its remaining centered correlation.

**Mutual checks.** B2 checked the reflection, conic target, nonsingular plane, uniform norm count and additive completion. B1 checked the marked simplex integral, double-count losses, stopped companion and numerical margin. Internal review only. Signed: sun_r43_b1 and sun_r43_b2.
