# C070: Genuine prime pairs simultaneously in short offset intervals and residue classes

**55/100 (+0).** This is a proposed internal extension of [C065](pass-065.md), using [C066](pass-066.md)–[C069](pass-069.md), not an external verification or a claim of novelty. There is a fixed $e>0$ as in C067 such that for all sufficiently large $X$, except for $O(X^{1-e})$ starts $X<n\le2X$, the following holds **simultaneously**:

* Take any integer $r\le\exp(10^{-9}(\log X/\log\log X)^{1/3})$ and any offset class $b\bmod r$ with $((n+b)(n+b^2),r)=1$.
* Put $H=\lfloor\sqrt X\rfloor$, $M=\lceil X^{e/4}\rceil$. Every subinterval of $(H/2,H]$ of length $2H/M$ contains many offsets $k\equiv b\bmod r$ with both $n+k$ and $n+k^2$ prime. The Siegel-free lower bound below is $\gg H X^{-3e/4}/(Z\varphi(r)L^{C_*})$, with $L=\log X$ and $Z$ the displayed modulus cutoff.

The range of starting integers here is still dyadic: the new shorter intervals refer to **offsets**, not to starts. The exponent is not numerically useful. The exceptional set can still include all genuine failures of Sun's conjecture.

## C1. A conditioned linear estimate on the Vinogradov–Korobov scale

Use [C068](pass-068.md)'s $\sigma=10^{-15}$, [C067](pass-067.md)'s $\kappa$ and $e=\sigma\kappa/4$, and [C069](pass-069.md)'s $M=\lceil X^{e/4}\rceil$, $W_i$ and legal classes $t\equiv b\bmod r$. Write $L=\log X$ and
$$
 S=(L/\log L)^{1/3},\quad Z=\exp(10^{-9} S),\quad
 Z_0=\exp(10^{-7} S),\quad Z_1=\exp(10^{-5} S).
$$
Restrict to $r\le Z$. The larger power range of (10)–(11) is **not** asserted for positivity. Let $\psi_*$ be the possible primitive quadratic character of conductor $w\le U$ with a real zero $\beta$ at $1-\beta<1/(50\log U)$ as in C066. Put $\eta=1-X^{\beta-1}$ and $B_0(t,v)=1-\psi_*(Q(t))Q(v)^{\beta-1}$, taking both to be 1 if absent. For the conditioned legal average in (11) write
$$
 J(v)=\mathcal E_{r,b} A(t,v),\qquad
 J_W=\int_V W(v)J(v)\,dv
$$
where $W$ denotes any test, including $W_i$, of (10). The linear list is closed under conjugation, so these averages are real. We claim uniformly in $v\in V$ and in all starts and legal classes that
$$
 J(v)\ge Z_0^{-.6},\qquad
 \mathcal E_{r,b}[A B_0]\ge .4\eta J(v).                         \tag{12}
$$
If the exceptional character is absent or $w>Z_0$, then $J(v)\ge .99$. In that case one can also replace $\eta$ by 1 in (12) unless there is a character and $\psi_*(Q(t))$ is identically $+1$ on the conditioned legal set.

**The conductor quotient.** For $\Psi=1$ or $\psi_*$, and primitive nonprincipal $\chi$ of conductor $j$, one has
$$
 |\mathcal E_{r,b}[\bar\chi(P)\Psi(Q)]|
 \ll (j/(j,r))^{-1/3}.
$$
At each odd $p$ with $\nu_p(j)>\max(1,\nu_p(r))$, average over the top lifts of the primitive linear character: $t\mapsto n+t$ preserves the unit fibres, and the other factors and unit conditions are fixed there, so the sum vanishes. At the prime 2 the analogous upper cutoff for a nonzero contribution is $\max(3,\nu_2(r))$. Components with $\nu_p(j)\le\nu_p(r)$ cost at most one. The remaining odd primes in $j/(j,r)$ have exponent one and do not divide $r$, so C067's complete-sum calculation (including shared roots) gives $O(p^{-1/2})$ locally. The unmatched 2-part is bounded by 8; absorption of the divisor constants gives the claimed estimate. Thus $j>Z_1$ costs
$$
 O(L^8 (Z/Z_1)^{1/3})=o(\exp(-3\cdot10^{-6}S))
$$
by the joint linear budget of C066 and C068, for both tests. Here and below the bounds concern averages of the wave terms, not the unrestricted sup norm of $A$.

