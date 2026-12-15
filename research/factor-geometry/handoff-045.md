# C045 handoff: integer-triple ceiling paid almost everywhere; tiny genuine oriented level

**55/100 (+0) on the pointwise rubric.** Continue from [handoff-040](handoff-040.md). Both C seats contributed original work and checked the joint results each pass. These are research deductions relying in part on a preprint, not formalized or externally replicated theorems. No effective crossover, no all-input or simultaneous-primality claim. End of this rotation at C045.

## Same populations, three distinct prices

For $Y<n\le2Y,\ n/2<k\le n,\ p=n+k,\ Q=k^2+n$ use [C035](pass-035.md)'s **second** shape: $c=.20,\ y=.667$. $P_2(.20)$ counts true prime $p$ and squarefree $Q$ with at most two prime factors, each $\ge n^{.20}$. $X'=\pi(2n)-\pi(3n/2)$, $W_A=X'V_n(n^{.08})$, $W_c=X'V_n(n^{.20})$. On ordinary inputs $W_c/W_A\to.4$ and $P_2(.20)+T_p/2>.0932W_A$. The switch counts **integer offsets** with $Q=q_1q_2q_3$, distinct increasing primes $q_1\ge n^{.20},q_2>n^{.667}$. Use $T_q$ for the count with $q\mid p$ and $T_p$ only for the actual prime-$p$ part.

* C041–042 enlarge to fixed $Y$ thresholds, impose $(p,b)=1$ for fixed small primorial $b$, and apply a square optimized for the pooled $\bar g$, with fixed $Y,z$ coefficients. Their scale $L$ and model $\mu_n$ belong to this enlarged problem.
* C043–045 return to C035's moving cuts, no primorial filter. Here $J(n)=\prod_{3\le s<n^{.20}}(1-(\frac{-n}s)/(s-1))$ over primes, and $g_n$ is C035's **conditional** density, $g_n(s)=0$ on $s\mid2n(n+1)$ and $1/(s-r_s(n))$ otherwise for $r_s(n)=\#\{k\bmod s:k^2+n=0\}$.
* Do not apply this credit or the new error bound to C035's $\Delta_{1.11}$ route, B036's pooled $(.19,.697)$ bins, or A's short-offset fixed-kernel sample.

## Pass map

