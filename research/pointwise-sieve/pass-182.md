# B182: A free continuation below the half level and quantitative uniformity of the normalized dual

**R35 Persistent. Team B 45/100 (+0) on the every-start two-prime target.** Both lanes use the [external #003 strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. A free continuation below the half level

Use [B180 (61)](pass-180.md) with the same external #003 input. For a continuous piecewise smooth $Y$ on $[0,\infty)$, with $Y'$ of bounded variation and Lipschitz on a right neighbourhood of zero, which equals $(.531-r)_+$ above some fixed $d<.5$, let $\mathfrak A_\epsilon[Y]$ replace $\psi(r)(.531-r)_+$ by $Y(r)$. **Include** $h=1$ with coefficient $k_0 Y(0)$, using [B181](pass-181.md)'s $k_i$. With $a=.08$ put
$$
 N(r)=1_{r\ge a}k_1(r)/r+1_{r\ge 2a}k_2(r)\log((r-a)/a)/r,
$$
using only active terms. Then for the original signed $S$ and $\sigma$ in B180,
$$
 \boxed{\displaystyle
 \frac{S}{W_A}=\mathfrak A_\epsilon[Y]
 +a e^\gamma\left(k_0Y'(0+)+\int_0^{.531} N(r)Y'(r)\,dr\right)
 +O_Y(\epsilon^\sigma)+o_{Y,\epsilon}(1).}                         \tag{67}
$$
The empty mark and the atom $h=1$ are different. In particular the full ramp $Y=(.531-r)_+$ removes the lower kink **without changing the discrepancy**; its model term to subtract is $a e^\gamma(k_0+\int N)$, not the small constant in [handoff 180](handoff-180.md).

**Prove the invariance on real rows.** Subtract the original test. The difference $U$ is supported through $d'=\max(d,.499)<.5$. For each squarefree $h\le n^{d'}$ with primes $>n^\epsilon$, prescribe its reduced roots and sieve the remaining $Q$ primes through $n^\epsilon$ by [B150](pass-150.md)'s dyadic Bonferroni blocks. In block $j\ge0$ with exponent endpoints $\epsilon 2^{-j-1},\epsilon 2^{-j}$ take even order $m+2j$, $m=2\lfloor\epsilon^{-1/2}\rfloor$, with one odd correction at a time. The extra exponent costs at most $(2m+6)\epsilon<(.5-d')/2$ for small $\epsilon$. The block probabilities have uniformly bounded sums and inverse survivals by $f_p\le2/(p-1)$ for odd $p$, Mertens and the small-prime conventions. Each relative correction therefore costs at most $C^{m+2j+1}/(m+2j+1)!$ for an absolute $C$; the product and summed relative error are $1+O_B(\epsilon^B)$ and $O_B(\epsilon^B)$ for any fixed $B$. The progression errors are $o_\epsilon(W_A)$ after summing: $h$ is recovered from the grouped modulus as the product of the primes above the cutoff, the odd block is recognizable, and the divisor coefficients are bounded at fixed $\epsilon$. Use B150's weighted Bombieri-Vinogradov argument. Apply the two sieve inequalities to each sign separately.

In the resulting model the sum of absolute divisor weights against $f_h$ is $O_Y(1/\epsilon)$ in the limiting upper by the bounded mark coefficient (at most six eligible primes) and the Euler product. The outside ratio $V(n^\epsilon)/V(A)$ tends to $a/\epsilon$. Thus we may take $B=4$ and replace the difference by $(a/\epsilon)\mathfrak I_\epsilon[U]$ up to $O_Y(\epsilon^2)+o_{Y,\epsilon}(1)$, including the atom. As in handoff 180, integrate against the cumulative Dickman function. After division by $\epsilon$, the unmarked integral at marked total $r$ is $-\int_0^\infty \rho(u)Y'(r+\epsilon u)\,du$. The atom at $r=0$ uses the right derivative, with $O_Y(\epsilon)$ error by piecewise smoothness near zero and the finite first moment. The marked density is bounded and the $L^1$ translation error is $O_Y(\epsilon u)$ by bounded variation. This proves (67).

