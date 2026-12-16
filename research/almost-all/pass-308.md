# A308: An all-arity short transfer and four nearby rough alternatives

**R54 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [A307](pass-307.md), [Council 300](handoff-300.md). Separate classical tests. No newly certified start.

## A1. All divisor arities at once, at the price of an explicit small-prime overlap

Use [A307](pass-307.md)'s actual $D_{\rm block}$, short guards, weights and $u$. Write $D_{\rm block}[\mathcal E]$ on any chosen sublist of its triples $E$. Let $V_E(x)=L_E(x)+H_E(x)$, with **all** $d$ in that expansion. Put $B=e^{bU}$ and $t_*=\exp(c_*\ell^3\log\ell)$ according to one of the following choices:

* $b=.75$ throughout the block, $c_*=.12$ for $\delta=.49$ or $.24$ on the $\delta=.98$ profile.
* $b=.018$ on the shorter $E\le e^{.006U}$ part, $c_*=\delta$.

In either case
$$
 D_{\rm block}[\mathcal E]=
 -\sum_{\substack{k\in V_s,\ E\in\mathcal E:\ E\mid x,\ u>B/E\\
                  x\ {\rm squarefree},\ P^-(x)>t_*}}
 a_k A_{B/E}(u)V_E(x)+o(M_n).
 \tag{308.1}
$$
Here $k$ ranges over the actual $V_s$ and only $E$ is in $\mathcal E$. The right side keeps all mark multiplicities. It requires at least three additional primes below $E$, since $B\ge E^3$, and $\Omega(x)\ge8$: $Ed u$ still needs a complementary prime when $u$ has only three factors since $Eu=X^{o(1)}$ and $d\le Z$. On the **full** block this replaces A307's high-arity term with an explicit larger overlap that includes $t_*<P^-(x)\le t$. Those sites are not in $\mathcal I_n$; no part of this weighted test is inferred from [A289](pass-289.md)'s old small-prime removal or counted as a second credit. The second choice needs no such extra shelf.

**Signed main for all arities.** For $Z/E\le v\le Z$,
$$
 \sum_{\substack{d\le v\\P^-(d)>E}}\mu(d)g_d\ll_A L^{-A}
$$
for any fixed $A$. To see this without imposing a product of all omitted primes as a small modulus, convolve the unrestricted coefficients with $h(m)=\prod_{p^j\Vert m}g_p^j$ supported on integers having all prime factors at most $E$. The Euler factors cancel there. We have $\sum_m h(m)m^{1/\log E}\le\ell^{O(1)}$ by $g_p\le2/(p-1)$, the fixed small local fractions $\le1/2$ and Mertens. Indeed $g_p p^{1/\log E}$ is uniformly bounded away from one by splitting at a large fixed prime. The tail $m>X^{.01}$ is exponentially small in $L/\log E$ even times the crude $L^{O(1)}$ absolute mass of unrestricted terms. Below that split apply [A272](pass-272.md)'s harmonic hyperbola as in [A279](pass-279.md) at $v/m>X^{.47}$. Thus the same signed estimate holds on weighting the band by $A_{Z/d}(E)$, a combination of eight prefixes.

**Physical cost.** Mark each $v'\mid u$ with $v'\le B/E$. Initially drop squarefreeness and exclude primes through $t_*$ at even order $2\lceil\kappa\ell/(2\log\ell)\rceil$ with $\kappa=2.002$ or $1.001$ for the respective profiles. All moduli through the first omitted label $e$ satisfy
$$
 Ev'd e\le B Z t_*^{(\kappa+o(1))\ell/\log\ell}<R
$$
since $b+c_*\kappa$ is $.99024$ or $.99898$. Their labels are disjoint. The complete mass in $E,v'$ and retained $e$ is $\ell^{O(1)}$, so the signed main above suffices. For the unsigned omission use
$\sum_{Z/E<d\le Z}^{\rm sf}g_d\le L^{b_0-1+o(1)}$ by A289's large-prime split with $\log E\le U/4$ and $b_0=1.5$ or $1$. The factorial then costs $I L^{b_0-1-\kappa+o(1)}$, below each respective floor. Grouped errors and squarefree restoration are as in A307 since $t_*>e^{\ell^2}$. Thus $\sum a_k A_{B/E}(u)V_E(x)=o(M_n)$ on this expanded list. At $u=1$ the original guards on the output hold automatically except the high-arity tail, negligible by A307. All $1<u\le B/E$ vanish. This proves (308.1).

Only a joint reduction: pricing the negative overlap at $.005M_n$ over the block is still open, with [A307](pass-307.md)'s other prices and $F_\delta$ retained. No isolated edge or high-$J_n$ conclusion.

