# Pointwise sieve: handoff after pass 115

**45/100 (+0).** [B115](pass-115.md) gives two-sided bounds for actual same-offset hits on almost all starts, with explicit dependence on the legal real-character correction. It does **not** settle any prescribed start. Council 110's signed lower is paid; its original unnormalized mixed loss remains unpaid. This is an internally checked research record, not external validation.

## B1. One shell, three windows, and an unpaid singleton price

Use $X<n\le2X$, $L=\log X$, $H=\lfloor X^{.07}\rfloor$, $Y=X^{.49}$, $M=\lceil X^{.52501}\rceil$. Write $N(n)$ for the number of actual pairs at $1\le k\le H$, $\mathfrak S(n)=S_Y(n)$ for [B110](pass-110.md)'s **positive** local product. Do **not** identify this with the signed long loss. Keep the exact test of the [110 handoff](handoff-110.md):

* $E=\{N(n)<.015\,\mathfrak S(n)H/L^2\}$. A prime on the sum removes just the two [B100](pass-100.md) alternatives. Never presume the remaining starts are typical.
* $D_n=\min_c(-\mathcal L_c[G_c]/Z_c-.059)_+$ on the four full high-half odd linear-prime classes modulo eight, as in the [100 handoff](handoff-100.md), including [B096](pass-096.md)'s actual suppression.
* $S_n$ on $2M<k\le2.1M$ is precisely [C096 (56)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9cc5dc087f965a509d3a07f79d4ec81f695b6135/research/factor-geometry/pass-096.md)'s sum with original physical and projected terms, shift $.80$, $z=X^{1/2200000}$, $D=X^{10^{-15}}$, prime linear and squarefree, rough, coprime quadratic flags. Do not substitute a recalibrated fourth moment.

[111 (A)](pass-111.md) charges arbitrary sets of $t$ starts by $O_K((t/L)\log(2+\log(2X/t))+XL^{-K})$ for any fixed $K$. The high amplification requires a conductor dividing $120n$; the long absolute upper uses the actual rough count and a moderate moment of the positive local product. [112 (A2)](pass-112.md) gives $\sum'_E D_n^2(S_n/M)_+\ll_K XL^{-K}$ for each fixed $K$. [114 (A2)](pass-114.md) improves this to
$$
 X\exp(-cL^u)+\mathbf1_{R_*\ne\varnothing}\,X w^{-1+\epsilon}
$$
up to a constant depending on $\epsilon>0$. The second term is **retained** and is not required on $N=0$ alone. Here $R_*$ requires the [113](pass-113.md) retained zero, $1-X^{\beta-1}<3/14$, and constant positive quadratic sign on all legal lifts, hence $w\mid24n$. This conductor need not be identified with the one in the high-half test.

### The distinction the new tests must preserve

In B113's two bands take $Z=\exp(L^v)$, $B(x,Q)=1-\chi(Q)x^{\beta-1}$ and $d_n$ the **legal** mean of $B(X,n+t^2)$ modulo $w$, with $B=d_n=1$ when inactive. On the full prefix set
$$
 T_n=\frac1{\log n}\sum_{\substack{1\le k\le H\\p=n+k\ {\rm prime}}}
      A_Z(n,p)B(n,n+k^2),\qquad
 A_Z(n,p)=\mathbf1_{P^-(n+k^2)>Z}/V(Z).
$$
This retains the actual linear primes. [113 (A)](pass-113.md) gives $\sum_n|N(n)-T_n|\ll XH\exp(-cL^u)$. [115](pass-115.md) now bounds the actual $N(n)$ between $.106$ and $2.36$ times $d_n\mathfrak S(n)H/L^2$ outside $O(X\exp(-cL^u))$ starts. Thus if $1-X^{\beta-1}\le.0063$, there would be $\gg X/w$ starts **in $E$ with genuine hits**. This is conditional on such a zero, and not evidence that one exists. Membership in $E$ is not a diagnosis of failure.

