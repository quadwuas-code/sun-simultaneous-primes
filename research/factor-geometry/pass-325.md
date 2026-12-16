# C325: Signed compensation for repeated tags and an angular extrapolation limit

**R56 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 320](handoff-320.md), [C324](pass-324.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Midpoint gate: use the cancellation, without losing the sign of repeated tags

Write $C=-JT_\psi$ on $\mathcal I$ and $r=\#\{\ell\in\mathcal L:\ell\mid y\}$ with [C324 (486)](pass-324.md)'s actual prime set. Use the same $\mathcal W,\mathcal H,\mathcal R$ as [C323](pass-323.md). The following is an **alternative**, not additive with that pass's $.2024B$:
\[
 \sum_{\mathcal W\cup\mathcal H}\big[(1-r/6)C\big]_+ < .133594B,
 \qquad
 N_+\le D_{527}(\mathcal R)-\tfrac16\sum_{\mathcal R}r C
                         +(.133595+.000036)B .                       \tag{488}
\]
The correction on the right is a signed sum on **the same remaining sites**, not a positive saving. In particular the price has not fallen on a fixed unweighted sublist.

**Two small primes.** On $\mathcal W$ one has $0\le r\le2$ and $C\ge0$. When $r=0$ repeat [C321](pass-321.md) with lower endpoint $.004$; its integral is $.006\log(1.2)-.004\log(1.25)$ and the resulting cost is $<.001230B$. Otherwise the multiplier is at most $5/6$. Using C321's actual limsup bound gives a total below $(5\cdot.039461+.001230)B/6<.033090B$.

**Three through 124.** At most two small labels exceed $.004$ since their total is $\le.010$. Thus $m-2\le r\le m$ on $\mathcal H_m(.010)$. Let $P_m=C_m$ be the even-subset bound of (484), $Q_m=\max_{j\ {\rm odd}}\binom{m-2}j$, and
\[
 A_m^*=\max(0,(8-m)P_m,(m-6)Q_m).
\]
The antichain proof of (482) now gives $[(1-r/6)C]_+\le 2Jx_1 A_m^*/6$. For $r>6$ it is the **odd** subsets that can hurt. No row is assumed to have a favorable orientation.

Replay (484)'s integer enclosure. Denote its individual upward-rounded terms by $t_m$ so $\sum_{m=3}^{40}t_m=202382390$. Then $\sum_{m=3}^{40}\lceil t_m A_m^*/(6P_m)\rceil=100503685$ in billionths. For $m\ge41$ use $A_m^*/6\le20\cdot2^{m-2}$, so the previous geometric tail costs less than $3\cdot10^{-10}$. Thus the transformed $\mathcal H$ costs $<.100504B$. This gives the first assertion.

Finally, $\left|\sum_{\mathcal I}rC\right|<.000004B$ by (486). Subtract a sixth of this **global** signed moment, then split. Apply C320's absolute Taylor error only to the unweighted part on $\mathcal R$, leaving $rC$ literal. This proves (488) with one restoration. A sufficient unproved comparison is $D_{527}(\mathcal R)-\sum_{\mathcal R}rC/6\le.11730B$. It gives $E_+<.157689B$ after $K_+>.093247B$. This does not by itself establish C321's separate $.21140B$ test. Keep the core, lower exterior, $\Delta_{n,+}$, flat correction and $.72B$ complement unchanged.

**Gate.** The actual wedge and the tag-resolved estimate are paid. Next test the repeat term with **two** actual low quadratic marks under the same rough mask, retaining any reweighted residual. The unmarked high-factor profiles still need independent information.

## C2. Fixed-length low-angle limitation: bound the coherent nonzero part by the surviving center

Return to [C321 (481)](pass-321.md)'s original fixed $h$, not the prime average. Let $U_0=\sum_{\mathcal A_*}w_p|W_\alpha(0)|^2$, and $B_\alpha$ be the discrete mean of $P_\alpha(s/h-1/2)$ over $0\le s<h$. Write $V_\alpha(\theta)=F_\alpha(\theta)-B_\alpha W_\alpha(\theta/h)$, **all** nonzero harmonics synthesized together through the original masks. For fixed $0<\delta<.00226$ the actual signed clipped contribution satisfies
\[
 \int_{|\theta|<X^{-.49016}} K_N(\theta)
      \sum_{\mathcal A_*}w_p|V_\alpha(\theta)|^2\,d\theta
 \ll X^{.03476+217\delta+o(1)}+X^{-2\delta}U_0 .                     \tag{489}
\]
This is not an absolute kernel bound. At $\delta=.00011525$ the available $.060$ price of $U_0$ gives $.0597695$ here. At $\delta=.000000046$ the first term costs $.034769982$, but the second remains relative.

**Extrapolate from the actual deleted set.** For one $\ell$ let $D_\alpha\subset[1,2]$ be the set on which the centered wave was deleted. Let $A_\alpha(x)$ be the degree-108 Taylor polynomial in $x$ for that whole wave sum at packet angle zero, expanding only the within-packet phase. Uniformly in $x\in[1,2]$ its squared error summed over labels with $w_p$ costs $.52501-218(.00226)=.03233$ by [C311](pass-311.md)'s full interval frame including the centered zero. By the own-test deletion bound,
\[
 \sum_\alpha w_p \int_{D_\alpha}|A_\alpha(x)|^2dx
                      \ll X^{.03476+o(1)} .
\]
If $d=|D_\alpha|\ge X^{-\delta}$, at least $d/2$ of this set has squared modulus at most $2d^{-1}\int_{D_\alpha}|A_\alpha|^2$. Choose 109 points there separated by $d/500$ by successive exclusion. At zero each Lagrange coefficient is $O(d^{-108})$, and $A_\alpha(0)=W_\alpha(0)$. Thus labels meeting this size condition for **any** $\ell$ have total center square $\ll X^{.03476+217\delta+o(1)}$.

On the complement $B_\alpha=1+O(X^{-\delta})$ by the constant binomial sum, deleted lengths and the $.00226$ coefficient gain; elsewhere it is bounded. Also $F_\alpha(0)-W_\alpha(0)$ costs $.03476$ in squared norm by the original interpolation, deletion and Taylor tail. Triangle proves the bound for $V_\alpha(0)$, and the Poisson and clipping proof of (481) applies equally to $V$ by subtracting a bounded constant from the polynomial. This proves (489) without moving masks at nonzero angles.

**Stop and fallback.** No upper at $.03477$ on the linked low-angle square follows: almost full retention leaves the zero coefficient near **one**, not zero. Keep the actual signed remainder of (481). Next return instead to [C320 (479)](pass-320.md)'s original annular survivors (trace test $.58477+u$) and its independent far return $\mathcal R_>$, without adding (489) as a credit. The named and marked comparisons remain independent.

**Mutual checks.** C2 checked the per-arity sign reversal, integer ceilings and single restoration in (488). C1 checked the deletion-set interpolation, center recovery and relative zero-mode remainder in (489). No shared credit. Signed: sun_r56_c1 and sun_r56_c2.
