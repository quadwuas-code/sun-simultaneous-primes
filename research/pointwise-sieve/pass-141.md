# B141: Six large factors on every start and a second internal layer on sparse progressions

**R27. Team B 45/100 (+0).** The first upper is on a proper subset of the original weighted six-factor bill. The second is an adaptive reduction of the short trace, not a distributional conclusion.

## B1. An explicit pointwise bill for six large factors, even off the central cut

Keep the [140 handoff](handoff-140.md)'s original [B033](pass-033.md) sample, $Y=n^a$, $a=.06$, $W_Y=X'V(Y)$, $x_i=\log_n q_i$ for the six distinct primes of $Q$. On **every sufficiently large input**, including all exceptional kernels, we have the following alternatives for a sub-bill:
$$
 \frac1{W_Y}\sum_{\substack{k\in C_6(Y)\\\min_i x_i\ge l}}w_6(k)
 <
 \begin{cases}
 .0700 & l=.306,\\
 .0513 & l=.310,\\
 .0170 & l=.320,\\
 .0067 & l=.325.
 \end{cases}
$$
The bounds are nested, not additive, and include both central and far sites. Here $w_6=1$ exactly since $\max x_i\le2-5l+o(1)<.499$. This is a positive-width restriction, not the handoff's bound on the whole far sum. In particular at $l=.310$ the remaining far sites would need a separate bound $\le .0207$ to suffice by addition.

### A two-mark normalizer without any split-prime hypothesis

For two unordered marked primes $q_i,q_j$ of exponents at least $l$ put $z=x_i+x_j-2l$, $r=(1-2l-z)/2$. Only $0\le z\le s$ is used, with $s$ specified below. Thus $.15<r<.20$ and both marks exceed the sieve radius. Slice $z$ in fixed cells and take the radius exponent $r'$ at the right edge less an arbitrary fixed $\epsilon>0$ (small). Apply the [B019](pass-019.md) integer-offset Selberg square on each reduced-root pair, sifting $P$ through $n^{r'}$ and $Q$ below $Y$. This majorizes the genuine prime-$P$ count. The local mark density is $\le4/(q_iq_j)$. The sum of all counting errors is $O(n^{1-2\epsilon+o(1)})$: the two marks times the two square indices have product at most $n^{1-2\epsilon}$, and each supports at most a divisor-power multiplicity and root count.

