# C201: Arithmetic exclusions on the larger dyads and an energy gain for all roots

**R39 Persistent. 55/100 (+0) on every-start prime pairs.** Both results are classical. C1 pays residue-dependent intervals on the larger dyads, even separately by least-prime band. C2 bounds the full common-mode energy more sharply by changing lattices between differences. Neither proves a pair at every start.

## C1. Arithmetic cell deletions on the larger dyads

Keep [C200 (263)](pass-200.md)'s full setting, including the preceding budgets and order of choices. For now take $T\ge M^{1.020}$ only. Prescribe one modulus $1\le d=d_T\le M^{.000001}$ per such dyad before the rows are selected. After seeing a good row, for **each** least-prime band $B_g$ and unit $h\bmod d$ we may also delete the primes $\mathcal D_{n,g,T,h}$ in class $h$ in any union of $K_{n,g,T,h}$ real intervals of that dyad, provided
$$
 \boxed{\displaystyle
 \sum_T\frac1R\sum_{g=1}^R\sum_{h\bmod d_T}^*
       \left(\sum_{q\in\mathcal D_{n,g,T,h}}\frac1q+
           \frac{M K_{n,g,T,h}}{RT L\varphi(d_T)}\right)\le\varepsilon .} \tag{265}
$$
Here $R=\lfloor M^{.000002}\rfloor$ as in C200. As before, each permitted choice retains $\gg S(n)M/L^2$ offsets on each of a fixed positive fraction of $E$, with constants allowed to shrink. No coprimality with $n$ or squarefreeness of $d$ is needed in this range. This strengthens the assigned test on these dyads, not yet the remaining ones.

### Sum over the least-prime residues inside the center

Use C200's cells $I$ of length $M/R$ and [C196](pass-196.md)'s enlarged $k$-interval $I_p$ of length $O(p/R)$ on each piece. For a cell, band and class, count hits from above by
$$
 \sum_{p\in\mathcal P_T\cap B_g}\sum_{k\in I_p} W_\beta(n,k)
       1_{Q\equiv ph\bmod d}\,1_{p\mid Q},
 \qquad \beta=.000001,\quad Q=n+k^2 .
$$
Use [C190](pass-190.md)'s nonnegative block upper. For the center replace the last indicator by $1/p$. For each unit $a\bmod d$ put
$$
    U_a=\mathbb E_k W_\beta(n,k)1_{Q\equiv ah\bmod d}
$$
over a full common period. For $p\equiv a\bmod d$ the inner sum before dividing by $p$ is $|I_p|U_a+O(dM^{44\beta+o(1)})$ by expanding the sieve, splitting $k\bmod d$ and rounding each compatible CRT class. No coprimality with the sieve modulus is used. Since $h$ is a unit, every $k$ contributes to at most one $U_a$, so
$$
       \sum_a^* U_a\le \mathbb E_k W_\beta(n,k)\ll S(n)/L^2
$$
on the comparison-good rows. This order avoids a product of worst-case local root counts.

Write $A=M^2/T$. Each class $a$ has $\ll A/(RL\varphi(d))$ primes in $B_g$: apply the same block upper in the progression, with bad rates $1/\ell$ for $\ell\nmid d$, zero at primes of $d$. The upper mean is $\ll d/(L\varphi(d))$ by the block estimate and Mertens. Rounding costs $O(M^{44\beta+o(1)})$, negligible since $A\gg M^{.501}$. Combining these estimates bounds the center by
$$
                 \ll S(n)A/(R^2 L^3\varphi(d)),
$$
including all $k$-rounding errors since $p\ge M^{.501}$ and $S(n)\gg1/L$.

### Keep the added class test inside each periodic sum

In C196's discrepancy split the row further by $n\bmod d$ before squaring. For each such class and fixed $p$ this simply restricts the $k$ set to a fixed subset of $I_p$, possibly depending on $p$. After squaring one may extend to the full physical interval in $n$, **keeping this subset fixed**. The centered sum for each prime still has mean zero modulo $p$ and supremum $O(1)$ by the two-root bound. Hence the same Parseval and spacing argument costs at most an extra factor $d$ per class $h$ by the triangle inequality. Summing also over $h$, bands and cells multiplies C196's total discrepancy bound by at most $R^2\max_T d_T^2\le M^{.000006}$. The result is $\ll(N/r)M^{1-.000114+o(1)}$, negligible on all but $o(|E|)$ rows even after summing absolute errors.

Before choosing the rows, mark every $(T,I,h)$ whose prime reciprocal sum in that cell and class is below $\kappa M/(RTL\varphi(d))$. This rule is **independent of the band**. All marked primes together cost $O(\kappa)$ over all dyads and classes, payable once by [C192](pass-192.md) together with the earlier prescribed sets. For each $g,T,h$, at most $2K_{n,g,T,h}$ unmarked cells meeting the intervals need endpoint charges; each other such cell contributes at least the threshold to their reciprocal sum. Multiplication by the center bound gives total debit $O((1+\kappa^{-1})\varepsilon S(n)M/L^2)$ by (265). Fix $\kappa$ first and then take $\varepsilon$ small. This pays each adaptive choice without assuming primes in every individual progression cell.

## C2. Release both residue restrictions at the first difference

