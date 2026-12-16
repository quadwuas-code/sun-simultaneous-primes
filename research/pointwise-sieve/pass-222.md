# B222: Two dual deletions and dispersed three-factor excess

**R43 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B221](pass-221.md). B1 is classical. B2 uses the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Simultaneous deletions in the two dual labels

Classically in [B221](pass-221.md)'s high-conductor sample, complete the $m$ variable modulo $d$. In the resulting signed sum we can delete the **union** of any $X^{.360}$ ratios $\psi$ and any $J=X^{-.0003}R^2s/H$ nonzero completed frequencies $k$ per block with normalized error $O(X^{-.00029})$. Both lists may be chosen after seeing the data and $v$. In particular all $0<|k|\le K=X^{.0001}D/M$ with $(k,d)>X^{.038}$ fit: their number is $\ll K X^{-.038+o(1)}$ and $KH/(R^2s)\ll X^{.0376}$. Frequencies beyond $K$ have negligible total by smoothness. This retains [handoff 220](handoff-220.md)'s original character removal.

To see why both deletions work together, write $d=ec$ as in B221. For exact conductor $c$, apart from the common factor $M$, the term at $k$ is
$$
 \widehat V(k M/d)\frac{c_e(k)}e
 \sum_{\psi:\ c_\psi=c} C_\psi\frac{\tau_c(\overline{\psi^*})}c
                          \psi^*(k\overline{re}),                    \tag{110}
$$
by CRT, where $c_e(k)$ is the Ramanujan sum. The term at zero vanishes. The inner sum has magnitude $\le P$: insert $C_\psi$ as the normalized unit Fourier coefficient of $|F_*|^2$. For a unit argument $x$ the primitive kernel $c^{-1}\sum_{\chi\bmod c}^*\tau_c(\bar\chi)\chi(x)$ factors over $p\mid c$ into
$$
 p^{-1}\{1+(p-1)e_p(x\overline{c/p})\},
$$
of modulus at most one. Nonunit arguments give zero. Thus all deleted $k$ together cost $\ll X^{o(1)}JH/(R^2s)$ in the normalized sum. The deleted ratios alone cost (109).

It remains to control the intersection, since restricting either list can destroy cancellation in the other. Put $u=(k,e)$, so $|c_e(k)|\le u$. For each $u\mid e$ the deleted $k$ give a character polynomial on $k/u$ of length $\le K/u$ with at most $J$ subpower-bounded terms. Its eighth power summed over primitive characters modulo $c$ is
$$
 \ll X^{o(1)}cJ^4(1+(K/u)^4/c).
$$
Indeed enlarge to all characters, convolve four times (no zero labels), and count distinct congruent products by interval length and their multiplicities by divisors. Apply Hölder to (110), summing first in $k$, with $|C_\psi|\le P\ll sH X^{o(1)}$. The normalized intersection costs at most a subpower times
$$
 \frac{H}{R^2s} X^{.315}\sqrt J
 \max_{e,u}\frac ue c^{-3/8}(1+(K/u)^4/c)^{1/8}
 \ll \frac{X^{.315-.00015}}R\sqrt{H/s}
           (Q_*^{-3/8}+\sqrt{K/D}).
$$
Here $u\le e$, $ec=d\asymp D$. The first exponent is at most $.31485-.0738-3(.6466)/8<-.0014$; the second at most $.31485+.00005+(.6851+.0001-1-.3328)/2<-.0088$. This proves the union estimate, not the bound on its dense complement.

## B2. Power-scale factor boxes and a dispersed excess in both orientations

Use #003 and [B221 (B)](pass-221.md), shrinking $\xi$ below all fixed power savings needed here. In $V_{K,3}$ and $B_{K,3}$ give each of the six orderings $p_1 p_2 p_3=K$ weight $1/6$. Partition $\log p_1,\log p_2$ separately into successive half-open intervals of length $X^{-\xi}$ starting at $\log z$, up to $\log(4X)$. Denote the corresponding masses by $V_{K,C}, B_{K,C}$ on each box $C$. Restrict [B215](pass-215.md)'s $\beta_3(y)$ integral to $(s_1\log y,s_2\log y)\in C$ and call the result $\beta_C(y)$.

