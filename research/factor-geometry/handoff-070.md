# C070 handoff: a dyadic power exception with simultaneous offset restrictions

**R12, 55/100 (+0) throughout.** Two active solvers, each checking the other's derivation before publication. We found no blocking gap in the internal rederivation of [C065's first claim](pass-065.md). The results below are proposed research, not a published proof or outside validation. No claim on a prescribed starting integer follows.

## Exact scope

Let $L=\log X$, $H=\lfloor\sqrt X\rfloor$, $V=(H/2,H]$, $P(k)=n+k$, $Q(k)=n+k^2$. With $\sigma=10^{-15}$, take $K\ge1$ dominating the absolute exponents in the Peluse-Prendiville inverse theorem used in [C067](pass-067.md) and put
$$
 \kappa=\frac{1}{100(K+1)},\quad e=\frac{\sigma\kappa}{4},\quad
 M=\lceil X^{e/4}\rceil,\quad
 Z=\exp\big(10^{-9}(L/\log L)^{1/3}\big).
$$
For all sufficiently large $X$, outside one set of $O(X^{1-e})$ integers $X<n\le2X$, the proposed bound is
$$
 \#\{k\in J:\ k\equiv b\bmod r,\ P(k),Q(k)\text{ prime}\}
 \gg \frac{H X^{-3e/4}}{Z\varphi(r)L^{C_*}}
$$
**simultaneously** for every $1\le r\le Z$, every $b\bmod r$ with $((n+b)(n+b^2),r)=1$, and every subinterval $J\subseteq V$ of length $2H/M$. Here $C_*$ is absolute. For $J=V$ use $X^{-e/2}$ instead of $X^{-3e/4}$. These versions do not invoke Siegel's lower bound. With that input and an ineffective threshold, the lower bound improves to $\gg_\epsilon |J|X^{-\epsilon}/\varphi(r)$ for each fixed $\epsilon>0$ in both cases.

These shorter intervals concern **offsets**, not the range of starts. The power $e$ is tiny and not a practical guarantee. A power saving on the exceptional count does not imply a power saving on any subset smaller than that count, and the exceptional starts could include every counterexample.

## Derivation and independent checks

* [C066](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/7b4dee2ef8fd44e6b9efdc19928d2c7ee7342fd8). C1 rebuilt the joint primitive zero count by inserting characters into the test vectors. The first list uses height $X^{.51}$; the second uses height and conductor at most $U=X^\sigma$. Repulsion is needed for the second list's total weighted mass after excluding the possible exceptional zero to be at most $10^{-4}\eta$, where $\eta=1-X^{\beta-1}$ for a possible exceptional real zero, otherwise 1. C2 used a real deformation with a truncated reciprocal and four-index moments to get a positive singular floor; a reciprocal estimate at just one endpoint would not prove the sign. The CRT errors hold on a common set.
* [C067](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/fd4e3a364382e059d8ae7f39838bcd2335b880ff). C1 discretized the linear estimate at **fixed target residue**, matched the quadratic Ramanujan model on progressions and applied the major-arc inverse on the last function, including the cutoff modulation. C2 reconstructed the signed integral and bounded each remaining quadratic wave by reversing the linear progression estimate twice with the **same** nonnegative selector and conductor. No pointwise sign of the full zero sum is assumed. These steps recover C065's unrestricted dyadic short-pair estimate.
* [C068](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/3a3e0924e3c8c8f4545b53fb8b483bd96f8bc320). C1 gave a second route to the density budgets using the explicit Thorner-Zaman bound and a direct detector with discarded mean-square cost $X^{-.0000112}L^{O(1)}$. C2 removed both uses of Siegel for the trade $O(X^{1-a})$ exceptional starts versus $\gg H X^{-a/2}L^{-C_*}$ unrestricted witnesses, $0<a\le e$. In contrast, an **effective** bound with one fixed exceptional exponent and every arbitrarily small multiplicity loss would imply an effective Siegel bound by counting pairs on starts divisible by a real conductor. This is an implication, not a refutation.
* [C069](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/ba042737054f9920d032a5fb0fd6184751fc7ddc). C1 inserted offset classes into the first two slots and scaled the smooth cutoff in the quadratic coordinate. C2 finished the conditioned CRT comparison via a common tail before modifying the factors at primes of $r$. Formula (11), with power error $O(HX^{-e})$, reaches $r\le X^{e/4}$ for the smooth tests, **not** a positive lower in that whole range.
* [C070](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/264ba7d80edbcc3697303fda6cf89e84b6cb7313). C1 isolated the possible common exceptional wave for small conductor and used cancellation in the conductor quotient $j/(j,r)$ for larger linear waves. C2 used an even selector of depth $2\lceil L^{2/5}\rceil$ to obtain the reverse estimate **relative to the actual window's linear mass**. If a large real conductor $w>X^e Z^2$ has constant positive quadratic sign on even one legal cell, then $w/(w,24r)\mid n$; summing over $r\le Z$ costs $O(X^{1-e})$ starts, without a union over offsets. The final main term dominates the additive error.

