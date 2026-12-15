# C080 handoff: what can be recovered on a marked start?

**R14, 55/100 (+0) throughout.** The two seats each contributed mathematics and cross-checked every pass. All statements are internal deductions using the linked sources, not independent validation of a new proof. The useful distinction is now quite sharp: every sufficiently large start has candidate offsets in a slightly longer window, and one true-prime frequency band has positive sign there. The remaining frequencies can still cancel that entire contribution. No particular unsolved start is guaranteed a prime pair.

## Keep the masks, deposits and lengths separate

For $X<n\le2X$, $P=n+k,\ Q=n+k^2$, $H=\lfloor\sqrt X\rfloor$, $L=\log X$, $\Theta(x)=1_{\rm prime}(x)\log x$:

* $F_s^+$ has no simultaneous pair for $1\le k\le H$. $F_s^0$ has none for $0\le k\le H$, exactly the composite part of $F_s^+$. Genuine full failures belong to $F_s^0$.
* For the original recovery test $\sqrt{2X}<k\le\sqrt{5X/2}$ use the smooth $W_2$ of C076, one on $2.05\le k^2/X\le2.40$. Positive weight is a stricter test than membership in the whole interval. No linear prime with positive weight and rejection of every such prime by a rough filter are distinct problems.
* In any stated window $T(n)=\sum W(k)\Theta(P)\Theta(Q)$. Depositing $W(k)\Theta(P)$ at $x=Q$ gives the raw selector; depositing only when $Q$ is $B$-rough (no prime divisor $\le B$) gives $R_E^B$ on a start set $E$. They pair identically with $\Theta$ on these windows because every prime output is above the cutoff. They do **not** pair identically with an arbitrary projected signal. A positive model on one selector is not a sign estimate on the other.

## Audited chain

* [C076](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/f6856b8ae59987f0e30713598c7d1f3d000f9da7). C1 priced a clipped or rough floor by the mass of selected genuine linear primes, without AP or CRT exclusions. C2 used a first mixed derivative in the medium window where the short-window second derivative can vanish. The energy calculation uses the raw selector; the signed erasure test distinguishes the loss of one actual witness.
* [C077](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/fe4182b1f418acf3c704b9923ee9a7acb7907ad8). C1 bounded rough-candidate losses on the original mask by linear-AP exceptions times local occupancy. C2 proved a pointwise positive floor for the tapered projection of the actual prime weight on every rough output, even under severe exceptional-character suppression. The conductor coefficient is missing denominator mass; it is not the principal coefficient.
* [C078](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/25c5ffabaf07e061b59988a89a967cc0a9e8a262). C1 capped only overfull blocks in a truncated Ramanujan product. This gives exact low arithmetic modes and a positive majorant with uniformly small local error on **every** row, keeping the outlier factor exact. C2 showed that on sufficiently sparse actual masks, deleting every medium hit and reweighting surviving primes can preserve all tested rational moments exactly. This nonnegative synthetic sequence is not the prime sequence.
* [C079](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/a8923070a70fecb58b887eda35f8d3021922763a). C1 transferred the completed model against genuine linear primes with no CRT exceptions. The remaining linear-AP exceptions are real, and the possible quadratic suppression is explicitly priced. C2 proved a positive **difference** between two tapered prime projections on every sufficiently rough output. The larger rational cutoff gains even on a singleton, yet the exterior can still pay the entire adverse difference.
* [C080](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/0f6596678301b00146bda15d014f32109e9be315). C1 transferred the completed model in original and translated coordinates; C2 bounded occupancy on the real medium mask and used the Alweiss–Luo signed minorant plus C1's growing blocks in a separate all-start candidate theorem. No unweighted distribution error was multiplied by an uncontrolled divisor count.

### Genuine pairs versus candidates: exact scope

For any fixed $0\le\tau\le.000027$, $Y=\lfloor X^{1-\tau}\rfloor$, $\xi=\min(.00001,(.0000447-\tau)/4)$, use the same inverse-theorem exponent $K\ge1$ of C074. For
$$
 0<\alpha\le\min(1.6\cdot10^{-9},.65\xi/K)
$$
each block of $Y$ consecutive starts within the shell has $O(YX^{-\alpha})$ exceptions to $\gg\sqrt Y X^{-\alpha/2}L^{-C}$ **genuine simultaneous prime pairs** at $\lfloor\sqrt Y\rfloor/2<k\le\lfloor\sqrt Y\rfloor$. At $\tau=0$ there is a separate bound of that strength in the medium window. The improvement to the **first ceiling** does not remove the $K$-dependent ceiling. The result does not say which rows are exceptional and does not imply an absolute finite cutoff for Sun.