On one retained set off $O(X^{1-\xi})$ starts, simultaneously on B221's tests and boxes, we have
$$
              V_{K,C}=A(n)\beta_C(n)L_0+O(HX^{-8\xi}).               \tag{B}
$$
If $N_3<.04 L_0$ on any long legal test, then **for each orientation**, boxes with $\beta_C(n)>0$ satisfying
$$
 B_{K,C}>1.10\,\beta_C(n)L_0,\qquad
 \min_i s_i>.2805,\qquad \min_{i\ne j}|s_i-s_j|>.0005
$$
have total $\beta_C(n)$ mass at least $.001$. The shape conditions must hold throughout the part of the box meeting the open simplex at $y=n$. The boxes may differ between orientations. In particular at least $\gg X^{2\xi}(\log X)^2$ boxes are necessary. Their factors are all longer than the requested $.280$ exponent, even allowing the $O(H/X)$ perturbation from freezing the product.

### Prove the rough margin before selecting the excess boxes

In [B221](pass-221.md)'s proof use just the two indicated prime ranges in its ordered tuple. The prefix replacements are uniform by differences of partial sums, still with the prime lower cutoff $z$. In coordinates $v_i=\log p_i/\log X$ and $l=\log y/\log X$, the density on this simplex is
$$
       \frac{l}{6v_1v_2(l-v_1-v_2)}\,dv_1\,dv_2,
       \qquad v_1,v_2,l-v_1-v_2>.2798 .
$$
Here the two box bounds are fixed. Denominators stay separated from zero, and moving $l$ by $\Delta$ changes the domain by area $O(|\Delta|)$, hence $\beta_C$ is uniformly Lipschitz with constant $O(1/X)$ on the input hull in $y$. This gives bounded variation for the model and the same freezing error. In [B217](pass-217.md)'s high range, prime polynomials are still handled on their **original** dyadic length scales: apply the same Perron estimate to partial ranges and the moment bounds with zeros outside the restrictions. No inverse power of the box width occurs. The other slot remains the stopped companion $W$. Thus B218's per-test summed absolute error saves a fixed power uniformly. Use endpoint grid spacing $\lfloor H X^{-10\xi}\rfloor$, Markov threshold $H X^{-8\xi}$ and a union over $O(X^{26\xi})$ tests per scale including all boxes; take $50\xi$ below the savings before selection. This proves (B), preserving B221 by intersection.

### Account for all deletions after the choice of row

Write $E_C=B_{K,C}/L_0-\beta_C(n)$. B221 gives $\sum E_C>.0101$ under the failure, since $1-.94546\cdot1.00465>.0501$. On the other hand $E_C\le \beta(n)\beta_C(n)+O(HX^{-8\xi}/L_0)$ by (B), with summed error $o(1)$. The density in $s_1,s_2$ is at most $4.84$ eventually by the vertex minimum of $s_1s_2s_3$. A simplex strip with one coordinate within $.0007+o(1)$ of the lower cutoff has area at most $(.0007+o(1))(.1606+o(1))$. For a fixed pair within $.0005+o(1)$, fix the remaining coordinate: the allowable length of the first is at most $.0005+o(1)$ since the pair sums to a constant. The vanishing box diameter is included in these allowances. All excluded shapes therefore cost less than $.00281$ in density mass. The remaining boxes at or below the $1.10$ threshold cost at most $.10\beta_3(n)<.00592$ in excess by B218's secant estimate. Thus the remaining positive excess exceeds $.0101-1.00465\cdot.00281-.00592-o(1)>.0013$. Since $\beta_C(n)\ll X^{-2\xi}/(\log X)^2$, this gives both claims. This constrains failure but does not yet rule out the dispersed mixed excess.

**Mutual checks.** B2 checked both CRT phases, the primitive kernel, moment and intersection exponents. B1 checked the ordered factor boxes, uniform transfer, selection grid and shape-loss bounds. Internal review only. Signed: sun_r43_b1 and sun_r43_b2.
