# B143: An obstruction to positive subset prices and a mixed curvature estimate

**R27. Team B 45/100 (+0).** A synthetic measure defeats an entire class of six-factor upper tests; it is not arithmetic evidence against the target. The new lift bound is local, with applications to actual short starts still to check.

## B1. Even ideal nonnegative subset prices do not force the far bound

Here is a barrier for an explicit class of proposed proofs of the [140 handoff](handoff-140.md)'s $.072$ test. It uses a **joint** six-factor measure, not just the pointwise support test in [B036](pass-036.md). It is not a measure of actual sites and does not assert the existence of an exceptional input.

Use the flat split profile $h=1$, admissible in [B023](pass-023.md) with $\mu$ Lebesgue measure. On six unordered exponents summing to 2, impose all the original product conditions and even the **kept** restrictions in [B142](pass-142.md). For each $j=0,\ldots,5$ and any nonnegative measurable test $\Phi$ of an unordered $j$-subset, put $t$ equal to the marked sum and let $v\ge a=.06$ be any measurable cutoff depending on that subset. Consider all upper constraints
$$
 \int \sum_{|S|=j}\Phi(x_S)
       1_{\min_{i\notin S}x_i\ge v(x_S)}\,d\nu
 \ \le\ \frac1{j!}\int\Phi(x_S)\frac a{v(x_S)}C(t)
                     \prod_{i\in S}\frac{dx_i}{x_i},
\quad
 C(t)=\begin{cases}1&0\le t\le1/2,\\2/(1-t)&1/2<t<1.\end{cases}
$$
Here $\Phi$ is supported on marked coordinates $\ge a$, $t<1$; for $j=0$ use $t=0$. These are **hypothetical** prices, not proved estimates. They give the full $V(n^v)/V(Y)\to a/v$ gain for unmarked sifting, no loss whatsoever from the actual-prime square through the half level, and only the linear sieve price $2/(1-t)$ above it. The latter is what the integer square would pay even if the auxiliary $Q$ size were free, by [B141](pass-141.md)'s one-copy law. The actual multiplicative upper multipliers of those squares are no smaller. This is a relaxation to upper constraints on six-factor rows, **not** imposing equality or lower bounds on the larger parent.

**Obstruction.** All these constraints simultaneously allow
$$
          \lim_{\xi\downarrow0}\int_{\mathrm{far}(\xi)}w_6\,d\nu>.0837 .
$$
In particular neither positive mixtures of these bounds nor optimizing a different marked subset for each shape, with a valid pointwise covering inequality, can certify $.072$ from the displayed information alone.

Take the symmetric density
$$
             \frac{.9}{6!}\prod_{i=1}^6\frac1{x_i}\,dx_1\cdots dx_5,
     \qquad x_6=2-\sum_{i=1}^5x_i,\qquad .070\le x_i<.720 ,
$$
then discard rows with all $x_i\ge.320$. Ties, exact subset sums 1 and boundary equalities have zero mass. The least pair is at least $.140$, the least triple at least $.210$, the least four exceed $.560$, the least five exceed $1.280$. Thus the stated restrictions hold almost everywhere. Removing the central slice in the indicated limit costs zero by absolute continuity.

Write $F_m(c,u)$ for the $m$-fold convolution of $\mathbf1_{[c,.720)}(x)/x$ at $u$, divided by $m!$. Factoring out the marked measures gives the marginal upper $.9F_{6-j}(\max(v,.070),2-t)$; the factor $1/j!$ is already in the test. The computation below bounds $vF_{6-j}/(aC(t))$ by $1.055$, so the displayed constraints follow. For the weighted lower, before the final deletion replace the positive part by its signed argument. This gives
$$
 .9\left[F_6(.07,2)-\int_{.499}^{.720}
           (1/.499-1/x)F_5(.07,2-x)\,dx\right] \ge .9(.09308485).
$$
The deletion costs at most $.9(.08)^5/(6!5!\,.32^6)<10^{-7}$ by simplex volume. This proves the obstruction.

### Integer enclosure

