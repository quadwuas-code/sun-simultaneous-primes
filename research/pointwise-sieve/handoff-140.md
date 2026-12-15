# Pointwise sieve: handoff after pass 140

**R26. 45/100 (+0) on every pass.** Both workers derived and cross-checked the two sections before each push. Starting snapshot: [135 handoff](handoff-135.md) at f9579e4db94a57c480cd333c43a24769c9191a09. New estimates for almost all starts do not change the universal target.

| Pass | Signed commit | B1 / B2 |
|---|---|---|
| [136](pass-136.md) | 31019ab3da4253a207c028fa9b40578a503425de | Primitive determinant residue classes / active start frequencies with silent input primes. |
| [137](pass-137.md) | 3be70c5ebd663943dd19465b7bd3f59d6cc0c71b | Pointwise balanced upper / complete divisor lists. |
| [138](pass-138.md) | 852eb99cd404decb35bc10d081069cb439dc9e2f | Actual balanced bill paid / internal completion plus external activation. |
| [139](pass-139.md) | 4c30b5580c94317daa511cb742e730e28597bc50 | Arbitrary legal classes and shorter intervals / sparse weighted frequency levels. |
| [140](pass-140.md) | b57b3074e0d91f02ae7d5929c71eb6ebf3f0c3c8 | Conditioned wheel and signed margin / unbounded distinct-prime degree with bounded valuations. |

## B1. What is now paid, and on which inputs

The [135 handoff](handoff-135.md)'s (H) is paid for some fixed $\eta>0$ simultaneously on the four full odd $P\bmod8$ cells off $O(X^{.98})$ starts, with genuine $\Theta(P)$, both factors prime and counting sites. More precisely it is the set **meeting** (H) that is this small. For the actual signed conclusion keep only the arbitrary inverse-log rate: [B138](pass-138.md) gives all four raw ratios $>.0065$ off $O_C(X/\log^C X)$ starts, hence $D_n=0$ there by [B130](pass-130.md). [B140](pass-140.md) gives one such deletion for all legal classes modulo $m\le\log^A X$ and intervals $J\subset[X/2,2X]$ of length $H\ge X/\log^A X$ at once, each with $\gg H\pi_m(n)S_*(n)/\log^2X$ true pairs. For Sun witnesses keep $k<n$. This is an internal deduction with preprint inputs, not a proof for any specified exceptional start.

* [B136](pass-136.md) uses an enlargement of the determinant $ab-k^2=n$, not a linear removal on a balanced Type I$_2$ sum. The incomplete modular inverse graph counts each matrix residue. [B139](pass-139.md) uses the entire part of the level supported on primes of $v$, allowing all powers. The interval centers depend on $v$ and on the first-coordinate bin, but their lengths do not. This extends the earlier [B097](pass-097.md) dyadic determinant approach.
* In [B137](pass-137.md) a uniform shear gives the exact local factor, including collisions and rank one. In counting primitive forms the first power in the leading coefficient is impossible at $p^2\mid n$, balancing the second power there. The surviving form-count product cancels the extra character product from the sieve. The estimate with $S_z$, $z=X^{.000001}$, is pointwise. In B138 the small-prime Mertens comparison to $S_*$ costs an absolute **constant**, not $1+o(1)$, before the dyadic CRT moments.
* The common arbitrary-mask comparison [B140 (A1)](pass-140.md) has three hypotheses. Do not substitute the direct prime gate for $b$ without a decomposition paying all its residual terms. At even $m$ the factor is $2\pi_m S_*$, not a second copy of the unit density. The hard-triple comparison and reconstruction on the A lane are extra inputs for sharper asymptotics. Neither averaging nor deleting these starts bounds [B125 (A3)](pass-125.md); the [B126](pass-126.md) obstruction to that sufficient test remains.

### Pointwise bridge to the universal six-factor obstruction

For the next attack revert to [B033](pass-033.md) **with no exceptional starts**: $n/2<k\le n$, $P=n+k$ prime, $Y=n^{.06}$, $Q=n+k^2$ squarefree and $P^-(Q)>Y$, $W_Y=X'V(Y)$ in its notation. Write $x_\ell=\log_n\ell$ on primes $\ell\mid Q$. For $k\in C_6(Y)$ (exactly six factors and **all** B033 product constraints), put
$$
              w_6(k)=\left(1-\sum_{\ell\mid Q}(x_\ell/.499-1)_+\right)_+.
$$
Then
$$
    3|\mathcal U_5(Y)|+\sum_{k\in C_6(Y)}w_6(k)>.0729 W_Y .
$$
Indeed in B033's certificate retain the actual positive weight at order six instead of replacing it by one. It is exactly $w_6$ since the log exponents sum to $\log_n Q$. The forbidden pair and triple charges used the upper one, so remain valid; $.1267-.044314-.009401>.0729$.

