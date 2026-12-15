# C080: Signed recovery thresholds, a shorter local test and the remaining marked gap

**55/100 (+0).** The completed local model can be used in a genuine-prime transfer. It raises the guaranteed exceptional exponent and shortens the block length in [C075](pass-075.md). We also give a separate candidate and signed-band test on the actual medium mask. These are internal deductions. An absolute exceptional bound can still contain every composite short failure; neither a relative saving on that whole mask nor recovery of any prescribed one follows.

## C1. Transfer the completed model on the original or a translated shell

Take $Z=X^\zeta,\ \zeta=10^{-8},\ L=\log X$. Use the **same** $K\ge1$ dominating the absolute powers in [Peluse–Prendiville, Theorem 1.2](https://arxiv.org/pdf/2003.04122v2#page=2) as in [C074](pass-074.md), including the small-size alternative. For fixed $\tau$ let
$$
 0\le\tau\le .000027,\quad Y=\lfloor X^{1-\tau}\rfloor,\quad H_Y=\lfloor\sqrt Y\rfloor,\quad
 \xi=\min\{.00001,(.0000447-\tau)/4\},\quad D_*=X^\xi.
$$
For every fixed
$$
 0<\alpha\le \min\{.16\zeta,\ .65\xi/K\},                                      \tag{11}
$$
in **each** block $(A,A+Y]\subseteq(X,2X]$ of integer starts all but $O(YX^{-\alpha})$ have
$$
 \gg H_Y X^{-\alpha/2}L^{-C}
 \quad\text{genuine pairs at } H_Y/2<k\le H_Y.                               \tag{12}
$$
For $\tau=0$ the same conclusion also holds in the **separate medium window** of [C076](pass-076.md), $\sqrt{2X}<k\le\sqrt{5X/2}$, with the stated $W_2$. One can take the union of these two exceptional sets; the offsets need not coincide between the two tests. For $\tau>0$ we make no claim about the medium window translated to a new length.

At $\tau=0$ or the old $\tau=.000001$, (11) replaces the C074–C075 ceiling $\min(10^{-16},.0000059/(K+1))$ by $\min(1.6\cdot10^{-9},.0000065/K)$. Both entries increase for the same $K$; the ratio of the **first** entries is not a claimed ratio of the actual minima. The new endpoint $\tau=.000027$ gives offsets of order $X^{.4999865}$. No numerical value of $K$ or practical onset is asserted.

### Renew the analytic inputs

Write $m=A-Y$, so that translated starts lie in $(Y,2Y]$; all arithmetic uses the original $n,P=n+k,Q=n+k^2$. Use [C065](pass-065.md)'s $W(k)=w(k^2/Y)$, or $W_2$ in the medium case. Let $v$ be smooth, one on $[1.2,4.5]$, compactly supported in $(1,5)$, with values in $[0,1]$. For the model of [C079](pass-079.md) (7) change only the quadratic height to $(X/Y)Z$, keeping conductors $\le Z$ and cutoff $.00016$. Call the resulting factor $B_Y$, and choose the [C078](pass-078.md) completion $V$ for this list's outlier, if any. Define
$$
 h_s(x)=v((x-m)/Y)(\Theta(x)-V(x)B_Y(x)),\qquad
 M(n)=\sum_k W(k)\Theta(P)V(Q)B_Y(Q).
$$
Here and below $W$ means the chosen bump. The output support of the deposit is inside the plateau, $X<x\le5X$ throughout the support of $h_s$, and $\|h_s\|_\infty\le X^{o(1)}$.

* The new quadratic family fits the separation and repulsion calculation of C075 with $F=X^\nu,\ \nu=.000028$. Indeed $(X/Y)Z<F$, $99\nu<.94$, $1/(100\nu)>357$, $704\nu<.02$ and $1/(44\nu)>811$. Thus the same two estimates $10^{90}e^{-1/(100\nu)}$ and $10^{90}(704\nu\eta)^{1/(44\nu)}$ are below $10^{-4}\eta$ in their respective cases. The larger cutoff $.00016$ fits the count as in C079. Use $F$ only for the bound, not to add characters to the actual list. With no in-list outlier the mass bound follows by omitting any outside outlier and taking $\eta=1$ for the model.
* C079's linear AP argument on the **whole parent shell** still costs $O(X^{1-.000028})=O(YX^{-.000001})$ starts even if all fall in this block. As in C075, the per-class formula remainder divided by $H_Y$ is $O(X^{-.01+\tau/2}L^2)$, the normalized discarded-wave mean square remains $O(X^{-.0000448}L^{O(1)})$ since the length factors cancel, and interpolation with mesh $H_Y X^{-.000006}$ is unchanged. The upper interval endpoint in the medium case is $O(\sqrt X)$, sufficient for all those estimates. The arithmetic argument of C079 is rowwise, costs $O(H_Y X^{-.000003} Z^{230+o(1)})$, and uses the exact $w$-factor before estimating suppression. The remaining waves use the positive majorant, not their variation. No CRT exceptional rows enter.
* Discard suppressed rows only if their outlier conductor $w>X^\alpha$. By [C068](pass-068.md) these require $w/(w,24)\mid n$, costing at most $24Y/w+1$. Otherwise the same effective conductor bound gives $\eta\gg X^{-\alpha/2}/L$. On every remaining start,
$$
 M(n)\gg H_Y X^{-\alpha/2} L^{-C_0}.                                       \tag{13}
$$
These steps use no Siegel lower bound.

### A signed bound on the actual submask

Let $E$ be **any** subset in the block, $N=|E|$, with the raw deposit $R_E(x)=\sum_{n\in E,k:Q=x}W(k)\Theta(P)$. Uniformly,
$$
 \boxed{\displaystyle
 |\langle R_E,h_s\rangle|
 \ll X^{o(1)}\big(NH_Y Z^{-5}+Y\sqrt N Z^{-1/6}
                       +Y H_Y X^{-.99\xi/K}\big).}                          \tag{14}
$$
This does not insert any other filter into the linear prime sum. The three terms correspond to the following frequency estimates.

**Inner arcs.** For $q\le Z$ and $|\theta|\le Z/(100Y)$ the transform at a reduced $b/q+\theta$ is $\ll YZ^{-8}L^{O(1)}$. Use [C072](pass-072.md) (17) translated as in C075, with common explicit-formula height $(X/Y)Z^{10}$. The variation cost $O(Z)$ leaves $O(YZ^{-9}L^2)$ per residue; discarded zeros cost $O(YX^{-.00016}(X/Y)Z^{10}L)$, smaller. On $x=m+Yu$ the higher retained waves have derivative in $u$ of magnitude at least $(1/5-2\pi/100)|\gamma|Y/X$ for $|\gamma|>(X/Y)Z$, with fixed higher derivatives $O_j(|\gamma|Y/X)$. Ten integrations and C074 (23) cost $O(YZ^{-10}L^8)$. For the model, the complete-period identity of C078 applies with the residue modulus and the wave conductor both $\le Z$; the unit-lift argument of [C067](pass-067.md) gives exactly the required class means. Incomplete periods after partial summation cost $O(Z^{461}L^{O(1)})$ per residue: sum $dZ^2$ over $d\le Z^{229}$ with variation $O(Z)$, using the joint wave bound. This is $o(YZ^{-9})$. Sum over at most $Z$ classes. The inner contribution follows by measure $O(Z^3/Y)$ and $\|\widehat R_E\|_\infty\ll NH_Y L$.

**Middle arcs.** Use [C073](pass-073.md)'s taper $\lambda$ on all reduced centers through $D_*$ at width $D_*/Y$, one at half-width. Outside the inner arcs, on its support,
$$
 \int_{\rm middle}|\widehat R_E|^2\ll YN Z^{-1/3}X^{o(1)}.
$$
Here are the parameter checks for C074 (24) and C075 (32), without assuming any AP control on $E$. Since $D_*\le X^{.00001}$, we retain C074's full auxiliary list and use (25) on the **whole** parent shell at each $t=O(\sqrt X)$. The squared integrated explicit remainders are $O(N^2 X^{.98}D_*^7 L^4/Y)$, and the discarded-wave cost is
$$
 \ll YN X^{-.0000448+\tau+4\xi} L^{O(1)}
 \le YN X^{-.0000001}L^{O(1)}.
$$
Both are smaller than the target. The loss $X/Y$ in the second estimate is included. For retained waves at $q>Z$, use C072's $q^{-1/6+o(1)}j^{-5/6}$ matrix bound with the same distinct-frequency grouping and large sieve $Y+D_*^2\ll Y$. For $q\le Z$ but $Y|\theta|>Z/100$, low heights $G=|\gamma|\sqrt Y/X\le Z^{7/10}$ give $O(N^2 Z^{-7}X^{o(1)})$ after five integrations. Larger heights use C075's second mixed derivative on the translated short window, of size $\asymp 1/(XY^{5/2})$, giving stacked bound $O(YN X^{-2a_\rho}G^{-1/2})$ per distinct-frequency group. In the **medium** window use instead C076's first mixed derivative and $O(YN X^{-2a_\rho}G^{-1})$ (here $Y=X$). The full-shell off-diagonal cost $(1+G)D_*^4$ is negligible in either case as $G\ll X^{.01}$. The same $j^{-5/3}$ summation and joint $O(L^8)$ wave bound apply. Since $Z^{-7/20}\le Z^{-1/3}$, the asserted energy follows. Cauchy with $\|h_s\|_2\le Y^{1/2}X^{o(1)}$ gives the second term of (14).

**Exterior.** Let $\Pi$ denote the tapered multiplier. Clip $(1-\Pi)h_s$ to $(m+Y,m+5Y]$, obtaining $h_0$. As in C073 (19), the Fourier transform on the inner halves of the $D_*$ support arcs is $O(YD_*^{-10})$ by Schwartz tails (the support gap is fixed). We need the physical bound $\|h_0\|_\infty\le X^{o(1)}$, not a general assertion on arbitrary projected functions.
* For projected primes the C075 calculation with height $(X/Y)D_*^6$ has error per class
$$
 \ll D_*(XL^2/((X/Y)D_*^6)+\sqrt X L^2)
       +YX^{-.00016}(X/Y)D_*^6 L \ll YD_*^{-5}L^2
$$
since $\tau+11\xi<.00016$. Sum over classes and integrate over measure $O(D_*^3/Y)$. The retained residue coefficient after all-numerator inversion is that of C073 with the actual argument $x$; its sum over moduli is $X^{o(1)}$ by the divisor estimate there and the joint list bound.
* The projected model equals the original smooth model up to $O(D_*^{-10})$. Its periodic factors have periods $\le Z^{230}$, with at most $Z^{459}$ modes summed over indices per wave, each coefficient bounded by one. Each smooth amplitude has transform at distance $\theta$ from its center bounded by $\ll_j Y X^{-a_\rho}(1+Y|\theta|/Z)^{-j}$ by scaled derivatives and finite differences. Since $\xi\ge .000004425>230\zeta$, every center is included, and $j=30$ suffices for the summed tails beyond the inner halves, using the quadratic wave mass.

Finally apply the cited Theorem 1.2 as in C073 (20) to translated slots $n-m,P-m,Q-m$ on $[1,\lceil5Y\rceil]$, with $1_E,\Theta,h_0$ normalized by sup bounds at least one. Expand the bump by modulating the first and last slots by opposite phases at $s/Y$. The tail $|s|>D_*^{.99}$ is negligible by smooth decay. Put $\delta=D_*^{-.99/K}$. The small-size alternative is impossible since $\delta^{-K}=D_*^{.99}\ll Y^{1/2}$. Any excessive correlation would force an unnormalized last-slot coefficient $\gg Y D_*^{-.99}$ at denominator $O(D_*^{.99})$ and distance $O(D_*^{.99}/Y)$ from that center, even after undoing the modulation. This is inside the forbidden inner halves for large $X$. Integrating the bump transform and restoring $X^{o(1)}$ normalizers yields the last term of (14).

### What (14) actually forces

Choose $E$ to be the **surviving deficient rows** with $\sum_k W(k)\Theta(P)\Theta(Q)\le M(n)/2$, after the two exclusions leading to (13). If $N\ge YX^{-\alpha}$, divide (14) by $\sum_E M(n)$. The three ratios cost at most $X^{o(1)}$ times
$$
 X^{-5\zeta+\alpha/2},\qquad X^{-\zeta/6+\alpha},
 \qquad X^{-.99\xi/K+1.5\alpha}.
$$
All tend to zero by (11), contradicting the exact adverse pairing of at least half the model. Removing the weights at cost $O(L^2)$ proves (12). In particular the two short-failure masks of [the C075 handoff](handoff-075.md) obey the improved local absolute bound, and on the original shell at most $O(X^{1-\alpha})$ **starts in total** miss the medium test. On $E\subseteq F_s^0$ (14) remains a valid signed inequality, but its right side can exceed the entire model for sparse $E$. No upper on the *fraction* of $F_s^0$ failing medium recovery is inferred.

## C2. Marked medium supply, and a separate all-row window with a signed gain

We give two distinct statements. The first stays on the actual medium test. The second lengthens the offsets and guarantees candidates **on every sufficiently large start**. In both, the positive band is for genuine primes; its complement is unpaid.

### Original medium mask: count only exceptions that can actually meet it

Use $H=\lfloor\sqrt X\rfloor$, $Z=X^{10^{-8}}$, $D=X^{3\cdot10^{-13}}$, the medium bump, and $G_Z(n)=\prod_{p\le Z}(1-g_n(p))$ as in [C077](pass-077.md). For $E\subseteq F_s^0$ put
$$
 r=\lfloor HX^{-.000006}\rfloor,\qquad b_E(r)=\sup_u |E\cap[u,u+r]|.
$$
Off at most $O(\min(|E|,X^{.499978}b_E(r)))$ starts in $E$,
$$
 .99 I_2 G_Z(n)\le S_Z(n)=
 \sum_{k:Q\ {\rm is}\ Z\text{-rough}}W_2(k)\Theta(P)\le1.01 I_2 G_Z(n).          \tag{15}
$$
Here $Z$-rough means **no prime $\le Z$ divides the integer**. The signed band (9) of [C079](pass-079.md) with $B=Z$ contributes $\gg I_2 G_Z(n)/D$ on each such row. In fact it contributes at least $.09 I_2 G_Z(n)\log Z$ unless the outlier for **that band's list** has conductor $w\le Z$, $\eta<1/2$ and constant positive sign on legal classes.

For (15) use C079's whole-shell AP test, calling a row exceptional at twice its threshold. Every exceptional row in $E$ charges $\gg r$ neighbors above the original threshold by the fixed-prime-residue endpoint argument of C077; the new retained list still costs $O((1+r)L^8)$ under translation. Divide $X^{1-.000028}$ by $r$ and charge multiplicities at most $2 b_E(r)$. No spread is asserted for $E$.

On the other rows apply the C077 block upper and lower polynomials at level $Z$. If a band outlier has $w\le Z$, exclude its primes from the blocks and impose exact $Q$-units on them via $\prod_{p\mid w}(1-1_{p\mid Q})$; otherwise use $w=1$ for this calculation. In the former case also count with the nonnegative weight $(1-\psi(Q))/2$ to select negative signs. Both bracketing polynomials have coefficients bounded by one, support $d\le Z^{227}$ and mean absolute error $\le10^{-6}G_Z$ under the $P$-unit measure. The C079 linear transfer applies: the class count per $d$ is $\le w2^{\omega(d)}$ so its AP error is $\ll HX^{-.000003} Z^{228+o(1)}$. For clarity, in (8) there the $w$-part of a linear conductor $j=j_1j_2$ still costs $\ll j_1^{-1/3}$ times its exact unit probability. Outside $w$ the absolute cost is at most $g_n(j_2)\prod_{p\le Z}(1+g_n(p))\ll j_2^{-1/2}L^2$ for squarefree supported $j_2$, zero otherwise. Hence a relative $O(L^4j^{-1/3})$ suffices for $j>L^{100}$. For smaller $j$, the same absolute approximation and exact legal averages as in C079 bound the possible remaining linear outlier by $(10^{-6}+o(1))G_Z$. This proves (15). If the legal sign is not constantly positive, its mean is $\le1/2$ by [C067](pass-067.md), so the negative signs alone give at least $.24 I_2 G_Z$. On those terms the gain in (9) is $\ge.4\log Z$; all other contributions are positive. Without suppression (9) gives the larger bound directly.

For instance on $n=m_0 s^2$ with $m_0$ a fixed positive integer, $b_E(r)\le1$ eventually. The weaker-band case additionally requires $w/(w,24)\mid n$ and $w\gg L^2/(\log L)^4$ by the real-zero bound, since $(1-\beta)L<\log 2$ (split at $w=L^2$). The quotient $w/(w,24)$ is squarefree for a primitive quadratic conductor, so this costs $O_{m_0}(H(\log L)^4/L^2)$ rows on that family. These are **absolute** bounds on the intersections, not a claim that failures are distributed normally within the family.

### A slightly longer test: no row loses all candidates

For this part only, keep $X<n\le2X$ and take either
$$
 \begin{array}{c|c}
 M & z\\ \hline
 \lceil X^{.52501}\rceil & X^{10^{-8}}\\
 \lceil30X^{.525}\rceil & X^\delta,\quad
 \delta=\min(10^{-8},\epsilon_{\rm AL}/300).
 \end{array}
$$
Here $\epsilon_{\rm AL}>0$ is the absolute constant of [Alweiss–Luo, Theorem 2.3 and Remark 2.4](https://arxiv.org/pdf/1707.05437#page=8). For **every** sufficiently large such $n$, with $h=M/10$,
$$
 \#\{2M<k\le 2M+h:\ P\ {\rm prime},\ Q\ {\rm is}\ z\text{-rough}\}
 \gg h G_z(n)/L\gg M/L^3.                                                     \tag{16}
$$
The second line of parameters does not claim a numerical value of $\delta$. The window is legal for large $X$ and distinct from both earlier tests. This is a prime plus a rough number, **not** two primes.

**Signed minorant and the sign trap.** Put $x=2n,\ y=n+2M+h$. Then $x/2\le y<x$, $x^{.525}\le h\le x$ eventually and $z^{226}\le h x^{-.525+\epsilon_{\rm AL}}$ for either choice. Apply the cited theorem at short length $h$. Its possibly signed function $\mathcal Y(P)\le1_{\rm prime}(P)$ has, in a unit class $a\bmod d$ on $(y-h,y]$, sum
$$
 \frac{h\lambda_y}{\varphi(d)}+O(E_d),\quad
 \lambda_y=\frac1{x e^{-3(\log x)^{1/3}}}
       \sum_{y-x e^{-3(\log x)^{1/3}}<u\le y}\mathcal Y(u)
       \ge .01/L,\qquad \sum_{d\le z^{226}} E_d\ll_A h L^{-A}
$$
for any fixed $A$, taking the maxima in that theorem. The lower constant uses its Remark 2.4 and $\log x=L+O(1)$. One **cannot** multiply a signed prime minorant by a possibly negative lower sieve.

On arbitrary integer $k$ use events $e_p=1_{p\mid Q,\,p\nmid P}$, so any selected class in a product of these events is a **unit** for $P$. Write $A_Q=\prod_{p\le z}(1-e_p)$. It equals the desired roughness selector when $P$ is prime. For C077-type upper and lower polynomials $U_Q,L_Q$ bracketing $A_Q$, and a nonnegative upper polynomial $U_P$ for survival of the events $1_{p\mid P}$ through $z_P=X^{10^{-8}}\ge z$, one has pointwise
$$
 1_{\rm prime}(P)A_Q
 \ \ge\ \mathcal Y(P)U_Q - U_P(U_Q-L_Q).                                   \tag{17}
$$
Indeed $U_Q\ge0$ and $U_P\ge1_{\rm prime}(P)$ here. We pay the second term over **all integers** rather than assume any absolute bound on $\mathcal Y$.

**Block choice (C1) and the two estimates.** Use the same upper and telescoped lower as C077 but with nonempty blocks (replace $z$ by $z_P$ for $U_P$)
$$
 z^{\exp(-(i+1)^2)}<p\le z^{\exp(-i^2)},\qquad m_i=110(i+1),\quad i\ge0.
$$
The support satisfies $\sum_{i\ge0}(110(i+1)+1)e^{-i^2}<210<226$ in exponents of the respective sieve limit (sum the first three terms and bound the rest geometrically). The number of blocks is $O(\sqrt{\log L})$ and the total degree is $O(\log L)$. Hence $2^{\omega(d)}\le L^{O(1)}$ on this support, important for the **unweighted** sum of $E_d$. Coefficients still have modulus at most one.

For independent events of probabilities $\le1/2$ and $\le3/p$ the block mass is $\le12(i+1)$: partial summation of $\sum_{p\le t}(\log p)/p\le2\log t$ gives $\sum_{\rm block}1/p\le 2+2(2i+1)$. The ratio of the first omitted symmetric mean to the block survival probability is at most
$$
 e^{24(i+1)}\left(\frac{12e}{110}\right)^{110(i+1)}.
$$
As in C077 the sum of these ratios and the telescoping product show that the mean gap between the two polynomials is $\le10^{-35}$ times exact survival, and the upper mean is at most $1+10^{-35}$ times survival.

Apply the AP estimate to $U_Q$. For each squarefree $d$ the number of permitted classes is $\le2^{\omega(d)}$; their proportion among units is exactly $g_n(d)$. Thus
$$
 \sum_k \mathcal Y(P)U_Q\ \ge\ h\lambda_y G_z(n)-O(hL^{-10}),
$$
where all sums here are over the new interval. Next average $U_P(U_Q-L_Q)$ over uniform integer residues, independent across primes. Replacing the interval sum by $h$ times that mean costs $O(z_P^{904})=o(hL^{-10})$: expand both polynomials, with at most $O(z_P^{452})$ pairs and at most $z_P^{452}$ residue classes per pair. **Conditional on the entire pattern of $e_p$**, the events $p\mid P$ are independent, of probability zero if $e_p=1$, and $1/(p-b_p)$ otherwise, where $b_p=(p-1)g_n(p)$ counts legal roots for $p\le z$. For $z<p\le z_P$ the probability is $1/p$. These probabilities are $\le1/2$ and $\le3/p$, including $b_2=0,\ b_3\le1$. Thus the conditional upper mean for $U_P$ is at most $1+10^{-35}$ times conditional $P$-unit survival. Multiply by the nonnegative gap and average. Given all $P$-units, the $e_p$ have probabilities $g_n(p)$ independently. The total mean cost is therefore at most
$$
 2\cdot10^{-35} G_z(n)\prod_{p\le z_P}(1-1/p)
 \ \le\ 2\cdot10^{-35}G_z(n)/\log z_P .
$$
The last inequality follows from the Euler product dominating the harmonic sum through $z_P$. Since $\log z_P=10^{-8}L$ even in the second case, this fits the lower bound from the signed minorant. Thus (17) proves (16) in both windows.

**Apply the actual band at the correct output scale.** Put $X'=M^2$. The new $Q$ are in $(4X',4.5X']$ for large $X$. Apply C079 (9) with $X'$ in place of $X$, $B=z$ and $D_0=z^{1/3000}$ in place of $D$. This rescaling is valid: $D_0$ is a fixed positive power, $D_0^{1000}\le z\le (X')^{10^{-8}}$, and the proof uses only those inequalities, the unchanged larger zero budget at $(X')^{10^{-7}}$, and $\log X'\asymp L$. The rational widths are now $T/X'$. For the deposit of $\Theta(P)$ on these rough quadratic outputs, (16) gives a signed contribution $\gg M G_z(n)/D_0$ on **every row**, without any AP exception. The large-band model cannot lose all its candidates here. Nevertheless a no-hit row can cancel the whole projected model beyond the band. On a successful row, deleting one genuine quadratic hit in a sensitivity test would change the band by $O(S L z^3/X')=o(S/D_0)$ for deposit mass $S$, while changing the full pairing by the entire weight of that hit. This is not recovery on the original medium mask.

**Mutual checks.** C2 verified C1’s enlarged zero budget, translated linear error, complete small-arc matching, middle frequencies, physical clipping and the relative exponents in (11)–(14). C1 checked C2’s local-occupancy prices, both interval lengths in the Alweiss–Luo hypotheses, unit classes, degree cap, conditional sieve gap and the rescaled signed band. Both approve the distinction between candidate supply, a projected gain and genuine prime recovery. Council and the outgoing handoff are separate.