## A2. Four distinct nearby replacements per genuine adverse layer, before the final tests

Use [A304](pass-304.md)'s marked classes $\rho=(n,h,q,r,p,\mathrm{root})$ and [A307](pass-307.md)'s actual $J$ lists. Work only on profiled cells of $\mathcal H$ here; keep off-profile payments exact. Partition the physical interval $l,l-h\in V$ at each $n,h$ into consecutive boxes of length between $X^{.52494}$ and $2X^{.52494}$, absorbing the last short piece. For every root, box and integer layer $1\le i\le d_\rho$, take as adverse sites precisely
$$
 t\in I_-,\quad t\mid y,\quad y/(qrt)\ \text{prime},\quad a_\rho(l)\ge i .
$$
These have **both true linear primes**, the first cofactor sign and every original test. To each such site one can assign four distinct $l'$ from that box and class on the $J_+$ list, with no reuse within the layer. Each assigned $y'=n+l'^2$ has only one distinct terminal prime. These are rough alternatives, **not** guaranteed surviving labels or Sun witnesses.

**Local costs.** Use counts (unit weight and one layer) in [A305](pass-305.md)–[A307](pass-307.md). The same estimates hold on each box: the common root length before local factors is
$\gg X^{.52494-.104-4/2200000}/p$, with exponent $.42093818\ldots>.4209$ before dividing by $p$, so all relative errors and strict margins fit. Denote the A305 counts by $R_\pm$. Each layer has at most $.01526 R_-$ true adverse sites, whereas the $J_+$ list has at least $.02504R_+$ entries.

**Remove duplicate terminal sites.** For each $t\in I_+$ remove the entries where any other prime $t'\in(Y/z^2,Y]$ divides $y$. Neither prime can equal $p$: in a nonempty class $d_\rho>0$ forces $p\nmid y$ throughout by the original gcd. On simultaneous roots of $t,t'$ upper-sieve just the A305 tests by the [A306](pass-306.md) square at radius $U^7$. Its denominator is at least $(1/7-o(1))/V_*$ by the mean-log bound $\mathbb ET\le6+o(1)$ on that small-prime product. Rounding summed over both primes costs $X^{.208+o(1)}U^{14}$ per class, negligible against the positive profiled $R_+$ since
$$
 pqr X^{.208}U^{14}\le X^{.27+4/2200000+.208+14(.003018)}< X^{.52026}.
$$
Here $pU^{14}$ increases with $p$. The main divided by $R_+$ is at most
$$
 \frac{7+o(1)}{1-10^{-6}}\sum_{Y/z^2<t'\le Y}\gamma_{t'}
 \le (7.001)\frac4{228798}<.00013
$$
by the two-root bound and Mertens over primes. Hence at least $.02491 R_+$ distinct positions remain, exceeding $4(.01526 R_-)$ whenever $R_->0$ by the profiled ratio. This proves the assignment by ordering each list.

**Exact return.** Call an assigned alternative good only when the same layer passes $a_\rho(l')\ge i$ **and** $y'/(qrt')$ is prime, now writing $t'$ for its own terminal prime. Use the first good one if any. No true favorable layer is spent twice across roots because the true least $p$ and the two small marks of $y'$ are unique at fixed $n,h,l'$. Let $U_4$ sum the true adverse weights $w_h W_l$ in layers with four failed alternatives, $F_*$ the weight of all unused true favorable layers on the profiled cells, and $\Xi_{\rm ex}$ the exact off-profile difference in [A304](pass-304.md). Then
$$
 \Xi=U_4-F_*+\Xi_{\rm ex}+\mathcal E_{\rm mov},\qquad
 \mathcal E_{\rm mov}=\sum_{\rm matched}w_h(W_l-W_{l'} )
 \ll\#E\,H X^{.52494+o(1)} .
$$
Indeed $W_l=\log x\log y$ has derivative $O(L/M)$ and there are at most $O(\#E\,HM X^{o(1)})$ true layers. The remaining sufficient upper is $U_4-F_*+\Xi_{\rm ex}\le .0000248D+2\mathcal E-\mathcal E_{\rm mov}$. No independence of the four failures is assumed; the arithmetic comparison remains open.

**Mutual checks.** A2 checked A1's truncated Euler convolution, two profile supports, retained physical shelf, disjoint marks and tail. A1 checked A2's local interval margins, common-root lifts, double-terminal deletion, assignment and signed log return. Internal checks only. Signed: sun_r54_a1 and sun_r54_a2.