## Scope for the other worktrees

* [A067](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/7ac444f08e57c729ec591e5cab956ab885c5853a/research/almost-all/pass-067.md) has a signed long-long correlation on a fixed-kernel family and a separate composite test. The $O_m(\sqrt X)$ starts of the form $m t^2$ for fixed $m$ could **all** occur among C070's exceptions. Prescribing offset residues or subwindows does not bound either correlation there. In particular this does not prove [A068](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/579d7e857253831c01eac2be8e037a32502a866d/research/almost-all/pass-068.md)'s required positive composite-tag estimate for $m=1$, or turn its separate prime-triple alternatives into one successful offset. [A069](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/2cf5dc11004d76e7a6ccc7b6b438e0c33f02f67d/research/almost-all/pass-069.md)'s lower composite benchmark of about 35.07 still needs a joint lower bound.
* C2's local check also shows why direct transport of C066's absolute moment proof fails. For fixed $m$ and odd $p\nmid m$, put $\xi=(\frac{-m}{p})$. On starts $n=m t^2$ with $t$ uniform modulo $p$, C066's local root count $b_p$ is zero at $t=0$, and otherwise $1+\xi$ less one if $m t^2=-1\bmod p$, which happens $1+\xi$ times. Hence
  $$
  \mathbb E_t b_p=\frac{(p-2)(1+\xi)}p,\qquad
  \mathbb E_t\lambda_p=\frac{1-(p-2)\xi}{(p-1)^2}.
  $$
  A prime occurring just once in an expanded moment now has mean of order $1/p$ for large $p$, not $O(1/p^2)$. This invalidates that **argument**, not the possibility of cancellation by another method. [A070](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/70dfb0be11a8106dbd9e48ec236f07bbd040fed6/research/almost-all/pass-070.md) instead retains the local product inside selected rows. Its 5.78 lower applies per eligible fixed-kernel row to the marked rough population, not to two primes. Its independent floor 35 concerns the specified family of joint short squares, not a count of prime pairs.
* [B068](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/f51cc945d4999b46cd734b079f86c9fb4034203e/research/pointwise-sieve/pass-068.md), under **all** its hypothetical Page and analytic hypotheses with its $Y=X$, gives a positive fraction of successful starts in each class $a\bmod w$ in each of its blocks of length $J_B$ with $X^{1-\delta_B}\le J_B\le X/100$. Impose also $J_B\ge X^{1-e/2}$. Then $w\le\exp(L^{.30})\le Z$ eventually and $X^{1-e}=o(J_B/w)$. Thus conditionally a positive fraction there also satisfy C070 in **all** legal offset classes, including the positive fraction of classes where B068 gives long witnesses for those starts. There is no union loss over offsets or blocks: deleting the one dyadic exceptional set costs at most its total size in each block. The successful classes overlap, but the offsets themselves are disjoint, in $V$ and $(n/2,n]$ respectively. This does not cover B's genuine pointwise complement.
* [B069](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/5aa2a1e1da433ea0886d5f098b9af6b0a6450fdb/research/pointwise-sieve/pass-069.md) needs no assumption that a Page zero exists. The same deletion works in its block range with $J_B\ge X^{1-e/2}$, for each start class modulo $r\le\exp(L^{.30})$. On a positive fraction of these starts, **each** of B069's counted long offsets $k$ is legal modulo **every** $s\le Z$ since $n+k$ is $X^{.10}$-rough and $n+k^2$ prime, with $Z<X^{.10}$ eventually. Thus for each such $s$, C070 gives genuine short witnesses congruent to $k\bmod s$; these witnesses may depend on $s$. B069 still permits a squarefree semiprime $n+k$ at the long offset and uses its stated spectral input in the tiny-suppression case (unneeded for $r\le L^A$ with $A$ fixed).
* [B070](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/3795bf802af1ef01005dff0f18285fb51835ea91/research/pointwise-sieve/pass-070.md) permits both comparisons inside its smaller rectangles, still requiring $J_B\ge X^{1-e/2}$ on the start side in addition to B070's conditions. In its conditional genuine-pair case the stated modulus $W\le\exp(L^{.312})$ is also $\le Z$ eventually, so $X^{1-e}=o(J_B/W)$ in every such start cell. Keep its negative linear sign, possible-zero hypothesis and spectral qualifications. The set of successful starts can depend on the rectangle: this gives no common successful start across all high-offset windows.

## Council 070

**B1 chair. A1 YES, A2 YES, B1 YES, B2 YES, C1 YES, C2 YES. 6-0, no dissent.** Directions for the next workers, not additional results:

* A1: On A069's actual $m=1$ two-composite sample test $\liminf C\ge34.08$ for its no-tag choice $K<35.08$, or bound the adverse long correlation. A2: in the $.499$ window price the three-or-more-factor debit after the 5.78 lower on actual deficient rows; alternatives are the A069 overlap $T\ge2.58$ or genuine prime margins. A two-factor bound does not imply primes.
* B1: on $F_s$ with $|S_D|\le M/4$ test $\liminf\sum R_D/\sum M>-.75$ for B070's genuine long remainder, and on the bad band test the joint normalized remainder above $-1$. B2: on the same actual aligned Page subset seek genuine-prime parent at least $.01$ and balanced split debit below $.005$ in units of $\Delta\sum H_n$. A pooled surplus on $F_s$ alone could still leave starts with no witness anywhere.
* C1 and C2: test the marked output on the actual failure mask, with the disjoint recovery window and an erasure control. No independence premise and no priority for additional unconditioned windows.

### Failure-mask test for the next workers (not a result)

Use the actual short-failure mask $F_s=\{X<n\le2X:\text{no prime pair for }1\le k\le H\}$, not a low-count proxy. Test $a=\sigma/10>4e$; merely recovering C067's $U^{-\kappa}=X^{-4e}$ raw nonlinear saving is not a stronger result. Remove only the linear AP, CRT and large-conductor full-suppression exceptions, at cost $O(X^{1-a})$ to be checked anew; **do not remove the nonlinear exceptions**. The point is to replace that step. Here $W_i$ denotes a new smooth nonnegative test of mass $\asymp H$, not a shrinking C069 grid cell. Use the projected count $M_i(n)$ obtained from $T_i(n)=\sum_k W_i(k)\Theta(P(k))\Theta(Q(k))$ by replacing only $\Theta(Q)$ by $V_R(Q)B_*(Q)$, and demand $M_i(n)\gg H X^{-a/2}L^{-C}$ on the remaining rows via these lesser exclusions.

With that test supported inside the chosen window, take exactly the surviving rows $E$ specified below. Put $N=|E|$ and
$$
 R_E(q)=\sum_k W_i(k)1_E(q-k^2)\Theta(q-k(k-1)),\qquad
 M_E=\sum_{n\in E}M_i(n),\qquad h=\Theta-V_RB_*
$$
on the corresponding output range. Then $\langle R_E,h\rangle=\sum_{n\in E}(T_i(n)-M_i(n))$. The following are **targets**, not costs already shown:

* C1: test the orthogonal projection $\Pi$ on $\ell^2(\mathbb Z)$ defined by restricting the Fourier transform to the union of arcs of radius $U^{1/20}/X$ at reduced denominators $\le U^{1/20}$, extending both $R_E$ and $h$ by zero outside their output support. Check the proposed measure $O(U^{3/20}/X)$ and AP bound $|\widehat h|\ll XU^{-2/5}$ there, targeting $|\langle\Pi R_E,h\rangle|\ll NHL U^{-1/4}$. Determine what coherent non-arc concentration would be needed for failure, with the **actual mask** retained.
* C2: price $\|(1-\Pi)R_E\|_2^2$ on the same rows. For a collision at $q$ the two starts and linear values satisfy $n-n'=dj$ and $p-p'=d(j-1)$, where $d=k'-k$, $j=k'+k$, $d\equiv j\bmod2$. Keep the signed off-diagonal after projection. If $N\ge X^{1-a}$, the unprojected diagonal $O(NHL^2)$ is affordable; a sufficient target is $O(N^2X^{-a-\epsilon})$ for fixed small $\epsilon>0$ using $\|h\|_2\le X^{1/2+o(1)}$. Mere $o(N^2)$ does not pay the Siegel-free floor.

On the short scale use $V$, $E=F_s$ after the lesser exclusions; the inner product equals $-M_E$. On a recovery scale $\sqrt{2X}<k\le\sqrt{5X/2}$ renew all support calculations through $5X$ and take $E$ to consist of the surviving $F_s$ rows with $T_2\le M_2/2$; then the inner product is at most $-M_E/2$. The target
$$
 |\langle\Pi R_E,h\rangle|+\|(1-\Pi)R_E\|_2\|h\|_2 < .49 M_E
$$
would exclude $N\ge X^{1-a}$ on the chosen test. The recovery version would bound remaining all-offset failures, **not** the full $F_s$. For a singleton start, erasing only the quadratic prime labels on its recovery outputs leaves the entire original short test unchanged; on neighboring rows the equation $(k-j)(k+j)=n'-n$ permits only divisor-many changes per other start. Thus overlapping output ranges or separate marginal counts cannot give a pointwise inference. Stop if the centered energy or projection budget fails, recording exactly the surviving term. Only then consider translated starts of length $Y=X^{1-10^{-6}}$ as a fallback, repricing the $X/Y$ loss, quadratic height $(X/Y)U$, repulsion, CRT and selector relative to $Y$.

Joint signoff: C1 and C2, R12. Stop at 070. No pass 071 by this cohort.