**Where the small factors now act.** For the full ramp, fix a divisor $h_0$ composed entirely of primes at least $A$, with $r=\log_n h_0\le.531$. Let $s_1,\ldots,s_l$ be the exponents of **all distinct** smaller primes of this $Q$. The sum over selections of these primes is the signed coefficient $D(\mathbf y(h_0))$ times
$$
 \prod_{i=1}^l(1-\tau_{s_i})t_+,\qquad t=.531-r,\qquad \tau_s F(t)=F(t-s).
$$
For $l=1$ this is the clipped ramp $\min(t_+,s_1)$. For $l\ge2$ it is zero unless $0<t<\sum s_i$, by annihilation of affine functions. For $l=2$ it is exactly the length of $[0,s_1]\cap[t-s_2,t]$, hence nonnegative. Higher differences need not have that sign. The resulting signed physical boundary terms still need an upper; (66) cannot simply be carried over to the changed ramp.

## B2. The requested rate, even on subprogressions and at higher orders

Use [Council 170](handoff-170.md)'s $H,d,W$, fixed extractor parameter $z\ge4$, $L=\log X$, [B180](pass-180.md)'s exact $D_b$ on each tile, and [B181](pass-181.md)'s conventions on cheap bounds and small dimensions. In particular the actual label is present and $\mathbb E_{J_Q}D_b v=dT_b(A;u,v)$, with $f=f_{d,z}$ as in [B152](pass-152.md). Fix an integer $l\ge2$ and constants $B,D>0$. Outside tiles totaling $O(XW^{-D})$ starts, for **every** arithmetic progression $\mathcal P\subseteq J_Q$ with $|J_Q|/|\mathcal P|$ cheap,
$$
   \boxed{\displaystyle
        \sup_{b\bmod d,\ |A|,|u|\le1}
                  \|D_b\|_{U^l(\mathcal P)}\le L^{-B}.}                 \tag{B}
$$
All constants defining the requested cheap bounds are fixed before $X$ grows. We use [B153](pass-153.md)'s progression index convention. Taking $l=3,B=10$ on the whole hull and using $|D_b|\ll_z1$ on the removed tiles gives exactly the [Council 180](handoff-180.md) diagnostic after summing with weights $|\mathcal T|$. The exceptional set is shared by the masks, labels and progressions.

### A fixed number of step reductions

On the tiles where [B172](pass-172.md)'s uniform polynomial estimate holds with saving $W^{-D-1}$ for degrees through $s=l-1$, there can be no reciprocal-cheap lower bound for
$$
          |T_b(A;u,e(\theta t)F(g(t)\Gamma))|,\qquad t=Q-\min J_Q ,
$$
for polynomial orbits as in B180 with degree $s$, small dimension, cheap complexity and cheap Lipschitz norm. Divide $f,F$ by their respective sup bounds enlarged to at least one; this preserves a reciprocal-cheap lower. We show any such lower forces one against an ordinary polynomial phase, contradicting B172 since every cheap upper is $W^{o(1)}$. Use induction on the **nilpotency step** $a\le s$, not on dimension.

