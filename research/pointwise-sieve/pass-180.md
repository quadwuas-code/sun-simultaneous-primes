# B180: Target-order signed bulk and uniform nilsequence output tests

**R34 Persistent. Team B 45/100 (+0) on the every-start prime-pair target.** Both lanes use the [external #003 strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate. The bulk constant and joint residuals are not controlled at proof strength.

## B1. A target-order bound on the actual signed bulk, and a fixed-power reduction

For [B165 (36)](pass-165.md)'s $S$ and [B150](pass-150.md)'s $A=n^{.08}$, $W_A$, on every sufficiently large start we obtain
$$
 \boxed{\displaystyle |S|\ll W_A,\qquad |\mathcal B(z,T)|\ll LW_A.}       \tag{60}
$$
The bulk is [B176 (52)](pass-176.md)'s actual signed sum for any fixed $0<\eta<1$, by [B179 (58)](pass-179.md). The constant is uncontrolled. This is **not** $o(W_A)$ for $S$, a small numerical upper, a bound on the entire exterior, or an estimate of the absolute summands in (36).

Here is the remaining discrepancy with only finitely many factors at each fixed $0<\epsilon<10^{-4}$. For a vector $\mathbf y=(y_1,\dots,y_j)$ of log exponents put $r=\sum y_i$ and
$$
 D(\mathbf y)=(-1)^j\!\sum_{J\subseteq[j],\ |J|\le2,\ y_i\ge.08\ (i\in J)}
           (-1)^{|J|}K_{\mathbf y_J}(2),\qquad
 R(\mathbf y)=D(\mathbf y)\psi(r)(.531-r)_+ .
$$
Use [B153](pass-153.md)'s marked densities at the indicated frozen exponents including the empty list, and set $R=0$ outside $.498<r<.531$ before evaluating $D$. For squarefree $h$ use $\mathbf y(h)=(\log_n p)_{p\mid h}$. Define
$$
 \mathfrak A_\epsilon(n)=\frac1{W_A}
 \sum_{\substack{k\in I,\ P\ {\rm prime}\\P^-(Q)>n^\epsilon}}
       \sum_{h\mid Q}^{\rm squarefree}R(\mathbf y(h)),\qquad
 \mathfrak I_\epsilon=\sum_{1\le j\le .531/\epsilon}\frac1{j!}
       \int_{[\epsilon,.531]^j} R(\mathbf y)\prod_i\frac{dy_i}{y_i} .
$$
With $\sigma=(3-2\sqrt2)/2$,
$$
 \boxed{\displaystyle \frac S{W_A}=\mathfrak A_\epsilon(n)
       -\frac{.08}{\epsilon}\mathfrak I_\epsilon
       +O(\epsilon^\sigma)+o_\epsilon(1).}                            \tag{61}
$$
The first implied constant is independent of $\epsilon$; take $n\to\infty$ first. This is a reduction of the **signed statistic**, not the assertion that the bulk's primitive $s$ consists only of primes above $n^\epsilon$.

### Stop the small-factor pattern before it exhausts the sieve budget

Use (59) at $w=\log z=L^{.03}$. Write $t_h=\log(D_1/h)$, $J(t)=\psi(.531-t/L)F(t)$, supported on $[0,.033L]$. We estimate separately the physical and subtracted terms of (59), with the signs over divisors inside each. Set $\delta=.001$, $U_0=10^{-4}L$, $U_j=\max(w,U_{j-1}/2)$, stopping this list the first time $U_j=w$. In the physical term select the primes $z<p\le e^{U_0}$ dividing $Q$. In the subtraction sample them independently with probabilities $f_p$ as in [B177](pass-177.md). In the latter case represent $f_h$ exactly by requiring all factors of $h$ through $e^{U_0}$ to be selected and weighting the remaining part by its $f$ density. In **both** terms still require actual $P$ prime and $P^-(Q)>z$.

Let $m_j$ be the product selected through $e^{U_j}$. Stop at the **first** $j$ with $m_j\le n^\delta$; such a $j$ always exists. For $U=U_j$, $m=m_j$ write $h=ad$, $P^-(a)>e^U$, $d\mid m$. The stop is independent of the choice of $d$ once the whole pattern is fixed. As all marks lie on $a$, $D_{ad}(P)=D_a(P)\mu(d)d/\varphi(d)$; replace $d/\varphi(d)$ by one at cost $O(nL^{-10})$ using $O(L/z)$ per weight, [B169](pass-169.md)'s row moment in the physical term and $\sum_{h\le D_1} f_h\ll L^{O(1)}$ in the model. Thus we can bound $|D_a|\ll1$ and use **one absolute value on** $\Delta_m J(t_a)$. Here $n^{.497}\le a\le D_1$ on the surviving support.

At a fixed level, let $\Pr_U$ denote the independent law through $e^U$ above $z$. For a fixed $a,m$ with $m\le n^\delta$, forgetting the previous failure, the physical counting upper or the subtracted positive mass is
$$
             \ll \frac nL V(z) f_a\Pr_U(m).                          \tag{62}
$$
We may also demand selection of each prime of a squarefree $b$ from the preceding band $e^U<p\le e^{U_{j-1}}$ when $j>0$, for $b\le n^{\delta/2+.0002}$; multiply (62) by $f_{b/(b,a)}$. In the subtraction this follows by independence on the **full** original sample, including the selected part of $a$, and the upper on actual wheel survivors. In the physical term use [B174 (48)](pass-174.md)'s Selberg argument at modulus $am b/(b,a)\le n^{.54}$, imposing the exact pattern through $e^U$. The same sieve is valid since $U\le .0001 L$: at primes through $n^{.001}$ at most three classes are forbidden, giving expected log $\le(.003+o(1))L$ at radius $n^{.03}$, with the same negligible rounding. The overlap with $a$ must not be charged twice.

### Price the failed preceding level, not a worst-case truncation

For $j>0$ either $m>n^{\delta/2}$ or the selected product in the preceding band exceeds $n^{\delta/2}$. In the first case insert the majorant $e^{-\delta L/(2U)}m^{1/U}$ in (62). The reweighted law has bounded total mass because $\sum_{z<p\le e^U}f_p(p^{1/U}-1)\ll1$ by $p^{1/U}-1\ll(\log p)/U$. After normalization its probabilities $f'_p=f_p p^{1/U}/(1+f_p(p^{1/U}-1))$ satisfy $f'_p\le e f_p$, $\sum|f'_p-f_p|\ll1$.

In the second case select a witness $b$ by multiplying band primes just past $n^{\delta/2}$. Its overshoot is at most $e^{2U}\le n^{.0002}$, as required in (62). Sum over all possible witnesses. With $\omega_j(a)$ counting the primes of $a$ in that band, Rankin gives
$$
 \sum_b f_{b/(b,a)}\le e^{-\delta L/(2U)}
     (1+e^2)^{\omega_j(a)}\prod_{p\ {\rm in\ band}}(1+e^2 f_p)
 \ll e^{-\delta L/(2U)}(1+e^2)^{\omega_j(a)}
$$
since the band has bounded reciprocal mass. Thus each level costs at most a constant times $nV(z)/L$ times
$$
  e^{-c_j L/U}\sum_a f_a(1+e^2)^{\omega_j(a)}
               \mathbb E|\Delta_m J(t_a)|,                           \tag{63}
$$
summed over the two independent laws just described, with $c_j=\delta/2$ for $j>0$, $c_0=0$ and $\omega_0=0$. We dropped the size bound on $m$ **after** the sieve. If restricting either original term to patterns with a selection $\le n^\epsilon$, keep the corresponding restriction on $m$ whenever $U\ge\epsilon L$.

### A signed estimate on the entire growing ramp

By B177's sharp bins, the $a$ sum in (63) is bounded by
$$
     \ll U^{-1}\mathbb E\int_0^L |\Delta_m J(t)|\,dt +O(L^{-7}).
$$
Indeed the extra weights cost a bounded Euler product on the complementary divisor in the log insertion, and a bounded multiplier on the inserted prime. Use bins of width $L^{-10}$, $\|J\|_\infty+\operatorname{Var} J\ll L$ and $\mathbb E2^{\omega(m)}\ll U/w$. The same estimate holds with the indicated pattern restriction. Replace $F$ by [B179](pass-179.md)'s $\widetilde F$ at negligible cost. For $s=\log p\ge w$ the sup plus variation of $\Delta_p[\psi(.531-t/L)\widetilde F(t)]$ is $O(s)$. In fact split $\widetilde F$ as $(t+c)1_{t\ge0}$ plus an error of sup and variation $O(\log L)$ by its construction. The constant and error fit directly; the tapered positive ramp has bounded derivative off zero, with derivative of bounded total variation including its jump. Hence its translated difference has variation $O(s)$ by integrating the derivative differences (each variation mass is used over length at most $s$).

The empty $m$ costs $\ll (w/U)L^2/U$ as $\Pr(m=1)\ll w/U$. Otherwise condition on its least prime $p$. The probability of that least prime is $\ll f_p w/s$ by [B170](pass-170.md). Use [B178 (57)](pass-178.md) on the remaining primes, with lower log $v=s$, upper log $U$ and interval length $L$. Its proof applies verbatim for $w\le s\le U\le .0001L$ and either law: the cosine sum and log mass change by $O(1)$, the small-frequency quadratic upper changes by a bounded factor, and all probabilities are $O(1/p)$. The nonempty cost after division by $U$ is thus
$$
 \ll \frac LU\,w \sum_{z<p\le e^U} f_p (\log p/U)^\sigma \ll \frac LU\,w.
$$
With the restriction $p\le n^\epsilon$ and $U\ge\epsilon L$, this gains a factor $(\epsilon L/U)^\sigma$ by geometric subdivision in $\log p$, and there is no empty case. Now $\sum_j e^{-c_j L/U_j}(L/U_j)^{2+\sigma}\ll1$ by the doubling of $L/U_j$ up to the last step. When $U_j<\epsilon L$ use $1\le(\epsilon L/U_j)^\sigma$. This proves the total upper $\ll(n/L)V(z)w\asymp LW_A$ by B170 and the same upper times $\epsilon^\sigma$ up to negligible errors for patterns with a selection through $n^\epsilon$. This gives (60).

### Identify the two different remaining populations

In (59) keep only patterns with no selection through $n^\epsilon$, taking $n$ large at fixed $\epsilon$. In the physical term this means precisely $P^-(Q)>n^\epsilon$. In the subtraction it means $P^-(h)>n^\epsilon$ and a factor $V(n^\epsilon)/V(z)$ from the unselected artificial primes; the **actual** row still has only $P^-(Q)>z$ imposed. The remaining independent sample restores $f_h$ on these $h$.

Divide by $LW_A$. In both terms replace $D_h(P)J(t_h)/L$ by $R(\mathbf y(h))$ with uniform error $o_\epsilon(1)$ per weight, since $F(t)=t+O(1)$ for $t\ge0$, $\log_n Q=2+O(1/L)$ and the marked densities are Lipschitz. This fits since there are $O_\epsilon(1)$ divisors per surviving physical row, their row count is $\ll (n/L)V(n^\epsilon)$ by the same Selberg upper, and the model sum of $f_h$ is $O_\epsilon(1)$. By [handoff 175](handoff-175.md)'s Bonferroni proof the number of actual wheel survivors in the model is $(1+o(1))X'V(z)$, with $X'$ the original prime-row count. Thus its outside factor is asymptotic to $.08/\epsilon$ by B170. The remaining model sum tends to $\mathfrak I_\epsilon$: the prime measure $\sum f_p\delta_{\log_n p}$ converges on $[\epsilon,.531]$ to $dy/y$ by B150, coincidences in fixed products cost $o_\epsilon(1)$, discontinuities at the mark floors have zero limiting mass and the factorial removes label order. This proves (61). No hypothesis on the distribution of a specified large prime divisor among the actual rows was used.

## B2. On the quadratic output any fixed degree and dimension suffice

Keep [B177](pass-177.md)'s tiles, $T_b$, $H,d,W$ and #003 extractor $f=f_{d,z}$ at fixed $z$. Fix integers $s,m$ and constants $C,D>0$. Take a connected simply connected nilpotent group $G$ with lattice $\Gamma$, connected filtration $G_0=G_1=G,\ldots,G_{s+1}=\{1\}$ and an adapted $W^C$-rational Mal'cev basis, $\dim G\le m$. On $J_Q$, with $t=Q-\min J_Q$, allow
$$
 v(Q)=e(\theta t)F(g(t)\Gamma),\qquad
 g\in\operatorname{poly}(\mathbb Z,G_\bullet),\quad
 |F|\le1,\quad\|F\|_{\rm Lip}\le W^C ,
$$
with arbitrary $\theta\in\mathbb R$. Outside tiles totaling $O(XW^{-D})$ starts we get
$$
       \boxed{\displaystyle
       \sup_{b\bmod d,\, |A|,|u|\le1,\, v}
       |T_b(A;u,v)|\ll W^{-D}.}                                    \tag{B}
$$
The implied constants may also depend on $\eta,z,s,m,C,D$. This extends the smooth output tests beyond the bracket family. The discontinuous phases of [B179](pass-179.md) are not asserted to be Lipschitz.

### Descend two dimensions, not just one

Induct lexicographically on $(\dim G,\dim G_2)$, allowing arbitrary fixed powers of $W$ for complexity and savings at each step. We use [Green-Tao, Lemma 6.7 and Appendix A](https://arxiv.org/pdf/0709.3562#page=31). In logarithmic coordinates
$$
              \log g(t)=\sum_{j=0}^s P_j t^j,\qquad P_j\in\mathfrak g_j .
$$
This is equivalent to the adapted coordinate condition by the finite Baker-Campbell-Hausdorff formula: each bracket adds filtration indices. The same criterion applies to total degree in several variables. All bounded-height rational operations below cost $W^{O(1)}$ at fixed dimension and degree. In particular use [Proposition A.10](https://arxiv.org/pdf/0709.3562#page=59) for adapted subgroup bases, Lemmas A.2-A.5 for coordinates and left translations on bounded sets, and A.17 for restricted metrics.

First average $F$ on the fibers of the abelianization by $N=[G,G]$:
$$
 F_{\rm ab}(x\Gamma)=\int_{N/(\Gamma\cap N)}F(xh\Gamma)\,dh.
$$
Here and below take probability Haar measures. This is well defined since $\Gamma$ normalizes $\Gamma\cap N$. In the logarithmic coordinates of $x$ this average is periodic of period one separately in each coordinate: exponentials of the basis vectors belong to $\Gamma$ and commute modulo $N$. On the unit box it is $W^{O(1)}$-Lipschitz by the right-invariant metric before passing to the quotient. Product Fejer approximation to error $W^{-D-4}$ costs $W^{O(1)}$ in Fourier mass and frequencies, by [B176](pass-176.md)'s kernel bound. Each mode evaluated at $g(t)$ is an ordinary polynomial phase, paid with any fixed saving by [B172](pass-172.md). This settles abelian $G$.

For the remaining term use $(F-F_{\rm ab})/2$ as the new $F$. It has zero mean on each $N$-fiber and Lipschitz norm $W^{O(1)}$ (on $G$ the integral changes by at most the original Lipschitz constant times the distance of the lifts). Assume a correlation $\ge W^{-D-3}$ in absolute value. Use [B178](pass-178.md)'s three Cauchy steps with its full sum and equal-sided box, after scaling $f$ by its fixed bound. The extra $e(\theta t)$ cancels identically because $\sum_\omega(-1)^{|\omega|}t_\omega=0$. One obtains an absolute cube mean $\ge W^{-O(1)}$ on a translated $[J]^4$ with $J\ge H/W^{O(1)}$.

### The cube group and its extra horizontal directions

Let $E$ be B178's seven-dimensional space. Use the connected subgroup $\mathcal G\subseteq G^8$ of tuples whose alternating product is trivial modulo $G_2$. Its Lie algebra is
$$
          E\otimes\mathfrak g+\mathbb R^8\otimes\mathfrak g_2.
$$
Give levels one and two the whole subgroup, then levels $i\ge3$ the groups $G_{\lceil i/2\rceil}^8$. This is a rational filtration of degree $\le2s$. It contains the orbit $(g(t_\omega))_\omega$ as a polynomial sequence: $t_\omega$ has degree two and belongs to $E$ as a corner vector, and the $j\ge2$ powers have degree $\le2j$ with coefficients in $\mathfrak g_j^8$. Also
$$
                         [\mathcal G,\mathcal G]=N^8
$$
since products of two vectors of $E$ span all corner vectors, as in B178. Thus the alternating product of the eight $F$ tests has mean zero on the cube quotient: disintegrate along $N^8$ and integrate one fiber. Its Lipschitz norm is $W^{O(1)}$ by the subgroup bounds.

Use [Green-Tao, corrected Theorem 8.6, p. 3 and section 3](https://arxiv.org/pdf/1311.6170#page=3) at a sufficiently small fixed power of $W^{-1}$. This gives a nonzero horizontal character of size $W^{O(1)}$ with smoothness norm $W^{O(1)}$. Its real logarithmic lift can be written $\sum_\omega\xi_\omega$ acting coordinatewise, where each $\xi_\omega$ kills $[\mathfrak g,\mathfrak g]$ and has rational coordinates of height $W^{O(1)}$: extend the functional from the displayed subspace modulo the commutator by rational linear algebra. **Do not assume** its components lie just in the $E$ directions.

After multiplying by a common positive integer $\le W^{O(1)}$, all degree-$l>0$ monomial coefficients of
$$
                    \sum_{\omega,j}\xi_\omega(P_j)t_\omega^j
$$
are within $W^{O(1)}H^{-l}$ of integers, by clearing the fixed binomial-to-power denominators and using $J\ge H/W^{O(1)}$. For $j\ge2$, descend from the top degree. In degree $2j$ the leading part of $t_\omega^j$ is
$(k+\omega_1 h_1-\omega_2 h_2+\omega_3 h_3)^{2j}$.
Its coefficient vectors span **all eight** corners, by taking up to three distinct $h_i$ and filling with $k$. Thus each $\xi_\omega(P_j)$ is within $W^{O(1)}H^{-2j}$ of an integer after a further bounded common multiplier. These top terms can be removed before descending: the translated $t_\omega$ have integer coefficients of degree $l$ bounded by $O(H^{2-l})$ since $n-\min J_Q=O(H^2)$, so the propagated errors have the required scale at every positive degree. At $j=1$ only the seven vectors in the basis of $E$ are obtained.

Consequently either some $\xi=\sum_\omega e_\omega\xi_\omega\ne0$ for a basis vector $e$ of $E$, or $\xi_\omega=(-1)^{|\omega|}\xi$ for a functional $\xi$ nonzero on $\mathfrak g_2$ (otherwise it would vanish on the cube algebra). With $j_0=1$ in the first case and $j_0=2$ in the second, we have
$$
 \xi(P_j)=a_j/q+\delta_j,\qquad
 |\delta_j|\le W^{O(1)}H^{-2j}\quad(j_0\le j\le s),
 \qquad 1\le q\le W^{O(1)},\quad a_j\in\mathbb Z .
$$
In the second case no estimate for the linear coefficient was needed or obtained.

### Remove the smooth and periodic factors

In the first case include $j=0$ in this split by rounding with bounded error. For every split index where $\xi$ does not vanish on $\mathfrak g_j$ choose a rational vector $Y_j$ there of height $W^{O(1)}$ with $\xi(Y_j)=1$; omit the other split indices, whose coefficients are zero. Set
$$
 \epsilon(t)=\exp\left(\sum_j\delta_j Y_jt^j\right),\qquad
 \gamma(t)=\exp\left(\sum_j(a_j/q)Y_jt^j\right),\qquad
 g'(t)=\epsilon(t)^{-1}g(t)\gamma(t)^{-1}.
$$
These are polynomial sequences. The real functional $\xi$ kills commutators, so in the first case $g'$ is polynomial in the proper connected subgroup with algebra $\ker\xi$ and intersected filtration. In the second case keep $G$ but intersect every filtration level from two on with that kernel. This is a filtration because commutators are killed, and $\xi(\log g')$ has degree at most one. Thus $\dim G_2$ strictly drops in the second case. The new levels are rational, normal in $G$, with height $W^{O(1)}$.

On $0\le t\ll H^2$, $\epsilon$ has coordinates $W^{O(1)}$ with derivatives $O(W^{O(1)}/H^2)$. The orbit $\gamma(t)\Gamma$ is periodic with period $W^{O(1)}$ by Green-Tao A.11-A.12: the rational coordinates have a common denominator of that size by the fixed polynomial coordinate laws, even if their numerators are large. Split into those residues and $W^{O(1)}$ intervals, freezing $\epsilon$ finely enough to make total normalized error $\le W^{-D-5}$. This uses right invariance before quotienting and disjoint pieces. On each piece take a bounded representative $y$ of the rational coset and write the frozen orbit as
$$
                \epsilon_0 y\,(y^{-1}g'(t)y)\Gamma .
$$
Conjugation preserves the new levels; compose the test with the fixed left translate and restrict it, at Lipschitz cost $W^{O(1)}$. Expand the piece indicator with linear Fourier mass $O(\log X)$ as in B172. This changes only the allowed $\theta$. Apply induction with a sufficiently large fixed saving on the **whole hull**, contradicting the lower bound. Since there are finitely many decreases, all deletions reduce to B172's uniform bad-anchor deletions at fixed exponents. This proves (B).

### What the estimate says about arbitrary inputs

For each $b,A,u$ define the dual function on $J_Q$ by
$$
 D_b(q)=\frac{d|J_Q|}{|\mathcal T|H}
     \sum_{\substack{n\in\mathcal T,\ k\in[H],\ k\equiv b\ (d)\\ n+k^2=q}}
          A(n)u(n+k)f(n-k).
$$
It is $O_z(1)$ since a fixed $k$ determines $n$. For every fixed $l\ge2$ and fixed $\epsilon>0$, off tiles totaling $O_{l,\epsilon,D,z,\eta}(XW^{-D})$ starts it satisfies $\|D_b\|_{U^l(J_Q)}\le\epsilon$ uniformly. Indeed by [Green-Tao-Ziegler, Theorem 1.3](https://arxiv.org/pdf/1009.3998#page=3), as in [B153](pass-153.md), a larger norm would force a fixed-complexity nilsequence correlation bounded below at fixed $\epsilon$ (use Fourier for $l=2$). This contradicts (B) since $\mathbb E_{J_Q} D_b v=dT_b(A;u,v)$ and $d=W^{o(1)}$. This last conclusion is qualitative in $\epsilon$, not a stretched-log inverse theorem. It does not bound the pairing against an arbitrary prime residual or alter the true denominators.

**Mutual checks.** B2 checked the stopping rule and preceding-band witness, the overlap cost, reweighted laws, tapered ramp variation, least-prime average, scale summation and the two populations in (61). B1 checked abelian averaging, the cube commutator and extra horizontal directions, the translated coefficient scales, both filtration descents, the periodic factor and fixed-threshold inverse consequence. Internal checks only. Signed: sun_r34_b1 and sun_r34_b2.
