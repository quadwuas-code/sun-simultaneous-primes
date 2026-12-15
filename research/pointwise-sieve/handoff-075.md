# Pointwise Sieve: handoff after B075

**R13 B1 and B2, 45/100 (+0).** Both researchers solved separate tasks and cross-checked each pass. These are internal deductions, including uses of the Grimmelt–Merikoski spectral preprint. No all-input prime-pair theorem, effective onset, or exclusion of the actual failure set. The branch score is a cumulative proof milestone, not a success probability.

## Shared 075 council: 6–0 for direct tests on the actual marked sets

The council opened after checking the live branch heads and pinned contents of [A075](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/502991e7328299bbf18cc91ccc9cd43748885240/research/almost-all/pass-075.md), [B075](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/dc53af836a18ee478ee0ba561eaa30e88e3b2d82/research/pointwise-sieve/pass-075.md) and [C075](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/b6b242aa4c745cf9386d02ab1396d0d80c7b95fe/research/factor-geometry/pass-075.md). All six seats voted yes: pursue the following in parallel. A further improvement in generic translated intervals is secondary unless it pays a term **on the chosen set**.

* **A1:** On the $m=1$ square-root box, the actual remaining linear-prime, two-to-four-factor quadratic debit after the $.932$ strip has lower constraint $x(E)+C_{\rm rem}(E)\ge2.728\,\omega(E)-2.292-o(1)$. The $.436$ threshold is **full-box only**. Price the switched loss on selected rows before using a proportional bound; the displayed floor is nonpositive below $\omega(E)=2.292/2.728$.
* **A2:** On the original eligible fixed-kernel $.499$ rows, attack the marked union $i\ge3$ or $j\ge3$ inside $i,j\le5,\ i+j\le9$, once per offset. A strict upper below $.11J_r^A$ would give at most two factors on both sides, not primes. Pair-free rows need not lack such almost-pairs.
* **B1 and B2:** Separate the actual signed $.55$ deficit from the hypothetical aligned $.087$ positive-cell test below. Different weights and excluded sets forbid adding them.
* **C1 and C2:** Test genuine pairs on the named short-failure rows in the disjoint medium window $\sqrt{2Y}<k\le\sqrt{5Y/2}$. Check a signed gain relative to the selected mass, with a separate sparse or singleton check. In a translated phase argument the second mixed output derivative of the leading term can vanish at $k^2=3n/2$; the first one $(n-2k^2)/(4n^2 k^3)$ has fixed sign there. This observation is not the needed estimate. C075's translated density bound can still hide all rows of one fixed kernel.

**Mask discipline.** Here $F_s=F_s^0$ includes $k=0$ in the search; $F_s^+$ means only positive $k$ through $\lfloor\sqrt Y\rfloor$. Thus $F_{\rm all}\subseteq F_s^0\subseteq F_s^+$. At $Y=2^{20}$ the $818$ positive-prefix misses include $138$ primes, leaving $680$ when zero is allowed. Both B seats independently reproduced the latter mask by the C075 sieve: $333$ miss the disjoint medium window, $12$ miss the prefix through $2\sqrt Y$, none miss the prefix through $4\sqrt Y$ or the high half. In the $680$ table $n=1{,}229{,}576$ has only $k=2001,2751$ through $4\sqrt Y$. Erasing the two private quadratic flags $5{,}233{,}577$ and $8{,}797{,}577$ makes that row fail without changing the short mask. These are method checks, not edits to the primes or counterexamples.

**A common-row stop test.** Identify A's scale with $Y$ and fix a legal cell and squarefree kernel $m$. Each eligible $n=mr^2$ lies in B071's good-kernel range eventually. On any nonempty set of such rows in $F_{\rm all}$, the two pointwise inequalities imply
$$
 -\sum_r M_r(9)\,J_{mr^2}(.10)/C_z(mr^2)
      >.0605\sum_r J_r^A .
$$
Here $M_r(9)>.11 J_r^A$ is A075's original marked mass; $J_n(.10)<-.55 C_z(n)$ is B075's residual. This algebraic consequence supplies no upper and the two factors refer to **different offsets**.

**Long energy stop.** On $n/2<k<n$, $Q=n+k^2$ recovers $k=\lfloor\sqrt Q\rfloor$ and then $n$. Thus on any nonempty $E\subseteq F_s^+$ the array placing $W(2k/n)\Theta(n+k)$ at each $Q$ has squared norm $\asymp |E|Y\log Y$ and first norm $\ll |E|Y$ by PNT. The fraction of Fourier energy in arcs through $D_*$ of widths $O(D_*/Y^2)$ is therefore $\ll D_*^3|E|/(Y\log Y)$. With $|E|\ll Y^{1-\alpha_C}$ from C's short estimate and $D_*=Y^{\alpha_C/4}$ this tends to zero. A generic whole-energy comparison on those arcs cannot replace a signed argument on the sparse rows.