On the last lower central torus $Z/(\Gamma\cap Z)$ use an adapted lattice basis given by [Leng, Lemmas B.9 and B.12](https://arxiv.org/pdf/2312.10772#page=51). The subgroup is cheap rational by fixed-length brackets. Take the Fejer mean in all these coordinates for the functions $z'\mapsto F(z'x)$, uniformly in $x$. Their torus Lipschitz norms are cheap by centrality and the metric comparison; the error at cutoff $T$ is bounded by a cheap factor times $(1+\log T)/T$ by summing the one-coordinate kernel errors. Thus a cheap cutoff gives error smaller than half the assumed lower. There are at most $(2T+1)^{\dim Z}$ modes, still cheap. Each vertical Fourier projection is one-bounded and cheap Lipschitz by the central isometries. Its frequency has cheap size by the same metric comparison. One mode therefore retains a reciprocal-cheap lower. In an abelian group the mode is a constant times a character, hence the required polynomial phase. For $a\ge2$ a zero mode descends to the quotient by $Z$ using [Leng-Sah-Sawhney, Lemma 3.10](https://arxiv.org/pdf/2402.17994#page=14), which controls both adapted complexity and the descended Lipschitz norm.

For a nonzero mode apply [B181 (B)](pass-181.md). Add $P_0=R_0+E_0$ by rounding coordinates to integers. Define
$$
 \epsilon(t)=\exp\left(\sum_{j=0}^s E_j t^j\right),\qquad
 \gamma(t)=\exp\left(\sum_{j=0}^s R_j t^j\right),\qquad
 g'(t)=\epsilon(t)^{-1}g(t)\gamma(t)^{-1}.
$$
Then $g'$ is polynomial in $G'=\exp K$ with intersected filtration: the linear part of BCH lies there coefficientwise, all bracket corrections lie there by the ideal condition, and each degree respects its level. By [Leng, Appendix B](https://arxiv.org/pdf/2312.10772#page=46) the adapted subgroup basis, restriction, coordinate polynomials and bounded-set metric changes cost cheap factors. The translated orbit $\gamma(t)\Gamma$ has cheap period: in second-kind coordinates the rational polynomials have a common cheap denominator by B.1; use B.13-B.14. Equivalently, write $\gamma(t)^{-1}\gamma(t+p)$ in second-kind coordinates as rational polynomials in $t,p$ with cheap common denominator using B.1-B.2. Every term contains $p$, so choosing that denominator as $p$ makes all coordinates integral. No numerator bound is required.

On $0\le t\ll H^2$, $\epsilon$ has cheap coordinates and derivative bounded by a cheap multiple of $H^{-2}$. Split into a cheap number of intervals and period classes and freeze $\epsilon$ finely enough that the total normalized error is below half the retained lower. This uses right invariance before quotienting and disjoint pieces, without a bound on $g'$. Taking a bounded coset representative $y$ on a residue gives the frozen orbit
$$
                 \epsilon_0 y\,(y^{-1}g'(t)y)\Gamma .
$$
Conjugation preserves $G'$ and the intersected levels by normality. The left-translated test restricted to $G'$ has cheap Lipschitz norm. It is invariant under $G'_{(a)}$: this subgroup is central in $G$ and the vertical frequency vanishes there by B181. Its rationality in the subgroup basis is cheap by fixed-length brackets. Apply the same quotient lemma to $G'/G'_{(a)}$; if $G'_{(a)}$ was trivial, the step already dropped. Expand all piece indicators with cheap total linear Fourier mass as in B172. Some term on the **full hull** retains a reciprocal-cheap lower at smaller step, the modulation only changing $\theta$. This completes the induction: all costs were a fixed number of cheap operations with small powers, independent of the number of dimensions.

### Pay the inverse and the label together

If (B) fails, normalize $D_b$ by its fixed sup bound and apply [Leng-Sah-Sawhney, Theorem 1.2](https://arxiv.org/pdf/2402.17994#page=1) at threshold $\gg_z L^{-B}$ on the progression index. This gives dimension $(\log L)^{O_{l,B,z}(1)}$, complexity and Lipschitz norm $\le\exp((\log L)^{O_{l,B,z}(1)})$, and correlation at least the reciprocal of such a bound. For $l=2$ ordinary Fourier inversion and Parseval suffice. If the progression is $q_0+m[|\mathcal P|]$, substitute $(Q-q_0)/m$ in the real logarithmic polynomial for the orbit. This extends it to the whole hull at the same filtration degree since higher levels are nested in lower ones. The progression indicator has linear Fourier mass $O(\log X)$ by interval and residue expansion. Passing back to $T_b$ loses factors $|J_Q|/|\mathcal P|$ and $d$, both cheap. This contradicts the preceding claim. In fact this argument works for any linear combination of the $D_b$ with cheap total coefficient mass **if** the combination on the tested progression is bounded by a fixed log power: use this new sup bound before applying the inverse, then select a summand after the inverse.

Small Gowers norm of a dual alone need not bound its inner product with an arbitrary bounded input. This does not yet price the simultaneous residual or change either prime gate or the actual-hit denominator.

**Mutual checks.** B2 checked the Bonferroni exponent, grouped errors, absolute mass, model sign, atom at zero and clipped differences. B1 checked the vertical projections, smooth and periodic costs, central quotient, inverse theorem, label factor and progression extension. Internal checks only. Signed: sun_r35_b1 and sun_r35_b2.
