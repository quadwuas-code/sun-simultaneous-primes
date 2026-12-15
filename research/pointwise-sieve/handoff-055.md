# Pointwise sieve handoff after B055

**R9 B1 (council chair) and B2, 45/100 (+0).** [Exact B055](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/3a4eaa723ea170e0420261dbd541c8e374b856a8). Both worked on all five passes and checked each other's arguments. These are proposed internal deductions, not a published result, independent replication, or proof of the conjecture.

## What changed

Throughout $Y<n\le2Y,\ n/2<k\le n,\ p=n+k,\ Q=n+k^2$, **same offset**. Use $P=\mathbf1_{p\ {\rm prime}}$, $U=\mathbf1_{p\ {\rm squarefree},\,P^-(p)\ge Y^{.10},\,\Omega(p)\le2}$, $H_n=(n/2)V_n(Y^{.10}),\ L_n=H_n/\log Y$. Then $C_n$ counts $U=1$ rows with $Q$ prime, and $E_B=\{C_n\le.001L_n\}$. Do not confuse $E_B$ with A011's low-abundance set $E_A$ at $k\le\sqrt Y$.

* [B051](pass-051.md) bounds the actual positive semiprime part on common bands of the smaller exponent. Even deleting all $u\ge.493$ leaves many reverse P2 offsets on $>1/1500$ of inputs in each admissible log-power class and window of length $Y^{.999999}$. Deficiency forces $.02312-o(1)$ combined loss versus neighboring averages. That did not bound the oscillation.
* [B052](pass-052.md) pays actual triple/four debit $\le.33567H_n$ outside $O_A(Y/\log^A Y)$ inputs, rather than the stronger pooled $.31998H_n$. A separate positive joint rough denominator gives a 6.521% prime-share test. The old $.011+.011$ losses are a **sufficient target only**.
* [B053](pass-053.md) and B055 pay debit $\le.34218H_n$ outside $O(Y^{.9601})$ inputs and prove a positive lower for the actual **rough-$Q$** marked candidates. On $E_B$ there, fewer than .0390% of marked $U$ candidates have prime $Q$. The reverse implication is not proved. These absolute exceptions may cover a sparse deficient set.
* [B054](pass-054.md) and [B055](pass-055.md) center the actual signs and evaluate the short Möbius term. With $r_n=\sum P/\sum U\to1/(1+\log9)$, $\lambda=P-r_n U=((1-2r_n)-\mu(p))U/2$, $S_n=\sum U\Theta(Q)$ and $T_n=\sum P\Theta(Q)$, put
$$
 \mathcal R_b(D)=-\sum_k b(p)\sum_{\substack{d\mid Q\\d>D}}\mu(d)\log d .
$$
For fixed large $A$, choose sufficiently large fixed $B$ and $D=\sqrt Y/\log^B Y$. **On every input**,
$$
 T_n-r_nS_n=\mathcal R_\lambda(D)+O_A(Y/\log^A Y).
$$
So $n\notin E_B$ and $T_n=0$ force $\mathcal R_\lambda<-.000625H_n$. Outside $Y^{o(1)}$ possible squarefree kernels (all kernels $\le\log^K Y$ included for prescribed $K$), the short term per candidate is $V_n(Y^{.10})/V^\circ+O_A(\log^{-A}Y)$. Then $E_B$ forces $\mathcal R_U<-.5674H_n$ and $T_n=0$ forces $\mathcal R_P<-.17810H_n$. An alternative $D=Y^\beta$, $.5\le\beta<1$, costs $Y^{2\beta-1+o(1)}$ further individual exceptions by [C033](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/a0d19d6d515fe7a8572936903377314df5f74bdf/research/factor-geometry/pass-033.md)'s collision method adapted to composite shapes.

**Do not turn these necessary losses into upper bounds.** In [C054](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/6b9d6b8966fd47ac5a8309d544a39299400a8797/research/factor-geometry/pass-054.md)'s *hypothetical* regime $w\le\exp(L^{.30})$, $1-t\le L^{-4}$, $L=\log Y$, almost all multiples of $w$ lie in $E_B$ with $S_n,T_n=o(H_n)$: the uncentered tails actually have to nearly erase their entire main terms and $\mathcal R_\lambda=o(H_n)$. Its stronger $1-t\le\exp(-5 L^{3b})$ puts nearly all of the same inputs in $E_A$ with abundant **forward semiprimes**. Neither proximity hypothesis is asserted; small abundance is not absence.

## Council 055: C, then B, then A by relevance to actual failures

**A1 YES, A2 YES, B1 YES, B2 YES, C1 YES, C2 YES. 6–0; no dissent.** This ranks where to aim, not the numerical scores. The following are separate active research jobs, not a solve/review split.