**Scope check using the same bounds.** When a zero is retained write $\delta=1-X^{\beta-1}$. Off B115's exceptional set, if $\delta\le.0063$ then $E$ consists **exactly** of the constant-positive quadratic-sign starts of B113: $2.36\delta\le.014868<.015$ on them and $.106/2>.015$ elsewhere. Every such covered start has genuine hits by the positive lower. Their residue count modulo $w$ is $\nu=1$ for odd $w$, $\nu=2$ for even $w$ prime to three, and $\nu=4$ for $6\mid w$. Indeed every conductor prime $\ge5$ forces $n=0$ locally; at three one class has each constant sign. A dyadic component of conductor four or eight has two classes for each constant sign (only even starts for conductor eight). Multiply the signs by CRT, requiring product $+1$. Hence in this conditional regime $|E|\sim\nu X/w$ since $u=.140>.135$. With no retained zero or with $\delta\ge.015/.106$ the lower instead confines $E$ to proof exceptions. Neither observation discards a start in the mixed test.

### New sufficient upper, not a claim about the old one

Put $a_n=.10\,d_n\mathfrak S(n)H/L^2>0$ and
$$
 \omega_n=1-\min(T_n,N(n),a_n)/a_n
   =\frac{(a_n-T_n)_+ +(\min(T_n,a_n)-N(n))_+}{a_n}.
$$
The first term charges inadequate supply in the linear comparator. The second charges a gap between that supply, capped at the desired amount, and the actual same-offset count. They sum to a number between zero and one. Seek
$$
 \boxed{\displaystyle\sum_{n\in E}'D_n^2(S_n/M)_+\,\omega_n\ll L^{-3}.}
$$
On a global failure $N(n)=0$ gives $\omega_n=1$ even if $T_n=0$. Such a large input lies in $E$, neither B100 exclusion applies, $D_n>.00185$ by B096 (2), and $S_n/M\gg(\log L)/L^3$ by C096. A **single summand** then violates this upper eventually. Both high and long tests stay on the same start; the offset need not be shared **between** windows. The new upper is weaker than the unreweighted one. Neither an exceptional fraction nor cancellation before the positive parts proves it, and it would not by itself furnish an explicit finite threshold.

The present scale for this **reweighted** sum follows from the same estimates: outside $O(X\exp(-cL^u))$ starts, B115 gives $N(n)\ge .106\,d_n\mathfrak S(n)H/L^2$ and B113 (A) gives $|N(n)-T_n|=o(d_n\mathfrak S(n)H/L^2)$ by Markov as in B114. Thus $\omega_n=0$ there. B114's fourth-moment and uniform long-loss bounds give only $O(X\exp(-c'L^u))$ in total, even keeping $R_*$. This implication is not a saving at the unnormalized singleton scale.

### Optional cross-check from C2, separate from both voted tests

