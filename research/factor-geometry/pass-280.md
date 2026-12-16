# C280: Replay both centers and compress the signed prime-box obstruction

**R51 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [C279](pass-279.md), [Council 270](handoff-270.md). C1 restores the negative shell once within a disjoint positive projection, leaving a signed exterior. C2 isolates a fixed low-rank criterion for the same named row and proves a sharp limitation of the incidence test. The prime estimates use external #384; the controls with edited labels are not prime counterexamples. Both seats stop at 280 pending the separate Council gate.

## C1. Independent sign replay and a joint reserve that keeps the negative shell exactly once

**Replay.** The [C275](pass-275.md) contour uses \(E'=-e^{-s}/s\), hence \(e^{-s_*}=us_*\), and the imaginary direction gives quadratic coefficient \(-u(1+1/s_*)/2\), not its conjugate. The real-part loss at distance .1 exceeds \(.004u\); the normalized [C276](pass-276.md) error from the cubic is at most \(\sqrt{1.06/(2\pi u)}<.00028\). As a second evaluation of [C277](pass-277.md), use \(\pi=4(\arctan(1/2)+\arctan(1/3))\), 40 alternating terms for each arctangent, and form \(z_j=(A-iB)z_{j-1}/j,\ z_0=1\), through 140, summing \(-\Im z_j/j\). With 55 fixed decimal places the latter recursion costs \(<10^{-44}\) by the exponential series majorant; even after multiplication by \(2k+1\) the arctangent tail costs \(<10^{-18}\). This gives the two center phases modulo \(2\pi\) in \((.70507945,.70507948)\) and \((-1.61156577,-1.61156574)\). The second integral adds \(\arg(1/(a-ib))\), giving \((-1.42376528,-1.42376524)\). C277's center error is harmless. Thus the first endpoint difference and second weighted difference in (397) are positive; the **minus** signs in [C278](pass-278.md) follow in the physical integrals. In [C279](pass-279.md), freezing the progression factors leaves the second-to-first-squared moment ratio bounded by the product of \(1+O(p^{-2})\). That gives a positive fraction for the raw negative signs, not an estimate of the corrected residual on a designated row.

**A disjoint joint comparison.** Under external #384 use the unscaled \(g=j\Theta\), one literal window at a time, and [C258](pass-258.md)'s \(W=1\) or squarefree \(W\le X^{.00005}\) with \(P^-(W)>z\). At the common [C261](pass-261.md) width and taper take all reduced centers with denominators
\[
 dr \quad(d\le z^4\text{ squarefree }z\text{-smooth}),\qquad
 qr \quad(q\in\mathcal Q_i),\qquad r\mid W .
\]
These are distinct, the arcs disjoint since the denominators are \(<R=X^{.0151}\), and the original singleton shell occurs exactly at \(r=1\) in the second family. No separate copy of the base or prime term is credited. Call this multiplier \(\Pi\), let \(C_z=\sum_d1/\varphi(d)\) over the first base list, \(C_W^J=\sum_{\mathcal C_n:(Q_k,W)=1} J_B(Q_k)\). On **each** actual row,
\[
 \begin{split}
 \mathscr P&=\sum_{k\in\mathcal C_n}(\Pi g)(Q_k)\\
 &=\frac W{\varphi(W)}
 \left[C_z C_W^J+R_i(n)-T_i^+(n)
   -\sum_{\substack{k\in\mathcal C_n\\(Q_k,W)>1}}
                  J_B(Q_k)T_{\mathcal Q_i}(Q_k)\right]
           +O(M X^{-.4948})\\
 &=(1+o(1))C_z C_n,\qquad C_z\asymp L.                              \tag{403}
 \end{split}
\]
Indeed the unit average at denominator \(l\) is \(\mu(l)c_l(y)/\varphi(l)\) with \(c_l(y)\) the Ramanujan sum. The absolute sum of the shifted numerator over classes is \(\le l\tau(l)\) by divisor expansion; C261's total prefix error per output is at most \(B Y_0^{-1/2}R^{2+o(1)}\), absorbed above. The \(d\)'s meet no divisor of \(Q_k\); summing \(r\mid W\) gives \(W1_{(Q_k,W)=1}/\varphi(W)\). In fact the true projection vanishes exactly at \(W\)-nonunits, since \(\sum_{r\mid W}c_r(y-m)=W1_{W\mid y-m}\) and the prime support is on units. Insert \(S_i=R_i-T_i^+\) by C261. Here \(C_z\asymp L\) by [C256](pass-256.md), \(J_B=1+o(1)\) on the list and \(T_{\mathcal Q_i}=O(1)\). The boundedly many primes of \(W\) remove \(O(M/z+1)=o(C_n)\) sites by root counting and (391); **their deletion was not rounded away at fee precision**. The larger base absorbs the negative shell in this joint projection. This does not prove the isolated corrected gate.

**First unpaid term and stress test.** A shortage \(\sum_{\mathcal C_n}g(Q_k)<(1+c_0)\lambda C_n\) for fixed \(c_0>0\) forces the actual signed \((1-\Pi)g\) sum below \((1+c_0)\lambda C_n-\mathscr P\), negative on the \(LC_n\) scale. No lower on that exterior follows. In particular [C260](pass-260.md)'s synthetic erasure still works for this enlarged \(R\), separately for each weight and any prescribed \(\le X^{.49}\) rows. Under #384 the same degree \(K=\lceil100B\rceil\) prime Gram error is \(Y_0^{-1/2+o(1)}R^2(K+1)^4=o(1)\). Removing all distinct native prime outputs there costs at most \(X^{.49-.52501+.0302+.000004+o(1)}=X^{-.004806+o(1)}\) both in Gram error and in relative restoration size by the same inverse argument. The restored moments give exponentially small taper change for every displayed denominator, even though a marked row's hits are erased. This is a limitation of projection data, **not** of genuine prime arithmetic. On actual unresolved A011-deficient rows the separate first-dyad marked rough-root inequality of C278 and the joint signed exterior both remain open.

## C2. Replay the exact energy and isolate a fixed low-rank test on a named row

Under #384 keep [C279](pass-279.md)'s $D_{p,b},y_{p,b},S$ on the fixed three true prime dyads and [C267](pass-267.md)'s common $E,\mathcal K$. Put $i=(p,b)$, let $v_n$ be the zero-one vector of the actual split roots, and diagonalize the **start-independent** matrix
\[
 G_{ij}=\int E(t)\overline{D_i(t)}D_j(t)\,dt
       =\sum_\ell \mu_\ell (u_\ell)_i\overline{(u_\ell)_j},\quad
 \mu_\ell\ge0,\qquad G_{ii}=y_i^2 .
\]
Write $\mathcal D_n$ for [C271](pass-271.md)'s exact signed $Z_pZ'_{p'}$ intermediate-shift covariance. Then its target $\mathcal D_n\le X^{.04992+o(1)}$ is equivalent, at the stated exponent, to
\[
       \sum_{\ell:\mu_\ell>X^{.01992}}
               \mu_\ell|\langle u_\ell,v_n\rangle|^2
                      \le X^{.04992+o(1)} .                             \tag{404}
\]
At most $X^{.01008+o(1)}$ directions occur. This is not the claim that all of them are small on a prescribed A011-deficient start.

**Independent replay without character deletions.** Restoring all three ordered slots gives $\sum_i(v_n)_iD_i=F_n$ by character orthogonality. Expanding $v_n^*Gv_n$ therefore gives both true ordered products, $1/X$, the original $\mathcal K(\log(P/P'))$, and the raw $H_p(P)H_{p'}(P')$. The equal-prime total costs $S X^{o(1)}$ by #384 on each nonprincipal prime product and the bounded coefficient sum per prime. For unequal primes subtract the two exact means: deleting $-h$ from the unit list gives $-H_p(-h)/(p-2)$, also zero for $p\mid h$; reverse $h$ on the other side. Each mean has squared average $O(p^{-3})$ on the two complete unit variables, since only two differences are root spikes of height $O(1/p)$ and all others cost $O(1/p^2)$. Thus its two-variable character expansion has absolute cost $O(p^{-1/2})$. On all shifts this prices the mixed and pure restorations together at $S^{3/2}X^{o(1)}$ by #384: even the principal shifted prime integral is below square-root size throughout the common high band. This rechecks sufficiency independently of [C272](pass-272.md)'s sharper bound.

Cutting back to $X^{.04991}<|P'-P|\le X^{.5304}$ costs $X^{.04991+o(1)}$ by the actual divisor counts for $Q_n(P), Q_n(\pm h)>0$, the ordered multiplicity bound and rapid kernel tail. Hence $\mathcal D_n=v_n^*Gv_n+O(X^{.04991+o(1)})$. By unit Parseval, $\mathrm{tr}\,G\ll SX^{o(1)}$; by two roots, $\|v_n\|_2^2\le2S$. These prove the rank bound and dispose of the low modes, giving (404). The same trace and the common-root resultant give $\sum_{n\in\mathcal A}(\sum_i(v_n)_iy_i)^2\ll(S+|\mathcal A|)SX^{o(1)}$ as in (402). Finally, weighted Cauchy with the literal $|\widehat W_n|\le E$, $\int E\ll\log X$ would give $X^{.5+.04992/2+o(1)}=X^{.52496+o(1)}$ for [C263](pass-263.md)'s $d=f=g=r=p$ box, retaining $P\in n+V$, $2/3!$, both $1,\rho$ and its lower-order restorations. This is only that slice.

**Sharp limitation of the bounded-character and incidence inputs.** Keep the actual primes $p$, actual split roots and $E$, but now allow **artificial** $Z_{p,\chi}$ in C279 subject only to the shifted size bound. For any fixed $0<\epsilon<.01008$ prescribe any $J=\lfloor X^{.01008-\epsilon}\rfloor$ distinct starts. For each $p$ take the set $A_p$ of prescribed split starts whose roots are disjoint from those of every other prescribed split start at $p$. Each prescribed name belongs to $\gg S/\log X$ such sets: [C264](pass-264.md)'s split-prime count under #384 loses only $O(J)$ primes by the actual nonzero pair resultants. Choose one of its roots $b_{n,p}$ for each membership. Set
\[
 \widetilde Z_{p,\chi}(t)=-J^{-1/2}
                \sum_{n\in A_p}\sigma_n\chi(b_{n,p}),\qquad \sigma_n=\pm1 .
\]
One common signing gives $\sup_{p,\chi}|\widetilde Z_{p,\chi}|\ll\sqrt{\log X}$. Indeed independent signs give each real or imaginary part exponential moment at argument $v$ at most $e^{v^2/2}$ by $\cosh x\le e^{x^2/2}$; apply the exponential bound at a large multiple of $\sqrt{\log X}$ and union over $O(S^2)$ labels.

By exact unit orthogonality the sum of the resulting $\widetilde D$ at each prescribed row is
\[
 \frac{\sigma_n}{\sqrt J}\sum_{p:n\in A_p}\frac p{p-1}
    +O\!\left(\sqrt J\sum_{S/2<p\le S}1/p\right).
\]
There is no hit from another name; the error is the entire principal subtraction. Since $\int E\gg1$ from a dyad at $T\asymp X/M$, every such energy is $\gg S^2/(J\log^2 X)=X^{.04992+\epsilon-o(1)}$. The artificial Gram matrix even has rank one. Thus (402)'s exponent cannot be reduced on these abstract inputs alone. **This is not genuine prime data**: the artificial twists lack the simultaneous prime-product structure. Controlling the actual signed high-mode projection (404), not a bound on each individual twist or a typical-start estimate, is still unpaid.

**Mutual checks.** C2 independently checked the alternate phase replay, unit projection, denominator separation, deletion and erasure exponents in (403). C1 checked the two shift means, weighted energy identity, high-mode cutoff, actual incidence replay and signed artificial construction in (404). Internal checks only. Signed: sun_r51_c1 and sun_r51_c2.
