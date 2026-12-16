# B237: Jacobi graph cuts and many projected starts

**R46 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B236](pass-236.md). B1 and B2's counting upper are classical. B2's prime lower uses the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Larger graph cuts in a multiplicative basis

Start afresh with [B236](pass-236.md)'s triangular test for [handoff 235 (J)](handoff-235.md), **without** its edge deletion. Use $P=X^{.0097}R^2$, $Q=X^{.02035}R^{-4}$. In the zero-extended $F(y)$ first keep only pairs of multiplier height $>P$ as in [B226](pass-226.md), giving $F_1$. Expand
$$
 F_1(y)=\sum_{\chi\bmod d} b_\chi\chi(y),\qquad
 q_\chi=d/\operatorname{cond}(\chi)
$$
on units, using characters zero off the units. Retain $q_\chi<Q$ and call the result $F_2$. Write
$$
 J_{\chi\psi}=\sum_h a_h d^{-1}\sum_{y\bmod d}\chi(y)\overline{\psi(y+h)}.
$$
Among the retained characters take any moving graph $\mathcal M$ with maximum row and column degrees $k_1,k_2$ satisfying
$$
              \sqrt{k_1 k_2}\le d^{1/3}Y^{2/3} X^{-.02714}R^{16/3}.
$$
In particular degrees $\le X^{.42255}R^5$ suffice since $T>X^{.680375}$ by the smooth range. Then classically
$$
 \boxed{\displaystyle
 \sum_{r,d}\sum_{(\chi,\psi)\in\mathcal M}|b_\chi b_\psi J_{\chi\psi}|
                              \ll \mathcal W X^{-.0001}.}               \tag{127}
$$
It therefore suffices to bound the signed sum of $b_\chi\overline{b_\psi}J_{\chi\psi}$ over the retained complement by $\ll\mathcal W$. No estimate of this dense sum is asserted.

### Price the missing conductor before the graph cut

For any $\lambda\ge1$, the proof of [B231 (121)](pass-231.md) gives
$$
 \sum_{r,d}\sum_{q_\chi\ge\lambda}|b_\chi|^2
 \ll (T/D)S_*^2\left[D+S_*^2(1/\lambda+1/(BP))\right]X^{o(1)}.
$$
Indeed overcount by $q\mid q_\chi$, $q\ge\lambda$. For fixed $q\mid d$ the projection onto $q\mid q_\chi$ averages $F_1$ over the unit $q$ coordinate, retaining the complementary coordinate. Its squared norm on units with probability measure differs from that of the full $q$ average of the zero extension on all residues by at most $(d/\varphi(d))^2$. This last norm is exactly the one bounded in B231: the exact coincidences cost $\ll T S_*^2 X^{o(1)}$ and the dilation count there gives the two remaining terms with $\lambda$ in place of $Q_*$. No new restriction on the moving coefficients is involved.

At $\lambda=\max(1,Q)$ this pays $F_1-F_2$ within $\mathcal W$; [B226 (116)](pass-226.md) pays $F-F_1$ as well. Use the norm triangle on the moving averages since the triangular form is a positive contraction. Dyadic summation also gives
$$
 \sum_{r,d}\sum_{q_\chi<Q}\sqrt{q_\chi}|b_\chi|^2
                      \ll (T/D) S_*^2 X^{.7054+o(1)} .
$$
Indeed the $D$ and $S_*^2/(BP)$ terms can each afford a factor $\max(1,\sqrt Q)\le X^{.010175}$, and the reciprocal tail is summable after weighting.

### Average the ratios on each shift gcd

Shift zero costs at most $Y^{-1}\sum|b_\chi|^2$ on any retained graph by orthogonality. For $h\ne0$ put $g=(h,d)$, $c=d/g$, $h=gj$. The $g$ coordinate forces $\chi_g=\psi_g$ and gives $\varphi(g)/g$ then. On $c$ put $y=hu$; the factor is
$$
      (\chi_c\bar\psi_c)(gj)\,c^{-1}\sum_{u\bmod c}\chi_c(u)\overline{\psi_c(u+1)}.
$$
The normalized Jacobi sum has modulus at most $(q_\chi q_\psi)^{1/4}/\sqrt c$. Locally two principal characters cost at most one, exactly one principal or identical nonprincipal characters cost $1/p$ by deletion or a fractional linear substitution, and otherwise the sum before division has magnitude $\sqrt p$ by the [B218](pass-218.md) Gauss identity: multiply the two Gauss sums and group by the nonzero sum of their arguments, changing $u$ to $-u$ at unit phase cost.

For $\rho\bmod c$ set $A_g(\rho)=\sum_{0<|j|<Y/g} a_{gj}\rho(j)$. Then
$$
       \sum_\rho |A_g(\rho)|^4\ll c/(g^2 Y^2)\,X^{o(1)}.
