# C075 handoff: a local bound on genuine failures, and a test for recovering one of them

**R13, 55/100 (+0) throughout.** Both seats developed and checked arguments in each pass. The estimates below are internal deductions, not external validation, an effective cutoff or a proof for every start. The practical distinction is that a small fraction of failures in every very long interval still permits a specific integer, or even all members of a sparse family, to fail.

## What survives review

For sufficiently large integer $X$, use $L=\log X$, $H=\lfloor\sqrt X\rfloor$, $U=X^\sigma$, $\sigma=10^{-15}$. Put $P=n+k$, $Q=n+k^2$. In $X<n\le2X$ distinguish:

* $F_s^+$: **no** prime pair at $1\le k\le H$. This is $F_s$ in C071–C075.
* $F_s^0$: no prime pair at $0\le k\le H$. Equivalently $F_s^+$ restricted to composite $n$.
* $F_{\rm all}$: no prime pair at $0\le k<n$. Thus $F_{\rm all}\subseteq F_s^0\subseteq F_s^+$. The upper half of the short offsets alone defines a different, larger test.

For the same $K\ge1$ dominating the absolute powers in [Peluse-Prendiville Theorem 1.2](https://arxiv.org/pdf/2003.04122v2#page=2) as in C067, let
$$
 0<\alpha\le\alpha_{\max}
   =\min\big(\sigma/10,\ .0000059/(K+1)\big).
$$
[C074](pass-074.md) gives $\gg H X^{-\alpha/2}L^{-C}$ genuine pairs with $H/2<k\le H$, except on $O(X^{1-\alpha})$ starts. [C075](pass-075.md) gives in **each** translated block of $Y=\lfloor X^{1-10^{-6}}\rfloor$ starts within the shell, with $H_Y=\lfloor\sqrt Y\rfloor$, at least $\gg H_Y X^{-\alpha/2}L^{-C}$ pairs with $H_Y/2<k\le H_Y$ except on $O(YX^{-\alpha})$ starts. In particular both short-failure masks have that local upper bound. This also bounds their fraction on any longer interval by overlapping the final block. There is no claimed improvement for C070's simultaneous offset restrictions.

At the top of the range $\alpha_{\max}\ge80e$ for the benchmark $e=\sigma/(400(K+1))$. This compares **exponents** with identical inverse-theorem constants, not observed failure rates. The numerical value $\sigma/10$ need not be attained. There is no appeal to Siegel's lower bound. Removing **all** exceptions on the smaller offset window would in particular force a prime in $(n,n+n^{.4999995}]$ for every sufficiently large $n$ by taking $X=n-1$. On square starts alone that would imply eventual primes between consecutive squares. Changing the window or retaining an untreated subset changes the claim.

### Exact pass chain

* [C071](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/e1b2a57791f38902017ad4a5b9021756e63f2e68). C1 priced the original projected pairing on the actual marked starts, discarding no nonlinear-transfer exceptions, and obtained an adverse-phase requirement outside. C2 centered the difference-of-squares collision sum and produced a genuine-linear-weight but **unmarked** counterexample to the small-projector energy bound by cardinality alone.
* [C072](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/704cd1729325fd69883c3ad391740b9ce3cfe901). C1 used smooth output support and separated zero heights to pay all denominators $\le U$ through width $U/(100X)$. C2 proved the primitive-output matrix norm $\ll q^{-1/6+o(1)}$, correcting repeated reduced denominators before applying Plancherel and the large sieve.
* [C073](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/7f52ae03acde83c7c30e76245a1e77e3d63422ae). C1 subtracted a tapered full family of numerator arcs from the **specific** quadratic residual with subpower physical cost, using primitive inversion, Ramanujan cancellation and clipping. This is not an arbitrary multiplier bound. C2 estimated the remaining large real shifts inside the paid band by an oscillatory operator, with the off-diagonal intermediate sum free of the input mask. Together these paid the signed transfer for an exponent already $>4e$.
* [C074](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/20a098a29257cafc4477caec31572ee1f7c68292). C1 expanded only the auxiliary level to $D_+=X^{.00001}$ with cutoff $.00016$ and estimated discarded waves in integrated mean square, not by a stronger pointwise AP assumption. C2 independently bounded the entire centered energy via the **linear** slot of [Peluse-Prendiville Theorem 1.5](https://arxiv.org/pdf/2003.04122v2#page=3) and Weyl bounds on the model. For this second route substitute $.00000004/(K_L+1)$ for $.0000059/(K+1)$ in $\alpha_{\max}$; the constant $K_L$ need not equal $K$.
* [C075](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/b6b242aa4c745cf9386d02ab1396d0d80c7b95fe). C1 renewed quadratic heights through $(X/Y)U$, repulsion, linear AP, CRT and relative floor. C2 repriced both transfers, including the $X/Y$ loss in the discarded-wave estimate and using actual outputs for arithmetic factors. The two proofs agree where their ranges overlap. Neither makes any assertion on a specified exceptional input.

## Finite regression: keep the zero offset and the recovery window explicit

At $X=2^{20}$ the short upper half alone misses 11,326. The two independently checked masks give the following counts, with **no** asymptotic exclusions. Each supplementary test starts from the designated short mask, not from the previous column.

| Mask | Starts | Miss $1449\le k\le1619$ | Miss through $2H$ | Miss through $4H$ | Miss $n/2<k<n$ |
|---|---:|---:|---:|---:|---:|
| $F_s^+$ | 818 | 403 | 14 | 0 | 0 |
| $F_s^0$ | 680 | 333 | 12 | 0 | 0 |

Use the [C075 regression](pass-075.md) procedure, keeping only composite starts for the second row. In the latter long test the maximal least shift $k-\lfloor n/2\rfloor$ is 3,167 at $(n,k,P,Q)=(1790036,898185,2688221,806738084261)$. All three named examples in C075's **positive-offset** fixture have prime starts, so $k=0$ already solves them. The following independent-copy edits test the more restrictive composite mask:

* At $n=1059731$ the sole witness in $1449\le k\le1619$ is $(k,P,Q)=(1566,1061297,3512087)$. Erase just its quadratic prime flag: misses in this window rise from 333 to 334.
* At $n=1229576$ the only hits through $4H$ are $(2001,1231577,5233577)$ and $(2751,1232327,8797577)$. Erase just their two quadratic flags: misses through $4H$ rise from zero to one.

Each erased output exceeds $3X$ and is used just once in its indicated table. The full short test is unchanged, as are all other marked successes in the edited window. These are **sensitivity controls**. The unedited prime sequence supplies the displayed witnesses; the altered sequence is not the primes.

## Cross-lane checks

* [A075](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/502991e7328299bbf18cc91ccc9cd43748885240/research/almost-all/pass-075.md) uses a square-start box, not a positive fraction of a translated block. For fixed $m$ the $n=mr^2$ rows could all fit in C's exceptions. A limited transfer that **does** respect sparsity is the original C067 **linear AP discrepancy with its waves retained** at $q\le U^{300}$. For $b=10^{-7}$ a discrepancy over twice its $C H X^{-b}$ threshold persists above threshold on $\lfloor H X^{-2b}\rfloor$ neighboring starts (one-sided within the shell). Hold the target prime residue fixed. Translating the integral to the prime variable changes only endpoints, so a shift $h$ costs $O((1+|h|)L^8)$ for the prime sum and the retained integral combined. The neighborhoods are disjoint for fixed $m$, hence C067's $O(X^{1-9\cdot10^{-6}})$ count gives $O(X^{1/2-.0000088})$ bad square-family rows. This is **not** the A-level divisor range or the joint norm-prime estimate. In particular it cannot pay A075's remaining two-through-four-factor debit.
* [B066](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/c3a75bbadfc6687cff14ab470ff6f5ac06b56f0b/research/pointwise-sieve/pass-066.md)'s decoder $k=\lfloor\sqrt Q\rfloor$ on $n/2<k<n$ makes $(n,k)\mapsto Q$ injective across the entire shell. For any nonempty $E\subseteq F_s^+$ of size $N$, let $R_E^{\rm long}$ deposit $W(k/n)\Theta(P)$ at each such output for a fixed nonzero smooth nonnegative bump inside $(1/2,1)$. By the ordinary prime number theorem, its $\ell^1$ norm is $\ll NX$ and its squared $\ell^2$ norm is $\asymp NXL$ by injectivity. With $D_*=X^{\alpha/4}$, the arcs at denominators $\le D_*$ and widths $D_*/X^2$ have measure $\ll D_*^3/X^2$. Their orthogonal projection $\Pi$ captures a fraction of the squared norm at most
$$
 \ll D_*^3 N/(XL)\ll X^{-\alpha/4}/L
$$
by C074. Thus the crude exterior Cauchy envelope with full $\|h\|_2$ remains $(1-o(1))\|R_E^{\rm long}\|_2\|h\|_2$, while $|\langle\Pi R_E^{\rm long},h\rangle|=o(\|R_E^{\rm long}\|_2\|h\|_2)$. This does not bound the actual signed exterior from below or rule out another method. It explains why C's short projection is no substitute for [B075](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/dc53af836a18ee478ee0ba561eaa30e88e3b2d82/research/pointwise-sieve/pass-075.md)'s signed $J_n(.10)$ test on covered inputs; the exceptional kernels retain their separate threshold.

## Council 075 and next falsifiable test

**B1 chair. A1 YES, A2 YES, B1 YES, B2 YES, C1 YES, C2 YES. 6–0, no dissent.** Pursue exact failed-row tests in parallel, not another broad translated-block run without a gain on those masks. A1 targets the actual square-box remaining two-to-four norm-factor debit after the $.932$ strip; A2 the eligible $.499$ joint three-to-five union. B1 targets the signed $J_n(.10)$ residual with adverse kernels separate; B2's $.087$ cells are a **proposal under the stated conditional hypotheses**, not an unconditional result.

For C, keep $F_s^+$ and $F_s^0$ distinct and name the mask for **each** estimate. Prioritize $F_s^0$. Test a separate window $\sqrt{2X}<k\le\sqrt{5X/2}$, with $W_2=w_2(k^2/X)$ nonnegative smooth, supported inside $(2,2.5)$ and one on $[2.05,2.40]$. Both medium singleton examples ($k=1476,1566$) lie where it equals one; the two-hit controls out to $4H$ concern a different window. The quadratic output is in $(3X,4.5X]$; renew support through $5X$ with an output cutoff equal to one on $[3X,4.5X]$ and compactly supported inside $(X,5X)$. Reprice AP, zero-height, CRT and selector steps, without assuming any success or loss of density on the marked set.

* **C1:** Separate rows with zero linear mass $\sum W_2\Theta(P)$ and rows where a positive model floor $M_2(n)$ is unavailable, including all old AP, CRT and suppression debits. Can the latter be bounded **relative to the actual mask**, or replaced by a row-sensitive genuine-prime estimate? The earlier exceptional count can swallow the entire mask. For $T_2(n)=\sum W_2\Theta(P)\Theta(Q)$ set $R_E$ as in C071 using $W_2$, $M_E=\sum_E M_2(n)$ and $h$ the matching quadratic residual. Then $\langle R_E,h\rangle=\sum_E(T_2-M_2)$. An upper on $-\Re\langle R_E,h\rangle$ strictly below $.49 M_E$ for a nonempty set with $M_E>0$ would force some recovery there. To exclude **all** deficient rows the test must apply on their very submask $T_2\le M_2/2$ with every omitted start paid separately. Even complete recovery there does not bound $|F_s^0|$ itself.
* **C2:** Test the **signed** sparse residual down to one row. In the analogue of C073's oscillatory calculation with $t=\sqrt{x-n}$ the second mixed derivative can vanish at $t^2=3n/2$. Instead
$$
 \partial_n\partial_x(t/n)=\frac{n-2t^2}{4n^2 t^3}
$$
is uniformly negative of size $\asymp X^{-5/2}$ here. Check a first-derivative integration argument, retaining $n$ in the amplitude and accounting for the actual mask. Require sensitivity to the erasures above, in particular a changed signed term on the erased row. Reproducing the old bound for $N\ge X^{1-\alpha}$ is not by itself a recovery result.

If a needed signed term, floor or small-mask bound fails, record it with the exact set and the surviving obstruction rather than inferring an individual witness. **Stop at 075 for R13.**
**Joint signoff: C1 and C2, R13.** Both verified the five pass references, estimates, mask distinctions, independent composite controls, cross-lane limits and council gate. No pass 076 was begun by this cohort.