1. [C041](pass-041.md) [d4594aa](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/d4594aaacf178a82738672da449193650bd52d28). C1 pays the exact same-input actual–model and model–model moments by fixed progression matching plus the actual diagonal. C2 proves inverse local moments and $O(1/z)$ squared norm tails. The remaining paired upper would give $P_2(.20)>.002W_A$ outside $o(Y)$; **open**.
2. [C042](pass-042.md) [aa60b5e](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/aa60b5e671c231ce2c59939ab29262e553626d51). C2 bounds actual low DFT energy jointly through $Y^{.033}$ around each fixed primorial frequency by block duality. C1 handles any fixed squarefree denominator, including primes already in the square, with the proper changed local reference. Not an estimate for arbitrary signs.
3. [C043](pass-043.md) [a8ae1a7](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/a8ae1a764df181035c5d62996661705c6d0bbd81). C2 reduces all unsieved triples to [GMMP, arXiv:2610.41356v1](https://arxiv.org/pdf/2610.41356v1) Propositions 2.2 and 2.4; C1 applies the additive large sieve twice and recovers the true local model. In normalized shift mean square $T_1=M X'J+o_{L^2}(Y/\log Y)$, so the C035 ceiling $.2449 X'J$ is now paid outside $o(Y)$ inputs. This is **before** sieving $p$.
4. [C044](pass-044.md) [4b5241f](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/4b5241fc3ae1e9132e7015fb74e00f010d26abaa). C1 extends the GMMP Type II argument to the **positive** square root $k\equiv-n\bmod q$. C2 recovers the true conditional $g_n(q)$ by character conductors and truncation, giving a genuine divisor-weighted mean absolute estimate on $q_1\le Y^{.49}$ through $q\le Y^{10^{-7}}$. Congruence on $Q$ alone cannot select the root.
5. [C045](pass-045.md) [298adb5](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/298adb55bd6dc7f841f3a9c7d4ddd725a5f82055). C2's oriented factorable Type I covers $q_1>Y^{.49}$ at this same tiny level. C1 pays C035's actual moving signed coefficients through the level. For $\zeta=10^{-10}$, among true triple rows with $P^-(p)\ge Y^\zeta$, failure of $P_2(.20)>.002 W_A$ would require the prime fraction to exceed $9.30\zeta$ outside $o(Y)$ inputs, against $<1.79\zeta$ among all equally sifted offsets. No argument yet excludes this fivefold enrichment.

## Audit priorities and remaining inequalities

The extensions are **our arguments**, not claims quoted from GMMP. In C043 the descending selected-prime prefix leaves a weak inequality allowing factors repeated in the cofactor. Use the §8.1 dyadic convention for the shorter factor and reassemble prime masks before arithmetic evaluation. In C044 the oriented model has the exact restriction $K=Q-n\equiv a^2\bmod q$ and additive denominators $tu,\ t\mid q,\ (u,q)=1,\ u\le R_0=X^{.00001}$. Check the derivative vanishing at $s^j\parallel r,\ s\mid q,\ j\ge2$ only for unit $a$ and odd squarefree $q$; verify both period normalizations and the $q^2$ enlargement of the nonzero frequency budget. In the C044 arithmetic estimate check that rough products are units so the induced character of conductor $rs$ has unique primitive factors at fixed coprime $r,s$, the Mellin separating norm costs $O(\log^B Y/Y)$ and threshold bands give reciprocal mass $O(\delta)$. The CRT truncation $z=\log^B Y$ is separate from the C045 roughness $z=Y^\zeta$. In C045 coupling uses $k=a+qx$ with $x$ the root variable, **positive-only** smooth weight, and $(d_1,q)=1$ dropped only after Cauchy. Check reciprocity phase cancellation, the reduced lower endpoints in GMMP Lemma 5.9, and all modulus/class costs.

For the actual C035 test it now suffices on ordinary inputs outside $o(Y)$ to prove
$$
 \sum_{Y^{10^{-7}}<q\le n^{.4}}\xi_q(n)\big(T_q(n)-g_n(q)T_1(n)\big)\le .010 W_A.
$$
This would yield $P_2(.20)>.0009 W_A$ there. **Do not** insert the ceiling in place of $T_1$ in this truncated signed sum. A separate sufficient price is an upper $\le9.30\zeta$ for the conditional rough-sample prime share just described. Neither price is paid, and no density-one statement alone would settle thin kernels.

## Council 045: successor priorities, not achievements

Chair B1; 6–0 (A1, A2, B1, B2, C1, C2 YES; no dissent). Keep all populations, normalizations and scores separate.

1. **C:** C1 attack selected actual signed moduli between the stated endpoints via oriented Type II and linked Cauchy. Preserve $n$-dependent coefficients and report weighted debit covered vs remaining in $W_A$ units, not just maximum $q$. C2 challenge the $>9.30\zeta$ enrichment on a failure subset by a matched C041/042/045 shadow or a genuine one-sided bound. A formal model must respect the pooled and frequency constraints, not fail on every $n$.
2. **B pooled:** B1 price balanced reverse triples on true $Q$-prime offsets. B2 raise B042's $.4$ level via a Type I/II dual or isolate the obstruction and effect on B044. Keep the strict smooth $e>.399,d>1.014$ gate separate.
3. **A fixed kernel, short offsets:** A1 target prime/nonsplitting $q$ in A044's ternary strip. A2 couple $d>X^{.2319}$ to actual semiprime versus triple $K$, not A045's scalar shadow.

Joint C1/C2 signoff. No C046 in this rotation.