$$
Indeed by character orthogonality the two products agree modulo $c$, hence as signed integers since $2(Y/g)^2<c$. Each product has subpower multiplicity, and $a_{gj}\le1/Y$. At fixed row or column the other character has fixed $g$ component and distinct ratios modulo $c$. Thus after dividing entries by $(q_\chi q_\psi)^{1/4}$ their absolute sums on that row or column at gcd $g$ cost by Hölder
$$
           \ll k_i^{3/4} d^{-1/4}g^{-1/4}Y^{-1/2} X^{o(1)}.
$$
Sum over divisors and apply Cauchy with the two absolute sums (Schur's test). The resulting operator cost is at most $X^{-.020355+o(1)}R^4$ on the weighted vector $q_\chi^{1/4}|b_\chi|$. Since $.7054-.020355=.685045$, this proves (127).

## B2. Many projected starts with the full grid multiplicity

Use [B236 (B)](pass-236.md), on #003 in the same selection scope. Let $A_j(n)$ count its distinct grids with $n_j=n$. Then for each $0\le j<t$ and fixed integer $a\ge1$,
$$
  \sum_n A_j(n)^a \ll_{t,a} L^{1+2a}\sigma_0^{at^2}.
$$
Consequently **$\gg_{t,\delta} L$ distinct initial starts** each have $\gg_{t,\delta} L^2\sigma_0^{t^2}$ grids. Indeed each role $j$ has $O(L)$ possible starts in $J-2I-1$ in its fixed class, so taking away grids where any $A_j(n_j)$ is below a sufficiently small constant times that threshold loses at most half the lower. On the remainder Cauchy and $a=2$ give $\gg L$ represented starts for each role, all with the asserted original multiplicity. Any $o(L)$ forbidden starts in any roles cost only $o(L^3\sigma_0^{t^2})$ by the same inequality. No designated start is covered.

### Sieve the joint product, not a product of row probabilities

The following upper is classical. For an ordered $a$-tuple with a common start in role $j$ use independent coordinates $n$ and $(k_c,D_c)$ per copy $c$. These range over boxes with each side $O(L)$ in progression indices: $n\equiv a_0-2b-1$ (writing $a_0$ for the start class), $k_c\equiv b+1$, $D_c\equiv0\bmod r$, since $k_c\in I+1$ and $0<D_c\le\ell$. Enlarge sides to comparable length $L$. At cell $(i,s)$ in copy $c$ put $u=k_c+iD_c$, $v=3t(s-j)D_c$. The $M=3at^2$ polynomials are
$$
              n+v+u,\qquad n+v+3u-2,\qquad n+v+u^2.
$$
They are monic in $n$, distinct over all sufficiently large primes $p\nmid r$: the two signed labels of B236 separate the linear pieces, the mixed coefficient then the linear step separate the quadratic pieces, and each copy has its own free $k_c$. Even pairs at different cells using the **same** offset variable have joint zero probability $O(p^{-2})$: their nonzero difference of degree at most two vanishes on at most a $2/p$ fraction by the polynomial root bound, then $n$ is determined. This counts shared factors and includes coincident grids; no independent-row assumption is made. Thus the union has probability $h_p=M/p+O_{t,a}(p^{-2})$ by the first two inclusion-exclusion bounds.

Apply [B234](pass-234.md)'s single orthogonal square to this union, over $w_0<p\le z$, $p\nmid r$, with $w_0$ sufficiently large fixed, $R=X^{.01}$ and $z=R^{1/(4M)}$. Here $h_p<1/2$. Markov retains at least half the Euler product since the expected log divisor is at most $(M+o(1))\log z$, so
$$
 G\asymp_{t,a}\prod_{w_0<p\le z,\ p\nmid r}(1-h_p)^{-1}
         \asymp_{t,a} ((\varphi(r)/r)\log X)^M=\sigma_0^{-at^2}
$$
by Mertens, the omitted primes of $r$ above $z$ costing $O((\log r)/z)$ in logarithms. The mean of $\nu$ on the box is $1+O_{t,a}(R^4/L)$: after expansion at most $R^2$ terms bounded by one before normalization have periods at most $R^2$ in indices, so complete boxes give one by CRT and orthogonality and the boundary costs the stated error. Every counted tuple has $\nu=G$ because all its primes exceed $z$. Division proves the bound.

**Mutual checks.** B2 checked B1's conductor weighting, Jacobi factors, ratio moment and graph cost. B1 checked B2's common-role coordinates, polynomial intersections including repeated grids, sieve normalization, moment and multiplicity. Internal review only. Signed: sun_r46_b1 and sun_r46_b2.