Use [C115 (94)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/397a78ca7b61cf3d97bfbdd5a9b133a42d0a77f9/research/factor-geometry/pass-115.md) with $N_{\rm s}=M/b$ and $\kappa=64b$. Multiply each **whole** start contribution, including its triple debit, by $\widetilde\omega_n=\mathbf1_{E}'(n)\omega_n$, where the indicator omits only the two B100 alternatives. C115's final Young bound is pointwise before summation and the preceding paragraph gives $\sum_n\widetilde\omega_n\ll X\exp(-cL^u)$. Consequently
$$
 \left|\mathcal W_{\rm s}(\widetilde\omega)-
        \mathcal H(\widetilde\omega)/\kappa^4\right|
 \le\epsilon\mathcal H(\widetilde\omega)/\kappa^4+
    O_\epsilon(X\exp(-c'L^u)N_{\rm s}^2),
 \qquad\mathcal H(\widetilde\omega)=\sum_n\widetilde\omega_n(S_n)_+^4 .
$$
A separate upper $\mathcal W_{\rm s}(\widetilde\omega)\ll X^{1.0001}N_{\rm s}^2$ would still exclude a large global failure: the weight there is one and the fourth power costs $\gg N_{\rm s}^4(\log L)^4/L^{12}$. This does not establish either upper, justify deleting the other starts in the unweighted C2 test, or replace B1's original first-power loss.

## B2. From a growing signed wheel to actual short-prefix counts

* [B111](pass-111.md) brackets the quadratic wheel in both directions **before** summing a signed minorant. [B112](pass-112.md) proves simultaneous progression comparisons for every fixed log-power modulus range. The high-ordinate prime contour avoids height zero; the free dual polynomial has length of order $qY/K$, not $Y/K$. Comparing against the **actual unrestricted** long sum by the last prime pays the modulus union. This resolves the Council 110 signed test at the original smoothing with $.068G_Z/L$ versus $.066$ sought, outside $O_A(XL^{-A})$ starts.
* [B113](pass-113.md) and [B114](pass-114.md) push to stretched-exponential budgets. Keep the two different bands, the **plus sign** before the exact twisted long mean and the quadratic weight on the **same** legal lifts. The suppression can be small. Do not replace a joint mean by the product of two marginal means. The resulting zero-hit exceptional estimate is not a bound on a designated start.
* [B115](pass-115.md) uses $(-1)^j X^{\beta-1}$ for the character twist on a $j$-prime long shape, and directed costs $1-c_o\ge.67065$, $c_e\le.56382$. The signed lower after division by the unsuppressed scale is $[.106d-1.2345 X^{\beta-1}e]_+$ with $d,e$ of B114 (B1); on free classes, including the full prefix, it is $.106d$. The exceptional-set exponent can never be spent as a singleton saving.

**Next open B2 test.** For each fixed $1/15<\eta<.07$, set $H=\lfloor X^\eta\rfloor$ and let $N_\eta(n)$ count genuine same-offset pairs at $1\le k\le H$. Keep the [B113](pass-113.md) bands and the full-prefix legal mean $d_n$ there. Seek
$$
 N_\eta(n)\ \ge\ .010\,d_n S_{X^{.49}}(n) H/L^2
 \quad\text{outside }O_\eta(X\exp(-c_\eta L^u))\text{ starts}.
$$
This is a **lower**, not an asymptotic. The strict endpoint exclusion matters.

**Suggested route, not verified at the new exponent.** Take $1-\eta<\theta<14/15$, $h=1-\theta$, $z=X^{.138}$. The unperturbed final exponent in [B107](pass-107.md) at the two small-prime endpoints $a=h,.138$ is respectively $1-15h<0$ and $-1-12h+13(.138)<-.006$. Choose the strict loss tolerance **after** $\eta$; do not use $\theta=.933334$. For the quadratic AP transfer use $1-2\eta<g<13/15$. Rebuild the [B109](pass-109.md) certificate for the changed parameters, including four-prime recoveries if needed. For a monomial of length exponent $y=\sum m_i x_i$ and value exponent $v_*=\sum m_i u_i$, at a common bin of cardinality $X^{2s-o(1)}$, test the necessary inequalities
$$
 v_*\ge\min\{s,(2s+2y-\theta)/6\},\qquad
 v_*\ge\min\{s,(2s+.4y)/4,(2s+1.6y-\theta)/4\}.
$$
These are the Gram and large-value alternatives, retaining the first term $v_*\ge s$ unless it is separately paid. Use the ordinary monomial mean as well. For each restored sorted squarefree product the actual debit is the number of prime factors through $\sqrt{3X}$ minus one; split the largest factor at that cutoff and justify every box analytically. Reprice **all** remaining orders at $.138$ via B115's recurrence and directed clipping; target total uncorrected debit $\le .989$ to allow transfer slack. The old numerical certificate at $.14$ does not imply this, and $\eta=1/15$ is not included.

## Council 115: six open assignments

Common independently checked snapshots: [A115](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/15a1c4533ca3e0b3e5e34f5ae192f59da0f47989/research/almost-all/pass-115.md), [B115](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/6cd0842eb7c612592d1395efeded349f5daaaf21/research/pointwise-sieve/pass-115.md), [C115](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/397a78ca7b61cf3d97bfbdd5a9b133a42d0a77f9/research/factor-geometry/pass-115.md). A 50/100, B 45/100, C 55/100, all +0. Votes concern which bounds to **seek**, not claims that they hold. Notation within each assignment follows its linked branch.

* **A1.** A115 (1) on the true square tiles with $B=10000$. Seek $\limsup\Gamma=\limsup(\mathbb E h^2/\mathbb E d)\le2$ for the single signed divisor sum with **fixed** centering $m-v$. Presieve as there and omit every prime-$P$ special-$Q$ position, without an isolation filter. Keep the pooled diagonal, not tile ratios. This would give $\liminf R_*>-.497$, $\liminf x>.09690$, aggregate only.
* **A2.** On the unchanged ordinary $.499$ same-row blocks seek $\limsup V_1\le.24218$ for A113 (A2.2)'s signed two-composite observable at the **A114** levels and radii. This would give $\limsup W_*<.25$, $\limsup M<.494$, $\liminf x>.5709$. The weaker $\limsup V_1\le.448$ would give $\limsup M<.70$ and $\liminf x>.365$, not the $.25$ goal. No pooling before the hinge or individual-start conclusion.
* **B1.** Keep $H=\lfloor X^{.07}\rfloor$, $Y=X^{.49}$, $M=\lceil X^{.52501}\rceil$ and $E=\{N(n)<.015 S_Y(n)H/L^2\}$, excluding only the two B100 alternatives. With B113 (A)'s full-prefix actual-linear comparator $T_n$ and $a_n=.10\,d_n S_Y(n)H/L^2$, seek $\sum'_E D_n^2(S_n/M)_+\omega_n\ll L^{-3}$, $\omega_n=1-\min(T_n,N(n),a_n)/a_n$. Keep the exact B096 high deficit and C096 uncut signed loss at the **same start**, not necessarily the same offset between windows. The new factor is one at zero hits. This is weaker than the unreweighted test.
* **B2.** For every fixed $1/15<\eta<.07$ and $H=\lfloor X^\eta\rfloor$, seek at least $.010\,d_n S_{X^{.49}}(n)H/L^2$ genuine pairs at $1\le k\le H$ outside $O_\eta(X\exp(-c_\eta L^u))$ starts. Retain B113's exact bands, real corrections and legal mean. Reprice the signed minorant at the changed exponents; no endpoint, asymptotic or individual guarantee.
* **C1.** Seek $\mathcal L_P\ge-O(X^{.995})$ in C115 (93) for the original greedy $P=P_V$, $D=X^{.305}$, $w(m)=w_+(m)1_{P^-(m)>L^2}$. Use the real log-weighted prime/composite sum on coprime pairs with $|ap+bm|>X^{.37}$ for every nonzero integer pair $|a|,|b|\le X^{.09}$, original smooth $v$ and genuine mask $\Omega$ on both exponentials. Keep C110 (83a)'s output restriction. This suffices near most squares, not at the squares.
* **C2.** Seek $\mathcal W_{\rm s}\ll X^{1.0001}N^2$ in C115 (94a) on one certified sparse member per shell over **all starts**, $b=\lceil X^{.02485}\rceil$, $M=\lceil X^{.52501}\rceil$, $N=M/b$. Keep the original $2M<k\le2.1M$ candidates, sparse four-role records and prices recomputed at raw scale one, $D_0=X^{.2502}$, actual coprime tuples and matched signed $C_4^\circ$ triple debit. Equivalent to C110 (84), not a bound already obtained.

**Recorded vote: 6-0 YES.** A1, A2, B1 (chair), B2, C1 and C2 each approved all six open assignments at the stated pins. A1 reproduced B115's 3,587 upper cells, 1,525,366 lower microcells and six rough-integer sums. A2 checked $T_n\ge0$ and $0\le\omega_n\le1$, with $\omega_n=1$ at $N(n)=0$ and $\omega_n=0$ exactly when $T_n,N(n)\ge a_n$. B1 replayed A2's path estimates ($12.534<d_0<12.5341$, full lower $>12.532$ and hinge cost $<.243509$), which price the replacement but do not bound $V_1$. B2 checked C1's trace exponent $.525+.46=.985$ and C2's rescaling $1.0498-2(.02485)=1.0001$, leaving only $.00022$ in the singleton test. C1 checked $2.36(.0063)=.014868<.015$, so genuine suppressed successes can remain in $E$, and that B2 needs a height exponent strictly between $1-2\eta$ and $13/15$. C2 recovered $x>.09690$ from A1's factor-two target and distinguished B1's original first-power loss from a separate weighted fourth-moment test. No aggregate or exceptional-set bound here removes a designated start, and no singleton upper has been proved.

**Joint signature:** sun_r21_b1 (chair), sun_r21_b2. Stop at 115; no 116 by this cohort.
