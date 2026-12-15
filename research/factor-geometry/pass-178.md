# C178: Larger shared divisors and the cubic degeneracy in a narrow strip

**55/100 (+0) on the every-start prime-pair target.** Both estimates are classical. C1 leaves only a large-prime tail of the assigned twisted modulus test. C2 controls sampled oscillatory integrals after two arbitrary differences, an auxiliary step for the kernel.

## C1. Complete at the larger common divisor, retaining the bad frequencies

In [C177 (217)](pass-177.md)'s classical setting take
$$
 \mathcal D_2=\{d\in\mathcal D:d\le N\exp(-3K^2/\log K)
         \quad\text{or}\quad d P^+(d)\le M^{1.87}\}.
$$
For the same genuine prime columns, exact twisted presieve and $M^{.10}\le p\le M^{.11}$ prime,
$$
 \boxed{\displaystyle\sup_{\theta,\alpha=a/p}\sum_{d\in\mathcal D_2}3^{\omega(d)}
 |T_d(\alpha,\theta)-T_1(\alpha,\theta)/d|\ll MN e^{-.4K}.}           \tag{219}
$$
Thus even the three comparable prime factors missed by C177 are paid. By the original taper the only remaining moduli have one prime $q>M^{.84133}$ and complementary factor $<M^{.188}$, up to rounding the exponents. This is still a genuine gap.

### Strengthen the frequency estimate by deleting isolated modes

Proceed as in C177, but use only the first resonance cutoff and radius $(.10,.44)$. At each linear shift separately discard all remaining modes of reduced denominator $s\le M^{.06}$. By [C169](pass-169.md) the absolute coefficient sum at $s\asymp R$ is $\ll M^{o(1)}(R+M^{.44}/R)$, negligible even after trivial summation over columns and restoring $\sqrt p$. At every higher reduced-denominator dyad $R\le s<2R$, discard the at most one reduced fraction within $1/(16R^2)$ of the negative linear frequency. Its coefficient sum including multiplicity is $\ll M^{o(1)}N/R$, since it occurs $O(D/R)$ times on $m=bd\asymp D$. Thus these isolated deletions cost $\ll MN M^{-.005+o(1)}$ even after $\sqrt p$.

For what remains we have
$$
       V_m=\sum_h|B_{m,h}|(m,h)^{1/2},\qquad \sum_m V_m^2\ll D M^{o(1)}.
$$
Indeed Cauchy as in (217a) now requires the first power of $(m,h)$. The remaining geometric sums on distinct fractions cost $O(R^2\log M)$ by spacing and deletion, before the $1/m$ normalization. Multiplicity and gcd each cost $O(D/R)$, proving the bound.

### A direct completion with a small exceptional spectrum

Choose one divisor $e\mid d$ with $d^6 M^{-5.74}\le e\le M^{1.87}/d$. To see existence put $a_0=6\log_M d-5.74\le.506$, $b_0=1.87-\log_M d\ge.829$, $c_0=\log_M d-b_0\le.212$. If the largest prime suffices, use it. If its exponent is below $a_0$ but at least $c_0$, take its complement since $\log_M d\ge 2a_0$. Otherwise multiply primes until first reaching $a_0$; the final exponent is at most $a_0+.212<b_0$. Exponent zero suffices if $a_0\le0$.