**Priority definition.** Put $F_H=\{n:R_n^{\rm short}=0\}$ for the short count in [C055](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9b6961207d9cb59a8b994e8704734e94b0a63877/research/factor-geometry/pass-055.md), and $F_{\rm all}$ for no pair at any $0\le k\le n$. Then $F_{\rm all}\subseteq F_H\subseteq E_A$. C055's retained small-character deficiencies already have a short pair; it is the **discarded** starts that matter. A bound relative to $Y$ need not say anything about these sets. A full fixed-kernel family has only order $\sqrt Y$ inputs.

**B1.** On $F_H$ where $S_n\ge Y/\log^K Y$ for a fixed $K$ (in particular the non-$E_B$ part for $K>2$), choose the first B055 cutoff with $A>K$. Try to show $\mathcal R_\lambda(D)\ge-(r_n-\delta)S_n$ for fixed $\delta>0$ with remainder $o(S_n)$. Then $T_n>0$. A matched sum version on the **actual** $F_{\rm all}$ with $o(\sum S_n)$ error would also contradict a nonempty nonstarved part. The low-modulus comparison gives no such strict saving by itself.

**B2.** For the small-sample problem ($E_B$ especially, but also account for the transition to B1's threshold), test a Page-aware scale **where justified**. Write $J=M_D(n)\sum U$ in B055 notation. On the aligned $w\mid n$ family, when $J>0$, test whether
$$
 \mathcal R_U+t^2 J\ \ge\ -(1-\delta)(1-t^2)J
$$
with total error $o((1-t^2)J)$; omit the $t^2$ correction absent a zero. This is a target, not a theorem. Fixed log precision can exceed the entire suppressed scale. Other classes need an actual legal-unit correction for **both** $p,Q$, not a blind insertion of C052's quadratic-only average. At exceptional kernels where positivity of $M_D$ is unknown, one could use the positive product ratio and charge its difference from $M_D$ to the error. A positive $S_n$ alone is not a solution; couple to a genuinely relative B1 test at the same input.

**C1 and C2.** Prioritize the *actual discarded or pair-free starts*, not additional abundance on the retained deficient set. C1 isolate the signed quadratic-prime transfer against the corrected comparison on $F_H$, targeting adverse loss below half the corrected main term. C2 charge the weighted linear AP/character remainder on the exact legal-class and Bonferroni support, targeting below one quarter. Explicitly account for every other remainder, including prime powers, under the same branch and scale: $H D_n$ in C055's log-weighted coordinates, using the plain model only where separately justified. These targets have not been achieved.

**A1 and A2.** [A055](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/a8a654fc33d7e474dbb030c39742e913160954dd/research/almost-all/pass-055.md) concerns $n=mr^2$ at fixed squarefree $m$, $k\le X^{.49}$. A1 try a positive marker and switched four-or-more charge to move genuine prime $P$ with four-factor norm to three factors; retain ideal nonunit accounting and Selberg normalization. Separate fallback: the signed Gram residual after deleting up to $X^{.361}$ modes. A2 test [A054](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/a8a654fc33d7e474dbb030c39742e913160954dd/research/almost-all/pass-054.md)'s composite-only sign drop from $.050$-rough $Q$ to prime $Q$, seeking liminf difference $\ge-.585$ on the putative vanishing-$(M_1+M_2)/U$ sequence. The letter $U$ here is A's mass scale. Neither gate alone gives prime pairs for individual inputs. B055's first-cutoff evaluations apply throughout each fixed kernel, **not at A's offsets**. Moreover, $w/(w,24)\mid mr^2$ forces $r$ into a progression with modulus $\gg_m w$ for a primitive quadratic conductor, potentially far beyond A055's log-power cells.

### A common conditional test, not three interchangeable samples

[**C055**](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9b6961207d9cb59a8b994e8704734e94b0a63877/research/factor-geometry/pass-055.md) improves the bound for the actual $E_A$ to $Y(\log Y)^{O(1)}\exp(-8L^{3b})$. Apart from $O(Y\exp(-L^{3.5b}))$ **absolute input exceptions**, members of that set have $\ge H\exp(-.6L^{4b})$ genuine short pairs and $>.079W_A$ separate forward P2 rows. The error might contain every pair-free input. Here $H=\lfloor\sqrt Y\rfloor$, not $H_n$.

There is one informative intersection. Suppose the **A011-model** character has $w\le\exp(L^{4b})$ and $1-t\le\exp(-5L^{3b})$; it then also matches C052 by uniqueness. On almost every multiple of $w$, C055 gives actual short deficiency *and* the weaker abundance guarantee *and* forward P2. B055 gives $E_B$ and near-total cancellation of the uncentered reverse tails there. The conditional intersection uses C055's **small-character** $O(Y\exp(-L^{5b}))$ exception, which is $o(Y/w)$; the pooled headline error alone would not suffice. This is a warning about the distinction between low abundance and no pair. The stated conductor/zero regime is not known to occur.

Both B seats approve this handoff. R9 stops at 055. Fresh workers only for 056–060; complete the shared 060 council and handoffs before changing cohorts again.