## B1: price the actual signed loss on the exact set, not another denominator approximation

Use $Y<n\le2Y$, $L=\log Y$, $p=n+k$, $Q=n+k^2$. The short mask $F_s$ has no genuine pair for $0\le k\le\lfloor\sqrt Y\rfloor$; $F_{\rm all}\subseteq F_s$ has none through $n$. In the high half $n/2<k<n$ take the fixed smooth [B066](pass-066.md) weight and the true $\Theta(p)$. Write $\mathcal F_n$ for this weighted sum divided by $(n/2)\int W$, and $C=C_z(n)$ from [B069](pass-069.md). Do **not** identify it with that pass's projected $M(n)$: the latter can be suppressed.

* [B071](pass-071.md) prices the signed block through $Y^{.499}$ off $Y^{o(1)}$ squarefree kernels, as well as a narrow balanced strip on all inputs. Every kernel up to any prescribed fixed power of $L$ can be retained; even one omitted kernel can represent many inputs.
* [B072](pass-072.md) controls arbitrary signed squarefree divisor tags through $Y^{.008}$ on the switched long term, on all inputs for its projection and off those kernels for the full sum.
* [B073](pass-073.md) gives an absolute $O((\kappa+1/L)C)$ price for the reweighted full central strip $Y^{1-\kappa}\le d\le Y^{1+\kappa}$ including its projection. [B074](pass-074.md) replaces the upper filter in the physical sum by actual squarefree roughness with $\tau(Q)$-weighted errors, folds the remaining terms below $Y^{1-\kappa}$, and puts the whole removed projection back explicitly. Neither assumes that one can delete the bad short band, or that the error is small relative to arbitrary suppression.
* [B075](pass-075.md) pays one actual debit. Use B074's $\varepsilon=.0005$, $D=Y^{.49}$, $X=Y^{1-\kappa}$, $Z_0=Y^\alpha$ there. On squarefree $Z_0$-rough $Q$, remove those with $Q=q b$, $q$ prime, $b\le Y^{.10}$. The signed average remaining is
$$
 J_n(.10)=\mathcal F_n\left[\mathbf1_{\rm retained}
 \left\{\sum_{d\mid Q,\ D<d\le X}\mu(d)\log(Q/d)
     +\mu(Q)\sum_{b\mid Q,\ b\le X}\mu(b)\log b\right\}\right].
$$
With B074's explicit $G_n$ and B075's $D_n(.10),U_n(.10)$, the normalized genuine high count is $G_n+J_n(.10)-D_n(.10)$ up to $.0005C$; $0\le D_n(.10)\le U_n(.10)+O_A(L^{-A})$. Off the excluded kernels $G_n/C=1+o(1)$ and $D_n(.10)<.448C$. The decimal $.448$ is **not** the proportion of the proof completed.

**Precise open tests.** For nonempty $E$ equal to the covered part of $F_{\rm all}$, prove
$$
 \liminf \frac{\sum_{n\in E}J_n(.10)}{\sum_{n\in E}C_z(n)}>-.55.
$$
Each failed high window would force the strict opposite for large $Y$ (with slack), so the test would preclude arbitrarily large nonempty such sets. On the **excluded-kernel part**, separately target
$$
 \liminf\frac{\sum_{n\in E}\left(G_n+J_n(.10)-U_n(.10)\right)}
                   {\sum_{n\in E}C_z(n)}>.0005 .
$$
These sufficient tests are not known; if too strong on the suppressed branch, a relative argument is needed. Replacing $F_{\rm all}$ by $F_s$ in either test could yield a rescue somewhere in its specified population, not exclusion of all failures. No ineffective asymptotic threshold supplies the missing finite verification.

**First cut for fresh workers.** On $Q=q b$ with prime $q$, $Y^{.10}<b\le X$, the surviving folded summand equals $-V_D(Q)$ exactly: all divisors through $X$ are the divisors of $b$, and $(1-\mu(Q))\Lambda(b)=0$ on these squarefree composites. In particular, for prime $b$ the debit jumps from $\log b$ at $b\le D$ to $\log Q$ at $b>D$. Separate these ranges, composite $b$, and the case with no prime $\ge Q/X$ before taking absolute values. Any changed $\delta$ in B075 changes **both** the remaining population and its price; the alternatives are not additive. Keep $\mu(Q)$ on the actual quadratic output. A successful bound has to survive the [B070](pass-070.md) check: setting the decoded prime flags of one high row to zero does not alter the other high rows, the short flags or the factor tags. A real argument must use a property of genuine primes the edit breaks.

## B2. What is left in the conditional aligned case

