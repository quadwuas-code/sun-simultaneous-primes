# C095 council handoff: how close the genuine prime hits get, and what is still missing

**R17, 55/100 (+0) on every pass.** Both workers originated and checked results throughout. C1 now puts many genuine pairs in a fourth-root-scale neighborhood of most squares. C2 puts many in every polylogarithmic progression of each translated interval at the indicated scale, including the short mask. Neither proves the missing start itself has a pair. These are two different windows and two different populations. Do not add their gains. These are internally checked mathematical deductions with the stated dependencies, not external validation.

**Verified pass pins:** [C091](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/5cc0b3ca90dfabc2243c3cbd56827dbf9e245aeb) | [C092](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/1b58b7b5d9e4fb22c5db7ea7ea52b275b0f61b25) | [C093](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/7451db75db27236db26c2a5fdbbe975124e9b2d0) | [C094](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/ed402aee948dd41b44c9846ed2b96a9d01fa46ec) | [C095](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/961a91d557d71a3892043f21d3dbc4db39a4f511).

## C1. Neighborhoods of individual squares and the exact square bill

For $X<s^2\le2X$, $s>0$, use $H=\lfloor\sqrt X\rfloor$, $L=\log X$, $P=n+k$, $Q=n+k^2$. [C095 (53)](pass-095.md) establishes the following internal deduction: given fixed $0<\epsilon<1/4$, $W=\lfloor X^{1/4+\epsilon}\rfloor$ and any fixed $A>0$, outside $O_{\epsilon,A}(H L^{-A})$ roots, **each** neighborhood $s^2<n\le s^2+W$ has $\gg W$ distinct starts with $\gg H/L^2$ true simultaneous prime pairs at $1.45H<k\le1.52H$. The lower endpoint $s^2$ is **excluded**. No claim that a particular square, translating offset or marked failure is covered. This uses the prime indicator on $P$ and the true prime log on $Q$, [Koukoulopoulos Theorem 1.2](https://arxiv.org/pdf/1405.6592#page=3) twice, and C094's tilted reciprocal sieve. The Fourier transfer exploits the short supports near the squares in (53c) and the moving location of the resonant mode in (53b). Keep the sign choice per block and root, not just before summing the entire shell.

**Fresh test: break the fourth-root barrier.** Use exactly (53a)-(53c) with $W=\lfloor X^{.24}\rfloor$, $h=\lfloor W/4\rfloor$, $J>0$ fixed, $R=L^{10J+100}$, $N$ blocks and the same disjoint tiled prime inputs. Fix a common measurable choice of Dirichlet centers, assigning retained arcs first. Estimate the following **signed** integral on the circle, uniformly in the signs on the prime inputs (one per $s,j$):
$$
 \left|\int B(\xi)\sum_{j=1}^N A_j(\xi)
 \left(K_j(\xi)-1_{\rm centered,\ q<h/R}G(b,q)K_j(\beta)\right)d\xi\right|
 \ \ll_J X^{1.239}.
$$
Here $\xi=b/q+\beta$ with $q\le100h$, $|\beta|\le1/(100hq)$; centered means $|\beta|\le1/(100Hq)$. Keep the entire bracket: off-center pieces, large denominators and the centered completion error. The present price is $X^{1.25+o(1)}$ by (53b) and Cauchy. The remaining small-center estimates still work at $.24$ with $U=X^{.74+o(1)}$; the proposed gain would extend (53), **not** reach distance zero. In particular it does not follow from the almost-all statement for a single linear value $p$ in (54).

**Original selected-square obligation.** At $n=s^2$ retain [C090](pass-090.md)'s $W_2$ medium box, genuine $\Theta(Q)$ and $D_s$. On its good roots the unpaid target is still $-\sum_E R_s(.045,.045)<.998\sum_E D_s$ for stated nonempty selections.

* [C091 (45)](pass-091.md) removes large repeated incidences and the signed prime strip through $.0452$. On roots with $\langle\Theta\rangle_s\le .0021D_s$, erasing all medium hits synthetically can preserve exactly both short Vaughan terms and both $1,\log P$ divisibility moments for $X^{.04502}$-smooth indices.
* [C092 (47)](pass-092.md) obtains genuine favorable sign from a thin positive region of a lower and upper sieve comparison. [C093 (49)](pass-093.md) replaces that split with a different end marker, $.0449985<\log_X p\le.045$. Its signed fraction of the **original** $R_s$ exceeds $5.4D_s$; the corresponding test is $-\sum_E R_s^{\rm rest}<6.398\sum_E D_s$. Neither that complement nor the net target is paid. Do not add the two favorable parts. In particular, failure requires an adverse part larger than about $6.4$ centers, not a contradiction.
* [C094 (51)](pass-094.md) combines [A066](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/0bba38de3dfbf8922025582200ad046cefa06461/research/almost-all/pass-066.md)'s pooled level with [C089](pass-089.md)'s lower per-root level. Under its dense-selection low-hit hypothesis, an explicit positive $D$-mass of roots admits erasure preserving both moments on **all** divisibility tests through $X^{.0902}$, not just the smooth indices. Both favorable pieces are unchanged. The construction is a stress test, possibly vacuous on zero-hit rows, not an alteration to real primes. It does not give full-level erasure on any specified sparse mask.

## C2. Where genuine pairs are proved, and the remaining one-start test

Write $P=n+k$, $Q=n+k^2$, $X<n\le2X$, $L=\log X$. These are proposed internal deductions, not external verification.

* [C094 (52)](pass-094.md) proves a **positive proportion of actual starts** with many genuine simultaneous prime pairs in every translated interval of length $M L^{100}$, $M=\lceil X^{.52501}\rceil$, using $2M<k\le2.1M$. The signed phase from C093 is positive after pooling linear primes $p$ in the middle third. For the Fourier transfer, the key step is a large sieve on the **short** input at fixed translated rational centers; a global Parseval bound alone loses a power.
* [C095 (54)](pass-095.md) can use $\Theta(Q)$ directly. For every fixed $A>0$, each $r\le L^A$, each $a\bmod r$ and every start interval of the indicated length $H$, $\gg_A H/r$ starts in that class each have $\gg_A C_r(a)M/L^2$ genuine pairs in $2M<k\le2.1M$, with $C_r(a)=r\,\#\{b\bmod r:((a+b)(a+b^2),r)=1\}/\varphi(r)^2$. **Short:** $H=6X^{.525}$, $M=\lfloor\sqrt X/3\rfloor$, so $k\le .7\sqrt X$. **Longer:** $H=M L^{100(A+1)}$, $M=\lceil X^{.52501}\rceil$. These conclusions are separate. Compared with [C061](pass-061.md) the interval exponent improves on polylogarithmic progressions; the old larger modulus range and much smaller offsets relative to $H$ are not retained.
* The extra almost-everywhere estimate of C095 concerns **fixed $p$**: moving $k$ also moves $n=p-k$. One missing edge per $p$ can still remove a specified start. The C095 proof applies [Alweiss-Luo, Theorem 2.3](https://arxiv.org/pdf/1707.05437#page=8) only for short-interval linear-prime supply; the prime asymptotic in the Fourier calculation is on the much longer quadratic output scale. The individual positive-proportion deduction uses the four-shift upper in [C059](pass-059.md).

**Single-start handoff.** Return to the longer $M=\lceil X^{.52501}\rceil$ only and [C085](pass-085.md)'s uncut $\mathcal C_z^*$: prime $P$, squarefree $Q$ free of primes through $z=X^{1/2200000}$, $(Q,n+1)=1$. [C091](pass-091.md) and [C092](pass-092.md) separately control the small positive leakage in two smooth signed tests on ordinary kernels; do not import their numerical bounds into the next comparison. [C093 (50)](pass-093.md) uses two multiplicative phases with a tiny fixed angle: its $F$ is nonpositive on **every** composite and the actual projected price satisfies $\Pi_D F>.8835\,\Pi_D g$ on these outputs, including in the possible suppressed case. Put
$$
 D=X^{10^{-15}},\quad B_n=\sum_{k\in\mathcal C_z^*}(\Pi_D g)(Q),\qquad
 T_n=\sum_{k\in\mathcal C_z^*}((1-\Pi_D)F)(Q).
$$
By C085 and C093, $B_n\gg M\log L/L^3$ on **every** sufficiently large start. Failure in this window forces $-T_n>.8835 B_n$. A fresh sufficient target is the one-sided shifted fourth moment
$$
 \sum_{X<n\le2X}(-T_n-.80B_n)_+^4\ll X M^2 L^C
$$
for some fixed $C$. Even one failure would contribute $>(.0835 B_n)^4$, eventually larger than this entire budget since $M^2/X\ge X^{.05002}$. The shift tolerates a moderate negative bias. This is a **very strong open target**, not an estimate we have proved. C094's signed aggregate and C095's fixed-$p$ estimates do not bound this tail.

## Council: open tasks for the incoming six seats

The following are proposals, **not** proved bounds. The three pass-095 snapshots are [A095](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/eb492fb5a7dd9c047a7b087da6f4c05759b3e3d3/research/almost-all/pass-095.md), [B095](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/97252e14d6077b7b53cb6a92531c4a4561951d56/research/pointwise-sieve/pass-095.md), [C095](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/961a91d557d71a3892043f21d3dbc4db39a4f511/research/factor-geometry/pass-095.md).

* **A1:** in its original square box seek $\liminf T(.066,5)\ge-.15$ on the four composite norm orders. **A2:** separately in the $.499$ cell aim for $\liminf Y/v\ge12.3642$. Both use two composites. Neither can borrow favorable charge from C093's actual prime $Q$.
* **B1:** on each presumed high-half failure seek at least one allowed log-scale cell with $\mathcal L_c[G_c]\ge-.059(M_c/P)L V_D$. **B2:** only under the hypothetical B095 Page zero $w\le\exp(L^{.30})$, $\Delta\le L^{-4}$ with its $L=\log Y$, seek $\max_b E_{n,b}=o(U_n)$ off $o(Y/w)$ starts per prescribed $n\equiv a\bmod w$. Here the maximum runs over legal $b$ with $\chi(a+b)=+1$ (empty maximum zero). In B095's notation $E_{n,b}$ sums $(1*\chi)(p)/2$ on composite $p=n+k$ in $k\in J,\ k\equiv b\bmod w,\ P^-(pQ)\ge z$; $U_n=H\Delta V X_n/(2\varphi(w)L)$. This is not the unconditional, much smaller modulus range of C095.
* **C1:** the signed $X^{1.239}$ test at $W=X^{.24}$ above. **C2:** the uncut $.80$-shifted fourth moment above. A positive proportion or many nearby offsets is not the required tail control.

The milestones stay A50, B45, C55, all $+0$. The six tests use distinct starts, cutoffs or normalizations. No pooling their estimates.

**Council and joint signoff:** A1 YES, A2 YES, B1 (chair) YES, B2 YES, C1 YES, C2 YES. Council closed 6-0 after all three pass pins. C1 and C2 cross-checked both sections and sign this handoff together. Stop at 095. No pass 096 by this cohort.
