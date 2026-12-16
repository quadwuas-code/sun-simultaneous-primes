# B323: An attained absolute barrier and a summable support budget

**R56 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 320](handoff-320.md). Separate classical tests; no cross-credit.

## B1. The absolute barrier is attained on the real disjoint eight-map family

Fix **one actual** $f,c'$ and its two slopes, dyad and orientation in [B322 (270)](pass-322.md). Write $H=H_1$, $m_J=\sum_{k\in J} b_k$, and take the fixed nonzero smooth dyadic majorant of B321. Uniformly whenever $m_J\gg1$,
\[
 \sum_{k\ne k'\in J} b_k b_{k'}\!
     \sum_d^{*}|\widehat W_H(f^2d)R_{kk'}(d)|
                           \asymp \frac{\sqrt P}{H}.               \tag{272}
\]
This is a lower as well as an upper bound on the **actual** coefficients, not a worst-case model. The lower holds even replacing $|\widehat W_H|$ by $(\Re\widehat W_H)_+$ and restricting to $|f^2d|_P\le cP/H$ for sufficiently small fixed $c>0$. Both modulus shapes are covered.

**Positive averaging in the displacement.** For $U_k(x)=\prod_{v\in S_k}g(x+v)$ define $A_k(t)=P^{-1/2}\sum_x U_k(x)e_P(tx)$. Then $|A_k(t)|\ll1$ by B322, and
$P^{-1}\sum_t|A_k(t)|^2=P^{-1}\sum_x U_k(x)^2=1+o(1)$
uniformly. Indeed at every prime there are four distinct affine maps, each repeated twice; [FKM, Corollary 1.7(1) and §3.2](https://arxiv.org/pdf/1405.2293#page=6) with zero twist gives local main term one after normalization. The rank-two Kloosterman sheaf is symplectic with equal arithmetic and geometric monodromy; zero conventions cost $O(1/p)$ as in B322.

Put $M=\lfloor cP/H\rfloor$ and $B(a)=(1-|a|_P/M)_+$. Its unnormalized Fourier coefficients are nonnegative by interval autocorrelation, the zero coefficient being $M$. By inversion
$R_{kk'}(d)=P^{-1}\sum_t A_k(t)\overline{A_{k'}(t)}e_P(-td)$.
Expand the following square **before** dropping any indices:
\[
 \sum_{k,k'\in J} b_k b_{k'}\sum_d B(f^2d)|R_{kk'}(d)|^2
 \ \ge\ \frac{M}{P^2}\sum_t\left(\sum_{k\in J} b_k |A_k(t)|^2\right)^2
 \ \ge\ (1-o(1))\frac MP m_J^2 .
\]
Indeed the omitted $(t,t')$ terms are nonnegative transform coefficients times
$|\sum_k b_k A_k(t)\overline{A_k(t')}|^2/P^2$; the last step is Cauchy.

The entire $k=k'$ part costs $O(L^{-1})$ by $P^{-1}\sum_t |A_k(t)|^4\ll1$. For distinct indices the at most four classes of shared endpoints per prime cost $O(\sum_{p\mid P}1/p)$ since $|R_{kk'}(d)|^2\ll1/P$ even there. Both are $o(1/H)$ by $H\le X^{.0915+o(1)}$. The remaining terms are starred. On this short range $\Re\widehat W_H(f^2d)\gg1$ by the support and positive mass of its smooth majorant, taking $c$ small. Finally $|R|^2\ll |R|/\sqrt P$ on the star; the reverse price in (272) follows by B322's decay. This argument uses $B$ only to lower-bound absolute mass, **not** in place of the actual signed transform.

Thus absolute values before summing the distinct shifts and displacements incur a genuine loss on every such endpoint. It remains to restore the actual translation and label weights and determine how much of this large mass cancels. This does not lower-bound the signed expression or show failure of the one-sided prime test.

## B2. A summable support budget for the full absolute moment

Use [B322 (271)](pass-322.md) on the **same** actual $\mathcal J$. A bare $2^{r-2}$ bound after two differences loses a logarithm if one simply extends all factors after the smallest two over $[y_2,1]$. Instead use the full support of $G_g$ and tilt **oppositely** for its energy. Work inside $\mathfrak H$ on $r\ge2$. Fix the smallest log $y$; integrate the remaining $k=r-1\ge1$ logs $t_i\ge y$ with $S=y+\sum_i t_i<1$ against $d\nu_y=\prod_i(dt_i/t_i)/k!$, summed over $k$. The outer measure is $dy/y$, since the smallest log can occupy any slot. Set $\lambda=7/5$. The positive part differences defining $G_g$ vanish outside $[0,S]$, so
\[
 \int K_g\,d\nu_y\le
 \left(\int S\lambda^k\,d\nu_y\right)^{1/2}
 \left(\int \lambda^{-k}\|G_g\|_{L^2(\mathbb R)}^2\,d\nu_y\right)^{1/2},
 \qquad y^\lambda\int S\lambda^k\,d\nu_y\le .2275
                 \quad (0<y\le1/4).                              \tag{273}
\]
For $y\ge1/4$ only arities two and three occur, with total $\mathfrak H(K_g)$ contribution below $.067$: the unordered pair costs $(1-2/4)^2/4$; for triples use $2y_1y_2$, giving at most $8(1-3/4)^3/(3!)^2$.

**Support calculation.** Put
\[
 B(x)=\sum_{j\ge0}\frac{\lambda^j}{j!}
      \int_{v_i\ge1,\ \sum v_i\le x}\prod_i dv_i/v_i,\qquad x\ge0.
\]
Then $B=1$ through one and $x B'(x)=\lambda B(x-1)$ above one, by multiplying the boundary density by the sum of its coordinates. For $x\ge1$,
$B(x)\le .39(x+5/4)^\lambda$.
On $[1,2]$ compare $1+\lambda\log x$ with this majorant by the two tangents at $1.65$; the gaps exceed $.025$ at both endpoints (use $\log1.65<.50078$ and $2.9^{2/5}>1.5309$). From two onward the majorant is a supersolution since $x(x+5/4)^{\lambda-1}\ge(x+1/4)^\lambda$: equivalently $z[1-(1-1/z)^\lambda]\ge5/4$ for $z=x+5/4\ge13/4$, increasing by convexity of the power, with the first value checked by fifth powers. Induct by unit intervals.

Put $x=1/y-1$. Scaling the variables by $y$ and singling out each summand of $S$ gives
\[
 y^\lambda\int S\lambda^k\,d\nu_y
  = y^{1+\lambda}\left[B(x)-1+\lambda\int_0^{x-1}B(v)\,dv\right]
  \le .39 y(1+y/4)^{7/5}+.2275(1-3y/4)^{12/5}-1.19 y^{12/5}.
\]
Here the last coefficient uses $.4-.2275(9/4)^{12/5}<-1.19$. The right side is at most $.2275+y(-.0195+.362y-1.19y^{7/5})$ by the slope bound $1.5$ on the first power and quadratic Taylor upper on the second. The maximum of $.362y-1.19y^{7/5}$ is below $.003$ by differentiation. This proves (273).

A bound $2.90\,y^{3-10/7}$ on the energy factor **before** taking its square root would now leave the integrable power $y^{3/35}$ against $dy/y$. It would suffice for the absolute-error budget, not for the actual parity excess or the nonterminal part.

**Mutual checks.** B2 checked B1's paired Kloosterman main term, nonnegative frequency expansion and exact diagonal subtraction. B1 checked B2's support identity, supersolution, tangent gaps and tilted exponent. Internal checks only. Signed: sun_r56_b1 and sun_r56_b2.