Use [Council 200](handoff-200.md)'s common modes on every remaining dyad and at every physical center, with $N_*=J^2\eta$, $V_0=\sqrt{N_*}/D$, $r=\log_X N_*$ and [C197](pass-197.md)'s $R$. Put
$$
 g=\min\left(\frac{3d+4\tau-3b-\sigma+e}{7},
 \frac{r/2-(2b-\tau-d)/6}{4.5}\right),\qquad S=X^g .
$$
At each fixed distinct modulus pair in counting norms,
$$
 \boxed{\displaystyle\sum_{a,b\ {\rm units}}
 \left\|\sum_{(t,t')}P_{ab}^{(t,t')}\right\|_{\rm HS}^2
 \ll X^{2(R-g)+o(1)}\le X^{.005880+o(1)}.} \tag{266}
$$
Here the root index $b$ is unrelated to the slot exponent. The diagonal alone costs $X^{2(R-g)-e+o(1)}\le X^{.001680+o(1)}$. This beats C200's $.028352$ for the whole signed sum but not the $.00001$ goal. The argument below uses the triangle inequality across labels, **not** a claim that off-diagonals vanish.

Take one label of the common mode, including the smooth separation in signed $h/H_0$ away from zero as in Council 200; its rapid center phase stays inside. For the [C199](pass-199.md) residue sums $Z_{uv}$ let $F=ff'$, $w$ be the smooth amplitude times that stationary exponential, and set
$$
    E=\frac{F}{N_*^2}\sum_{u,v}|Z_{uv}|^2.
$$
The planar strip lattice $\mathscr L$ of [C179](pass-179.md) splits into $F$ cosets of its sublattice $\mathscr L_0$ of differences preserving both residues. Each coset has $O(N_*/F)$ sites in a fixed enlarged box since $J\eta\gg D$. Let $B_*$ be [C184](pass-184.md)'s distortion. We show $E\ll X^{o(1)}B_*^2/S^2$, trivial when $B_*\ge S$.

Average translations of $w$ by the disk of radius $S/V_0$ in $\mathscr L_0$ **inside** each $Z_{uv}$. Apply Cauchy on the enlarged box and sum over all residues before expanding the translated squares. With $u_1$ the difference of two independent uniform disk shifts this gives
$$
 E\ll \mathbb E_{u_1}\ N_*^{-1}\sum_{z\in\mathscr L}\partial_{u_1}w(z)
 \le \mathbb E_{u_1}\left|N_*^{-1}\sum_{z\in\mathscr L}\partial_{u_1}w(z)\right|.
$$
The first average is real nonnegative by construction. Crucially the correlation now uses the **full** lattice, with no residue weights.

Square after removing the zero shift, take Cauchy in $u_1$ and use the second disk of radius $S^2/\sqrt{N_*}$ in $\mathscr L$ itself. Thus $E^2$ costs $X^{o(1)}S^{-4}$ plus the average absolute normalized double correlation over nonzero differences $u_1,u_2$. Indeed [C179](pass-179.md)'s disk counts apply separately since the shortest primal lengths are $\gg1/(B_*V_0)$ and $\gg1/(B_*\sqrt{N_*})$, respectively. Zero differences cost probabilities $O(S^{-2})$, $O(S^{-4})$ and each nonzero difference has probability $O(S^{-2i})$ in disk $i$; the nonzero fraction up to relative radius $s\le2$ is $O(s)$.

Put $T=\Lambda|u_1||u_2|\ll T_0=\Lambda D S^3/N_*$ and $t_0=\log_X T_0=2b-\tau-d+3g$. For $T\ge1$ use [C183](pass-183.md)'s absolute fold estimate on the full dual of shortest length $\mu\gg\sqrt{N_*}/B_*$. The nonzero frequencies cost
$$
 \ll X^{o(1)}(T/\mu^2+T^{1/6}/\mu)
 \ll X^{o(1)} B_*^2(T_0/N_*+T_0^{1/6}/\sqrt{N_*}).
$$
The gradient bound of [C178](pass-178.md) at zero frequency and the trivial estimate for $T<1$ cost $\ll X^{o(1)}/T_0$ on average by dyadic summation over the two shift sizes. By construction $r-t_0-4g\ge0$, $r/2-t_0/6-4g\ge0$. Also $t_0-4g>.057$, $\log_X V_0-g>.079$ and $r/2-2g>.084$ by the [C196](pass-196.md) vertices (use both affine branches for upper bounds on $g$ or just the first here). This proves the asserted $E$ estimate.

Finally [C199](pass-199.md)'s complete two-root transform on a single label, with $1/(J\sqrt\Lambda)$, costs in squared norm at most
$$
    \frac{X^{o(1)} N_*^2}{J^2\Lambda}\sum_{c,c'} E
    \ll X^{o(1)}\left(\frac{CJ\eta}{\sqrt\Lambda S}\right)^2
$$
by [C189](pass-189.md)'s cofactor mean of $B_*^2$. Sum the norms over $O(H_0)$ labels before squaring to prove (266). Both exponent maxima above follow at the same vertices by testing both branches. No prime conclusion follows.

**Mutual checks.** C2 checked C1's class means, prime-progression bound, full-cell discrepancy and simultaneous budget. C1 checked C2's mixed shifts, diagonal costs, full dual fold estimate and exponents. Internal only. Signed: sun_r39_c1 and sun_r39_c2.