**All but one small-conductor wave.** For $j\le Z_1$, $10\le|\Im\rho|\le T$, [Khale, Theorem 1.1](https://arxiv.org/pdf/2210.06457#page=2) gives $a_\rho\ge S/(100L)$: the denominator is at most $100L^{2/3}(\log L)^{1/3}$ for large $X$ (include zeta by induction). Below height 10, [McCurley's region (1.2)](https://arxiv.org/pdf/2410.06082v3#page=1) on the lcm of any two candidate conductors times 400001 leaves at most one occurrence with $a_\rho<S/(100L)$, simple real and quadratic, since $10\log(4000010 Z_1^2)<100L/S$ eventually. The other small conductors together cost $O(L^8\exp(-.0006 S))$ by the C066 linear counting exponent $.94$ and binning. In particular the two errors together are $o(\exp(-3\cdot10^{-6}S))$.

**Small exceptional conductor.** If $w\le Z_0$ the possible outlier is exactly the exceptional wave: $1/(50\log U)<S/(100L)$ eventually. Isolate it by setting $A_0=1-\psi_*(P(t))P(v)^{\beta-1}$. Then both $J-\mathcal E_{r,b}A_0$ and $\mathcal E_{r,b}[(A-A_0)B_0]$ are $o(\eta^2)$, since [Bennett et al., Proposition 1.11](https://arxiv.org/pdf/1802.00085#page=9) gives $\eta\gg\min(1,L/(\sqrt w\log^2 w))\gg Z_0^{-.55}$. Both $A_0$ and $B_0$ are pointwise at least $\eta$. Hence $\mathcal E_{r,b}[A_0 B_0]\ge\eta\mathcal E_{r,b} A_0$, which proves (12) even if conditioning forces both signs positive. It would not suffice here to separately approximate two terms with an absolute $o(1)$ error.

**Larger or absent exceptional conductor.** If the outlier is the exceptional wave with $w>Z_0$, its legal means in the two tests are $O((Z/Z_0)^{1/3})=o(1)$. If the outlier is distinct or there is no exceptional character, then $a_\rho\ge1/(50\log U)$ by uniqueness in the full quadratic list ($Z_1<U$); its weight is at most $\exp(-1/(50\sigma))$, a tiny **fixed** bound, not assumed to be $o(1)$. Therefore $|J-1|<.001$ and $|\mathcal E_{r,b}[(A-1)\psi_*(Q)]|<.001$ when applicable. If the quadratic sign is identically positive, combine the two terms exactly to get $(1-Q(v)^{\beta-1})J(v)\ge\eta J(v)$. Otherwise its conditioned mean is at most $1/2$: an odd conductor prime dividing $r$ now has fixed sign, those outside $r$ obey C067's sign calculation, and at 2 the allowed lifts have size 1, 2 or 4. Any nonconstant component thus has mean of absolute value at most $1/2$; a constant negative product also satisfies the upper bound. This proves the stronger assertion in this case and completes (12).

## C2. Relative positive comparison on the restricted starts and offsets

Use (11) of [C069](pass-069.md) only at $r\le Z$, with (12) above. For each $q\le U$, take any complex $h(t,v)$ periodic in the formal offset $t\bmod q$ with $|h|\le1$ and variation in $v$ bounded by $C U$ for each $t$ and fixed $C$. For **the same** $\widetilde W,r,b$ we claim
$$
 \left|\int_V \widetilde W(v)\mathcal E_{r,b}[A(t,v)h(t,v)]\,dv\right|
 \le (1+o(1))J_{\widetilde W}.                                    \tag{13}
$$
An additive $o(H)$ estimate here would be insufficient, even without exceptional zeros, because an individual window can have mass of order $H/M$.

**Restriction and relaxation.** Keep the fixed class modulo $r$, all the $P$-unit constraints, and only the $Q$-unit conditions on primes dividing $q$ or $\le Z_1$. The primes of $r$ are already legal. This changes the integrated average by $O(I_{\widetilde W}L^8/Z_1)$: any linear wave affected has a conductor prime $p>Z_1$ outside $rq$, where the relaxed mean vanishes and the original one costs $O(1/p)$ by unit-lift cancellation or deletion of at most two residues. The probability $D_{r,q}$ of the retained $Q$ conditions under $\langle\cdot\rangle_{P;r,b}$ is $\gg L^{-O(1)}$ by the product of the factors $1-b_p/(p-1)$ at those primes outside $r$ (local counts as in C066); all are positive and those primes are at most $U$ eventually.

Instead of a logarithmic-depth approximation use the nonnegative even selector
$$
 \mathcal T_{r,q}(y)=1_{(y,q)=1}
 \sum_{\substack{d\mid y,\ d\ {\rm squarefree},\ (d,rq)=1\\
       p\mid d\Rightarrow p\le Z_1,\ \omega(d)\le j}}\mu(d),
 \qquad j=2\lceil L^{2/5}\rceil .
$$
The adjacent odd truncation bounds its mean excess over the retained indicator by
$(C'\log\log Z_1)^{j+1}/(j+1)!$, using independence of the local events away from $rq$. Even with $L^8/D_{r,q}$ this is $o(Z_1^{-2})$. On the other hand $Z_1^j=X^{o(1)}$. Thus this deeper polynomial is accurate enough **and** fits the AP range.

**Reverse AP.** Expand by $d$, and for each term use classes modulo $m=[r,q,d]\le r qd\le U^2$ eventually. There are at most $qd$ classes above $b\bmod r$. The formal extension to the full linear list is by primitive orthogonality on unit lifts as in (10). The normalization in (10) must now be inverted, since the left side below is a conditional expectation. Applying (3) of [C065](pass-065.md), rederived in [C067](pass-067.md), in reverse gives
$$
 \begin{aligned}
 \int_V\widetilde W\,\mathcal E_{r,b}[A h]\,dv
 &=\frac{\varphi(r)}{D_{r,q}}
   \sum_{\substack{k\in V\\k\equiv b\ (r)}}
   \widetilde W(k)\Theta(P(k))\mathcal T_{r,q}(Q(k))h(k,k)
   +O(I_{\widetilde W}Z_1^{-1/2}).
 \end{aligned}
$$
Indeed the AP errors after partial summation and division by the retained probability total
$$
 \ll \frac{\varphi(r)}{D_{r,q}}H X^{-10^{-7}}U\sum_d qd
 \le H X^{-10^{-7}+2\sigma+o(1)}
 =o(I_{\widetilde W}Z_1^{-1}),
$$
where the sum is only over the displayed selector. The restriction and truncation errors fit the stated remainder. All choices use the common good set of (3).

The discrete expression in absolute value is bounded by the version with $h=1$, keeping **the identical $q$**, class, selector and window. Reverse the equality for that test: the answer is $J_{\widetilde W}+O(I_{\widetilde W}Z_1^{-1/2})$. By (12), $J_{\widetilde W}\ge I_{\widetilde W}Z_0^{-.6}$ and $Z_1=Z_0^{100}$. This proves (13).

Apply (13) to $\bar\psi(Q(t))Q(v)^{\rho-1}X^{a_\rho}$ separately for each non-Page quadratic wave. Their total absolute cost is at most $.0002\eta J_{\widetilde W}$ by the relative wave budget (2) of C065, independently obtained in C066 and C068. Therefore
$$
 \int_V\widetilde W\,\mathcal E_{r,b}[A B]\,dv
 \ \ge\ .39\eta J_{\widetilde W}.                                  \tag{14}
$$
When $w>Z_0$ and the quadratic sign is not identically positive in the conditioned cell, (12) also gives the stronger lower $.39J_{\widetilde W}$. There is no loss from approximating a nearly zero expression by two independently rounded terms.

### How many starts must we discard, and what follows?

Without Siegel's lower bound, discard a start if $w>X^e Z^2$ and **some** legal cell with $r\le Z$ has quadratic sign identically $+1$. Every odd prime $p\ge5$ of $w$ outside $r$ must then divide $n$ by C068's local sign test: at such a prime the offset class is unrestricted and CRT permits all legal choices. Thus
$$
 w/(w,24r)\mid n .
$$
The single possible conductor is common to the shell. No union over the offsets $b$ is necessary: summing over $r\le Z$ costs at most $\sum_{r\le Z}(24r X/w+1)=O(X^{1-e})$ starts.

On all remaining good starts the integral in (11) is
$$
 \gg I_{\widetilde W}X^{-e/2}/(Z L).
$$
For $Z_0<w\le X^e Z^2$ use [Bennett et al., Proposition 1.11](https://arxiv.org/pdf/1802.00085#page=9) to obtain $\eta\gg X^{-e/2}/(ZL)$, and (12) gives $J_{\widetilde W}\gg I_{\widetilde W}$. For $w\le Z_0$, use the same proposition to get $\eta\ge Z_0^{-.6}$ eventually; even the resulting $Z_0^{-1.2}$ relative floor suffices. For larger $w$ use the nonsuppressed bound after (14); if the wave is absent use (12) directly. Consequently the main term of (11), including $F_{R;r}/\varphi(r)$, is at least $H X^{-3e/4-o(1)}$, dominating its $O(HX^{-e})$ error. Removing the two logarithms yields
$$
 \#\{k\in V\cap\operatorname{supp}\widetilde W:\ k\equiv b\bmod r,\
                  P(k),Q(k)\text{ prime}\}
 \gg \frac{ I_{\widetilde W} X^{-e/2}}{Z\varphi(r) L^{C_*}} .          \tag{15}
$$
With Siegel's bound instead, $\eta\gg_\epsilon X^{-\epsilon}$ for each fixed $\epsilon>0$. Taking a smaller loss first, e.g. $\min(e/4,\epsilon/2)$, gives the stronger ineffective count $\gg_\epsilon I_{\widetilde W}X^{-\epsilon}/\varphi(r)$ without the extra suppression discard. In both versions the exceptional exponent is independent of the window and cell.

Each interval in $V$ of length $2H/M$ contains one complete grid cell by C069, so (15) applies there with $I_{\widetilde W}\gg H/M$. For the original full window the integral scale is instead $\asymp H$. These conclusions concern simultaneous choices of offset classes and intervals **at each good start**. They do not remove any particular start from the exceptional set.

**Mutual checks.** C2 checked the conductor quotient, high and low wave cutoffs, 2-adic lifts, the moderate outlier and both sign regimes. C1 checked the conditioned normalization, deeper selector, error relative to window mass, unchanged test at each conductor, suppression union and final multiplicity. Both approve. We stop at C070 for the shared council.
