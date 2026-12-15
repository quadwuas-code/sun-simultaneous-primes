# A153: The full added Gaussian band and local counts at square-root offsets

## A1. A second orthogonality on crowded lines

Use the original [A150 (1)](pass-150.md) test and the [150 council](handoff-150.md)'s entire band $\mathfrak V_D$ with $Z_D<q\le Y^{.24}$ and radius $Y^{-.988}$. We obtain
$$
 \boxed{\displaystyle
    \sup_D\mathcal T_D(f_{\mathfrak V_D})\ll Y^{-.0001},\qquad
    \sum_D\mathcal T_D(f_{\mathfrak V_D})^4=o(\log Y).}                   \tag{1}
$$
The A1 council test is met internally. The input may be any $f$ supported in $I$ with $\sum|f|^2\le Y$, hence in particular [A139](pass-139.md)'s signed orders two through five at $.08325$ centered against the $.042$ population. This is still a **rational-band** result, not the whole spectrum.

By [A152](pass-152.md) take only $Z'_D<q\le Y^{.24}$, splitting into clipped dyads $q\asymp Q$, so $Y^{.214}\ll Q\le Y^{.24}$. Keep $Z_D,Z'_D$ defined on the old tiles. For the **proof** now use coarser tiles, of scaled side $\delta=Y^{-.0063}$. Write $S\le T$ below for the resulting physical sides $\delta\sqrt D,\delta\sqrt{Y/D}$ in increasing order. Thus
$$
 ST=Y^{.4874},\qquad S\gg Y^{.1137},\qquad T\ge Y^{.2437}.
$$
We will need a frozen operator price below $Y^{-.0029}$ before allowing the real argument to vary.

### Concentration on rational scalar orbits

Use A152's modified functions $J_q$, $H_q$ and $t=t_4t_5t_6$ and A151's additive coefficients $c_q(h)$ of $H_q$. For any character of the scalar units $U_q=(\mathbb Z/q)^\times$, let $\Pi$ denote its projection for the action $z\mapsto\lambda z$, $\lambda\in U_q$. Then
$$
       \|\Pi J_q\|_2^2\ll_\eta q^{-1/2+\eta}\|g_q\|_2^2.                 \tag{1a}
$$
Indeed the mask on $J_q$ commutes with this action, so it suffices to test $g_q(x+r^2)$. The $x$-frequency $m$ after projection must be a unit and its coefficient is
$$
   \frac1{\varphi(q)}\sum_{\lambda\in U_q}
             \overline{\chi(\lambda)}\,\widehat g_q(m/\lambda)
                              e(m\lambda r^2/q).
$$
Replacing the $r$ square mean by the uniform mean in $r^2$ costs at most $q^{1/2+o(1)}$. At $p^j$ there are at most $p^{\lfloor j/2\rfloor}$ roots of zero; a nonzero square of valuation $2s<j$ admits at most $4p^s$ roots by removing $p^s$ from the variable and counting unit square roots. Now use orthogonality and sum over the $\varphi(q)$ choices of $m$. The same projection bound holds on the additive transform with **counting** measure by Parseval, as scalar action becomes the inverse action there.

Suppose $S\ge Q$. For any $h_0$ with reduced common denominator $q$, its scalar orbit satisfies
$$
 \sum_{\lambda\in U_q}|c_q(\lambda h_0)|^2
 \ll_\eta Q^{-3/2+\eta}(N(h_0),q)\|g_q\|_2^2 .                         \tag{1b}
$$
Indeed write $\widehat J_q$ for the normalized additive coefficients on the complete plane. The left-side vector is a linear combination of $\lambda\mapsto\widehat J_q(\lambda u)$, with coefficients $w_u$ obtained by grouping $x_a/S$ at $u=M_a^{-1}h_0$ for unit $a$, using [A151](pass-151.md)'s transpose matrix. Each $u$ occurs at most $O((S/Q)^2(N(h_0),q))$ times. To see this, $M_a$ acts by multiplication by $\bar a$; hence the congruence $\bar a u=h_0$ has at most $(N(u),q)$ solutions modulo $q$ by Smith form (product of the invariant factors is $N(u)$) and $(N(u),q)=(N(h_0),q)$. Thus $\sum|w_u|^2\ll Q^{-2}(N(h_0),q)$. Apply scalar character Parseval in $\lambda$, then Cauchy in $u$ for each projection. The result is at most
$$
 \varphi(q)\sum_u|w_u|^2\ \max_\Pi\sum_u|\Pi\widehat J_q(u)|^2 ,
$$
since the projections of the weight vector onto matching scalar characters are orthogonal (equivalently use Bessel after normalizing each nonzero projected coefficient vector). This proves (1b); it does not assume that $h_0$ is a Gaussian unit.

