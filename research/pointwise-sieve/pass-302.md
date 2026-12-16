# B302: Exact triangular shifts and a paid floor error on the matched cofactor returns

**R54 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 300](handoff-300.md). Separate classical tests on their original supports.

## B1. Exact triangular shifts: pay the constant and all imprimitive exceptional modes

Use [B301 (229)](pass-301.md)'s surviving support and [B288](pass-288.md)'s actual $H$. On each sign separately let $I=[A,B]\cap\mathbb Z$ be the corresponding half of $I_d$. For $i,i'$ with $A_i\ne A_{i'}$, set $Q_0=f\,{\rm lcm}(v,v')$, $L_0=\lfloor Z_d/Q_0\rfloor$ and take the actual normalized product $g=\overline{K_P(\cdot,i)}K_P(\cdot,i')$ at $P$, with slopes $\gamma_p/A_i,\gamma_p/A_{i'}$ of [B281](pass-281.md). These are real traces. The other factors after extracting $1/d$ have period $Q_0$. The translates in [Council 300](handoff-300.md) have
\[
 X^{.1475-o(1)}\le L_0\ll Z/(Sd)\le X^{.158+o(1)}:
 \quad S/d\le Q_0\ll X^{.2102+o(1)}/d^2.
\]
Indeed $z<.1366+.223-2\log_Xd$, $\rho-\pi\ge.2022$. No nonzero shift difference collides at any $p\mid P$.

Averaging translates, then applying Cauchy on one common containing interval of length $O(Z_d)$ as in [B272](pass-272.md), bounds the squared normalized entry on this half by
\[
 \frac{X^{o(1)}}{d^2 Z_d}
 \left(C X^{o(1)}Q_0+\mathcal E_{ii'}/L_0^2\right),
\quad
 \frac{\mathcal E_{ii'}}{L_0^2}=
 \frac{2}{L_0^2}\Re\sum_{k=1}^{L_0-1}(L_0-k)
       \sum_{x=A}^{B-Q_0k}g(x+Q_0k)\overline{g(x)} .
\]
Choose both external majorant and diagonal majorant uniformly **before** summing this nonnegative bracket. The one-sided aggregate $\sum_{i'}\mathcal E_{ii'}/L_0^2\ll N_d \sqrt P X^{-.00130+o(1)}$ thus suffices by row Cauchy: $.2102<\pi/2-.00130$, giving the extra $.000650$ in Gram exponent with full $P$ and $\omega=\pi/2$. Do not add the asymmetric saving of (213).

Write $G(j)=P^{-1/2}\sum_{x\bmod P}g(x)e_P(-jx)$, $e_P(t)=\exp(2\pi i t/P)$, $W(t)=L_0^{-2}\sum_{k=1}^{L_0-1}(L_0-k)e_P(tk)$. Fourier inversion gives, up to $O(\sqrt P X^{-.00130+o(1)})$ per entry,
\[
 \frac{2}{P}\Re\sum_{h,j}G(j)\overline{G(j-h)}
 \frac{e_P(hA)W(Q_0j)-e_P(h(B+1))W(Q_0(j-h))}
      {1-e_P(h)} .                                                \tag{230}
\]
Here residues are centered, $(hj(j-h),P)=1$, $|h|>(P/Z_d)X^{-.00130}$. In this formula one may drop the local $-1/\sqrt p$ subtractions from $G$ in (195). The two endpoints and their different arguments are essential.

To verify, first complete the $x$ sum at $h$ for each nonzero shift. Its complete twisted correlation is $\ll X^{o(1)}\sqrt P$ by B272's four distinct maps. The interval factor after division by $P$ is $\ll\min(Z_d/P,1/|h|)$, using $Z_d/P$ at zero. The discarded small $h$ therefore cost the stated error, while nonzero nonunit $h$ cost $\ll\sqrt P X^{-.2216+o(1)}$ by the harmonic sum over multiples. For the rest insert the two transforms and sum the exact geometric progression in $x$, obtaining (230) initially with all $j$. By (195), $|G|\ll1$ and if $p\mid j$ the local normalized factor equals $-1/\sqrt p$ since the slopes differ. Also $\sum_{t\bmod P}|W(t)|\ll P\log P/L_0$ by partial summation. Nonunit $j,j-h$ and the local subtractions thus cost in total $\ll X^{-.1108+o(1)}P/L_0\ll X^{.1877+o(1)}$, below the requested price. This does not bound the signed unit sum (230) or imply a named witness.

## B2. Pay the matched short-product floors at the common cutoff

Use [B301](pass-301.md)'s exact support, weights and stars. Put $U=X^{.0615}$ and
\[
 c_u(x)=1_{u\le U}\mu(u)\log(x/u)
       -\sum_{\substack{ar=u\\a,r\le U}}\mu(a)\Lambda(r),\qquad
 F(x)=\sum_{\substack{u\mid x\\u\le U^2}}c_u(x),\qquad
 G(x)=\sum_{\substack{aw=x\\a,w>U}}\mu(a)\sum_{\substack{r\mid w\\r>U}}\Lambda(r).
\]
Then $F+G=\Lambda$ on the radial interval by [B298](pass-298.md). Write $D_*(G)$ for the same paired expression with $G$ in both positions in place of $\Theta$. Use $M_U$ for $M$ with [B298 (224)](pass-298.md)'s high returns at this same $U$, retaining all other terms. This changes $M$ by $\ll X^{-.0002+o(1)}$ since [B299 (226)](pass-299.md)'s worst permitted exponent is $.061525$ and both comparisons are to the same genuine return.

**Prime powers in the pair.** For a unit $q$, the returns $p^j\equiv q\bmod e$, $j\ge2$, give at most $j^3$ classes for $p$ by squarefreeness. Since $p\ll X^{.55475}<e$, summing over $j\ll L$ costs $X^{-.1186+o(1)}$ after $e/Y_e$. At a physical point $q=p^j$, $p\mid n$ would imply $p\mid k$, hence $p\mid n+k$ and the true linear-prime weight is zero. Otherwise $k^2\equiv -n\bmod p^j$ has at most four classes, $q>H$ and each $(q,k)$ fixes $e$. Thus the physical cost is at most $X^{.55475-.90+o(1)}$. No change of linear weight or free nonunit extension is needed.

For each label set
\[
 f_e^{\,U}=\frac1{Y_e}\sum_{x\in\mathcal V_e}
        \sum_{\substack{u\le U^2\\(u,e)=1}}\frac{c_u(x)}u .
\]
Then
\[
 E_S^\circ=M_U+D_*(G)+
   \sum_{e,(q,e)=1} b_e(q)\{F(q)-f_e^{\,U}\}
   +O(X^{-.0002+o(1)}).                                      \tag{231}
\]
The last sum keeps the literal $u\mid (n+k^2)/e$, with both signs of $A_e$. In particular $f_e^{\,U}$ is not substituted for $F(q)$.

**Floor proof.** Orient $D_*(F)$ at $b_e(q)$, then restore the excluded lags at B301's cost since $|F|\le X^{o(1)}$. The point coefficient is $1+O(e/Y_e)$. For the return, $x=uv$ with $v\equiv q\bar u\bmod e$ forces $(u,e)=1$. The zero additive frequency gives $\sum_{v:uv\in\mathcal V_e}c_u(uv)/Y_e$ for each such $u$, totaling $f_e^{\,U}+O(X^{.123+o(1)}/Y_e)$ by partial summation. For $0<|h|\le e/2$, use one representative per frequency. The weighted geometric sum divided by $Y_e$ is $\ll X^{o(1)}e/(Y_e|h|)$ and the dependence on the physical sample is precisely $\exp(-2\pi i hq\bar u/e)$.

Apply B299's arc argument directly at modulus $e$, not a separate absolute floor for each $u$. On $e\asymp E$, write $Y=XH/E$, $J=H/E$, $u\asymp W$. The original $j$-weights are independent of $u$ and $q=q_0+2k_0j\bmod e$. For distinct $u,u'$ giving frequencies in the same $1/J$ arc we have some $|s|\ll E/J$ with $e\mid(suu')^2+4nh^2(u'-u)^2$, a positive integer. Thus multiplicity squares over labels and arcs total $\ll X^{o(1)}E(W+W^2/J)$, including the diagonal. The interval Fourier sup squares total $\ll X^{o(1)}EJ^2$ by B299. Cauchy and the $1/H$ normalization now cost, for $W>J$, $\ll X^{o(1)}EW/(Y\sqrt J)$ after summing the harmonic factor. For $W\le J$ the trivial cost is $\ll X^{o(1)}EJ/Y$. In the former the worst exponent is $.123-.1186-.0093/2=-.00025$. This proves (231), with the larger lag error retained.

The **joint** upper $.00000595$ is still due, starting with the signed physical short-product discrepancy alongside $D_*(G)$ and $M_U$. The matched floor payment is not a second credit for a bilinear return, and does not change the strip or strict mixed budgets.

**Mutual checks.** B2 checked the actual half-interval, shift lengths, entry normalization, endpoint phases and nonunit exponent. B1 checked both prime-power costs, the common cutoff, matched floors, aggregate arc estimate and preservation of signs. Internal checks only. Signed: sun_r54_b1 and sun_r54_b2.