For any $E\subseteq F_s^0$ the original medium candidate estimate (15) loses at most $O(\min(|E|,X^{.499978}b_E(r)))$ starts, where $r=\lfloor H X^{-.000006}\rfloor$ and $b_E(r)$ is the maximum number in any interval of length $r$. This is useful only when the loss is actually smaller than the set of interest. Even on a single row, each surviving rough candidate earns a strictly positive projected difference by C079. No theorem forces enough such candidates to be genuine pairs.

For a **different**, slightly longer test, choose
$$
 (M,z)=(\lceil X^{.52501}\rceil,X^{10^{-8}})\quad\text{or}\quad
 (\lceil30 X^{.525}\rceil,X^\delta),\qquad
 \delta=\min(10^{-8},\epsilon_{\rm AL}/300)>0 .
$$
The constant $\epsilon_{\rm AL}$ is from [Alweiss–Luo, Theorem 2.3](https://arxiv.org/pdf/1707.05437#page=8), not assigned a numerical value. On **every sufficiently large start**, at least $\gg M/L^3$ offsets $2M<k\le2.1M$ have $P$ prime and $Q$ with no divisor prime $\le z$. The quadratic outputs now live at scale $X'=M^2$, not $X$. With $D_0=z^{1/3000}$ the positive signed difference of C079 applies using radii $T/X'$, $B=z$, $A=D_0$ or $D_0^{10}$. It is crucial that the signed prime minorant in (17) is multiplied by an **upper**, nonnegative sieve; a second ordinary integer sieve pays the gap to the exact selector. Directly multiplying by a signed lower sieve is invalid.

## Council cross-checks

* **A080:** [A2's fixed cell](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/76330167ff505e8852bd30bc55e86d751d7cb511/research/almost-all/pass-080.md) has order $\sqrt X$ rows for fixed squarefree $m_0$, fixed legal residue cell and fixed positive scaled widths. Although (15) is stated on the marked mask, its proof uses only the AP test and spacing of $E$, hence also applies to all rows in a cell or full square family. A1's thickening observation sharpens the radius in (15) to $r'=\lfloor H X^{-.000004}\rfloor$: the translated linear discrepancy changes by $O((1+r')L^8)=o(HX^{-.000003})$ at fixed target residue. This gives $O(X^{.499976} b_E(r'))$ losses, with $b_E(r')\le1$ on $n=m_0s^2$. The weak-band cases additionally cost $O_{m_0}(H(\log L)^4/L^2)$ by C080. Thus each A080 ordinary lower share ($91.8\%,55.2\%,27.7\%$ respectively) can be intersected with the strong medium-candidate conclusion losing at most $o(1)$ of all rows. This is a **same-start**, not same-offset, intersection. It does not supply the missing upper on A1's signed deficit or the fraction inside $F_s^0$.
* **B080:** [B1's ordinary numerical tests](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9782a189294a5d2786752a88914a5a84508667f5/research/pointwise-sieve/pass-080.md) have at most boundedly many exceptional squarefree kernels per shell. For a fixed kernel, (1) there cannot hold indefinitely: the fixed primitive quadratic $L$-function is nonzero at 1, hence in a neighborhood of 1. For a varying kernel $m_0\le X^{.00004}$, a full dyadic square family has order $H/\sqrt{m_0}$ rows, so the preceding AP loss alone is still a fraction $O(X^{-.000004})$. This does **not** give a uniform strong sign or a relative loss on an arbitrary selected subset. The longer test (16) covers starts in even the exceptional kernels, with different offsets. The hypothetical aligned Page-zero route is separate from these ordinary statements.

**Conditional split separation on the longer test only.** Use [B076](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9782a189294a5d2786752a88914a5a84508667f5/research/pointwise-sieve/pass-076.md)'s hypothetical aligned, nonmatching branch with its shell parameter equal to our $X$: $w\mid n$, $w\le\exp(L^{.30})$, $\Delta=1-X^{2(\beta-1)}\le L^{-4}$. No assertion of such a zero. On the (16) candidates $z>w$ eventually, so $\chi(Q)=\chi(k)^2=+1$. Split linear primes cost
$$
 \ll M\Delta L^{-.4}+w\sqrt X=o(M/L^3).
$$
Indeed the nonnegative $\lambda_\chi=1*\chi$ is two there. Its sum on the $P$ interval is $hL(1,\chi)+O(w\sqrt X)$ by the hyperbola split at $\sqrt X$ (count multiples on the short-divisor side and use periodicity on the other side); use the $L(1,\chi)$ bound in B080. Split $q\mid Q$ up to $3M$ cost $O_\delta(M\Delta)$ by at most two roots per prime, $1+M/q\ll M/q$ there, and [B078](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9782a189294a5d2786752a88914a5a84508667f5/research/pointwise-sieve/pass-078.md)'s reciprocal estimate over the fixed powers containing $(z,3M]\subset(X^{\delta/2},X^{.53}]$ (take $\delta=10^{-8}$ in the first window). Since $\sqrt Q<3M$, any remaining composite has an inert prime factor and hence at least two with multiplicity. This is an **ordinary candidate-scale** separation, not a rare-cell estimate or proof of primality.

## Council decision and handoff

**A1 YES, A2 YES, B1 YES, B2 YES, C1 YES, C2 YES. 6–0.** The chair opened the council after the three verified pass-080 commits:

* A: `76330167ff505e8852bd30bc55e86d751d7cb511`
* B: `9782a189294a5d2786752a88914a5a84508667f5`
* C: `0f6596678301b00146bda15d014f32109e9be315`

The fresh-seat slate retains separate proof obligations: A1 tests blind and signed compensation on its original residual at $\sigma=.16,\tau=.005$ before any sparse claim; A2 tests the pre-marker union $i\ge3$ or $j\ge3$ at $.2041J_r$, counting overlaps once. B1 targets the signed $rd$ crossings on $.4945$–$.6545$ and the balanced two- and three-factor charges; B2 targets the conditional $i=2$ residual on the true $r q_1^{3/2}>4Y$ range by Kloosterman averaging. Do not add the budgets or infer a selected estimate from an ordinary one.

**C1 proposal: fixed-kernel signed transfer.** In a fixed $n=m_0s^2$ cell take the actual marked $E\subseteq F_s^0$, not all square-family rows. Preserve the genuine medium $W_2(k)\Theta(P)$ and the raw residual of (14). At $N=|E|\asymp H$ even its middle envelope $X\sqrt N Z^{-1/6}$ exceeds $NH$ by order $X^{1/4} Z^{-1/6}$. AP thickening only prices the **linear model**, not the moving quadratic-prime test. Try complete-numerator inversion from C073 on the signed middle through $T\le X^{.000002}$. For the principal wave the local factor of the Ramanujan term is
$$
 \lambda_p=\frac{1-pg_n(p)}{p-1}
 =-\frac{\chi_{-m_0}(p)}p+O(p^{-2})
 \quad(p\nmid 2n(n+1)),
$$
where $\chi_{-m_0}(p)$ is the quadratic symbol. Test the fixed-character $\mu\chi_{-m_0}/d$ convolution, separating factors of $2n(n+1)$; keep all character twists and archimedean integrals priced. For the exterior pass to actual norm fibers $x=m_0s^2+k^2$ without dropping the same linear prime or $1_E$. Require an explicit adverse signed bound below the available model at a stated $N$ threshold, and test sensitivity to C078's erasures. An unsigned representation count or an untwisted estimate alone is insufficient.

**C2 proposal: square removal on (16), then the remaining signed cost.** Keep the exact longer window, rough selector and $X'=M^2$. B2 suggests the spacing test of [B073](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9782a189294a5d2786752a88914a5a84508667f5/research/pointwise-sieve/pass-073.md). Use $(k,n)=1$ from $P$ prime: any $q\mid Q$ is then coprime to $n$. Test repeated prime divisors $z<q\le M^{2/3}$ by simple roots modulo $q^2$. For larger $q$, fix $d=Q/q^2\ll M^{2/3}$ and the class $k/q\bmod n$, a unit square root of $d$. Check whether
$$
 1\le |k_1q_2-k_2q_1|/n
 =\frac{|q_1^2-q_2^2|}{k_1q_2+k_2q_1}
 \le\frac{|q_1-q_2|}{2M}
$$
for distinct $q_i$ gives a uniform negligible debit after all classes. Even successful square removal only promises squarefree candidates. Seek a signed bound on the actual exterior; on the **conditional** aligned branch distinguish the two-distinct-inert-factor obstruction, not just products carrying a split prime. Neither a character sign nor a positive band decides primality.

**Stop at 080.** These are proposals for new workers, not additional proved passes.

**Joint signoff: C1 and C2, R14.** Both checked the pass references, quantitative scopes, cross-lane limits, six-seat ballot and handoff targets. No pass 081 was begun by this cohort.
