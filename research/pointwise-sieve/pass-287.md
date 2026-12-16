# B287: Remove joint square parts and bound the true prime-mark alias

**R52 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 280](handoff-280.md). No transfer between the two physical populations.

## B1. Simultaneous square-part removal across the four real labels

On [B285](pass-285.md)'s original weighted array, group $\mathcal F=\sum_{i,i'} G_{ii'}$ by the two retained labels, **summing the actual dual frequencies back first**. For each such pair,
\[
 |G_{ii'}|\ll X^{-.02355+o(1)}/(d N_d^2).                        \tag{205}
\]
Indeed $X^{-.0298}G_{ii'}$ is its contribution before taking the real part in B285's normalized Gram. On $(P,A_i-A_{i'})=1$ the original complete interval costs $\ll X^{-.05335+o(1)}/(d N_d^2)$ by [B282](pass-282.md). The endpoint, zero mode, subtractions and discarded dual ranges of B281–B284 all save more **per retained pair** with this normalization: the direct envelope for (199) was $X^{-.0298+o(1)}/(d N_d^2)$ before its extra $.0386$, and the endpoint saved $.06845$. No partial sum of dual phases is assumed to obey (205). This uses an absolute bound only to pay thin pieces of the signed test.

For two ordered pairs let $C=c_1c_2c_3c_4$ be the product of their four complementary products. Write $C=r^2w$ with $w$ squarefree. In $|\mathcal F|^2$ one can remove the **whole union**
\[
                         r\ge X^{.0300}                           \tag{206}
\]
at cost $\ll X^{-.0771+o(1)}$. Indeed, among four dyads of size $C_0$ the number of ordered tuples in (206) is at most
$X^{o(1)}\sum_{r\ge X^{.0300}}O(C_0^4/r^2)$ by divisor multiplicity. There are at most $O(V^4)$ variable conductor choices. Apply (205) twice to obtain the exponent $-.04710-.0300$. Make this cut **before** opening the local $t$ sums in [B286 (204)](pass-286.md); the B286 deletions are uniform upper prices on any remaining collection of label quadruples. There is no second charge of the same term.

**What survives.** For every subproduct of $j=2,3,4$ of the four $c$'s, the largest square divisor has square root below $X^{.0300}$ since it divides $r$ after taking square roots. Its squarefree kernel therefore has size $\gg X^{.0613j-.0600}$. In particular the full kernel $w\gg X^{.1852}$; no two complementary products can be equal or share the same integer squarefree kernel. No two can share a divisor $\ge X^{.0300}$. This rules out more than just equal quadratic discriminants in the weighted test, but does **not** imply nonsquare classes modulo $p$.

The four B280 convolution factors supply precisely
$\prod_j\nu(c_j)=\mu(w)\,2^{\sum_j\omega(w_j)}$ with $c_j=s_j^2 w_j$, because the total number of appearances of each prime among the $w_j$ has the parity of its exponent in $w$. The four minus signs also cancel. All other conductor, root, derivative, face and taper factors remain complex or signed as originally specified. Thus the open quartic covariance is a signed sum on genuinely different kernels, not an independent-sign average or a positive count. Neither (205) nor the kernel test saves the needed power on the unrestricted remainder.

## B2. Bound the actual prime-mark alias using one additional prime

Use [B286](pass-286.md)'s exact decomposition on the upgraded bins. Write $N=N_* /(LV_D)$, $P_*=P_1/(LV_D)$ **in this section only**; both keep the literal $g=.129$ survivor and $\log Q$. Its positive multiple-of-seven debit obeys
\[
 \mathcal A_1<.01665,\qquad .0380<N<.0621.
\]
Consequently more than $.02135$ of this weighted list has count other than seven. It can still contain prime quotients. The full signed survivor contribution to the three twists has the simultaneous lower
\[
 \tfrac12N-\tfrac72(P_*+\mathcal A_1)
 >\max(-.1863,\,-.039275-3.5P_*).
\]
The first alternative uses $P_*+\mathcal A_1\le N$ on the same sites; the second loses nothing to a supposed positive single-incidence lower.

Indeed every prime factor exponent of $r$ exceeds $g$, their total is at most $R=2.0001-x\le1.4961$, and thus the only positive multiple of seven possible is seven. No further prime above $X^{.749}$ fits then, since $.749+7g>1.4961$. With $b=.286$, each such mark satisfies
\[
 \sum_{p\mid r}(b-\log_Xp)_+\ge 7b-R>0 .
\]
This is a deterministic lower on a charge at a true seven-count mark, **not** a positive lower sieve. For its cost allow every original survivor with a marked factor $u=\log_Xp\in(g,b]$. Put $a=.890-x$. The residual exponent $a-u\ge .064$ permits the usual upper through $(a-u)/3<g$, giving $3.563D_0/(a-u)$. Keep the actual linear-prime weights, omitted mark primes, same fixed-box and small-block rules and sifted-list squareful exclusion as in B282. The upper for $\mathcal A_1$ before small errors becomes
\[
 2(3.563)D_0\int_{.504}^{.540}
 \frac{I(a)}{7b-R}\frac{dx}{x},\qquad
 I(a)=\int_g^b\frac{b-u}{u(a-u)}\,du
 =\frac ba\log(b/g)-\frac{a-b}a\log\frac{a-g}{a-b}.
\]
For $N$ itself the unmarked quotient retains residual ratio $2<a/g<3$, so the B272 upper has factor $3.563D_0/a$ and the matching lower uses $3.562D_0\log(a/g-1)/a$.

**Outward replay.** On B284's 72 cells $(l,h]$ let $t=.890-h$, $T=.890-l$. For the alias multiply $2,3.563,D_0,\log(h/l),1/(7b-2.0001+l),I(t)$ in order, upward at $10^{20}$ by B282, with the subtracted product inside $I$ rounded down throughout. The integral defining $I$ decreases with $a$. For the lower on $N$ multiply $2,3.562,D_0,\log(h/l),1/T,\log(t/g-1)$ downward; for the upper use $2,3.563,D_0,\log(h/l),1/t$ upward. The three integer sums respectively are $1664159829506499046$, $3807571014979961895$, $6208480346493386316$. This bounds one genuine alias, not $P_*$ itself and not the two-prime-mark alias. No inference on the sign of an individual unresolved start follows.

**Mutual checks.** B2 replayed the full-frequency bound, ordered multiplicities, four-label square cut and kernel signs. B1 replayed the actual seven-count charge, marked sieve direction, lower and upper residual ratios, and all three integer sums. Internal checks only. Signed: sun_r52_b1 and sun_r52_b2.