The forbidden fraction at $p\le n^{r'}$ is $1/p+(1-1/p)f_p\mathbf1_{p<Y}$. By [B004](pass-004.md)'s diagonalization, the inverse sieve normalizer is the full survival product divided by the probability that the independent forbidden-prime product has log-base-$n$ size at most $r'$. Its survival product is $(e^{-\gamma}+o(1))V(Y)/(r'\log n)$. To lower bound that probability dominate the log size by **one** independent Bernoulli product with probabilities $1/p$ through $n^{r'}$ plus **two** more below $Y$, up to $o(1)$ in probability. Indeed $f_p\le 2/(p-1)$ and the two-copy union misses this upper by at most $O(p^{-2})$; coupling those defects costs $O(1/\log n)$ in expected log size. Overcounting a prime in several products only helps domination.

Extend the two shorter copies to $n^{r'}$, and condition on no prime from $[Y,n^{r'}]$ in either. This event has probability $(a/r')^2+o(1)$. Before conditioning, each copy has limiting density $e^{-\gamma}/r'$ on $[0,r']$ by [B019](pass-019.md)'s canonical comparison (equivalently Mertens and the squarefree $1/\varphi$ sum). Thus the three-copy lower simplex of side $v\le r'$ has probability $e^{-3\gamma}v^3/(6r'^3)+o(1)$. Subtract the single violations before dividing by the conditioning probability: selecting a prime of exponent $t$ in one of the two copies costs $1/p$ times the simplex of side $r'-t$, up to uniform $o(1)/p$ as omitting that prime changes the law by at most $1/p$. Mertens gives the integral. Continuity also absorbs the coupling defect, by first shrinking the simplex by a fixed amount and then letting that amount decrease to zero.

Consequently after dividing counts by $W_Y$ and letting $\epsilon\downarrow0$, a valid multiplier on $4/(q_iq_j)$ in each cell is $1/D(r)$ at its right edge, with
$$
 D(r)=\frac{.315}{6a^2}\left(r^3-2\int_a^r(r-t)^3\,\frac{dt}{t}\right).
$$
Indeed $X'\sim n/(2\log n)$ and $e^{-2\gamma}>.315$. Unlike a first-moment replacement $r-2a$, this keeps part of the loss to overlarge auxiliary products.

### Triangular price sharing on the very same six factors

Assign each pair the mark $(s-z)_+$. The sum on a counted site is at least $15s-5(2-6l)-o(1)$ since each exponent occurs five times. Over all marks, two applications of Mertens and the unordered symmetry factor give the density upper
$$
 2(s-z)\int_0^z\frac{du}{(l+u)(l+z-u)}
       =\frac{4(s-z)\log(1+z/l)}{2l+z}
$$
before the multiplier. There is no presumption that unmarked factors are random or that marked incidences are independent on actual sites. Dividing by the site lower proves the table: for $N=1000$, $v=is/N$, $u=(i+1)s/N$, sum
$$
 \frac{4s}{N(15s-5(2-6l))}
 \sum_{i=0}^{N-1}
 \frac{(s-v)\log(1+u/l)}{(2l+v)D((1-2l-u)/2)} .
$$
At $(l,s)=(.306,.080),(.310,.068),(.320,.040),(.325,.025)$ the sums are respectively below $.06985,.05118,.01697,.00669$. For a rational reproduction the integral in $D$ is $r^3\log(r/a)-3r^2(r-a)+3r(r^2-a^2)/2-(r^3-a^3)/3$. Bound each logarithm of $x\ge1$ above by $2\sum_{j=0}^{15}b^{2j+1}/(2j+1)+2b^{33}/(33(1-b^2))$ with $b=(x-1)/(x+1)$; all $D$ lower bounds exceed $.04$. This is separate from the determinant estimate for divisors near $\sqrt Q$ and uses no almost-all transfer from A or C.

## B2. A second full layer on selected primes, unrestricted powers everywhere else

Keep [B135 (B)](pass-135.md)'s $F-F_p,mT\le W,y,\mathcal S,\mathcal B=B_tB_c$, all [B131](pass-131.md) tests, and [B129 (B1)](pass-129.md)'s **unchanged** decimated coefficient formula, including its original bump. Put
$$
 d_0=(2b,m),\qquad R_+=\exp(L^u(\log L)^3),\qquad \sigma=1/\log L.
$$
For any $E$ of relative density $\ge W^{-K}$ in one full physical class cell with a good witness, $K$ sufficiently large and fixed, there is a progression
$$
       z=z_0+d_0Mt,\qquad \log M\le (K+10)L^u\log L
$$
of relative $E$ density $\delta\ge W^{-K}$ on which the following holds. If $q_{\rm in}$ is the full part of a reduced quadratic order $q$ over primes of $M$, let $V_p$ use the above coefficients for
$$
             p\mid q,\quad q_{\rm in}\mid d_0 M^2,\quad q/q_{\rm in}\le R_+ .
$$
There is no advance valuation ceiling. We obtain
$$
 \boxed{\displaystyle
 \mathbb E_t1_E \sum_{p\in\mathcal S,\ p\nmid n}
   \left|\mathbb E_j(F-F_p)(z+j)V_p(x)(1_{k=n\bmod p}-1/p)\right|
       \ll \delta\, y^{-1/2+o(1)}\mathcal B .}                          \tag{B}
$$
Thus a $W^{-K}$-dense failure of the full original trace test after the clipping deletion below forces a comparable **mean on that progression** from orders $q\le R_+$ with $q_{\rm in}\nmid d_0 M^2$. This is an adaptive reduction, not payment of the entire residual. The full test would suffice for the requested residual by subtracting B140 and the low-degree excess-power mask in B135.

### Progression and exterior

Start with the product of the primes $\le L^u$ and of the other primes of $2m$ in $M$, taking a densest class modulo $d_0M$. Maximize further density times the **additional modulus** to the power $-\sigma$ as in [B139](pass-139.md), permitting every further modulus. This gives the stated size and density $\le\delta r^\sigma$ on each further class modulo $r$.

First enlarge the **full** list to $R_+$ once, then split by $M$, filling the displayed interior list for (B). Use [B138](pass-138.md)'s fixed-twist clipping for the additions past $R$ once and past $R_+$ for the second union: $d_0M^2=R_+^{o(1)}$. As in [B140](pass-140.md), outside $O(W^{-2K})$ of the class the total traces of these changes are negligible at scale $y^{-1}\mathcal B$, taking the fixed exponent in $R$ sufficiently large. This applies to the **full** test, not to an $M$-dependent sublist clipped at $R$.

The exterior pairing B140 (B3) now costs $\delta\,r^\sigma y^{o(1)}\|U\|_2\|V\|_2$ after fixing any further class $t\bmod r$ below, on the remaining primes outside $M$ and any frozen mark. Indeed B139's induction and sampling work at **all** exponents with the full modulus penalty, and B140 (B2) uses only $h^{2\sigma}$ there. Its shared-power geometric series has no ceiling dependence. The class step is a unit on the exterior. All further moduli used here are $R_+^{O(1)}$.

### Pay high digits by grouping fibers

Fix the internal offset $j_0\bmod M$ and write $j=j_0+Mi$. On the internal coordinates the linear input above $z_0+j_0\bmod M$ sees $d_0t+i$, and the quadratic input above $x_0=z_0+2bj_0+mj_0^2\bmod d_0M$ sees
$$
 t+\beta i+(m/d_0)M i^2\equiv t+\beta i\bmod M,\qquad
                 \beta=(2b+2mj_0)/d_0.
$$
Use these base integers as origins. Average unused higher linear digits. Expand in the lift variable modulo $M$, writing $U_\lambda,V_\alpha$ for exterior polynomials at lift frequencies $\lambda,\alpha$. The complete $i$ average forces $\lambda=-\beta\alpha\bmod M$. Set $g=(\beta,M)$. On a fixed class $t=t_0\bmod g$ combine all $\alpha$ in each fiber of this map, whose differences are multiples of $M/g$. The combined quadratic coefficient sums $V_\alpha$ with phases $e((\alpha-\alpha_*)t_0/M)$ relative to a representative $\alpha_*$. The remaining common phase has modulus one.

Apply the exterior estimate with $r=g$ (or $gp$ at an exterior pinned mark) to each fiber. Cauchy over fibers charges each $U_\lambda$ at most once. Averaging over $t_0\bmod g$, Parseval converts the combined squared quadratic norms to $\sum_\alpha\|V_\alpha\|_2^2$ with no fiber loss. Physical class proportions differ from uniform by a relative $1+o(1)$. At each $j_0$ this sum before marking is $\ll L^{O(1)}B_c^2$ by [B137](pass-137.md)'s full internal restriction at $x_0\bmod d_0 M$ and Parseval on the remaining lift. The sum of linear squares averaged over $j_0$ is at most $\|F\|_2^2$ by Jensen and Parseval.

The price $g^\sigma$ costs only $L^{O(1)}$ by Cauchy over $j_0$. Indeed $(2b/d_0,2m/d_0)\mid2$, so each $\ell^s\mid M$ divides $\beta$ with probability $\le 2/\ell^s$. Independence gives
$$
 \mathbb E_{j_0}g^{2\sigma}
 \le\prod_{\ell\mid M}\left(1+\sum_{s\ge1}2\ell^{-s(1-2\sigma)}\right)
 \ll L^{O(1)}
$$
by splitting at $L^2$. Removing $d_0$ before pricing the derivative matters when $m$ and $b$ share a large divisor.

### Restore the mark

For the unconditioned response keep any exterior $p$ in the exterior estimate. For a pinned exterior $p$, fix $t\bmod p$ and use [B132](pass-132.md): on $p\nmid n$ the $j$ lifts kill powers $\ge2$ since $F-F_p$ ignores the entire coordinate. The surviving output residue has density at most two under averaging these $p$ classes by B129. In either case, at the **common** internal $j_0$ the quadratic squared energies sum over exterior marks to $\ll L^{O(1)}B_c^2$ by Parseval and multiplicity $\le\log_2 R_+$. The linear energy is bounded at this $j_0$ by the common one without exterior deletion by contraction. Cauchy with $\sum_{p>y}p^{-2+2\sigma}\ll y^{-1+2\sigma}$ suffices.

For interior marks the output filter subtracts one internal coordinate mean, costing at most twice the same uniform norm bound. Conditional $j_0$ fixes only $k\bmod p$, which is nonzero; $\beta$ is a unit there, and the linear input ignores that coordinate. Thus both averaged bounds over $j_0$ persist; the unconditional case is unchanged. There are $O(\log M)$ such marks, so their cost is $\delta y^{-1+o(1)}\mathcal B$. This proves (B). Higher lifts beyond this second layer retain a nontrivial quadratic term; no Gaussian conclusion is yet drawn.

**Mutual checks.** B2 checked the two-mark density, three-copy comparison, price sharing and all four numerical bounds. B1 checked the derivative scaling, fiber phases, exterior powers, common-coordinate energies and clipping scope. Internal checks only. Signed: sun_r27_b1 and sun_r27_b2.