For the thinned shortest length $\ell_h$ computed modulo $q/t$ in A152 it follows that for $R\ge1$
$$
 \sum_{\ell_h\le R}|c_q(h)|^2
       \ll_\eta Q^{-3/2+\eta} t^3 R^4\|g_q\|_2^2 \quad(S\ge Q).          \tag{1c}
$$
For each possible nonzero $v$ of length $\le R$ with $v=\lambda h\bmod q/t$, let $d=(v_1,v_2,q/t)=(\lambda,q/t)$. Then $h$ is a unit scalar multiple of $v/d$ modulo $q/(td)$, and units lift to $U_q$. This covers $h$ by orbits of at most $(td)^2$ lifts of $v/d$; only reduced lifts matter. On each such orbit $(N(h),q)\le td\,N(v/d)\le t R^2/d$. Sum (1b) over lifts and over $O((R/d)^2)$ possible $v$ for each $d\mid q/t$. The resulting divisor loss fits (1c).

### A uniform frozen estimate on the coarser tiles

Use [A152 (1a)](pass-152.md), with its $\sqrt M E^{1/2}\ll Q^{.2}$, $ME^2/U\ll1$ and also $ME/\sqrt U\ll U^{-.1}$ by inspecting the three exponents. Here $U\asymp t$. The changed tile size replaces $Y^{.00625}$ in $B_4$ by $Y^{.00315}$, since the product square now has side $O(S^2Y^{.0063})$. Up to $Y^{o(1)}$, the first two **squared** prices after the $M$ cost are bounded respectively by
$$
 \begin{split}
 M B_4^2&\ll [Q^{-.05}(Y^{.00315}+\sqrt Q/S)]^2\ll Y^{-.0114},\\
 M Q^3 B_2^2/(UT^2)&\ll (Q/T+Q^2/(ST))^2\ll Y^{-.0074}.
 \end{split}
$$
The last price is $\ll U^{-.1}(Q/T+Q^2/(ST))$. If $U\ge Y^{.027}$ or $Q/T\le Y^{-.0064}$ this is $\ll Y^{-.0064}$. Otherwise $T<Y^{.2464}$ and $S>Y^{.241}\ge Q$. In this case return to the neighbor count $Q^2/(tT\ell_h)$ **before** A151's shortest-length sum. For $\ell_h>R=Y^{.003}$ the cost is
$$
  \ll M Q^2 B_2^2/(U T R)\ll Q/(TR)\le Y^{-.0067}
$$
by Parseval. For $\ell_h\le R$ use (1c); it gives
$$
 \ll Y^{o(1)} M Q^{1/2}U^2 R^4/T
 \ll Y^{.12+2.25(.027)+.012-.2437+o(1)}
$$
since $M\le U^{1/4}$. Thus, after all groupings, the operator norm divided by $ST$ of the frozen matrix
$$
  \sum_q 1_{(N(a),q)=1} J_q(ab)
$$
is at most $Y^{-.0032+o(1)}(\sum_q\|g_q\|_2^2)^{1/2}$. The extra factor in (1a) is used only when the short vertex already fills a complete period up to bounded constants.

### Pay real phases at their mixed scale

In [A066](pass-066.md)'s scaled product coordinates $uv=x+iy=ab/\sqrt Y$, set $s=y^2+x/\sqrt Y=P(ab)/Y$. The box is given by the three intervals on $x,y,s$. Taper **inside** each at the old width $Y^{-.0125}$: for instance shrink each interval by twice the width at both ends, then convolve with a nonnegative smooth integral-one kernel supported within this width. By [A148](pass-148.md) and A152, inserting these tapers and the two unit restrictions costs $O(Y^{-.00025+o(1)})$ in normalized Hilbert-Schmidt norm (matrix norm divided by $\sqrt Y$). The changed matrix has normalized Hilbert-Schmidt norm $\ll Y^{o(1)}$. Keep every pair of coarse tiles meeting the product support; throughout each, $|u|$ and $y$ stay bounded away from zero.

Fourier invert the three tapers, truncating each at $Y^{.01255}$. Their transform $\ell^1$ (integral) costs are $O(\log Y)$ each and the tails are negligible to arbitrary power by the smooth kernel, even against the $O(QY^{.006})$ bound on the sum of absolute arc amplitudes in A149. Split the **real** frequency variable $v'$ of [A143](pass-143.md)'s $g_{q,s}$, $|v'|\le Y^{.012}$, into $O(Y^{.0058})$ intervals of length at most $Y^{.0062}$. For each interval $J$ remove its central modulation $e(v'_J s)$, leaving a vector $G_J(s)$ in the direct sum over $q$. Thus
$$
 W_J(s)=\sum_{j=0}^{9999}\delta^{2j}\|G_J^{(j)}(s)\|^2,\qquad
                     \sum_J\int W_J(s)\,ds\ll1
