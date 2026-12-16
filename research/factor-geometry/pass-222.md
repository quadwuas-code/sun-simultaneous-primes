# C222: Two-scale incidence covers and a smooth third-grid count

**R43 Persistent. 55/100 (+0) on every-start prime pairs.** C1 controls reference costs and actual prime mass at different resolutions. C2 keeps the two earlier masks in the final inverse term. Both arguments are classical. Neither proves the every-start statement.

## C1. Two smoothing scales, with the finer one chosen after the covering number

In [C221](pass-221.md)'s setting fix any real polynomial $P$ with $|P|\le1$ on $[0,1]$ and any $\eta>0$. Use the average $\langle\cdot\rangle$ over uniform cells and $y$ with [C207](pass-207.md)'s subprobability $\pi$. In each cell there is a list of bounded size of comparators $U_i=SG_{y_i}$, drawn from the **same cell** with one fine convolution $S$ on the dyad, and an assignment $i=i(I,y)$ such that, for sufficiently small fixed $\kappa$ and large $X$,
$$
 \boxed{\begin{aligned}
  \frac1{J_T}\sum_I \sum_i\int U_i\,d\mu_I&\le\eta,\\
  \left\langle\int G_y P(U_i)^2\,d\nu\right\rangle
     &\le\sup_{0\le t\le1}tP(t)^2+\eta .
 \end{aligned}}                                                    \tag{308}
$$
The bounds are uniform for arbitrary terminal spreads. The second line concerns the **reference**, not yet an actual hit comparison. Each $U_i$ is a sum of bounded functions at the very terminal moduli used by row-band $y_i$.

### Buy one small jump

Write $A(t)=P(t)^2$, $C=1+\sup_{[0,1]}|A'|$, and choose $0<\epsilon<\min(1,\eta/(10C))$. Start with any smoothing $S_0$ from (306). Construct $m=\lceil4/\epsilon^2\rceil$ further smoothings successively. Given $S_j$, take a uniform cover number $N_j\ge1$ for sup-norm diameter $\epsilon$ from (306). Use $\omega\le\eta/(4N_j)$ for $S_{j+1}$ and require, for $U=S_jG_y$,
$$
 \|S_{j+1}U-U\|_\infty\le\epsilon^2/8,\qquad
 \|S_{j+1}A(U)-A(U)\|_\infty\le\epsilon^2/8 .
$$
There are only boundedly many potential Fourier terms with bounded coefficients to preserve at each stage. Their number and degrees, and all $N_j$, can be bounded in advance independently of $X$, using the fixed product bounds rather than the actual number of distinct characters. Choose $\kappa$ after this finite ladder.

The multipliers of $S_j$ lie in $[0,1]$: expansion of the product kernel in (306) has nonnegative coefficients, even if characters coincide, and its integral is normalized. Thus $\langle G_y,U\rangle_\nu\ge\|U\|_2^2$ in the real inner product. Put $V=S_{j+1}G_y$. Symmetry gives
$$
 \|V-U\|_2^2\le \|V\|_2^2-\|U\|_2^2+\epsilon^2/4 .
$$
Sum and average. Since all energies lie in $[0,1]$, some single $j$ on the dyad gives $\langle\|V-U\|_2^2\rangle\le\epsilon^2$.

### Representatives without charging a separate fine cover

Partition the $U$ in each cell as above, choosing in each group a row-band $y_i$ minimizing $\|V-U\|_2$. Use its **fine** $V$ as $U_i$. Then $\langle\|U_i-U\|_2\rangle\le 2\epsilon$ by the group diameter, minimality and Cauchy. The first line of (308) follows from (306) with $N_j(\kappa+\omega+o(1))$, since we needed only the **coarse** cover number. For the second replace $A(U_i)$ by $A(U)$ at averaged cost $\le 2C\epsilon$. By symmetry and the approximate preservation of $A(U)$, replace $G_y$ in the pairing by $V$ at cost $\le\epsilon^2/8$, then by $U$ at cost $\le\epsilon$. This proves (308). No cardinality control on the branches of the original trees has entered.

## C2. A smooth three-grid estimate that pays the inverse on a smaller set

