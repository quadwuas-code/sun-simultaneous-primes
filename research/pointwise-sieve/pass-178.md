# B178: A tilted terminal estimate and a horizontal test on the quadratic output

**R34 Persistent. Team B 45/100 (+0) on the every-start prime-pair target.** B1 uses the [external #003 strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. B2's detector is purely harmonic. Notation is separate.

## B1. A tilted square pays the requested stretched terminal

In [B177 (53)](pass-177.md), at $\eta=.03$ we get on **every sufficiently large start**
$$
 \boxed{\displaystyle |\mathcal R(z,T)|\ll n L^{-1.002}=o(LW_A).}       \tag{56}
$$
This uses [B170](pass-170.md)'s $LW_A\gg n/(L(\log L)^2)$ at $A=n^{.08}$. Together with [B176 (52)](pass-176.md) it meets the B1 [Council 175](handoff-175.md) test, with the exact signed second sum, all marks, true prime rows and sharp cutoffs. It does not bound the first sum. We develop a version of A1's tilt from that handoff allowing the integration interval to depend on the pattern.

### An interval-uniform first-moment lemma

For $(\log L)^2\le v\le w$, let $M$ select primes in $(e^v,e^U]$ independently with probabilities $f_p$ and put $H_0=U/v$, $b=1/\sqrt2$, $\sigma=(3-2\sqrt2)/2$. Take any right-continuous function $F$ of bounded variation, zero sufficiently far left and constant sufficiently far right, $B_F=\|F\|_\infty+\operatorname{Var} F$. Write $\Delta_M F(t)=\sum_{d\mid M}\mu(d)F(t-\log d)$. Then
$$
 \boxed{\displaystyle
 \frac1U\mathbb E\sup_{|J|=Z}\int_J|\Delta_M F(t)|\,dt
 \ll B_F\left[(Z/U)^{1/2}H_0^{-\sigma}+(Z/U)H_0^{-1}\right].}       \tag{57}
$$
The supremum is over all intervals of length $Z$. For $M=1$ this costs the second term since $P_0=\Pr(M=1)\asymp H_0^{-1}$ by B170. Otherwise $\Delta_M F$ has compact support. Use [B175](pass-175.md)'s derivative and Plancherel calculation with the weight $b^{\omega(M)}$ to obtain
$$
 \mathbb E\,1_{M>1} b^{\omega(M)}\int_{\mathbb R}|\Delta_M F|^2
 \ll B_F^2\int_0^\infty(\mathcal P_b(\tau)-P_0)\frac{d\tau}{\tau^2},
 \quad \mathcal P_b(\tau)=\prod_{e^v<p\le e^U}
   \big(1+f_p(2b-1-2b\cos(\tau\log p))\big).
$$
The subtraction is essential. Below $1/U$ the difference is $\ll P_0(\tau U)^2$ by factoring out $P_0$ and using $\sum_{p\le Y} f_p\log^2p\ll U^2$. From $1/U$ to $L^{10}$ the cosine-sum estimate in B175 applies uniformly with lower endpoint $e^v$, by the same #003 character and zeta estimates; hence
$$
 \mathcal P_b(\tau)\ll H_0^{2b-1}\min(1,(\tau v)^{2b}).
$$
Thereafter the trivial product costs $O(H_0^{4b-1})$. The integral therefore costs $O(v+vH_0^{2b-1}+L^{-10}H_0^{4b-1})\ll UH_0^{2b-2}$ since $2b>1$. On each nonempty pattern bound every interval integral by $\sqrt Z$ times the full $L^2$ norm. Cauchy in the patterns now costs the square root of the tilted square times $\big(\mathbb E b^{-\omega(M)}\big)^{1/2}\ll H_0^{(1/b-1)/2}$. The combined exponent is $(2b+1/b-3)/2=-\sigma$, giving (57). No separate support estimate is necessary.

### First application

Take $v=w$, $M=m$, $F(t)=G(e^t,g)$ at fixed $g$. By B177 (55) and B170 starting at $\exp((\log L)^2)$,
$$
 \mathbb E_g B_F\ll(1+\log T)\prod_{p\le z}(1+f_p)
                   \ll w^2(\log L)^{O(1)}.
$$
Drop the pattern restriction in (53) for this nonnegative bound. Since $Z/U\ll\log L$, $w=L^{.03}$ and $U=L^{.7575}$, the exponent on $L$ relative to $n/L$ is at most $.06-.7275\sigma<-.0024$ before log-log losses. This proves (56). The $w^2$ cost is from this particular variation estimate, not a lower bound.

## B2. A large bracket output forces a tile-scale relation

Use [B168](pass-168.md)'s $T_b$ but temporarily allow **any** one-bounded $A,u,f$ in the $n,P,M$ slots. Put $t=Q-Q_0$ with $Q_0=\min J_Q$, and for fixed $r\ge1$ take
$$
 v(Q)=e\left(B(t)+\sum_{j=1}^r(\alpha_jt+\gamma_j)
                                     \lfloor\beta_jt+\delta_j\rfloor\right),
                 \qquad \deg B\le s
$$
on the whole hull. Here $s$ is fixed and all real coefficients are unrestricted. If $|T_b(A;u,v)|\ge W^{-F}$ for fixed $F>0$, then
$$
 \boxed{\displaystyle 0<|(\mathbf a,\mathbf b)|\le W^{O(1)},\qquad
       \|\mathbf a\cdot\boldsymbol\alpha+\mathbf b\cdot\boldsymbol\beta\|
                     _{\mathbb R/\mathbb Z}\le W^{O(1)}/H^2}       \tag{B}
$$
for some integer vectors $\mathbf a,\mathbf b$. Constants may depend on $r,s,F$. The ordinary phase can be present at **any** fixed degree. This is a necessary relation, not yet the estimate for resonant outputs.

### Keep the full cube sum, not a sum of absolute values

Select a row chunk of length between $H$ and $2H$ with at least the same normalized lower. Expand the label, absorbing a maximizing linear phase into $A,u$ via $k=P-n$. As in [B172](pass-172.md) use three successive Cauchy steps along the directions
$$
                  (0,1),\quad(1,-1),\quad(1,1)
$$
preserving $n,P,M$ respectively. At each step apply Cauchy over **previous shifts and fibers together**, dropping the bounded factor fixed along the fiber. There are $O(H^j)$ such choices at step $j$; expanding the square gives the next full cube sum, with shifts $|h_j|\le H$ and all corners in the original rectangle. Thus the eighth power of the original sum is bounded by $O(H^{4+4+3})$ times this final sum, which is
$$
 \sum_{n,k,h_1,h_2,h_3}\prod_{\omega\in\{0,1\}^3}
       \mathcal C^{|\omega|}v(Q_\omega)\gg H^5W^{-8F},
 \quad
 Q_\omega=n+\omega_2h_2+\omega_3h_3+
           (k+\omega_1 h_1-\omega_2 h_2+\omega_3 h_3)^2 .
$$
Here $\mathcal C$ is conjugation. Fix $n$ retaining a real part $\gg H^4W^{-8F}$. In the four remaining coordinates use equal-sided integer boxes of side $N=\lfloor H W^{-8F-5}\rfloor$. The boxes meeting a boundary hyperplane of the corner conditions cost $O(N H^3)$ points by fixing three coordinates with a nonzero coefficient on the fourth. Therefore some complete box has absolute mean $\gg W^{-8F}$.

### The central directions survive the one cube relation

Let $E\subset\mathbb R^8$ be the space of corner vectors with zero alternating sum. It has basis $1,\omega_i,\omega_i\omega_j$ for $i<j$ (all three linear and all three mixed terms). Use a group with $u_j,v_j\in E$ for $1\le j\le r$, $z\in\mathbb R^8$, with componentwise addition except that the central law adds $\sum_j u_j v'_j$ coordinatewise. Take the integer lattice on the right. Its commutator space is **all** $\mathbb R^8$ in the center: products of two basis vectors span also $\omega_1\omega_2\omega_3$. Thus horizontal characters see only $u_j,v_j$. This is a fixed rational nilmanifold: the indicated basis of $E$ has integer coordinates and integral inverse on the integer vectors there by Boolean inversion. Taking the horizontal directions first and the eight central ones last gives rational adapted coordinates.

Put $t_\omega=Q_\omega-Q_0$ and evaluate
$$
        u_j=-\alpha_j t-\gamma_j,\qquad v_j=\beta_j t+\delta_j,
                   \qquad z=B(t)
$$
coordinatewise. The horizontal coordinates belong to $E$. On translating the complete box to $[N]^4$ this is a polynomial orbit: put the entire group in filtration levels one and two, then the center through degree $\max(4,2s)$, then the identity. Horizontal coordinates have degree at most two, central coordinates and products of horizontals at most $\max(4,2s)$, as required in the adapted coordinates.

The cube test is the alternating product of $e(z_\omega-\sum_j u_{j,\omega}\lfloor v_{j,\omega}\rfloor)$, invariant by the right lattice. If the orbit were $\lambda$-equidistributed in Lipschitz tests, its absolute mean would be $O_r(\epsilon+\lambda/\epsilon)$: cut off every $v_{j,\omega}$ within $\epsilon$ of an integer, linearly interpolating to one by $2\epsilon$. The trimmed test is $O_r(1/\epsilon)$-Lipschitz as in [B176](pass-176.md) and has Haar mean zero by central translation in a **single** corner. Each boundary count is controlled by a Lipschitz majorant of mean $O(\epsilon)$ and norm $O(1/\epsilon)$ since every corner projection of $E$ onto that circle is surjective. This handles even exact seams. Taking $\epsilon=W^{-8F-2}$, $\lambda=\epsilon^2$ contradicts the box lower.

Use [Green-Tao, corrected Theorem 8.6, p. 3 and section 3](https://arxiv.org/pdf/1311.6170#page=3) in the **equal-sides** case. There is a nonzero horizontal character of size $W^{O(1)}$ with smoothness norm $W^{O(1)}$ on that box. The coefficient vectors of the quadratic binomial monomials in $t$ include $\pm2$ times the entire displayed basis of $E$, from $k^2,kh_i,h_i h_j$, unchanged by translation. At least one such vector gives a nonzero tuple of character evaluations on the separate horizontal copies of $E$. Those evaluations are integers of size $W^{O(1)}$; taking the corresponding quadratic coefficient yields (B) since $N^{-2}\le W^{O(1)}H^{-2}$. No equidistribution assertion was made for the unconstrained eight-fold product group.

**Mutual checks.** B2 checked the tilted square, empty pattern, moving interval supremum, frequency ranges and final exponent. B1 checked the full cube, equal-sided box, rational subgroup and commutator, seam estimates and horizontal coefficients against the corrected theorem. Internal checks only. Signed: sun_r34_b1 and sun_r34_b2.