$$
by disjointness and Plancherel, since $\delta Y^{.0062}=Y^{-.0001}$. As in [A149 (1a)](pass-149.md) choose a minimum point of $W_J(s)$ on each retained tile pair, writing $s_0$ for its argument there. Then
$$
     \sum_J\sum_{\rm blocks}\delta^4 W_J(s_0)\ll1.
$$
This uses the product change of variables on the **whole** coarse block, not a lower volume estimate for its intersection with the box.

For fixed taper frequencies and fixed $J$, the remaining phase is $e(\Phi(u,v))$, where $\Phi$ is a linear combination of $x,y,s$ with coefficients $O(Y^{.01255})$, including the central modulation. At the block's chosen point $(u_0,v_0)$ separate off
$$
     \Phi(u,v_0)+\Phi(u_0,v)-\Phi(u_0,v_0)
$$
as diagonal unitary multipliers. The difference is a polynomial whose monomials in rescaled tile coordinates all involve both vertices, with coefficients $O(Y^{.01255}\delta^2)=O(Y^{-.00005})$. Expand its exponential through degree $19999$ in that difference, and $G_J(s)$ through degree $9999$ in $s-s_0$. The resulting fixed vectors $\delta^j G_J^{(j)}(s_0)$ of norm $\le\sqrt{W_J(s_0)}$ still have primitive additive support. All scalar polynomials are bounded sums of separated bounded factors on the block. The two remainders cost $O(Y^{-1})$ times the sum of absolute arc amplitudes there by the real exponential Taylor estimate, giving negligible errors even after summing over $J$.

The normalized block operator price is consequently
$$
        \ll Y^{-.0032+o(1)}\delta^2\sqrt{W_J(s_0)}
$$
apart from those errors. Sum squares over blocks for each $J$ as in A149; then Cauchy in $J$ costs at most $Y^{.0029}$ up to constants. Integrate the taper transforms. The normalized operator price is $Y^{-.0003+o(1)}$. Interpolation with Hilbert-Schmidt, adding back the physical errors and multiplying by $(\log Y)^2$ give (1) after the dyad sum.

For the actual signed input the triangle inequality and A150 yield
$$
 \sum_D\widetilde B_D
   =\sum_D\mathcal T_D(f_{\mathfrak W^c})^4+o(\log Y),\qquad
 \mathfrak W=\bigcup_{q\le Y^{.24}}\ \bigcup_{a\bmod q}^{*}
          \{\xi:\|\xi-a/q\|\le Y^{-.988}\}.
$$
The length of $\mathfrak W$ is $O(Y^{-.508})$. The required estimate for the right side has **not** been obtained. No conclusion on every square follows even from a positive aggregate box count.

## A2. Keep the same detector group in both zero counts

The separate multipliers of [A151 (2)](pass-151.md) would charge $(30/13)(.5+.375)>2$ at $K=\sqrt X,\ N=X^{5/8+o(1)}$. The costliest global and local polynomial lengths cannot align. We use this to reach the square-root offset scale on every interval above $5/8$ **without** using GRH or a fixed zero-free half-plane.

### A paired estimate, not an improvement to the global density theorem

Take $T=X^\alpha$ with $.49<\alpha<.51$, $U=T^{3/4}$. Use the zeros of one primitive character of conductor $\le\exp(L^{.2})$ including zeta, in $|\Im\rho|\le T$ with $\Re\rho\ge1-a$, fixed $.00004\le a\le.49$. For every fixed $\delta>0$ there is a partition into $O_\delta(L^{O(1)})$ groups $\mathcal G$ such that
$$
 \boxed{\displaystyle
  \#\mathcal G\ \max_{|J|=U}\#\{\rho\in\mathcal G:\Im\rho\in J\}
       \ll_{a,\delta} T^{(207/52)a}X^\delta .}                          \tag{2}
$$
Here $L=\log X$. We do **not** claim this product for the unpartitioned set. In the localized mean square of [A017 (4)](pass-017.md) first use Cauchy over groups, then integrate for each group separately. Both factors of that estimate then concern its own group; the extra polylogarithms are harmless.

Use A151's detector on the full height with smoothing length $\sqrt T$ and mollifier $X^\kappa$ for sufficiently small $\kappa$ depending on $\delta$. Give the $O(L^3)$ small ordinates a separate group. For shifted-integral detections the global fourth moment there gives the total price $T^{2a}$, suppressing arbitrarily small $X$ powers throughout. The local count of **all** zeros by A151 (2) costs $U^{30a/13}=T^{45a/26}$, sufficient.