In [C220](pass-220.md)'s notation suppose that the twice-differenced phase $TF$ on an enlarged box of side comparable to $R_0$ satisfies $\|\nabla^i F\|\ll_i M_* m^{-2(i-2)}$ for $i\ge2$, with $1\le M_*\le m^{-5}$ and $R_0=c_*m^3$. Take $Z=\sqrt{TM_*}$, $V=Z/T$, $v_*=V/R_0$, $\theta=Z/L\le1$, $\theta_d=Z/L_d\le1$. Use the polynomial approximants of C220, now through three derivatives, and the two fixed well-conditioned short lattice directions per plane. Write $E$ for the region where the planar minor has magnitude $\ge\lambda/M_*$ and some three-minor using both planar rows and columns and one cofactor row and column has magnitude $\ge\lambda$, with $0<\lambda\le1$ bounded below by a fixed inverse power.

On $E$ the fraction of the original volume passing the gradient grid tests costs, up to $X^{O(\nu)}$ for arbitrarily small fixed $\nu>0$,
$$
 \boxed{\displaystyle
 \theta^2\theta_d+
 v_*\left(\frac{\theta\theta_d}{K}+\frac{\theta_d M_*^2}{\lambda}\right)
 +v_*\frac{M_*^5}{\lambda^2}
       \left(\theta^2+v_*\frac{M_*^2}{\lambda}\right) .}             \tag{309}
$$
Here we require a planar pivot of magnitude $\ge K$ everywhere on the enlarged boxes, $1\ll K\ll M_*$ (the choice may vary). Adjusting the two determinant thresholds by absolute constants is harmless.

### Keep two masks in the last integration by parts

Use a smooth majorant on each Taylor box, equal to one there and supported in its double, with first derivatives $O(X^\nu/R_0)$. For each possible third row and column multiply by smooth cutoffs in the two determinants divided by their thresholds, equal to one above the thresholds in absolute value and zero below half. These have derivative $O(M_*^3/(\lambda R_0))$ since the Hessian entries cost $O(M_*)$ and their first derivatives $O(M_*/R_0)$. Taylor approximation to arbitrarily high fixed accuracy is available on the doubled boxes, using C220's derivative argument. Use the periodic grid majorants of [C221 (307)](pass-221.md) throughout.

First remove the mean of the third majorant. That mean times the two-grid bound of C221 gives the first two terms of (309), partitioning the widened determinant regions according to a large planar pivot. For the mean-zero remainder, the last column of the inverse three-by-three Jacobian has size $O(M_*^2/\lambda)$ and derivatives $O(M_*^5/(\lambda^2 R_0))$ by differentiating the inverse. As in C221 it annihilates both earlier masks. Integrate by parts on the whole doubled box, extending the field times the smooth cutoffs by zero. The primitive costs $O(X^\nu V)$; crucially there is no boundary term and the differentiated field contributes only where the two earlier masks are nonzero and the planar minor is $\gg\lambda/M_*$. This volume costs $\ll\theta^2+v_*M_*^2/\lambda$ up to the allowed losses by C221's two-grid argument with slightly enlarged grid tolerances. This proves the last term of (309). Summing the small boxes costs only their bounded overlap and the stated scale losses.

### A smaller Hessian price near a radial first shift

For C220's rounded first direction $r$ near the current $w$ we may take $M_*=m^{-3}$ provided the total displacement and limiting parameter error obey $H m^{-3}/L+\epsilon\ll m^4$. Indeed for the homogeneous limit $Q_0$, each entry of $\nabla^i D_h Q_0$ costs $O_i(m^{1-2i})$ by [C216](pass-216.md), with $h$ a unit second direction. A further $w$ derivative in the frozen direction $w$ at the current point multiplies it by a bounded degree by separate homogeneity. The remaining part $r-w$ costs $O_i(m^3 m^{-1-2i})$, which fits. At a displaced point use its own radial direction and the same estimate. The change of parameters from the limiting phase costs $O_i(\epsilon m^{-3-2i})$ by [C209](pass-209.md)'s implicit derivative interpolation with one parameter derivative. Averaging over the difference parallelogram proves the required $O_i(m^{1-2i})$ bound. Hence the improved scale $Z$ is available before testing the three-minor. Small-minor losses, parameter margins and the return to the original signed energy remain to be checked.

**Mutual checks.** C2 checked the kernel multipliers, adjoint preservation, telescoping and representative budgets. C1 checked the smooth determinant cutoffs, inverse derivative, surviving masks and radial scale. Internal only. Signed: sun_r43_c1 and sun_r43_c2.
