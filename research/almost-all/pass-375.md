# A375: Heavy prime deficits and genuine block rate imbalance

**R61 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 370](handoff-370.md), [A374](pass-374.md). Separate classical comparisons; no new prescribed start. Checkpoint only, not council.

## A1. What would be required for unpaid same-prime demand

Keep each [A371](pass-371.md) row and parameter separately. Write $D_p=(P_{2,p}-N_{{\rm all},p})_+$ on the repaired physical $s$ lists, and $\rho_p=\rho(\{p\})$ from [A374](pass-374.md). Take $D_p/S_{0,p}=0$ for zero denominator: every actual positive is covered. Call a prime heavy if
$$
 D_p>.00159\,S_{0,p},\qquad D_p>M_n\rho_p/L .
$$
If the heavy set has $\rho$ mass at most $.00159$, the signed gate holds: the light primes cost at most $.00159\sum S_{0,p}+(M_n/L)\sum\rho_p$, and on heavy primes apply A374 to $S_{0,p}$ itself. The total in $M_n$ units is at most
$$
 .006904\cdot .00318+o(1)<.000022
$$
eventually, even after [A371](pass-371.md)'s absolute strip return.

Thus an excess would require **more than** $5\cdot10^{-7}X^{.490001}$ heavy primes above $X^{.490001}$. Indeed by [A278](pass-278.md) the initial segment through that cutoff has $\rho\le10^{-6}/(.009\log(10/9))+o(1)<.001055$. Each later atom is at most $1040 X^{-.490001}$ by $g_p\le2/(p-1)$. Each heavy prime has a genuine positive site and hence $g_p\ge1/(p-1)$ by the linear unit test. Since $M_n\gg H_s L^{-1.90}$ and $a_k\ll L$, it needs $\gg X^{.009}/L^{3.90}$ distinct positive offsets, even after subtracting the available negatives in weight. This does not assert such primes occur.

**375 gate not met; freeze except audit.** We cannot exclude that set or prove $\sum_p D_p\le.000022M_n+o(M_n)$ directly. The first missing genuine return in (374.A1) includes the remote $c$ list: its middle $f'$ is smaller than **any** same-$p$ positive middle $f$ by a factor $>e^{.10U}$ since $C'>1/2.296$ and $A<.02$. For its six-mark label $j$ and $d$ the missing companion must have scaled log $r$ with $A'+C'\le r-d\le B'+C'$ by [A342](pass-342.md). But $4s'/U<A'+C'$, so adjoining that prime to $jpf'$ already exceeds $R$ before testing the actual remaining prime $Q$ and all physical flags. This is a limit of the grouped comparison, not a proof that no usable negatives exist. No square-only $.0098M_n$ or broader result.

## A2. What rate imbalance would actually be needed

At each full high-activation block use [A374](pass-374.md)'s $J_{\rho,\pm}$ and put $r_{\rho,\pm}=C_{\rho,\pm}/J_{\rho,\pm}$ (zero for empty lists). These are genuine **unused** fractions. Then
$$
 d_J=\sum_{\rho\ {\rm in}\ J}(J_{\rho,-}r_{\rho,-}-J_{\rho,+}r_{\rho,+}).
$$
On profile $J_{\rho,+}\ge1.044 J_{\rho,-}$ since $2.9999(.013925)/.040013>1.044$. A profiled positive summand requires $r_{\rho,-}>1.044 r_{\rho,+}$. Retain the exact ratio and all off-profile terms in $d_J$.

**Normalize before interpreting that gap.** With $D$ from [A310](pass-310.md),
$$
 \sum_J W_J\sum_{\rho\ {\rm in}\ J}J_{\rho,-}
 \ll H L^2\sum_E C_n^2/N\ll L^2 D/\lambda^2 . \tag{375.A2}
$$
Indeed all slots avoid the bad residues $B_p=\{i\bmod p:p\mid(n+i)(n+i^2)\}$ through $z$, at both $u$ and $u-h$ since $q',r'>z$. At each $u,h$ the number of slot labels is bounded absolutely: every tag divides $x'y'$ and exceeds $z$, roots are forced and there are four layers. Write $\nu_p=|B_p|\le3$ and $c_p(h)=|B_p\cap(B_p+h)|$. The [A305](pass-305.md) upper on the entire interval costs
$$
 \ll N\prod_{p\le z}(1-2\nu_p/p+c_p(h)/p)
$$
per lag, since $z^{50}X^{o(1)}$ fits and a zero factor blocks the row at that lag.

The product summed over $0<|h|<H$ equals
$$
 2(H-1)\prod_{p\le z}(1-\nu_p/p)^2+O(L^9).
$$
Keep $p\le5$ as a bounded periodic factor; above 5 expand by the subset selecting $c_p(h)/p$. Since $\sum_{h\bmod p}c_p(h)=\nu_p^2$, CRT gives the displayed mean. The interval rounding per subset is bounded by an absolute constant times the product of $\nu_p^2/p$ over it, totaling $O(\prod_{p\le z}(1+9/p))=O(L^9)$. Now the single-site product is $\asymp G_z(n)/L$ by [A271](pass-271.md), so its $C_n$ lower proves (375.A2). No independence of lag flags was assumed.

Thus blocks with $(d_J)_+\le\lambda^2 L^{-3}\sum_\rho J_{\rho,-}$ together cost $o(D)$. Beyond these and [A372](pass-372.md)'s absolute cut, the first missing bound is on the **actual** larger-block rate imbalance after all prime, layer and consumed-copy tests.

**Gate not met; freeze except audit.** Neither the true weighted positive excess $\le.000000078D$ on this partition nor $A_*-P^{\rm rem}\le.000000089D$ is proved. No genuine excess or Hall obstruction is exhibited. Keep [A370](pass-370.md)'s high, other narrow, wider and native allocations separate, with the signed error and original flagged return once.

**Mutual checks.** A2 checked A1's heavy-prime measure, atom bounds, offset multiplicity and missing companion. A1 checked A2's actual unused fractions, four layers, lag CRT mean and native normalization. Internal checks only. Signed: sun_r61_a1 and sun_r61_a2.