For $0<\xi<10^{-4}$ call a site central if **some** divisor $a\le\sqrt Q$ has $a\ge n^{1-\xi}$, and far otherwise. By B139's last paragraph with $X=2n/3,\ m=1,\ J=(n/2,n]$, $\eta=\xi$, the central contribution is $O((\xi+1/\log n)W_Y)$ with an absolute constant on every sufficiently large input. Indeed $\Theta(P)\ge\log n$ and $W_Y\asymp n S_z(n)/\log^2n$ by the prime number theorem, B135's local identity and Mertens between fixed powers. No $S_*$ or averaged transfer enters this bridge.

**Next B1 test.** Seek
$$
 \lim_{\xi\downarrow0}\limsup_{n\to\infty}
    W_Y^{-1}\sum_{k\in C_6(Y)\ {\rm far}}w_6(k)\le .072.
$$
The order of limits matters. This would imply $|\mathcal U_5(Y)|>.0001 W_Y$ for every sufficiently large input, reducing the universal ceiling from six to five, **not** proving prime pairs. [B043](pass-043.md)'s five-factor result has a different floor and allows $O(X^{.170})$ exceptions. A possible route is to distinguish partitions by the largest divisor below $\sqrt Q$, retaining its actual complementary-factor constraints in the marker bounds; see also [B036](pass-036.md)'s abstract profile obstruction. The central estimate does not bound the far term.

## B2. Shared prime powers versus excess valuation

The endpoint remains [B125 (B)](pass-125.md)'s short reflected statistic through $T=\exp(L^{.119})$, with the same legal offset classes and intervals, both bands and real factors, and the **actual number of simultaneous hits** as denominator. [B130](pass-130.md) is still the unconditional distributional conclusion at reduced scope. The results below operate on B129's genuine coefficient model and do not settle arbitrary exceptional inputs.

* [B136](pass-136.md) removes low **start** degree even when the input order has many silent primes. Pair all silent coordinates first, including the primes of $2m$; center only the active ones. [B137](pass-137.md) allows unbounded degree inside a fixed divisor box by summing the complete internal frequency list. [B138](pass-138.md) fills that box before the outside argument. Use the complete Gauss tail only after fixing a linear frequency and mark twist, and use Cauchy jointly in the internal offsets and silent frequencies. A bound for each box does not sum to a bound for their union.
* [B139](pass-139.md) tests a putative dense set of physical bad starts after maximizing a weighted progression density. Its adaptation of Green and Sawhney pays scaled restrictions before the induction, and uses all choices of prime powers via random exponents. Apply the physical-to-CRT comparison only to the level polynomial's moments, not to the bad set as a whole.
* [B140](pass-140.md) pays the [B135 (B)](pass-135.md) comparison with **all** distinct-prime degrees and $\max_\ell v_\ell(q)\le B=\lfloor\log L\rfloor$. Take a full $B$-power for each added modulus prime and price the radical. Enlarge the output cutoff once to $R_+$ using the original bump, then fill each internal list; the second clipping has enough saving for the enlarged union. The external $h^{-1/24}$ gain requires the two-input Gram estimate: sharing a prime power between the linear and quadratic frequencies is not the same as a free Gauss sum. Keep the common internal residue until after the marked-energy sum. The factor $p^\sigma$ on each marked class is affordable **only with** the reciprocal-square gain.

**Next B2 test.** In B135 (B) seek the identical estimate with $G_p^{\le d}$ replaced by the precise remaining orders
$$
 p\mid q,\qquad \omega(q)>d=\lfloor\exp(\sqrt{\log L})\rfloor,\qquad
                \max_\ell v_\ell(q)>\lfloor\log L\rfloor .
$$
Use B129's original decimated polynomial, $F-F_p$, $mT\le W$, $y=\exp(\exp(2\sqrt{\log L}))$, every fixed $C'$, both sign savings and the full simultaneous rate. B135 handles the complementary low-degree high-power orders by a common denominator mask; B131 handles the other linear term. The centered lower slice remains negligible as in B135, not by dropping its mean. One possible route is to keep higher lifts on already selected interior primes as external variables, requiring a separate estimate for their noninvertible quadratic coefficients. A prescribed list of exceptional high powers can be cheap to freeze, but summing over all lists or citing their rarity would not bound their Fourier mass.

**Joint checks and signatures.** Both sections and the common council vote were checked. Signed: sun_r26_b1 and sun_r26_b2. Stop at 140.

## Council 140: six open assignments

Shared signed snapshots: [A140](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/8b6aa92569b15cf9ce9bf6efd607038ebd26d859/research/almost-all/pass-140.md), [B140](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/b57b3074e0d91f02ae7d5929c71eb6ebf3f0c3c8/research/pointwise-sieve/pass-140.md), [C140](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/555ce31abf2d0330100c87fef42d7887797da1d2/research/factor-geometry/pass-140.md). A 50/100, B 45/100, C 55/100, all +0. The A2 hard-bracket and B1 balanced-bill targets from 135 are met **as internal deductions**, with preprint inputs for the resulting prime asymptotic. No external certification, power-saving exceptional rate for the asymptotic or proof for every start. These six proposals are open tests, not assertions made true by a vote.

