# B228: Local conductor projections and a reflected-slot dual

**R44 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B227](pass-227.md). Both arguments are classical, with separate notation. No Dirichlet strip is used.

## B1. Pay sparse local character menus, leaving the complementary factor free

In [B227](pass-227.md)'s classical $\mathcal M_B,W$ scope let $q\mid d$, $c=d/q$. On the unit $q$ coordinate choose any set $J$ of multiplicative characters, possibly depending on $r,d,q$, such that
$$
             \mathcal L=\sum_{\chi\in J}\operatorname{cond}(\chi)^{2/3}
                       \le q X^{-.0068}R^{4/3}.
$$
Project $G_B$ onto $J$ there, with **all characters modulo $c$ free**. Even summing these projections over $q\mid d$ with moving subpower scalar coefficients, the resulting $G'$ satisfies
$$
        \boxed{\displaystyle\sum_{r,d,x}^* |G'(x)|^4
                    \ll W X^{-.0001}.}                              \tag{118}
$$
For instance one can take $\lfloor q^{1/3}X^{-.0068}R^{4/3}\rfloor$ arbitrary local characters. Taking only the principal character and using divisor inversion pays an arbitrary union of **whole** global conductor classes $b\mid d$ with $d/b\ge X^{.0068}R^{-4/3}$: projection onto conductor dividing $e\mid b$ just takes $q=d/e$. These particular classes may be removed by the fourth-norm triangle. A sum of overlapping arbitrary menu projections is not asserted to be their union. This alternative starts with the uncut unit fourth moment, not B227's four-label mask.

### Separate one CRT factor before taking absolute values

Write $x=(z,y)$ on the unit groups of $c,q$, respectively. The $\chi(y)$ coefficient is
$$
   \frac{\tau_q(\bar\chi)}{\varphi(q)}\chi(\bar c)\,
   H_\chi(z\bar q),\qquad
   H_\chi(w)=\sum_{t,n,a}\beta_t u_{n,f,a}\chi(ta)e_c(taw),
$$
where each inverse is in its own modulus, with the evident trivial convention at one. This uses the exact unit average; at the principal character the numerator is $\mu(q)$. By [B218](pass-218.md), $|\tau_q(\bar\chi)|=\sqrt{\operatorname{cond}(\chi)}$. At fixed $z$ the normalized fourth mean in $y$ is bounded by the cube of the sum of absolute coefficients to power $4/3$, as in B218. Summing over $z$ and using the triangle inequality in $\ell^3$ gives for one menu the unnormalized bound
$$
        X^{o(1)} q^{-3}\mathcal L^3
                 \max_{\chi\in J}\sum_z^* |H_\chi(z)|^4 .
$$
The empty menu costs zero. The maximizing character is now allowed to move with the block, not with $z$.

For $q\asymp Q$ put $C=D/Q$. At fixed $r,q$ apply [B224 (114)](pass-224.md) at modulus $c\asymp C$ to these choices. Root lifts to $rd$ cost subpowers; the projected coefficients may move, and the nonzero eliminant controls choices of $c$, also when $c=1$. Summing over $r,q$ gives $\ll T(sB)^2(C+(sB)^2)X^{o(1)}$ for the maxima in total. Since $C\ll X^{.6851}$ and $(sB)^2\ll X^{.7054}$, multiplying by $q^{-3}\mathcal L^3\le X^{-.0204}R^4$ suffices; the divisor and dyadic sums cost subpowers. This leaves the unrestricted primitive bulk open.

## B2. Two offset copies remove the moving-curvature test from the dual

Here is an alternative to estimating [B226](pass-226.md)'s classical fourth moment. Fix $H\ge2$, $Y=H^2$, a consecutive row tile $\mathcal T$ of length $Y$ and one-bounded complex inputs $A,u,f,V$ supported respectively on $\mathcal T$, $\mathcal T+[1,H]$, $\mathcal T-[1,H]$, $J_Q=\mathcal T+[0,Y]$; extend by zero. Put
$$
 \delta=\left|\frac1{YH}\sum_{n\in\mathbb Z,\ k\in[H]}
                A(n)u(n+k)f(n-k)V(n+k^2)\right|,\qquad
 \eta=\frac1Y\sup_{\theta\in\mathbb R}\left|\sum_x V(x)e(\theta x)\right|,
$$
and replace the reflected input by the following one-bounded dual on its original hull, and form the output dual:
$$
 f_*(m)=\overline{\mathbb E_{l\in[H]}
      A(m+l)u(m+2l)V(m+l+l^2)},\qquad
 D(x)=\mathbb E_{k\in[H]}
      A(x-k^2)u(x-k^2+k)f_*(x-k^2-k).
$$
For some absolute $\sigma>0$,
$$
 \boxed{\displaystyle
 \frac1Y\sum_x D(x)V(x)\ \ge\ \delta^2/2,\qquad
 \frac1Y\sup_{\gamma\in\mathbb R}\left|\sum_x D(x)e(\gamma x)\right|
       \ll (\log(2H))(\eta+H^{-1})^\sigma.}                          \tag{B}
$$
The first expression is real by construction: it equals $Y^{-1}\sum_m|f_*(m)|^2$; the original reflected hull has size at most $2Y$, so use Cauchy.

### Fix the offset difference, not the frequency

In the second test open both duals and put $j=k-l$, $n=m+l$, $P=n+l$, $Q=n+l^2$. The translated row and slots are $n+j,P+2j,Q+j+j^2+2jl$. Thus the normalized transform at $\gamma$ is exactly
$$
 \frac1{YH^2}\sum_{|j|<H} e(\gamma(j+j^2))
 \sum_{\substack{n\in\mathbb Z\\ l\in[H]\cap([H]-j)}}
  A(n+j)\overline{A(n)}u(P+2j)\overline{u(P)}
       e(2\gamma j(P-n))\overline{V(Q)}e(\gamma Q).
$$
The phase outside $Q$ separates between $n,P$. For each fixed $j$ expand the offset interval modulo $4H$ at $O(\log(2H))$ Fourier mass; each modulation also splits since $l=P-n$. Now sum over all positive $l$: the supports in $n,Q$ already force $l<2H$, so the cutoff is exact.

After a common translation all three inputs are supported in $[N]$ with $N\asymp Y$. Apply [Peluse and Prendiville, Theorem 1.2](https://arxiv.org/pdf/2003.04122#page=2) to this ordinary nonlinear Roth sum. A lower $\rho N^{3/2}$ implies $N\ll\rho^{-O(1)}$ or a Fourier coefficient of its last input of magnitude $\gg\rho^{O(1)}N$. Even at a shifted major arc this coefficient is at most $Y\eta$ by conjugation and translation. Hence each sum is $\ll YH(\eta+H^{-1})^\sigma$ after decreasing $\sigma$ if necessary. There are fewer than $2H$ differences, canceled by the extra averaging factor. No counting of curvatures, chunks or frequencies is needed.

A common offset interval and class in the original test can be peeled off **before** the substitution with logarithmic Fourier mass and $k=(n+k)-n$. The full $[H]$ average in both duals is then unchanged. This is only a Fourier bound on the new dual, not yet a bound for $\delta$. It neither controls [B226](pass-226.md)'s unrestricted moment nor by itself proves a prime estimate.

**Mutual checks.** B2 checked the CRT coefficient, local character budget, moving maximum and remaining-modulus count. B1 checked the dual supports, Cauchy lower, translated phases, offset cutoff and nonlinear Roth hypotheses. Internal review only. Signed: sun_r44_b1 and sun_r44_b2.