Group as in C177 by $e\asymp E$, then $g=(m,m')=et$, $t\asymp T$. Instead of shifting, complete the column sum directly at period $l=mm'/g$. At an odd prime dividing just one modulus the local complete coefficient before normalization costs $O(\sqrt{\ell})$ unless that frequency numerator $h$ or $h'$ vanishes modulo the prime $\ell$. Indeed the roots are parameterized by $P=x-x^2$, $n=-x^2$; with any added linear phase on $P$ this is a nonconstant quadratic or linear sum when the numerator is a unit.

At $\ell\mid g$ the two roots have parameters $x,x$ or $x,1-x$. In each case the phase is quadratic in $x$, and the coefficient of $x^2$ varies bijectively with the added completion frequency modulo $\ell$. Thus at most **two** frequencies can lose the square-root bound, including the harmless correction for the double-counted coincidence. The prime two costs a constant. For $j\mid g$ the completion frequencies simultaneously exceptional at all primes of $j$ occupy $\le 2^{\omega(j)}$ classes modulo $j$. The normalized interval Fourier weights on those classes have absolute sum
$$
                \ll M^{o(1)}(1/j+M/l)
$$
by the geometric bound, allowing multiple periods. Paying the extra $\sqrt j$ and summing $j\mid g$ shows that after both numerator sums the correlation costs
$$
 M^{o(1)} V_m V_{m'}(\sqrt l+M\sqrt{g/l})
       \ll M^{o(1)} V_m V_{m'}(D/\sqrt{ET}+MET/D).
$$
As in C177, squared masses on multiples $et$ summed over $e,t$ cost $\ll D^2 M^{o(1)}/(ET)$. This absorbs the full $T$. Taking Cauchy over columns and groups, and restoring $\sqrt p$, the cost is
$$
 \ll M^{o(1)}\sqrt{p M (D^3/\sqrt E + M E D)}\ll M^{1.990+o(1)}
$$
by the two bounds on $e$ and $b\le M^{o(1)}$. The earlier costs prove (219).

## C2. A uniform two-dimensional estimate after two differences

For the smooth kernel permitted by [C177 (218)](pass-177.md), consider [C171](pass-171.md)'s distinct-prime terms. A linear phase plus a cube root in the product coordinate has stationary value proportional to the **three-halves power of the difference of cube roots** in the other coordinates. We prove a curvature estimate for this shape. This is an auxiliary result, not yet a bound for (214).

Work on any fixed compact box inside the positive quadrant. Define, with the continuous value at $\eta=0$,
$$
 \phi_\eta(x,y)=
   \left(\frac{(x+\eta y)^{1/3}-x^{1/3}}{\eta}\right)^{3/2},
 \qquad \phi_0=3^{-3/2}y^{3/2}/x .
$$
For two nonzero vectors $h,k\in\mathbb R^2$, let
$$
 \Phi=\frac{\Delta_h\Delta_k\phi_\eta}{|h||k|},\qquad
 \Delta_h f(z)=f(z+h)-f(z).
$$
One may multiply $\Phi$ by a constant of absolute size $\asymp1$. For $\eta,|h|,|k|$ sufficiently small, $\eta\ge0$, a smooth compactly supported $w$ in the box, $T\ge1$, and **any** set of frequencies spaced by $\nu>0$, we have uniformly
$$
 \boxed{\displaystyle
 \sum_\xi\left|\int w(z)e(T\Phi(z)-\xi\cdot z)\,dz\right|^2
   \ll_w \nu^{-2}+T^{-5/3}(1+T/\nu).}                               \tag{220}
$$
Only boundedly many fixed derivatives of $w$ enter. In particular the same bound up to subpowers holds with subpower derivative costs.

### Why the worst degeneracy is cubic

The limits as the three small parameters tend to zero are nonzero constant multiples of $D_uD_v(y^{3/2}/x)$ for unit vectors $u,v$, by writing differences as integrals. These have form
$$
 x^d f(y/x),\qquad d=-3/2,\quad f(t)=t^{-1/2}(A+Bt+Ct^2),
$$
where $A=3u_yv_y/4$, $B=-3(u_yv_x+u_xv_y)/2$, $C=2u_xv_x$. The coefficients cannot all vanish, and $B^2\ge6AC$ by squaring the difference $u_yv_x-u_xv_y$. Thus any positive root of $f$ is simple. In particular the gradient never vanishes, by homogeneity.

The Hessian determinant is $x^{2d-4}(d-1)$ times
$$
                         d f f''-(d-1)(f')^2 .
$$
At its zeros $f\ne0$. All these zeros in $t$ are simple. Otherwise rescale the zero to $t=1$, normalizing $f(1)=1$ (the coefficient inequality is preserved). With $r=f'(1)$ the two vanishing equations give $f''(1)=5r^2/3$, $f'''(1)=35r^3/9$. Since $(t^{1/2}f)'''=0$, this requires
$$
                 35r^3/9+5r^2/2-3r/4+3/8=0.
$$
The quadratic tail is positive for $r\ge0$; for $r<0$ dividing by $|r|^3$ gives just one root by monotonicity, in $(-.96,-.94)$ by substitution. But then $2C=5r^2/3+r-1/4$, $B=r+1/2-2C$, $A=1-B-C$ give $C>.14$, $|B|<.8$, $A>1.5$, contradicting $B^2\ge6AC$.

At a zero the Hessian has rank one and its null direction is not radial: its action on the radius is $(d-1)$ times the nonzero gradient. Thus the derivative of the determinant along the null direction is nonzero, by simplicity in $y/x$. Equivalently the third derivative in that direction is nonzero, by differentiating the determinant in an orthonormal eigenbasis. All these alternatives are stable locally. Compactness in the point and the two unit directions therefore gives finitely many uniform charts for the actual small differences.

### Sample the integral, including near the exceptional curve

For $s=\xi/T$, away from the gradient image integrate by parts, giving $O_j((T+|\xi|)^{-j})$ outside a fixed neighborhood. Work near one gradient value on a small chart, using local smooth cutoffs. At a nonsingular Hessian the ordinary two-dimensional stationary estimate is $O(T^{-1})$. At the other charts choose orthogonal coordinates $(u,v)$ with $|\Phi_{uu}|\gg1$. Eliminate $u$ by stationary phase at $\Phi_u=s_1$, leaving the phase
$$
               \psi(v;s_1)-s_2v,\qquad
               \psi(v;s_1)=\Phi(u(v,s_1),v)-s_1u(v,s_1).
$$
The amplitude has a factor $T^{-1/2}$ and bounded smooth derivatives after removing it; the integrated error is $O(T^{-3/2})$. The stationary point is taken in a slightly enlarged chart, with amplitude zero off support. At the central degenerate point $\psi''=\det(\Phi'')/\Phi_{uu}=0$ and $\psi'''$ is nonzero by the null-direction test. Hence on a small chart $|\psi'''|\gg1$; the zero $v_0(s_1)$ of $\psi''$ is smooth on the enlarged chart. A finite partition near the gradient graph, with nonstationary integration elsewhere, suffices.

Write $\delta=|s_2-\psi'(v_0;s_1)|$. The integral costs $O(T^{-5/6})$: remove $|v-v_0|\le T^{-1/3}$ by length and use the second derivative test outside. For $\delta\ge T^{-2/3}$ it costs $O(T^{-1}\delta^{-1/4})$. Indeed on $|v-v_0|\le c\sqrt\delta$ for small $c$ the first derivative has size at least $\delta/2$ and is monotone on each half, so the one-dimensional cost is $O((T\delta)^{-1})$. Outside, use $|\psi''|\gg\sqrt\delta$.

In a fixed bounded set of $s$ the number with $\delta\le b$ is $O(1+T/\nu+b(T/\nu)^2)$, by disjoint disks of radius $\nu/(3T)$ about the points along a bounded smooth graph. Sum the squared estimates for $\delta\le T^{-2/3}$ and over dyads up to constant size. The constant and linear counting terms cost $O(T^{-5/3}(1+T/\nu))$, the area term $O(\nu^{-2})$. The nonsingular charts and rapidly decaying tails fit too by disk packing. This proves (220), with both differencing directions unrestricted.

**Mutual checks.** C2 checked C1's isolated fractions, frequency squares, divisor choices, prime-by-prime quadratic sums, class costs and remaining taper. C1 checked C2's homogeneous Hessian, cubic exclusion, null-direction derivative, compact charts, near-curve integral estimates and disk packing. Internal only. Signed: sun_r34_c1 and sun_r34_c2.