Use $N=1000$, $S=10^9$, $c=d/N$ for $d=70,80,\ldots,710$. If $v$ lies between two cutoffs take the lower one for the convolution and the upper for the cost; use the first bin also when $v<.070$. At $v\ge.720$ there is nothing. On each cell $k/N\le u<(k+1)/N$, $0\le k\le2000$, bound $SF_m(c,u)$ by integer arrays $G_m[k],H_m[k]$ from below and above. Use zero at negative indices. Start on $d\le k<720$ with $\lfloor NS/(k+1)\rfloor,\lceil NS/k\rceil$, zero elsewhere. On each subsequent step take
$$
 H_m[k]=\left\lceil\frac1m\sum_{i=d}^{719}
        \left\lceil \frac{\max(H_{m-1}[k-i],H_{m-1}[k-i-1])}{i}\right\rceil
                                                 \right\rceil .
$$
For $G$ use floors, minimum and denominator $i+1$ inside. These are direct rectangle bounds on convolution: subtracting the $i$th cell leaves just those two possible cells. One may set the result to zero outside $md\le k<m\cdot720$. For $1000\le k\le2000-(6-m)70$ maximize
$$
   \frac{(d+10)H_m[k]}{60S}\times
   \begin{cases}1& k\ge1500,\\(k+1-1000)/2000& k<1500.\end{cases}
$$
In order $m=1,\ldots,6$ upper bounds on these maxima are $0,.282,1.055,.964,.690,.270$. For the weight take $d=70$. Then $G_6[2000]=135923195$, and
$$
 \sum_{i=499}^{719}
     \left\lceil \frac{(i+1-499)\max(H_5[2000-i],H_5[1999-i])}{499(i+1)}
                                \right\rceil =42838345
$$
prices the entire subtraction at the same scale. No probabilistic independence of actual prime factors was used.

**Limit of the obstruction.** Flat $h$ itself allows other routes to five or fewer factors; the proposed bound concerns the six-factor mass even on such inputs. A signed comparison, simultaneous lower information on competing rows, a genuinely smaller joint cap, or a proof using arithmetic absent from this continuum model is not ruled out. In particular one cannot infer from this construction that $.072$ is false for any integer.

## B2. Deep-lift compression with the actual curvature conductor

This local estimate extends [B142](pass-142.md)'s commuting calculation and [B140 (B1)](pass-140.md)'s Gram estimate. We give the mixed version: the internal and exterior coefficient arrays need **not** factor across coordinates.

Take an internal modulus $Q_0=\prod\ell^e$, with $\ell\mid c$, $\ell\nmid B$ at every internal prime. Take positive $c,d$ and put, locally,
$$
 a=v_\ell(c),\quad l=v_\ell(d),\quad b'=\min(a,v_\ell(2Bd-1)),
 \quad \kappa=(e-2a-l-b')_+,\qquad J_0=\prod_{\ell\mid Q_0}\ell^\kappa .
$$
Allow $v_\ell(0)=\infty$. Write
$$
 \pi_t(u)=t+B(u-dt)+c(u-dt)^2,\qquad P_tV=V\circ\pi_t
$$
on $Q_0$. These permutations preserve **exact** Fourier order $Q_0$ as a subspace: they preserve each congruence, hence each lower-order space and its orthogonal complement. Let $h$ be an odd exterior modulus prime to $Q_0$, $(c_*,h)=1$. For internal functions $U_\lambda,V_\alpha$ of exact-order support define
$$
 \mathcal A_t(H)=
 \sum_{\alpha\bmod h}^{*}\sum_{\lambda\bmod h}
 h^{-1/2}e_h(c_*\lambda^2/\alpha)H_{\alpha+\lambda}
            \mathbb E_{u\bmod Q_0}U_\lambda(u)V_\alpha(\pi_t(u)).
$$
Use the trivial interpretation for modulus one. Norms on $U,V$ use probability internally and counting externally; the $H$-index uses counting.

**Claim.** The internal spaces split orthogonally into matched blocks, **independent of the exterior indices**. On each block $\mathcal A_t=\varepsilon(t)\mathcal A_{t_*}$ for a scalar of modulus one, where $t_*$ is a fixed representative of $t\bmod J_0$. For arbitrary vectors $H(t_*)$ on those classes,
$$
 \boxed{\displaystyle
  \left|\mathbb E_{t_*\bmod J_0}\mathcal A_{t_*}(H(t_*))\right|
 \le C^{\omega(hJ_0)}(hJ_0)^{-1/24}\|U\|_2\|V\|_2
             \left(\mathbb E_{t_*}\|H(t_*)\|_2^2\right)^{1/2}.}          \tag{B}
$$
One can choose different test vectors in different blocks and then sum by Cauchy if their norm bounds are uniform. The key is that the cost of restricting a physical test set is needed only modulo $J_0$, not $Q_0$.

### Why only the shorter conductor is charged

Work at one prime. With $X=Bu$, $D=Bd$, $C=c/B^2$, the substitution $F_t$ for $P_tP_0^{-1}$ satisfies
$$
 F_t+C F_t^2=X+(1-D)t+C(X-Dt)^2.
$$
Its finite expansion modulo $\ell^e$ is obtained recursively in $C$ (all coefficients integral polynomials). Writing $r=1-D$, the first three terms are
$$
 X+rt+C P + C^2[-2(X+rt)P],\qquad P=-2Xt+(2D-1)t^2 .
$$
In $F_t F_s-F_s F_t$ the degree-zero and degree-one coefficients vanish, and the degree-two coefficient is $2D(1-2D)st(s-t)$. Higher coefficients are divisible by $D$ since at $D=0$ the maps are translations conjugated by $X\mapsto X+CX^2$. It follows that if $t\equiv t'\bmod\ell^\kappa$, the two **additive** composition errors at $t,t'$ agree modulo $\ell^e$, by polynomial differencing.

For precision this also gives equality of the group commutators. Indeed the additive error has coefficients divisible by $\ell^{2a+l+b'}$, and the inverses of the two corresponding compositions are congruent modulo $\ell^\kappa$ as functions. Substitution of these inverses preserves equality of the errors modulo $\ell^e$. Indeed $[F_t,F_s]={\rm id}+(F_t F_s-F_s F_t)\circ(F_s F_t)^{-1}$. Equality with $[F_{t'},F_s]$ for every $s$ makes $F_{t'}^{-1}F_t$ central. Pullback reverses composition, so $T_t T_{t'}^{-1}$ is central for $T_t=P_tP_0^{-1}$. Simultaneously diagonalize all these central unitary differences. They preserve the exact-order space. Pair the eigenspaces for $P_0V$ with their conjugates for $U$; other pairings vanish, and the stated phase reduction follows. At $\kappa=0$ this reduces to scalar phases on simultaneous eigenspaces with no cost.