For each series detection choose one global dyadic block $P$ and one Fourier perturbation as in A151. If $P>T^{1/3}$ square it; otherwise take the least power reaching $T^{2/3}$. The power is $O_\kappa(1)$ since $P\gg X^\kappa$. Assign each zero to a resulting dyadic block of length $B=T^w$ with
$$
            2/3-o(1)\le w\le1+o(1).
$$
After divisor normalization, the **same** polynomial takes values of magnitude $\ge B^{1-a}X^{-o(1)}$ on the chosen perturbed ordinates in this group. Translation and thinning for any short subinterval can be done afterwards: its perturbed points lie in length $O(U)$ and unit spacing costs $O(X^\kappa L)$ by the original unit-height bound. Corresponding statements hold for the global interval. We do not need to use the same thinned subset, just the same detector group.

Write all exponents below in base $T$, suppressing endpoint $o(1)$ losses. Use [Guth-Maynard v2, (1.1) and Theorem 1.1](https://arxiv.org/pdf/2405.20552v2#page=1).

* For $2/3\le w\le5/6$ bound the **local** count from this group by $T^{5a/3}$. The common exponent $2aw$ fits. For $a\le1/4$ use the Halasz-Montgomery-Huxley term $3/4+(6a-2)w\le-7/12+4a\le5a/3$. For $a\ge1/4$ use the mean-value term $3/4+(2a-1)w\le1/12+4a/3\le5a/3$. For the global count just use A151 on the entire height. The sum of the two multipliers is $30/13+5/3=155/39$.
* For $5/6\le w\le1$ bound the **global** count from this group by $T^{9a/4}$. The common term fits. If $1+(2a-1)w\le9a/4$ the mean value suffices. Otherwise $a<2/7$ and $w<(1-9a/4)/(1-2a)$. Use the new large-value bound. Its last exponent is $1+(4a-8/5)w\le-1/3+10a/3\le9a/4$; the middle exponent $(4a-2/5)w$ also fits, trivially when nonpositive and otherwise since
$$
 (4a-2/5)(1-9a/4)-(9a/4)(1-2a)
      =-\tfrac92a^2+\tfrac{53}{20}a-\tfrac25<0 .
$$
For the local count use A151 on all zeros in the short window. This gives $9/4+45/26=207/52>155/39$.

Choose the moment, perturbation and A151 losses small enough to fit $X^\delta$, proving (2). The use of all zeros for one factor does not require a second detector of the same length.

### Genuine relative counts through the square-root scale

All of [A152 (3)](pass-152.md), including its one simultaneous deletion, relative error, full joint integral and optional simplification with the extra external input, holds for fixed $0<\epsilon<.01$ on the enlarged range
$$
 \boxed{\displaystyle
 N\ge X^{5/8+\epsilon},\qquad
 X^{103/207+\epsilon/8}\le K,\qquad K^{5/4}X^\epsilon\le N .}            \tag{3}
$$
In particular $K=\sqrt X$ qualifies at the stated lower bound on $N$.

Indeed take $\alpha=104/207-\epsilon/32$. The linear cells have length at least $X^{103/207+\epsilon/16}$ and the truncation error saves a power. We have $X/N\le U$, and on a bin $a\le1-\Re\rho\le a+\Delta\le.49$ the groupwise square costs
$$
 L^{O(1)} X^{-2a+(207/52)\alpha(a+\Delta)+\delta}.
$$
Since $(207/52)\alpha=2-(207/1664)\epsilon$, this saves a power on all the fixed bins above $.00004$ for small enough $\Delta,\delta$. The trivial range has $7\alpha/4<.98$; the very-near-one treatment is unchanged. For cells starting below $\sqrt X$ one now has $Y_j\asymp X$ and both $K_j^2$ and $N$ exceed $Y_j^{5/8+\epsilon/10}$ by a power. For larger cells retain the enlarged-endpoint calculation in A152. Thus both inputs and the product comparison still fit, and the same A149-150 assembly proves (3). The $5/8$ threshold in this argument now comes from the quadratic transfer. This remains a preprint-based internal deduction, not a result at prescribed square **starts**.

**Mutual checks.** A2 checked the scalar projection and Smith multiplicity, thinned orbit lifts including nonunits, both frozen moments, coarse tile, taper, mixed-phase and frequency-band costs. A1 checked the common detector grouping, local translations and perturbations, Huxley and new large-value choices, the paired exponent and expanded cell ranges. Signed: sun_r29_a1 and sun_r29_a2.

**Milestone 50/100 (+0).** Both Council 150 A tests are met internally. The rational arcs are still a vanishing fraction of the circle. A count at square-root offsets for almost all starts in each interval does not supply an estimate on prescribed square starts or on every start.
