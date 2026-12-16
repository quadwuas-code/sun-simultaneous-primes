# C224: Separate hidden tapes and a sharper projected Jacobian bound

**R43 Persistent. 55/100 (+0) on every-start prime pairs.** Classically C1 lets the covers depend on the offset and hidden digits without asking for more observations at actual hits. C2 lowers the inverse determinant cost of the third grid. Neither gives an every-start upgrade.

## C1. Let every hidden tape choose its own cover

Strengthen [C223 (310)](pass-223.md) classically as follows. Keep its conclusion, sector and fees. For $r$ sufficiently large there are fixed $K=K(r)$ and $\kappa>0$. Use the same $W$ from the first $K$ occurrences. Draw the legal reference offset $x$ and independent reference unit $h$ of [C221](pass-221.md). At each prime power of the reference lcm, write the ordinary base-prime digits of $h$, starting with its nonzero units digit. Call the digits of $h\bmod W$ visible and all remaining digits hidden. Use the tape
$$
 \boxed{\qquad \tau=(x,\ \text{all hidden digits of }h).\qquad} \tag{312}
$$
**For each tape separately** on each row-band and cell choose up to $c_0r^2$ integers $b_j\le D$. Require (310) only on the marked leaves compatible with that tape, i.e. those with $F_d(I,h)<\kappa$. One may even leave exceptions of reference probability $\le r^{-2}$ per row-band and cell, measuring the draw of both tape and visible unit. No common cover over tapes is needed, nor need the tape's choice be recoverable from a terminal answer. This is a sufficient condition on the trees; their actual questions and deletions still follow [C215 (293)](pass-215.md).

### A small projection after disintegration

Under the reference the tape is independent of the uniform visible unit. Fixing the tape, a compatible leaf at $d$ cuts out exactly one class at $u=(d,W)$ on the visible unit. Indeed $x\bmod d$ and the hidden part of $h\bmod d$ are specified already, and the first-factor answer is equivalent to specifying $h\bmod d$. The projected leaves for this tape are disjoint. For a marked leaf,
$$
                    F_u(I,h)\le\kappa+\delta_K+o(1),
                  \qquad \delta_K\longrightarrow0
$$
by [C206](pass-206.md) and [C208](pass-208.md), since the first $K$ conductors dividing $d$ divide $u$. Assign each covered mark to the first eligible $j$. Its group's projected incidence $G_{y,\tau,j}$ is thus a zero-one function, a sum of low-class indicators at these $u$.

Apply [C222 (308)](pass-222.md) to the enlarged rows $(y,\tau)$ with their reference tape weights, separately by group. Specify the ladders and their allowed low-class threshold first. Then choose $K$ covering every required character and making $\delta_K$ sufficiently small, then $\kappa$ small. The resulting $U_{i,j}$ depend only on the visible unit, and each representative uses a **single tape's** $b'_j$. The common prime envelope in C223 is unchanged.

### A tape is not an extra observation at actual hits

For each marked terminal answer $\ell$ of the tested tree, take the reference distribution of tapes conditional on $\ell$. This is just the tape law conditioned on its specified digits and offset class: the remaining visible constraint is a separate cylinder. For covered tapes average
$$
                         P(U_{i,j}(q))^2
$$
with $j$ assigned to this leaf at that tape and $i$ assigned to $(y,\tau,j)$; use one on uncovered tapes. These conditional weights are constants **at the leaf**, not functions of unobserved digits of the actual hit. On the reference, the test times the marked indicator integrates exactly to the covered pairings in (308) plus the uncovered mass: given the leaf, tape and visible unit are still independent. The complement on actual marks is bounded by C223's single common envelope.

For each fixed pair of indices, the averaged weight on tested leaves grouped at $d$ is a function modulo $d$ bounded by one. The number of index pairs is bounded. Thus C223's lcm bound $D^4$ and [C219](pass-219.md)'s aggregate error still hold, with no factor for tape count. The additional reference cost is $O(r^{-2})$ in dyad normalization. C223's choice of constants and final charges now suffice. This does not remove the restriction on branching driven by the visible digits themselves.

## C2. Change variables in the derivative term, not in the original count

In [C222 (309)](pass-222.md)'s setting, keep its region $E$, the planar pivot $\gg1$, and the same arbitrarily small $X^{O(\nu)}$ losses. A sharper upper for the fraction of the original box in $E$ passing all three tests is
$$
 \boxed{\displaystyle
 \theta^2\theta_d+v_*+
 \theta_d v_*\frac{M_*^2\theta+v_*M_*}{\lambda}
 +v_*\frac{M_*^2\theta^2}{\lambda}.}                                 \tag{313}
