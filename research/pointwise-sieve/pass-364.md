# B364: Uniform twisted completion and a strict same-row sign

**R60 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 360](handoff-360.md). Separate classical comparisons; no cross-credit.

## B1. Recover the whole square-root saving in the incomplete part

In [B363 (352)](pass-363.md) retain the exact quadruple, both punctures, both signs, original mask and actual weights. For every $h$, **including zero**, we have the stronger aggregate
\[
 |C(h)|\ll Z_d N_T^4 X^{-.01216+o(1)}.                            \tag{354}
\]
This does not use a random-shift hypothesis.

Indeed at every prime of $R$ the local list has one to four actual affine maps. At a prime with nonzero twist [Fouvry–Kowalski–Michel, Cor. 3.3](https://arxiv.org/pdf/1405.2293#page=18) needs **no** odd-multiplicity hypothesis in rank two. This applies also to repeated variable primes: each present factor has unit slope by [B278](pass-278.md), and conjugation does not change $K_p$. A local twist is nonzero exactly when $p\nmid j$, because the inverse CRT multiplier is a unit. Consequently, even on exceptional quadruples,
\[
 |L_h(j)|\ll X^{o(1)}\sqrt{(j,R)/R},\qquad
 \sum_{0<|j|\le R/2}|L_h(j)W_h(j)|
 \ll X^{o(1)}\sqrt R\sum_{\ell\mid R}\ell^{-1/2}\ll X^{o(1)}\sqrt R .
\]
For the middle step expand $(j,R)^{1/2}$ by a divisor upper and use $\sum_{\ell\mid j,\,1\le j\le R/2}1/j\ll(\log R)/\ell$. The divisor saving applies to the complete **nonzero** range only.

At $j=0$ repeat [B362 (350)](pass-362.md) with $Y=X^{.0122}$. Exceptional quadruples cost $O(Z_d N_T^4 X^{-.0122+o(1)})$ by the trivial normalized bound. On every other quadruple $\sqrt{B_0}\le X^{6(.0122)}$, costing at most $X^{-.3168875+.0732+o(1)}$ per normalized zero coefficient. This preserves the whole-period return. Summing the nonzero estimate over $O(X^{o(1)}N_T^4)$ quadruples and using B363's $Z_d/\sqrt R$ floor proves (354).

As an independent check on the averaging, assign each colliding prime to the first later label $j$ at which a collision occurs and one earlier partner. If $K_j$ is its assigned common product and $G_j$ its assigned variable product, $G_j$ divides the product of earlier $v_i$. Enumerate it then, at subpower cost. There are $O(V/G_j)$ choices of $v_j$, and for fixed roots the assigned common equalities impose one class at each prime of $K_j$. B362 gives a relative count $O(X^{o(1)}(1/K_j+T^2/C_0)/G_j)$. The common-prime assignments and products cost subpowers since they are supported on the fixed $fQ_1$. Any $K_j>X^{.020}$ is negligible at the scale of (354); otherwise these successive bounds absorb the entire $\sqrt{B_0}=\prod_j\sqrt{K_jG_j}$ loss of (352).

The sharper price is per difference; simply summing it with all triangular weights need not pay the full Gram.

## B2. Pay the adverse leading sign on the very same incidence

For $j=2,3$ let $\mathscr A_j$ consist of the actual $(e,k)$ with $e\in\mathcal E_j$, $e\mid Q$, on [B358 (343)](pass-358.md)'s retained list with $g=1$. Thus $h=Q/e$, $Q$ is squarefree, $(Q,M_z)=1$ and $z^6<P^-(h)\le z^{12}$, with the original fixed screen, unit roots, deletions, class, genuine linear prime and taper. This is **not** the separate $\mathcal J$ list of [B321](pass-321.md).

On $\mathscr A_2$, add the restored multiplier in [B362 (351)](pass-362.md) and **only** this label's contribution to $P_+-P_-$:
\[
 b_eK_2(Q)+\delta_X Lc_e\mu(h)A_C
 =-\delta_X L|c_e|\left(\frac{J_e K_2(Q)}{\delta_X L}
                           -\frac C2\mu(h)\right)
 \le -1.46\,\delta_X L|c_e| .                                    \tag{355}
\]
Indeed $c_e<0$, $\mu(Q)=\mu(h)$ and $A_C=-C/2$ by [B356 (339)](pass-356.md). Even $\mu(h)=+1$ is covered: [B363 (353)](pass-363.md) makes the first ratio at least $.98/C$ eventually, and $.98/.562-.281>1.46$ since $C<.562$ (already $\gamma_{\rm E}>\sum_{r=1}^{1000}1/r-\log(1001)>.5767$).

The nonnegative weight in $\mathcal L_I^0$ is identical on the two terms. This is a pointwise comparison **after** the signed aggregate restoration, not after inserting a row mask into the original prefix estimate. It says nothing about population of $\mathscr A_2$, signs off this list or replacement of the full unrounded $V_6$. Keep the latter's aggregate error once in (347).

**Mutual checks.** B2 checked B1’s nonzero-twist hypothesis, divisor sum, zero frequency and first-collision allocation. B1 checked B2’s actual label weights, parity orientation and worst-sign margin. Internal checks only. Signed: sun_r60_b1 and sun_r60_b2.