### Mixed Gram calculation

It suffices on the primes with $\kappa>0$ to prove (B) before compression, with uniform $t\bmod Q_0$ and arbitrary $H(t)$. Indeed extend the shorter test by $\overline{\varepsilon(t)}H(t_*)$, with unchanged norm. Commuting coordinates can first be removed using their scalar decomposition. The exterior row orientation below is chosen so that **one** Gram calculation works on all coordinates.

At a deep prime put $R=\ell^a$, $N=\ell^{e-a}$, $c=R c'$. Expand the lift functions in characters. The quadratic frequency is a unit $\alpha_0+R x$ with fixed $\alpha_0\bmod R$; the linear one must be $-B\alpha_0+R y$ by averaging the highest $a$ digits in $u-dt$. These blocks are disjoint on both sides, so Cauchy pays their sum. The local frequency of $t$ is $(1-dB)\alpha_0+R(x+dy)$. After Fourier transforming $H$ in $t$ we thus have a test array $w$ of squared mass at most $\mathbb E_t\|H(t)\|_2^2$ for each block. Its index is $x+dy$ internally and $\alpha+\lambda$ externally, up to harmless signs or unit changes. The local matrix has rows $y$, columns $x$ and factor
$$
 \mathbb E_{i\bmod N} e_N\left(c'(\alpha_0+R x)i^2+(y+B x)i\right).
$$
At odd primes this is, up to a column phase, $N^{-1/2}e_N(-(y+Bx)^2/(4c'(\alpha_0+Rx)))$. At two, $4\mid N$; it vanishes unless $y+Bx$ is even, and then has $\sqrt{2/N}$ instead, first dividing the square by four as integers. These formulas follow by completion of the square and squaring the untwisted sum. CRT only changes unit scalars. For exterior primes use rows $y=\lambda$, columns $x=\alpha$ units, local modulus $N=\ell^e\parallel h$, and local index $x+y$.

Square the Hilbert-Schmidt norm of the row Gram matrix as in B140. Pair rows $y,y+s$, and set $u=x+dy,v=x'+dy$ for the two columns (use $d=1$ in this index externally). At a deep prime the phase for summing over $y$ is, up to a unit scalar,
$$
 \frac{s(u-v)}4 F(y),\qquad
 F(y)=\frac{2B\alpha_0-R(2y+s)}
       {(\alpha_0+R(u-dy))(\alpha_0+R(v-dy))}.
$$
At two, $s$ and $u-v$ must both be even for a nonzero term; the only further restriction on $y$ is modulo two. Put $\nu=e-2a-b'=\kappa+l$. We claim the local $y$ sum before normalization is bounded by
$$
       O\left(N\,\ell^{-\nu/6}(\ell^\nu,s(u-v))^{1/6}\right).          \tag{B1}
$$

For odd $\ell$, subtract $F(0)$ and divide by $\ell^{a+b'}$. The result is integral with unit denominator and modulo $\ell$ is nonconstant linear for $b'<a$, genuinely quadratic for $b'=a$. To check this, clear denominators after subtraction: the linear coefficient equals
$$
 R\{-2D(0)+d(2B\alpha_0-Rs)(2\alpha_0+R(u+v))\},
$$
where $D(y)$ here denotes the denominator of $F$; the quadratic coefficient is $-(2B\alpha_0-Rs)R^2 d^2$. The bracket is $2\alpha_0^2(2Bd-1)$ modulo $R$, and in the quadratic case $d$ is a unit. At two instead divide by $2^{a+1}$: the bracket has valuation exactly one and the normalized quadratic coefficient is even. The effective odd-prime exponent is $k=(\nu-v_\ell(s(u-v)))_+$, and at two the exponent before the parity restriction is $(\nu+1-v_2(s(u-v)))_+$. For $k=1$ use the linear or quadratic sum (trivial at two). For $k\ge2$ average shifts by multiples of $\ell^{\lceil k/2\rceil}$: the normalized derivative must vanish modulo $\ell^{\lfloor k/2\rfloor}$, with at most one solution by the simple-root property, none at two. This proves (B1).

At exterior primes take $\nu=e$, $l=0$. The phase is a unit times $s(u-v)(2y+s)/((u-y)(v-y))$, with both denominators units. For effective exponent one, distinct poles give a Kloosterman or one-sided sum by $(u-y)/(v-y)$, omitting at most one unit; the two residues cannot both vanish. Coincident poles give a quadratic or nonconstant linear phase in $1/(u-y)$. Use the [Weil bound](https://arxiv.org/pdf/1609.06097#page=6) as in B140. At higher exponents the derivative numerator is quadratic of unit leading coefficient, so the shift argument costs at most $2\ell^{-\lfloor k/2\rfloor/2}$ by completing the square. This proves the same (B1).

Finally put $N_*=\prod N$, $K_*=\prod\ell^\nu$ over exterior and deep primes, and let $d_*$ denote the local index steps above. The squared Hilbert-Schmidt norm is at most
$$
 C_1^{\omega(hJ_0)} N_*^{-1}K_*^{-1/6}
 \sum_{s,u,v}(K_*,s(u-v))^{1/6}
                |w_u w_{u+d_*s}w_v w_{v+d_*s}|.
$$
Expand the gcd by a divisor upper with $D_1\mid s,D_2\mid u-v,D_1D_2\mid K_*$ and weight $(D_1D_2)^{1/6}$. Crossed Cauchy, fixing $u,v+d_*s$ or $v,u+d_*s$, costs $N_*\|w\|_2^4/[D_1,D_2/(D_2,d_*)]$. At each prime sum this divisor factor using
$$
 \sum_{i,j\ge0}\ell^{(i+j)/6-\max(i,j-l,0)}
 \le \ell^{l/6}\sum_{i\ge0,\ j'\in\mathbb Z}
                 \ell^{(i+j')/6-\max(i,j',0)}
 \ll \ell^{l/6}.
$$
Thus $K_*$ leaves exactly $hJ_0$ in the saving. Taking fourth roots proves (B). This is a local lemma; to pay the actual trace one still needs the physical level estimate, a common output energy and treatment of arbitrary critical lifts before using its unit-derivative hypothesis.

**Mutual checks.** B2 reproduced all 65 integer cutoffs and checked marked symmetry, the signed subtraction, deletion and far limit. B1 checked the central differences, commutator coefficient, mixed row orientation, even derivative, exterior pole cases and prime-power divisor cost. Internal checks only. Signed: sun_r27_b1 and sun_r27_b2.