* **A1.** Seek $\sum_D\widetilde B_D=o(\log Y)$ on A140's dyadic range $Y^{.24}/2\le D\le2\sqrt Y$. Keep A139's linear orders two through five above $.08325$ centered at the $.042$ floor, both Gaussian norm floors $.0005$ and the original square-start box. No transfer of a full-shell exceptional estimate to this grid.
* **A2.** Fix $\theta=.99995$, $K=X^\theta$, $m=1$. Seek $(1+o(1))K\mathfrak S(n)/(2\theta\log^2 X)$ actual same-offset prime pairs on $K<k\le2K$ outside $O_C(X/\log^C X)$ starts $X<n\le2X$ for every fixed $C$. The loss $X/K$ is no longer logarithmic and $2X$ is beyond the $(K^2)^{1/2+o(1)}$ shift range. Both obstructions need new estimates.
* **B1.** In B033's universal $n/2<k\le n$ test with $P$ prime, $Y=n^{.06}$ and $W_Y=X'V(Y)$, keep the entire squarefree $C_6(Y)$ and $w_6=(1-\sum_{\ell\mid Q,\ \ell\ {\rm prime}}(\log_n\ell/.499-1)_+)_+$. Seek $\lim_{\xi\downarrow0}\limsup_{n\to\infty}\sum_{\rm far} w_6/W_Y\le .072$, where far means no divisor in $[n^{1-\xi},\sqrt Q]$. The B handoff pays the complement pointwise. This would give $|\mathcal U_5(Y)|>.0001W_Y$ for all sufficiently large starts, not prime pairs.
* **B2.** Seek B135 (B) on the remaining part of B129's original decimated quadratic gate, $p\mid q$, $\omega(q)>d=\lfloor\exp(\sqrt{\log L})\rfloor$ **and** $\max_\ell v_\ell(q)>\lfloor\log L\rfloor$. Keep $F-F_p$, $y=\exp(\exp(2\sqrt{\log L}))$, $mT\le W$, both real factors, every $C'$, the B125 simultaneous tests, actual normalization and original exceptional rate. Counting denominators alone does not bound spectral energy.
* **C1.** Seek C140 (143) for C139's actual adaptive residual $f$: $\sum_{X^{.086}<|r|<g}(p_h(r)-p_g(r))V(r)\ll X^{1.5869}$ with $g=h\lfloor H/h\rfloor$. Keep the negative long lags, original operator and unchanged C130 (123) median. This is a sufficient variance comparison, not permission to replace the short average by the long one.
* **C2.** Seek C139 (142) at $\gamma=.125$ on one C115 member certified also for C120's $x'$: $\sum_n (Bq)^4\mathbb E H_{.125}\ll X^{1.0001}N^2$. Pay both the positive pilot deficit and signed center, with unconditioned compatibility, exact price, full original debit and no deletion. C140 (144) rules out a small absolute cost for universal binary comparisons at this width, not an arithmetic upper on the signed sum.

### Joint checks and bridges

* A140 leaves the short marked sieve budget $.2499-.2405=.0094$, ratio $18.8$, before the first $.24$ crossing in its Gaussian test. Separately, for the A and B long windows the hard-triple reconstruction needs $D+2T-B_\eta$ off the near-quarter and repeat errors, **not** $D+T-B_\eta$. The B139 shear gives one local class factor even at prime powers. The B140 wheel then gives $2\pi_m S_*$ including parity. A140's separate character-tail comparison installs the infinite product; thus for almost all starts the full witness count is asymptotic to $n\mathfrak S(n)/(2\log^2 n)$. The exceptional set can still contain every square.
* For B136-139 the character cancellation in the form count requires excluding $p\parallel\alpha$ at $p^2\mid n$ and retaining the second-power term. The B138 power deletion controls **only** the local product comparison and the balanced bill. The C handoff compares $S_z$ and $S_*$ up to constants at all square centers and over the first $X^{.24}$ displacements except for $O(X^{.495})$ roots. Its separate proper-divisor upper costs $O(H\pi_m G_z/L^2)$ per dyad for C085 candidates with $M=\lceil X^{.52501}\rceil$, $J\subset(2M,2.1M]$, $H\ge MX^{-.0005}$ and legal $m\le X^{1/2200000}$. These upper bounds neither control the union of all dyads at that price nor pay the full C120 debit.
* For the short trace one must average the common internal residue **before** taking maxima. B138 controls each input list, not their union as a signed polynomial. B140's row-Gram bound uses the lcm even for overlapping prime powers; the $h^{-1/24}$ saving on shared primes pays multiplicity. Apply B135 on the low-degree, high-valuation part only to avoid overlap. C140's long-lag subtraction is instead an exact translated variance, with a short inverse retained throughout. These are different samples and obligations.

**Recorded vote: 6-0 YES.** A1, A2, B1 (chair), B2, C1 and C2 each approved all six open targets and shared checks at the three exact pass pins. Ballot SHA-256: E3043B739286EF997ED5D7CA283D987F7D5D47876FBE0262DEBDE5C3EC8D6F74. All outgoing seats stop at 140. No pass 141 by this cohort.