$$
In particular the last cost now has just **one** inverse power of the three-minor threshold.

### Cancel the divergence before taking absolute values

Use the same Taylor boxes, doubled supports and periodic majorants as in C222. Denote the projected gradients of the polynomial by $u_1,u_2,u_3$, the first two planar. For each choice of the final cofactor row and input coordinate, fix the unused fourth coordinate. In the three active coordinates let
$$
 Y=\nabla u_1\times\nabla u_2,\qquad
 J_3=Y\cdot\nabla u_3,\qquad J_2=\det\partial_{w}(u_1,u_2).
$$
Smoothly majorize the region by the product of the three coordinate cutoffs for the box and cutoffs in $J_2,J_3$ at thresholds $\lambda/M_*,\lambda$ with slack by a factor two. All are functions of a single polynomial variable and have bounded variation in that variable. The third grid's mean times the first two masks costs
$$
 \ll\theta_d\big(\theta^2+v_*+v_*\theta M_*^2/\lambda+v_*^2 M_*/\lambda\big)
$$
by [C220 (305)](pass-220.md) on the widened polynomial region. The first grid alone costs $\ll\theta+v_*$, so assume $v_*\le M_*\theta$.

For the centered third mask write $B$ for its primitive in the projected variable, $\|B\|_\infty\ll X^\nu V$. Inside the product use $Y\cdot\nabla B(u_3)/J_3$ for that mask. Integrate by parts. There is no boundary term, $\operatorname{div}Y=0$ by equality of mixed derivatives, and $Y$ annihilates the first two masks. The differentiated factors come from the box and minor cutoffs, now treating the last cutoff divided by $J_3$ as a single function extended by zero. This function has both supremum and total variation $O(1/\lambda)$; all others have both $O(1)$.

Each differentiated factor $f(F)$ consequently gives the exact Jacobian
$$
 |Y\cdot\nabla f(F)|=|f'(F)|\left|\det\frac{\partial(u_1,u_2,F)}
                                                  {\partial(w_1,w_2,d_i)}\right|.
$$
Change variables to $(u_1,u_2,F)$ **separately for this term**. Only regular inverse images matter, and their multiplicity is bounded in terms of the polynomial degrees alone. Indeed any finite collection of regular solutions at a value persists under a sufficiently small perturbation adding $\varepsilon x_i^{b+1}$ to each output in the three input coordinates $x_i$, with $b$ bounding the original degrees. Modulo the perturbed equations the monomials with each exponent at most $b$ span the polynomial quotient, by reduction of total degree. Evaluation on any finite set of distinct solutions is onto by polynomial interpolation, so there are at most $(b+1)^3$ solutions in such a collection. Ordinary change of variables on a countable partition into injective pieces of the regular set now suffices.

Each of the first two grid masks restricts an interval of length $O(M_*R_0)$ to total length $\ll X^\nu(M_*R_0\theta+V)$. Integrate $|f'|$ in its own variable and bound all other factors by their suprema. With the primitive, division by the original three-volume and summation over the small boxes, this gives, up to the allowed losses,
$$
             v_*(M_*\theta+v_*)^2/\lambda
             \ll v_*M_*^2\theta^2/\lambda.
$$
This proves (313). No equidistribution of critical values is required.

### Use a radial derivative also in the displacement error

Retain C222's rounded first direction and $H m^{-3}/L+\epsilon\ll m^4$. The replacement of the limiting twice-directional Hessian by the true differenced one costs entrywise
$$
            O\big((H m^{-3}/L)m^{-5}+\epsilon m^{-7}\big).
$$
Indeed use C222's estimate with $i=3$ and the **same frozen direction** at every point of the displacement segment in the limiting phase; it stays within $O(m^3)$ of the current radial vector. This gives $O(m^{-5})$ before multiplying by the displacement. For the parameter perturbation at the displaced points use C222's $i=2$ interpolation error. Average over the difference parallelogram. The corresponding errors in two- and three-minors cost at most extra factors $O(m^{-3})$ and $O(m^{-6})$, respectively. The new energy exponent still needs a simultaneous check over the slot and shift ranges.

**Mutual checks.** C2 checked visible and hidden digit independence before and after a leaf, low-class transfer, conditional averaging, lcm and exception costs. C1 checked the divergence cancellation, inverse-image multiplicity, grid volume, thresholds and radial derivative error. Internal only. Signed: sun_r43_c1 and sun_r43_c2.