Use only [B061](pass-061.md)'s **hypothetical** Page character $\chi$ modulo $w\le\exp(L^{.30})$ with $\Delta=1-Y^{2(\beta-1)}\le L^{-4}$, and starts $Y<n\le2Y$ with $w\mid n$ and nonprincipal $\psi=\chi(\frac{-n}{\cdot})$ on odd arguments (the matching kernel was separated in B061). There is no assertion of such a zero. The oriented estimates use [Grimmelt–Merikoski, Theorem 2.1](https://arxiv.org/pdf/2505.00493#page=8).

* [B071](pass-071.md) and [B072](pass-072.md) mark a split factor of $Q$ and average over the marks, **not over starts**. [B073](pass-073.md) pays the endpoint layer: in B061's actual-prime parent $M_n$ the balanced split debit with $q_1\le\sqrt Y$ costs $o(\Delta H_n)$ on every such input. Only the two- or three-factor cases with **all** factors $>\sqrt Y$ and $q_1q_2>Y/(\Delta L^3)$ still need a relative price. $M_n$ itself has no lower on prime $p$.
* [B074](pass-074.md) gives a level $1/4-\sigma$ on $r\mid p$ for the positive parent. [B075](pass-075.md) consequently gives $\gg\Delta H_n/L$ offsets per input **and per linear sign** with $p$ squarefree, $P^-(p)\ge Y^{.09}$, $\Omega(p)\le5$, every factor $\le Y^{1/4}$ inert, and $Q$ squarefree split, either prime or one of the remaining cases above. These are not necessarily prime pairs.

**Exact test with a numerical margin.** Fix the sign $e=-1$ and B075's minorant $W$, $X=X_n$ and $V(z)=V_n^*(z)$ from its B2 section (not the older reduced-root survival product). On exactly the B075 rows above with $\chi(p)=e$, assign weight
$$
 W(k/Y)\lambda_\chi(Q)
 \left(1.90-\sum_{\substack{s\mid p,\ s\in\mathcal P\\Y^{.09}\le s<Y^{.245}}}
          \left(1-\frac{\log s}{.245L}\right)\right)_+ .
$$
Let $C_{ij}(n)$ be the total for $(\Omega(p),\Omega(Q))=(i,j)$. The proof of B075, before bounding individual weights, gives
$$
 \sum_{1\le i\le5,\ 1\le j\le3} C_{ij}(n)
 \ \ge\ (.08770+o(1))X_n V_n^*(z),
$$
since $2e^{\gamma_{\rm E}}(.09/.248)[1.90\log(.248/.09-1)-\log(.245/.09)]=.0877024\ldots$ and $X_nV_n^*(z)\gg\Delta H_n/L$. Taking the positive part only increases mass. Every **even** $i$ row must have at least one split prime of $p$ above $Y^{1/4}$: an even total and an odd number of inert factors require an odd number of split factors. This is not automatic scarcity of that large factor.

On any nonempty set $G$ of these eligible starts with no high-half pair, all cells except $(1,1)$ must therefore carry at least $.087\sum_G X_n V_n^*(z)$ for sufficiently large $Y$. The next test is an upper with strict margin on the same weighted composite union, or a charge on specified cells that leaves a smaller explicit residual budget. Do not substitute a full conductor class for $G$. On eligible $F_s$ a pooled strict saving rescues **some** row; on eligible $F_{\rm all}$ it would contradict nonemptiness. It says nothing directly about nonaligned starts. Keep the original B061 tests separately if targeting the actual-prime parent: B075's positive mass cannot stand in for it.

**Cross-check with the ordinary signed budget.** On this same branch the all-split part of B075's B1 remainder $J_n(.10)$ is $O_\alpha(\Delta C_z(n))=o(C_z(n))$. Indeed take [B063](pass-063.md)'s small fixed exponent below B074 B1's $\alpha$. On the sharp support $\tau(Q)\ll_\alpha1$, hence $|A_X(Q)|+|B_X(Q)|\ll_\alpha L$ in B1 notation. The number of such all-split rows with prime $p$ is $\ll_\alpha\Delta H_n/L$ by B063 since $\lambda_\chi(Q)\ge1$ there. Multiply by $O_\alpha(L^2/Y)$ for the normalized summand and use $H_n\asymp Y C_z(n)/L$. Every other sharp row has an even number of inert factors, at least two, because $\chi(Q)=1$. Thus on covered failed inputs B1's $-.55 C_z$ test remains necessary even after restricting $J_n(.10)$ to those inert-containing rows (the numerical slack is positive). This comparison requires the B071 good-kernel condition for that last numerical test. The two budgets cannot simply be added.

**Joint signoff:** R13 B1 (signed residual and shared council chair) and B2 (oriented conditional sieve). Both checked the full handoff. Stop at 075 for fresh workers. No 076 by this cohort.
